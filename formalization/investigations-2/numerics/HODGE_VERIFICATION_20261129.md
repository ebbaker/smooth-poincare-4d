# Verification · covariant Hodge and marked transport milestone

29 November 2026 (America/New_York), prepared for Edward B. Baker III with
OpenAI Codex assistance. Actual lead serving model/effort unavailable.
Baseline `11a908aed71c3aba96fe299eae1ff10991d3ddf7`; manuscript hash and
Lean/mathlib/DifferentialGeometry pins unchanged. Bounded helpers were
configured Sol 6.2/ultra and the non-author reviewer Astra 6.2/ultra.
[Machine-readable receipt](HODGE_MILESTONE_CHECKS_20261129.json).

## Public types and axioms

`lake build` passed with 12130 jobs. [Build log](HODGE_LAKE_BUILD_20261129.txt).
The five new modules are exported through `SmoothPoincare.lean`.
`lake env lean investigations-2/numerics/PUBLIC_HODGE_AUDIT_20261129.lean`
passed against the completed public build. The [audit source](PUBLIC_HODGE_AUDIT_20261129.lean)
has only `import SmoothPoincare`; it checks all 37 named nonprivate
declarations and prints each actual axiom list. Every list is exactly
`propext`, `Classical.choice`, `Quot.sound`. The [verbatim output](PUBLIC_HODGE_AUDIT_20261129.txt)
has SHA-256 `f4d870f146261431fdb4eba2d965ae29cb90f586f9274315918dc4115526509a`.

The non-author reviewer independently replayed that public audit and obtained
identical output, checked determinant ±1 and the missing factorial by
coordinate evaluation, reconstructed the actual inversion factor by
multilinearity and specialized anticommutation to an anti-self-dual input.
The [review](../reviews/HODGE_MILESTONE_REVIEW_20261129.md) accepts the five
modules with the explicit primitive hypotheses. A fresh public replay of
the first milestone's 41 declarations also passed and is byte-identical to
its original saved output (`38d5b568a374adbcb252513acfd63c05a1178c4c3276997949a8252f5264b549`).
Thus all 78 named milestone declarations are checked against the current
public import, with no `sorryAx` or project axiom. Earlier evidence files
were preserved. An initial new audit ran before the public object finished
building and failed; the successful stored audit above is the subsequent
completed-build run.

## Blueprint rebuild

`make -C formalization/blueprint-2` passed. Its web target reran the full
12130-job Lake build and produced the HTML alongside the 13-page PDF.
[Build log](HODGE_BLUEPRINT_BUILD_20261129.txt). The five new local lemmas
have separate checked statement and proof marks. In total there are 11
checked statements (one definition and ten lemmas) and ten checked proofs.
All 26 linked Lean declarations belong to the public audits.

The graph has 47 nodes, 55 distinct declared dependencies and 45 edges in
its rendered graph; the latter omits transitively redundant dependencies.
The rendered graph is acyclic. All 68 chapter/source links in the graph
resolve to their actual generated HTML anchors. This receipt distinguishes
declared dependencies from rendered edges explicitly. The full pole-space,
recognition/equivalence, universal existence and signed genus nodes have no
Lean verification marks.

## Remaining geometric scope

The canonical equivalence works in every degree on finite-dimensional real
normed spaces. Its actual DifferentialForm value comparison is for the
four-dimensional PoleModel. The Hodge operation is smooth in the form
argument at a fixed supplied scale. Pullback naturality assumes preservation
of its dual metric; the inversion theorem retains this condition for the
reflection and the exact two-slot factor |y|⁻⁴. Smooth dependence on varying
metric/volume, normalized star-square, eigenspace ranks, bundle transitions,
normal-chart instantiation and conformal scale comparison remain unproved.
A1's full growth-space existence/exhaustion, A2's global marked punctured map,
weighted estimates, cap/relative splitting and Z are not inferred.

Route 05 preserves an actual smooth embedding, its boundary preimage and
supplied product equations. It constructs a continuous reflected radial map
into the actual complement. Its smooth oriented collar, shell transfer,
standard return, genus minimum and strict signed genus conclusion remain
open. The original source, pole and scale were retained. All edits remain
uncommitted; concurrent scientific changes keep their separate owners.

## Repository and capture verification

`git diff --check -- formalization` passed. The Lean toolchain, manifest and
Lake configuration have no changes. The master-2 sources contain no `sorry`,
`admit` or project `axiom` declaration. `python3 tools/check_repository_hygiene.py`
passed with 25 branches, 35075 relative links and zero errors. Every declared
blueprint dependency also has a path in the rendered graph, with no rendered
edge outside the declared dependency set. No unrelated test suite was run.

The authentic canonical chat registration was refreshed at turn start,
including the preceding final reply. The final repository action refreshes
completed public text and launches the bounded capture for verified current
turn `01a22a2f-0ca7-7b91-8afd-078672619ccc`. The launch itself cannot establish
capture of the not-yet-sent final reply. No planned response is written as
history; no capture hook, schedule or raw export is added to Git.
