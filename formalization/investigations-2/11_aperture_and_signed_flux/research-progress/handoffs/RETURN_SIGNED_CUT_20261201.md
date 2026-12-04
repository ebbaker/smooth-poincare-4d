# QAF-F11-E02/E03 · Aperture comparison and the signed helicity integrand

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. This bounded E assignment specifies `gpt-6.2-sol` at ultra effort. Exact serving settings are unavailable. The baseline is `d3a456c74437608f191a2c637e851ba4aa91aa0f`. The inspected aperture and signed-flux sources have SHA-256 prefixes `2b68fc2f4591` and `0a06b6bb8715`, agreeing with the owner's source record. [Aperture manuscript](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/aperture.tex) · [Signed-flux manuscript](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/signed_flux.tex) · [Sole owner register](../02_REGISTER.md)

## Aperture distortion

`apertureDistortionLowerBound` proves
\[
\frac{k^2-1}{k^2+1}\le \max(|u-1|,|k^2u-1|)
\]
for all real $k,u$, including the manuscript's $k>1,u>0$. If $e$ is the maximum on the right, then $-(u-1)\le e$ and $k^2u-1\le e$. Adding the second inequality to $k^2$ times the first gives $k^2-1\le (k^2+1)e$. The division is by a strictly positive denominator. Application on the ordinary type still takes the original trace measurements at the fixed point and outside the support. The angular diffeomorphism and its radial extension belong to the geometric part of E02. [Lean implementation](../../../../SmoothPoincare/QAF/SignedHelicity.lean) · [Aperture manuscript](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/aperture.tex)

## Helicity integrand

For any smooth real one-form $A$ on a boundaryless smooth manifold modeled over a real normed space, `exteriorDerivative_helicity` proves $d(A\wedge dA)=dA\wedge dA$ as an equality of the pinned smooth degree-four alternating-form sections. The associativity reindexing and the block permutation act as the identity on the four slots for degrees $(1,2)$. The identity $d^2A=0$ makes the second wedge term vanish. The carrier can be the open twice-punctured manifold on which the actual exterior $A$ is smooth. [Pinned Leibniz rule](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Tensor/Exterior/Leibniz.lean) · [Lean implementation](../../../../SmoothPoincare/QAF/SignedHelicity.lean)

## Signed Stokes input

Write $\tau=A\wedge dA$ on the same exterior. In `helicity_eq_outerFlux_sub_volume_of_signedStokes`, the supplied integration maps and their stated identity are
\[
\int_K d\tau=\int_{H_{R_*}}\tau-\int_{S_s}\tau,
\qquad \int_{H_{R_*}}\tau=\Phi.
\]
The checked conclusion is $\int_{S_s}\tau=\Phi-\int_K dA\wedge dA$. All integrands in this conditional statement use the same $A$. [Lean implementation](../../../../SmoothPoincare/QAF/SignedHelicity.lean)

The remaining Stokes input is to construct the signed integration maps for the actual compact four-dimensional region $K$ and provide that compatibility for the restrictions of the ambient forms. The marked end sphere is oriented by the increasing inverted radius in its physical orientation. The raw inverted Cartesian volume is negative in that orientation, and $\beta_1\wedge\beta_1=-d^4x_p$ is positive physically. The ordinary cut is marked outward from the excised ordinary ball and is inward relative to the outward boundary of $K$. Thus the signed boundary is $H_{R_*}-S_s$. The evaluation of the outer integral as $\Phi_{R_*}=\pi^2R_*^4/2$ is a separate normalization. Independence from a different primitive on the ordinary sphere, oriented angular naturality, and the positive-ball implication require their own integration inputs. [Signed-flux manuscript](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/signed_flux.tex) · [Signed-cut readback](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/research-progress/handoffs/RETURN_E25_STOKES_REPLAY_20261201.md)

A pinned route uses `integral_sublevel_divergence_eq_levelSet_flux_of_isCompact` once $K$ is realized as a compact regular sublevel of the actual carrier. For a supplied compact smooth boundary model, `integral_divergence_g_with_boundary_eq_surfaceMeasure_flux` gives the global divergence integral and outward normal flux. Either route needs the signed conversion $\tau=\iota_X\nu$ for a positive smooth volume $\nu$, identification of $d\tau$ with the divergence density, and identification of the outward flux with the two oriented pulled-back form integrals on the marked spheres. The existing `integral_exteriorDerivative_smoothCube` supplies a degree-three local check and individual coordinate face signs. [Pinned regular-sublevel divergence](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Analysis/Integration/DivergenceTheorem/RegularSublevel.lean) · [Pinned boundary divergence](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Analysis/Integration/DivergenceTheorem/WithBoundary/BoundaryContribution/WeightedStokes.lean) · [Coordinate-box Stokes](../../../../SmoothPoincare/MasterTwo/CompactPeriodStokes.lean)

## Pinned verification

The checked pins are Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. The targeted `lake build SmoothPoincare.QAF.SignedHelicity` passed with 3,318 jobs from `formalization/`. An external temporary file imported the module and ran `#check`, `#print`, and `#print axioms` on all three named declarations under `SmoothPoincare.QAF`. Each axiom report is `[propext, Classical.choice, Quot.sound]`. The Lean source SHA-256 is `878528ea9d5c74deb61aa7e9c51d93ad03c9b1cf12fa56a431997c1a63ce94b5`.
