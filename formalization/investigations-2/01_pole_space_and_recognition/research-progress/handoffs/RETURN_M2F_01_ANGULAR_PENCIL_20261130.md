# E03-P return · The frozen angular pencil on the unit sphere

30 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Sol 6.2/ultra was requested. Actual serving model
and effort are unavailable. Input checkout
`bcacf7aa9e3b53827c6f4cd542049ed4cb6f4113`.
[Request](REQUEST_M2F_01_SMOOTH_PENCIL_20261130.md) ·
[Marked transport](../../notes/B02_MARKED_JET_OVERLAP_20261130.md) ·
[Scientific A1, §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md) ·
[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedAngularPencil.lean)

The four complex input and output coordinates are the complexification of the
existing real Cartesian coefficients. The output keeps the negative divergence
row and the three coordinate-positive chiral rows for the inverted marked
orientation. The derivative is the real Fréchet derivative.

Let \(S_j=\sigma(e_j)\) be the real flat symbol at the \(j\)-th coordinate
covector, with entries embedded in \(\mathbb C\). For the ambient extension
\(\psi\) of a complex four-vector on the unit sphere set
\[
 P(q)\psi(\theta)=
 \sum_j S_j\Big(\theta_j q\,\psi(\theta)+
 d\psi_\theta(e_j-\theta_j\theta)\Big).
\]
`flatAngularPencil_apply` states this formula. The factor \(\theta_j\) comes
from the logarithmic radial derivative, and the angular direction is
orthogonal to \(\theta\). For \(q=i\lambda\) and \(x\ne0\) the separated lift is
\[
 a_q(x)=\exp(q\log|x|)\,\psi(x/|x|),\qquad
 |x|D_0^{\mathbb C}a_q(x)=\exp(q\log|x|)\,(P(q)\psi)(x/|x|).
\]
`flatComplexD0_flatAngularLift` proves this identity by the product rule
and the pinned project identity for the derivative of the logarithmic
Cartesian cylinder. `flatComplexD0_realComponent` recovers the same real
flat operator on each of the real and imaginary components. The lift
preserves the supplied regularity off zero, is homogeneous for positive
scaling in the existing complex-power convention, and equals the profile
on the sphere. The separation identity also proves
`flatAngularPencil_congr`, which makes the angular expression independent
of a differentiable ambient extension.

Any intrinsic smooth profile on the mathlib smooth unit three-sphere has
the canonical degree-zero extension by normalization.
`contDiffAt_intrinsicAngularExtension` proves off-zero smoothness using
the smooth sphere-valued normalization on the open puncture.
`hasFlatAngularMode_iff_intrinsic` identifies the ambient and intrinsic
kernel conditions at each positive order. A nonzero \(C^2\) profile already
gives a `HasFlatGaugeMode` at the given exponent. Conversely every supplied
`HasFlatGaugeMode` restricts to a nonzero \(C^2\) angular profile, and its
separated lift agrees with that homogeneous field away from zero.

`flatAngularExceptionalWeights` uses a **smooth intrinsic** mode, via its
equivalent smooth extended-profile condition, for frequency \(\lambda\)
with Euclidean weight \(t=-\operatorname{Im}\lambda\).
`flatAngularExceptionalWeights_mode` supplies the existing frozen-kernel
witness and `not_mem_flatAngularExceptionalWeights` excludes \(-3<t<0\).
The smooth exceptional set uses the proved direction from smooth angular
modes to homogeneous solutions. The \(C^2\) converse has no additional
smoothness claim. Applying a Fredholm theorem to the curved global family,
proving global stability, and showing both midpoint null spaces vanish are
separate obligations.

## Verification

`lake build +SmoothPoincare.MasterTwo.WeightedAngularPencil` passed
with 4,364 jobs under Lean `4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. A scratch file that imports only
the module checked the explicit types and transitive axioms of all 26
named public declarations in the source. Every report gives only
`propext`, `Classical.choice`, and `Quot.sound`.
