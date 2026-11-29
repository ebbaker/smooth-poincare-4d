# Comparing the restored field with the actual native field

29 November 2026, for Edward B. Baker III with OpenAI Codex assistance, serving settings unavailable. Same first pole column, actual cap U_s, exterior X minus U_s, corrected end and physical orientation as in the [restoration packet](../research-progress/handoffs/REQUEST_E11_E12_RESTORED_CRADLE_20261129.md). Conditional on its infimum formula and the [native E20 identity](../../../../master-2/reviews/E20_SIGNED_RESIDUAL_REPLAY_20261129.md). No numerical trace used.

Let Ω be the exact field on the restored background, L u₁ the native solution, F_s the restored cap flux, and D_min the native full Dirichlet energy infimum optimized over the allowed longitudinal period. The same one-form derivative on the common exterior is used for every period choice. Then
\[
 \|L u_1-\Omega\|^2_{L^2(X\setminus U_s,h)}\le (D_{\min}-F_s)/2.
\]
Indeed take global smooth trials approaching the optimized infimum in E11. At each compact subset of the common exterior away from the boundary and the pole, their positive-chiral derivatives equal Ω for sufficiently large end cutoff. Seam smoothing is supported on the inside. The squared norm of the global error of that projected derivative equals the global squared ASD residual by E20. First apply this bound on the fixed compact set, pass to the infimum and then exhaust the exterior. Its boundary has zero four-dimensional measure. Equality of the two Dirichlet energies D_min=F_s would therefore identify the two smooth fields on the common exterior (and their traces on the cut). A positive upper bound controls their difference in energy. A pointwise signed cap enclosure would still require the actual boundary data and the permitted estimates.

For a constructive lower bound on D_min use any smooth exact two-form dC on the native compact cap. On its closed oriented boundary T, the prescribed longitudinal one-form θ is closed, so ∫_T θ∧dC=0. Stokes and Cauchy–Schwarz imply
\[
 D_{\min}\ge \frac{\left|\int_T\alpha\wedge dC\right|^2}{\int_{U_s}|dC|^2\,dV}\qquad (dC\ne0).
\]
The formula is independent of the gauge of α. A single smooth cap extension of α+λθ supplies an upper bound on D_min via its squared derivative energy. These tests can bracket the strict preliminary threshold on the *same* restored boundary data. No assertion of optimality of this particular lower-bound test is necessary.

Conversely, suppose the native and restored fields agree on the open common exterior. Their smooth traces on the boundary then agree. Their primitive difference there is closed and its restriction to \(T\) has a single longitudinal period. An exact boundary gauge removes the remaining difference and extends smoothly into the cap. The actual native primitive is consequently an admissible cap filling for one value of that period, and its self-duality gives energy \(F_s\). Hence \(D_{\min}=F_s\). This equivalence recognizes exterior agreement for the same pole; a nonzero integrated flux still permits pointwise zeros or a change of sign of a chosen scalar projection.
