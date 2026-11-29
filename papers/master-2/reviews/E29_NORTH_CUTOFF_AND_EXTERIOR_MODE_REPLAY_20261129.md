# M2-E29 · North cutoff and exterior mode replay

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded independent E replay on base `7088ed5`, with the exact serving variant and effort unavailable. Working inputs are the [E07 marked atlas](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) (`ea60a02278bd296a`), [E08 Euclidean shell](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_SIGNED_COLLAR_MOMENTS.md) (`46e7747882aab77f`), [E24 corrected primitive](../notes/E24_COUPLED_END_20261129.md) (`2647d9e3928d43c6`) and [E27 all-radius comparison](E27_ALL_RADII_REPLAY_20261129.md) (`9c692b67c41b9b00`). All forms are real on the original oriented smooth Riemannian B04 pilot punctured at its marked pole. The chiral projections use its physical orientation and metric \(h\). The pole coefficient is the first marked unit column \(u_1\).

For every real \(\tau\) the relocated north cutoff with the extra exterior mode still cannot certify positivity by the charged B08 scalar test. This holds for every permitted shell kernel radius, finite seam net with a valid covering radius, and constant unit Euclidean self-dual test form. The quantitative replay permits arbitrary smooth cap fillings with the prescribed tangential primitive at \(s=1/8\), or arbitrary changes through \(s=3/16\) with the corresponding prescribed outer tangential primitive.

## Two independent exterior coefficients

Use the positive product coframe \(e=(d\rho,\rho\,d\alpha,d\phi,\sin\phi\,d\theta)\) on the sphere face, where \(\rho=|q|\), \(\alpha=\arg(X+iY)\), and \(\theta\) is the physical longitude. Put \(v=\sin\phi\), \(c=\cos\phi\), \(D=\rho^2+2(1-c)\) and \(K=\rho e^2-v e^4\). For a smooth scalar \(f=f(\rho,\phi)\), the coefficients of \(P^-d(fK/(2\sqrt2))\) along the unit forms \((e^{12}-e^{34})/\sqrt2\) and \((e^{14}-e^{23})/\sqrt2\) are
\[
 \frac{2(1+c)f+\rho f_{\rho}+v f_{\phi}}4,
 \qquad \frac{\rho f_{\phi}-v f_{\rho}}4.
\]
Indeed \(dK=2e^{12}-2c e^{34}\) and the covectors \(d\rho,d\phi\) supply the two mixed terms in \(df\wedge K\). The third ASD coefficient is zero. Conformal scaling from the product metric to \(h\) preserves the projection on two-forms and the integrated squared norm.

Write \(\chi=1-S(8\rho-1)\), \(\kappa=1-S(8\rho-4)\), and \(G_\tau=B+\tau M=(\chi D^{-2}+\tau\kappa)K/(2\sqrt2)\). On the retained sphere face the new primitive is \((1-\theta_N)A_*+\theta_NG_\tau\), with \(R=(\rho^2+\phi^2)^{1/2}\) in the north product exponential chart and \(\theta_N=S(4R-1)\) extended by one outside \(R\le1/2\). The two patches below have \(\theta_N=1\), miss both attaching latitude bands and every rounded face, and include both whole angular circles. Their clearance uses \(\phi\le3/4<\pi/3-5/64\) and \(\rho\le1/2\), so they also miss changes supported through \(s=3/16\) in either cap collar. [Attaching-chart clearance](../../investigations-2/05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications)

- On \(P_1=[1/8,1/4]\times[1/2,3/4]\) in \((\rho,\phi)\), \(\kappa=1\). The mixed coefficient is \(-v\chi'/(4D^2)\) because \(\rho D_\phi-vD_\rho=0\). The \(\tau\) mode is diagonal here, so it leaves that coefficient fixed. Since \(\chi\) drops from one to zero, Cauchy–Schwarz gives \(\int_{1/8}^{1/4}\rho(\chi')^2d\rho\ge(1/8)/(1/8)=1\). Using \(v>2/5\), \(D\le5/8\), and angularly integrated volume \(4\pi^2\rho v\,d\rho\,d\phi\) gives a squared residual strictly larger than \(2048\pi^2/78125>1/8\).
- On \(P_2=[1/3,1/2]\times[1/2,3/4]\), \(\chi=0,\ \kappa=1\) and the only coefficient is \(\tau(1+c)/2\). Use \(c>1/2\), \(v>2/5\) and \(\int_{1/3}^{1/2}\rho\,d\rho=5/72\). The squared residual is at least \(\pi^2\tau^2/64\ge\tau^2/8\), including \(\tau=0\).

The trigonometric bounds follow from \(\sin(1/2)\ge1/2-(1/2)^3/6\), \(\cos\phi\ge1-\phi^2/2\), and \(D\le\rho^2+\phi^2\). The disjoint patches therefore contribute
\[
 E_{\rm ext}^2:=\int_{P_1\cup P_2}|P_h^-dA|_h^2\,dV_h>\frac{1+\tau^2}8.
\]
The use of these two different chiral components makes this a single bound for all real \(\tau\), including amplitudes chosen to cancel either diagonal component elsewhere.

