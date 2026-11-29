# E18 · Independent replay of the outward collar test

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [bounded E18 request](../research-progress/handoffs/REQUEST_E18_COLLAR_REPLAY_20261129.md) specifies Sol 6.2/ultra. Actual serving variant and effort are unavailable. Checkout 7d7a0b949290, descended from the request's base fe5ddadc2805. The request and [E09 replay](E09_ACTION_REPLAY_20261129.md) have SHA-256 prefixes 81038a5cfade and 12ea210d9e3d. The sign, threshold, finite-time correction and ellipsoids below were derived independently. The Hopf-chart construction was supplied by the E15 author and is checked here. The filling implication remains the E09 input.

**Assessment.** The stable threshold is sharp within the actual embedded width. For moving kernels, a finite-time correction on the inner sphere gives a pointwise quadratic lower bound that applies to every invariant probability on each level. An explicit ellipsoidal collar satisfies this test with a moving kernel. A second outward collar on the Gerig control has positive symplectic volume and a moving kernel but retains a negative-action periodic characteristic throughout its certified small width. Its inner sphere admits no stabilizer.

## Orientation and the sharp stable threshold

Let \(H=\partial B\) be the smooth outward-oriented three-sphere of the specified smooth ball in the oriented puncture. Use the given embedded outward collar \(F\) in the symplectic, cap-free exterior, with \(F^*\omega=d(\alpha+t\beta)\), \(H_t=F(H,t)\), and actual interval \(0\le t<T\). The one-forms on \(H\) are smooth, \(\alpha\) starts as the restriction of an ambient primitive, and \(v\) is a fixed smooth positive volume form. Define
\[
 \iota_Xv=d_H\alpha,\qquad \iota_Yv=d_H\beta,\qquad
 \beta(X)=1,\qquad b=\beta(Y),\qquad K_t=X+tY .
\]
The full derivative includes \(dt\wedge\beta\). With the outward product orientation,
\[
 \frac{(F^*\omega)^2}{2}
   =dt\wedge\beta\wedge(d_H\alpha+t\,d_H\beta)
   =(1+tb)\,dt\wedge v.
\]
Thus \(h_t=1+tb>0\) is the orientation and nondegeneracy test on the proposed product, and \(K_t\) is the positive characteristic on each genuine level. In particular if \(\min_H b<0\), no smooth positive collar in this parametrization includes \(t=-1/\min_H b\). The sign test supplies no lower bound on the embedded width, which also depends on the enclosure and markings. For an attained interior level, the swept region \(B\cup F(H\times[0,t])\) is a smooth standard ball. In a slightly extended tubular coordinate, a smooth increasing change of the collar coordinate can move \(0\) to \(t\) and fix the ends of the coordinate interval, giving an ambient isotopy supported there. The sphere retains its outward orientation and the ball still contains the zero set. The actual collar is required to lie off the fixed cap, pole data and other protected marks.

Write \(\mathcal P(V)\) for all flow-invariant Borel probabilities of a smooth nowhere-zero field \(V\) on \(H\), and put
\[
 A_0=\min_{\mu\in\mathcal P(X)}\int_H\alpha(X)\,d\mu .
\]
The minimum exists by compactness and continuity, with nonemptiness supplied by empirical limits. The stability condition \(\iota_Xd_H\beta=0\) is equivalent here to \(Y=bX\), since contraction of \(v\) with two independent vectors cannot vanish. It follows that \(K_t=h_tX\). Each \(\mu\in\mathcal P(X)\) corresponds bijectively to
\[
 d\nu_t=\frac{h_t^{-1}\,d\mu}{\int_H h_t^{-1}\,d\mu}\in\mathcal P(K_t).
\]
Indeed invariance is equivalent to annihilating derivatives of all smooth functions along the field, and multiplication by \(h_t\) followed by normalization gives the inverse. Thus
\[
 \int_H(\alpha+t\beta)(K_t)\,d\nu_t
   =\frac{\int_H\alpha(X)\,d\mu+t}{\int_H h_t^{-1}\,d\mu}.
\]
All invariant averages are strictly positive exactly when \(A_0+t>0\). At equality the inner minimizing measure transports to a zero-average measure. If \(A_0<0\), a successful interior level exists in the stable collar exactly when \(T>-A_0\). If \(A_0=0\), every positive level in the collar passes, and if \(A_0>0\) the inner level already passes. The unnormalized stable version with \(\lambda(X)>0\) and actual primitive \(\alpha+t\lambda\) has threshold \(\max_{\mu\in\mathcal P(X)}[-\int\alpha(X)\,d\mu/\int\lambda(X)\,d\mu]\). Normalizing \(\lambda(X)=1\) can be achieved by changing the auxiliary volume to \(\lambda(X)v\) and retaining \(\lambda\) and the actual collar.

