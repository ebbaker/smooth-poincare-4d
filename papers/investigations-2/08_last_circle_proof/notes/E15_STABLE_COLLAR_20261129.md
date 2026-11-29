# LCP-E15 · The action threshold in an embedded stable collar

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request][request] specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Frozen base `fe5ddadc280501b96af2b4d930a818c9c1528fdf`, with the first-session [boundary criterion][criterion], [replay][replay], and [Gerig control][control] read at `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8`.

For a given stabilizer, each admissible constant level is outward contact exactly when its coordinate exceeds the largest original action deficit normalized by the stabilizer. The region swept out through an embedded outward collar enlarges the original smooth ball by an isotopy supported away from the fixed marks. Stabilizability itself can fail on a negative-action enclosing smooth ball in the unchanged Gerig control.

## The exact threshold

Let $B$ be a smoothly embedded parametrized closed four-ball containing the zero set $Z$ of the smooth closed form $\omega=d\alpha$ on the oriented puncture $M\setminus\{p\}$. Let $H=\partial B$ carry its outward boundary orientation. The form is symplectic and positive in a neighborhood of $H$ and throughout the exterior. Set $\omega_H=\omega|_{TH}$, $\alpha_H=\alpha|_{TH}$, and fix a smooth positive volume form $v$ on $H$. The positive characteristic field $X$ satisfies $\iota_X v=\omega_H$. Assume a smooth one-form $\lambda$ satisfies $\lambda(X)>0$ and $\iota_Xd\lambda=0$. In dimension three these imply $d\lambda=f\omega_H$ for smooth $f$, and closedness gives $Xf=0$.

Suppose $F(x,t)$ is a smooth embedding of $H\times[0,T]$ into the original symplectic complement, with $F(x,0)=x$, running outward and off the fixed marks, and
$$
 F^*\omega=\omega_H+d(t\lambda)=(1+tf)\omega_H+dt\wedge\lambda.
$$
The volume form on the model is $(1+tf)dt\wedge\lambda\wedge\omega_H$. Hence $p_t=1+tf>0$ at every included level. With $v$ transported by the parametrization of the leaves, $X_t=p_tX$. The level primitive in product coordinates is $\alpha_t=\alpha_H+t\lambda$. The restriction of $F^*\alpha-\alpha_H-t\lambda$ is exact on every level since $H^1(S^3;\mathbb R)=0$. This removes the primitive ambiguity for invariant averages and orbit integrals.

Write $\mathcal M_X$ for the invariant Borel probabilities of $X$, and set
$$
 A(\mu)=\int_H\alpha_H(X)\,d\mu,\qquad
 L(\mu)=\int_H\lambda(X)\,d\mu,\qquad
 t_* = \max_{\mu\in\mathcal M_X}\frac{-A(\mu)}{L(\mu)}.
$$
There is an invariant probability (the normalized $X$-invariant volume $v$ suffices). The maximum is attained by weak compactness and $L(\mu)\ge\min_H\lambda(X)>0$. Each
$$
 d\nu_t=\frac{p_t^{-1}\,d\mu}{\displaystyle\int_H p_t^{-1}\,d\mu}
$$
is $X_t$-invariant, and this parametrizes all the invariant probabilities, bijectively. Invariance is equivalent to annihilating $Xh$, respectively $X_th$, for every smooth $h$. Testing against $h\circ\Phi^s$ and differentiating the integral proves the converse to the infinitesimal test. Multiplication by $p_t^{-1}$, with inverse proportional to $p_t$, then proves the correspondence. In particular
$$
 \int_H\alpha_t(X_t)\,d\nu_t
   =\frac{A(\mu)+tL(\mu)}{\displaystyle\int_H p_t^{-1}\,d\mu}.
$$
Thus **all** the action averages at $t$ are strictly positive if and only if $t>t_*$. At $t=t_*$ they are nonnegative and at least one is zero. At an available $t<t_*$ at least one is negative. The ratio is independent of the initial positive speed on the characteristic line by the same time-change formula. Equivalently put $R=X/\lambda(X)$ and use $t_*=-\min_{\nu\in\mathcal M_R}\int_H\alpha_H(R)\,d\nu$. For each closed positively oriented characteristic $\gamma$, its integral grows by $t\int_\gamma\lambda$, but the threshold uses all invariant probabilities.

The [boundary criterion][criterion] turns strict positivity into a primitive with an outward Liouville field. In the $R$ time this follows directly by choosing a finite time with strictly positive uniform averages of $\alpha_H(R)+t$, then adding the differential of the weighted time integral in that criterion. Conversely an outward primitive evaluates strictly positively on the positive characteristic field, and invariant probabilities kill its exact correction. The collar primitive $\alpha_H+t\lambda$ need not itself be pointwise positive on the characteristic line. The sign used here is the outward sign in the [three-dimensional structural-boundary criterion][mcduff], with the positive rank-two restriction and $H^1=0$ as stipulated above.

