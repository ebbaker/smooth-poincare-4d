# QAF-F10 · Sole formalization register

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Setup execution settings were unavailable. **Activated on 1 December 2026.** The [plan](../research-plan/02_PLAN.md) gives each proposed public type, Lean file and verification boundary. The baseline is the [versioned ball-filling section](../research-overview/02_OVERVIEW.md). The written replays supply mathematical evidence. The round primitive theorem is checked. The four local replacement and matching targets remain open.

| Task | State | First dependency or obligation |
| --- | --- | --- |
| QAF-F10-B01 | Frozen and norm/trace interfaces checked | Use the comass of the continuous alternating map, the minimum of the unit contraction norms, and the induced round norm for the entire angular pullback. The local replacement is indexed by the chosen exterior. |
| QAF-F10-E01 | Proved | Every smooth closed real two-form on the round sphere of any positive radius has a smooth primitive of physical uniform comass at most πs times its own. [Theorem and audit](../../reviews/02_QAF_ROUND_PRIMITIVE_20261201.md) |
| QAF-F10-E02 | Same-exterior ray estimate, cylinder derivative, annulus gauge and cutoff estimates checked | Identify the bounded ray integral with a smooth one-form on the actual marked Cartesian annulus with derivative equal to the measured curvature error. Then construct the positive cap with both literal plateaus and retain the same exterior through and beyond $2s$. |
| QAF-F10-E03 | Open-cover assembly checked; collar matching open | Equal tangential curvatures must first give a supported two-sided Moser identification and a single-valued gauge with literal primitive agreement. |
| QAF-F10-E04 | Planned after E03 | Match the cap with the measured exact Hopf trace. |
| QAF-F10-E05 | Planned after E01 and E03 | Match the cap from the complete $1/10$ tangential estimate. |

**Opening milestone.** Three local filling criteria and two shared lemmas have one owner. The parent assembles the shell equivalence and separately records the existence obligation for a qualifying exterior. Append later verified types, assumptions, build and axiom evidence, and independent readbacks here or in linked returns. [Parent register](../../research-progress/02_REGISTER.md)

## 1 December 2026 · Activated formalization

The [shell return](handoffs/RETURN_SHELL_ESTIMATE_20261201.md) proves positivity of the attained least contraction and uniform continuity estimates on the full dyadic shell. The [ordinary trace](../../../SmoothPoincare/QAF/OrdinaryTrace.lean) evaluates the actual pullback in both tangent slots throughout the unit sphere and uses the Euclidean inclusion to measure their lengths. [Collar assembly](../../../SmoothPoincare/QAF/CollarPasting.lean) accepts an already positive cap with primitive agreement on its whole open overlap. The [application contract](../../../SmoothPoincare/QAF/FillingApplication.lean) retains every point outside the open cut ball, including its rim. The first missing supplier on the dyadic construction route is E01’s norm-controlled round primitive. The one-cut application also needs E03’s matching and E05’s preliminary positive cap. [replay and public audit](../../reviews/02_QAF_MARKED_SHELL_20261201.md)


## 1 December 2026 · Round primitive and dyadic application

The [round estimate](../../../SmoothPoincare/QAF/RoundSpherePrimitive.lean) has been proved for every smooth closed two-form. The angular parametrization gives the round length from the actual embedded radius-$s$ sphere in each tangent slot. The normalized compact rotation average supplies the primitive, including the vanishing endpoint and the sign of its derivative. The lead used GPT-6.2 Astra/ultra and the three bounded implementation slots used GPT-6.2 Sol/ultra. The [integration review](../../reviews/02_QAF_ROUND_PRIMITIVE_20261201.md) records the pinned inputs and [public replay](../../reviews/02_QAF_ROUND_PRIMITIVE_REPLAY_20261201.lean).

The [same-exterior application](../../../SmoothPoincare/QAF/DyadicShellFilling.lean) produces a bounded inner primitive and estimates its radial integral against the actual mixed component on the entire closed shell, with the original tolerance and strict margin. The model-cylinder derivative, the smooth cutoff, the sharp wedge bound and oriented-square sign, and the existence of a single-valued gauge from a supplied shell primitive are checked. The first open E02 implication is the global identification in the table above. The [next packet](../../continuation-notes/02_AFTER_ROUND_PRIMITIVE_20261201.md) specifies its input and its consumer.
