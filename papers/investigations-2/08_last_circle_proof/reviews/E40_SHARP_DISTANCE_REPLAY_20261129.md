# LCP-E40 · Independent replay of the sharp period cost

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request][request] specifies a bounded non-author Sol 6.2/ultra replay. Actual serving model and effort are unavailable. Working input 7d7a0b949290 plus the uncommitted B21–B26 records. The calculation here was reconstructed before reading E39. The positive baseline primitive and the perturbative global gauge are shared inputs. [Critical-rim calculation][rim] · [Gauge replay][gauge]

**Verdict.** On the fixed unit round parametrization, with two-forms divided by \(\kappa\epsilon^2\), the sharp limit is
\[
 \lim_{d\to0,\ d\ne0}\frac{\Delta(d)}{d^2}
      =\frac12\left(1+\frac{4}{2\lambda^2-12}\right).
\]
The lower bound tolerates arbitrarily large derivatives of the smooth competing forms. The limiting period functional has norm \(2\pi\) and no smooth extremizer. The strict-contact infimum is also unattained.

## Normalization and independent action coefficient

Let \(H=S^3\subset\mathbb C^2\) be the oriented unit round sphere with volume \(\nu\). Write \(\Omega\) for the actual ambient form in scaled coordinates \((Z,W)\), divided by \(\kappa\epsilon^2\), and let \(\alpha\) be its radial primitive with the actual matching term. Put
\[
 F_d(\xi)=R\xi+(0,d),\qquad R=\sqrt 2,\qquad
 \omega_d=F_d^*\Omega,\qquad \alpha_d=F_d^*\alpha,\qquad
 \iota_{X_d}\nu=\omega_d .
\]
Here \(d\in\mathbb R\) is the original scaled-coordinate displacement at fixed radius. The affine map uses the prescribed ambient transport on the sphere. The pullback of actual outward surface volume is a positive multiple of \(\nu\), so the choice of \(X_d\) preserves the orientation and image of each characteristic and its one-form integral. The norm in
\[
 \Delta(d)=\inf_{\ell\wedge d\ell>0}\|d\ell-\omega_d\|_\infty
\]
is sup comass on the fixed unit domain \(H\). Using the induced radius-\(R\) round metric instead would divide each comass by \(R^2\).

On the actual spheres near the critical orbit, write \(Z=r e^{i\theta}\), \(r^2=R^2-|W-d|^2\), and \(e_W=(0,1)\) for the real \(W\) direction. With \(\sigma=dA_Z+dA_W\), the raw coefficients are
\[
 \Omega_{\rm raw}=(|Z|^2-|W|^2-1)\sigma+
   \operatorname{Re}\big(i M\,dZ\wedge dW\big),
 \qquad M=\lambda W-\bar Z\bar W.
\]
The added ambient term is \(d[\epsilon^{-1}\beta((|Z|^2+|W|^2)/2)\alpha_{\rm std}]\). The cutoff and all its jets vanish at the critical rim. The actual family is smooth across the seam, and the raw coefficients determine the first characteristic variation at \(d=W=0\). [Gerig, Example 1.7][gerig] · [Taubes, §2, (2.5)–(2.7)][taubes]