## The smooth ball and the available width

For each interior level $t>0$, let $B_t=B\cup F(H\times[0,t])$. The product lies on the exterior side and meets $B$ just along $H$, so its union is a smooth compact domain with boundary $F(H,t)$ and with the same zeros strictly inside. Extend the collar slightly inward using its smooth embedding germ. An increasing interval reparametrization, supported in the extended collar and carrying $0$ to $t$, gives an ambient isotopy carrying $B$ and its boundary parametrization to $B_t$ and $F(\cdot,t)$. For example flow a smooth interval vector field equal to $1$ over $[0,t]$ and supported in the larger interval. The support can avoid $Z$ and every original fixed marking disjoint from the swept region. This uses a smooth ambient isotopy of the domains with the original $\omega$ fixed. If a fixed cap is present, choose the entire strip and its support in the cap-free region. The previously replayed recognition criterion then applies at any interior level with $t>t_*$, using the unchanged marked Euclidean end. [Conditional replacement and recognition][replay]

The following bounds concern the same choice of $H,\lambda$.

- The algebraic model is symplectic in the original coorientation for $0\le t<T_{\mathrm{alg}}$, where $T_{\mathrm{alg}}=+\infty$ if $\min_H f\ge0$ and $T_{\mathrm{alg}}=-1/\min_H f$ otherwise. Finite $T_{\mathrm{alg}}$ is excluded, since the model degenerates there. If $t_*\ge T_{\mathrm{alg}}$, this stabilizer cannot reach strict positivity even in the abstract product.
- A stabilizer gives an actual embedded model only as a germ without a size estimate. To see this, choose the outward transverse field $Y$ along $H$ with $\iota_Y\omega|_{TH}=\lambda$ by extending $\lambda$ to the ambient cotangent bundle there. Its outward sign follows from $\lambda\wedge\omega_H>0$. The flow collar pulls $\omega$ back to a form agreeing with the model as a full tensor along $t=0$. For the closed difference $\eta$, contraction and integration in the normal interval give $\eta=d\sigma$ with $\sigma=0$ along $t=0$. Interpolate the two forms on a smaller strip where the entire interpolation remains symplectic, and solve $\iota_{Y_u}\Omega_u=-\sigma$. The resulting relative Moser flow fixes $H$ and identifies the two forms on a possibly smaller strip. This realizes the germ in the original ambient geometry while retaining the marked parametrization. The local stable model also appears in [Cieliebak–Volkov, Lemma 2.1 and equation (2)][cv-model].
- In an embedded collar the volume used through level $t$ is $t\int_H\lambda\wedge\omega_H+\tfrac12t^2\int_H\lambda\wedge d\lambda$, by integrating the displayed model volume. In a finite marked region this must fit the available exterior volume. An embedding also has to remain injective, outward and off the forbidden marks. The model equation and a volume comparison alone give no lower bound on the actual embedded width. Replacing $\lambda$ by $c\lambda$, $c>0$, sends $t_*$ and the width of the same parametrized strip to $1/c$ times their former values.

For $T>0$, the given collar therefore contains a qualifying interior level precisely when $T>t_*$. This includes $t_*<0$, where $H$ already qualifies. A negative-action measure forces $t_*>0$. A proof on every smooth type needs, for some enclosing parametrized ball on each input, a stabilizer and an actual marked width strictly greater than the deficit threshold. The germ theorem does not supply this bound. Taking a collar based at a sphere already known to be positive also does not establish the existence of such a sphere on an unknown smooth type.

## An explicit threshold control

Let $u=|z|^2\in[0,1]$ on the unit $S^3\subset\mathbb C^2$, and let $\theta,\phi$ be the arguments of $z,w$. The volume form $v=du\wedge d\theta\wedge d\phi$ on the regular tori extends smoothly across the axes with the standard outward orientation, as is seen by writing $R=|z|^2+|w|^2$ and $\omega_{\rm std}^2/2=(R/4)dR\wedge du\wedge d\theta\wedge d\phi$ with $u=|z|^2/R$. Put $k=5\pi/2$ and $\lambda=\sin(ku)\,d\theta+\cos(ku)\,d\phi$. The coefficients vanish at the appropriate collapsed circles, and $\lambda\wedge d\lambda=kv>0$. Choose a smooth $q\ge1$ with $q-1$ supported in $0<u<u_0<1/5$, and put
$$
 \alpha=a(u)\,d\theta+b(u)\,d\phi,\quad
 a(u)=\int_0^u kq(\xi)\cos(k\xi)\,d\xi,\quad
 b(u)=\int_u^1 kq(\xi)\sin(k\xi)\,d\xi.
