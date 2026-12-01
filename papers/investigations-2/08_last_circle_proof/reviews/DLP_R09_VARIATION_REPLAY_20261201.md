# DLP-E14 · Boundary variation and signed mean coefficients

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Bounded non-author analytical replay, including DLP-E15a. Actual serving model variant and effort unavailable. Working base `6945e9e9c890`. The frozen [R09 request](../research-progress/handoffs/DLP_R09_BOUNDARY_REQUEST_20261201.md) and [R10 supplement](../research-progress/handoffs/DLP_R10_MARKED_MOMENTS_REQUEST_20261201.md) have SHA-256 prefixes `e9aabd43764e` and `90de8c602bc6`. The only inherited analytical estimate is the [round boundary transfer](../notes/DLP_HEIGHTS_AND_BOUNDARY_HODGE_20261201.md), equations (4) and (6), with SHA-256 prefix `1529f8a8f6f9`. The reconstruction is for smooth prescribed data on a given marking.

## Signs and the constant component

Let \(F:\overline{D^4}\to V\) be an orientation-preserving parametrization of a compact smooth ball in the oriented puncture and \(f=F|_{S^3}\). In the application \(V\) contains the full zero locus in its interior and \(\Omega=d\alpha\) is the prescribed smooth Riemannian self-dual form. Write \(\eta=f^*(\Omega|_{\partial V})\) on the outward-oriented unit round \(S^3\), with volume \(\mu_0\), round star \(*_0\), and physical volume \(m\mu_0\) for \(m>0\). The pulled-back physical field is \(K=U/m\), where \(U=(*_0\eta)^\sharp\). This follows by contracting both volumes with their respective fields to obtain \(\eta\).

Use \(\mathbb C^2=\mathbb H\) with \(q=z+w\mathbf j\) in the ordered ambient basis \((1,\mathbf i,\mathbf j,\mathbf k)\). Put \(X_s(q)=e_s q\), with \((e_1,e_2,e_3)=(\mathbf i,\mathbf j,\mathbf k)\), and denote the round dual coframe by \(\theta_s\). The frame is orthonormal and positive, as seen at \(q=1\) and by continuity, and \(X_1(z,w)=(iz,iw)\). For cyclic \((i,j,k)\), differentiation gives
\[
[X_j,X_k]_q=(e_k e_j-e_j e_k)q=-2X_i(q),\qquad
d\theta_i=2\theta_j\wedge\theta_k=2*_0\theta_i.
\]
In particular \(\theta_i\) is co-closed because \(d(*_0\theta_i)=0\). If \(*_0\eta=\sum_i G_i\theta_i\), put \(b_i=\fint_{S^3}G_i\,\mu_0\), \(a=|b|\), and set
\[
U_*=\sum_i b_iX_i,\qquad
\eta_*=\iota_{U_*}\mu_0,\qquad
\beta_*=\tfrac12\sum_i b_i\theta_i=\mathcal C\eta_*.
\]
Here \(\mathcal C\) denotes the round co-closed primitive. Its uniqueness and the pointwise norm-one estimate are those of the transfer input. For \(a>0\), \(U_*/a\) is left multiplication by a unit imaginary quaternion. The unit positive Hopf calibration therefore holds for this direction, with primitive \(\tfrac12(U_*/a)^\flat\) and round numerator \(1/2\).

## Variation and helicity

Set \(D=\pi L/2\), where \(L=\|dG\|_{L^\infty,\mathrm{op}}\) uses the round tangent norm and Euclidean coefficient norm. Integration along minimizing unit-speed geodesics gives \(|G(p)-G(q)|\le Ld_0(p,q)\). Since \(d_0(p,q)+d_0(p,-q)=\pi\), the average of \(d_0(p,\cdot)\) is \(\pi/2\). The pointwise isometry of the coframe and Hodge star gives
\[
\delta:=\|\eta-\eta_*\|_\infty=\|G-b\|_\infty
\le \sup_p \fint_{S^3} |G(p)-G(q)|\,\mu_0(q)\le D.
\]

For a closed two-form \(\xi=\eta-\eta_*\), put \(W=(*_0\xi)^\sharp\) and \(\gamma=\mathcal C\xi\). Stokes with the outward orientation gives
\[
h=\frac{\int_V\Omega\wedge\Omega}{\operatorname{vol}(S^3)}
=\fint_{S^3}(\mathcal C\eta)\wedge\eta.
\]
Here the average of a three-form denotes its integral divided by the round volume. Indeed \(d(\alpha\wedge\Omega)=\Omega\wedge\Omega\). Replacing \(f^*\alpha\) by any other primitive changes this boundary integrand by an exact three-form, since the difference of primitives is closed and \(\eta\) is exact. The first mixed term is \(\fint\beta_*\wedge\xi=\tfrac12 b\cdot\fint(G-b)\,\mu_0=0\). The second is
\[
\int_{S^3}\gamma\wedge\eta_*
=\int_{S^3}d\gamma\wedge\beta_*
=\int_{S^3}\beta_*\wedge\xi=0.
\]
The first equality integrates \(d(\gamma\wedge\beta_*)\) on the closed sphere. Thus the second term vanishes by integration by parts. The result is
\[
h=\frac{a^2}{2}+\fint_{S^3}\gamma(W)\,\mu_0,
\qquad
\left|h-\frac{a^2}{2}\right|\le\delta^2,
\]
since \(\|\gamma\|_\infty\le\delta\) by the transfer and \(\|W\|_\infty=\delta\).

