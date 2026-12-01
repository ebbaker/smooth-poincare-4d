# QAF-E88 · Reverse the original normalization pulse in its own time rim

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded analytical E88 under B23. The [R37 request](REQUEST_R37_E88_20261201.md), blob **c6e3b8425341**, designates GPT-6.2 Sol/ultra. Exact serving settings are unavailable. The request's scientific baseline is **1580627342c6**, with the stated R33–R36 working results. Inputs include [E59](RETURN_E59_INLET_FACTORIZATION_20261201.md) **80cc1450a497**, [E67](RETURN_E67_MOVING_CUT_20261201.md) **2b62d0b6fbf2**, [E70](RETURN_E70_ISOFLUX_PATH_20261201.md) **4b76a0d54311**, [E75](RETURN_E75_DISPLACED_SWEEP_20261201.md) **d1c49591968a**, [E76](RETURN_E76_DISPLACED_FIRST_BOX_20261201.md) **5f4646534062**, and [E83](RETURN_E83_STATIONARY_COLUMNS_20261201.md) **2382ae331111**.

For the actual E70 flat normalization column, a single signed graph displacement and the two successive through-flow labels give an exact curvature comparison on a common two-sided collar, when the two physical margins pass the test below. The best simultaneous displacement per unit \(|c|\) in this class is the infimum \(bJ/(b\ell+J)\), with a strict loss for any fixed smooth schedule with stationary collars. The needed amplitudes and physical widths have yet to be evaluated on the chosen path.

## The same graph on the flat cut and its neighborhood

