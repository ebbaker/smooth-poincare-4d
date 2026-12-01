# DLP-E12 · Independent boundary calculation on the marked Gerig graph

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E work requested as GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable. Base 6945e9e9c890. Frozen inputs are [B09][request] (SHA-256 prefix e9aabd43764e), [the matched form][matched] (e6edd1af3b87), [the boundary transfer and collar results][transfer] (1529f8a8f6f9) and [the NSV register][nsv] (e6b0671789aa). The extra Euler check is E15b in [B10][extra] (90de8c602bc6). This replay uses the fixed completed standard puncture and the prescribed graph. Its graph computation is independent of the lead's calculation.

Both the primitive corrected by inverse curl and the original Euler primitive have round numerator strictly greater than \(a_0^2/16\) everywhere. No single positive scale attains the relative \(1/4\) Hopf test on the same trace.

## The ball, its marks and the physical volume

Work in the complex-oriented scaled Euclidean chart \((Z,W)\), with physical map \((Z,W)\mapsto\sqrt\epsilon(Z,W)\), \(\epsilon=2^{-60}\), \(\lambda=2^{80}\), \(\kappa=2^{-80}\), \(B=\epsilon^{-1}\), \(P=\kappa\epsilon^2\) and \(a_0=PB\). Set \(u=(z,w)\in S^3\), \(x=\Re w\), \(r=3+7x/4\), and \(\Psi(u)=ru\). Write \(\theta\) for the frozen smooth monotone transition profile (called \(\beta\) in the matched input), with \(\theta=0\) for arguments \(\le1\) and \(\theta=1\) for arguments \(\ge2\). Its slope is \(<8\) by the prescribed bump integral. For a radial coordinate \(\rho\) put
\[
 \chi(\rho)=\theta(16\rho-17)\,\theta(41-8\rho).
\]
Then \(\chi=1\) on \([19/16,39/8]\) and its nonzero set is \((9/8,5)\). Let \(\mathcal F_s\) be the time-\(s\) flow of the radial vector field with \(\dot \rho=(7/4)x\chi(\rho)\) and \(\dot u=0\). The vector field is smoothly zero near the origin and off the outer support. Equivalently, inside the support put \(h(\rho)=\int_3^\rho d\xi/\chi(\xi)\). Here \(\mathcal F_s\) sends \(\rho\) to \(h^{-1}(h(\rho)+(7/4)xs)\), with a smooth extension by the identity from the flow. The smooth ball parametrization for \(y\in D^4\) is \(F(y)=\sqrt\epsilon\,\mathcal F_1(3y)\). Its image is exactly the physical bounded side of the graph, by monotonicity of the flow on each ray. For \(|\tau|\le 1/16\), the path starting at \((3+\tau)u\) stays on the plateau of \(\chi\) through time 1. This gives the two-sided collar \(\sqrt\epsilon(r+\tau)u\), at scaled radii \(19/16\le \rho\le77/16\). The flow fixes an open neighborhood of the full zero circle and is the identity past scaled radius \(5\). The ball and collar lie below the later completion at scaled radius \(4\sqrt2\), and the marked cap cut is in the exact standard end beyond that completion at physical radius \(32\sqrt{2\epsilon}\) or greater. [Matched construction][matched] · [Gerig, Example 1.7][gerig] · [Taubes, §2][taubes]

Let \(g=\nabla_0 r/r\), where \(\nabla_0\) is round, and put \(N=u-g\). Then \(N\) is a positive multiple of the scaled ambient unit outward normal. Indeed \(N\cdot u=1\) and \(N\cdot D\Psi(Y)=0\) for all \(Y\in T_uS^3\), since \(D\Psi(Y)=rY+dr(Y)u\). This also gives the positive surface Jacobian and smooth physical density
\[
 J_\Psi=r^3\sqrt{1+|g|^2},\qquad
 m=\epsilon^{3/2}J_\Psi,\qquad
 m_{\max}=\epsilon^{3/2}(19/4)^3.
\]
For the maximum, \(J_\Psi=r^2\sqrt{r^2+(7/4)^2(1-x^2)}\) and both positive factors increase with \(x\in[-1,1]\). In these outward round coordinates let \(\eta=(\sqrt\epsilon\,\Psi)^*\Omega\) and \(V=(*_0\eta)^\sharp\). The physical characteristic pulls back to \(V/m\).

## Full matching and cleared collar

