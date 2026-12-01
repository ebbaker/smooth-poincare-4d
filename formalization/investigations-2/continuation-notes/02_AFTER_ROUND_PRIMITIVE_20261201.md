# Continue QAF-F from the bounded radial trace

1 December 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex. Configured lead GPT-6.2 Astra/ultra, with bounded GPT-6.2 Sol/ultra packets. Use the [R01–R09 source and versions](../research-overview/02_OVERVIEW.md), [owner 10 register](../10_local_ball_fillings/research-progress/02_REGISTER.md), [public theorem inspection](../reviews/02_QAF_ROUND_PRIMITIVE_REPLAY_20261201.lean) and [integration review](../reviews/02_QAF_ROUND_PRIMITIVE_20261201.md).

**F10-E02.** Start from `OrdinaryCut.exists_dyadicRadialTracePrimitive` on the fixed qualifying exterior. The smooth closed Cartesian curvature error is available on its punctured chart. For $s<r<2s$ identify the scalar ray evaluations
\[
a_s(n)(v)+\int_s^r (dE-F_0)_{tn}(n,t\,d\iota_n v)\,dt
\]
with one smooth horizontal covector on the marked annulus and prove its derivative equals the full error. The [cylinder theorem](../../SmoothPoincare/QAF/DyadicRadialPrimitive.lean) computes both mixed and horizontal components. Its initial derivative premise must be supplied by the actual inner primitive on the entire sphere. Work on open radial bands containing the base radius when differentiating. Transfer the ray bound to the Cartesian one-form norm.

Use `OrdinaryCut.exists_dyadicGauge` on this same exterior. For the normalized cutoff, evaluate the full curvature of $\lambda_0+\chi a+d(\chi f)$. Use the sharp wedge estimate and the verified strict margin. Show that the two plateau germs match the Euler primitive near the closed inner ball and the original exterior near the outer sphere. Pass this cap to `LocalBallReplacement C (2*s) E`; the application must keep the original primitive on every retained point through and beyond the outer rim. The other local criteria and the existing marked-recognition owner retain their previous tasks.

> Continue the activated QAF-F investigation at F10-E02 from the bounded radial trace on the same marked exterior. Retain the lead and pins, issue bounded disjoint E packets, replay public types and axioms, and update proof marks at verified scope. Leave changes uncommitted.
