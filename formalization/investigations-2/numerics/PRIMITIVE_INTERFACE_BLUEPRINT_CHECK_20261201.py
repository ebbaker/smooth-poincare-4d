"""Replay both rendered Lean blueprints against their sources and indexes.

Prepared for Edward B. Baker III with OpenAI Codex, 1 December 2026
(America/New_York). Baseline 6945e9e9 and the relative-boundary working tree.
Exact serving settings unavailable. Run from any directory after both builds.
"""

import argparse
import hashlib
import json
import re
import subprocess
from collections import deque
from dataclasses import dataclass
from html import unescape
from pathlib import Path


PACKAGE = Path(__file__).resolve().parents[2]
STATEMENT = re.compile(
    r"\\begin\{(definition|lemma|theorem|proposition|corollary|openproblem)\}"
    r"(.*?)\\end\{\1\}(?:\s*\\begin\{proof\}(.*?)\\end\{proof\})?", re.S,
)
WRAPPER = re.compile(r'<div class="\w+_thmwrapper[^\"]*" id="([^\"]+)">')
LEAN_LINK = re.compile(r'<a href="([^\"]+)" class="lean_decl">([^<]+)</a>')
GRAPH_MODAL = re.compile(r'<div class="dep-modal-container" id="([^\"]+)_modal">')
GRAPH_CHAPTER_LINK = re.compile(r'<a class="latex_link" href="([^\"]+)">LaTeX</a>')
LEAN_SHORTCUT = re.compile(r'<a class="lean_link lean_decl" href="([^\"]+)">Lean</a>')
PDF_NAMES = r"""
/destNames {
  oforce dup /Names known
    { /Names get oforce 0 2 2 index length 1 sub { 1 index exch get oforce = } for pop }
    { /Kids get oforce { destNames } forall }
  ifelse
} bind def
BlueprintPDF (r) file runpdfbegin
Trailer /Root get oforce /Names get oforce /Dests get destNames quit
"""


@dataclass(frozen=True)
class Statement:
    kind: str
    checked: bool
    proof_checked: bool
    has_proof: bool
    declarations: frozenset
    dependencies: tuple


def read_source(path):
    source = re.sub(r"(?<!\\)%[^\n]*", "", path.read_text(encoding="utf-8"))
    return re.sub(
        r"\\input\{([^}]+)\}", lambda item: read_source(path.parent / (item[1] + ".tex")), source
    )


def argument_items(source, command):
    return frozenset(
        item.strip()
        for value in re.findall(r"\\" + command + r"\{([^}]+)\}", source)
        for item in value.split(",")
    )


def has_checkmark(source):
    return bool(re.search(r"\\(?:leanok|mathlibok)\b", source))


def read_statements(source):
    statements = {}
    for kind, body, proof in STATEMENT.findall(source):
        labels = argument_items(body, "label")
        if not labels:
            continue
        label, = labels
        assert label not in statements, label
        statements[label] = Statement(
            kind, has_checkmark(body), has_checkmark(proof), bool(proof),
            argument_items(body, "lean") | argument_items(proof, "lean"),
            tuple(argument_items(body, "uses")) + tuple(argument_items(proof, "uses")),
        )
    return statements


def split_blocks(html, pattern):
    blocks = list(pattern.finditer(html))
    for index, block in enumerate(blocks):
        end = blocks[index + 1].start() if index + 1 < len(blocks) else len(html)
        yield block[1], html[block.end():end]


def read_pdf_destinations(directory):
    pdf = directory / "print/print.pdf"
    args = ["gs", "-q", "-dNOPAUSE", "-dBATCH"]
    subprocess.run(args + ["-dPDFSTOPONERROR", "-sDEVICE=nullpage", str(pdf)], check=True)
    listing = subprocess.run(
        args + ["-dNEWPDF=false", "-dNODISPLAY", "-dNOSAFER", "-sBlueprintPDF=" + str(pdf),
                "-c", PDF_NAMES], check=True, capture_output=True, text=True,
    )
    return set(listing.stdout.splitlines())


def verify_source_links(directory, links):
    by_module = {}
    for href, declaration in links:
        if not declaration.startswith(("SmoothPoincare.", "FirstOrderTwistor.", "SectionsAndConnections.")):
            continue
        module_page, anchor = href.split("#")
        by_module.setdefault(module_page, set()).add((anchor, declaration))
    for module_page, expected in by_module.items():
        index = Path(*module_page.removesuffix(".html").split(".")).with_suffix(".ilean")
        declarations = json.loads((PACKAGE / ".lake/build/lib/lean" / index).read_text())["decls"]
        listing = (directory / "web" / module_page).read_text(encoding="utf-8")
        for anchor, declaration in expected:
            assert anchor == "L" + str(declarations[declaration][4] + 1), declaration
            assert f'id="{anchor}"' in listing, (module_page, anchor)


