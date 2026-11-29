# LCP-E23 · Independent replay of the first-shell death

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen task specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Checkout `7d7a0b949290`, request SHA-256 prefix `64cb746e9fa1`. Reconstructed from Gerig Example 1.7 and Taubes's defining forms in §2. [Frozen request][request] · [Gerig, arXiv v3, p. 3][gerig] · [Taubes, pp. 558–559][taubes]

**Verdict.** For every genuinely matched initial form in the stated parameter class, there is a smooth exact deformation of closed forms supported in radius \(2\sqrt\epsilon\). The starting twisted circle shrinks to a point at \(t=\epsilon\) and disappears. The spatial derivative at that point has rank two, the space-time derivative has rank three, and every other point off the stated zero set has positive square throughout. The first-shell argument applies to the original cutoff without a slope bound beyond the positivity of its actual initial shell. The same exact-patch hypothesis is sufficient on an oriented ambient four-manifold.

## Exact square on the first shell

Use the physical complex coordinates \((z,w)\), Euclidean complex orientation with volume \(V\), \(q=|z|^2+|w|^2\), \(\delta=\sqrt{2\epsilon}\), and \(\omega_{\rm st}=(i/2)(dz\wedge d\bar z+dw\wedge d\bar w)=d\alpha\), where \(\alpha\) is its standard radial primitive. Let \(\beta_\delta(q)=\beta(q/\delta^2)\) be the original smooth nondecreasing cutoff, zero through \(q=\delta^2\) and one from \(q=2\delta^2\). Write the birth form in (2.2) as
\[
 \mu_G=(|z|^2-|w|^2-\epsilon)\omega_{\rm st}-\Im(M\,dz\wedge dw),
 \qquad M=R_Gw-\bar z\bar w.
\]
The actual matched form is \(\Omega_0=\kappa[\mu_G+d(\beta_\delta\alpha)]\) in the core and the first shell, with \(\kappa=T^{-1}>0\). Use the same physical chart, constants and completed form. Define globally
\[
 \Omega_t=\Omega_0+t\kappa\,d\big((1-\beta_\delta)\alpha\big),\qquad 0\le t\le1,
\]
where the one-form in the derivative is extended by zero. In these coordinates set \(b_t=t+(1-t)\beta_\delta\), \(A_t=|z|^2-|w|^2-\epsilon+b_t\), and \(c_t=q\,\partial_q b_t=(1-t)c_0\) with \(c_0=q\,\partial_q\beta_\delta\ge0\). [Taubes, (2.2), (2.5)–(2.7)][taubes]

For the Euclidean radial vector \(\mathcal R\) and standard complex structure \(J\), \(dq=2\mathcal R^\flat\) and \(\alpha=(J\mathcal R)^\flat/2\). Thus \(dq\wedge\alpha\) is \(q\) times the oriented area form on the complex radial line. In a unitary frame with that line first, the \((1,1)\) part of \(\Omega_t/\kappa\) has eigenvalues \(A_t+c_t,A_t\), and its wedge product with the \((2,0)+(0,2)\) part vanishes. The latter part has square \(2|M|^2V\). Hence, directly from the defining forms,
\[
 \frac{\Omega_t^2}{2\kappa^2 V}=A_t(A_t+c_t)+|M|^2.\tag{1}
\]
In particular no cutoff derivative enters \(M\). For the first shell, this uses the exact square from (2.7). The displayed expansion in (2.8) appears to put a cutoff derivative inside its mixed absolute square, which is incompatible with the rank-one \((1,1)\) calculation. The input used below from the genuine completion is positivity at \(t=0\), with (1) used for the coefficient algebra. [Taubes, (2.7) and (2.8)][taubes]

## Positivity at every time

On \(2\epsilon\le q\le4\epsilon\), \(|z|,|w|\le2\sqrt\epsilon\) and \(R_G/\sqrt\epsilon\ge100\). If \(A_t\ge0\), all terms contributing in (1) are nonnegative. A zero would require \(M=0\), hence \(w=0\) because \(R_G>|z|\). At \(w=0\), \(A_t=q-\epsilon+b_t\ge\epsilon\), which gives strict positivity.

If \(A_t<0\), set \(x=-A_t\), \(p=-A_0\). Then \(0<x\le p\), since \(A_t=A_0+t(1-\beta_\delta)\). If \(c_0\ge2p\), the function \(x\mapsto x^2-c_0x\) is nonincreasing on \([0,p]\). As \(c_t\le c_0\), the right side of (1) is at least \(p^2-c_0p+|M|^2\), the strictly positive coefficient at \(t=0\). If \(c_0<2p\), completing the square gives
\[
 x^2-c_t x+|M|^2\ge |M|^2-c_t^2/4>|M|^2-p^2.
\]
In this case \(0<p=2|w|^2+\epsilon-q-\beta_\delta\le2|w|^2\le4\sqrt\epsilon|w|\), and \(|M|\ge(R_G-|z|)|w|\ge98\sqrt\epsilon|w|\). This proves strict positivity even at points of large cutoff slope, provided the original matched form is positive there.

