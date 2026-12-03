# 14-E07 · Pointwise Hermitian wedge-square return

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E07 algebra check, requested as Sol 6.2/ultra. Effective serving telemetry is unavailable to this helper. The project checkout at verification was `40e0744a5bc6`. The scientific input is the square-volume calculation in [master R04](../../../../../papers/master-2/notes/M2C_FINITE_VOLUME_AT_A_TAME_PUNCTURE_20261203.md) (SHA-256 prefix `0f371b2609f1`).

For an actual continuous alternating real two-form \(F\) on Euclidean four-space and an arbitrary ordered basis \(b\), `tameHermitian_wedge_square` takes the six literal evaluations \(F_{01}=\lambda_1,\ F_{23}=\lambda_2,\ F_{02}=p,\ F_{13}=-p,\ F_{03}=q,\ F_{12}=q\) in \(b\). It proves
\[
 (F\wedge F)(b)=2\lambda_1\lambda_2+2(p^2+q^2)
\]
by the existing Pfaffian formula. Adding \(0<\lambda_1,0<\lambda_2\), `tameHermitian_wedge_square_pos_and_antiInvariant_bound` gives \((F\wedge F)(b)>0\) and \(2(p^2+q^2)\le (F\wedge F)(b)\). In the diagonalizing unitary frame, \(p(e^{02}-e^{13})+q(e^{03}+e^{12})\) has squared two-form norm \(2(p^2+q^2)\) with the usual orthonormal wedge basis convention. The Lean statement is the coefficient bound. [Module](../../../../SmoothPoincare/QAF/TameHermitianSquare.lean) · [Pfaffian input](../../../../SmoothPoincare/MasterTwo/EnclosingLiouvilleFrame.lean)

`tameHermitian_wedge_square_change_basis` evaluates the same unhalved square in an arbitrary ordered basis \(c\) by multiplying the expression above by \(b.\det(c)\). When \(c\) has the same orientation as \(b\), the determinant is positive and the result transfers the bound with this same factor. The three statements assume only one supplied frame and its six evaluations. Choosing Hermitian frames for the given \(J\), establishing the analytic coefficient estimates, and any cutoff argument are separate components of E07.

The pinned build `lake build SmoothPoincare.QAF.TameHermitianSquare` passed on Lean `4.35.0-rc3` with mathlib `c55e6e786f49` and DifferentialGeometry `788efe978944`. An imported `lake env lean` probe checked the exact types and printed only `propext`, `Classical.choice` and `Quot.sound` for all three declarations. It decoded actual two-forms from the six Cartesian coefficients and independently computed the flat square \(2\) from \((1,0,0,0,0,1)\), and the pure anti-invariant square \(2(p^2+q^2)\) from \((0,p,q,q,-p,0)\). The latter has zero evaluation on every \(J\)-line, consistent with the separate strict-eigenvalue premise.
