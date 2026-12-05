"""Run the frozen E01b skein-rank tests using the verified KnotJob JAR."""

import argparse
from collections import Counter, defaultdict
import hashlib
import json
from pathlib import Path
import re
import runpy
import subprocess
import tempfile
import time


HERE = Path(__file__).resolve().parent
E01A = runpy.run_path(str(HERE.parent / "01_basepoint.py"))
JAR_SHA = "b63daf5f689660a276ed37bbca3393cb26fe62e097427cdd599647b874304718"


def compact(data):
    return json.dumps(data, separators=(",", ":")).encode()


def sha(data):
    return hashlib.sha256(data).hexdigest()


def smooth(pd, crossing, bit):
    rows = [row[:] for row in pd]
    row = rows.pop(crossing)
    pairs = (((0, 1), (2, 3)), ((0, 3), (1, 2)))[bit]
    reps = {label: label for row in pd for label in row}
    for a, b in pairs:
        old, new = reps[row[a]], reps[row[b]]
        reps = {label: new if rep == old else rep for label, rep in reps.items()}
    reduced = [[reps[label] for label in row] for row in rows]
    seen = {label for row in reduced for label in row}
    return reduced, len(set(reps.values()) - seen)


def orientations(pd):
    ends = defaultdict(list)
    for row, labels in enumerate(pd):
        for port, label in enumerate(labels):
            ends[label].append((row, port))
    if any(len(pair) != 2 for pair in ends.values()):
        raise ValueError("PD has unmatched half-edges")
    adjacent = {port: other for a, b in ends.values() for port, other in ((a, b), (b, a))}
    remaining = set(adjacent)
    incoming = set()
    starts = []
    while remaining:
        start = min(remaining)
        starts.append(start)
        current = start
        while True:
            row, port = current
            exit_port = (row, (port + 2) % 4)
            incoming.add(current)
            remaining.remove(current)
            remaining.remove(exit_port)
            current = adjacent[exit_port]
            if current == start:
                break
    # KnotJob Link.allCrossingSigns for native local crossing code +1.
    signs = [1 if ((i, 1) in incoming) == ((i, 2) in incoming) else -1
             for i in range(len(pd))]
    return starts, signs


def native(pd, loops):
    starts, signs = orientations(pd)
    seen = set()
    unused = list(range(len(pd)))
    order = []
    while unused:
        def overlap(index):
            flags = [label in seen for label in pd[index]]
            if flags in ([True, False, True, False], [False, True, False, True]):
                return 0
            return sum(flags)

        index = max(unused, key=overlap)
        order.append(index)
        unused.remove(index)
        seen.update(pd[index])
    lookup = {label: i + 1 for i, label in enumerate(sorted(seen))}
    paths = ",".join(str(lookup[label]) for i in order for label in pd[i])
    start_pairs = [(order.index(row), port) for row, port in starts]
    start_fields = ",".join(str(x) for pair in start_pairs for x in pair)
    data = f"0:Diagram\n2:{loops}" + ",1" * len(pd) + f"\n3:{paths}\n9:{start_fields}\n"
    return data, {"loops": loops, "starts": starts, "signs": signs, "row_order": order}


def unlink(components):
    ranks = Counter({(0, 0): 1})
    for _ in range(components):
        new = Counter()
        for (h, q), dim in ranks.items():
            new[h, q + 1] += dim
            new[h, q - 1] += dim
        ranks = new
    return ranks


