# LCP-E14 · Independent replay of the shifted Gerig characteristic

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen request specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. The request base is `fe5ddadc2805`, the checkout is `7d7a0b949290`, and the request SHA-256 starts `74be2e4af063`. Inputs include the first closing, the B10 register row, E01, E10, and the primary passages below. The characteristic, periodic graph and action calculation were reconstructed independently of E13. [Frozen request][request] · [First closing][closing] · [B10][register] · [E01][scale] · [E10][symmetric]

**Verdict.** The specified shifted sphere has a simple positively oriented periodic characteristic of strictly negative primitive action for all sufficiently large finite \(\lambda=R_G/\sqrt\epsilon\) in the genuine matching regime. The same conclusion holds for each fixed scaled smooth enclosing sphere in the closed core whose outer planar section is transverse and differs from the full core rim. If the chosen planar section has the full rim as outer boundary, the rim itself is a positive characteristic of exactly zero action. These witnesses rule out a positive uniform finite-time average on their respective spheres. The argument gives a shape-dependent existence threshold, with no certified numerical value.

## Form, volume and characteristic

Write \(F(Z,W)=(\sqrt\epsilon Z,\sqrt\epsilon W)=(z,w)\) and \(\mu=1/\lambda\), with \(\epsilon>0\), \(R_G>0\). Put \(\sigma_Z=d\Re Z\wedge d\Im Z\), \(\sigma_W=d\Re W\wedge d\Im W\), and use the Euclidean orientation \(V=\sigma_Z\wedge\sigma_W\). On the closed dimensionless core \(K=\{|Z|^2+|W|^2\le 2\}\), the original matched form satisfies
\[
 F^*\Omega_\epsilon=\kappa\epsilon^2\lambda(\omega_0+\mu\omega_1),\qquad
 \omega_0=-\Im(W\,dZ\wedge dW),\qquad
 \omega_1=a(\sigma_Z+\sigma_W)+\Im(\bar Z\bar W\,dZ\wedge dW),
 \qquad a=|Z|^2-|W|^2-1.
\]
Here \(\kappa=T^{-1}>0\) is the original matching factor. Gerig's Example 1.7 gives the closed birth polynomial and the one-circle asymptotically standard completion. Taubes's §2, equations (2.2) and (2.5), gives the same polynomial and its exact positive multiple on the closed core. Equation (2.16) gives the exterior form, equal to the standard form beyond \(32\sqrt{2\epsilon}\). Taubes fixes sufficiently small positive \(\epsilon\), then takes \(R_G\sqrt\epsilon\gg1\) and sufficiently large \(T\), with the bounds also discussed in parts 1 and 5. Thus at fixed such \(\epsilon\) the matching regime permits arbitrarily large finite \(\lambda\), with \(T\) chosen to satisfy the matching for each input. The test on a given input uses its fixed matching parameters and the unchanged chart, residue and distant cap. [Gerig, arXiv v3, Example 1.7, p. 3][gerig] · [Taubes, Math. Res. Lett. 13 (2006), §2, pp. 558–560][taubes] · [Residue and marking][scale]

Let \(H\) denote the scaled boundary, \(n=(p,m)\in\mathbb C_Z\oplus\mathbb C_W\) its outward Euclidean unit normal, and \(v=\iota_nV|_{TH}\). Define \(Y_\mu\) by \(\iota_{Y_\mu}v=(\omega_0+\mu\omega_1)|_{TH}\). The three real forms \(\sigma_Z+\sigma_W\), \(\Re(dZ\wedge dW)\) and \(\Im(dZ\wedge dW)\) are Euclidean self-dual. In an oriented orthonormal frame starting with \(n\), self-duality gives \(Y_\mu=(\iota_n(\omega_0+\mu\omega_1))^\sharp\). In particular, with \(A=W-\mu\bar Z\bar W\),
\[
 Y_\mu^Z=i\mu a p+i\bar A\bar m,\qquad
 Y_\mu^W=i\mu a m-i\bar A\bar p.\tag{1}
\]
The physical outward surface volume pulls back by \(F\) to \(\epsilon^{3/2}v\). Its characteristic \(X_{\mathrm{phys}}\) therefore pulls back to \(\kappa R_GY_\mu\). This is a positive speed multiple and fixes both the time conversion and the sign of the oriented orbit.