Write \(Q=|Z|^2+|W|^2\), \(q=|Z|^2-|W|^2-1\), \(E=(Z,W)\), \(J\) for multiplication by \(i\), \(\sigma=d\alpha_0\) and \(\alpha_0=\iota_E\sigma/2\). In the graph region the physical form in the scaled chart is \(P\omega_G\), with
\[
 \omega_G=(q+b)\sigma+
      \operatorname{Re}\bigl(i(\lambda W-\bar Z\bar W)dZ\wedge dW\bigr)
         +b'(Q)\,dQ\wedge\alpha_0,\qquad b(Q)=B\theta(Q/2).
\]
Here \(0\le b'\le4B\) and \(b'=0\) off \(2<Q<4\), including both edges. The factor \(P\) follows from the dilation by \(\sqrt\epsilon\) of the original complex one-forms, the additional \(\epsilon\) in the normalized polynomial coefficients, and the factor \(\kappa\) in the frozen completion. The physical pullback of the matching primitive is \(P b\alpha_0\). The cutoff contribution follows by taking the differential of the defining primitive in Taubes's (2.7). [Matched normalization][matched] · [Taubes, (2.2), (2.6), (2.7)][taubes]

The simple form \(dQ\wedge\alpha_0=E^\flat\wedge(JE)^\flat\) has square zero, wedges to zero with the mixed term, and has wedge with \(\sigma\) equal to \(Q\,dV_4\). Thus \(\omega_G^2/(2dV_4)\) equals
\[
 (q+b)^2+Qb'(q+b)+|\lambda W-\bar Z\bar W|^2.
\]
For \(2\le Q\le4\), if \(q+b\ge0\) this is strictly positive because \(W\ne0\) implies \(|\lambda W-\bar Z\bar W|\ge(\lambda-2)|W|>0\), and at \(W=0\) one has \(q+b\ge1\). If \(q+b<0\), then \(0<-q-b\le2|W|^2\) and \(Qb'\le16B\), so the mixed-square term exceeds the derivative loss by at least \(((\lambda-2)^2-32B)|W|^2>0\). On \(4\le Q\le32\), \(q+b\ge B-33>0\) and \(b'=0\). On \(Q\le2\) the raw form is self-dual, and the mixed coefficient vanishes only at \(W=0\), so its only zeros there are \(W=0,\ |Z|=1\). This circle is strictly inside the ball. These inequalities apply throughout the indicated collar, including the entire crossing of the first matching.

For the frozen farther completion, let \(s_0=\sqrt{2\epsilon}\) and \(\varrho\) be physical radius. Each radial transition \(\theta(\varrho^2/a^2)\) has \(|d\theta(\varrho^2/a^2)|\le 16\varrho/a^2\). On \([4s_0,8s_0]\) the physical raw quadratic term before \(\kappa\) has norm at most \(\varrho^2\). Its cutoff with Euler weight \(1/4\) gives a residual of norm at most \(17(8s_0)^2<1/4\) against the remaining self-dual part of least singular value at least \(1-\epsilon\). The constant \(1-\epsilon\) is the first cutoff's unit plateau plus the core constant in (2.2). On \([8s_0,16s_0]\) the raised constant is positive and radially nondecreasing, so its differential contribution to the square is nonnegative by the same simple-form calculation. On \([16s_0,32s_0]\) cutting off the linear term with Euler weight \(1/3\) gives a perturbation of the standard form of norm at most \(23\kappa R_G(32s_0)<1/4\), where \(R_G=2^{50}\). Each of the two norm estimates uses \(\varrho\le2a\) on its shell. Positivity follows by straight interpolation within the indicated norm margins. The completion is standard from there out. The sole zero and the signed pole and cap marks are those of the fixed input. [Fixed exterior cutoffs][matched] · [Taubes, §2, Parts 3–5][taubes]

## Failure of the single-scale Hopf test

