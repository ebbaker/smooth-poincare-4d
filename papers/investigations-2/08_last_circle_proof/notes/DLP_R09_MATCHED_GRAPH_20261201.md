# A positive primitive across the full first matching region

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Selected research lead retained, serving variant and effort unavailable. Base 6945e9e9c890. DLP-E11 and E15b use the [frozen graph and normalization](../research-progress/handoffs/DLP_R09_BOUNDARY_REQUEST_20261201.md) and [explicit primitive request](../research-progress/handoffs/DLP_R10_MARKED_MOMENTS_REQUEST_20261201.md). The result concerns one marked standard puncture. The [separate reconstruction](../reviews/DLP_R09_GRAPH_REPLAY_20261201.md) uses the signed graph formula directly.

## The ball and its clock

Use the complex-oriented Gerig–Taubes control on \(\mathbb C^2\), with \(p=\infty\), the original cap cut in its standard end and the signed residue \(dy_1\wedge dy_2-dy_3\wedge dy_4\) in the positive compact chart. In scaled coordinates the physical point is \(\sqrt\epsilon(Z,W)\). Put
\[
 \epsilon=2^{-60},\quad \kappa=2^{-80},\quad P=\kappa\epsilon^2,\quad
 B=\epsilon^{-1},\quad \lambda=2^{80},\quad k=\lambda/B=2^{20},
 \quad a_0=PB=\kappa\epsilon .
\]
The prescribed completed form \(\Omega\) has exactly the twisted zero circle \(W=0,\ |Z|=1\). The raw control has its original normal jet. The calculation uses the fixed dyadic realization of the matching. [Pole marking and jet](E01_MARKED_SCALE_20261129.md) · [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938v3#page=3) · [Dyadic realization](TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md)

For \(u=(z,w)\in S^3\) take
\[
 r=3+\tfrac74\Re w,\qquad \Psi(u)=r u,\qquad H=\sqrt\epsilon\,\Psi(S^3).
 \tag{1}
\]
Here \(5/4\le r\le19/4\), and \(r=3\) in every direction through the zero circle. For a smooth inside marking, start with the scaled radius-three coordinate ball. On its ambient space take the radial vector field \((r(u)-3)\chi(R)\partial_R\), with \(\chi=1\) on \([19/16,77/16]\) and supported in \((9/8,5)\). Extend by zero near the origin. Its flow carries \((3+t)u\) at time one to \((r(u)+t)u\) for \(|t|\le1/16\), since the full radial segment stays in the plateau. Composing this orientation-preserving flow with \(x\mapsto 3x\) and the physical dilation parametrizes the closed ball. Its isotopy fixes a neighborhood of every zero and the entire marked cap and end. The two-sided collar lies below the next matching radius \(4\sqrt2\) in scaled units. Throughout, tensors are evaluated on the original form in the physical image.

Let \(g_r=\nabla_0\log r\) in the unit sphere metric. The outward unit normal \(n\), scaled Euclidean surface Jacobian \(j\), and original physical surface density \(m\) are
\[
 n=\frac{u-g_r}{\sqrt{1+|g_r|^2}},\qquad
 j=r^3\sqrt{1+|g_r|^2},\qquad m=\epsilon^{3/2}j .
 \tag{2}
\]
Increasing radius is outward. We have \(|g_r|\le7/5\), \(E\cdot n>1/2\) for \(E=ru\), and \(1<j<128\) since \(j=r^2\sqrt{r^2+|\nabla_0r|^2}\) and \(|\nabla_0r|\le7/4\). Write \(\eta=(\sqrt\epsilon\Psi)^*\Omega|_{S^3}\) for the actual trace, \(\iota_V dV_0=\eta\), and \(\iota_K(m\,dV_0)=\eta\). The physical field is \(K=V/m\).

## The complete boundary trace and the Hopf test

Write \(\sigma=dX_1\wedge dX_2+dX_3\wedge dX_4\) in the scaled complex coordinates, \(J\) for multiplication by \(i\), \(\alpha_0=\iota_E\sigma/2\), and \(T_f=\Re(i f\,dZ\wedge dW)\). Let \(Q=|Z|^2+|W|^2\), \(b(Q)=B\beta(Q/2)\) for the fixed first cutoff. It vanishes up to \(Q=2\), equals \(B\) from \(Q=4\) to our outer collar, and \(|b'|\le4B\). The next shell starts at \(Q=32\). In this region the scaled pullback of the physical form is \(P\omega_G\), with
\[
 \omega_G=(|Z|^2-|W|^2-1+b)\sigma+
         T_{\lambda W-\bar Z\bar W}+b'\,dQ\wedge\alpha_0 .
 \tag{3}
\]
This is the birth polynomial plus the full derivative of the matching primitive. [Taubes, §2, (2.2), (2.5)–(2.7)](https://doi.org/10.4310/MRL.2006.V13.N4.A6) · [Cutoff and slope](TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md)

In particular \(\eta=P\Psi^*\omega_G\) is explicit on all of \(S^3\). Evaluate the first two terms of (3) at \(Z=rz,W=rw\) on \(D\Psi\,Y=rY+dr(Y)u\). The last term pulls back to \(b'(r^2)r^3\,dr\wedge\vartheta\), where \(\vartheta=\sigma(u,\cdot)|_{TS^3}\). These global formulas also give the two seam values. The last term is generally present on the graph.

At \(u=(1,0)\) the form is \((B+8)\sigma\) before pullback and multiplication by \(P\). Since \(\|D\Psi\|\le\sqrt{(19/4)^2+(7/4)^2}<6\), the round norm of \(\eta/a_0\) there is less than \(37\). At \(u=(0,-1)\), \(r=5/4,\ dr=0,\ b=b'=0\). The remaining form is Euclidean self-dual. The norm of its restriction to an oriented unit three-plane is the norm of its coefficient vector in the quaternionic basis, so
\[
 |\eta/a_0|=\frac{r^2}{B}\sqrt{(1+r^2)^2+\lambda^2r^2}\ \ge\ r^3 k .
\]
The ratio of these two round norms exceeds \(5/3\). A \(1/4\) comparison to any unit positive Hopf field at any single scale would put all of them between \(3/4\) and \(5/4\) times that scale. Thus the first test fails in this marking.

## A reference determined by the two leading terms

Take
\[
 \omega_* =d(b\alpha_0)+T_{\lambda W},\qquad
 \gamma_*^G=b\alpha_0+\tfrac13\iota_E T_{\lambda W}.
\]
The linear form is closed and has dilation weight three, giving \(d\gamma_*^G=\omega_*\). The reference sign follows from its actual coefficients. Let \(X_*\) satisfy \(\iota_{X_*}dA_{\Psi}=\omega_*|_{T\Psi}\) with the outward scaled Euclidean volume. Equivalently \(X_*^\flat=\iota_n(*_4\omega_*)\). Write \(L\) for the skew map of \(T_{\lambda W}\) at the point and \(\ell=\lambda|W|\). In the oriented Euclidean metric, \(L^2=-\ell^2 I\) and \(LJ=-JL\), as follows from the real and imaginary parts of \(dZ\wedge dW\).

First contract the self-dual part \(b\sigma+T_{\lambda W}\), leaving the \(b'\) term for a separate estimate. Its contribution to \(\gamma_*^G(X_*)\) is
\[
 (E\cdot n)(b^2/2+\ell^2/3)+\tfrac b6\langle JE,Ln\rangle.
\]
Indeed the two mixed contractions have opposite signs and weights \(1/2,1/3\). Since \(Jn\perp Ln\), the absolute mixed contribution is at most \((E\cdot n)b\ell |g_r|/6\). Using \(2b\ell\le b^2+\ell^2\) and \(|g_r|\le7/5\), the self-dual contribution is at least \((E\cdot n)(b^2+\ell^2)/5\).

For \(r\ge2\), \(b=B,\ b'=0\), and the result exceeds \(B^2/10\). For \(r\le2\), (1) gives \(-\Re w\ge4/7\). Hence \(\ell/B\ge 5k/7>2^{19}\), including the raw core and the whole active cutoff. The simple two-form \(dQ\wedge\alpha_0=E^\flat\wedge(JE)^\flat\) has comass \(r^2\). The full derivative term costs at most
\[
 4B r^3(b/2+\ell/3)\le32B\ell<2^{-14}\ell^2 .
\]
Thus the evaluation here exceeds \(\ell^2/16>B^2/10\) as well. This argument uses the linear term precisely on the portion where radial matching is large relative to its constant coefficient.

## Transport to the prescribed form

In unit-round coordinates put \(\widehat\eta=\eta/a_0\), \(\eta_*=B^{-1}\Psi^*\omega_*\), and \(\gamma_*=B^{-1}\Psi^*\gamma_*^G\). For \(\iota_{V_*}dV_0=\eta_*\), the wedge-density identity gives \(\gamma_*(V_*)=j\,\gamma_*^G(X_*)/B^2>1/10\).

The remaining ambient two-form is
\[
 \omega_G-\omega_*=(|Z|^2-|W|^2-1)\sigma-T_{\bar Z\bar W}.
\]
Its comass is at most \(1+3r^2/2<35\). Thus \(\delta=\|\widehat\eta-\eta_*\|_\infty<2^{11}/B\). The reference norms satisfy
\[
 \|\eta_*\|_\infty\le36(17+5k),\qquad
 \|\gamma_*\|_\infty\le30(1/2+5k/3),\qquad
 \|\eta_*\|_\infty+\|\gamma_*\|_\infty<2^9 k .
\]
The \(16\) in the first bound charges \(4r^2\) on the support of \(b'\). If \(\mathcal C\) is the round co-closed inverse to \(d\) on closed two-forms, then
\[
 \beta=a_0\{\gamma_*+\mathcal C(\widehat\eta-\eta_*)\},\qquad
 d\beta=\eta,\qquad
 \beta(K)>\frac{a_0^2}{16m}>2^{-201}
 \quad\text{everywhere on }S^3 .                                  \tag{4}
\]
Indeed \(\|\mathcal C e\|_\infty\le\|e\|_\infty\), so the normalized numerator loses at most \(2^9 k\delta+\delta^2<2^{-19}\). The estimate converts to the original physical time by (2). In particular every invariant probability has strictly positive mean. [Round inverse bound and corrected-gauge transfer](DLP_HEIGHTS_AND_BOUNDARY_HODGE_20261201.md) · [DeTurck–Gluck, Theorem 2(2)](https://arxiv.org/pdf/math/0510388#page=11)

There is also an elementary primitive on this same graph. The constant and quadratic pieces of the remainder are closed separately and have dilation weights two and four. Replace \(\mathcal C(\widehat\eta-\eta_*)\) in (4) by
\[
 B^{-1}\Psi^*\iota_E\left[
  \left(-\tfrac12+\tfrac{|Z|^2-|W|^2}{4}\right)\sigma
                  -\tfrac14 T_{\bar Z\bar W}\right].
\]
Its norm is at most \(6r(1/2+3r^2/8)/B<300/B\). Bounding both remainder norms by \(2^{11}/B\) proves (4) for this explicit primitive as well. The actual global primitive and any positive trace differ on the sphere by an exact gauge, which extends over a small collar away from the pole.

The graph has points strictly inside \(Q<2\). Every ordinary collar contains an open zero-free raw patch meeting the dense full-rank polar bracket locus. The previous fixed-\(J\) obstruction and the patch-dependent compact adjoint bound therefore also apply on this example. Its positive trace supplies the hypothesis of the adapted-\(J'\) construction of an outward pure height on a smaller collar. Solving the prescribed polar equation globally, controlling a mixed spinor's signed normal velocity, and finding a positive ball on the native minus sphere remain open. [Polar, mixed and adapted collar results](DLP_HEIGHTS_AND_BOUNDARY_HODGE_20261201.md)
