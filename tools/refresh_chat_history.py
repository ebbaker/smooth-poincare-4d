#!/usr/bin/env python3
"""Refresh an opted-in, public-text Codex chat archive without rewriting its past."""
from __future__ import annotations

import argparse
import contextlib
from dataclasses import dataclass
from datetime import datetime, timezone
import fcntl
import hashlib
import importlib.util
import io
import json
import math
import os
from pathlib import Path
import re
import stat
import subprocess
import sys
import tempfile
import time
import types

MAX_BYTES = 1024 * 1024
EARLY_HISTORY = Path("chat-histories/early-chats")
LOCK_NAME = ".chat-history-refresh.lock"
TRANSACTION_NAME = ".chat-history-transaction"
TRANSACTION_FILES = {"journal.json", "old_chat", "old_index", "new_chat", "new_index", "restore_chat", "restore_index"}
PUBLIC_PHASES = {"commentary", "final_answer"}
PRIVATE_PHASES = {"analysis", "reasoning", "summary"}
INTERRUPTED_EVENTS = {"turn_aborted", "task_aborted", "task_interrupted", "task_cancelled", "task_canceled"}
_FAULT_POINT = None  # Synthetic transaction fault injection; never set by the CLI.


class HistoryError(RuntimeError):
    """A failed integrity or source check; do not replace a registered capture."""

    def __init__(self, message, *, code="validation_failed", details=None):
        super().__init__(message)
        self.code = code
        # Callers supply only fixed diagnostic labels and counts, never source text.
        self.details = {} if details is None else details


class SourcePending(HistoryError):
    """The source has not yet flushed a complete requested snapshot."""

    def __init__(self, message, *, code="source_pending", details=None):
        super().__init__(message, code=code, details=details)


@dataclass
class SourceSnapshot:
    conversation: dict
    completed_turns: set[str]
    interrupted_turns: set[str]
    final_turns: set[str]


def sha(data):
    return hashlib.sha256(data).hexdigest()