For a fixed smooth profile, first-shell starting positivity also follows from \((R_G-2\sqrt\epsilon)^2>2\sup c_0\), since when \(A_0<0\) the potentially negative term is bounded below by \(-2c_0|w|^2\). Conversely, monotonicity with the stated plateaux alone does not imply first-shell positivity at a fixed \(R_G\) across every possible cutoff profile. For instance, at \(z=0\), \(|w|^2=3\epsilon\), take \(\beta_\delta=\epsilon\) and \(c_0>R_G^2+3\epsilon\). These can be achieved by concentrating a positive smooth derivative near the interior cutoff coordinate \(3/2\), with even smaller support when its specified value is steeper. Then (1) at \(t=0\) is \(9\epsilon^2-3\epsilon c_0+3R_G^2\epsilon<0\). Such a profile at those constants lies outside the class of genuinely matched positive inputs. There is no additional slope restriction on the interpolation of an initial form inside that class.

## The zero set and the end of the deformation

On \(q\le2\epsilon\), \(b_t=t\) and \(c_t=0\). The form there is Euclidean self-dual and is exactly \(\kappa\) times the birth model with birth parameter \(\epsilon-t\), keeping \(R_G\) fixed. In the core \(R_G>|z|\), so \(M=0\) if and only if \(w=0\). Thus the zeros are precisely \(w=0\), \(|z|^2=\epsilon-t\) for \(0\le t\le\epsilon\). Every \(0\le t<\epsilon\) gives one smooth circle. The linear map in the normal \(w\) directions, \(\dot w\mapsto R_G\dot w-\bar z\overline{\dot w}\), is invertible, and the planar radial direction differentiates \(|z|^2\) nontrivially. The spatial derivative has rank three with Euclidean positive image there.

The twist also persists up to the death. Put \(z=\rho e^{i\theta}\) with \(\rho=\sqrt{\epsilon-t}>0\), use the clockwise tangent \(-ie^{i\theta}\), and contract the normal derivative with it using the Euclidean metric. Dividing by \(\kappa\), the radial eigenvalue is \(2\rho\) and the real normal \(w\)-block is \(\dot w\mapsto R_G e^{-i\theta}\overline{\dot w}-\rho\dot w\). The eigenvalues of that block are \(R_G-\rho\) and \(-R_G-\rho\), with the negative line \(ie^{-i\theta/2}\mathbb R\). A unit vector spanning that line changes sign after one turn. At \(t=\epsilon,z=w=0\) the spatial derivative has rank two from the \(w\)-block. The \(t\)-direction supplies the third independent component \(\kappa\omega_{\rm st}\). The space-time zero set is the smooth graph \(w=0,t=\epsilon-|z|^2\) with a nondegenerate maximum of time at the origin, giving the ordinary single-circle death. For \(\epsilon<t\le1\) there are no zeros. [Gerig, Example 1.7][gerig] · [Marked orientation and residue][scale]

The perturbing primitive and all its jets vanish where \(q=4\epsilon\), and beyond it the original completed form holds unchanged. Thus the same smooth ambient embedding, numerical pole residue and distant cap remain fixed. If the original cutoff reaches one earlier, the support ends at that earlier radius. At the old core rim \(q=2\epsilon\), the perturbation adds \(t\kappa\omega_{\rm st}\) and the old fixed planar disk of radius \(\delta\) gains flux \(t\kappa\pi\delta^2\). The unchanged-seam assumption in the earlier fixed-core obstruction is therefore absent here. The endpoint is obtained by an exact path through the genuine first shell, with the original matching farther out throughout that path. [Old core flux constraint][fixed]

For transplantation, an oriented coordinate embedding of the closed radius-\(2\sqrt\epsilon\) ball, in the interior away from the cap, suffices provided the given closed form pulls back to the exact initial polynomial plus cutoff there and is symplectic off its designated zeros on the exterior. The ambient form supplies the original shell up to the cutoff plateau, a radial extension of at most \((2-\sqrt2)\sqrt\epsilon\) past the original core sphere. Smooth extension of the perturbation by zero uses flatness at the plateau. No additional region with the formula and no exterior isotopy is needed. If the matched patch contains every zero, the endpoint is symplectic on the full ambient puncture. A form with only a local germ at the circle still needs the enclosing ball and first-shell matching on that ball. The result concerns closed forms and fixes the end germ throughout.

[request]: ../research-progress/handoffs/REQUEST_E22_E23_FIRST_SHELL_DEATH_20261129.md
[scale]: ../notes/E01_MARKED_SCALE_20261129.md
[fixed]: E12_ENDPOINT_REPLAY_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3
