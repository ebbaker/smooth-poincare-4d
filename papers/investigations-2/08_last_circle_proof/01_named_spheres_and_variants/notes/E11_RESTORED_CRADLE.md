# NSV-E11 · Restoring the marked cradle and minimizing the cap residual

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The fixed E11 request and longitude addendum designate GPT-6.2 Sol/ultra for dispatch. Exact serving variant and effort are unavailable. Base fe5ddadc280501b96af2b4d930a818c9c1528fdf. Working derivation on the native oriented Riemannian minus sphere with the original marked first coefficient \(u_1\), pending independent reconstruction. [Fixed packet](../research-progress/handoffs/REQUEST_E11_E12_RESTORED_CRADLE_20261129.md) · [Longitude addendum](../research-progress/handoffs/REQUEST_E11_E12_LONGITUDE_20261129.md) · [E06 framed attachment](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [E07 metric and atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

For each mark \(s=1/8,3/16\) individually, restoring only the second cradle produces a smooth background with an exact self-dual \(u_1\)-pole field and strictly positive restored flux \(\mathcal F_s\). The field is self-dual on the whole retained exterior, including the original first cap. With a fixed marked tangential primitive \(\alpha\), the infimum of the squared global ASD residual of the original-cap trials is \((D_U(\alpha)-\mathcal F_s)/2\). The primitive of the restored field has one longitude period that can vary at fixed residue and metric. Minimizing over it replaces \(D_U(\alpha)\) by an explicit quadratic minimum. The resulting strict ratio test determines feasibility of the preliminary B08 flux inequality. Its value and the actual signed moments on this specimen remain to be evaluated.

## Closed background and its orientation

Let \(U=U_s\) be the actual second cap with its collar through \(s\), \(T=T_s\) its marked outer boundary, and \(Z=M\setminus\operatorname{int} U\) the retained closure. Use \(W=W_s=\Phi_2(S^1\times\overline B^3_{1+s})\) on the old sphere face, with \(Y=Z\cup_T W\) restored by \((t,n)\mapsto\Phi_2(t,(1+s)n)\). The two filling topologies are \(U\cong D^2\times S^2\) and \(W\cong S^1\times D^3\). The cap disk has angle \(t\bmod 1\), positive radial coordinate, and outward-oriented factor \(S^2\). In E06, \(\vartheta=2\pi t\) and the three transverse coordinates have the fixed scale \(1/16\). The positive product volume pulls back with sign \(-dt\wedge d^3w\). With \(w=(1+s)n\), this gives positive \(ds\wedge dt\wedge dA_n\). Thus the mark matches the two outward orientations \(dt\wedge dA_n\) of \(U,W\). The exterior \(Z\) induces the opposite orientation.

Equip \(Y\) with the smooth compact metric \(g_Y\) equal to the original unblown \(g\) on \(Z\) and to the product \(g_0\) on all of \(W\). The B04 tensor blend is flat-ended and equals \(g_0\) through and beyond the outer endpoint \(s=1/8\) on the retained side. At \(s=3/16\) the original metric is already product across an open band. The collars on the two sides of \(Y\) use the same coordinate expression for \(g_0\), so the gluing is smooth at both choices. The first cap and its original connection metric belong to \(Z\). Apply the original positive conformal blow-up factor on \(Z\setminus p\) and extend it as one onto \(W\), obtaining \(h_Y\) on \(Y\setminus p\). Then \(h_Y=h\) on \(Z\setminus p\) and \(h_Y=g_0\) on \(W\). All chiral operations for the compact solve can use \(g_Y\) by invariance of the star on two-forms. The cap energy on \(U\) still uses the actual \(h\), including its native band. [Original metric and pole](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) · [Two marked fluxes](../../../../master-2/notes/E28_NORTH_BLEND_CRADLE_FLUX_20261129.md)

Take cohomology over \(\mathbb R\). The collars give the usual Mayer–Vietoris sequences. Since \(H^j(M)=0\) for \(1\le j\le3\) and \(H^1(U)=0\), the restriction \(H^1(Z)\to H^1(T)\) is an isomorphism, and \(H^2(Z)\oplus H^2(U)\to H^2(T)\) is an isomorphism. The \(S^2\)-factor restriction \(H^2(U)\to H^2(T)\) is an isomorphism by the marked product collar. Hence \(H^2(Z)=0\). The restriction \(H^1(W)\to H^1(T)\) is also an isomorphism, induced by projection to the common marked \(S^1\). Since \(H^2(W)=0\), Mayer–Vietoris on \(Y\) gives \(H^2(Y)=0\). The pieces and their boundary are connected. In particular \(Z\) is the connected exterior of a codimension-two belt neighborhood. The degree-zero difference map is surjective, so \(H^1(Y)\) identifies with the pairs of degree-one classes on \(Z,W\) whose restrictions agree. Both restrictions are isomorphisms, giving

\[
 H^1(Y)\ \xrightarrow{\ \simeq\ }\ H^1(T)\simeq\mathbb R.
\tag{1}
\]

The same Mayer–Vietoris calculation holds for a smooth oriented integral homology four-sphere and a framed \(S^2\) belt with this marked product neighborhood. The analytic comparison extends when the compatible exterior metric, same-residue local pole primitive and vanishing far-cutoff error are available. The packing factor in (6) uses the original native shell.

## An exact self-dual pole field on \(Y\)

Use a standard smooth \(S^4\) with an auxiliary Riemannian metric agreeing with the original oriented normal-chart germ at \(p\), obtained by a smooth convex interpolation with a round metric away from a smaller chart. Identify the positive chart and \(u_1\) exactly. In \(x=y/|y|^2\), \(r=|x|\), the inversion reverses raw chart orientation. The constant leading two-form \(\beta_{u_1}\) is physically self-dual there. Let \(A_*\) be the original B08 corrected \(u_1\) primitive on the end, including the first inverse-power correction to the linear primitive. It has \(P_h^-dA_*=O_\infty(r^{-4})\). Here \(O_\infty(r^a)\) refers to Cartesian coefficient bounds differentiated \(j\) times at order \(O(r^{a-j})\). On the auxiliary sphere, extend \(A_*\) by a cutoff and use A1 with the E20 strengthened residual and midpoint \(-3/2\). The auxiliary closed self-dual field has the exact local primitive

\[
 A_{\mathrm{loc}}=A_*+b,\qquad
 b=O_\infty(r^{-3/2}),\qquad db=O_\infty(r^{-5/2})
\]

on the common germ. This uses the inverse of \((d_h^*,\sqrt2 P_h^-d)\) on the auxiliary punctured homotopy sphere, with right-hand side \((0,-\sqrt2 P_h^-dA^0)\) for a cutoff extension \(A^0\) of \(A_*\). The auxiliary construction serves only to supply local data with these rates. The weighted Fredholm and kernel stability imports are Lockhart–McOwen, Theorem 6.2 and Lemma 7.1, pp. 434–435, as specialized to this operator in A1. [A1 §§1–3](../../../01_chiral_transfer_and_pole_forms/notes/E01_A1.md) · [E20 residual and end correction](../../../../master-2/reviews/E20_SIGNED_RESIDUAL_REPLAY_20261129.md) · [Lockhart–McOwen primary text](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf)

On \(Y\setminus p\), cut \(A_{\mathrm{loc}}\) off by a smooth function \(\chi\) supported in the common chart, equal to one on a neighborhood of the pole. The compact right-hand side \(F=-P_{g_Y}^-d(\chi A_{\mathrm{loc}})\) is identically zero there and extends by zero to a smooth ASD form on \(Y\). Solve for a one-form \(a\) using the compact elliptic operator

\[
 \mathcal D=(d_{g_Y}^*,\sqrt2P_{g_Y}^-d),\qquad
 \mathcal D^*(f,\sigma)=df+\sqrt2d_{g_Y}^*\sigma.
\]

The two compositions are the Hodge Laplacian on their respective bundles by \(d^2=0\), \((d^*)^2=0\) and \(*\sigma=-\sigma\), as in A1 §2. For the cokernel, the two terms of the adjoint are \(L^2\)-orthogonal, hence a vector in its kernel has \(df=0\) and \(d^*\sigma=0\). The ASD relation implies \(d\sigma=0\), so harmonic ASD forms are in the cokernel together with constants. Since \(H^2(Y)=0\), the only cokernel here is the constants in the scalar component. For the kernel of \(\mathcal D\), a solution has \(d^*a=0\) and \(da\) self-dual. Stokes gives \(\|da\|_2^2=\int_Y da\wedge da=0\), hence the kernel is the harmonic one-forms, of dimension one by (1). The smooth data \((0,\sqrt2 F)\) annihilate the cokernel. The compact elliptic Fredholm alternative and elliptic regularity give a smooth solution \(\mathcal Da=(0,\sqrt2 F)\), unique with harmonic part zero. Thus the primitive and field

\[
 A_Y=\chi A_{\mathrm{loc}}+a,\qquad \Omega_Y=dA_Y
\]

are smooth off \(p\), and \(\Omega_Y\) is globally exact and self-dual there. The pole construction never requires a solvability result that assumes \(H^1(Y)=0\).

Smoothness of \(a\) is in the compact \(y\)-chart across \(p\). Under \(y=x/r^2\), a bounded smooth one-form pulls back as \(O_\infty(r^{-2})\), using one Jacobian factor, and its smooth exterior derivative pulls back as \(O_\infty(r^{-4})\), using two. Thus \(A_Y=A_*+w\) on the end with \(w=b+a=O_\infty(r^{-3/2})\) and \(dw=O_\infty(r^{-5/2})\). In particular the leading coefficient is the same nonzero \(u_1\). The exterior ASD residual of \(A_Y\) vanishes, while the full field energy on the inverted end diverges because of the constant leading coefficient. The differences \(db,da\) have finite squared energy there. Changing the auxiliary solve within these rates changes \(\Omega_Y\) by a closed self-dual two-form which in compact coordinates has growth \(O(\rho^{-3/2})\), with \(\rho=1/r\). The removable singularity argument of A1 §2 for growth order below three extends this difference smoothly across \(p\). On \(Y\) it vanishes by \(H^2(Y)=0\) and Stokes. This fixes the constructed field for the chosen metric and residue.

## Exact end matching and the positive restored flux

For \(R\) sufficiently large choose a radial smooth cutoff \(\chi_R\) equal to one for \(r\le R\), zero for \(r\ge2R\), and with \(|d\chi_R|_h\le C/R\). On the far end replace \(A_Y\) by \(A_*+\chi_R w\), keeping \(A_Y\) elsewhere on \(Z\). This matches the original corrected primitive \(A_*\) exactly beyond \(2R\). In the compact coordinates the modification of the restored primitive is confined to the marked ball of radius \(1/R\), away from both marks and all cap collars. Since \(P_h^-d(A_*+w)=0\) on this common end,

\[
 P_h^-d(A_*+\chi_R w)=(1-\chi_R)P_h^-dA_*+P_h^-(d\chi_R\wedge w).
\tag{2}
\]

The first term has \(L^2\) norm \(O(R^{-2})\) using \(\int_R^\infty r^{-8}r^3dr\). For the second use \(|w|_h=O(R^{-3/2})\) and annular volume \(O(R^4)\) from the inverted asymptotically Euclidean metric. Its norm is \(O(R^{-1/2})\), with the compact correction \(a\) contributing \(O(R^{-1})\) to that bound. Thus the exterior trial has finite squared ASD residual \(O(R^{-1})\). Without the far cutoff, the chiral norm is zero on \(Z\) but the exact primitive differs from \(A_*\) on the end. The cutoff preserves the finite-residual admissible class of E20 used on the original sphere.

Let \(\alpha\) denote the restriction of \(A_Y\) to \(T\), transferred by the common mark to both fillings. By the matched outward orientation and Stokes,

\[
 \mathcal F_s=\int_T\alpha\wedge d\alpha
             =\int_W\Omega_Y\wedge\Omega_Y
             =\|\Omega_Y\|_{L^2(W,g_0)}^2>0.
\tag{3}
\]

For strictness, a zero norm would make the smooth two-form vanish on the interior of \(W\). Closedness and self-duality give \(d\Omega_Y=d_{g_Y}^*\Omega_Y=0\) on connected \(Y\setminus p\). Aronszajn–Krzywicki–Szarski, §2, Theorem 1, applies to forms whose differential and codifferential are locally bounded by a constant times the form for a locally Lipschitz metric, with a zero of infinite order. Here the form and metric are smooth, both derivatives vanish, and vanishing on an open set supplies such a point. It would give zero on the whole punctured background, contradicting the nonzero \(u_1\) at infinity. The conclusion holds at each mark on its separately constructed background. [Aronszajn–Krzywicki–Szarski, *Arkiv för Matematik* **4** (1962), pp. 417–453, §2 Theorem 1](https://doi.org/10.1007/BF02591624) · [Primary scan](https://archive.ymsc.tsinghua.edu.cn/pacm_download/116/6988-11512_2007_Article_BF02591624.pdf)

## Fixed trace and the smooth filling infimum

For either compact filling \(V=U,W\) let \(D_V(\alpha)\) be the infimum of \(\|dC\|_{L^2(V)}^2\) over all smooth one-forms up to the boundary with tangential trace \(\alpha\), using \(h\) on \(U\) and \(g_0\) on \(W\). The class is nonempty since a trace extends by a collar and cutoff. A single-valued exact gauge on \(T\) extends as an exact form into either collar and preserves all energies. Every extension has \(\int_V dC\wedge dC=\mathcal F_s\), since \(d\) commutes with the tangential restriction. The orthogonal chiral splitting gives

\[
 \|P^-dC\|_{L^2(V)}^2
 =\tfrac12\bigl(\|dC\|_{L^2(V)}^2-\mathcal F_s\bigr).
\tag{4}
\]

It follows that \(D_U(\alpha)\ge\mathcal F_s\). The restriction of \(A_Y\) to \(W\) is a smooth competitor which is self-dual there, giving \(D_W(\alpha)=\mathcal F_s\). These two energies concern the same marked one-form trace in distinct metrics and fillings.

For a smooth global trial on \(M\setminus p\) with the exterior field and far cutoff of (2), the full squared ASD residual is bounded below by the infimum on \(U\) in (4). For the upper bound fix any smooth cap extension \(C\) of \(\alpha\). The exterior field has a smooth continuation \(B\) into a thin inward collar of \(U\) by reading \(A_Y\) on the \(W\)-side of the same signed coordinates. It can be used as a one-form in this collar with the actual metric. Extend a boundary gauge first if \(C\)'s trace is specified only up to \(d\psi\). Change \(C\) by a second exact form \(df\) whose potential \(f\) is zero on \(T\) and whose inward derivative is the difference of the normal components of \(B\) and \(C\) there. Such \(f\) is obtained by multiplying the prescribed normal coefficient by the inward coordinate \(u\) and a collar cutoff. After this change all coefficient values of \(C\) and \(B\) agree at \(u=0\), and \(dC\) is unchanged.

For \(\epsilon>0\) sufficiently small replace \(C\) near the seam by \(B+\eta(u/\epsilon)(C-B)\), where \(\eta\) is a smooth step equal to zero near \(u=0\), one from \(u=\epsilon\) onward. The resulting trial equals the smoothly continued exterior near the seam and equals \(C\) beyond the \(\epsilon\)-collar. Since \(C-B=O(u)\), the derivative of the cutoff times this difference stays uniformly bounded there for each fixed \(C\). On the shrinking collar the old and new curvatures are bounded and have squared energy \(O(\epsilon)\) in the actual smooth metric. The total cap energy and squared cap ASD residual converge to those of \(C\). The exterior is unaltered by seam smoothing. Choose smooth extensions approaching \(D_U(\alpha)\), then for each choose a sufficiently thin seam collar and a sufficiently large far cutoff radius. This proves the exact infimum, without an attainment assumption,

\[
 \inf_{\text{smooth matched global trials}}E^2
     =\frac{D_U(\alpha)-\mathcal F_s}{2},\qquad
 E^2=\|P_h^-dA\|_{L^2(M\setminus p,h)}^2.
\tag{5}
\]

The preliminary B08 condition \(\mathcal F_s>44{,}799E^2\) can hold for such a smooth trial if and only if the right side of (5) is strictly below \(\mathcal F_s/44{,}799\), or equivalently

\[
 \frac{D_U(\alpha)}{D_W(\alpha)}<1+\frac{2}{44{,}799}.
\tag{6}
\]

At equality all trials obey \(44{,}799E^2\ge\mathcal F_s\), even if the infimum happens to be attained. A strict gap allows the far and seam errors in (5). E27 uses 44,800 disjoint sampling balls in the original native shell, including for the larger outer cut. It therefore supplies this necessary condition for the charged estimator on the actual cap. Formula (6) decides the preliminary inequality and supplies no signed moment or finite-net margin by itself. [E27 packing](../../../../master-2/reviews/E27_ALL_RADII_REPLAY_20261129.md)

## The free longitude period

Let \(\theta=dt\) on \(T\), of period one on the marked longitude. It extends as a closed one-form on \(W\). From (1) choose a smooth closed real one-form on \(Y\) whose restriction represents \([\theta]\). In a ball around \(p\) it equals \(df\) for a smooth function \(f\). Subtract \(d(\chi_0 f)\) with an inward cutoff equal to one near \(p\), obtaining a closed representative that vanishes near \(p\). A boundary exact adjustment, supported away from \(p\), can set its trace exactly to \(\theta\). Adding \(\lambda\) times this representative, with \(\lambda\in\mathbb R\), leaves the pole field and end primitive fixed and changes the trace to \(\alpha+\lambda\theta\). Conversely primitives of this field differ by a closed one-form on \(Y\setminus p\). Removing one point leaves \(H^1\) unchanged by excision or Mayer–Vietoris with the punctured four-ball. Thus (1) accounts for every boundary trace difference up to exact gauge. Extension of \(\theta\) to \(W\) as a closed form leaves both \(D_W\) and \(\mathcal F_s\) invariant, by shifting each extension by this closed form. All metrics and the normalized \(u_1\) stay fixed.

To calculate \(D_U\) along this line, use the real Hilbert space \(L^2(U,\Lambda^2;h)\) and the closed subspace

\[
 \mathcal S=\overline{\{dC:\ C\text{ smooth on }U,\ j^*C=0\}}^{\,L^2}.
\]

For a trace \(\xi\) choose a smooth extension \(C_\xi\) and let \(r_\xi=(1-\Pi_{\mathcal S})dC_\xi\). Here \(\Pi_{\mathcal S}\) is the orthogonal projection. Differences between extensions have zero trace, so \(r_\xi\) is independent of choice and is linear in \(\xi\). The definition of the closure gives \(D_U(\xi)=\|r_\xi\|_2^2\) and its polarization is \(D_U(\xi,\zeta)=\langle r_\xi,r_\zeta\rangle_2\). This uses the infimum over smooth extensions directly.

The longitude direction has positive energy. Extend the normalized sphere area \(\omega=dA_n/(4\pi)\) by pullback on \(U\cong D^2\times S^2\), using the product coordinates of the cap and its collar. It is closed and the marked orientation gives \(\int_T\theta\wedge\omega=1\). For any smooth extension \(C_\theta\) of \(\theta\), Stokes and Cauchy–Schwarz yield

\[
 1=\int_U dC_\theta\wedge\omega
   \le \|dC_\theta\|_{L^2(U,h)}\,\|\omega\|_{L^2(U,h)}.
\]

It follows that \(D_U(\theta)\ge1/\|\omega\|_2^2>0\). The marked longitude is a genuine degree of freedom because it extends closed on \(W\) while its nonzero period on the meridian of \(U\) forces positive energy there. The minimization is therefore

\[
 \begin{aligned}
 D_U(\alpha+\lambda\theta)
  &=D_U(\alpha)+2\lambda D_U(\alpha,\theta)+\lambda^2D_U(\theta),\\
 \lambda_{\min}&=-D_U(\alpha,\theta)/D_U(\theta),\\
 D_{\min}&=D_U(\alpha)-D_U(\alpha,\theta)^2/D_U(\theta).
 \end{aligned}
\]

The infimum of smooth matched global squared residuals allowing this primitive freedom is \((D_{\min}-\mathcal F_s)/2\), by (5) at the minimizing period and its lower bound at every other period. The preliminary flux inequality is feasible for this exterior precisely when \(D_{\min}/D_W(\alpha)<1+2/44{,}799\). The strict criterion fails at equality. A change of the representative \(\alpha\) by an exact gauge or by a longitude shift leaves \(D_{\min}\) invariant.

As controls, if the original filling is replaced by \(W\) with its restored metric, the unshifted trace gives \(D_U=D_W=\mathcal F_s>0\) in that comparison. The far-cutoff errors can then be made small enough to pass the preliminary strict test. With zero residue the construction gives the zero curvature and zero flux. The strict inequality is impossible and the ratio is undefined in that case. On the actual cap, (3) proves strict positivity of the restored flux and the longitude minimization reduces the remaining preliminary test to fixed Dirichlet energies. The actual ratio, signed seam moments, global signed margin and coverage of the full atlas remain open.