At the base the angular speed of the normalized outward Euclidean characteristic is \(1/R\). For the raw form the characteristic is the metric dual of the normal contraction, by self-duality. At first order its pure contribution to the complex transverse velocity is \(i(W-d)/R\). For a complex test vector \(v_W\), the mixed contraction is \(\operatorname{Re}(iM Z v_W/R)\), whose metric dual is \(-i\bar M\bar Z/R\). Dividing the transverse velocity by the angular speed gives the linear angular equation
\[
 W'=i(3W-d)-ik e^{-i\theta}\bar W,\qquad k=R\lambda.
\]
Rotation by \(W=e^{-i\theta/2}Y\) in the homogeneous part gives \(Y'=i(7/2)Y-ik\bar Y\). Its real eigenvalues are \(\pm\sqrt{k^2-49/4}\), with a minus sign on returning to the original frame after one turn. Therefore the simple transverse return has multipliers \(-\exp(\pm 2\pi\sqrt{k^2-49/4})\), both distinct from \(1\). The continued orbit in ambient coordinates has \(W_d=dV+O(d^2)\) in angular \(C^1\), where \(V=c+q e^{-i\theta}\) solves
\[
 3c-kq=1,\qquad 4q-kc=0,\qquad c=-\frac{4}{k^2-12}.
\]
These equations supply the unique periodic first variation by the same nondegeneracy.

Let \(\widetilde\gamma_d=F_d(\gamma_d)\) denote the ambient orbit of the sphere and \(A(d)=\oint_{\widetilde\gamma_d}\alpha=\oint_{\gamma_d}\alpha_d\). Varying this line integral in the fixed ambient form gives
\[
 A'(d)=\int_0^{2\pi}\Omega(e_W,\partial_\theta\widetilde\gamma_d)\,d\theta .
\]
Indeed the ambient variation of the curve is \(e_W\) plus a vector tangent to the same sphere, and the latter contribution pairs to zero with the characteristic. The exact term from differentiating the line integral integrates to zero. At \(d=0\) the radial primitive vanishes on the orbit and \(A'(0)=0\). Since \(r=R+O(d^2)\), the pure term in the coefficient of \(d\) in \(A'(d)\) is \(\operatorname{Im}V'\), of mean zero. The mixed term is \(\operatorname{Re}(k e^{i\theta}V-2\bar V)\) with mean \(kq-2c=c-1\). The shell term is flat to this order. Thus with \(a_\lambda=1-c>0\),
\[
 A''(0)=-2\pi a_\lambda,\qquad
 A(d)=-\pi a_\lambda d^2+o(d^2).
\]
This calculation differentiates the ambient orbit integral by the shape velocity and agrees with the earlier direct action reconstruction. [Earlier return replay][return]

## Norm of the limiting period

The limiting orbit in the unit domain is \(\gamma=\{w=0\}\) oriented by increasing \(\theta=\arg z\), where \(\xi=(z,w)\). For smooth exact \(\tau\), set \(L_\gamma(\tau)=\oint_\gamma a\) with \(da=\tau\). It is independent of the primitive on \(S^3\). For every \(\phi_0\) the hemisphere \(D_{\phi_0}=\{w=r e^{i\phi_0},\ 0\le r\le1\}\) has area \(2\pi\); choose its orientation to induce increasing \(\theta\) on its boundary. Stokes gives
\[
 |L_\gamma(\tau)|=\left|\int_{D_{\phi_0}}\tau\right|
                \le 2\pi \|\tau\|_\infty .
\]
For \(\eta>0\) set
\[
 \ell_\eta=(\sqrt{1+\eta^2}-\sqrt{|w|^2+\eta^2})\,d\arg z
      =\frac{\operatorname{Im}(\bar z\,dz)}
             {\sqrt{1+\eta^2}+\sqrt{|w|^2+\eta^2}} .
\]
The second expression shows smoothness at both axes. On \(0<r=|w|<1\), the unit metric is \(dr^2/(1-r^2)+(1-r^2)d\theta^2+r^2d\phi^2\) and \(dr\wedge d\theta\) has comass \(1\). Consequently
\[
 \|d\ell_\eta\|_\infty=\frac1{\sqrt{1+\eta^2}},\qquad
 L_\eta=L_\gamma(d\ell_\eta)=2\pi(\sqrt{1+\eta^2}-\eta)>0.
\]
This is sharp in the limit \(\eta\downarrow0\). If a continuous exact two-form of norm one had period \(2\pi\), it would equal positive area on every \(D_{\phi_0}\), by equality in the integral bound and continuity up to its boundary. At a common equatorial point the positive frame is \((\partial_\theta,v_{\phi_0})\), with \(v_{\phi_0}\) the inward unit \(w\) direction of the hemisphere. Replacing \(\phi_0\) by \(\phi_0+\pi\) reverses only the second vector. The two pointwise values therefore cannot both be \(1\). A negative extremizer would give a positive one upon changing its sign.

## Lower bound with only the competitor's comass

Consider any smooth positive contact primitive \(\ell\), let \(\tau=d\ell-\omega_d\) and \(\delta=\|\tau\|_\infty\). The identity \(\iota_{X'}\nu=d\ell\) gives \(|X'-X_d|\le\delta\) pointwise, since the volume contraction is an isometry to two-form comass in dimension three. In a fixed tube \(\Psi(\theta,y)=(\sqrt{1-|y|^2}e^{i\theta},y)\) about \(\gamma\), the reference angular speed is bounded below for all small \(d\). It stays positive for \(X'\) whenever \(\delta\) is small. Dividing the transverse components by the angular speed changes the angular differential equation by at most \(C\delta\) in sup norm. All constants in this paragraph and below depend on the reference tube, fixed matching and finite \(\lambda\).

Choose a fixed small section disk whose reference flow completes one circuit strictly inside the tube for every small \(d\). Grönwall applied to the difference of the two angular equations, using the reference equation's Lipschitz bound, gives return maps within \(C\delta\) in \(C^0\). It also keeps the competing trajectories in the tube on this circuit by the interior margin. Write \(p_d\) for the reference fixed point and \(M_d=DP_d(p_d)-I\). The reference return has bounded second derivatives on a smaller disk and \(M_d^{-1}\) is uniformly bounded there as \(d\to0\). On the circle \(|q-p_d|=B\delta\), with fixed \(B\) sufficiently large, the linear term \(M_d(q-p_d)\) dominates the sum of the reference quadratic remainder and the \(C\delta\) return-map error for all small \(\delta>0\). The degree of the competing fixed-point equation is that of \(M_d\) and is nonzero. Thus it has a fixed point within \(B\delta\), defining one positively oriented periodic graph \(\gamma'\). The sup difference of this graph and \(\gamma_d\) is \(O(\delta)\) by the same Grönwall bound. The slope difference is also \(O(\delta)\), since the angular vector values differ by \(O(\delta)\) and the reference angular equation is Lipschitz. This gives angular \(C^1\) control of the graph without differentiating the competing two-form. For \(\delta=0\) the reference orbit itself supplies the comparison.

Join the graphs of \(\gamma_d\) and \(\gamma'\) by their straight transverse interpolation \(y_s=y_d+s(y'-y_d)\) in this chart. Its transverse strip derivative is \(O(\delta)\). Its angular derivative differs by \(O(\delta)\) from \(X_d/X_d^\theta\) at the strip point, by the angular slope estimate and the Lipschitz bound on the reference angular equation. The contraction of \(\omega_d\) with the latter vector is zero. Stokes consequently gives the quadratic reference drift
\[
 \left|\oint_{\gamma'}\alpha_d-A(d)\right|\le C\delta^2.
\]
For the competing form's extra flux use a second strip, now between \(\gamma'\) and \(\gamma\), whose area is at most \(C(|d|+\delta)\) because the reference graph is \(O(|d|)\) in angular \(C^1\). Including any fixed positively oriented hemisphere for \(\gamma\) and applying Stokes gives
\[
 \left|\oint_{\gamma'}(\ell-\alpha_d)\right|
              \le [2\pi+C(|d|+\delta)]\,\delta .
\]
Since \(\ell\wedge d\ell=\ell(X')\nu>0\), the oriented action of \(\gamma'\) is strictly positive. The last two bounds imply
\[
 \pi a_\lambda d^2
     \le o(d^2)+2\pi\delta+C\delta(|d|+\delta).
\]
The \(o(d^2)\) is an error from the fixed reference action and is independent of the competitor. For near minimizers with \(\delta=O(d^2)\), which exist by the upper bound below, this gives \(\liminf_{d\to0}\Delta(d)/d^2\ge a_\lambda/2\). Competitors with \(\delta/d^2\) unbounded cannot lower this limit.

## Upper bound and order of limits

Fix \(\eta>0\) and use the smooth family \(\alpha_{d,s}=\alpha_d+s\ell_\eta\) with field determined by \(\iota_{X_{d,s}}\nu=d\alpha_{d,s}\). The continued orbit is smooth in \((d,s)\), and its action \(A_\eta(d,s)\) has \(\partial_s A_\eta(0,0)=L_\eta\). Indeed the curve variation pairs with \(d\alpha_0\) on a tangent to the characteristic and vanishes, leaving the integral of the added primitive. Hence
\[
 A_\eta(d,s)=A(d)+sL_\eta+O_\eta\bigl(|s|(|d|+|s|)\bigr).
\]
For a fixed \(\sigma>0\) choose \(s=(\pi a_\lambda+\sigma)d^2/L_\eta\). Then \(A_\eta(d,s)=\sigma d^2+o_\eta(d^2)>0\) for all sufficiently small nonzero \(d\). At \((d,s)=(0,0)\) E28 supplies the strict normal Hessian and the positive exterior evaluation for the primitive. Its positive characteristic for the unit volume differs by a positive constant from the field used there. The checked E32/E33 gauge therefore applies to this fixed smooth family. Its corrected evaluation is positive on the whole sphere because the minimum is the continued orbit action divided by the positive period. The exact change to the primitive leaves its derivative equal to \(d\alpha_{d,s}\). Thus
\[
 \limsup_{d\to0}\frac{\Delta(d)}{d^2}
        \le (\pi a_\lambda+\sigma)\frac{\|d\ell_\eta\|_\infty}{L_\eta}.
\]
Take \(d\to0\) at fixed \(\eta,\sigma\), then \(\sigma\downarrow0\) and \(\eta\downarrow0\). The argument asks for neither uniform derivative bounds in \(\eta\) nor a smooth extremizer of the period norm. At \(d=0\) the same upper construction uses \(s\downarrow0\) at fixed \(\eta\), giving \(\Delta(0)=0\).

For all small \(d\ne0\), the infimum is positive by the sharp limit. If a smooth contact primitive attained it, interpolation of that primitive a small distance toward \(\alpha_d\) would preserve strict contact by compactness and \(C^1\) openness. The comass error would strictly decrease by the interpolation factor. At \(d=0\) the zero-action orbit prevents any primitive of \(\omega_0\) from being positive contact. These distance statements concern contact derivatives on the one fixed-domain metric and a single orbit of the marked family.

[request]: ../research-progress/handoffs/REQUEST_E39_E42_SHARP_PERIOD_COST_20261129.md
[rim]: ../notes/E28_CRITICAL_PRIMITIVE_20261129.md
[gauge]: E33_GLOBAL_PRIMITIVE_REPLAY_20261129.md
[return]: E31_TRANSLATED_RETURN_REPLAY_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://doi.org/10.4310/MRL.2006.V13.N4.A6