## Outward boundary integral at both cuts

For \(s_*=1/8\) or \(3/16\), let \(U_*\) be the second cap with its collar through \(s=s_*\), and let \(W_*=\Phi_2(S^1\times\overline{B^3_{1+s_*}})\) in the restored product face. The coordinates use \(w=(1+s)n\), \(q=c_2(t)+\epsilon(w_1,w_2)\), \(\phi=2\pi/3+\epsilon w_3\), and \(\theta=2\pi t\), where \(\epsilon=1/16\). The pulled back positive volume is
\[
 -2\pi\epsilon^3\sin\phi\,dt\wedge dw_1\wedge dw_2\wedge dw_3
 =2\pi\epsilon^3(1+s)^2\sin\phi\,ds\wedge dt\wedge dA_n .
\]
The planar displacement \(c_2'(t)dt\) drops out of this Jacobian. This sign agrees with the cap signed coordinates, and increasing \(s\) points outwards at both identified boundaries. Thus \(dt\wedge dA_n\) gives the outward boundary orientation on both sides of the comparison. The north cutoff is one all through the restored solid, since \(\phi\ge2\pi/3-19/256>1/2\). If \(A\) has the prescribed tangential trace at \(s=s_*\), Stokes on both solids gives
\[
 \mathcal F_*:=\int_{U_*}dA\wedge dA
 =\int_{\partial U_*}A\wedge dA
 =\int_{\partial W_*}G_\tau\wedge dG_\tau
 =\int_{W_*}dG_\tau\wedge dG_\tau .
\]
An exact boundary gauge difference also gives this equality because its extra integrand is \(d(\psi\,dG_\tau)\) on the closed boundary. Only the tangential primitive enters.

In the original product metric, \(D\ge3-2(19/256)>2\) on both restored solids. The union of supports of \(dB,dM\) lies in \(\rho\le5/8\), where \(|K|<5/4\), \(|dK|<3\), and \(|dD|=2|K|<5/2\). The normalized step satisfies \(0\le S'\le2e^{4/3}<8\): its unnormalized maximum is \(e^{-4}\) and its integral over \([1/4,3/4]\) is at least \(e^{-16/3}/2\). The strict bound follows, for example, from \(\log2>2/3\). Consequently \(|d\chi|,|d\kappa|<64\) and the product rule gives
\[
 |dB|<\frac38\left(\frac{83}{4}+\frac{25}{32}\right)<9,
 \qquad |dM|<\frac38(83)<32.
\]
The triangular Jacobian gives \(\operatorname{vol}_{g_0}(W_*)\le(8\pi^2/3)(19/256)^3<1/80\), where the same larger solid bound serves both cuts. The pointwise wedge-square bound \(|\omega\wedge\omega|\le |\omega|^2dV\) then yields
\[
 |\mathcal F_*|<\frac{(9+32|\tau|)^2}{80}
 \le\frac{1105}{80}(1+\tau^2)<14(1+\tau^2)<112 E_{\rm ext}^2.
\]

The coframe calculation also reproduces the signed density used in [E28](../notes/E28_NORTH_BLEND_CRADLE_FLUX_20261129.md). For \(P=\chi D^{-2}+\tau\kappa\), the density is \(-cP^2-P(vP_\phi+\rho cP_\rho)/2\) because the two terms with \(P_\rho P_\phi\) cancel in the wedge square. E28 bounds its individual quadratic coefficients, while the absolute estimate here suffices for the comparison without an assumption on their signs.

## Shell packing and the estimator

The original oriented Cayley chart identifies the unchanged shell \(S_0=D_{17/16}\setminus\overline D_{15/16}\) with \(-1/16<s<1/16\), inside either \(U_*\). The chart metric is conformally Euclidean, so physical two-form energy equals Euclidean two-form energy there. Write \(Q=P_h^+dA\), \(E=\|P_h^-dA\|_2\), and \(H_0=\|Q\|_{L^2(S_0,h)}\). For a constant unit Euclidean self-dual test form \(\gamma\) extend \(g=\langle Q,\gamma\rangle_{\rm E}\) by zero outside the shell. Then \(\|g\|_2\le H_0\). At seam points \(z\), let \(t(z)=\int k_\ell(v-z)g(v)\,d^4v\). All seam-centered balls with \(0<\ell<d=e^{-1}(1-e^{-1/16})\) are in the shell. Kernel translation in \(L^2(\mathbb R^4)\) gives \(|t(z)-t(z_j)|\le c_1 H_0|z-z_j|\), with \(c_1\) the norm of its directional derivative. This estimate uses a full-space norm even when intermediate translates leave the shell. For any finite seam net with verified covering radius \(\eta\), a positive charged bracket \(\min_j t(z_j)-\eta c_1H_0-c_0E\), where \(c_0=\|k_\ell\|_2\), would give \(t(z)>c_0E\) at every seam point. Rigorous lower enclosures of the bracket preserve this implication.

At the seam profile angles \(k\pi/12\) for \(3\le k\le9\), the spheres have radii \(b=\cosh1+\sinh1\sin(k\pi/12)>2\), using \(\cosh1>3/2\) and \(\sinh1>7/6\). A maximal \(1/20\)-separated set on each such sphere covers it by caps of chord radius \(1/20\) and area \(\pi/400\). Thus at least 6,400 points can be selected on each slice. The distance between points on distinct slices is at least the chord between their profile points, in turn at least \(2\sinh1\sin(\pi/24)>1/5\). Since \(d<1/(16e)<1/40\), all 44,800 balls at the chosen radius are disjoint for every admissible \(\ell\). Cauchy–Schwarz at each center would put strictly more than \(E^2\) of \(Q\)-energy in its ball. The chiral wedge identity on the outward-oriented region then requires
\[
 \mathcal F_*=\|Q\|_{L^2(U_*,h)}^2-\|P_h^-dA\|_{L^2(U_*,h)}^2
 >(44{,}800-1)E^2\ge44{,}799 E_{\rm ext}^2,
\]
contradicting the independently bounded outward flux. Since the patches are outside \(U_*\), the necessary inequality can also be strengthened to \(\mathcal F_*>44{,}799 E^2+E_{\rm ext}^2\). Taking the larger cut for a supported correction includes the entire original shell and restores the corresponding exterior trace even when the intermediate trace at \(s=1/8\) changes.

## A smooth trial with the original pole tail

The exterior construction gives a smooth primitive off the pole. In the north chart use the inverted Cartesian expression for \(A_*\) from E24. The normal chart extends through \(R=1/2\), since this range misses both attaching latitude bands and has positive clearance to the planar holes and corners. The cutoff \(\theta_N\) is flat at \(R=1/4,1/2\), is zero for \(R\le1/4\), and is extended as one where the normal chart is unused. The cutoffs \(\chi,\kappa\) are constant near the planar axis and \(K=X\,dY-Y\,dX-N_1\,dN_2+N_2\,dN_1\) is global on the product face. The support \(\rho\le5/8\) has distance at least \(1/8\) to the old hole rims and is away from the rounding, so the primitive extends by zero onto the other exterior pieces.

Let \(F\) be the original positive Cayley map, \(Z=(Z^0,Z^1,Z^2,Z^3)\) its coordinates, and \(\gamma=(dZ^0\wedge dZ^1+dZ^2\wedge dZ^3)/\sqrt2\). On the second cap and through \(s=1/16\) use \(C=F^*(\iota_Z\gamma/2)\), with \(dC=F^*\gamma\). On \(1/16\le s\le1/8\) use
\[
 (1-S(16s-1))\,C+S(16s-1)\Phi_2^*G_\tau,
\]
with the Cayley coordinate formula continued across the entire metric transition band. It is smooth at the cap disk center by the even smooth extension of \(\tanh(\tau_{\mathrm{disk}}/2)/\tau_{\mathrm{disk}}\). The Cayley formula is used just as a smooth chart in the mixed band, whose metric is the original tensor blend. The flat step supplies all matching jets at the band endpoints. The same exterior primitive is already defined up to and across \(s=1/8\). On the first cap and through \(s=1/8\) use zero, then use \(S(16s-2)\Phi_1^*G_\tau\) through \(s=3/16\). The same jet matching works, and \(\theta_N=1\) on both bands by their latitude clearance. On the native shell the second trial has \(Q=\gamma\) in flat coordinates and hence all exact trial moments equal one for this test form.

There is an actual overlap of the two terms in the second band for every \(\tau\). At the slot joint \(t=0\), \(q=0\) for either \(n=e_3\) or \(n=-e_3\), since \(c_2(0)=c_2'(0)=0\). The two colatitudes, and therefore their values of \(D\), are distinct. The tangential coefficient of \(\Phi_2^*G_\tau\) along \(\partial_\theta\) is \(-v^2(D^{-2}+\tau)/(2\sqrt2)\); it cannot vanish at both points. At the same points \(C(\partial_\theta)=0\) and \(C(\partial_{n_2})=\mp b^2/(2\sqrt2)\). The incoming primitive vanishes on \(\partial_{n_2}\) at those points. Thus at one of the two points both primitives are nonzero and independent in the interior of the band where both weights are positive.

On \(R\le1/4\) the primitive is exactly \(A_*\). In particular the physical metric, differential, marking and ASD integrand for \(r=R^{-1}\ge32\) agree with the checked E24 tail. That part contributes at most \(49\pi^2/(20000\cdot32^4)<2.31\cdot10^{-8}\) to \(E^2\). Smoothness away from the pole gives finite residual on the compact remainder of any such assembled trial. The exterior-flux argument requires no sharp upper bound on that compact contribution. It decides the charged estimator on this family, while the true A1 signed trace and the same-coefficient test over the full marked cover remain open.