If \(h>0\) and \(9D^2\le h\), then
\[
a^2\ge 2(h-\delta^2)\ge 2(h-D^2)\ge \frac{16h}{9},
\qquad
a^2\ge 16D^2\ge 16\delta^2.
\]
Therefore \(a>0\), \(\|\eta/a-\eta_*/a\|_\infty\le1/4\), and the transfer yields
\[
(\mathcal C\eta)(K)\ge\frac{a^2}{16m}\ge\frac{h}{9m}
\quad\text{at every point.}
\]
The test \(9D^2\le h\) includes equality. In fact, for smooth \(G\) with \(L>0\), equality \(\delta=D\) would force some \(p\) to satisfy \(|G(p)-G(q)|=Ld_0(p,q)\) for all \(q\), by continuity and the integrated upper bound. Equality in the triangle inequality along each minimizing geodesic from \(p\) to \(-p\) would then make \(G\) affine in its arclength parameter, with the same nonzero initial derivative along opposite initial directions at \(p\). This contradicts differentiability. Thus the displayed physical rate exceeds \(h/(9m)\) for \(L>0\). For \(L=0\) and \(h>0\), the exact rate is \(h/m\). For unrestricted exact smooth input the numerical condition also allows \(h=L=0\), which forces \(\eta=0\) and leaves the normalized scale undefined. In the prepared setting, \(\Omega\wedge\Omega=|\Omega|_g^2dV_g\) and the zero locus has empty interior, so \(h>0\).

## Marking derivatives and first geometric input

For cyclic \((i,j,k)\), \(G_i(p)=\Omega_{f(p)}(df(X_j),df(X_k))\). With the ambient Riemannian connection and its pullback \(\nabla^f\), for any round tangent \(Y\) one has
\[
dG_i(Y)=(\nabla_{df(Y)}\Omega)(df(X_j),df(X_k))
+\Omega(\nabla^f_Y(df(X_j)),df(X_k))
+\Omega(df(X_j),\nabla^f_Y(df(X_k))).
\]
The last two terms include the derivative of the frame and the second derivatives of the marking. Only the first derivatives of the pulled-back tangential form are needed when that form is supplied directly. Using ambient data, the derivative of \(\Omega\) in the first term is tangential to the marked boundary, and the marking derivative terms can have ambient normal components. For the metric volume, \(m=\sqrt{\det[(f^*g)(X_i,X_j)]}\).

The first geometric input for a native application is a certified parametrized ball enclosing the full zero locus of the same prepared form, together with control of the whole trace on that marking sufficient to bound \(L\) and lower-bound \(h\). The signed helicity is determined by the complete trace. A topological enclosure or a cap flux alone supplies no angular derivative bound. The replay establishes the conditional estimate for every such marked input. Existence of the required native ball and variation bound remains open.

## E15a · Signed volume expression for the mean

On the ambient unit quaternion ball use the constant forms \(\sigma_i(A,B)=\langle e_i A,B\rangle\). For example, \(\sigma_1=dx_0\wedge dx_1+dx_2\wedge dx_3\) in the orientation above. The forms are self-dual with ambient norm \(\sqrt2\). For the Euler field \(R(q)=q\), the boundary restriction of \(\iota_R\sigma_i\) is exactly \(\theta_i\), and \(d(\iota_R\sigma_i)=2\sigma_i\). Since \(d(F^*\Omega)=0\), outward Stokes gives
\[
2\int_{D^4} F^*\Omega\wedge\sigma_i
=\int_{D^4}d\big(F^*\Omega\wedge\iota_R\sigma_i\big)
=\int_{S^3}\eta\wedge\theta_i
=\int_{S^3}G_i\,\mu_0.
\]
Thus the three signed moments, divided by \(\operatorname{vol}(S^3)\), are precisely \(b_i\). The factor of two is for the metric quaternionic forms displayed here. If they are divided by \(\sqrt2\) in the interior, the factor becomes \(2\sqrt2\). For the flat input \(F^*\Omega=\sigma_i\), the same factor gives \(2\int_{D^4}\sigma_i\wedge\sigma_i/\operatorname{vol}(S^3)=1\). The boundary expression proves independence of the smooth interior extension with the same boundary marking. Both the complex-oriented round sphere and the positive physical boundary orientation enter the identification of these signed means.

