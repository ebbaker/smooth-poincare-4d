"""Check the rendered two-edition marks and the frozen E54 scopes.

Prepared for Edward B. Baker III with OpenAI Codex, 1 December 2026
(America/New_York), on 7c644ba. Serving model and effort are unavailable.
This bounded E replay runs after rendering both editions from the pinned Lake build.
"""

import argparse
import json
import re
import subprocess
from html import unescape
from pathlib import Path
from unicodedata import normalize

from PRIMITIVE_INTERFACE_BLUEPRINT_CHECK_20261201 import PACKAGE, verify


FROZEN_INPUT = "7c644bae2097f30f5104440219840d1a2682b4d7"
SCOPE = {
    "blueprint": {
        "frozen": "FIRST",
        "checked": (
            "prop:ed54-relative-trace",
            "prop:ed54-widened-switch",
            "prop:ed54-measured-cap",
        ),
        "unmarked": (
            "prob:ed07-universal-entry",
            "prob:ed07-entered-recognition",
            "thm:ed05-bour-attainment",
        ),
        "rendered_phrases": (
            "relative trace of the returned framed tube",
            "widening the marked switch",
            "through the physical cap transition",
            "recognition of every entered smooth type",
        ),
    },
    "blueprint-2": {
        "frozen": "SECOND",
        "checked": (
            "m2:pole-single-weight-gluing",
            "m2:pole-tail-row-smallness",
            "m2:pole-cylinder-schur-tails",
            "m2:pole-one-sided-weight",
            "m2:pole-directional-inverse",
            "m2:pole-period-inverse",
            "m2:est-interface-transfer",
            "m2:est-pole-contraction",
            "m2:est-corner-gram",
            "m2:boundary-minimum",
            "m2:zero-outward-collar",
        ),
        "unmarked": (
            "m2:pole-classical-single-weight",
            "m2:pole-frozen-cylinder-inverse",
            "m2:pole-weighted",
            "m2:pole-space",
            "m2:pole-recognition",
            "m2:est-first-cap-sign",
            "m2:zero-average",
            "m2:zero-exterior",
            "m2:zero-prepared-ball",
            "m2:zero-action",
            "m2:zero-relative-filling",
            "m2:universal",
        ),
        "rendered_phrases": (
            "classical Fredholmness at one marked weight",
            "Fredholm gluing on the original complex atlas",
            "uniform tail error in the physical rows",
            "scalar tail integrals on the full logarithmic line",
            "written inverse on the full frozen cylinder",
            "one-sided comparisons",
            "two directional hypotheses",
            "two-direction Gram projection",
            "two overlapping compact dual potentials",
            "29,856,500,000",
            "closed comparison segment",
            "positive enclosing sphere",
        ),
    },
}
MARK_KEYS = ("statement_checked", "proof_checked", "html_combined_checkmark")


def normalized_text(value):
    return " ".join(normalize("NFKC", value).replace("{,}", ",").casefold().split())


def rendered_scope(directory, phrases):
    pdf = subprocess.check_output(
        ["gs", "-q", "-dNOPAUSE", "-dBATCH", "-sDEVICE=txtwrite", "-sOutputFile=-",
         str(directory / "print/print.pdf")],
    )
    pdf_text = normalized_text(pdf.decode("utf-8", errors="replace")).replace(" ", "")
    chapters = (
        page.read_text(encoding="utf-8") for page in (directory / "web").glob("*.html")
        if page.name.startswith(("sec-", "sect"))
    )
    chapter_text = normalized_text(unescape(re.sub(r"<[^>]*>", " ", " ".join(chapters))))
    for phrase in phrases:
        normalized = normalized_text(phrase)
        assert normalized.replace(" ", "") in pdf_text, (directory.name, "PDF", phrase)
        assert normalized in chapter_text, (directory.name, "HTML", phrase)
    return phrases


def verify_scope(edition):
    scope = SCOPE[edition]
    directory = PACKAGE / edition
    receipt = verify(directory)
    status = receipt.pop("status")
    frozen_path = Path(__file__).with_name(
        f"PRIMITIVE_INTERFACE_{scope['frozen']}_BLUEPRINT_20261201.json",
    )
    frozen = json.loads(frozen_path.read_text(encoding="utf-8"))["status"]
    for label, previous in frozen.items():
        assert all(status[label][key] == previous[key] for key in MARK_KEYS), label
        assert status[label]["lean_declarations"] == previous["lean_declarations"], label

    for label in scope["checked"]:
        node = status[label]
        assert all(node[key] for key in MARK_KEYS) and node["graph_present"], label
        assert node["lean_declarations"], label

    for label in scope["unmarked"]:
        node = status[label]
        assert not any(node[key] for key in MARK_KEYS) and node["graph_present"], label
        assert not node["lean_declarations"], label

    expected_new = set(scope["checked"] + scope["unmarked"]) - frozen.keys()
    assert status.keys() - frozen.keys() == expected_new, "unexpected new labels"

    receipt.update({
        "edition": edition,
        "frozen_input": FROZEN_INPUT,
        "inherited_labels_preserving_marks_and_declarations": len(frozen),
        "scope_phrases_in_pdf_and_html": rendered_scope(
            directory, scope["rendered_phrases"],
        ),
        "selected_open_or_unmarked": {label: status[label] for label in scope["unmarked"]},
        "selected_checked": {label: status[label] for label in scope["checked"]},
    })
    return receipt


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("edition", choices=SCOPE)
    args = parser.parse_args()
    print(json.dumps(verify_scope(args.edition), indent=2, ensure_ascii=False, sort_keys=True))


if __name__ == "__main__":
    main()
