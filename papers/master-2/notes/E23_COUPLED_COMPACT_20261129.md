# SP4-M2-E23 · Regular compact residual of the coupled trial

29 November 2026, for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet on working base `7088ed5`. The request specifies GPT-6.2 Sol at ultra, and the serving settings are unavailable. This derivation uses the smooth, oriented Riemannian B04 specimen, the original chiral input \(u_1\), and the frozen coupled trial. The original sources are the 05 attaching maps, the 07 cap and band tensors, and the POLE signed atlas. [Frozen request](../research-progress/handoffs/REQUEST_M2_COUPLED_JOIN_20261129.md) · [05 attaching maps](../../investigations-2/05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications) · [07 original metric](../../investigations-1/07_positive_subcritical_entry/notes/MARKED_CONNECTION_ASSEMBLY.md#one-whole-smooth-trial) · [POLE atlas](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams)

The squared \(L^2\) anti-self-dual residual outside the pole region \(r\ge16\) is \(<2\cdot10^{18}\). This conservative bound sums \(64{,}000\) for the retained product face, \(5\cdot10^7\) for the first field transition, and \(1.5\cdot10^{18}\) for the second field transition. The caps, the rest of their unchanged germs, the other exterior faces and the corner rounding have zero residual here. The pole blend and corrected tail have their own integrals.

## Scope and joining

Use \(g\) for the original smooth metric and \(h\) for the A1 conformal representative. In dimension four the Hodge star on two-forms is unchanged by conformal rescaling, and \(|\omega|_h^2dV_h=|\omega|_g^2dV_g\) for every two-form. Thus this packet estimates \(\int |P_g^-dA|_g^2dV_g\), with the physical orientation. [B04 conformal representative](../../investigations-2/01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) · [B08 residual](B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md)

Write \(a=|q|\), \(v=1-\cos\phi\), \(D=a^2+2v\), \(K=X\,dY-Y\,dX-N_1\,dN_2+N_2\,dN_1\), and \(\chi(a)=1-S(8a-1)\). The form \(B=\chi K/(2\sqrt2D^2)\) is smooth at \(q=0\) off the marked pole because \(\chi=1\) near that axis and \(K\) uses smooth coordinate functions. Its support stays in \(a\le1/4\), whose planar distance to each hole rim is at least \(1/2\) and whose distance to the outer rim is at least \(15/4\). The rounding occurs within the prescribed \(1/64\) neighborhood of the old corners, so extension by zero to the rest of the exterior is smooth. Both original attaching bands avoid the pole region because their physical colatitudes are at least \(\pi/3-5/64>1/4\). [05 rounding and clearance](../../investigations-2/05_certificates/notes/E06_PRESENTATION_HANDLES.md)

The normalized integrand defining \(S\) is smooth and flat at its two endpoints. Its maximum before normalization is \(e^{-4}\), and its integral on \([1/4,3/4]\) is at least \(e^{-16/3}/2\). Hence \(0\le S'\le2e^{4/3}<8\) and \(|\chi'|<64\). The strict numerical bound uses \(\log 2>2/3\), obtained by comparing \(\log x\) with \(2(x-1)/(x+1)\) for \(x>1\).

The first field transition uses \(S(16s-2)\), so \(A=0\) across the whole original convex metric band and through \(s=1/8\). At \(s=3/16\) it agrees to all orders with \(B\). The second transition uses \(S(16s-1)\) to join \(C\) to the original \(\widetilde B=\Phi_2^*B\) in signed coordinates. The Cayley map extends smoothly through this strip and past \(s=1/8\) by its original formulas, and is smooth at the disk center since \(w=(U+iV)\tanh(\tau/2)/\tau\) in disk Cartesian coordinates with \(\tau=\sqrt{U^2+V^2}\). Thus \(C=F^*(\tfrac12\iota_Z\gamma)\) agrees smoothly across its two-sided seam, and the flat endpoint jets of \(S\) join the transitioned form to each native field. The pole interpolation uses disjoint support for its transition weights and the same flat-jet argument at \(r=16,32\). [POLE conformal cap](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_CAP_TRACE.md) · [Corrected first-column primitive](B08_FIRST_COLUMN_TAIL_20261129.md)

On the second signed strip, choose the marked longitude \(\theta=2\pi t=0\) and the fibre point \(n=e_3\). The exact slot endpoint has \(c_2(0)=c_2'(0)=0\), and the two planar coordinates of \(n\) vanish, so \(q=0\) and \(\phi=2\pi/3+\epsilon(1+s)\). In the tangent space of any such fixed-\(s\) slice,
\[
 \widetilde B(\partial_\theta)=-\frac{\sin^2\phi}{2\sqrt2D^2},\qquad
 \widetilde B(\partial_{n_2})=0,\qquad
 C(\partial_\theta)=0,\qquad
 C(\partial_{n_2})=-\frac{b^2}{2\sqrt2}.
\]
Here \(\partial_{n_i}\) denotes the tangent direction \(e_i\) of the unit fibre at \(e_3\). Both forms are nonzero and linearly independent there. Their exterior derivatives also have nonzero tangential traces. In particular, \(d\widetilde B(\partial_{n_1},\partial_{n_2})=\epsilon^2(1+s)^2/(\sqrt2D^2)\), and \(dC(\partial_\theta,\partial_{n_1})=b\partial_\theta\xi/\sqrt2\ne0\) with \(\partial_\theta\xi=-2\tanh(\tau/2)/(1-\tanh(\tau/2))^2\) at \(\theta=0\). In the interior \(1/16<s<1/8\) both coefficients are strictly positive. This calculation checks the actual incoming trial form in the prescribed overlap. The true pole field also has a nonzero tangential boundary field in the integrated sense of the established Stokes and unique continuation argument. A pointwise signed lower bound for that field is a separate test. [Attaching maps and slot table](../../investigations-2/05_certificates/notes/E06_PRESENTATION_HANDLES.md#fourteen-strands-in-the-attaching-boundary) · [Exact A1 trace Gram](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_TRACE_GRAM.md)

## Product face outside the pole blend

On the product metric use the positive orthonormal coframe \(e=(da,a\,d\alpha,d\phi,\sin\phi\,d\theta)\), where \(\alpha\) is the planar polar angle. Calculations extend at the polar axes by smoothness. Put \(f=\sin\phi\). Then \(K=ae^2-fe^4\), \(dK=2e^{12}-2\cos\phi\,e^{34}\), and \(dD=2(ae^1+fe^3)\). With \(e^{ij}=e^i\wedge e^j\), the coefficients of \(P^-_{g_0}dB\) in the unit forms \((e^{12}-e^{34})/\sqrt2,(e^{14}-e^{23})/\sqrt2\) are
\[
 \left(-\frac{\chi v a^2}{2D^3},0\right)
       +\frac{\chi'}{4D^2}(a,-f).
\]
The third anti-self-dual coefficient vanishes. In the term with fixed \(\chi\), the two mixed coefficients of \(dB\) coincide, and \(a^2+f^2=D-v^2\) gives the displayed diagonal coefficient. The fixed-\(\chi\) residual has norm at most \(1/(16D)\) because \(v a^2\le D^2/8\), and the derivative residual has norm at most \(16D^{-3/2}\).

Set \(\sigma=2\sin(\phi/2)\), so \(D=a^2+\sigma^2\) and \(\sin\phi\,d\phi=\sigma\,d\sigma\). The product volume with the two angles integrated is \(4\pi^2 a\sigma\,da\,d\sigma\). On this regular domain \(a^2+\phi^2\ge1/256\) because its complementary small ball is precisely the marked \(r>16\) region. The concavity of sine gives \(\sigma\ge2\phi/\pi\). In the support of \(B\) this implies \(1/32<\sqrt D<3\). Passing to first-quadrant polar coordinates in \((a,\sigma)\), the squared fixed-\(\chi\) residual is at most
\[
 \frac{\pi^2}{128}\log(96)<1 .
\]
The derivative term lies in \(1/8\le a\le1/4\). Extending the \(\sigma\) integral to infinity, its squared norm is bounded by
\[
 4\pi^2\,256\int_{1/8}^{1/4} a\,da\int_0^\infty
      \frac{\sigma\,d\sigma}{(a^2+\sigma^2)^3}
 =6144\pi^2 .
\]
The \(L^2\) triangle inequality bounds the squared product-face contribution by \((1+80\pi)^2<64{,}000\). The integral can include all of the regular product support as an upper bound for the portion where \(A=B\). [B04 marked normal chart](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#4-marked-chart-and-compact-cover)

## Metric and coordinate constants on the bands

Use \(z=\rho n\), \(\rho=1+s\), \(\epsilon=1/16\), and the angle \(\theta=2\pi t\). Treat \(c=c_i(\theta/(2\pi))\) as a function of \(\theta\), and set \(V=(\partial_\theta c,0)\in\mathbb R^3\). The Cartesian transverse reference is \(k_z=d\theta^2+|dz|^2\), and the cylindrical reference is \(k=ds^2+d\theta^2+g_{S^2}\). For the metric step \(H=j(u)/(j(u)+j(1-u))\),
\[
 H'=(u^{-2}+(1-u)^{-2})H(1-H)\le8.
\]
On \([1/4,3/4]\) use \(H(1-H)\le1/4\). For \(u\le1/4\) put \(x=1/u\ge4\). The derivative is at most \((x^2+16/9)e^{4/3-x}\), decreasing for \(x\ge4\) and less than 8 at \(4\). Reflection treats the other endpoint. The seven slots now give \(|V|\le56\) because the planar path has speed \(2\pi\) in its unit-period argument. On both strips through \(s=3/16\), \(1\le\rho<5/4\) and \(\sin\phi\ge\sqrt3/2-5/64>3/4\). [Sources of the step, speed and latitude](../../investigations-2/05_certificates/notes/E06_PRESENTATION_HANDLES.md#fourteen-strands-in-the-attaching-boundary)

The exterior background is \(g_0=|\epsilon\,dz+Vd\theta|^2+\sin^2\phi\,d\theta^2\). Its transverse part includes \(d\phi^2\) as the third Cartesian component. Directly \(g_0\le6400 k_z\) and \(g_0\le6400 k\), by the inequality \(|x+y|^2\le2|x|^2+2|y|^2\), the speed bound and \(|dz|^2=ds^2+\rho^2 g_{S^2}\). In either actual metric band let \(\beta=H(16s-1)\), \(\alpha=1-\beta\), and write the cap collar tensor as \(g_*=P(dz,dz)+\sinh^2(1\mp s)d\theta^2\), with \(P\) having the radial eigenvalue one and two tangential eigenvalues \(\rho^{-2}\). Then \(g=\alpha g_*+\beta g_0\) has a squared completion
\[
 g=M(dz+R\,d\theta,dz+R\,d\theta)+Jd\theta^2,
 \quad M=\alpha P+\beta\epsilon^2 I,\quad R=M^{-1}\beta\epsilon V,
\]
\[
 J=\alpha\sinh^2(1\mp s)+\beta\sin^2\phi+
          \beta|V|^2-\beta^2\epsilon^2\,V^{\mathsf T}M^{-1}V.
\]
Here \(\epsilon^2 I\le M\le I\), \(|R|\le896\), and \(J\ge9/16\). The last bound follows by \(M\ge\beta\epsilon^2 I\), which makes the combined two terms involving \(|V|^2\) nonnegative, and by \(\sinh(1\mp s)>3/4\) in the original band. Thus \(|d\theta|_g\le4/3\), and the vector-coordinate bound is \(|dz(X)|\le(16+896\cdot4/3)|X|_g<1211|X|_g\). In particular \( (2\cdot10^6)^{-1} k\le g\le6400 k\). The completed determinant relative to \(k_z\) gives \(\sqrt{\det M\,J}\le\sqrt{g_{\theta\theta}}\le\sqrt{3137}<57\), since \(\sinh(1\mp s)\le\sinh(9/8)<2\). Thus the \(g\)-volume of either whole convex strip \(1/16\le s\le1/8\) is at most \(57\cdot25\pi^2/32\), using \(d^3z=\rho^2ds\,dA_n\), period \(2\pi\) and area \(4\pi\). [Original tensor interpolation](../../investigations-1/07_positive_subcritical_entry/notes/MARKED_CONNECTION_ASSEMBLY.md#one-whole-smooth-trial)

For a two-form \(L=L_z+d\theta\wedge L_1\) in the Cartesian transverse reference, the completion changes the \(d\theta\) coefficient by a contraction of \(L_z\) with \(R\). A purely spatial two-form costs a factor at most \(\epsilon^{-2}=256\), and a spatial one-form in the \(d\theta\) component costs at most \((4/3)\epsilon^{-1}=64/3\). The inequality \(|\iota_R L_z|\le |R||L_z|\) therefore gives
\[
 |L|_g\le[256+(64/3)(1+896)]|L|_{k_z}<20{,}000|L|_{k_z}.
\]

## Field transitions and cap

For the incoming field, \(|K|_{g_0}\le\sqrt D\), \(|dD|_{g_0}\le2\sqrt D\), and \(|dK|_{g_0}\le2\sqrt2\). It follows that
\[
 |B|_{g_0}\le\frac{1}{2\sqrt2D^{3/2}},\qquad
 |dB|_{g_0}\le\frac{1+\sqrt2}{D^2}+\frac{64}{2\sqrt2D^{3/2}}.
\]
On the first strip \(\cos\phi\le1/2+5/64<3/5\) gives \(D\ge4/5\), so \(|B|_{g_0}<1\) and \(|dB|_{g_0}<40\). In \(1/8\le s\le3/16\) the actual metric is \(g_0\). From the background formula, \(|ds|_{g_0}<1211\), either by direct inversion or the completed square with \(\beta=1\). The exact triangular density is \(\epsilon^3\sin\phi\,\rho^2ds\,d\theta\,dA_n\). Thus \(\operatorname{Vol}_{g_0}\le25\pi^2/131072\) there. Since the field step has derivative \(<128\), the bound on \(|dA|_{g_0}\) in the first field transition is \(40+128\cdot1211<160{,}000\). Orthogonal projection is norm-decreasing, so its squared contribution is \(<5\cdot10^7\).

On and inside the second germ through \(s=1/16\), \(F^*g_{\mathrm E}=b^2g_*\) with positive orientation, so \(dC=F^*\gamma\) is self-dual and contributes zero residual. In its continuation to \(s=1/8\), \(g_*\) is the product comparator for the convex band. The Cayley formulas give \(b,|Z|\le e^{1+s}<4\). For the constant unit form in the request, \(|\iota_Z\gamma|_{\mathrm E}=|Z|/\sqrt2\), hence \(|C|_{g_*}<6\) and \(|dC|_{g_*}<16\). Here \(g_*\le4 k_z\), so \(|C|_{k_z}<12\) and \(|dC|_{k_z}<64\). [Oriented Cayley product chart](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_CAP_TRACE.md)

On the second strip \(\cos\phi\le-1/2+5/64<-2/5\) and \(D\ge14/5>2\), giving \(|\widetilde B|_{g_0}<1/8\) and \(|d\widetilde B|_{g_0}<9\). Since \(g_*\ge k\) here and \(g_0\le6400k\), we have \(g\ge g_0/6400\). Thus \(|d\widetilde B|_g<57{,}600\). Also \(g_0\le6400 k_z\) gives \(|\widetilde B|_{k_z}<10\). With \(W=S(16s-1)\),
\[
 dA=(1-W)dC+Wd\widetilde B+W' ds\wedge(\widetilde B-C).
\]
Here \(|ds|_{k_z}=1\). Applying the completed-square two-form estimate to the first and last terms gives
\[
 |dA|_g <20{,}000\cdot64+57{,}600+128\cdot20{,}000\cdot22
         <58\cdot10^6 .
\]
The squared residual of this strip is consequently \(<(58\cdot10^6)^2\cdot57\cdot25\pi^2/32<1.5\cdot10^{18}\) using \(\pi^2<10\). The three squared integrals add over the disjoint interiors of the pieces. The bound uses a projection-free estimate in the two field transitions, and the exact projected formula on the product face. It is an upper enclosure for this one trial on the regular compact part.