Keep the original smooth oriented twice-punctured minus Miller–Schupp specimen, the fixed E38 exterior \(A'\), the same E57 comparison \(B_U\), and their original E70 path. Retain \(q\), \(s=1/128\), \(I=r^2/2\), \(I_0=s^2/2\), the entire rounded \(C\), the center \(J_{\rm cen}\), the end and both attachments and cap germs. Work in E70's own auxiliary unitary **physical** coordinates \((I,t,W)\) on its normalization column. The change of chart preserves \(I\) and the standard primitive and makes no change in the original marking. Denote the normalized path in this column by
\[
 A_v=I\,dt+\eta+c(v)\beta(t,W)\,dt,\qquad
 \eta=(x\,dy-y\,dx)/2,\quad \omega=d\eta=dx\wedge dy .
\]
Here \(\beta\ge0\) is the original nonzero compactly supported profile, and \(c=0\) on both stationary parameter end intervals. The positive volume convention is \(dI\wedge dt\wedge\omega\). The formula holds over the whole chosen band at fixed physical \(t,W\). It uses the literal neighborhood of the *unnormalized* path, which E70 reserved outside its smaller residual disk. [E70 actual column and normalization](RETURN_E70_ISOFLUX_PATH_20261201.md#flat-cut-flux-correction)

Choose an ordered first time interval \([p_0,p_1]\) containing the full time projection of \(\operatorname{supp}\beta\) in its interior. Compact support in the actual open time product leaves a positive later rim \([r_0,r_1]\) with \(p_1<r_0<r_1\) inside the same product. Let \(\ell=r_1-r_0\) be its available physical time. Use the same closed transverse disk with a strict collar outside the full projection of \(\operatorname{supp}\beta\). This choice fits over a closed two-sided band in \(I\), with a larger open literal neighborhood, by the product clearance in E70. In particular it accounts for the transverse side and the corners at every radius. The entire product lift stays inside its originally declared angular free patch over the band and misses the E59 inverse slot in its own marking, the previous curved box, \(C\) and the center. The normalization chart's \(t,W\) need not equal the later slot's coordinates. The separate supports follow from physical containment. Let \(d_-,d_+>0\) be the actual inward and outward \(I\)-widths of this common product, including the rim and all its closed face and side neighborhoods. A time reserve or width outside this product is not used. [E70 physical product and chart](RETURN_E70_ISOFLUX_PATH_20261201.md#a-literal-column-on-the-actual-band) · [E59 later slot and fixed marks](RETURN_E59_INLET_FACTORIZATION_20261201.md#placement-and-complete-closed-germs)

Fix \(0\le\alpha\le1\). On the rim choose a smooth nonincreasing schedule \(k(t)\) from \(p_1\) to \(p_0\), constant on two time collars. Use
\[
 D_v(t,W)=
 \begin{cases}
 -(1-\alpha)c(v)\beta(t,W),&p_0\le t\le p_1,\\
 \alpha c(v)k'(t)\beta(k(t),W),&r_0\le t\le r_1,\\
 0,&\text{elsewhere}.
 \end{cases}
\]
The choice of support and stationary collars makes this one smooth relative function. Use \(I+D_v(t,W)\) for **every** \(I\) on a common reference collar about \(I_0\), including the flat cut. In particular \(D_v\) has no \(I\)-dependence on this collar. First translate at fixed \(t,W\). The translated primitive on the full collar is
\[
 I\,dt+\eta+H_v(t,W)\,dt,\qquad H_v=D_v+c(v)\beta.
\]
Thus \(H_v=\alpha c(v)\beta\) during the first interval and \(H_v=\alpha c(v)k'\beta(k(t),W)\) on the rim. The connector and the two outer time collars have \(H_v=0\). A cutoff that depended on \(I\) on the working collar would alter this primitive and the curvature calculation.

## Exact marked exit and full curvature pullback

Use \(\iota_{X_H}\omega=d_WH\). Let \(E_v(q,w)\) be the transverse flow of \(X_{\alpha c(v)\beta(q,\cdot)}\) from \(q=p_0\) to \(q\), based at the marked label \(w\). It is well defined on the whole closed disk, stationary near the side. Its first through-time label at time \(t\) is \(E_v(t,w)\). Across the connector keep the label \(E_v(p_1,w)\). On the rim run the same label family in reverse as \(E_v(k(t),w)\). Indeed at the rim entry this equals the connector label, and its derivative in \(t\) is the rim Hamiltonian field evaluated there by the chain rule. At the rim exit it equals \(E_v(p_0,w)=w\). In terms of the rim's own incoming label its map is \(E_v(k(t),\cdot)\circ E_v(p_1,\cdot)^{-1}\). These formulas compose the two true passage maps. Write \(P_v(t,w)\) for the entire smooth transverse label family. The graph characteristic is \(\partial_t+X_{H_v}\), with speed one, complete passage, and identity absolute exit for every \(v\). The internal exit of the first pulse is allowed to move.

On the whole collar set
\[
 \Phi_v(I,t,w)=
   \bigl(I+D_v(t,P_v(t,w)),\ t,\ P_v(t,w)\bigr).
\]
It is a smooth embedding onto its image, with \(t\) fixed, a transverse diffeomorphism on each time slice, and a translation in \(I\). Its derivatives include the full composition \(D_v(t,P_v(t,w))\). For \(\Psi_v(I,t,w)=(I,t,P_v(t,w))\), area preservation on each \(t\)-slice and its ODE give
\[
 \Psi_v^*\omega=\omega+dt\wedge d_w(H_v(t,P_v(t,w))) .
\]
Pulling back \(d_WH_v\wedge dt\) adds \(d_w(H_v(t,P_v(t,w)))\wedge dt\), which cancels the mixed term. It follows that \(\Phi_v^*d_x A_v=dI\wedge dt+\omega\) on the full two-sided collar. \(\Phi_v\) is the identity on the two outer time collars, near the whole transverse side and their corners, and on the stationary parameter end intervals because \(c=0\). Here the exact reversed time has only used the positive spare rim in the normalization column. No E59 inverse-slot time or width entered. [E75 absolute labels and gauge](RETURN_E75_DISPLACED_SWEEP_20261201.md#one-later-slot-family-and-the-complete-backward-sweep)

## Relative gauge, isotopy and flux

On the contractible reference collar product, \(\Phi_v^* A_v-\lambda=d_xG_v\) for a real smooth family \(G_v\), normalized to zero near the connected union of the outer time and transverse side collars where the difference vanishes. A reference basepoint in that union and integration of the closed form give joint smoothness. Let \(Z_v=(\partial_v\Phi_v)\circ\Phi_v^{-1}\) on the image collar. Differentiation of the primitive pullback gives
\[
 \iota_{Z_v}d_xA_v=-\partial_v A_v+d_x f_v,\qquad
 f_v=(\partial_v G_v)\circ\Phi_v^{-1}-A_v(Z_v).
\]
The sign follows by separating \(d_x(A_v(Z_v))\) in Cartan's formula. This is a relative Moser gauge, identically zero near the lateral collars and the stationary parameter ends. It equals the required gauge on the image of a smaller collar and can be cut off within the larger image collar using the transported reference \(I\)-coordinate. Strict radial clearance permits one common choice. Extend it by zero across the physical sides and outside the boxed column, so the usual zero-gauge field there is unchanged. The boxed boundary has a stationary margin, so the supported trajectories in this collar compare with the outside field through the literal overlap. Along the image collar, the actual forward transport is \(Z_v\), hence the backward motion from \(v=1\) is precisely the family \(\Phi_v\) there. The original \(A_v\) is retained everywhere. [E67 exact primitive convention](RETURN_E67_MOVING_CUT_20261201.md#inverse-pullback-and-the-literal-seam)

The displaced section \(I=I_0+D_v(t,W)\) is relatively isotopic to the flat section by replacing \(D_v\) by \(\theta D_v\), \(0\le\theta\le1\). The entire interpolation is inside the strict two-sided radial interval, and a cutoff of the normal velocity extends this to an ambient isotopy on its own smaller collar. The transverse labels used above are actual flow labels based at the original entry, and the relative full-collar comparison has identity on both outer time ends. Both original parameter endpoint primitives and the flat cut at those endpoints remain literal. All other held and exterior germs, including the later slot and both old curved face primitives, lie beyond the support. The construction chooses a transport of the original parameter path.

The original E70 flux \(\pi^2s^4\) on the fixed sphere remains exact. On the displaced column the trace is standard after the collar pullback and relative primitive correction. If one moves just this column on the whole sphere while keeping its rest flat, its flux becomes
\[
 \pi^2s^4+2\int D_v\,dt\wedge\omega
     =\pi^2s^4-2c(v)\int\beta\,dt\wedge\omega .
\]
Here \(F_v^2=2\,dI\wedge dt\wedge\omega\) in the column and the reversed schedule gives \(\int H_v\,dt\wedge\omega=0\). This sphere equals the physical cut at both parameter endpoints. Its intermediate whole-sphere flux generally differs from that of the fixed cut. The local comparison does not give an isoflux displaced graph across the unmeasured rest of the residual.

## Strict scheduling, optimal fraction and actual widths

Let \(b=\max_{t,W}\beta>0\), \(a(q)=\max_W\beta(q,W)\), and \(J=\int_{p_0}^{p_1}a(q)\,dq>0\), where \(J\) here denotes the time integral, distinct from the center and E70's flux integral. For a chosen decreasing schedule set \(L(k)=\max_t |k'(t)|a(k(t))\). The integral of that profile over the rim is \(J\), by the one-dimensional substitution along the reversed schedule. Thus \(L(k)>J/\ell\) for every schedule with stationary end collars. For any \(L_*>J/\ell\), choose a smooth positive majorant \(m(q)>a(q)\) with \(\int_{p_0}^{p_1}m<\ell L_*\). The maximum \(a\) is continuous, so uniform smoothing with small positive slack suffices. Define \(Q(q)=\int_{p_0}^q m\) and choose a smooth nondecreasing rim ramp \(\rho\) from zero to one, stationary on its end collars, with \(Q(p_1)\|\rho'\|_\infty<L_*\). An almost uniform slope with thin smoothed collars gives this ramp. Set \(k(t)=Q^{-1}(Q(p_1)(1-\rho(t)))\). Then
\[
 |k'(t)|a(k(t))=
 Q(p_1)\rho'(t)\frac{a(k(t))}{m(k(t))}<L_* .
\]
This proves that \(J/\ell\) is the infimum, with the strict scheduling loss stated above.

Both signed displacements have sign \(-c(v)\) on their supports, since \(\beta\ge0\) and \(k'\le0\). Let \(c_+=\max_v[c(v)]_+\) and \(c_-=\max_v[-c(v)]_+\). For a fixed \(\alpha,k\) put \(M_{\alpha,k}=\max\{(1-\alpha)b,\alpha L(k)\}\). The strict common width test is
\[
                c_+ M_{\alpha,k}<d_-,\qquad
                c_- M_{\alpha,k}<d_+ .
\]
These are the actual inward and outward maxima on the section over every parameter. For the full reference collar, take positive inner and outer half-widths smaller than the two respective left-over margins. Then the same \(D_v\) fits throughout that collar as required. If one amplitude sign is absent, that margin spends no graph width.

For fixed \(L=L(k)\), the shared optimal fraction is \(\alpha=b/(b+L)\), obtained by equalizing the two loads. The resulting maximum per \(|c|\) is \(bL/(b+L)\). As \(L\) approaches its infimum, the fractions tend to \(b\ell/(b\ell+J)\) and the infimum of the maximum is \(M_{\inf}=bJ/(b\ell+J)\). Consequently the existence test within this class is exactly \(c_+M_{\inf}<d_-\) and \(c_-M_{\inf}<d_+\). Strictness lets one spend a little time on the physical collars and retain a positive common radial collar. A sign with nonzero amplitude at equality gives insufficient width. If \(c\equiv0\), there is no displacement and the local comparison is already literal.

For comparison the actual zero-gauge motion on the original column keeps its own \(t,W\) fixed and has \(I(v)=I(1)-c(v)\beta(t,W)\), so its signed costs are \(c_+b,c_-b\). The choice \(\alpha=0\) recovers that motion. The optimized infimum multiplies the two costs by \(J/(b\ell+J)<1\). This claim uses the true spare time of the *same* normalization column. It involves no amplitude bound inferred from the positive square. The coefficients of \(c(v)\) are determined by E70's prenormalization flux via \(c(v)=(\pi^2s^4-H_v^{\rm pre}(s))/(2\int\beta\,dt\wedge\omega)\), with vanishing stationary end germs, but the two extrema and their comparison with actual \(b,J,\ell,d_\pm\) have not been measured for the chosen path. The other residual is untouched by this local calculation. E40 and E41 retain the [sole register's full-data gates](../REGISTER.md). [E83 zero-gauge column](RETURN_E83_STATIONARY_COLUMNS_20261201.md#the-actual-normalization-column-and-the-angular-mark)
