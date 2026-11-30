# M2F-03-E03 · Quartic kernel mean for a harmonic scalar

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet based on `a3373c7d93f02f1e8f0157eb3654b6a0911ea83a`. The request records Astra/ultra for the lead and Sol 6.2/ultra for bounded helpers. Actual serving model and effort are unavailable. [Frozen request](REQUEST_M2F_03_HARMONIC_MEAN_20261130.md)

## Checked statements

Let `BallKernelSpace` be `EuclideanSpace ℝ (Fin 4)` with Lebesgue measure. For any center $x$ and radius $\ell>0$, a real scalar $f$ harmonic on $B(x,\ell)$ and continuous on its closure satisfies
$$
k_\ell(\cdot-x)f\in L^1(\mathbb R^4),\qquad
\int_{\mathbb R^4}k_\ell(z-x)f(z)\,dz=f(x),\qquad
k_\ell(z)=\frac{12}{\pi^2\ell^4}(1-\|z\|^2/\ell^2)_+^2.
$$
The scalar hypotheses are Mathlib's `InnerProductSpace.HarmonicOnNhd` on the open ball and continuity on the closed ball. The companion volume mean holds on every $B(x,r)$ with $0<r<\ell$. These are the scalar chart assertions used in the signed test. [Lean module](../../../../SmoothPoincare/MasterTwo/SignedKernelHarmonicMean.lean) · [Master manuscript, prop:signed](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) · [E20 replay](../../../../../papers/master-2/reviews/E20_SIGNED_RESIDUAL_REPLAY_20261129.md)

| Public declaration under `SmoothPoincare.MasterTwo` | Checked conclusion |
| --- | --- |
| `quarticBallKernelLayerWeight_nonneg` | The weight $48r(\ell^2-r^2)/(\pi^2\ell^8)$ is nonnegative on $[0,\ell]$. |
| `quarticBallKernel_eq_integral_layers` | Integrating that weight times the indicator of $B(x,r)$ over $0<r\le\ell$ gives $k_\ell(z-x)$ at every $z$. |
| `quarticBallKernel_mean_of_volume_mean` | The volume means at all strictly smaller positive radii suffice for the integrable signed quartic mean under continuity on the closed ball. |
| `harmonicBall_volume_mean` | Harmonicity gives the volume mean at each strictly smaller positive radius. |
| `quarticBallKernel_harmonic_mean` | Combining the preceding results gives the displayed integral identity from harmonicity. |

## Proof and pinned predecessors

The searches of both pins located the planar circle mean in Mathlib and the regular-sublevel divergence theorem in DifferentialGeometry. The planar theorem is for a complex-plane domain. The regular-sublevel theorem expresses flux with the induced Riemannian level-set measure. For the four-dimensional volume mean, the checked proof uses the Euclidean divergence identity in compact test form. [Mathlib planar theorem](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Complex/Harmonic/MeanValue.lean) · [DifferentialGeometry regular-sublevel divergence](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Analysis/Integration/DivergenceTheorem/RegularSublevel.lean)

For $0<r<\ell$, the positive part $(r^2-\|z-x\|^2)_+$ is a compactly supported Lipschitz test. In each orthonormal direction the corresponding component of $Df$ admits a Lipschitz extension from the closed subball. Euclidean line-derivative integration by parts gives the derivative of the test away from the volume-null sphere. Summing the identities and using the actual Laplacian yields $\int_{B(x,r)}Df(z)(z-x)\,dz=0$. Integrating $f(x+tu)$ on the fixed unit ball and differentiating in $t$ expresses the derivative as the rescaled radial integral. It vanishes on $0<t<r$. The one-dimensional mean-value theorem gives the volume mean by evaluating at $0$. [Mathlib line-derivative integration by parts](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Calculus/Rademacher.lean) · [Mathlib differentiation under the integral](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Calculus/ParametricIntegral.lean)

The layer weight is the derivative of $-12(\ell^2-r^2)^2/(\pi^2\ell^8)$. It integrates from $\|z-x\|$ to $\ell$ when $\|z-x\|<\ell$, and the layer interval is empty at and beyond the cutoff sphere. Signed Fubini is applied on the finite product of the radial interval and the closed test ball, with integrability proved on that product. The endpoint radius $\ell$ is Lebesgue-null in the layer integral, so the strict subradius mean suffices. The exact layer normalization follows by the same Fubini identity for the constant test $1$, translation invariance, and the E02 mass $1$ with coefficient $12/(\pi^2\ell^4)$. The theorem accepts signed scalars. [E02 kernel moments](RETURN_M2F_03_E02_20261129.md)

## Replay

From `formalization/`, `lake build +SmoothPoincare.MasterTwo.SignedKernelHarmonicMean` passed with 2,922 jobs. A separate `lake env lean` file importing the built module checked the public types and ran `#print axioms` on all five declarations in the table and on `quarticBallKernelLayerWeight`. Every check reported only `propext`, `Classical.choice` and `Quot.sound`. The same import checked the exact mean and integrability for arbitrary constant scalars at any center and zero layer value at every cutoff point. The pinned inputs were Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. [Lake manifest](../../../../lake-manifest.json)

The signed estimate still needs the chart-specific derivation of harmonicity from the original closed self-dual pole scalar and the propagation step on the actual closed native domain. The chart ball and its scalar in this module are Euclidean inputs. [Signed estimate blueprint](../../../../blueprint-2/src/signed_estimates.tex)
