# Expanding Einstein metrics and conformal infinity · Manuscript

**Conformal infinity and smooth recognition for expanding Einstein data.** Working draft of 4 December 2026, prepared for Edward B. Baker III with OpenAI Codex. [LaTeX source](conformal_infinity_and_smooth_recognition.tex) · [Local PDF](../../../../../output/pdf/06_real_time_dynamics/06_expanding_einstein_metrics/conformal_infinity_and_smooth_recognition.pdf)

The manuscript derives the critical fourth-order equations, characterizes the boundary freedom of future collars, and proves a Cauchy-side criterion for a round future. A transverse deformation of the round metric gives an exact global development on standard S⁴ with positive, subcritical chiral energy. The last section identifies the construction needed on a four-sphere of unresolved smooth type. The two homology-sphere checks appear in the appendix.

From the repository root, build the PDF with `python3 -B tools/build_manuscripts.py 06_real_time_dynamics/06_expanding_einstein_metrics`. The build uses the [canonical bibliography](../../../../../references/references.bib).

## Working inputs

Baseline `515d7317ac2f`, plus the following branch inputs of 4 December 2026. The right column gives the SHA-256 prefix of the file used for the draft.

| Input | SHA-256 prefix |
| --- | --- |
| [Markings and chosen perturbation](../brainstorm/notes/01_B01_MARKED_BOUNDARY_20261204.md) | `498191fa0b4c` |
| [Weyl derivative and chiral energy](../notes/01_E01A_WEYL_20261204.md) | `59cc4c048cb5` |
| [Fourth-order equations](../notes/02_E01B_SCATTERING_20261204.md) | `5c945756aaaa` |
| [Exact data and global marked slice](../notes/03_EXACT_DATA_AND_MARKED_SLICE_20261204.md) | `f4ce78b84310` |
| [Native selection and recognition](../brainstorm/notes/02_B02_NATIVE_SELECTION_20261204.md) | `682d93d7bae9` |
| [Independent analytical replay](../reviews/01_E02_REPLAY_20261204.md) | `552dcbd81dfd` |

The proofs use the primary theorems at the versions and locators in the [branch source index](../references/README.md). The open native matching problem on the named P₉ pair is described in the [Master-3 handoff](../../../../master-3/research-progress/handoffs/TO_FIRST_MASTER_ENTRY_ATTAINMENT_E06_20261204.md). Editorial synthesis retained the lead configuration `gpt-6.2-astra`/ultra. Two bounded `gpt-6.2-sol`/ultra readers assisted with the frozen radial and Weyl derivations. These are recorded configurations. Serving details were unavailable for independent verification.