def kh(pd, loops, label, args, log, deadline=None):
    data, metadata = native(pd, loops)
    entry = {"label": label, "pd": pd, **metadata}
    log.append(entry)
    if not pd:
        entry["status"] = "exact crossingless"
        return unlink(loops), metadata["signs"]
    timeout = 90 if deadline is None else min(90, deadline - time.monotonic())
    if timeout <= 0:
        raise TimeoutError("Candidate time budget exhausted")
    with tempfile.TemporaryDirectory(prefix="cet-skein-") as work:
        name = "input.kjb"
        (Path(work) / name).write_text(data)
        cmd = [args.java, "-Xmx1536m", "-XX:ActiveProcessorCount=2",
               "-XX:+ExitOnOutOfMemoryError", "-Djava.awt.headless=true",
               "-jar", args.jar, name, "-ku2", "-nf"]
        entry["input_sha256"] = sha(data.encode())
        start = time.monotonic()
        try:
            job = subprocess.run(cmd, cwd=work, text=True, capture_output=True, timeout=timeout)
        except subprocess.TimeoutExpired as exc:
            entry.update(status="timeout", seconds=round(time.monotonic() - start, 3))
            raise TimeoutError(f"{label}: KnotJob timeout") from exc
        entry.update(exit=job.returncode, seconds=round(time.monotonic() - start, 3),
                     stdout=job.stdout, stderr=job.stderr)
        match = re.search(r"^Unreduced Khovanov Homology mod 2 : (.+)$", job.stdout, re.M)
        if job.returncode or not match:
            raise ValueError(f"{label}: KnotJob failed or omitted the rank table")
        entry["status"] = "completed"
        print(f"{label}: {entry['seconds']} s, signs {metadata['signs'].count(1)}+"
              f"/{metadata['signs'].count(-1)}-, detached circles {loops}", flush=True)
        return E01A["read_polynomial"](match.group(1)), metadata["signs"]


def shift(ranks, signs, parent_signs, bit):
    dh = bit + signs.count(-1) - parent_signs.count(-1)
    dq = bit + parent_signs.count(1) - 2 * parent_signs.count(-1)
    dq -= signs.count(1) - 2 * signs.count(-1)
    return Counter({(h + dh, q + dq): d for (h, q), d in ranks.items()}), [dh, dq]


def reduced(unreduced):
    ranks = Counter()
    for h in {i for i, _ in unreduced}:
        support = [q for (i, q) in unreduced if i == h]
        for q in range(max(support), min(support) - 1, -2):
            dim = unreduced[h, q] - ranks[h, q + 1]
            if dim < 0:
                raise ValueError(f"Invalid reduction at {(h, q)}")
            if dim:
                ranks[h, q - 1] = dim
    reconstructed = Counter()
    for (h, q), dim in ranks.items():
        reconstructed[h, q - 1] += dim
        reconstructed[h, q + 1] += dim
    if reconstructed != unreduced:
        raise ValueError("Reduced ranks do not reconstruct the unreduced table")
    return ranks


def skein(one, parent, zero):
    # r(h,q) = ranks of A^h -> B^h -> C^h -> A^(h+1).
    result = {}
    support = set(one) | set(parent) | set(zero)
    for q in sorted({j for _, j in support}):
        row = [h for h, j in support if j == q]
        if sum((-1 if h % 2 else 1) * (parent[h, q] - one[h, q] - zero[h, q])
               for h in row) != 0:
            raise ValueError(f"Euler skein mismatch at q={q}")
        connecting = 0
        for h in range(min(row), max(row) + 1):
            a, b, c = one[h, q], parent[h, q], zero[h, q]
            x = a - connecting
            y = b - x
            connecting = c - y
            if not 0 <= x <= min(a, b) or not 0 <= y <= min(b, c) or not 0 <= connecting <= c:
                raise ValueError(f"Impossible exact ranks in {(h, q)} for {(a, b, c)}")
            result[h, q] = [x, y, connecting]
        if connecting:
            raise ValueError(f"Nonzero connecting map above support at q={q}")
    return result


def review_crossing(pd, crossings_signs, parent, i, args, runs, results, name, deadline=None):
    shifted = []
    shifts = []
    for bit in (0, 1):
        child, loops = smooth(pd, i, bit)
        rank, signs = kh(child, loops, f"{name}-{i}-{bit}", args, runs, deadline)
        table, change = shift(rank, signs, crossings_signs, bit)
        shifted.append(table)
        shifts.append(change)
    zero, one = shifted
    unreduced_tri = skein(one, parent, zero)
    reduced_tri = skein(reduced(one), reduced(parent), reduced(zero))
    outcome = {"name": name, "crossing": i, "shifts_0_1": shifts}
    for table, q, key in ((unreduced_tri, -1 if name == "9_42" else 1, "unreduced"),
                          (reduced_tri, 0, "reduced")):
        outcome[key] = {str(h): table.get((h, q), [0, 0, 0]) for h in range(-3, 2)}
    results.append(outcome)
    print(json.dumps(outcome), flush=True)
    return outcome