## Planar outer curve and its periodic continuation

Suppose the bounded region enclosed by \(H\) contains the entire unit zero circle in its interior. Let \(\Gamma\) be the outer boundary of the planar component containing that circle, and let \(\Delta\) denote its bounded Jordan domain. When the whole planar section is transverse this is the usual outer boundary of a compact planar domain and allows holes. The local argument only needs a smooth planar Jordan outer boundary with the bounded region on its inward side near the curve and \(p\ne0\) there. The Jordan domain contains the unit disk and lies in the disk of radius \(\sqrt2\). Indeed, \(\Gamma\) is disjoint from the unit circle and encloses it, so \(\Gamma\) lies strictly outside the unit disk. The unbounded exterior of the core disk is disjoint from \(\Gamma\). Orient \(\Gamma\) by its Jordan boundary orientation. For its Euclidean arclength \(s\), of period \(\ell\), its tangent is \(T_0=ip/|p|\). In this section evaluate \(p,m\), and \(a_0=|Z|^2-1\), on \(\Gamma\) unless otherwise indicated.

Near \(\Gamma\) one can use coordinates \((s,W)\) on \(H\). In a planar normal coordinate the equation of \(H\) has the unique local solution \(Z=\gamma(s)+\rho(s,W)p(s)/|p(s)|\) with \(\rho(s,0)=0\), by \(p\ne0\) and compactness of the embedded curve. The field \(Y_0\) vanishes on \(\Gamma\). Its normal derivative in these coordinates is \(M(s)W=-i\bar W\bar p\), the symmetric real matrix
\[
 M(s)=\begin{pmatrix}-\Im p&-\Re p\\-\Re p&\Im p\end{pmatrix}.
\]
It has eigenvalues \(\pm |p|\). The full derivative on \(TH\) has an upper off-diagonal block from tangential drift, zero tangent block, and normal block \(M\). Its stable and unstable eigenspaces thus give smooth transverse line bundles despite the possible tilt. Because the points of the base are all equilibria and \(\min_\Gamma|p|>0\), the normal rates are uniformly separated from the zero tangent rate. This is a normally hyperbolic saddle circle. The eigenline bundles need not have periodic unit frames.

The leading balance in the \(W\) coordinate of (1) gives
\[
 h=\frac{a_0\bar m}{p},\qquad M h+i a_0m=0.
\]
At \(W=\mu h\), equation (1) gives a leading \(Z\) velocity \(\mu i a_0(p+|m|^2/\bar p)=\mu i a_0p/|p|^2\). Thus the first-order arclength speed is \(\mu b_0\), where \(b_0=a_0/|p|>0\). The mixed correction to the planar velocity is essential when \(m\ne0\).

