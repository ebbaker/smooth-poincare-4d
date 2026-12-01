# QAF-F10-E05 · Contact bounds on the measured sphere

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Actual serving model and reasoning effort are
unavailable. This bounded E packet uses `thm:cut` in the ball section pinned
at `4e1ddafc`, blob `4a3643f7b428e49e70e662b4ac0bc6f01343a342`. The working
checkout was `acbb589e2087e60efb77f88e87285572f99629ad`, with the Hopf frame
provided concurrently by the lead. [Ball section](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex) ·
[Hopf frame](../../../../SmoothPoincare/QAF/HopfFrame.lean) ·
[Lean source](../../../../SmoothPoincare/QAF/HopfContactBounds.lean)

`hopfContactCoefficient` evaluates the three cyclic products in the
outward Hopf frame. Its generic estimate holds for any smooth real
one-form $A$ and two-form $B$ on the unit sphere and any bounds $C,D$
in their respective physical `roundBounds` sets. The one-form coefficient
vector has Euclidean norm at most $C$ by evaluating $A$ on that vector.
For the two-form coefficient vector $d$, choose a nonzero vector $v$
perpendicular to $d$. Evaluation on $v$ and $d\times v$ gives
$|d|^2|v|^2$ and costs $|v||d\times v|=|d||v|^2$ in the comass estimate.
This bounds $|d|$ by $D$, including the zero case. Cauchy–Schwarz yields
the product bound $CD$ for `abs_hopfContactCoefficient_le`.

For $\alpha_t=\alpha+t\eta$ and $b_t=d\alpha+tD$, `hopfContactBounds`
uses the Hopf frame values of $\alpha,d\alpha$, the hypotheses
$\pi/10\in\operatorname{roundBounds}(1,\eta)$ and
$1/10\in\operatorname{roundBounds}(1,D)$, and $t\in[0,1]$. The two
pointwise conclusions are

\[
  (\alpha_t\wedge b_t)/\nu > 73/700,
  \qquad \bigl|(\eta\wedge b_t)/\nu\bigr| < 121/350.
\]

The strict comparison uses the pinned mathlib bound `Real.pi_lt_d4` to
obtain $\pi<22/7$. The bounds apply when both input comass estimates are
attained. The radial cap construction will combine them with the
cutoff derivative estimate. [Physical norm](../../../../SmoothPoincare/QAF/RoundComass.lean)

## Local Lean replay

From `formalization/`, `lake env lean SmoothPoincare/QAF/HopfContactBounds.lean`
and `lake build SmoothPoincare.QAF.HopfContactBounds` succeeded. A temporary
file importing only `SmoothPoincare.QAF.HopfContactBounds` replayed `#check`,
`#print` and `#print axioms` for `hopfContactCoefficient`,
`abs_hopfContactCoefficient_le` and `hopfContactBounds`. The command was
`lake env lean /tmp/qaf_hopf_contact_bounds_replay.lean` and the source
SHA-256 was `3a889ac0f475b7313b6bd62e51bec763353293d61830f8d9e0d18a2ae5a6f4d2`.
All three declarations depend only on `[propext, Classical.choice, Quot.sound]`.
The pins were Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.