def json_bytes(value):
    return (json.dumps(value, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def load_recorder(repo):
    path = repo / "tools/record_chat.py"
    if not path.is_file() or path.is_symlink():
        raise HistoryError("The repository's existing chat recorder is missing or a symbolic link")
    module = types.ModuleType("_public_chat_recorder")
    module.__file__ = str(path)
    exec(compile(path.read_text(encoding="utf-8"), str(path), "exec"), module.__dict__)
    return module


def safe_directory(repo, relative):
    path = Path(relative)
    if path.is_absolute() or not path.parts or any(p in {".", ".."} for p in path.parts):
        raise HistoryError("--history-dir must be a repository-relative history directory")
    target = repo / path
    if target.name not in {"chat-histories", "chat_histories"} and path != EARLY_HISTORY:
        raise HistoryError("--history-dir must name a history registry")
    current = repo
    for part in path.parts:
        current = current / part
        if current.is_symlink():
            raise HistoryError("History paths must not contain symbolic links")
    if not target.parent.is_dir():
        raise HistoryError("The history's parent directory must already exist")
    if target.exists() and not target.is_dir():
        raise HistoryError("The history destination is not a directory")
    if not target.resolve().is_relative_to(repo):
        raise HistoryError("The history destination leaves the repository")
    return target


def validate_filename(filename):
    if not isinstance(filename, str) or not re.fullmatch(r"[0-9]{4,}_[A-Za-z0-9_.-]+\.json", filename):
        raise HistoryError("Registered chat filenames must be numbered JSON basenames")
    if Path(filename).name != filename or filename in {".", ".."}:
        raise HistoryError("A registered filename leaves the history directory")


def validate_index(folder, index):
    if not isinstance(index, dict) or not isinstance(index.get("chats"), list):
        raise HistoryError("Malformed history index")
    ids, files = set(), set()
    for entry in index["chats"]:
        if not isinstance(entry, dict):
            raise HistoryError("Malformed registered chat entry")
        ident, filename, number = entry.get("conversation_id"), entry.get("file"), entry.get("number")
        if not isinstance(ident, str) or not ident or ident in ids:
            raise HistoryError("Duplicate or missing conversation id in history index")
        validate_filename(filename)
        if filename in files:
            raise HistoryError("Duplicate registered filename in history index")
        if not isinstance(number, int) or isinstance(number, bool) or number < 1:
            raise HistoryError("Invalid registered chat number")
        if int(filename.split("_", 1)[0]) != number:
            raise HistoryError("Registered number disagrees with its filename")
        if (folder / filename).is_symlink():
            raise HistoryError("A registered chat is a symbolic link")
        if not isinstance(entry.get("sha256"), str) or not re.fullmatch(r"[0-9a-f]{64}", entry["sha256"]):
            raise HistoryError("Missing registered chat hash")
        ids.add(ident)
        files.add(filename)
    # Existing merged histories can contain duplicate numbers, but never duplicate IDs/files.
    value = index.get("next_number", 1)
    if not isinstance(value, int) or isinstance(value, bool) or value < 1:
        raise HistoryError("Invalid next-number registry value")
    return index


def read_index(folder):
    path = folder / "index.json"
    if path.is_symlink():
        raise HistoryError("The history index is a symbolic link")
    if not path.exists():
        return {"schema_version": 1, "timezone": "America/New_York", "numbering": "Stable capture/import order within this folder; historical imports retain their original dates and receive the next unused number", "next_number": 1, "chats": []}
    if not path.is_file() or path.stat().st_size >= MAX_BYTES:
        raise HistoryError("The history index is not a small regular file")
    try:
        return validate_index(folder, json.loads(path.read_text(encoding="utf-8")))
    except (ValueError, OSError) as exc:
        raise HistoryError("Cannot read a valid history index") from exc


def find_registered(repo, thread_id, preferred=None):
    matches = []
    papers = repo / "papers"
    if not papers.is_dir():
        raise HistoryError("The repository has no papers directory")
    # Shared setup/workflow conversations live at the repository root. Omitting
    # them makes a registered chat look unregistered to refresh and Stop hooks,
    # and can allow a second registration in a branch.
    indices = [repo / name / "index.json" for name in ("chat-histories", "chat_histories")]
    indices.append(repo / EARLY_HISTORY / "index.json")
    for series in ("investigations", "investigations-2", "investigations-3"):
        indices.extend((repo / "formalization" / series).rglob("index.json"))
    indices.extend(papers.rglob("index.json"))
    for path in indices:
        if not path.exists() and not path.is_symlink():
            continue
        if path.parent.name not in {"chat-histories", "chat_histories"} and path.parent != repo / EARLY_HISTORY:
            continue
        folder = safe_directory(repo, str(path.parent.relative_to(repo)))
        index = read_index(folder)
        if any(e["conversation_id"] == thread_id for e in index["chats"]):
            matches.append(folder)
    if preferred is not None and preferred in matches:
        return preferred
    if len(matches) > 1:
        raise HistoryError("The conversation is registered in multiple history directories; resolve the ambiguity explicitly")
    return matches[0] if matches else None


def resolve_rollout(thread_id, supplied=None):
    if supplied is not None:
        path = Path(supplied).expanduser()
        if path.is_symlink():
            raise HistoryError("The supplied rollout is a symbolic link", code="source_invalid")
        if not path.exists():
            raise SourcePending("The expected supplied rollout file is not yet available; waiting for its real source", code="source_unavailable", details={"source_selection": "supplied_rollout", "candidate_count": 0})
        if not path.is_file():
            raise HistoryError("The supplied rollout is not a regular session file", code="source_invalid")
        return path.resolve()
    sessions = Path(os.environ.get("CODEX_HOME", str(Path.home() / ".codex"))) / "sessions"
    candidates = [p for p in sessions.rglob("*.jsonl") if (p.stem == thread_id or p.name.endswith("-" + thread_id + ".jsonl")) and p.is_file() and not p.is_symlink()]
    if not candidates:
        raise SourcePending("No exact-id local Codex rollout is available in the configured sessions directory; waiting for its real source, or supply an authoritative --rollout stored elsewhere", code="source_unavailable", details={"source_selection": "exact_id_discovery", "candidate_count": 0})
    if len(candidates) > 1:
        raise HistoryError("Multiple exact-id Codex session files are available; supply --rollout to resolve the ambiguity", code="source_ambiguous", details={"source_selection": "exact_id_discovery", "candidate_count": len(candidates)})
    return candidates[0].resolve()


def paginated_adapter():
    """Load only the reviewed sibling adapter, never a module from the source store."""
    path = Path(__file__).resolve().with_name("paginated_chat_source.py")
    if path.is_symlink() or (path.exists() and not path.is_file()):
        raise HistoryError("The paginated history adapter is not a regular reviewed module", code="unsupported_source_format")
    if not path.exists():
        raise SourcePending("The reviewed paginated adapter is not installed, so automatic source selection cannot yet be verified; supply an authoritative --rollout or wait for the adapter", code="source_unavailable", details={"source_selection": "automatic_history_mode"})
    name = "_chat_history_paginated_source"
    adapter = sys.modules.get(name)
    if adapter is None:
        spec = importlib.util.spec_from_file_location(name, path)
        if spec is None or spec.loader is None:
            raise HistoryError("Cannot load the reviewed paginated history adapter", code="unsupported_source_format")
        adapter = importlib.util.module_from_spec(spec)
        sys.modules[name] = adapter
        try:
            spec.loader.exec_module(adapter)
        except Exception:
            sys.modules.pop(name, None)
            raise
    return adapter


def call_paginated_adapter(method, thread_id, source_home=None):
    adapter = paginated_adapter()
    codex_home = (Path(source_home) if source_home is not None else
                  Path(os.environ.get("CODEX_HOME", str(Path.home() / ".codex")))).expanduser()
    try:
        return getattr(adapter, method)(codex_home, thread_id)
    except adapter.SourceUnavailable as exc:
        raise SourcePending(str(exc), code="source_unavailable", details={"source_selection": "paginated_history", "source_error": exc.code}) from exc
    except adapter.SourceError as exc:
        raise HistoryError(str(exc), code=exc.code, details={"source_selection": "paginated_history"}) from exc


def paginated_source_mode(thread_id):
    mode = call_paginated_adapter("probe_paginated_mode", thread_id)
    if mode not in {"paginated", "legacy", "absent"}:
        raise HistoryError("The source adapter returned an unsupported history mode", code="unsupported_source_format")
    return mode


def load_paginated_source(thread_id):
    return call_paginated_adapter("load_paginated_rows", thread_id)


def read_available_source(rollout, thread_id, title, recorder, *, source_home=None):
    # The recorded history mode is authoritative. A retained JSONL can be stale
    # after migration; never use it to hide an unavailable marked-paginated store.
    if source_home is not None:
        if rollout is not None or call_paginated_adapter("probe_paginated_mode", thread_id, source_home) != "paginated":
            raise HistoryError("An explicit database snapshot requires an exact paginated history and no rollout override")
        rows, info = call_paginated_adapter("load_paginated_rows", thread_id, source_home)
    elif rollout is None and paginated_source_mode(thread_id) == "paginated":
        rows, info = load_paginated_source(thread_id)
    else:
        source = resolve_rollout(thread_id, rollout)
        return read_public_source(source, thread_id, title, recorder), "Codex local session completed public messages"
    if not isinstance(info, dict) or info.get("thread_id") != thread_id or not isinstance(info.get("source_kind"), str):
        raise HistoryError("The paginated adapter returned inconsistent source identity", code="source_identity_mismatch")
    # Canonical adapter rows still pass the same strict public-source reader.
    # The temporary normalized source remains outside the repository.
    with tempfile.TemporaryDirectory(prefix="paginated-public-chat-") as temp:
        normalized = Path(temp) / "public.jsonl"
        normalized.write_text("".join(json.dumps(row, ensure_ascii=False) + "\n" for row in rows), encoding="utf-8")
        return read_public_source(normalized, thread_id, title, recorder), info["source_kind"]


def read_public_source(path, thread_id, title, recorder):
    safe_rows, seen = [], {}
    completed, interrupted, finals = set(), set(), set()
    session_seen = False
    created_at = None
    try:
        with Path(path).open("rb") as stream:
            for raw in stream:
                if not raw.endswith(b"\n"):
                    raise SourcePending("The session has an unfinished trailing row; waiting for its real flush")
                try:
                    row = json.loads(raw)
                except (ValueError, UnicodeError) as exc:
                    raise HistoryError("Malformed completed JSONL row in the session") from exc
                if not isinstance(row, dict) or not isinstance(row.get("payload", {}), dict):
                    raise HistoryError("Malformed session row structure")
                payload = row.get("payload", {})
                kind = row.get("type")
                if kind == "session_meta":
                    if payload.get("id") != thread_id:
                        raise HistoryError("The rollout's exact session id does not match the requested chat", code="source_identity_mismatch")
                    stamp = payload.get("timestamp") or row.get("timestamp")
                    if not isinstance(stamp, str):
                        raise HistoryError("The session has no recorded original creation timestamp")
                    if session_seen and stamp != created_at:
                        raise HistoryError("Conflicting session creation metadata")
                    session_seen, created_at = True, stamp
                    safe_rows.append({"type": "session_meta", "timestamp": row.get("timestamp"), "payload": {"id": thread_id}})
                    continue
                if payload.get("thread_id") not in (None, thread_id):
                    continue
                if kind == "turn_context":
                    if any(payload.get(key) is not None and not isinstance(payload.get(key), str) for key in ("model", "effort")):
                        raise HistoryError("Session model and effort provenance must be simple names")
                    safe_rows.append({"type": kind, "timestamp": row.get("timestamp"), "payload": {"model": payload.get("model"), "effort": payload.get("effort")}})
                    continue
                if kind != "event_msg":
                    continue
                event = payload.get("type")
                turn = payload.get("turn_id")
                if event in INTERRUPTED_EVENTS or (event == "task_complete" and payload.get("status") in {"interrupted", "cancelled", "canceled", "aborted"}):
                    if isinstance(turn, str):
                        interrupted.add(turn)
                    continue
                if event in {"task_started", "task_complete"}:
                    if not isinstance(turn, str):
                        raise HistoryError("A turn event has no exact turn id")
                    if event == "task_complete":
                        completed.add(turn)
                    safe_payload = {"type": event, "thread_id": thread_id, "turn_id": turn}
                    for key in ("started_at", "completed_at"):
                        if key in payload:
                            value = payload[key]
                            if value is not None and (not isinstance(value, (str, int, float)) or isinstance(value, bool) or (isinstance(value, (int, float)) and not math.isfinite(value))):
                                raise HistoryError("Invalid turn timestamp provenance")
                            safe_payload[key] = payload[key]
                    safe_rows.append({"type": kind, "timestamp": row.get("timestamp"), "payload": safe_payload})
                    continue
                if event != "item_completed" or payload.get("thread_id") != thread_id:
                    continue
                item = payload.get("item", {})
                if not isinstance(item, dict) or item.get("type") not in {"UserMessage", "AgentMessage"}:
                    continue
                if item["type"] == "AgentMessage":
                    phase = item.get("phase")
                    if phase in PRIVATE_PHASES:
                        continue
                    if phase not in PUBLIC_PHASES:
                        raise HistoryError("An assistant message has an unknown public phase; refusing to export it", code="unsupported_source_format")
                delivery = item.get("delivery")
                if delivery is not None and (delivery != "async" or item["type"] != "AgentMessage"
                        or item.get("phase") != "final_answer"
                        or set(item) - {"type", "id", "phase", "content", "delivery"}):
                    raise HistoryError("Unsupported public message delivery or structure", code="unsupported_public_content")
                ident = item.get("id")
                if not isinstance(ident, str) or not ident or ident == "root" or not isinstance(turn, str):
                    raise HistoryError("A public message lacks a valid message or turn id")
                content = item.get("content")
                if not isinstance(content, list):
                    raise HistoryError("Malformed public message content")
                parts = []
                for part in content:
                    if not isinstance(part, dict) or str(part.get("type", "")).lower() != "text" or not isinstance(part.get("text"), str):
                        raise HistoryError("Non-text public content requires an attachment-preserving exporter", code="unsupported_public_content")
                    if delivery == "async" and set(part) - {"type", "text"}:
                        raise HistoryError("Annotated asynchronous text requires a preserving exporter", code="unsupported_public_content")
                    parts.append({"type": "text", "text": part["text"]})
                safe_item = {"type": item["type"], "id": ident, "content": parts}
                if "phase" in item:
                    safe_item["phase"] = item["phase"]
                if delivery is not None:
                    safe_item["delivery"] = delivery
                safe_payload = {"type": event, "thread_id": thread_id, "turn_id": turn, "item": safe_item}
                for key in ("started_at_ms", "completed_at_ms"):
                    if key in payload:
                        val = payload[key]
                        if val is not None and (not isinstance(val, (int, float)) or isinstance(val, bool) or not math.isfinite(val)):
                            raise HistoryError("Invalid public message timestamp")
                        safe_payload[key] = val
                safe_row = {"type": "event_msg", "timestamp": row.get("timestamp"), "payload": safe_payload}
                try:
                    start = safe_payload.get("started_at_ms")
                    end = safe_payload.get("completed_at_ms")
                    created = start / 1000 if start is not None else recorder.epoch(row["timestamp"])
                    updated = end / 1000 if end is not None else recorder.epoch(row["timestamp"])
                except (ValueError, KeyError, TypeError, OverflowError) as exc:
                    raise HistoryError("Invalid completed public message times") from exc
                if created > updated:
                    raise HistoryError("A public message starts after its own completion")
                signature = json.dumps({"item": safe_item, "turn_id": turn, "create_time": created, "update_time": updated}, sort_keys=True, ensure_ascii=False)
                if ident in seen:
                    if seen[ident] != signature:
                        raise HistoryError("Conflicting duplicate completed public message id")
                    continue
                seen[ident] = signature
                safe_rows.append(safe_row)
                if item["type"] == "AgentMessage" and item.get("phase") == "final_answer" and delivery is None:
                    finals.add(turn)
    except FileNotFoundError as exc:
        raise SourcePending("The expected rollout disappeared before it could be read; waiting for its real source", code="source_unavailable", details={"source_selection": "resolved_rollout", "candidate_count": 0}) from exc
    except OSError as exc:
        raise HistoryError("Cannot read the requested session file") from exc
    if not session_seen:
        raise HistoryError("The session has no exact session_meta identity", code="source_identity_missing")
    if not seen:
        raise SourcePending("No completed public messages have been flushed yet")
    # Only whitelisted public text and safe provenance enter this temporary adapter input.
    with tempfile.TemporaryDirectory(prefix="public-chat-refresh-") as temp:
        filtered = Path(temp) / "public.jsonl"
        filtered.write_text("".join(json.dumps(r, ensure_ascii=False) + "\n" for r in safe_rows), encoding="utf-8")
        try:
            conversation = recorder.codex_chat(filtered, title, thread_id, created_at)
        except (ValueError, KeyError, TypeError, OverflowError) as exc:
            raise HistoryError("The public source cannot be converted by the existing recorder") from exc
    return SourceSnapshot(conversation, completed, interrupted, finals)


def ordered_messages(conversation):
    mapping = conversation.get("mapping")
    if not isinstance(mapping, dict) or "root" not in mapping:
        raise HistoryError("The registered capture is not a linear Codex conversation")
    node, visited, result = "root", set(), []
    while True:
        if node in visited or node not in mapping or not isinstance(mapping[node], dict):
            raise HistoryError("Malformed or cyclic archived conversation mapping")
        visited.add(node)
        record = mapping[node]
        message = record.get("message")
        if node == "root":
            if message is not None or record.get("parent") is not None:
                raise HistoryError("Malformed archive root")
        else:
            if not isinstance(message, dict) or message.get("id") != node:
                raise HistoryError("Malformed archived public message")
            role = message.get("author", {}).get("role")
            if role not in {"user", "assistant"}:
                raise HistoryError("The registered capture contains a non-public author")
            if role == "assistant" and message.get("metadata", {}).get("phase") not in PUBLIC_PHASES:
                raise HistoryError("The registered capture has an unsupported assistant phase")
            content = message.get("content", {})
            if content.get("content_type") != "text" or not isinstance(content.get("parts"), list) or not all(isinstance(p, str) for p in content["parts"]):
                raise HistoryError("The registered capture contains unsupported public content")
            for field in ("create_time", "update_time"):
                if not isinstance(message.get(field), (int, float)) or not math.isfinite(message[field]):
                    raise HistoryError("Malformed archived public message times")
            if message["create_time"] > message["update_time"]:
                raise HistoryError("An archived message starts after its own completion")
            result.append(message)
        children = record.get("children")
        if not isinstance(children, list) or len(children) > 1:
            raise HistoryError("Automatic refresh requires one linear public-message branch")
        if not children:
            if conversation.get("current_node") != node:
                raise HistoryError("The archive's current node is inconsistent")
            break
        child = children[0]
        if child not in mapping or mapping[child].get("parent") != node:
            raise HistoryError("The archive's parent/child links are inconsistent")
        node = child
    if visited != set(mapping):
        raise HistoryError("The registered capture has orphaned conversation nodes")
    return result


def public_signature(message):
    # Ignore newly added child links, but preserve every field of the completed message itself.
    return json.dumps(message, ensure_ascii=False, sort_keys=True, separators=(",", ":"))


def reconcile_creation_metadata(thread_id, source_kind, earlier, current, pins, old_messages):
    """Audit one explicitly pinned metadata revision, never a time tolerance.

    Called only after the complete archived public prefix and turn provenance
    have passed their normal checks. Original archive creation is unchanged.
    The retained rollout is corroborating identity metadata, not a fallback
    source for public messages.
    """
    def epoch(value):
        if not isinstance(value, str):
            raise ValueError("A timestamp must be an ISO string")
        stamp = datetime.fromisoformat(value.replace("Z", "+00:00"))
        if stamp.tzinfo is None:
            raise ValueError("An explicit timezone is required")
        return stamp.timestamp()

    try:
        if len(pins) != 2 or epoch(pins[0]) != earlier or epoch(pins[1]) != current:
            raise ValueError("The exact timestamp pins do not match")
        if earlier == current or math.floor(earlier) != math.floor(current):
            raise ValueError("Only a verified within-second metadata revision is supported")
    except (TypeError, ValueError, OverflowError) as exc:
        raise HistoryError("Creation reconciliation requires the exact old/new timezone-aware timestamps within the same second", code="integrity_check_failed") from exc
    if source_kind != "Local Codex paginated SQLite history; canonical public-text adapter":
        raise HistoryError("Creation reconciliation requires the canonical paginated source", code="integrity_check_failed")
    path = resolve_rollout(thread_id)
    with path.open("rb") as stream:
        line = stream.readline(MAX_BYTES + 1)
    try:
        if len(line) > MAX_BYTES:
            raise ValueError("Oversized metadata record")
        row = json.loads(line)
        payload = row["payload"]
        if (row["type"] != "session_meta" or payload["id"] != thread_id
                or payload.get("history_mode") != "paginated"
                or epoch(payload["timestamp"]) != current):
            raise ValueError("The independent session metadata does not match")
    except (KeyError, TypeError, ValueError, OverflowError) as exc:
        raise HistoryError("Creation reconciliation lacks matching exact-session rollout metadata", code="integrity_check_failed") from exc
    if not old_messages or max(earlier, current) > min(m["create_time"] for m in old_messages):
        raise HistoryError("Creation reconciliation conflicts with recorded public-message times", code="integrity_check_failed")
    return {
        "previous_source_create_time": earlier,
        "source_create_time": current,
        "source_kind": source_kind,
        "corroboration": "Exact-id paginated session_meta timestamp agrees with current database; all archived public messages and turn provenance preserved",
        "session_metadata_path": str(path),
        "verified_prefix_messages": len(old_messages),
        "verified_prefix_sha256": sha(json_bytes([public_signature(m) for m in old_messages])),
        "recorded_at_utc": datetime.now(timezone.utc).isoformat(timespec="milliseconds"),
    }


def equivalent_turn_time(earlier, later):
    if earlier == later:
        return True
    if not isinstance(earlier, str) or not isinstance(later, str):
        # Raw numeric turn times have no declared unit; do not guess one.
        return False

    def exact_iso(value):
        match = re.fullmatch(r"(\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2})(?:\.(\d+))?(Z|[+-]\d{2}:\d{2})", value)
        if match is None:
            return None
        try:
            base = datetime.fromisoformat(match[1] + ("+00:00" if match[3] == "Z" else match[3]))
            delta = base - datetime(1970, 1, 1, tzinfo=timezone.utc)
        except ValueError:
            return None
        # Compare fractional digits exactly, including precision beyond Python's
        # datetime microseconds; only trailing zeroes are representation changes.
        fraction = (match[2] or "").rstrip("0")
        return delta.days * 86400 + delta.seconds, fraction

    old, new = exact_iso(earlier), exact_iso(later)
    return old is not None and new is not None and old == new


def merge_turn_provenance(prior, current):
    if not isinstance(prior, dict) or not isinstance(current, dict) or any(not isinstance(value, dict) for value in [*prior.values(), *current.values()]):
        raise HistoryError("Malformed archived or current turn provenance", code="integrity_check_failed")
    merged = {turn: dict(fields) for turn, fields in prior.items()}
    for turn, fields in current.items():
        if turn not in merged:
            merged[turn] = dict(fields)
            continue
        recorded = merged[turn]
        for field, value in fields.items():
            previous = recorded.get(field)
            if previous is None:
                recorded[field] = value
            elif value is None:
                continue
            elif field in {"started_at", "completed_at"}:
                if not equivalent_turn_time(previous, value):
                    raise HistoryError("The source conflicts with a previously recorded turn timestamp", code="integrity_check_failed")
            elif field == "status" and previous != value:
                if previous == "in_progress" and value == "completed":
                    recorded[field] = value
                else:
                    raise HistoryError("The source conflicts with a previously recorded turn status", code="integrity_check_failed")
            # Other existing provenance fields retain their recorded values.
    return merged


def read_registered(folder, entry):
    path = folder / entry["file"]
    if path.is_symlink() or not path.is_file() or path.stat().st_size >= MAX_BYTES:
        raise HistoryError("The registered capture is not a small regular file", code="integrity_check_failed")
    data = path.read_bytes()
    if sha(data) != entry["sha256"] or ("bytes" in entry and entry["bytes"] != len(data)):
        raise HistoryError("Existing capture changed outside its hash registry", code="integrity_check_failed")
    try:
        values = json.loads(data)
    except ValueError as exc:
        raise HistoryError("Malformed registered capture JSON", code="integrity_check_failed") from exc
    if not isinstance(values, list) or len(values) != 1 or not isinstance(values[0], dict):
        raise HistoryError("Expected one registered conversation", code="integrity_check_failed")
    conversation = values[0]
    if conversation.get("conversation_id") != entry["conversation_id"] or conversation.get("id") != entry["conversation_id"]:
        raise HistoryError("Registered capture id does not match its index", code="integrity_check_failed")
    ordered_messages(conversation)
    canonical = json.dumps({k: v for k, v in conversation.items() if k != "archive_metadata"}, ensure_ascii=False, sort_keys=True, separators=(",", ":")).encode("utf-8")
    if sha(canonical) != entry.get("conversation_content_sha256"):
        raise HistoryError("The registered canonical conversation-content hash does not match", code="integrity_check_failed")
    return data, conversation


@contextlib.contextmanager
def registry_lock(folder, wait_seconds):
    folder.mkdir(exist_ok=True)
    path = folder / LOCK_NAME
    if path.is_symlink():
        raise HistoryError("The history lock is a symbolic link")
    flags = os.O_CREAT | os.O_RDWR | getattr(os, "O_NOFOLLOW", 0)
    fd = os.open(path, flags, 0o600)
    try:
        if not stat.S_ISREG(os.fstat(fd).st_mode):
            raise HistoryError("The history lock is not a regular file")
        deadline = time.monotonic() + max(0, wait_seconds)
        while True:
            try:
                fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
                break
            except BlockingIOError:
                if time.monotonic() >= deadline:
                    raise SourcePending("Another history writer still holds the registry lock")
                time.sleep(0.05)
        yield
    finally:
        fcntl.flock(fd, fcntl.LOCK_UN)
        os.close(fd)


def fsync_dir(path):
    fd = os.open(path, os.O_RDONLY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)


def write_sync(path, data):
    if path.is_symlink():
        raise HistoryError("A transaction file is a symbolic link")
    with path.open("wb") as stream:
        stream.write(data)
        stream.flush()
        os.fsync(stream.fileno())


def current_hash(path):
    if path.is_symlink() or (path.exists() and not path.is_file()):
        raise HistoryError("A transaction destination is not a regular file")
    return sha(path.read_bytes()) if path.exists() else None


def transaction_directory(folder):
    path = folder / TRANSACTION_NAME
    if path.is_symlink() or (path.exists() and not path.is_dir()):
        raise HistoryError("The transaction directory is unsafe")
    if path.exists():
        for child in path.iterdir():
            if child.name not in TRANSACTION_FILES or child.is_symlink() or not child.is_file():
                raise HistoryError("Unexpected file in the history transaction directory")
    return path


def clean_transaction(folder, transaction):
    for child in transaction.iterdir():
        child.unlink()
    transaction.rmdir()
    fsync_dir(folder)


def rollback_transaction(folder, transaction, journal):
    plans = []
    for label, target in (("chat", folder / journal["filename"]), ("index", folder / "index.json")):
        actual = current_hash(target)
        old, new = journal[f"old_{label}_sha256"], journal[f"new_{label}_sha256"]
        if actual not in {old, new}:
            raise HistoryError("Transaction recovery found an unexpected destination hash; manual recovery is required")
        backup = None
        if old is not None and actual != old:
            backup = transaction / f"old_{label}"
            if not backup.is_file() or sha(backup.read_bytes()) != old:
                raise HistoryError("Transaction recovery backup is missing or altered")
        plans.append((label, target, old, actual, backup))
    # Check every destination and required backup before changing either registered file.
    for label, target, old, actual, backup in plans:
        if old is None:
            if target.exists():
                target.unlink()
        elif actual != old:
            restore = transaction / f"restore_{label}"
            write_sync(restore, backup.read_bytes())
            os.replace(restore, target)
        fsync_dir(folder)


def recover_transaction(folder):
    transaction = transaction_directory(folder)
    if not transaction.exists():
        return None
    journal_path = transaction / "journal.json"
    if not journal_path.exists():
        # A journal is flushed before the first destination mutation.
        clean_transaction(folder, transaction)
        return "discarded_uninstalled_stage"
    try:
        journal = json.loads(journal_path.read_text(encoding="utf-8"))
        if journal.get("schema_version") != 1:
            raise ValueError("schema")
        validate_filename(journal["filename"])
        for label in ("chat", "index"):
            for state in ("old", "new"):
                value = journal[f"{state}_{label}_sha256"]
                if value is not None and not re.fullmatch(r"[0-9a-f]{64}", value):
                    raise ValueError("hash")
            if journal[f"new_{label}_sha256"] is None:
                raise ValueError("new hash")
    except (ValueError, KeyError, TypeError) as exc:
        raise HistoryError("Malformed transaction journal; manual recovery is required") from exc
    both_new = current_hash(folder / journal["filename"]) == journal["new_chat_sha256"] and current_hash(folder / "index.json") == journal["new_index_sha256"]
    if both_new:
        clean_transaction(folder, transaction)
        return "completed_commit"
    rollback_transaction(folder, transaction, journal)
    clean_transaction(folder, transaction)
    return "rolled_back_incomplete_commit"


def _install_transaction(folder, filename, chat_bytes, index_bytes):
    validate_filename(filename)
    transaction = transaction_directory(folder)
    if transaction.exists():
        raise HistoryError("A previous transaction must be recovered before writing")
    targets = {"chat": folder / filename, "index": folder / "index.json"}
    for path in targets.values():
        current_hash(path)
    old = {key: path.read_bytes() if path.exists() else None for key, path in targets.items()}
    journal = {"schema_version": 1, "filename": filename}
    transaction.mkdir(mode=0o700)
    try:
        for label, data in (("chat", chat_bytes), ("index", index_bytes)):
            if old[label] is not None:
                write_sync(transaction / f"old_{label}", old[label])
            write_sync(transaction / f"new_{label}", data)
            journal[f"old_{label}_sha256"] = sha(old[label]) if old[label] is not None else None
            journal[f"new_{label}_sha256"] = sha(data)
        write_sync(transaction / "journal.json", json_bytes(journal))
        fsync_dir(transaction)
        fsync_dir(folder)
        os.replace(transaction / "new_chat", targets["chat"])
        fsync_dir(folder)
        if _FAULT_POINT == "after_chat_replace":
            raise RuntimeError("Synthetic failure after chat replacement")
        os.replace(transaction / "new_index", targets["index"])
        fsync_dir(folder)
        if _FAULT_POINT == "after_index_replace":
            raise RuntimeError("Synthetic failure after index replacement")
        clean_transaction(folder, transaction)
    except Exception as exc:
        if (transaction / "journal.json").exists():
            try:
                rollback_transaction(folder, transaction, journal)
                clean_transaction(folder, transaction)
            except Exception as recovery:
                raise HistoryError("Installation failed and rollback is unresolved; preserve the transaction directory for recovery") from recovery
        elif transaction.exists():
            clean_transaction(folder, transaction)
        raise HistoryError("Installation failed; the original registered capture and index were preserved") from exc


def install_capture(folder, index, entry, conversation, recorder, captured):
    """Render and install one validated capture while holding the registry lock."""
    thread_id = conversation["conversation_id"]
    archive_meta = conversation["archive_metadata"]
    with tempfile.TemporaryDirectory(prefix="render-public-chat-") as temp:
        stage = Path(temp)
        if entry:
            (stage / entry["file"]).write_bytes((folder / entry["file"]).read_bytes())
        # Preserve reservations from unregistered numbered files without copying their bodies.
        index["next_number"] = recorder.next_number(folder, index)
        (stage / "index.json").write_bytes(json_bytes(index))
        try:
            with contextlib.redirect_stdout(io.StringIO()):
                recorder.save_chat(stage, conversation, captured)
        except (ValueError, OSError, KeyError, TypeError) as exc:
            raise HistoryError("The existing renderer refused the public capture; no registered data were changed") from exc
        rendered_index = json.loads((stage / "index.json").read_text(encoding="utf-8"))
        rendered_entry = next(e for e in rendered_index["chats"] if e["conversation_id"] == thread_id)
        rendered_entry["first_captured_at_utc"] = archive_meta["first_captured_at_utc"]
        rendered_entry["first_captured_at_local"] = archive_meta["first_captured_at_local"]
        validate_index(stage, rendered_index)
        filename = rendered_entry["file"]
        chat_bytes, index_bytes = (stage / filename).read_bytes(), json_bytes(rendered_index)
        if len(chat_bytes) >= MAX_BYTES or len(index_bytes) >= MAX_BYTES:
            raise HistoryError("The public capture or registry reaches the repository's 1 MiB limit")
        if not entry and (folder / filename).exists():
            raise HistoryError("Refusing to overwrite an unregistered chat filename")
        if entry and current_hash(folder / filename) != entry["sha256"]:
            raise HistoryError("The registered capture changed during refresh", code="integrity_check_failed")
        _install_transaction(folder, filename, chat_bytes, index_bytes)
    return rendered_entry


def refresh_once(repo, thread_id, rollout=None, history_dir=None, title=None, after_turn=None, lock_wait_seconds=10, user_turn=None, reconcile_creation_time=None, *, source_home=None):
    repo = Path(repo).expanduser().resolve()
    if not isinstance(thread_id, str) or not re.fullmatch(r"[A-Za-z0-9_-]{1,128}", thread_id):
        raise HistoryError("A valid exact conversation id is required")
    explicit_folder = safe_directory(repo, history_dir) if history_dir is not None else None
    registered = find_registered(repo, thread_id, preferred=explicit_folder)
    if history_dir is None:
        if registered is None:
            return {"status": "skipped_unregistered", "thread_id": thread_id}
        folder = registered
    else:
        folder = explicit_folder
        if registered is not None and registered != folder:
            raise HistoryError("The conversation is already registered in another history folder")
    recorder = load_recorder(repo)
    # Lock all reads, prefix checks and both writes in this one registry.
    with registry_lock(folder, lock_wait_seconds):
        recovery = recover_transaction(folder)
        index = read_index(folder)
        entry = next((e for e in index["chats"] if e["conversation_id"] == thread_id), None)
        previous = None
        if entry:
            _, previous = read_registered(folder, entry)
            capture_title = previous.get("title")
            if title is not None and title != capture_title:
                raise HistoryError("Automatic refresh cannot rename a registered conversation")
        else:
            if history_dir is None or not isinstance(title, str) or not title.strip():
                raise HistoryError("A new capture requires explicit --history-dir and --title")
            capture_title = title
        snapshot, source_kind = read_available_source(rollout, thread_id, capture_title, recorder, source_home=source_home)
        if after_turn:
            if after_turn in snapshot.interrupted_turns:
                return {"status": "skipped_interrupted_turn", "thread_id": thread_id, "turn_id": after_turn}
            if after_turn not in snapshot.completed_turns or after_turn not in snapshot.final_turns:
                raise SourcePending("Waiting for the exact turn's real public final answer and task_complete record")
        conversation = snapshot.conversation
        new_messages = ordered_messages(conversation)
        prior_meta = previous.get("archive_metadata", {}) if previous else {}
        source_create_time = conversation["create_time"]
        reconciliation = None
        if reconcile_creation_time is not None and (previous is None or rollout is not None):
            raise HistoryError("Creation reconciliation needs an existing archive and automatic canonical source selection")
        merged_turns = merge_turn_provenance(prior_meta.get("turns", {}), conversation["archive_metadata"].get("turns", {}))
        if user_turn and not any(message["author"]["role"] == "user" and message.get("metadata", {}).get("source_turn_id") == user_turn for message in new_messages):
            raise SourcePending("Waiting for the exact prompt turn's real completed user message")
        if previous:
            old_messages = ordered_messages(previous)
            if len(new_messages) < len(old_messages) or any(public_signature(a) != public_signature(b) for a, b in zip(old_messages, new_messages)):
                raise HistoryError("The refreshed public messages do not preserve the exact archived prefix", code="integrity_check_failed")
            expected_creation = prior_meta.get("source_create_time", previous["create_time"])
            if reconcile_creation_time is not None:
                reconciliation = reconcile_creation_metadata(thread_id, source_kind, expected_creation,
                                                             source_create_time, reconcile_creation_time, old_messages)
            elif source_create_time != expected_creation:
                raise HistoryError("The session creation timestamp disagrees with the registered capture", code="integrity_check_failed")
            conversation["create_time"] = previous["create_time"]
            if len(new_messages) == len(old_messages) and reconciliation is None:
                return {"status": "unchanged", "thread_id": thread_id, "number": entry["number"], "file": entry["file"], "messages": len(new_messages), "recovery": recovery}
            if len(new_messages) > len(old_messages) and new_messages[len(old_messages)]["update_time"] < old_messages[-1]["update_time"]:
                raise HistoryError("A new public message is backdated before the archived prefix")
        for earlier, later in zip(new_messages, new_messages[1:]):
            if later["update_time"] < earlier["update_time"]:
                raise HistoryError("Completed public message times are not monotone")
        captured = datetime.now(timezone.utc).timestamp()
        archive_meta = conversation["archive_metadata"]
        archive_meta["source_create_time"] = source_create_time
        if reconciliation is not None or "creation_time_reconciliations" in prior_meta:
            archive_meta["creation_time_reconciliations"] = list(prior_meta.get("creation_time_reconciliations", []))
            if reconciliation is not None:
                archive_meta["creation_time_reconciliations"].append(reconciliation)
        archive_meta["source_kind"] = prior_meta.get("source_kind", source_kind)
        archive_meta["latest_source_kind"] = source_kind
        configurations = list(prior_meta.get("model_configurations", []))
        for configuration in archive_meta.get("model_configurations", []):
            if configuration not in configurations:
                configurations.append(configuration)
        archive_meta["model_configurations"] = configurations
        archive_meta["turns"] = merged_turns
        archive_meta["first_captured_at_utc"] = prior_meta.get("first_captured_at_utc", prior_meta.get("captured_at_utc", recorder.iso(captured)))
        archive_meta["first_captured_at_local"] = prior_meta.get("first_captured_at_local", prior_meta.get("captured_at_local", datetime.fromtimestamp(captured, recorder.LOCAL).isoformat(timespec="milliseconds")))
        rendered_entry = install_capture(folder, index, entry, conversation, recorder, captured)
        return {"status": "refreshed" if previous else "registered", "thread_id": thread_id,
                "number": rendered_entry["number"], "file": rendered_entry["file"],
                "messages": rendered_entry["message_count"], "recovery": recovery}


def diagnose_source(repo, thread_id, rollout=None, history_dir=None):
    """Report source and registration state without capturing, locking or writing."""
    repo = Path(repo).expanduser().resolve()
    preferred = safe_directory(repo, history_dir) if history_dir is not None else None
    registered = find_registered(repo, thread_id, preferred=preferred)
    registration = {"status": "registered" if registered else "unregistered"}
    if registered is not None:
        registration["history_dir"] = str(registered.relative_to(repo))
    local_mode = "not_inspected" if rollout is not None else "unresolved"
    try:
        if rollout is None:
            local_mode = paginated_source_mode(thread_id)
        if local_mode == "paginated":
            _, info = load_paginated_source(thread_id)
            source = {"status": "available", "source_selection": "paginated_history",
                      "source_kind": info["source_kind"], "identity_validated": False}
        else:
            resolve_rollout(thread_id, rollout)
            source = {"status": "available", "candidate_count": 1,
                      "source_selection": "supplied_rollout" if rollout is not None else "exact_id_discovery",
                      "identity_validated": False}
    except HistoryError as exc:
        source = {"status": "unavailable" if exc.code == "source_unavailable" else "rejected",
                  "error_code": exc.code, "error": str(exc), "details": exc.details}
    source["local_thread_history_mode"] = local_mode
    if local_mode == "absent" and source["status"] == "unavailable":
        source["next_step"] = (
            "No exact local Codex thread metadata or JSONL source was found. "
            "A completion hook cannot create that source. Obtain this exact "
            "conversation through a supported app history reader or an authentic "
            "export; do not substitute another thread or reconstruct source records."
        )
    return {"status": "diagnostic", "thread_id": thread_id, "read_only": True,
            "capture_performed": False, "registration": registration, "source": source,
            "source_contract": {
                "format": "Explicit JSONL override, otherwise the recorded history mode: canonical paginated SQLite when marked, exact-id JSONL discovery otherwise",
                "public_text": "event_msg/item_completed UserMessage or AgentMessage with exact thread, turn and message IDs; text only; assistant commentary or final_answer",
                "final_capture": "Real terminal final_answer and task_complete for the exact requested turn",
                "validation": "Available is source discovery only; public prefix and capture integrity checks still apply. An unavailable marked-paginated source never falls back to a retained JSONL",
                "unsupported_stores": "Remote-only histories and unverified schemas require a separately verified exporter; no metadata or public text is synthesized"}}


def parser():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--repo", type=Path, default=Path(__file__).resolve().parents[1])
    p.add_argument("--thread-id")
    p.add_argument("--rollout", type=Path)
    p.add_argument("--source-home", type=Path, help="Read an explicit copied paginated Codex database pair")
    p.add_argument("--history-dir", help="Explicit repository-relative destination; needed with --title to opt in a new chat")
    p.add_argument("--title")
    p.add_argument("--reconcile-creation-time", nargs=2, metavar=("OLD_ISO", "NEW_ISO"),
                   help="Audit one exact paginated metadata timestamp revision; preserve original creation and all archive guards")
    p.add_argument("--hook", action="store_true", help="Read a Stop or UserPromptSubmit hook input from stdin; never block the conversation")
    p.add_argument("--after-turn", help="Require the real public final answer and completion record of this exact turn")
    p.add_argument("--wait-seconds", type=float, default=60)
    p.add_argument("--defer", action="store_true", help="Launch a single bounded, detached exact-turn refresh worker")
    p.add_argument("--diagnose", action="store_true", help="Report registration, rollout availability and the supported source contract without capturing")
    p.add_argument("--result-file", type=Path, help=argparse.SUPPRESS)
    return p


def run_bounded(args):
    deadline = time.monotonic() + args.wait_seconds
    while True:
        try:
            return refresh_once(args.repo, args.thread_id, args.rollout, args.history_dir, args.title, args.after_turn, lock_wait_seconds=min(5, max(0, deadline - time.monotonic())), user_turn=getattr(args, "user_turn", None), reconcile_creation_time=getattr(args, "reconcile_creation_time", None), source_home=getattr(args, "source_home", None))
        except SourcePending as exc:
            if time.monotonic() >= deadline:
                raise SourcePending("The bounded refresh ended before the requested real source records were fully available: " + str(exc), code=exc.code, details={**exc.details, "wait_seconds": args.wait_seconds}) from exc
            time.sleep(min(0.25, max(0, deadline - time.monotonic())))


def main(argv=None):
    args = parser().parse_args(argv)
    hook = args.hook
    try:
        if args.reconcile_creation_time is not None and (hook or args.defer or args.diagnose or args.rollout or args.after_turn):
            raise HistoryError("Creation reconciliation is an explicit immediate repair, not a hook, deferred, diagnostic, override or turn-gated action")
        if args.source_home is not None and any((hook, args.defer, args.diagnose, args.rollout, args.reconcile_creation_time)):
            raise HistoryError("--source-home is for immediate capture from a copied paginated database pair")
        if not math.isfinite(args.wait_seconds) or not 0 <= args.wait_seconds <= 120:
            raise HistoryError("--wait-seconds must lie between 0 and 120")
        if hook:
            try:
                payload = json.load(sys.stdin)
            except ValueError as exc:
                raise HistoryError("The hook input is not valid JSON") from exc
            if not isinstance(payload, dict) or payload.get("hook_event_name") not in {"Stop", "UserPromptSubmit"}:
                raise HistoryError("Only Stop and UserPromptSubmit hook events are supported")
            ident = payload.get("session_id")
            if not isinstance(ident, str) or not ident:
                raise HistoryError("The hook has no exact session id")
            if args.thread_id and args.thread_id != ident:
                raise HistoryError("The hook session id disagrees with --thread-id")
            args.thread_id = ident
            supplied = payload.get("transcript_path")
            if args.rollout and supplied and args.rollout.resolve() != Path(supplied).expanduser().resolve():
                raise HistoryError("The hook transcript path disagrees with --rollout")
            if supplied:
                if not isinstance(supplied, str):
                    raise HistoryError("The hook transcript path is invalid")
                args.rollout = Path(supplied)
            if payload["hook_event_name"] == "Stop":
                turn = payload.get("turn_id")
                if not isinstance(turn, str) or not turn:
                    raise HistoryError("The Stop hook has no exact turn id")
                if args.after_turn and args.after_turn != turn:
                    raise HistoryError("The hook turn disagrees with --after-turn")
                args.after_turn = turn
            else:
                turn = payload.get("turn_id")
                if not isinstance(turn, str) or not turn:
                    raise HistoryError("The UserPromptSubmit hook has no exact turn id")
                args.user_turn = turn
            # last_assistant_message is deliberately never used or synthesized.
        if not args.thread_id:
            raise HistoryError("--thread-id is required outside hook mode")
        if not isinstance(args.thread_id, str) or not re.fullmatch(r"[A-Za-z0-9_-]{1,128}", args.thread_id):
            raise HistoryError("A valid exact conversation id is required")
        if args.diagnose:
            if hook or args.defer or args.title or args.after_turn or args.result_file:
                raise HistoryError("--diagnose cannot be combined with hook, deferred capture, title or turn gates")
            result = diagnose_source(args.repo, args.thread_id, args.rollout, args.history_dir)
        elif args.defer:
            if hook or not args.after_turn:
                raise HistoryError("--defer requires an exact --after-turn outside hook mode")
            # Fail on known mode/JSONL selection errors now. Paginated rows and
            # exact completion are validated by the worker, after launch.
            try:
                if args.rollout is not None or paginated_source_mode(args.thread_id) != "paginated":
                    resolve_rollout(args.thread_id, args.rollout)
            except SourcePending:
                pass
            directory = Path(tempfile.mkdtemp(prefix="chat-history-refresh-result-"))
            result_file = directory / "result.json"
            command = [sys.executable, str(Path(__file__).resolve()), "--repo", str(args.repo.resolve()), "--thread-id", args.thread_id, "--after-turn", args.after_turn, "--wait-seconds", str(args.wait_seconds), "--result-file", str(result_file)]
            if args.rollout is not None:
                command.extend(["--rollout", str(args.rollout.expanduser().absolute())])
            for flag, value in (("--history-dir", args.history_dir), ("--title", args.title)):
                if value is not None:
                    command.extend([flag, value])
            child = subprocess.Popen(command, stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True, close_fds=True)
            result = {"status": "deferred", "pid": child.pid, "thread_id": args.thread_id, "turn_id": args.after_turn, "result_file": str(result_file), "wait_seconds": args.wait_seconds}
        else:
            result = run_bounded(args)
        if args.result_file:
            if args.result_file.is_symlink():
                raise HistoryError("The worker result file is a symbolic link")
            args.result_file.write_bytes(json_bytes(result))
        print("{}" if hook else json.dumps(result, ensure_ascii=False))
        return 0
    except Exception as exc:
        detail = str(exc) if isinstance(exc, (HistoryError, OSError, ValueError, TypeError)) else "Unexpected refresh failure (" + type(exc).__name__ + ")"
        code = exc.code if isinstance(exc, HistoryError) else "io_error" if isinstance(exc, OSError) else "validation_failed"
        result = {"status": "failed", "error": detail, "error_code": code,
                  "details": exc.details if isinstance(exc, HistoryError) else {}}
        if args.result_file and not args.result_file.is_symlink():
            try:
                args.result_file.write_bytes(json_bytes(result))
            except OSError:
                pass
        if hook:
            print(json.dumps({"systemMessage": "Chat-history refresh warning [" + code + "]: " + detail}))
            return 0
        print(json.dumps(result), file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
