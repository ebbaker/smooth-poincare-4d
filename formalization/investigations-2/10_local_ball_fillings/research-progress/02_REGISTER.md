# QAF-F10 · Sole formalization register

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Setup execution settings were unavailable. **Activated on 1 December 2026.** The [plan](../research-plan/02_PLAN.md) gives each proposed public type, Lean file and verification boundary. The baseline is the [versioned ball-filling section](../research-overview/02_OVERVIEW.md). The written replays supply mathematical evidence. All five E tasks are proved in the pinned package, including the two preliminary caps and both marked one-sphere applications.

| Task | State | First dependency or obligation |
| --- | --- | --- |
| QAF-F10-B01 | Frozen and norm/trace interfaces checked | Use the comass of the continuous alternating map, the minimum of the unit contraction norms, and the induced round norm for the entire angular pullback. The local replacement is indexed by the chosen exterior. |
| QAF-F10-E01 | Proved | Every smooth closed real two-form on the round sphere of any positive radius has a smooth primitive of physical uniform comass at most πs times its own. [Theorem and audit](../../reviews/02_QAF_ROUND_PRIMITIVE_20261201.md) |
| QAF-F10-E02 | Proved | On a qualifying shell the measured curvature error has a smooth Cartesian primitive of norm at most $πsε$. The gauge and cutoff produce a positive cap with the Euler germ and literal exterior agreement through and beyond $2s$. [Public proof and replay](../../reviews/02_QAF_CARTESIAN_ANNULUS_20261201.md) |
| QAF-F10-E03 | Proved | A positive cap and the specified exterior with equal full tangential curvature on the sphere give a marked filling with literal open exterior agreement and the original center germ. [Endpoint and replay](../../reviews/02_QAF_TWO_SIDED_COLLAR_20261201.md) |
| QAF-F10-E04 | Proved | A positive exact Hopf trace supplies the smooth embedded ray cap with preliminary density ≥2k₀⁴. Matching preserves its k₀² Euler germ and the same exterior. [Public endpoint](../../../SmoothPoincare/QAF/HopfBallFilling.lean) |
| QAF-F10-E05 | Proved | The inclusive whole-sphere 1/10 bound supplies the ramped cap with density >c²/14 and the cλ center germ. The marked endpoint and disk corollary consume E03 on this same exterior. [Public endpoint](../../../SmoothPoincare/QAF/TangentialPinchFilling.lean) |

**Opening milestone.** Three local filling criteria and two shared lemmas have one owner. The parent assembles the shell equivalence and separately records the existence obligation for a qualifying exterior. Append later verified types, assumptions, build and axiom evidence, and independent readbacks here or in linked returns. [Parent register](../../research-progress/02_REGISTER.md)

## 1 December 2026 · Activated formalization

The [shell return](handoffs/RETURN_SHELL_ESTIMATE_20261201.md) proves positivity of the attained least contraction and uniform continuity estimates on the full dyadic shell. The [ordinary trace](../../../SmoothPoincare/QAF/OrdinaryTrace.lean) evaluates the actual pullback in both tangent slots throughout the unit sphere and uses the Euclidean inclusion to measure their lengths. [Collar assembly](../../../SmoothPoincare/QAF/CollarPasting.lean) accepts an already positive cap with primitive agreement on its whole open overlap. The [application contract](../../../SmoothPoincare/QAF/FillingApplication.lean) retains every point outside the open cut ball, including its rim. The first missing supplier on the dyadic construction route is E01’s norm-controlled round primitive. The one-cut application also needs E03’s matching and E05’s preliminary positive cap. [replay and public audit](../../reviews/02_QAF_MARKED_SHELL_20261201.md)


## 1 December 2026 · Round primitive and dyadic application

The [round estimate](../../../SmoothPoincare/QAF/RoundSpherePrimitive.lean) has been proved for every smooth closed two-form. The angular parametrization gives the round length from the actual embedded radius-$s$ sphere in each tangent slot. The normalized compact rotation average supplies the primitive, including the vanishing endpoint and the sign of its derivative. The lead used GPT-6.2 Astra/ultra and the three bounded implementation slots used GPT-6.2 Sol/ultra. The [integration review](../../reviews/02_QAF_ROUND_PRIMITIVE_20261201.md) records the pinned inputs and [public replay](../../reviews/02_QAF_ROUND_PRIMITIVE_REPLAY_20261201.lean).

