# Master-2 Lean investigations

The [second master manuscript](../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) proves that a zero-free self-dual form with a prescribed pole recognizes the standard smooth four-sphere. Its existence on every smooth type remains open. This series formalizes the results leading to that distinction and the manuscript's quantitative tests on particular forms and currents.

## Pole forms and smooth recognition

[Overview](research-overview/OVERVIEW.md) · [Plan](research-plan/PLAN.md) · [Register](research-progress/REGISTER.md)

| Investigation | Main statement | Proof plan and formal status |
| --- | --- | --- |
| [01 · Pole space and recognition](01_pole_space_and_recognition/README.md) | The anti-self-dual residue space maps isomorphically onto all pole forms. One nowhere-zero member gives a diffeomorphism that extends across the pole. | [Plan](01_pole_space_and_recognition/research-plan/PLAN.md) · [Register](01_pole_space_and_recognition/research-progress/REGISTER.md) |
| [02 · Zero circles and enclosing spheres](02_zero_circles_and_enclosing_spheres/README.md) | Minimum transverse count over all triples, identification of the pole-side ball by boundary action, relative filling, disk and rim matching, and the volume needed by a matched birth core. | [Plan](02_zero_circles_and_enclosing_spheres/research-plan/PLAN.md) · [Register](02_zero_circles_and_enclosing_spheres/research-progress/REGISTER.md) |
| [03 · Signed estimates and profile A](03_signed_estimates_and_profile/README.md) | The exact global residual controls a signed local average. A separate Fourier estimate and integer certificate bound every direction on one marked family. | [Plan](03_signed_estimates_and_profile/research-plan/PLAN.md) · [Register](03_signed_estimates_and_profile/research-progress/REGISTER.md) |
| [04 · Marked currents and incidence](04_marked_currents_and_incidence/README.md) | A density test detects an embedded collar on a fixed current. Two-point incidence, splitting and the boundary pencil determine which component can carry a specified mark. Complete-shell and paired exterior tests concern the same remainder. | [Plan](04_marked_currents_and_incidence/research-plan/PLAN.md) · [Register](04_marked_currents_and_incidence/research-progress/REGISTER.md) |
| [05 · Signed surfaces and fillings](05_signed_surfaces_and_fillings/README.md) | A strict signed genus saving obstructs standardness and positive action on every enclosing ball. A specified ribbon disk would give a balanced non-Stein homotopy ball. Branched-cover rank bounds common stabilization. | [Plan](05_signed_surfaces_and_fillings/research-plan/PLAN.md) · [Register](05_signed_surfaces_and_fillings/research-progress/REGISTER.md) |
| [06 · Boundary action and deformation](06_boundary_action_and_deformation/README.md) | Least action in physical time, its behavior under deformation and the cost of realizing positive contact type on the given ball. | [Plan](06_boundary_action_and_deformation/research-plan/PLAN.md) · [Register](06_boundary_action_and_deformation/research-progress/REGISTER.md) |

The signed full-cylinder and compact-core constructions give the written analytic argument on the original marked operator. The checked local Lean results feed the conditional inverse with separate weight gains. The first-cap trial removes complementary energy and leaves zero in the corner interval. [Handoff](continuation-notes/WHOLE_FORMALIZATION_AFTER_CYLINDER_CORE_CORNER_20261201.md) · [Replay](reviews/CYLINDER_CORE_CORNER_REPLAY_20261201.md)

## Quaternionic annular fillings

A second project in this series formalizes the [annular fillings manuscript](../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_annular_fillings.tex). The parent owns the reduction from a marked filling to the existence of a qualifying shell and the application of marked smooth recognition. [02 overview](research-overview/02_OVERVIEW.md) · [02 plan](research-plan/02_PLAN.md) · [02 register](research-progress/02_REGISTER.md) · [Activation handoff](continuation-notes/02_CONTINUATION.md) · [Blueprint chapter](../blueprint-2/src/quaternionic_fillings.tex)

| Investigation | Mathematical scope | Proof plan and formal status |
| --- | --- | --- |
| [07 · Quaternionic transport](07_quaternionic_transport/README.md) | Real curvature, the right Fueter equation and integral, the two-star test, and descent of compatible curvatures. | [Plan](07_quaternionic_transport/research-plan/02_PLAN.md) · [Register](07_quaternionic_transport/research-progress/02_REGISTER.md) |
| [08 · Native seams and circle surgery](08_native_seams_and_surgery/README.md) | North chart and signed seam, obstruction at the complete surgery cut, and a changed second cap with exact sector agreement. | [Plan](08_native_seams_and_surgery/research-plan/02_PLAN.md) · [Register](08_native_seams_and_surgery/research-progress/02_REGISTER.md) |
| [09 · Relative symplectic exterior](09_relative_symplectic_exterior/README.md) | Extension of the reflected end frame, relative first jets and existence after deleting a second point. | [Plan](09_relative_symplectic_exterior/research-plan/02_PLAN.md) · [Register](09_relative_symplectic_exterior/research-progress/02_REGISTER.md) |
| [10 · Local ball fillings](10_local_ball_fillings/README.md) | Dyadic shell, two-sided collar, exact Hopf and one-sphere tangential filling criteria. | [Plan](10_local_ball_fillings/research-plan/02_PLAN.md) · [Register](10_local_ball_fillings/research-progress/02_REGISTER.md) |
| [11 · Aperture and signed flux](11_aperture_and_signed_flux/README.md) | Prescribed angular complement, disk distortion, Stokes budget and attainable helicities on the native cut. | [Plan](11_aperture_and_signed_flux/research-plan/02_PLAN.md) · [Register](11_aperture_and_signed_flux/research-progress/02_REGISTER.md) |

Prepared for Edward B. Baker III, 29 November 2026 (America/New_York), with OpenAI Codex assistance. Exact serving model and effort unavailable. The opening edition is a formalization setup in the [existing Lake project](../README.md).