Use \(\Pi_u\) for orthogonal projection to \(T_uS^3\) and define \(\mathsf A_\varpi\) by \(\langle\mathsf A_\varpi X,Y\rangle=\varpi(X,Y)\) for a scaled ambient two-form \(\varpi\). For the outward convention, contraction into the four-dimensional Hodge dual gives the intrinsic three-dimensional dual of a tangential trace. Combining \(D\Psi^{-1}=\Pi_u/r\) on the image tangent space with \(J_\Psi=r^3|N|\) gives
\[
 V=P r^2\,\Pi_u\mathsf A_{*_4\omega_G}N .
\]
At \(u_+=(1,0)\), \(r=3\), \(g=(7/12)\partial_{\Re W}\), \(b=B\), \(b'=0\), and the normalized form is \((B+8)\sigma\). This yields \(|V(u_+)|=9P(B+8)\sqrt{1+(7/12)^2}<12P(B+8)\). At \(u_-=(0,-1)\), \(r=5/4\), \(g=0\), \(b=b'=0\), and the two orthogonal self-dual components give \(|V(u_-)|=P(25/16)\sqrt{(41/16)^2+(5\lambda/4)^2}>(125/64)P\lambda\). The ratio of these magnitudes is greater than \(5/3\). If \(\|\eta/a-\iota_{Ju}dV_0\|_\infty\le1/4\) for some \(a>0\), both magnitudes would lie in \([3a/4,5a/4]\) by the unit length of \(Ju\), so their ratio contradicts that test. [Hopf comparison][transfer]

## Full reference numerator