def archived_mirror(run):
    stdout = run["stdout"]
    free = E01A["read_polynomial"](re.search(r"^Integral unreduced Khovanov Homology : (.+)$", stdout, re.M)[1])
    torsion = Counter()
    for order, terms in re.findall(r"^Torsion of order (\d+) : (.+)$", stdout, re.M):
        if int(order) % 2 == 0:
            torsion.update(E01A["read_polynomial"](terms))
    ranks = free + torsion
    for (h, q), dim in torsion.items():
        ranks[h - 1, q] += dim
    return Counter({(-h, -q): dim for (h, q), dim in ranks.items()})


def detects_zero(outcome, parent, q, tag):
    exact = outcome[tag]
    return exact["-2"][0] == parent[-2, q] and exact["0"][0] == 0


def replay(args, receipt):
    runs, results = receipt["runs"], receipt["results"]
    literal = E01A["read_receipt"]("01_REVERSE_75_LITERAL.json")
    E01A["check_archived_controls"](literal, E01A["read_receipt"]("03_SQ2_CONTROL.json"))
    E01A["check_filtered_fixture"]()
    if sha(Path(args.jar).read_bytes()) != JAR_SHA:
        raise ValueError("Unexpected KnotJob JAR")
    curl = [[1, 1, 2, 2]]
    curl_kh, curl_signs = kh(curl, 0, "positive-curl", args, runs)
    if curl_signs != [1] or curl_kh != unlink(1):
        raise ValueError("Positive-curl parent failed")
    if [smooth(curl, 0, bit) for bit in (0, 1)] != [([], 2), ([], 1)]:
        raise ValueError("Positive-curl resolutions failed")
    review_crossing(curl, curl_signs, curl_kh, 0, args, runs, results, "curl")

    nine = literal["runs"]["knot_atlas_9_42"]
    nine_kh, nine_signs = kh(nine["pd"], 0, "9_42-parent", args, runs)
    expected_nine = Counter({(-h, -q): dim for (h, q), dim in archived_mirror(nine).items()})
    if nine_kh != expected_nine:
        raise ValueError("9_42 parent disagrees with the published-handed archive")
    outcome = review_crossing(nine["pd"], nine_signs, nine_kh, 0, args, runs, results, "9_42")
    if detects_zero(outcome, nine_kh, -1, "unreduced"):
        raise ValueError("9_42 calibration would kill its known nonzero square")
    print("Skein controls passed", flush=True)
    if args.controls_only:
        return

    archived = literal["runs"]["literal_75"]
    source = (E01A["ESD"] / archived["source_file"]).read_bytes()
    pd = json.loads(source)["pd"]
    if sha(compact(pd)) != E01A["PD_HASHES"]["literal_75"]:
        raise ValueError("Unexpected literal signed PD")
    # An odd cyclic rotation interchanges over- and underpasses, preserving row order.
    mirror = [row[1:] + row[:1] for row in pd]
    if orientations(mirror)[1] != [-sign for sign in orientations(pd)[1]]:
        raise ValueError("The mirror must negate each individual crossing sign")
    deadline = time.monotonic() + 600
    parent, signs = kh(mirror, 0, "#75-mirror", args, runs, deadline)
    if parent != archived_mirror(archived):
        raise ValueError("Mirror parent fails the complete archived UCT table")
    print("Complete mirror parent agrees with the archived table", flush=True)
    for i in range(8):
        outcome = review_crossing(mirror, signs, parent, i, args, runs, results, "#75", deadline)
        if detects_zero(outcome, parent, 1, "unreduced") or detects_zero(outcome, reduced(parent), 0, "reduced"):
            receipt["vanishing_certificate"] = i
            print(f"Crossing {i} certifies vanishing", flush=True)
            break


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--java", required=True)
    parser.add_argument("--jar", required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--controls-only", action="store_true")
    args = parser.parse_args()
    receipt = {"jar_sha256": JAR_SHA, "runs": [], "results": []}
    with args.output.open("x") as out:
        try:
            replay(args, receipt)
            receipt["status"] = "completed"
        except Exception as exc:
            receipt.update(status="stopped", reason=str(exc))
            raise
        finally:
            json.dump(receipt, out, indent=2)
            out.write("\n")


if __name__ == "__main__":
    main()