An elementary periodic-graph argument justifies evaluating the return on this balance. Set \(W=\mu(h+u)\) and express (1) in the \((s,W)\) chart. The arclength component is \(\mu b(s,u,\mu)\), with \(b(s,0,0)=b_0(s)>0\), and the \(W\) component is \(\mu M(s)u+\mu^2R(s,u,\mu)\), for smooth \(b,R\) near \(u=0,\mu=0\). In a sufficiently small fixed neighborhood \(b>0\). Invariance of the graph is equivalent to
\[
 \mu u'-\frac{M}{b_0}u
 =\left(\frac1b-\frac1{b_0}\right)Mu+\mu\left(\frac Rb-h'\right).
 \tag{2}
\]
The right side has uniform size \(O(\|u\|_\infty^2+\mu)\), and its Lipschitz constant for the sup norm on a ball of radius \(d\) is \(O(d+\mu)\). Choose a smooth orthogonal eigenframe \(Q(s)\) on the arclength cover, ordered by eigenvalue sign. It satisfies \(Q(s+\ell)=Q(s)D\) for a constant diagonal sign matrix \(D\). With \(u=Q\xi\), the diagonal operator on the left is \(\mu\partial_s-\operatorname{diag}(k,-k)\), where \(k=|p|/b_0>0\), and the frame-derivative term \(-\mu Q^\top Q'\xi\) joins the right side. The components of \(\xi\) and the right side have the corresponding periodic or antiperiodic condition.

This diagonal operator has an inverse bounded independently of \(\mu>0\). For the positive eigenvalue the solution for forcing \(f\) is \(-\mu^{-1}\int_s^\infty e^{-\mu^{-1}\int_s^t k}\,f(t)\,dt\). For the negative eigenvalue it is \(\mu^{-1}\int_{-\infty}^s e^{-\mu^{-1}\int_t^s k}\,f(t)\,dt\). Each integral has operator norm at most \(1/\min k\) in the scalar sup norm and respects the corresponding sign condition by translation by \(\ell\). Composing the inverse with the right side of (2) gives a contraction on a ball of radius \(C\mu\) in continuous sections for a sufficiently large fixed \(C\) and sufficiently small \(\mu>0\). The fixed point is \(C^1\) by the equation, and smooth by differentiation for each fixed \(\mu>0\). Equation (2) also gives \(u'=O(1)\). Consequently the invariant graph \(\Gamma_\mu\) has \(W=\mu h+O(\mu^2)\) in \(C^0\) and \(W'=O(\mu)\). The genuine speed is \(ds(Y_\mu)=\mu b_0+O(\mu^2)>0\), so it traverses this embedded circle once in its simple period. In physical time that period is
\[
 \tau_{\rm phys}=\frac{1}{\kappa\sqrt\epsilon}\left(\int_{\Gamma}\frac{|p|}{a_0}\,ds+O(\mu)\right).
 \tag{3}
\]

## Action and the core-rim case

Take \(P_0=\tfrac12\Im(W^2dZ)\), with \(dP_0=\omega_0\), and a fixed smooth radial primitive \(P_1\) of \(\omega_1\). A physical primitive pulls back to \(\kappa\epsilon^2(\mu^{-1}P_0+P_1)\) up to an exact form on the core. This also computes the action of any collar primitive on \(H\cong S^3\), since its restricted difference with this primitive is closed and \(H^1(H;\mathbb R)=0\). The leading mixed primitive is quadratic in \(W\), so its large coefficient leaves an \(O(\mu)\) term on the true orbit. Stokes on the positively oriented planar Jordan domain gives
\[
 \frac{\mathcal A(\Gamma_\mu)}{\kappa\epsilon^2}
 =\int_\Delta (|Z|^2-1)\,\sigma_Z+O(\mu).
 \tag{4}
\]
For a first-order check, put \(c(s)=\Re(\bar m h)\). The displacement in the coordinates \((Z,W)\) is \(\mu D_0+O(\mu^2)\) with \(D_0=(-c\,p/|p|^2,h)\), by the unit-normal tangency condition and the planar normal choice of chart. The straight cylinder between the two graphs gives the linear term \(\mu\int_\Gamma\omega_1(D_0,T_0)\,ds=-\mu\int_\Gamma (a_0/|p|)c\,ds\) in the \(P_1\) integral. Its error is \(O(\mu^2)\) because the displacement has the indicated \(C^0\) error and the graph derivatives differ from those at \(\Gamma\) by \(O(\mu)\). The mixed integral is \(\frac\mu2\int_\Gamma\Im(h^2 T_0)\,ds+O(\mu^2)\), where \(\Im(h^2 T_0)=(a_0/|p|)c\). In total,
\[
 \frac{\mathcal A(\Gamma_\mu)}{\kappa\epsilon^2}
 =\int_\Delta (|Z|^2-1)\,\sigma_Z
 -\frac\mu2\int_\Gamma \frac{a_0}{|p|}\Re(\bar m h)\,ds+O(\mu^2).
 \tag{5}
\]

The integral over the full core disk is zero. The omitted region of that disk lies strictly outside the unit disk up to its boundary, where the integrand is positive. If \(\Gamma\) is some other curve, an exterior planar collar at a point with \(|Z|<\sqrt2\) omits a set of positive area. Thus (4) has a strictly negative leading value for each such fixed shape. If \(\Gamma\) is the full rim, then containment in the closed core forces \(n\) to be the ambient radial unit normal at every point of \(\Gamma\). The tangent spaces coincide there and the sign follows from the inward side of the enclosed region. Hence \(m=0\) there, and (1) has \(Y_\mu^W=0\), \(Y_\mu^Z=i\mu p\) on the rim for every positive matching parameter. The rim is the exact positive orbit and has precisely zero action. These equalities concern this orbit and its Jordan domain, and allow other parts of \(H\) inside the core. [Exact planar comparison][symmetric]

## Frozen shifted sphere

The ball \(|Z|^2+|W-1/8|^2\le (5/4)^2\) contains the whole zero circle in its interior and lies strictly inside \(K\), since \(1+1/64<25/16\) and \(5/4+1/8<\sqrt2\). Set \(d=1/8\), \(S=5/4\), \(r_0^2=S^2-d^2=99/64\). On its planar circle we have \(Z=r_0e^{i\theta}\), \(p=r_0 e^{i\theta}/S\), \(m=-d/S\), \(a_0=35/64\). In the polar coordinate chart on \(H\) the graph and speed are
\[
 W(\theta)=-\mu\frac{d a_0}{r_0}e^{-i\theta}+O(\mu^2),\qquad
 \dot\theta_{Y_\mu}=\mu\frac{a_0S}{r_0^2}+O(\mu^2)=\mu\frac{175}{396}+O(\mu^2).
\]
Here the \(O(\mu)\) action coefficient in (5) vanishes since its integrand is a constant multiple of \(\cos\theta\). The action and physical period are therefore
\[
 \mathcal A(\Gamma_\mu)
 =\kappa\epsilon^2\left(-\frac{2871\pi}{8192}+O(\mu^2)\right),
 \qquad
 \tau_{\rm phys}=\frac{1}{\kappa\sqrt\epsilon}\left(\frac{792\pi}{175}+O(\mu)\right).
\]
The leading action is \(\pi r_0^2(r_0^2/2-1)\) in normalized units. It is independent of the matching factor apart from its positive prefactor. Normalized time measure on the orbit is invariant for the physical characteristic and gives mean primitive evaluation \(\mathcal A/\tau_{\rm phys}\le0\). Integrating any finite-time pointwise average against that invariant measure gives the same value. This excludes the positive uniform bound even in the zero-action case. The shape extension is pointwise in each fixed scaled smooth sphere and relies on transversality, enclosure and the exact core. A uniform threshold for shapes varying with \(\lambda\), an obstruction outside the core, or one for direct nonsymmetric positive endpoints would require additional reasoning. [Boundary criterion][criterion]

[request]: ../research-progress/handoffs/REQUEST_E13_E14_SHIFTED_CHARACTERISTIC_20261129.md
[closing]: ../continuation-notes/CLOSING_20261129.md
[register]: ../research-progress/REGISTER.md#second-session--b10-predictions-frozen-before-executing-controls
[scale]: ../notes/E01_MARKED_SCALE_20261129.md
[symmetric]: ../notes/E10_GERIG_BALLS_20261129.md
[criterion]: ../notes/ENCLOSING_BALL_AND_ACTION_20261129.md#two-spheres-with-different-jobs
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=2