## A uniform bound when the kernel moves

Fix \(\varepsilon>0\) and \(g=\alpha(X)\). There is a finite \(\tau>0\) for which
\[
 \frac1{\tau}\int_0^\tau g(\Phi_s^X(x))\,ds\ge A_0-\varepsilon
 \qquad(x\in H).
\]
Otherwise empirical measures at violating points and arbitrarily long times have a convergent subsequence. Its limit is invariant by the fixed-time translation estimate and integrates \(g\) below \(A_0\). Set
\[
 f(x)=\frac1{\tau}\int_0^\tau(\tau-s)g(\Phi_s^X(x))\,ds,\qquad
 a=\alpha+d_Hf.
\]
Integration by parts gives \(Xf=\tau^{-1}\int_0^\tau g\circ\Phi_s^X\,ds-g\), hence \(a(X)\ge A_0-\varepsilon\). The same smooth \(f\), constant in the collar coordinate, gives the exact identity
\[
 (a+t\beta)(K_t)
   =a(X)+t\bigl(1+a(Y)\bigr)+t^2b .
\]
For every \(0\le t<T\),
\[
 \inf_{\nu\in\mathcal P(K_t)}
 \int_H(\alpha+t\beta)(K_t)\,d\nu
 \ \ge\
 A_0-\varepsilon+t\bigl(1+\min_H a(Y)\bigr)+t^2\min_H b .
\]
Each invariant measure of \(K_t\) integrates \(K_tf\) to zero. The estimate is pointwise before integration, so it covers the entire changing set of invariant probabilities without transport from \(t=0\). Minimizing the full displayed polynomial pointwise gives a sharper bound. If a bound is strictly positive at an actual level, \(a+t\beta\) is an outward contact primitive there, since its wedge with \(d_H\alpha+t\,d_H\beta\) equals \((a+t\beta)(K_t)v\). The associated collar Liouville field has this same outward sign by \(\iota_L(\omega^2/2)=(\iota_L\omega)\wedge\omega\). The equivalence between an outward primitive on a given sphere and the full invariant-measure condition follows from [E09's finite-time argument](E09_ACTION_REPLAY_20261129.md#from-invariant-measures-to-a-smooth-collar-primitive). Positive volume by itself controls \(b\). The linear coefficient also depends on the evaluation of the corrected primitive on \(Y\).

## An explicit genuine moving-kernel collar

In an exact standard annulus \(r_0\le |(z,w)|<r_1\) of the original marked puncture, use the standard primitive \(\lambda_1+\lambda_2\), with \(\lambda_j=(x_j\,dy_j-y_j\,dx_j)/2\). Take the \(r_0\)-sphere and
\[
 F_t(z,w)=(\sqrt{1+t}\,z,\sqrt{1+2t}\,w),\qquad
 \alpha=(\lambda_1+\lambda_2)|_H,\qquad
 \beta=(\lambda_1+2\lambda_2)|_H .
\]
The ambient primitive pulls back to \(\alpha+t\beta\), including zero \(dt\) component. The ellipsoids are strictly nested, and the equation \(|Z|^2/(1+t)+|W|^2/(1+2t)=r_0^2\) determines the unique level for a point \((Z,W)\) of the collar. Any \(0<T<(r_1^2/r_0^2-1)/2\) gives genuine width contained in the marked annulus. The round ball is an actual enclosing smooth ball on Gerig's standard control, with \(r_0\) chosen beyond \(32\sqrt{2\epsilon}\) and \(r_1\) inside the region reserved for the cap and end. [Gerig, arXiv:1905.10938v3, Example 1.7, p. 3](https://arxiv.org/pdf/1905.10938v3#page=3)

Use \(v=\beta\wedge d_H\alpha>0\), which gives \(\beta(X)=1\). On \(0<u=|z|^2/r_0^2<1\) write \(\ell=2-u\) and let \(\theta_1,\theta_2\) be the two angles. Contraction with \(v=(r_0^4\ell/4)\,du\wedge d\theta_1\wedge d\theta_2\) gives
\[
 X=\frac{2}{r_0^2\ell}(\partial_{\theta_1}+\partial_{\theta_2}),
 \qquad
 Y=\frac{2}{r_0^2\ell}(2\partial_{\theta_1}+\partial_{\theta_2}),
 \qquad
 b=\frac{2}{\ell}.
\]
These formulas extend via the circle rotation fields at the axes. The characteristic angular ratio changes from \(1\) to \((1+2t)/(1+t)\) away from the axes. Since \(\alpha(X)=1/\ell\) is constant along \(X\), we can take \(f=0\). The pointwise polynomial is
\[
 (\alpha+t\beta)(K_t)=\frac{(1+t)(1+2t)}{\ell}>0,
 \qquad h_t=1+\frac{2t}{\ell}>0 .
\]
This realizes the identities and contact sign on actual nonstable collar levels. The round inner sphere is already contact, so this example tests the moving kernel rather than an improvement from negative inner action.

## Replay of the signed rotation and its genuine small collar

On the same exact annulus put \(z=e^{i\theta}\sqrt{r_0^2+2s-x^2-y^2}\), \(w=e^{i\theta}(x+iy)\) in a Hopf chart of the original sphere. The standard primitive is \((r_0^2/2+s)d\theta+(x\,dy-y\,dx)/2\), whose derivative is \(ds\wedge d\theta+dx\wedge dy\). Rotate \((y,s)\) to \((y\cos\psi-s\sin\psi,y\sin\psi+s\cos\psi)\), where the angle is a smooth compactly supported function of \(x\) times a cutoff in \(y^2+s^2\) equal to one near the axis. The rotation is an ambient diffeomorphism since the cutoff depends on the invariant radius. Choose \(x_-<x_+\) in the chart with \(\psi=0\) near \(x_-\), \(\psi=\pi\) near \(x_+\), and support away from the chart boundary. Its image of the round ball is the new smooth enclosing ball, with the zero circle, cap and pole disjoint from the support.

In the pulled-back parametrization use \(v=d\theta\wedge dx\wedge dy\) near the annulus \(y=0,\ x_-\le x\le x_+\). Its sign is outward by transport with the orientation-preserving rotation. At \(y=0\),
\[
 \omega_H=\sin\psi\,dy\wedge d\theta+\cos\psi\,dx\wedge dy,\qquad
 X=\cos\psi\,\partial_\theta+\sin\psi\,\partial_x .
\]
The characteristic lies tangent to the annulus. For orientation \(d\theta\wedge dx\) its two boundary circles have directions \(+\partial_\theta\) at \(x_-\) and \(-\partial_\theta\) at \(x_+\), both positive characteristic directions. A stabilizing \(\lambda\) would have \(d\lambda|_{\rm annulus}=0\), since \(X\) is in its kernel and tangent everywhere. Stokes would then give zero for the sum of two strictly positive integrals. Thus there is no stabilizer. The \(x_+\) circle is fixed pointwise by the rotation and has primitive action \(-\pi r_0^2\) in its positive characteristic direction. Any primitive ambient on the standard annulus gives this same integral, since that annulus has \(H^1=0\).

The constant-angle plateau gives \(X=-\partial_\theta\) on a neighborhood of this orbit in \(H\). Choose a smooth global \(\beta\) with \(\beta(X)=1\) and splice it with \(-d\theta\) on that neighborhood using a cutoff and a convex combination. Then \(d_H\beta=0\) near the orbit. An affine collar for this choice can be realized in the fixed ambient \(\omega\) as follows. Choose \(N\) along \(H\) with \((\iota_N\omega)|_{TH}=\beta\), possible by nondegeneracy. It is outward transverse because \(\beta\wedge\omega_H=v\). Extend \(N\) and use its flow to pull back \(\omega\) to a small two-sided product. That pullback and \(d(\alpha+t\beta)\) agree as two-forms at \(t=0\). Their closed difference is \(d\gamma\), with \(\gamma=O(t^2)\) obtained by integrating its contraction with \(\partial_t\) from \(0\) to \(t\). The straight interpolation is symplectic on a common smaller product. Solving \(\iota_{V_\sigma}\omega_\sigma=-\gamma\) and integrating on a further smaller product gives the pullback identification. The field is \(O(t^2)\), so its flow fixes the inner sphere and preserves its outward side. This proves an embedded affine collar on some actual \(0\le t<T\), reducible further to \(T<r_0^2/2\) and away from all fixed marks. The two ambient primitives then differ on the product by an exact form, since its \(H^1\) is zero.

On every such collar level the same coordinate circle is a periodic characteristic, because \(Y=0\) in its neighborhood. Its action is \(-\pi r_0^2+2\pi t<0\), although \(1+tb>0\) everywhere after taking the small actual width. Somewhere else on \(H\), \(Y\) is transverse to \(X\) because otherwise \(\beta\) would stabilize the inner sphere. This is a moving-kernel collar with an actual negative invariant average throughout the certified interval. It gives neither a width obstruction beyond that interval nor an obstruction to trying a different enclosing ball on this input.