Put \(\omega_1=\operatorname{Re}(i\lambda W\,dZ\wedge dW)\), \(\omega_*=d(b\alpha_0)+\omega_1\), \(\eta_*=P\Psi^*\omega_*\), and
\[
 \gamma_*=P\Psi^*(b\alpha_0+\iota_E\omega_1/3),\qquad V_*=(*_0\eta_*)^\sharp .
\]
Since \(\omega_1\) is closed with linear coefficients, its Lie derivative along \(E\) is \(3\omega_1\), so \(d\gamma_*=\eta_*\). Evaluate at \(\Psi(u)\) and set \(H=Ju\), \(T=\mathsf A_{\omega_1}\), \(M=Tu\), \(\ell=\lambda r|w|\), and \(D=r^2b'(r^2)\). The complex \((2,0)+(0,2)\) real form is self-dual, \(T^2=-\ell^2 I\), and \(TJ=-JT\). The ambient covector of the reference primitive divided by \(P\) is \(r(bH/2+M/3)^\flat\). For the derivative term use
\[
 *_4\bigl(dQ\wedge\alpha_0\bigr)
       =Q\sigma-E^\flat\wedge(JE)^\flat.
\]
Consequently \(\mathsf A_{*_4\omega_*}N\) equals \(bH+M-(b+D)Jg-Tg\) modulo a multiple of \(u\), which the reference covector annihilates. The identities \(\langle H,Tg\rangle=\langle JM,g\rangle\), \(\langle M,Jg\rangle=-\langle JM,g\rangle\), and \(\langle H,Jg\rangle=\langle M,Tg\rangle=0\) give the exact round numerator
\[
 \frac{\gamma_*(V_*)}{P^2}
   =r^4\left(\frac{b^2}{2}+\frac{\ell^2}{3}
              +\left(\frac{D}{3}-\frac b6\right)\langle JM,g\rangle\right).
 \tag{1}
\]
The fourth power uses \(r^3\) from transfer of the surface Hodge dual with \(N\) and \(r\) from the primitive. Both the zeroth-order reference and the entire normal contribution of the cutoff enter (1).

For \(r\le2\) one has \(x\le-4/7\), hence \(\ell\ge5\lambda/7>96B\). Here \(|g|\le7/5\), \(D\le16B\), and the absolute value of the last term in parentheses is less than \(8B\ell<\ell^2/12\). Thus the parentheses exceed \(\ell^2/4>B^2/4\), including all of \(2\le Q\le4\). For \(r\ge2\), \(b=B\), \(D=0\) and \(|g|\le7/8\). The cross term in absolute value is at most \(B\ell/6\le(B^2+\ell^2)/12\). The parentheses are at least \(5B^2/12+\ell^2/4\). Since \(r^4>1\) on the whole sphere, \(\gamma_*(V_*)>P^2B^2/4\) everywhere.

## Transport of the closed remainder and the explicit Euler correction

The difference \(\omega_G-\omega_*=-\sigma+\omega_2\) has homogeneous quadratic piece
\[
 \omega_2=(|Z|^2-|W|^2)\sigma+
       \operatorname{Re}(-i\bar Z\bar W\,dZ\wedge dW).
\]
The \(d\bar Z\wedge dZ\wedge dW\) and \(d\bar W\wedge dZ\wedge dW\) terms in \(d\omega_2\) cancel, as do their conjugates, so the difference is closed. Positive quaternionic algebra gives
\[
 \|\omega_2\|_{\mathrm{op}}^2
   =(|Z|^2-|W|^2)^2+|Z|^2|W|^2
   \le Q^2.
\]
For \(Y\) round unit, \(|D\Psi(Y)|^2\le r^2+|\nabla_0r|^2<26\), and the tangential comass of a two-form equals its round pointwise norm in dimension three. As \(Q<23\), \(\delta=\|\eta-\eta_*\|_\infty<1024P\). In the ambient scaled norm \(\|\omega_*\|_{\mathrm{op}}\le b+D+\ell<6\lambda\) since \(\ell<5\lambda\). The pullback bounds give \(\|\eta_*\|_\infty<160P\lambda\) and \(\|\gamma_*\|_\infty\le P\sup r^2(b/2+\ell/3)<50P\lambda\).

Now set \(\beta_{\mathrm C}=\gamma_*+\mathcal C(\eta-\eta_*)\), with \(\mathcal C\) the unit-round inverse curl in the prior transfer. Then \(d\beta_{\mathrm C}=\eta\) and \(\|\beta_{\mathrm C}-\gamma_*\|_\infty\le\delta\). If \(\widetilde\beta=\gamma_*+e\) with \(de=\eta-\eta_*\) and \(\|e\|_\infty<1024P\), the terms \(\gamma_*(V-V_*)\), \(e(V_*)\), and \(e(V-V_*)\) together cost less than \(P^2(210\cdot1024\,\lambda+2^{20})<P^2\,2^{18}\lambda\). This applies to \(\beta_{\mathrm C}\). It also applies to the explicit E15b correction
\[
 e_{\mathrm E}=P\Psi^*\iota_E(-\sigma/2+\omega_2/4).
\]
The Euler weights \(1/2\) and \(1/4\) follow from the Lie derivatives of closed homogeneous two-forms with coefficient degrees zero and two. They give \(de_{\mathrm E}=\eta-\eta_*\). All radial terms from \(D\Psi\) vanish upon contraction with \(E\). Therefore \(\|e_{\mathrm E}\|_\infty\le P\sup r^2(1/2+Q/4)<144P\). The resulting \(\beta_{\mathrm E}=\gamma_*+e_{\mathrm E}\) is the restriction of the original matched Euler primitive with its factor \(P\). [Transfer inequality (5)][transfer] · [DeTurck–Gluck, Theorem 2(2)][curl] · [Original Euler primitive][matched]

For both choices the round numerator exceeds
\[
 P^2\bigl(B^2/4-2^{18}\lambda\bigr)
      =a_0^2(1/4-2^{-22})>a_0^2/16.
\]
The physical characteristic evaluation exceeds \(a_0^2/(16m)\) at every point and hence exceeds \(a_0^2/[16\epsilon^{3/2}(19/4)^3]\) uniformly. This uses physical Euclidean surface measure throughout. The difference of the two primitives is exact because \(H^1(S^3)=0\), so the inverse-curl correction relative to the original Euler primitive extends by an exact gauge supported in the two-sided cleared collar.

The collar has an ambient-open patch in the zero-free raw region \(Q<2\), because at \(u_-\) one has \(Q=25/16\). The dense open full-rank polar bracket locus from the prior DLP result meets every such patch, and an open subpatch has the inherited pure-height obstruction and local mixed gap. The positive primitive on the boundary also gives an adapted compatible \(J'\) and exact outward defining height on a possibly smaller two-sided collar by the prior Liouville collar argument. This verifies coexistence on the same ball. The comparison and both positive margins are scoped to the fixed Gerig–Taubes control. Native inputs in the referenced register still require a measured closed boundary trace on their own marked ball. [Polar obstruction and adapted collar][transfer] · [Native input ownership][nsv]

[request]: ../research-progress/handoffs/DLP_R09_BOUNDARY_REQUEST_20261201.md
[extra]: ../research-progress/handoffs/DLP_R10_MARKED_MOMENTS_REQUEST_20261201.md
[matched]: ../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres
[transfer]: ../notes/DLP_HEIGHTS_AND_BOUNDARY_HODGE_20261201.md
[nsv]: ../01_named_spheres_and_variants/research-progress/REGISTER.md
[gerig]: https://arxiv.org/html/1905.10938v3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3
[curl]: https://arxiv.org/pdf/math/0510388