$$
Then $\omega_H=d\alpha=q\,d\lambda$, $f=1/q$, and $X=kq(\sin(ku)\partial_\theta+\cos(ku)\partial_\phi)$. All remain smooth with the asserted signs across the axes. Set $C=\int_0^{u_0}k(q-1)\cos(k\xi)\,d\xi>1$ by scaling the bump. For $u\ge u_0$, $a=\sin(ku)+C$, $b=\cos(ku)$, and $\alpha(X)/\lambda(X)=1+C\sin(ku)$. For $u\le u_0$, $a-\sin(ku)\ge0$ and $b-\cos(ku)\ge0$, with both $\sin(ku)$ and $\cos(ku)$ nonnegative, so the ratio is at least $1$ there. The global minimum $1-C$ is attained by the negative $\theta$-circle characteristics at $u=3/5$. Helicity is positive because the integrand $\alpha(X)$ is positive for $u\le u_0$, and its integral for $u\ge u_0$ is a positive multiple of $k(1-u_0)+C\cos(ku_0)$.

The symplectic product $d(\alpha+t\lambda)$, on $S^3\times(-\delta,\infty)$ for small $\delta>0$, has $t_*=C-1$. Restricting the allowed strip to $T\le C-1$ gives no qualifying level and $T>C-1$ gives one. The model checks both signs, with the degeneracy of the strict action test at equality distinct from symplectic degeneracy of the collar. Its ambient space is this exact product. It supplies no embedding of that product into the marked puncture.

## A negative-action sphere with no stabilizer in the actual control

Use [Gerig, Example 1.7][gerig] on standard $\mathbb C^2$, keeping its exact near-symplectic form and one twisted zero circle fixed. Take a round ball $B_0$ of radius $r_0$ in the exact standard region, with room for a shell inside a larger marked cap cut. Around the whole Hopf orbit $z=r_0e^{i\theta}, w=0$ there are coordinates
$$
 z=e^{i\theta}\sqrt{r_0^2+2s-x^2-y^2},\qquad w=e^{i\theta}(x+iy).
$$
Here the old sphere is $s=0$ and the radial primitive and symplectic form are
$$
 \alpha_0=(r_0^2/2+s)d\theta+\tfrac12(x\,dy-y\,dx),\qquad
 \omega_{\rm std}=ds\wedge d\theta+dx\wedge dy.
$$
The original outward orientation of the parameter sphere is $d\theta\wedge dx\wedge dy$. Let $a<b$ be small interior $x$-values and choose a smooth function $\psi$ compactly supported in the chart's $x$-interval, with $\psi(a)=0$, $\psi(b)=\pi$ and $0<\psi<\pi$ on $(a,b)$. Apply the ambient diffeomorphism rotating the $(y,s)$-plane by angle $\psi(x)\chi(y^2+s^2)$, where the smooth radial cutoff $\chi$ is one near $0$ and zero near the edge of the product chart. The inverse negates the angle because the rotated radius is unchanged. Multiplying the angle by factors in $[0,1]$ gives an ambient isotopy supported in the exact shell. The image $B$ of $B_0$ is an enclosing smooth ball with the transported parametrization. The support avoids the fixed markings and the shape change takes place in the original ambient form.

Compute on the pulled-back boundary near $y=0$, where the embedding in collar coordinates is $(\theta,x,y)\mapsto (\theta,x,y\cos\psi(x),y\sin\psi(x))$. At $y=0$ the two-form and its positive characteristic vector in the old volume coordinates are
$$
 \omega_H=\sin\psi\,dy\wedge d\theta+\cos\psi\,dx\wedge dy,\qquad
 X=\cos\psi\,\partial_\theta+\sin\psi\,\partial_x.
$$
The annulus $A=\{y=0,\ a\le x\le b\}$ in these coordinates is tangent to $X$. With its orientation $d\theta\wedge dx$, its boundary directions are $+\partial_\theta$ at $a$ and $-\partial_\theta$ at $b$, agreeing with $X$ at both ends. Thus a stabilizer would have $d\lambda|_{TA}=0$ and $\int_{\partial A}\lambda>0$, contradicting Stokes. This is the oriented-annulus obstruction of [Cieliebak–Volkov, §2.5, Obstruction 1][cv-annulus]. The simple positive characteristic at $x=b,y=0$ goes in the negative $\theta$ direction on the original round sphere as a set. Its action is $-\pi r_0^2$. The ambient primitive differs from $\alpha_0$ by an exact one-form on the full standard shell, so the computed action is the one for the original puncture. Its invariant orbit probability has strictly negative action. This excludes automatic stability for arbitrary admissible negative-action enclosing spheres, even on this fixed prepared type. The original larger round sphere in the same exact end is a positive boundary, so the example leaves the existential choice of shape open on arbitrary types.