## E19 · Forced variation on the swept-tube ball

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Bounded independent replay at base `6945e9e9c890`, with actual serving variant and effort unavailable. The [R12 request](../research-progress/handoffs/DLP_R12_SWEPT_VARIATION_REQUEST_20261201.md), [original swept-tube construction](../notes/SWEPT_TUBE_BALL_20261130.md), and [previous orbit replay](SWEPT_TUBE_BALL_REPLAY_20261130.md) have SHA-256 prefixes `f54845573082`, `bb18c683a308`, and `7b2cc7ae25f6`. The smooth ball construction and exact prepared tube are inputs. The required volume and angular obstruction are reconstructed below.

Keep the original prepared form \(\Omega=d\alpha\), its sole twisted circle, pole, cap, exact tube, and spanning disk. Put \(a=P/\ell>0\). With the disk and its compact radial subcollar of width \(s_0\) fixed, the parent admits \(R=R_n=12\ell/(13\pi n)\) when \(2R_n<s_0\), \(R_n^2\le a/2\), and the closed \(2R_n\)-tube is in the exact chart and clears the compact remainder of the disk. The parent selects the first admissible \(n\). All sufficiently large integers are admissible because the compact remainder misses the zero circle and the chart and cap clearances are positive. The calculation applies for each admissible \(n\). The handle is attached on the exterior of \(N<R\). The old footprint and rounding may be confined near the equatorial longitude. The compact attachment edge is disjoint from the closed sub-tube \(N\le R/2\) and from the torus represented by \(N=R,\ z=R/4\). Choose the rounding support disjoint from both and keep the outward shell germ near the torus. This retains the entire sub-tube in the ball \(V\) and the torus in the boundary \(H\).

Write \(\rho^2=x_1^2+x_2^2\), \(N^2=\rho^2+z^2\), and on the oriented normal double cover take \(t\bmod 2\ell\). The exact form is \(dt\wedge d(\rho^2/2-z^2)+d\phi\wedge d(z\rho^2)\). In Cartesian coordinates its spatial term is \((x_1\,dx_2-x_2\,dx_1)\wedge dz-2z\,dx_1\wedge dx_2\), which gives the smooth density
\[
\Omega\wedge\Omega=
2(x_1^2+x_2^2+4z^2)\,dt\wedge dx_1\wedge dx_2\wedge dz .
\]
The deck map \((t,x_1,x_2,z)\mapsto(t+\ell,x_1,-x_2,-z)\) preserves this density and its orientation. On a normal three-ball of radius \(s\), each coordinate square integrates to \(4\pi s^5/15\). The downstairs integral is therefore
\[
\int_{N\le R/2}\Omega\wedge\Omega
=\frac{2\ell}{2}\cdot 2(1+1+4)\frac{4\pi}{15}\left(\frac R2\right)^5
=\frac{\pi\ell R^5}{10}.
\]
Self-duality makes the density nonnegative everywhere else in \(V\). Accordingly \(h=\int_V\Omega\wedge\Omega/(2\pi^2)\ge\ell R^5/(20\pi)>0\).

On the retained shell the outward product volume is \(-R\,dt\wedge d\phi\wedge dz\), by contraction of \(N\,dt\wedge dN\wedge d\phi\wedge dz\) with the outward unit normal and restriction. The tangential form is \(-3z\,dt\wedge dz+(R^2-3z^2)\,d\phi\wedge dz\). Thus at \(z=R/4\) the characteristic is \(-13R\partial_t/16-3\partial_\phi/4\). The opposite latitude is its distinct deck partner, so the representative closes with \(\Delta t=-2\ell\) and \(\Delta\phi=-24\ell/(13R)=-2\pi n\) in physical time \(32\ell/(13R)\). In the ambient tube gauge from the frozen input, the restricted primitive on this torus is \((a-13R^2/32)dt-(15R^3/64)d\phi\). Its integral along each such oriented orbit is
\[
-2P+\frac{259}{208}\ell R^2\le-\frac{573}{416}P<0.
\]
Every boundary primitive has the same integral since \(H\) is a three-sphere and the difference of primitives is exact. A smooth positive clock change multiplies the characteristic by a positive function, preserving the oriented orbit and its action.

Now take any outward orientation-preserving unit round marking of this same \(H\). The helicity \(h\) is independent of the marking by outward Stokes, while \(L\) uses the coefficient functions in its own marked round Hopf frame. If \(9(\pi L/2)^2\le h\), E14 would give a primitive with rate at least \(h/(9m)>0\) along the physical field. Its integral along the retained orbit would then be positive. The closed action therefore forces
\[
L>\frac{2}{3\pi}\sqrt h\ \ge\ \frac{2}{3\pi}\sqrt{\frac{\ell R^5}{20\pi}} .
\]
Equality at the first threshold is excluded because E14 allows equality in its hypothesis. The original transfer separately excludes \(\|\eta/a_*-\eta_0\|_\infty\le1/4\) for every scale \(a_*>0\) and every unit positive Hopf reference \(\eta_0\) of that transfer in every outward marking. These conclusions concern the swept-tube balls with the stipulated retention, on each prepared input satisfying the frozen hypotheses.
