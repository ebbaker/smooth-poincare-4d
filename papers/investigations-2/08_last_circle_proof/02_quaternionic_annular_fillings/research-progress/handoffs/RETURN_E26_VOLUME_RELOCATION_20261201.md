# QAF-E26 · Reducing exterior curvature-square volume by finite relocation

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E26 under the selected Codex lead, with exact serving variant and effort unavailable. Baseline **ec84b4dcc674**, [R09 request](REQUEST_R09_E26_E27_20261201.md) **bee5572b9e85**, [R08 request](REQUEST_R08_E23_E24_20261201.md) **3badb07b8d52**, [aperture construction](RETURN_E20_APERTURE_20261201.md) **965d22b7fcd6**, and [aperture replay](RETURN_E21_APERTURE_REPLAY_20261201.md) **2e30eb2bcbae**. This is a bounded construction for an existing genuine twice-punctured primitive, conditional on the input volume budget and movable passage. Independent replay is pending.

## Claim on the fixed annulus

Use \(V=M\setminus\{p,q\}\), with both points and the two coordinate marks fixed. Let \(K\subset V\) be the actual compact annulus between the end sphere \(S_{R_*}\) and the Cartesian sphere \(S_s\) around \(q\). Orient \(S_{R_*}\) outward from \(K\) into the end and \(S_s\) outward from the removed \(q\)-ball. Thus \(\partial K=S_{R_*}\sqcup(-S_s)\) in the physical orientation. Write \(r\) for the Cartesian radius about \(q\). Let \(A\) be the given smooth real one-form on \(V\), with \(F=dA\) and \(\mu=F\wedge F>0\). Integrals against \(\mu\) define a smooth positive measure.

Let \(H\) be the closed set whose germs must stay fixed. It includes the marked tail, the prescribed caps and thick sector, with any necessary closed collar neighborhoods included in the volume budget. Put \(U=\operatorname{int}K\setminus H\) and \(h=\mu(H\cap K)\). Use the connectivity hypothesis in the following form. The open set \(U\) is connected and, for arbitrarily small \(\epsilon>0\), is joined through the free angular disk to an open subset of the thin inner collar \(T_\epsilon=\{s-\epsilon<r<s\}\). The connected open region \(W_\epsilon\) contains \(U\), lies off \(H\), meets neither the outer cut nor the remaining end side, and satisfies \(W_\epsilon\setminus K\subset T_\epsilon\).

For every \(\delta>0\) there is a smooth, compactly supported isotopy \(\varphi_t\) of \(V\), \(0\le t\le1\), starting at the identity, supported in such a \(W_\epsilon\), for which
\[
 A_t=(\varphi_t^{-1})^*A,\qquad
 F_t=dA_t,\qquad
 h\ \le\ \int_K F_1^2\ <\ h+\delta .
\]
Every \(A_t\) is genuine, smooth, exact in curvature and positive on \(V\). The isotopy and its inverse fix a neighborhood of \(H\) and of the \(q\)-puncture, so they preserve the specified primitives literally there, including all derivatives. All integrations use the same physical cuts throughout.

