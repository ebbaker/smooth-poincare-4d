# QAF-E68 · The localized flux bracket and calibrated relative cuts

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded analytical work under B23 on checkout **e44375e3bdc3**. The [R26 request](REQUEST_R26_E68_E69_20261201.md), blob **9d1a6b99de7c**, designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. Inputs are the fixed E38 exterior (**472a0bb38806**), E57 (**12152287c43a**), E59 (**80cc1450a497**), [E64](RETURN_E64_BAND_PATH_20261201.md) (**9df6b9b43784**) and [E66](RETURN_E66_COMPARISON_CONTROLS_20261201.md) (**e4ce0f2f681f**).

For a specified genuine positive band path, the strict bracket using only the free cone is necessary for a contained relative cut isotopy at the exact native flux. It is sufficient for a smooth relative radial graph with uniform clearance, using one compact angular bump. In the regular E59 inlet one can also choose a genuine path with exact flux on the fixed physical cut throughout, by changing the primitive in a literal rim on a smaller common band. This removes the scalar obstruction for a suitable path. Following that cut by relative symplectic transport still requires its own equation.

## Localized necessary bracket

Use the original physical \(q\)-Cartesian marking, its outward cut orientation, \(s=1/128\), and the round angular disk \(U\Subset D_{\theta_C}\). Its cone misses the whole rounded held \(C\). Take a compact common band \([r_-,r_+]\times S^3\), \(s/4<r_-<s<r_+\), with the smooth E64 family of real one-forms \(A_v\) defined in a neighborhood, \(0\le v\le1\). It is literal \(B_U\) and \(A'\) on their respective parameter plateaus and equal to the common primitive off \(U\). Write
\[
 \mu_v=(dA_v)^2=m(v,r,n)\,dr\wedge\nu(n),\qquad m>0,
 \qquad F_v=\int_{S_s} A_v\wedge dA_v,\qquad V_0=\pi^2s^4 .
\]
Here \(\nu\) is any fixed smooth positive angular volume on the unit \(S^3\). With integration in positive physical radius, put
\[
 C_v^-=\int_U\int_{r_-}^{s} m(v,r,n)\,dr\,\nu(n),
 \qquad
 C_v^+=\int_U\int_{s}^{r_+} m(v,r,n)\,dr\,\nu(n).
\]
The relevant inequalities are
\[
                    F_v-C_v^-<V_0<F_v+C_v^+ . \tag{1}
\]
They compare only material in the free cone, including at parameters where the band family changes the total flux of the physical cut.

Let \(\Sigma_v\) be any embedded oriented cut isotopic to \(S_s\) through cuts in the open radial band by a smooth relative isotopy supported in the cone over \(U\). In particular, its image outside that cone is exactly the original sphere there. A supported ambient Moser flow has this property by uniqueness. Fix a parameter \(v\) and let \(D_v\) be the bounded region of the embedded cut. The origin remains on the bounded side because the deformation is an isotopy from the original sphere avoiding the origin. All radii below the minimum of the cut lie in \(D_v\), and all radii above its maximum lie on the unbounded side. On a ray off \(U\) the only intersection is at \(s\), with the same inside and outside as for \(S_s\). Thus
\[
 D_v\setminus B_s\subset \{s\le r<r_+,\ n\in U\},\qquad
 B_s\setminus D_v\subset \{r_-<r\le s,\ n\in U\}
\]
up to boundary sets of volume zero. To use Stokes for \(A_v\), which is only defined on the band, truncate \(D_v\) and \(B_s\) at a common radius in the band below both cuts. Their equal inner sphere integrals cancel. It follows that
\[
 \int_{\Sigma_v}A_v\wedge dA_v-F_v
   =\mu_v(D_v\setminus B_s)-\mu_v(B_s\setminus D_v).
\]
Each possible gain or loss leaves a nonempty radial sleeve of \(U\) unused at the corresponding band edge because of strict clearance. Positivity makes these two upper bounds strict, proving (1) when the flux of \(\Sigma_v\) is \(V_0\). This proof permits multiple intersections with a radial ray within \(U\). Fixing only the original angular labels off \(U\), while allowing the moved portion of the image to enter the complementary cone, would be a different localization hypothesis.

## One fixed bump and a smooth calibrated graph

Suppose (1) holds at every parameter for this genuine path. Both gaps have a common positive lower bound by continuity on \([0,1]\). Let \(\vartheta\in C_c^\infty(U)\), \(0\le\vartheta\le1\), and for \(r_- -s<\ell<r_+-s\) use
\[
 i_\ell(n)=(s+\ell\vartheta(n),n),\qquad
 J(v,\ell)=F_v+\int_U\int_s^{s+\ell\vartheta(n)}m(v,r,n)\,dr\,\nu(n).
\]
The inner integral is signed. This is the flux of the radial graph, by the same relative Stokes identity. For a nonzero bump,
\[
 \partial_\ell J(v,\ell)
     =\int_U\vartheta(n)m(v,s+\ell\vartheta(n),n)\,\nu(n)>0 .
\]
Choose two amplitudes \(\ell_-<0<\ell_+\) strictly inside the allowed interval and close to the two extremes. Use a single bump equal to one on a sufficiently large compact subset of \(U\). For instance take a smooth exhaustion by cutoffs and keep just one member with \(\int_U(1-\vartheta)\nu\) small. If \(M=\max m\) on the compact band and parameter interval, the discrepancy between \(J(v,\ell_+)\) and \(F_v+C_v^+\) is at most
\[
 M\left[(r_+-s-\ell_+)\nu(U)+\ell_+\int_U(1-\vartheta)\nu\right].
\]
The lower analogue is bounded by \(M[(s+\ell_--r_-)\nu(U)+|\ell_-|\int_U(1-\vartheta)\nu]\). The common positive gap in (1) therefore lets this one bump and these two strictly interior amplitudes satisfy
\(J(v,\ell_-)<V_0<J(v,\ell_+)\) for all \(v\).

There is a unique root \(\ell=\lambda(v)\) in this interval. The implicit function theorem gives smoothness, including the parameter ends via their constant germs. Near both ends \(F_v=V_0\), so \(\lambda(v)=0\) there by uniqueness. The family
\[
 i_v(n)=(s+\lambda(v)\vartheta(n),n)
\]
has exact native flux, fixed angular exterior and strict uniform radial clearance. It preserves the full marked cut on both parameter plateaus. It is also a relative smooth ambient isotopy of cuts. Extend its normal velocity \(\lambda'(v)\vartheta(n)\partial_r\) to a smooth angularly supported field with a radial cutoff around the moving graph, inside the common clearance. Its flow carries \(S_s\) to these images and fixes the original center and \(C\). The angular projection of the graph is the identity. This places no restriction on the characteristic scattering or a mixed projection of that scattering.

## Choosing the genuine path

For the regular E59 placement, the native primitive is literally \(\lambda_{\rm std}=I\,dt+\eta\) on the small two-sided physical inlet, \(I=r^2/2\), \(\eta=(x\,dy-y\,dx)/2\), \(\omega=d\eta=dx\wedge dy\). E57 gives equality of the pair of primitives near the closed shell off \(U\). Compactness allows E64 to retain a slightly larger closed angular held set and so keep a small literal rim inside \(U\) for every parameter. Pick a small angular reserve pocket in this rim and decrease the common band about \(s\) so that some fixed physical \((t,W)\) product in the pocket lies inside it at all radii of the smaller band. Strict angular separation allows this because angular image varies continuously with radius at fixed \((t,W)\). Use a nonzero nonnegative smooth bump \(\zeta(t,W)\) compactly supported in that product and set \(Q=\int \zeta\,dt\wedge\omega>0\).

On this band choose
\[
 \widetilde A_v=A_v+c(v)\zeta(t,W)\,dt
\]
with zero extension in the angular variables. The augmentation is independent of \(I\) in the physical \((I,t,W)\) chart. In its support \(dA_v=dI\wedge dt+\omega\), and \(d(\zeta\,dt)=d_W\zeta\wedge dt\). Both its mixed product with \(dA_v\) and its square are zero, so \((d\widetilde A_v)^2=(dA_v)^2\) everywhere on the smaller band for every finite \(c(v)\). At \(S_s\) the change of flux is \(2c(v)Q\), by integration by parts on the closed cut and \((\zeta\,dt)\wedge d(\zeta\,dt)=0\). Thus
\[
                     c(v)=\frac{V_0-F_v}{2Q}
\]
makes every fixed physical cut \(S_s\) calibrated. This choice is smooth and zero on the two parameter plateaus, so the same endpoint primitives and held exterior survive. Both radial ends at intermediate parameters are free. In particular the augmentation has no radial cutoff on this chosen band. On a nearby cut of radius \(r\) in the band the flux shift is the same, consistent with the unchanged square.

For a prescribed wider common band whose two radial faces each have a retained literal rim pocket, a separate adjustment can ensure (1) without moving those faces. Choose two fixed physical angular bumps \(\zeta_\pm\ge0\) in the respective pockets and monotone radial profiles \(L_\pm(I)\), where \(L_-\) is \(-1\) at the lower face and increases to zero before the end of its local pocket, and \(L_+\) increases from zero in its pocket to \(+1\) at the upper face. Extend the lower and upper profiles as constants through their respective faces on a short neighborhood. Add \(\kappa(v)L_-(I)\zeta_-dt\) and \(\kappa(v)L_+(I)\zeta_+dt\), where \(\kappa\ge0\). The local half-square factor becomes \(1+\kappa L_\pm'\zeta_\pm\), hence is positive throughout each pocket. The central flux remains \(F_v\). The lower and upper localized hybrid fluxes \(F_v-C_v^-\) and \(F_v+C_v^+\) shift respectively by \(-2\kappa\int\zeta_-\,dt\wedge\omega\) and \(2\kappa\int\zeta_+\,dt\wedge\omega\), by Stokes or integration of the added density. A large constant on the compact middle parameter interval and a smooth transition to zero in the neighborhoods where the original bracket is already strict give (1), with the original endpoint germs. This uses separate tiny pockets near the two radial faces.

The same radially constant augmentation on the smaller band tests the quantifier on the path. Choose \(c(v)\) supported in an intermediate parameter interval and large enough at some parameter to make \(F_v+2c(v)Q-C_v^->V_0\). The square densities and both capacities are unchanged, and the family still has the same genuine endpoints and complement. No localized cut in that band can achieve the target at that parameter. Endpoint agreement and equal endpoint flux therefore give no bracket for an arbitrary genuine interpolation.

One can also keep the flux exactly calibrated and insert the E66 mean-zero folded pulse, radially constant in another separated literal label cylinder on the smaller band. Its flux change vanishes by integration by parts, and its cutoff in parameter can be zero on both ends. Its central mixed derivative is \(-1\) when the pulse reaches its full amplitude. Thus a calibrated cut and even the unchanged positive square permit folded scattering. The first remaining issue for a gluing argument is the E69 relative transport equation along the selected cuts. The construction gives no matching of the tangential curvatures or full germs by itself. The fixed original compact carrier and E40/E41 are outside this packet. [E66 folded control](RETURN_E66_COMPARISON_CONTROLS_20261201.md#a-folded-exit-with-a-controlled-absolute-inverse) · [E69 request](REQUEST_R26_E68_E69_20261201.md)
