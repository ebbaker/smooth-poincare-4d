# Cut geometry and chirality

What does a separating hypersurface of a conformal class in the band \(e<8\pi^2\) know about the smooth type of a homotopy four-sphere, and can the answer close the sphere statement (S) of the [master manuscript](../../master/manuscript/chiral_weyl_energy_and_smooth_poincare.tex) or decide which entry constructions are possible?

This is a parent investigation. It holds the shared foundations and five child branches, one for each use of the first-order and marked-cut tools identified in the [note that proposed it](../../master/brainstorm/notes/claude/USES_OF_THE_FIRST_ORDER_AND_MARKED_CUT_TOOLS_20261126.md). The tools come from [03](../03_first_order_twistor/README.md) and [05](../05_collar_deformation_and_surgery/README.md).

| Start here | What it supplies |
| --- | --- |
| [Research overview](research-overview/OVERVIEW.md) | Objects, conventions, what is proved, what is inherited, and the route to the conjecture with its alternatives. |
| [Research plan](research-plan/PLAN.md) | The bounded B and E tasks, their routing and stop rules. |
| [Progress register](research-progress/REGISTER.md) | Sole live status for the parent tasks of `SP4-CUT`; links the five child registers. [Crosswalk](research-progress/CROSSWALK_20261126.md). |
| [Manuscript](manuscript/README.md) | Revised working paper, *Cuts of subcritical conformal classes on homotopy four-spheres*. |
| [Current continuation](continuation-notes/AFTER_E08_20261127.md) | The physical native cut and remaining inputs after the finite-atlas calculation. The [original note](continuation-notes/CONTINUATION.md) retains the separate child prompts. |
| [References](references/README.md) · [Setup history](DRAFT_HISTORY.md) | Sources with inspection levels, versions and ownership. |

| Child | Question | Documents and family |
| --- | --- | --- |
| [01 Chirality ledger](01_chirality_ledger/README.md) | How much of the two chiral energies of a piece of a four-manifold is fixed by the Cauchy datum \(([h],B^\circ)\) of its boundary, and what does that fix on a neck, a seam or a half-flat piece? | [Manuscript](01_chirality_ledger/manuscript/chirality_ledger.tex) · [Overview](01_chirality_ledger/research-overview/OVERVIEW.md) · [plan](01_chirality_ledger/research-plan/PLAN.md) · [register](01_chirality_ledger/research-progress/REGISTER.md) · [continuation](01_chirality_ledger/continuation-notes/CONTINUATION.md) · `SP4-CUT-LED` |
| [02 Seams and marked cuts](02_seams_and_marked_cuts/README.md) | Which levels of a handle presentation can be seams of an entering class, and what does a seam, or a cut that is nearly one, recognize? | [Manuscript](02_seams_and_marked_cuts/manuscript/seams_and_marked_fillings.tex) · [Overview](02_seams_and_marked_cuts/research-overview/OVERVIEW.md) · [plan](02_seams_and_marked_cuts/research-plan/PLAN.md) · [register](02_seams_and_marked_cuts/research-progress/REGISTER.md) · [continuation](02_seams_and_marked_cuts/continuation-notes/CONTINUATION.md) · `SP4-CUT-SEAM` |
| [03 Tubes and exteriors](03_tubes_and_exteriors/README.md) | What can be built by closing one tube, and what must the exterior of the tube carry for the result to be a nonstandard type? | [Manuscript](03_tubes_and_exteriors/manuscript/marked_tubes_and_exteriors.tex) · [Overview](03_tubes_and_exteriors/research-overview/OVERVIEW.md) · [plan](03_tubes_and_exteriors/research-plan/PLAN.md) · [register](03_tubes_and_exteriors/research-progress/REGISTER.md) · [continuation](03_tubes_and_exteriors/continuation-notes/CONTINUATION.md) · `SP4-CUT-TUBE` |
| [04 Slide filters](04_slide_filters/README.md) | What do the filters of the slide enumeration prove about the number of slides needed with arbitrary band paths, and what do the same representations certify about cuts? | [Manuscript](04_slide_filters/manuscript/native_cut_obstructions.tex) · [Overview](04_slide_filters/research-overview/OVERVIEW.md) · [plan](04_slide_filters/research-plan/PLAN.md) · [register](04_slide_filters/research-progress/REGISTER.md) · [continuation](04_slide_filters/continuation-notes/CONTINUATION.md) · `SP4-CUT-SLIDE` |
| [05 Cuts from geometry](05_cuts_from_geometry/README.md) | Does an entering gauge produce a cut, and a sweepout starting from it, from which the sphere can be recognized? | [Manuscript](05_cuts_from_geometry/manuscript/geometric_cuts_and_width.tex) · [Overview](05_cuts_from_geometry/research-overview/OVERVIEW.md) · [plan](05_cuts_from_geometry/research-plan/PLAN.md) · [register](05_cuts_from_geometry/research-progress/REGISTER.md) · [continuation](05_cuts_from_geometry/continuation-notes/CONTINUATION.md) · `SP4-CUT-GEO` |

Ownership. This branch owns the ledger, the positivity and atlas statements for cuts, the cap functional and the sweepout criterion. It does not own entry trials ([07](../07_positive_subcritical_entry/README.md) and master B02 do), attainment ([06](../06_bour_flow_and_fixed_type_attainment/README.md)), the marked-surgery theorems or the slide enumeration ([05](../05_collar_deformation_and_surgery/README.md)), or the immersed constructions ([04](../04_hypersurface_immersions/README.md)). Results that bear on those branches are returned to their registers by handoff, not written into their files.

The [independent manuscript replay](research-progress/handoffs/E02_INDEPENDENT_RETURN_20261127.md), [child integrations](notes/CHILD_RETURNS_20261127.md) and [assessment](reviews/PARENT_ASSESSMENT_20261127.md) were completed on 27 November. The [parent decision](brainstorm/notes/B01_MARKED_RECOGNITION_20261127.md) prioritizes a positive source of nonzero degree on a native mixed handle cut. The ensuing calculation makes its sufficient bending test measurable using only finite local data from the marked collar. The general existence of that input and of an entering class on every smooth type remain open.

**Setup provenance.**

26 November 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session. Setup baseline `841d606`.

Children set up 26 November 2026 at `4655e38` by the same session: each has an overview, a plan and a register that cross-reference this parent, and by the author's instruction no manuscript.

Child continuation notes written 27 November 2026 by the same session, for handoff to Astra/ultra leads with Sol 6.2/ultra helpers: each names the end states of its whole sub-investigation and carries its own prompt.
