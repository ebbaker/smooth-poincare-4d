# E02h · The cost of retaining the marked \(P_9\) cap

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E execution at checkout `4181028aab6d`. Issue revision 1, blob `8dce1a2e0934`. The issue lists gpt-6.2-sol/ultra for the bounded readers. Independently observed serving model and effort are unavailable. Shared input blobs are `5dfd73a4f89c` (E28 freeze), `86cafc1b51f9` (geometry), `a725d405174c` (curvature enclosures), and `7c21843b30ed` (flat-ball Green trial). [Issue](16_ISSUE_E02_WEIGHTS_AND_P9_CAP.md) · [E28 freeze](../../../../master-3/research-progress/handoffs/07_ISSUE_E28_MATCHED_P9.md) · [E28 geometry](../../../../master-3/research-progress/handoffs/08_E28_P9_GEOMETRY.md) · [E28 curvature](../../../../master-3/research-progress/handoffs/09_E28_P9_CURVATURE.md)

Let \(g_0\) be the original smooth oriented E28 metric on the selected spin closing \(M\) of \(P_9\), and \(U=D^2\times S^2\) its marked cap. The prescribed disk rescaling gives a smooth positive-scalar-curvature metric \(g_*\) on \(M\). With \(e\) the integral of the squared Hilbert–Schmidt norm of the curvature endomorphism \(W^+\) of \(\Lambda^+\), the strict comparison is
\[
 e(g_0;U)-e(g_*;M)>\frac{7\cdot10^7}{a^2}>8\pi^2.
\]
Every smooth metric on \(M\) containing an oriented conformal image of \((U,g_0|_U)\) has trace-free Ricci cost above the unrestricted limiting cost by a fixed positive margin, for every exterior. The calculation uses the original attached cap and spin structure on this one closing.

## Smooth join and the original spin marking

