# M2F · Master-2 formalization register

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Exact serving model and effort unavailable. This register owns integration for the formal edition. Child proof states live in the five registers in the [series index](../README.md). The [scientific master](../../../papers/master-2/research-progress/REGISTER.md) and [DEC](../../../papers/master-2/research-progress/claude/REGISTER.md) retain their respective research decisions.

## Opening milestone

The author requested the second series and its own Lean blueprint. The edition takes in the [POLE statement request](../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/research-progress/handoffs/TO_FORMALIZATION_POLE_20261127.md), [CERT ledger return](../../../papers/investigations-2/05_certificates/research-progress/handoffs/TO_MASTER2_LEDGER_20261127.md), the [DEC return on the boundary direction](../../../papers/master-2/research-progress/handoffs/TO_LINE_FORMAL_DEC_BOUNDARY_DIRECTION_20261129.md), and the current master manuscript. Five investigations have defined their theorem targets and acceptance checks. All new mathematical declarations are proposed. The existing Lean package build and blueprint render are infrastructure checks. No parent or child proof packet has been issued by this setup.

| Integration ID | Status | Next evidence |
| --- | --- | --- |
| M2F-B01 | First decision on activation | Review the typed marked-puncture interface with 01 and one consuming route. |
| M2F-E01 | After B01 and the first declaration | Exact mathematical-to-Lean statement comparison, including what is supplied. |
| M2F-B02 | Ready on activation for one source | Compare one relative splitting or weighted Fredholm contract to its primary passage and the local API. |
| M2F-E02 | Awaits a checked candidate | Public import, type and axiom printout, updated statement/proof marks and rebuilt graph. |
| M2F-B03 | On manuscript revision | Record changed source, scope and owner before issuing any replacement application. |

Z, a zero-free member on every smooth type, is the open problem in the concluding section of the [blueprint](../../blueprint-2/src/content.tex). A2 has a written and independently replayed geometric proof. Formal acceptance is pending. The DEC disproof searches likewise have no constructed witness in this edition.

## Source versions

The starting checkout was `1abe9c835b152341eb6d293b2851bb42c00a57c2`. The manuscript and DEC files were also being revised in this working tree. The digests below identify the actual texts taken into the setup. In particular, the manuscript includes `prop:boundary-pencil`, the choice excluding regular axial sheets, the isolated-link argument, and the relative direction repair beyond the starting commit. The formal intake covers the manuscript statements. The finite group and one-belt candidates in the DEC handoff remain with their named scientific owners pending a precise input packet.

| Working source | SHA-256 |
| --- | --- |
| [Master-2 manuscript](../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) | `f7692ec84c7ab20b70af01e1a35b4a90d25d9891bc0e40e00129c192dd9ffb05` |
| [DEC overview](../../../papers/master-2/research-overview/claude/OVERVIEW.md) | `f93c32e474133fcc3a6331b1f8a95962eba07b2d3e32cae9a8e261b5d0f3cd72` |
| [DEC plan](../../../papers/master-2/research-plan/claude/PLAN.md) | `be712033fc26ce66772c4ab26c5f75fbd46cc6d5a7d6410afce5e7c65a34ebb3` |
| [DEC register, including B01 adjudication](../../../papers/master-2/research-progress/claude/REGISTER.md) | `ef45ca9d7f160b1546dfe98367a55424ef7738a7b6ea9f4feaaecdb46caac49f` |

Lean `leanprover/lean4:v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. Both series share these pins and the existing public library `SmoothPoincare`. [Toolchain](../../lean-toolchain) · [Manifest](../../lake-manifest.json) · [Blueprint requirements](../../blueprint/requirements.txt)

## Setup verification · 29 November

`make -C formalization/blueprint-2` completed the pinned Lake build and produced a 12-page PDF and an HTML blueprint. All 12 labelled manuscript theorems, propositions and corollaries appear in the chapter index. The 39 graph nodes have 49 distinct direct dependencies, form an acyclic graph, and each graph link resolves to its own chapter anchor. The generated list of new Lean declarations is empty. The five workflow files are present for the parent and each of its five children. Repository hygiene passed and the tool suite ran 145 tests with three skips. [Build instructions](../../blueprint-2/README.md)