There is also a direct obstruction when $X$ has a dense orbit. Then the first integral $f$ of any stabilizer is constant, so $\lambda=f\alpha_H+dh$. Since $\int_H\alpha_H\wedge\omega_H=\int_B\omega\wedge\omega>0$ and $\lambda\wedge\omega_H>0$, integrating gives $f>0$. Every invariant action of $\alpha_H$ would then be positive. This argument gives a necessary condition for stability in the negative-action case without asserting density on a specific input.

## Finite outward repair on the same marked Gerig input

For the B14 test, choose $\rho>0$ so that $\chi(y^2+s^2)=0$ when $y^2+s^2\ge\rho^2$. Choose $\tau_+>\rho$ with the whole shell $-\rho\le s\le\tau_+$ strictly inside the standard region and the marked cap cut. For any $r_0$ strictly between the matching and cap radii this is possible with small enough $\rho$ and $\tau_+$. Globally in this shell retain $s=(|z|^2+|w|^2-r_0^2)/2$. Denote the fixed rotation diffeomorphism above by $D$. Apply this same $D$ to the concentric balls of squared radius $r_0^2+2\tau$, $0\le\tau\le\tau_+$. They give a nested family of smoothly parametrized balls with actual outward velocity, since $D$ is a diffeomorphism and the original radial variation is strictly outward. Their boundaries form an embedded two-sided germ and a finite outward product in the fixed symplectic form. The first sphere has the negative orbit and the obstruction proved above. At $\tau_+$, $D$ is the identity and the boundary is the round sphere of radius $r_+=\sqrt{r_0^2+2\tau_+}$.

On that round sphere let $\alpha_0$ now denote the restriction of the standard radial primitive and choose $v_+=\alpha_0\wedge\omega_H$. Then the positive characteristic is the standard Hopf field normalized by $\alpha_0(X_+)=1$. In complex Cartesian coordinates its flow is multiplication of both coordinates by $e^{2it/r_+^2}$, with common period $\pi r_+^2$. The ambient primitive restricts as $\alpha_0+dh$ for a smooth function $h$. Its action observable $1+X_+h$ has finite-time average identically $1$ over that common period. Hence every invariant probability has action $1$ with this normalization. The complete nested family stays below the cap, carries the initial parametrization by the concentric product, and keeps the original zero set and the fixed end. Its first level has no stabilizer, which by the collar equation rules out a stable product of the stipulated form starting there. The finite repair uses the known standard enclosing outer sphere in this particular model. That enclosing-ball input is unavailable in the same form for the large standard-end sphere on an unknown smooth type.

## First variation for an actual continued periodic characteristic

For a smooth cooriented family $j_t:H\to M\setminus(\{p\}\cup Z)$ on the same ambient form, suppose $\gamma_t=j_t\circ c_t$ is a smooth family of closed positive characteristics. Write $V_t=\partial_t j_t$ along the moving hypersurface. Differentiation of the period integral gives
$$
 \frac{d}{dt}\int_{\gamma_t}\alpha
 =\int_{\gamma_t}\iota_{V_t}\omega.
$$
The exact term integrates to zero, and the contribution from $\partial_t c_t$ pairs a tangent vector with the characteristic in the restricted two-form, so also vanishes. If $V_t$ is outward, then $\iota_{V_t}\omega|_{TH_t}\wedge\omega|_{TH_t}=\iota_{V_t}(\omega^2/2)|_{TH_t}>0$, so the derivative is strictly positive. Local continuation is available for a nondegenerate closed orbit through the transverse return map. The calculation controls only actual continued orbits on their intervals of continuation. It supplies no control on the invariant measures of changing characteristic foliations.

[request]: ../research-progress/handoffs/REQUEST_E15_STABLE_COLLAR_20261129.md
[criterion]: ENCLOSING_BALL_AND_ACTION_20261129.md#from-a-finite-time-bound-to-an-outward-contact-form
[replay]: ../reviews/E09_ACTION_REPLAY_20261129.md
[control]: E10_GERIG_BALLS_20261129.md
[mcduff]: https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf#page=17
[cv-model]: https://ems.press/content/serial-article-files/32015#page=7
[cv-annulus]: https://ems.press/content/serial-article-files/32015#page=10
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
