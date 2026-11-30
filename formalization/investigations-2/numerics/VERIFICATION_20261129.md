# Verification of the first activated master-2 milestone

29 November 2026 (America/New_York), prepared for Edward B. Baker III with
OpenAI Codex assistance. Actual lead serving model/effort unavailable. Baseline
`11a908aed71c3aba96fe299eae1ff10991d3ddf7`; manuscript and DEC input hashes
matched the [register](../research-progress/REGISTER.md#source-versions) at intake.
The pinned Lean, mathlib and DifferentialGeometry revisions were preserved.

## Public Lean verification

From `formalization/`, `lake build` exited 0 with 12124 jobs. The six added
modules are exported through `SmoothPoincare.lean`. Running
`lake env lean investigations-2/numerics/PUBLIC_IMPORT_AUDIT_20261129.lean`
exited 0. The [audit source](PUBLIC_IMPORT_AUDIT_20261129.lean) imports only
the public module and pairs `#check` with `#print axioms` for 41 declarations.
The [verbatim output](PUBLIC_IMPORT_AUDIT_20261129.txt) contains exactly 40
standard triples (`propext`, `Classical.choice`, `Quot.sound`) and one empty
list (`MarkedPuncture`). There is no `sorryAx` or project axiom. Definitions
and conditional theorems retain the premises in their displayed types.

The [non-author review](../reviews/MILESTONE_REVIEW_20261129.md) independently
recomputed the mathematical implications, checked specializations and actual
axiom output, and inspected the final public-import receipt. It also proved
integrability of all three kernel integrands in a separate Lean replay.
The final [machine-readable receipt](MILESTONE_CHECKS_20261129.json) records
module hashes and the audit hash. No tests of unrelated tooling were run.

## Blueprint verification

From the repository root, `make -C formalization/blueprint-2` exited 0 after
the final source edits, producing the 12-page PDF and HTML. The web target
also reran the full Lake build successfully. Six statements (one definition
and five lemmas) and five corresponding proof environments are marked
separately. Thirteen linked Lean declarations all occur in the public audit.
The generated dependency graph has 42 nodes and 51 distinct edges and is
acyclic. Every graph chapter/source link resolves to its actual HTML anchor.
The full A1, A2, signed-bound/current/surface applications and Z have not been
marked as proved.

## Repository checks and boundaries

`git diff --check -- formalization` passed; the toolchain, manifest and Lake
configuration have no diff. `python3 tools/check_repository_hygiene.py` passed
with 25 branches, 34668 relative links and no errors. The packet's size,
whitespace and admission scan also passed. An earlier hygiene run saw a
temporarily missing return link in concurrent scientific work; the final run
above resolved it without changes by this formalization task. No commits or
manuscript snapshots were made. The original activation prompt was retained
and linked to a new continuation, and concurrent scientific edits outside the
formalization were left with their existing owners.

The final source comparison detected DEC's added R8 coordination entry.
The parent register records its observed hash and M2F-B03 disposition: new
scientific packets are pending, while the manuscript and accepted formal
statements have not changed. The intake snapshot is retained rather than
silently replacing its provenance.

The chat was registered once with its actual thread ID and title in the
formalization's chat directory. In-turn refresh captures only completed
public text. A final bounded deferred capture is arranged for the verified
current turn; launch alone does not certify that the final reply was captured.