The [same-exterior application](../../../SmoothPoincare/QAF/DyadicShellFilling.lean) produces a bounded inner primitive and estimates its radial integral against the actual mixed component on the entire closed shell, with the original tolerance and strict margin. The model-cylinder derivative, the smooth cutoff, the sharp wedge bound and oriented-square sign, and the existence of a single-valued gauge from a supplied shell primitive are checked. The first open E02 implication is the global identification in the table above. The [next packet](../../continuation-notes/02_AFTER_ROUND_PRIMITIVE_20261201.md) specifies its input and its consumer.

## 1 December 2026 · Cartesian primitive and qualifying-shell replacement

The [Cartesian radial construction](../../../SmoothPoincare/QAF/CartesianRadialPrimitive.lean) pulls the closed error back along the polar map and the graph of the radius. Its derivative recovers both tangent components. The [physical norm proof](../../../SmoothPoincare/QAF/CartesianRadialEstimate.lean) identifies its evaluation with the earlier ray integral and retains the original margin. The [gauge and cap](handoffs/RETURN_DYADIC_GAUGE_CAP_20261201.md) give the Euler germ for $r<9s/8$ and literal agreement with the same exterior on the outer plateau. The [marked cap and independent readback](handoffs/RETURN_DYADIC_MARKED_CAP_20261201.md) verify positivity in the original frame and an open retained set containing the $2s$ rim. The [global application](handoffs/RETURN_DYADIC_SHELL_REDUCTION_20261201.md) returns both restrictions of the pasted primitive. The [public audit](../../reviews/02_QAF_CARTESIAN_ANNULUS_REPLAY_20261201.lean) covers the complete implication. The E03 entry above now gives the next missing implication for the single-sphere route.


## 1 December 2026 · Two-sided matching from one whole trace

The [public endpoint](../../../SmoothPoincare/QAF/CollarMoserFilling.lean) accepts an arbitrary smooth cap on its own neighborhood of the closed s-ball and the same marked exterior used in the trace. Compactness gives one positive closed band for the entire straight interpolation. The signed radial integral vanishes on the cut as a full covector. The supported field has a smooth inverse flow and explicit backward control. The inverse pullback has the exterior curvature on an open terminal band. A single smooth real gauge gives literal primitive equality near the rim and preserves the cap germ. The marked witness returns both open restrictions. [Proof and verification](../../reviews/02_QAF_TWO_SIDED_COLLAR_20261201.md) · [Independent endpoint readback](handoffs/RETURN_MATCHING_READBACK_20261201.md)

The first open implications in E04 and E05 are their preliminary cap constructions, recorded in the table. Selection of an exterior after prescribing disk and scale remains with parent B03. [Dated handoff](../../continuation-notes/02_AFTER_TWO_SIDED_COLLAR_20261201.md)


## 1 December 2026 · Both one-sphere criteria in the original chart

E04 proves the full exact-Hopf criterion. The outward frame and Reeb equations determine the whole angular two-form. The ray cap extends through and beyond the cut with the stated center and volume bound. E05 uses the unit-sphere primitive estimate, sharp contact product bound, supported logarithmic transition and both Cartesian curvature components. Both marked endpoints assume only the closed measured s-ball lies in the free chart. The existing doubled-ball measurement has its own corollary. [Verification and public types](../../reviews/02_QAF_ONE_SPHERE_FILLS_20261201.md) · [Independent readback](handoffs/RETURN_ONE_SPHERE_FILLS_READBACK_20261201.md)

Owner 10 has no remaining implication in the five R01–R09 E packets. The first missing geometric supplier is recorded with parent B03. [Parent register](../../research-progress/02_REGISTER.md) · [Dated handoff](../../continuation-notes/02_AFTER_ONE_SPHERE_FILLS_20261201.md)
