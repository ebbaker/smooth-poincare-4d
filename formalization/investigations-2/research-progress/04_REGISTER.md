# 04 · M2F-CUT progress register

**R00 · Setup, 3 December 2026 (America/New_York).** Prepared for Edward B. Baker III with OpenAI Codex assistance. Exact serving variant and realized reasoning effort are unavailable. This is the sole register for the formal cut-changing family. Formal execution awaits activation. The scientific pilot has already completed its local paper replays. Its B03 awaits a different standard placement, and its E03 is reserved for a complete comparison. [Scientific register](../../../papers/master-2/research-progress/03_PROGRESS.md) · [Formal overview](../research-overview/04_OVERVIEW.md) · [Formal plan](../research-plan/04_PLAN.md) · [Continuation](../continuation-notes/04_CUT_CHANGING_SETUP_20261203.md)

## Sources compared

| Input | Version and scope |
| --- | --- |
| [Master TeX](../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) and [§11 source](../../../papers/master-2/manuscript/second_series_results.tex) | Checkout `5e56b101a86cabe49724e3372e4ff68879d10063`. Main file SHA-256 `72c93035318abdaa96c2dac352feed2575bf89c759398b0111bd075b8c696899`. Included §11 file SHA-256 `0f62645d8d558b2105e50608716f4a6935f4b51b3eb9b7b9e95fd2d1ceeff185`. Relative to formal milestone checkout `e4e11358`, the manuscript change is the 61-line closing subsection in §11. The compiled master places it on pp. 68–69. |
| [Scientific 03 register](../../../papers/master-2/research-progress/03_PROGRESS.md) | Working-tree SHA-256 `bd5c644dfcddc4e1651dcd39675cad5e68b7fa159f27a7bfadf7858f5297c753`. Its subsequent B03 placement intake imports the cable obstruction from [E89 §§1–2](../../../papers/investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/reviews/E89_CABLE_SOURCE_REPLAY.md). The manuscript subsection ends at the need for a standard target. |
| [Companion review and owner map](../reviews/MASTER2_SECTION11_INTAKE_20261203.md) | Traces the rest of §11 to the broader manuscript and the producing investigations. The entropy criterion, the signed genus-two calculation, and the LEO kernel consequence have individual evidence scopes. The original [M2F](REGISTER.md), [QAF-F](02_REGISTER.md) and [M2F-C](03_REGISTER.md) registers own their existing proofs and open tasks. |
| [Prior formal milestone](../reviews/M2FC_R16_PHYSICAL_STATION_FOUR_20261203.md) | Formal 03 R16 and owner 19 R09 supply signed fourth-band results on the outward minus index-two Miller–Schupp input. The local sewn-chart and rounded transport modules provide candidates for B01's API comparison. Neither the prism markings nor the annular regrouping was checked in that milestone. |

## Formal task status

Each ID has prefix **M2F-CUT-**. The [plan](../research-plan/04_PLAN.md) fixes the intended declaration, path, release conditions and failure test. The lead owns this register.

| ID | Status | First outstanding input or completion evidence |
| --- | --- | --- |
| B01 | Ready on activation · first task | A representation of both cuts on the same embedded four-piece diagram that gives the correct collars and inverse maps. |
| E01 | Awaiting B01 | Working Cartesian proof of the regrouping lemma; general smooth implementation still required. |
| E02 | Awaiting B01/E01 and the named trefoil data | Paper replays of the face exchange and both orbit identifications. Freeze what the type imports from Fukuda. |
| E03 | Awaiting B01/E01 and a native geometric interface | Scientific E02 verified the signed prism feet and twelvefold lift on paper. |
| B02 | Ready on activation · independent group interface | Pin the geometric group identifications and both meridian representatives to their sources. |
| E04 | Awaiting B02 for algebra, with the native exteriors required for the application | Even/odd compressed groups distinguished in the scientific B03 replay. |
| E05 | Awaiting B02 and the two peripheral identifications | E89 distinguishes the standard cable by its meridian despite isomorphic abstract groups. |
| B03 | Conditional interface can be scoped after B01; named application awaits placement | The even compressed sphere and the standard cable each fail a different necessary test. |
| E06 | Awaiting B03's gluing types | Test the conditional implication on supplied maps and their actual collared attachments. |
| E07 | Reserved | A new embedded target in standard \(S^4\), an oriented compact exterior diffeomorphism, and a matching cap extension on the positive marked data. |

The [blueprint chapter](../../blueprint-2/src/cut_changing.tex) contains six proposed lemmas or propositions and one open placement problem. The register records **zero accepted edition 04 Lean declarations**. The odd prism has a signed local realization on paper and the two exclusions have scoped paper arguments. A compatible placement and the smooth type of the closed odd filling remain open.

## Setup verification

`make -C formalization/blueprint-2 all` rebuilt the print and web editions and the pinned Lake package (13,093 jobs). The seven labels occur in the plan, print cross-references, generated web chapter and dependency graph. The general gluing lemma and the open placement have independent labels. All ten task IDs occur in this register, and the chapter carries no Lean verification marks. The new chapter was inspected on pp. 83–84 of the print blueprint. [Build instructions](../../blueprint-2/README.md#read-and-build)

The repository hygiene checker reported 46 existing link errors in five files outside the formalization edits. The local link targets in the changed formalization documents resolved.