For the R07 geometry, \(W_\epsilon\) may be taken as \(U\) together with a narrow open cylinder over the smaller disk \(D'\) on both sides of \(r=s\), with lower edge \(s-\epsilon\), inside the genuine \(q\)-chart. For example \(n=n_0\) is free at every radius in that chart, and the model enlarged sectors \(P^+=\{\Psi\le1\}\) of E20 avoid \(D'\) at every radius. Caps and the tail miss the whole local ball. For the exterior connectivity check, the portion of the rounded held sector boundary with \(r>s\) is connected. In the \((w,z)\) parameters of E20 it is the part with \(w>0\) of a smooth radial graph over \(S^3\), parametrized by an open hemisphere. Thus paths in \(U\) can use detours on this part of the boundary without crossing the \(q\)-cut. Reroute excursions into disjoint held caps or tail along their connected boundary collars as in E14. One may start in the larger connected exterior before excising these pieces, using the same path-detour argument for the original \(p\)- and \(q\)-cut balls. This supplies the accessible geometry for the prescribed rounded sector, without requiring a transverse path through the held portion of the cut. [Two-point geometry](RETURN_E14_SECOND_POINT_20261201.md) · [Aperture and its enlargement](RETURN_E21_APERTURE_REPLAY_20261201.md#the-native-ball-and-the-common-exit)

## Finite packing in the movable exterior

For fixed \(A\), smoothness on the compact two-sided collar of \(S_s\) implies \(\mu(T_\epsilon)\to0\) as \(\epsilon\downarrow0\). In positive Cartesian coordinates the density is bounded on \(s/2\le r\le s\), and the Euclidean volume there between \(s-\epsilon\) and \(s\) is \(\tfrac{\pi^2}{2}(s^4-(s-\epsilon)^4)\). Choose \(0<\epsilon<s/2\) with a movable passage and \(\mu(T_\epsilon)<\delta/2\).

We need finitely many pairwise disjoint **closed** smooth coordinate balls in \(U\) leaving \(\mu\)-measure less than \(\delta/2\). Here is a packing proof that also gives disjoint small collars of their boundaries. Replace any smooth Riemannian metric \(g_0\), with volume form \(\mu_0\), by \(g=(\mu/\mu_0)^{1/2}g_0\). Its volume form in dimension four is \(\mu\). At any stage let \(U'\subset U\) be the remaining open set after removing finitely many closed balls. If it has positive measure, inner regularity gives a compact \(C\subset U'\) with \(\mu(C)\ge\mu(U')/2\). For all centers in \(C\), take a common sufficiently small radius \(a>0\) so their closed normal balls of radius \(3a\) lie in \(U'\). Compactness and the smooth normal-coordinate volume density, equal to one at each center, give
\[
 \tfrac12\omega_4 b^4\le\mu(B_b(x))\le2\omega_4 b^4
       \qquad(x\in C,\ b=a,3a),
\]
where \(\omega_4\) is the unit four-ball volume. These balls may be taken in normal neighborhoods where they are also metric balls. Choose a maximal \(3a\)-separated set of centers in \(C\). It is finite by compactness, its closed \(a\)-balls are disjoint, and its \(3a\)-balls cover \(C\). The volume of the \(a\)-balls is at least \(\mu(C)/(4\cdot3^4)\), hence at least \(\mu(U')/648\). Each step leaves at most a fixed fraction \(1-1/648\) of the current measure, so a finite number of steps reaches the desired remainder. If a remainder has zero measure the process already ends. The finitely many balls \(B_i\) obtained are compactly contained in \(U\), disjoint even on their boundaries and each lying in a larger coordinate neighborhood. Their boundary collars can be chosen pairwise disjoint. In particular,
\[
 \mu\left(U\setminus\bigcup_i B_i\right)<\delta/2 .
\]

## The ambient isotopy

Choose as many disjoint closed target coordinate balls \(T_i\) as there are \(B_i\), all compactly contained in \(W_\epsilon\cap T_\epsilon\). This open set contains an ordinary coordinate ball, and finitely many centers and positive sufficiently small radii fit inside it. Their radii are free. Every target is disjoint from all of the source balls, since the targets lie strictly below \(S_s\).

Move the balls successively. When processing \(B_i\), use all other source balls and all targets other than \(T_i\) as obstacles, regardless of whether a previous source has moved. Their union is a finite disjoint collection of closed smooth coordinate balls with collars in \(W_\epsilon\). Its complement in \(W_\epsilon\) is path connected. To see this, take a path transverse to the ball boundaries, replace each finite entry-and-exit segment with a boundary path on the connected \(S^3\), and push each detour into its free-side collar. Source and target endpoints for the moving ball are outside the obstacles. Smooth the resulting path in the open complement and take it constant in time near its endpoints. The path and its neighborhoods are contained in \(W_\epsilon\), so a crossing of \(S_s\) can only occur in the allowed aperture.

Let \(\gamma(t)\) be this path from the center of \(B_i\) to the center of \(T_i\). There is a smooth time-dependent velocity of compact spatial support in the obstacle complement whose value at \(\gamma(t)\) is \(\dot\gamma(t)\). Cover the compact path by finitely many coordinate patches compactly contained in that complement. In each patch extend the coordinate components of \(\dot\gamma(t)\) as constant spatial components and multiply by a spatial bump equal to one near the portion of \(\gamma\) being used. A smooth partition of unity in time, subordinate to those portions, combines these local velocities. The flow \(f_t\) exists through time one by the common compact support, and \(f_t\) carries the original center to \(\gamma(t)\) by uniqueness. It fixes every obstacle.

Before using \(f_t\), shrink \(B_i\) in its source coordinates. Choose a cutoff identically one on the original source ball and supported in a slightly larger coordinate ball avoiding the obstacles. The velocity \(-\chi(z)z\) shrinks \(B_i\) concentrically by an arbitrary positive factor using finite time and leaves the obstacles fixed. Select that factor small enough that \(f_1\) carries the entire shrunk ball into \(\operatorname{int}T_i\). Such a factor exists because \(f_1\) is continuous and carries the center to the center of \(T_i\). The two flows are ambient diffeomorphisms. The resulting image of \(B_i\) is still a smooth coordinate ball, with its coordinates transported by their composition.

At every step this composition fixes the other original source balls and all the previously used targets, so previously moved images stay inside their own targets and later sources stay in their original coordinates. Concatenating the finitely many flows with smooth time changes flat at the joins gives one isotopy \(\varphi_t\) from the identity, with common compact support in \(W_\epsilon\) and \(\varphi_1(B_i)\subset\operatorname{int} T_i\) for all \(i\). Each map preserves orientation and its inverse exists by the reverse flows. Their support is contained in the same compact subset of \(W_\epsilon\). In particular no held collar is crossed, and the support stays at a positive radial distance from the actual \(q\)-point. This construction uses ordinary smooth paths and local flows in dimension four and no identification of the original compact exterior with a standard ball.

## Inverse domain, budget and flux

Since \(A_t=(\varphi_t^{-1})^*A\), the change of variables is
\[
 \int_K (dA_t)^2=\int_{\varphi_t^{-1}(K)}\mu .
\]
Only points in \(W_\epsilon\) can be moved, and points of \(W_\epsilon\) outside \(K\) lie in \(T_\epsilon\). Thus \(\varphi_1^{-1}(K)\subset K\cup T_\epsilon\). Each \(B_i\) is excluded from this preimage, since \(\varphi_1(B_i)\subset T_i\subset V\setminus K\). All newly imported **original** volume comes from a subset of \(T_\epsilon\), regardless of the Jacobian in the travel region. Also \(H\cap K\subset\varphi_t^{-1}(K)\) for every \(t\). The physical cut spheres have measure zero. These facts give
\[
 h\le\mu\bigl(\varphi_1^{-1}(K)\bigr)
 \le h+\mu\left(U\setminus\bigcup_i B_i\right)+\mu(T_\epsilon)
 < h+\delta .
\]
Thus the infimum of these annular volumes is the closed held volume \(h\). It is strict at each individual diffeomorphism when \(U\) is nonempty, since \(\varphi_t^{-1}(U)\) is a nonempty open subset of \(\varphi_t^{-1}(K)\) outside \(H\) and \(\mu\) is positive.

With \(\Phi_\infty=\int_{S_{R_*}}\lambda_\infty\wedge d\lambda_\infty\), Stokes on the same annulus reads
\[
 \mathcal H_t:=\int_{S_s} A_t\wedge dA_t
   =\Phi_\infty-\int_{K}(dA_t)^2 .
\]
For the frozen \(\beta_1=(dx^{12}-dx^{34})/\sqrt2\) at the inverted end, \(\beta_1^2=-d^4x\) is positive in the physical orientation and the end flux is \(\Phi_\infty=\pi^2R_*^4/2\). Equivalently \(\lambda_\infty\wedge\beta_1=\tfrac14\iota_E\beta_1^2\), whose integral on the physical end sphere gives that value. If \(h<\Phi_\infty\), choose \(\delta<\Phi_\infty-h\) to obtain positive signed flux from an actual exterior on \(V\). The point and the cut have the same coordinates as before. The diffeomorphism moves points through that fixed cut, so the comparison concerns the new curvature measured on the original marked sphere.

Finally \(t\mapsto\mathcal H_t\) is continuous because \(A_t\) depends smoothly on \(t\) and the cut is compact. Given the fixed starting \(A\) with \(H\) held, every value in
\[
 \bigl[\mathcal H_0,\ \Phi_\infty-h\bigr)
\]
is attained by some such compact isotopy, using an endpoint loss \(\delta\) small enough for the intermediate-value theorem. The upper endpoint is a supremum under the stated nonempty free-region hypothesis. If the initial field is a negative-flux R08 output, one can release the auxiliary ball from the held set while keeping its field as the starting primitive. Its volume then belongs to the movable part. Under the R09 budget and window hypotheses for the remaining held set, the interval crosses zero and contains positive values. The extra ball prescription is required only at the initial endpoint of this use. [R08 input](REQUEST_R08_E23_E24_20261201.md)

The construction requires the full movable region to reach the inner collar and a held volume strictly below the end flux for a positive endpoint. If the held volume is already at least the end flux, Stokes precludes a positive value under those held prescriptions. Growth of the diffeomorphism derivatives as the target collar shrinks is uncontrolled. In particular this scalar result gives no quantitative bound or fillable characteristic profile on the angular disk for E22. The budget on the specific native cap germs is the separate E27 test.
