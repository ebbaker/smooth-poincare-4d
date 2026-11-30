# M2F-03-E03 · Signed comparison on the actual chart shell

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Frozen E input `a3373c7d93f02f1e8f0157eb3654b6a0911ea83a`. Lead selection GPT-6.2 Astra/ultra, bounded helper configuration GPT-6.2 Sol/ultra. Actual serving settings unavailable. [Request](REQUEST_M2F_03_SHELL_COMPARISON_20261130.md) · [Lean module](../../../../SmoothPoincare/MasterTwo/SignedKernelShell.lean)

## Checked boundary estimate

In `BallKernelSpace = EuclideanSpace ℝ (Fin 4)` with standard `volume`, take one measurable shell $S$ containing the open radius-$\ell$ ball about each point of $\partial\Omega$, with $\ell>0$. The actual quartic kernel also vanishes on the cutoff sphere. Its integral against any scalar only sees $S$ and its exact shell mass is one. For trial $q$ and true scalar $f$, assume $q,f-q\in L^2(S)$, with scalar norms bounded by $H,E$, respectively. Assume the true value at every boundary center equals its kernel mean. A nonempty `Finset (frontier Ω)` supplies the net, with at least one net center of distance at most $\eta$ for every boundary point. The returned inequality is

$$
 f(x)\ge \min_j \int_S k_\ell(z-z_j)q(z)\,dz
  -\frac{\sqrt{24/5}}{\pi\ell^2}E
  -\eta\frac{\sqrt{96/5}}{\pi\ell^3}H
\qquad (x\in\partial\Omega).
$$

Both comparisons use indicator extensions from the same measured shell. Hölder with exponents $2,2$ yields integrability of the pairing products and both bounds. For the residual term the centered kernel square integral is the E02 moment by translation invariance. For the trial term `quarticBallKernel_centers_l2` supplies the two-center estimate including zero displacement. The fixed-projection version applies the Euclidean Cauchy–Schwarz bound to one constant unit test vector, which is used for the true field, every net moment and the full boundary. [Manuscript, `prop:signed`](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) · [Independent paper replay](../../../../../papers/master-2/reviews/E20_SIGNED_RESIDUAL_REPLAY_20261129.md) · [Kernel translation return](RETURN_M2F_03_KERNEL_TRANSLATION_20261130.md)

## Measured energy transfer and geometric scope

`signedShell_conformalEnergy` takes the measured pushforward of the physical shell by the chart as $e^{4\psi}$ times the restricted Euclidean volume, and identifies the physical squared length of the same coefficient field there with $e^{-4\psi}$ times its Euclidean squared length. Integrability of the physical energy then supplies Euclidean shell `MemLp` and the exact equality of integrals, by cancellation of the explicit factors. One can apply this twice on the same chart and shell to the trial and the residual. To use the global residual, `setIntegral_le_integral` bounds its shell energy by the nonnegative finite global energy supplied by the signed residual proof. These inputs leave the oriented closed self-dual chart identification, the harmonic mean and the minimum principle as distinct dependencies. The scalar estimate applies on the complete chart boundary, and the supplied chart identity is required to interpret it for a physical form. [Physical residual](../../../../SmoothPoincare/MasterTwo/SignedResidual.lean) · [Blueprint](../../../../blueprint-2/src/signed_estimates.tex)

## Replay

From `formalization/`, `lake build +SmoothPoincare.MasterTwo.SignedKernelShell` passed with 3,075 jobs on Lean `4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. Direct imports are `SmoothPoincare.MasterTwo.SignedKernelTranslation` and `Mathlib.MeasureTheory.Function.L2Space`. A separate `lake env lean` import checked the types and `#print axioms` for `quarticBallKernel_integral_eq_shell`, `quarticBallKernel_shell_mass`, `quarticBallKernelShellMoment`, `quarticBallKernel_signed_boundary_lowerBound`, `quarticBallKernel_signed_boundary_projection_lowerBound` and `signedShell_conformalEnergy`. All six axiom checks reported `propext`, `Classical.choice` and `Quot.sound`. The same check specialized mass to the open kernel ball and recovered scalar `MemLp` from physical energy in the identity chart with zero conformal exponent. [Pins](../../../../lake-manifest.json)