Write \(b_0=10^6\), \(D=b_0/\pi\), and \(d_D=ds^2+F(s)^2d\theta^2\), with \(\theta=2\pi t\) and \(F(s)=D\int_0^{s/D}(1-\Theta(u))\,du\) from E28. The even convolution of the ramp gives \(0\le\Theta'\le2\), \(\Theta=0\) through \(1/8\), \(\Theta=1\) from \(7/8\), and \(\Theta(1-u)=1-\Theta(u)\). Hence \(F=s\) through \(D/8\) and \(F=D/2=b_0/(2\pi)\) from \(7D/8\). The frozen competitor is
\[
 g_*|_U=d_*+a^2g_{S^2},\qquad d_*=e^{-2h}d_D,\qquad
 h(s)=1-\Theta(8s/D),\qquad g_*|_{M\setminus U}=g_0 .
\]
Here \(h=1\) through \(D/64\) and \(h=0\) from \(7D/64\). The disk tensor is a constant multiple of the smooth Euclidean tensor near the centre. Near the boundary the full tensor has the original product germ, including the outward proper-length coordinate and the circle radius \(D/2\).

On the host cover let \(\alpha=\pi/6\), \(p(t)=p_0e^{j\alpha t}\), \(A(t)=e^{-j\pi t/2}\), and \(JQ=\omega Q j^{-1}\). The identity \((1-nj)j=n(1-nj)\) gives \(\omega p_0=p_0e^{j\pi/3}\), so \(Jp(t+1)=p(t)\). In the moving fibre coordinates \(Q=p(t)A(t)yA(t)^{-1}\), the return acts on left-trivialized vertical vectors by \(\operatorname{Ad}_j\); it cancels the change from \(A(t+1)=A(t)j^{-1}\). The normal frame obtained by projecting the ordered vertical frame \(U_e=p(t)\operatorname{Ad}_{A(t)}e\), \(e=i,j,k\), is \((U_i,N,U_k)\), where
\[
 c=\frac{\alpha}{\sqrt{b_0^2+\alpha^2}},\qquad
 d=\frac{b_0}{\sqrt{b_0^2+\alpha^2}},\qquad
 N=-c\,\partial_{b_0t}+d\,p(t)j .
\]
Indeed the \(j\)-vector projects to \(dN\), with \(d>0\). The fibre-to-Fermi isotopy on normal vectors \(z=z_jj+z_\perp\) has base coordinate \(b_0t-\lambda c z_j\) and spherical argument
\[
 p(t)\exp\!\left(\operatorname{Ad}_{A(t)}
       \big((1-\lambda+\lambda d)z_jj+z_\perp\big)\right),
       \qquad 0\le\lambda\le1 .
\]
These are the E28 embedded tubular coordinates inside the retained band. At a common lift of a target, possible \(t\)'s lie within \(R/b_0\) of its base label, with \(R=1/32\). The equation for \(t\) adds \(b_0(t-t_0)\) to a nonnegative multiple of the \(t\)-derivative of squared spherical distance to the target. This sum is strictly increasing where that distance is below \(\pi/2\), which holds throughout the candidate interval. Different fibre deck translates cannot meet since their equal-time centre separation is at least \(\pi/18>2R(1+\alpha/b_0)\). The framed identification is consequently the original attachment \((e^{2\pi it},v)\leftrightarrow(t,v)\) with \(y=\exp(\rho v)\). The cap orientation \(-ds\wedge d\theta\wedge dA_{S^2}\) extends the base-first host orientation. [Original framed coordinates and relative isotopy](../../../../master-3/research-progress/handoffs/08_E28_P9_GEOMETRY.md#embeddedness-and-the-exact-attaching-chart) · [GTA selected frame](../../../05_group_trisections_and_andrews_curtis/reviews/01_B04_BEARING_AND_P9.md)

For a spin sign check, use the left-trivialized oriented product frame on the cover and the \(\operatorname{Spin}(3)\) lift of its vertical rotations. The frame rotation \(\operatorname{Ad}_{A(t)}\) lifts to \(A(t)\). The constant rotation in the time/\(j\) plane taking the time and \(j\) vectors to the tangent and \(N\) commutes with the lift of \(\operatorname{Ad}_j\). In the convention that \(J\) returns the \(t+1\) slice to the \(t\) slice, the lift \(+j\) gives \(jA(1)=1\) on the framed longitude, whereas \(-j\) gives \(-1\). The extending restriction is the second sign: the polar frame along a fixed-sphere-point disk boundary makes one full turn relative to its Cartesian frame and lifts with endpoint sign \(-1\). The same oriented attaching map thus pairs the same bounding spin restriction with the cap. On the closed carrier the section relation kills the fundamental group and surgery gives Euler characteristic two, so \(\chi(M)=2,\ \tau(M)=0\) and \(H^1(M;\mathbb Z/2)=0\). The spin lift of the positive frame map \(e^h\mathrm{Id}_{TD^2}\oplus\mathrm{Id}_{TS^2}\), continued along \(e^{\lambda h}\) from the identity, compares \(g_0\) to \(g_*\) and is the identity in the product collar and retained band. [Section relation](../../../../master-3/research-progress/handoffs/RETURN_E08.md#the-marked-group-and-section-surgery) · [Spin extension for a framed circle](../../../../master-3/manuscript/homotopy_four_spheres_by_cases.tex#L310)

## Curvature and energy comparison

Let \(K=-F''/F\ge0\) be the original disk Gauss curvature. With \(\Delta=\operatorname{div}\nabla\) the two-dimensional conformal law gives
\[
 K_*=e^{2h}(K+\Delta_{d_D}h),\qquad
 dA_*=e^{-2h}dA_D,\qquad
 \Delta_{d_D}h=h''+(F'/F)h' .
\]
The support of \(dh\) lies in \([D/64,7D/64]\), inside the flat \(F=s\) region. The ramp bound is \(|\Theta''|\le32\): \(\Theta''\) is twice the difference of two disjoint translates of the radius-\(1/8\) mollifier, whose maximum is at most \(16\) by the normalized bump estimate. Thus \(|h'|\le16/D,\ |h''|\le2048/D^2\), and \(|\Delta_{d_D}h|\le3072/D^2\). Since \(\exp(2)<9\) and \(D>250000\), \(K_*\ge-9\cdot3072/D^2>-1\). On the cap \(R_{g_*}=2(K_*+a^{-2})>1\) because \(0<a\le\operatorname{sech}6<1/100\). The unchanged regions have positive scalar curvature by the E28 enclosures. This proves \(Y([g_*])>0\) by the compact Sobolev inequality and the positive scalar lower bound. [E28 scalar and mollifier bounds](../../../../master-3/research-progress/handoffs/09_E28_P9_CURVATURE.md)

For either disk metric the product has complementary sectional curvature sums \(K_D+a^{-2},0,0\), where \(K_D\) is its disk Gauss curvature. The self-dual curvature compression has half these sums as eigenvalues. Subtracting the scalar mean yields the Weyl eigenvalues \((K_D+a^{-2})(1/3,-1/6,-1/6)\). In particular the squared density is \((K_D+a^{-2})^2/6\) for the chosen orientation. For disk area \(A\) and disk curvature-square \(B=\int K_D^2\,dA\), the cap energy is
\[
 e(\mathrm{cap})=\frac{2\pi}{3}\big(a^2 B+4\pi+A/a^2\big).
\]
Both disks have total Gauss curvature \(2\pi\) by their common geodesic boundary germ. The conformal formula gives the same equality directly since the Laplacian term integrates to zero. The cross term is therefore identical. The curvature-square difference is exactly
\[
 B_*-B_0=\int_{D^2}e^{2h}(\Delta_{d_D}h)^2\,dA_D
 \ \le\ 9(3072/D^2)^2\pi D^2<1,
\]
using the disjoint curvature and transition supports and bounding the flat transition area by \(\pi D^2\). The area drop from the flat core alone gives
\[
 A_0-A_*\ \ge\ \pi(D/64)^2(1-e^{-2}),\qquad
 \frac{2\pi}{3a^2}(A_0-A_*)>
 \frac{b_0^2}{12288a^2}>\frac{8\cdot10^7}{a^2}.
\]
The disk curvature-square term in \(e\) rises by less than \(3a^2\). The change in \(e\) therefore comes from the area term, with both curvature transition costs accounted for.

For the whole competitor, charge the original shift shell by \(10^4\) and the locally conformally flat host by zero. The neck bound follows by writing \(w=e^v\), \(d\ell=w\,dx\), \(w_\ell=\tanh q\). Its sphere and radial curvatures are \(w^{-2}\operatorname{sech}^2q\) and \(-q'w^{-2}\operatorname{sech}^2q\), and its three circle curvatures vanish. Thus
\[
 e(\mathrm{neck})=\frac{2\pi b_0}{3}\int_{-41}^{-6}
       \frac{(1+q')^2\operatorname{sech}^4q}{w}\,dx
 \ \le\ \frac{875\pi b_0}{24a}
 <\frac{1.5\cdot10^8}{a}<\frac{1.5\cdot10^6}{a^2},
\]
using \(w\ge a\) and \(-1\le q'\le1/4\). The shell bound used here is the E28 estimate for the frozen unchanged shell. In particular \(10^4+3a^2<(10^4+3)/a^2\). Subtracting all three charges from the cap area saving establishes \(e(g_0;U)-e(g_*;M)>7\cdot10^7/a^2>8\pi^2\). [Unchanged shell enclosure](../../../../master-3/research-progress/handoffs/09_E28_P9_CURVATURE.md#retained-product-and-the-shift)

## Consequence for unrestricted normalized near-minimizers

Use smooth volume-\(V=8\pi^2/3\) metrics and smooth untwisted positive half-spinors of \(L^2\) norm one, with \(F=\|P\psi\|_2^2/2\) and \(C=\|\mathrm{Ric}^{\circ}\|_2^2\). Constant volume normalization preserves \(e\), \(C\) and the conformal retention condition. On the closed smooth carrier, the signature formula gives equality of the two chiral Weyl integrals, and Chern–Gauss–Bonnet gives
\[
 C(g)=4e(g;M)+\frac1{12}\int_M R_g^2\,dV_g-32\pi^2 .
\]
The operator Weyl square is one quarter of the full four-index square. [Chang–Gursky–Yang (2003), (0.4) and Remark 2, p. 107](https://www.numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3) · [Atiyah–LeBrun, (2.2) with smooth angle \(2\pi\)](https://arxiv.org/pdf/1203.6389#page=4)

To apply the flat-ball Green trial, take a point in the retained host, where \(g_*\) is locally conformal to the Euclidean metric by \((\tau,Q)\mapsto e^\tau Q\). A smooth positive conformal multiplier supported as a change near that point flattens a smaller coordinate ball and preserves the positive Yamabe class and \(e(g_*;M)\). On this smooth representative the positive conformal Green function \(G\) has leading term \(\rho^{-2}\). The E02e factors \(u_t=tG/(1+t^2G)\), normalized to volume \(V\) and equipped with the cutoff positive spinors, have \(F_t\to0\) and \(\int R_{g_t}^2\to384\pi^2\). All pairs are on the original spin carrier. Consequently \(m(M)\le4e(g_*;M)\), where \(m(M)=\lim_{s\downarrow0}\inf_{F\le s}C\). [Lee–Parker, §6, Lemma 6.1 and (6.1)](https://users.math.msu.edu/users/parker/YamabeProblem.pdf#page=27) · [E02e normalized flat-ball proof](14_RETURN_E02_GREEN.md)

Suppose \(g\) has an orientation-preserving marked embedding \(\iota:U\to M\) with \(\iota^*g=u^2g_0|_U\) for a smooth positive \(u\). The oriented Weyl-square density is conformally invariant, so \(e(g;M)\ge e(g_0;U)\). The closed cost identity implies the uniform estimate
\[
 C(g)-m(M)\ \ge\ 4\big(e(g_0;U)-e(g_*;M)\big)-32\pi^2>0 .
\]
This estimate also suffices if retention holds on a subsequence. For \(I_\varepsilon=\inf(F+\varepsilon C)\), unrestricted \(o(\varepsilon_j)\)-near-minimizers with \(\varepsilon_j\downarrow0\) must have \(C_j\to m(M)\) by the NMS slope theorem, so such a subsequence is excluded regardless of its exterior metrics. The test concerns retention of the specified regional conformal metric on the selected closing. [NMS unrestricted slope and near-minimizers](../../manuscript/selection.tex#L1)