def reachable(start, end, successors):
    visited = {start}
    queue = deque([start])
    while queue:
        node = queue.popleft()
        for successor in successors.get(node, ()):
            if successor == end:
                return True
            if successor not in visited:
                visited.add(successor)
                queue.append(successor)
    return False


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def verify(directory):
    source = read_source(directory / "src/content.tex")
    statements = read_statements(source)
    assert statements
    destinations = read_pdf_destinations(directory)
    preamble_path = directory / "print/print.aux"
    aux = preamble_path.read_text(encoding="utf-8")
    pdf_anchors = dict(re.findall(r"^\\newlabel\{([^}]+)\}\{.*\{([^{}]+)\}\{\}\}$", aux, re.M))
    chapter_labels = {}
    chapter_links = set()
    chapter_ids = {}
    for page in sorted((directory / "web").glob("*.html")):
        if not page.name.startswith(("sec-", "sect")):
            continue
        html = page.read_text(encoding="utf-8")
        chapter_ids[page.name] = set(re.findall(r'\bid="([^\"]+)"', html))
        for label, body in split_blocks(html, WRAPPER):
            assert label not in chapter_labels, label
            chapter_labels[label] = (page.name, "✓" in body.split('class="thm_header_hidden_extras"')[0])
        chapter_links.update((unescape(href), unescape(name)) for href, name in LEAN_LINK.findall(html))

    graph_file = directory / "web/dep_graph_document.html"
    graph_html = graph_file.read_text(encoding="utf-8")
    dot = graph_html.split(".renderDot(`", 1)[1].split("`)", 1)[0].replace(r"\t", " ")
    node_info = dict(re.findall(r'(?<!-> )"([^\"]+)"\s*\[([^\]]+)\];', dot))
    edges = set(re.findall(r'"([^\"]+)"\s*->\s*"([^\"]+)"', dot))
    graph_links = set()
    graph_modals = dict(split_blocks(graph_html, GRAPH_MODAL))
    assert set(graph_modals) == set(node_info), "graph nodes and their modal records disagree"
    for label, modal in graph_modals.items():
        chapter_link, = GRAPH_CHAPTER_LINK.findall(modal)
        page, anchor = chapter_link.split("#")
        assert anchor == label and label in chapter_ids[page], chapter_link
        links = {(unescape(href), unescape(name)) for href, name in LEAN_LINK.findall(modal)}
        for href in LEAN_SHORTCUT.findall(modal):
            declaration, = statements[label].declarations
            links.add((unescape(href), declaration))
        assert {name for _, name in links} == statements[label].declarations, label
        graph_links.update(links)
    successors = {}
    for earlier, later in edges:
        successors.setdefault(earlier, set()).add(later)
    assert all(not reachable(node, node, successors) for node in node_info), "dependency graph cycle"

    expected_names = set().union(*(item.declarations for item in statements.values()))
    assert {name for _, name in chapter_links} == expected_names, "chapter Lean links"
    assert graph_links == chapter_links, "graph Lean links differ from chapter links"
    verify_source_links(directory, chapter_links)
    labels = argument_items(source, "label")
    for label in labels:
        assert pdf_anchors[label] in destinations, (label, pdf_anchors[label])
        assert sum(label in ids for ids in chapter_ids.values()) == 1, label
    status = {}
    checked_relations = 0
    for label, item in statements.items():
        page, html_checked = chapter_labels[label]
        assert html_checked == (item.checked and (item.proof_checked or not item.has_proof)), label
        attributes = dict(re.findall(r'(\w+)=("[^\"]*"|[^,\s]+)', node_info.get(label, "")))
        border = attributes.get("color", "").strip('"')
        fill = attributes.get("fillcolor", "").strip('"')
        if label in node_info:
            assert (border in {"green", "darkgreen"}) == item.checked, label
            if item.kind != "definition":
                assert (fill in {"#9CEC8B", "#1CAC78"}) == item.proof_checked, label
        for dependency in item.dependencies:
            assert reachable(dependency, label, successors), (dependency, label)
            checked_relations += 1
        status[label] = {
            "statement_checked": item.checked, "proof_checked": item.proof_checked,
            "html_combined_checkmark": html_checked, "graph_present": label in node_info,
            "graph_border": border or None, "graph_fill": fill or None, "chapter": page,
            "pdf_destination": pdf_anchors[label], "lean_declarations": sorted(item.declarations),
        }

    return {
        "source_labels_with_html_and_pdf_anchors": len(labels),
        "theorem_labels_and_pdf_destinations": len(statements),
        "graph_vertices": len(node_info), "graph_edges": len(edges),
        "declared_dependency_relations_reachable": checked_relations,
        "chapter_distinct_lean_links": len(chapter_links),
        "graph_distinct_lean_links": len(graph_links),
        "sha256": {
            "print/print.pdf": digest(directory / "print/print.pdf"),
            "print/print.aux": digest(preamble_path),
            "web/dep_graph_document.html": digest(graph_file),
            "combined_content_source": hashlib.sha256(source.encode()).hexdigest(),
        },
        "status": status,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("edition", choices=["blueprint", "blueprint-2"])
    args = parser.parse_args()
    receipt = verify(PACKAGE / args.edition)
    print(json.dumps(receipt, indent=2, ensure_ascii=False, sort_keys=True))


if __name__ == "__main__":
    main()
