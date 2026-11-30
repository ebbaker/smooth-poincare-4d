# M2F-03-E03 · Translation of the actual quartic test kernel

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet at input `6f2dc19bfafd8acd4351a652b9194feb419c966d`. Selected lead Astra/ultra, bounded helper configured Sol 6.2/ultra. Actual serving settings unavailable. [Request](REQUEST_M2F_03_KERNEL_TRANSLATION_20261130.md) · [E02 kernel moments](RETURN_M2F_03_E02_20261129.md)

## Checked translation estimate

For every $\ell>0$ and every vector $v$ in the fixed Euclidean chart space `BallKernelSpace`, the module proves square integrability and the estimate

$$
\left(\int_{\mathbb R^4} (k_\ell(z+v)-k_\ell(z))^2\,dz\right)^{1/2}
\le |v|\frac{\sqrt{96/5}}{\pi\ell^3},
\qquad k_\ell(z)=\frac{12}{\pi^2\ell^4}(1-|z|^2/\ell^2)_+^2.
$$

The code differentiates the squared positive part at zero as well as on its two open sides. The Fréchet derivative of the actual kernel vanishes on $|z|=\ell$, and the constant-direction derivative is continuous with compact support. The fundamental theorem of calculus writes the kernel difference as the integral of that derivative on $z+tv$, $0\le t\le1$. Jensen's inequality bounds its square above by the integral of squares on the unit time interval. Fubini and invariance of Euclidean volume under translation then give the squared derivative moment at $v$. For $v\ne0$ homogeneity uses the E02 direction $v/|v|$, and at zero the squared derivative is zero. The result uses the directional moment $96/(5\pi^2\ell^6)$ exactly. [Lean module](../../../../SmoothPoincare/MasterTwo/SignedKernelTranslation.lean) · [Master manuscript, prop:signed](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) · [Master E20 replay](../../../../../papers/master-2/reviews/E20_SIGNED_RESIDUAL_REPLAY_20261129.md)

| Public declaration under `SmoothPoincare.MasterTwo` | Conclusion |
| --- | --- |
| `quarticBallKernel_fderiv_onSphere` | The full Fréchet derivative vanishes at every point of the cutoff sphere. |
| `quarticBallKernel_translation_l2` | The squared difference is integrable and the displayed bound holds for every shift. |
| `quarticBallKernel_centers_l2` | The same estimate for the difference $k_\ell(z-x)-k_\ell(z-y)$ uses $v=y-x$ and costs $|x-y|\sqrt{96/5}/(\pi\ell^3)$. |

## Replay and remaining inputs

From `formalization/`, `lake build +SmoothPoincare.MasterTwo.SignedKernelTranslation` passed cleanly with 2,839 jobs. Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a` are unchanged. A separate `lake env lean` import checked all three public types and their axioms. Each axiom query reported `propext`, `Classical.choice` and `Quot.sound`. The same import verified zero value and zero derivative at $z=\ell e$ for any unit $e$, vanishing $L^2$ difference at zero shift, and the stated distance bound upon reversing the two centers. [Package pins](../../../../lake-manifest.json)

For the signed estimate, the two center coordinates, radius, and zero-extended trial scalar come from the same marked Euclidean chart. The checked statement is the kernel $L^2$ inequality which Cauchy–Schwarz uses for that pairing. The harmonic radial mean, conversion to the global residual and physical shell norms, and the minimum principle on the original domain remain separate formal inputs for `m2:est-signed`. [Blueprint](../../../../blueprint-2/src/signed_estimates.tex)
