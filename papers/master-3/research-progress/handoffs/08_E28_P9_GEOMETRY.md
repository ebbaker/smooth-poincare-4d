# 08 · SP4-M3-E28 r1 · Marked geometry at nine

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. This bounded E packet specifies gpt-6.2-sol/ultra. Serving model and realized effort are unavailable to the reader. Baseline b23a684e7b0d, issue blob 5dfd73a4f89c, GTA frame blob 24f71f849206, E08 blob c8f82abc7ca5, E06 blob e531bdb3e89b, order-nine crosswalk blob 6777121bc277 and master TeX blob 425b7617c8b8. The chart, embedding, matching and cap checks below are direct calculations for the frozen smooth oriented Riemannian metric. The full scalar and transition energy enclosures belong to the curvature reader. [Freeze](07_ISSUE_E28_MATCHED_P9.md) · [GTA frame](../../../investigations-3/05_group_trisections_and_andrews_curtis/reviews/01_B04_BEARING_AND_P9.md) · [E08](RETURN_E08.md) · [E06](RETURN_E06.md) · [Order-nine crosswalk](TO_FIRST_MASTER_ENTRY_ATTAINMENT_E06_20261204.md) · [Master §7](../../manuscript/homotopy_four_spheres_by_cases.tex#L1446)

The Fermi tube at \(R=1/32\) is embedded, and the metric agrees with the original host on the specified band. The fibre chart induces the selected framing and gives the attaching map by \(\theta=2\pi t\) and the ordered normal sphere coordinates. The join and both metric transitions are smooth. The frozen ending disk times the constant round sphere already has \(E_+> b^2/3+8\pi^2/3\), above both thresholds at \(b=10^6\).

## Marking, normal return and the Fermi metric

Use \(K=Q_8\times C_9\) acting by \((h,m)Q=hQe^{-2\pi i m/9}\) on the unit quaternions, and the identification \((t+1,Q)\sim(t,JQ)\) with \(JQ=\omega Qj^{-1}\), \(\omega=(1+i+j+k)/2\). Write \(L_\gamma=\sqrt{b^2+\alpha^2}\), \(c=\alpha/L_\gamma\), \(d=b/L_\gamma\), \(\alpha=\pi/6\), and \(E_0=\partial_{bt}\) on the cover. Since \((1-nj)j=n(1-nj)\) and \(\omega=e^{n\pi/3}\), the prescribed \(p_0\) satisfies \(\omega p_0=p_0e^{j\pi/3}\). Then \(Jp(t+1)=p(t)\) and the helix is a geodesic of speed \(L_\gamma\). The unit tangent and mixed normal are
\[
 T_\gamma=d E_0+c\,p(t)j,\qquad N=-c E_0+d\,p(t)j.
\]
The normals \(p_0i,p_0k,N\) are parallel along the helix. The first two are constant ambient vectors perpendicular to its great-circle plane, and the factors in \(N\) are separately parallel on the cover. The return \(D J\) sends \(p_0z\) to \(p_0e^{5j\pi/6}z\) for \(z\in\operatorname{span}(i,k)\), using \(zj=-jz\). It fixes the mixed line in the parallel trivialization. Thus the normal holonomy has angle \(5\pi/6\) in the convention whose positive rotation sends \(i\) toward \(-k\), and order twelve. [Marked return convention](RETURN_E06.md#order-seventeen-marked-normal-boundary-test)

Let \(U_e(t)=p(t)\operatorname{Ad}_{A(t)}e\) denote the assigned vertical vectors for \(e=i,j,k\). The projected \(U_i,U_j,U_k\) are \(U_i,dN,U_k\), so orthonormalization in the assigned order gives \((U_i,N,U_k)\). In the parallel trivialization, \(U_i,U_k\) rotate by \((\alpha-\pi)t\), exactly the angle needed to cancel the return at one. Equivalently \(A(t+1)=A(t)j^{-1}\), and \(DJ\) acts on the left-trivialized vertical vectors by \(\operatorname{Ad}_j\). This frame closes as an ordered frame.

Write a unit vector in the periodic normal frame as \(v=u j+\sqrt{1-u^2}\,e^{j\varphi}i\) in quaternion coordinates, and put \(w=\sqrt{1-c^2u^2}\), \(\sigma=rw\). For Fermi distance \(r\), the product exponential is
\[
 \tau=bt-rcu,\qquad
 Q=p(t)\left(\cos\sigma+\frac{\sin\sigma}{w}
 \big[d u j+\operatorname{Ad}_{A(t)}(v-u j)\big]\right).
\]
Here \(\tau\) is the physical base coordinate of the image, and \(t\) labels the Fermi foot. To see the angular and base terms together, set
\[
 B=\sqrt{1-u^2}\frac{\sin\sigma}{w},\qquad
 \psi=\arctan\!\left(\frac{d u}{w}\tan\sigma\right).
\]
The two components of \(p_0^{-1}Q\) in \(\mathbb R\{1,j\}\) and \(\mathbb R\{i,k\}\) are \(\sqrt{1-B^2}\,e^{j(\alpha t+\psi)}\) and \(B e^{j((\alpha-\pi)t+\varphi)}i\). The metric on the Fermi chart away from polar axes is therefore
\[
 (b\,dt-c\,d(ru))^2+\frac{dB^2}{1-B^2}
 +(1-B^2)(\alpha\,dt+d\psi)^2
 +B^2((\alpha-\pi)\,dt+d\varphi)^2.
\]
With \(t,r\) fixed, the spherical unit direction of the exponential has \(j\)-component \(d\,u/w\) with derivative \(d/w^3\) in \(u\). The induced two-sphere metric is
\[
 \left(\frac{r^2c^2}{w^2}+
       \frac{d^2\sin^2(rw)}{w^4(1-u^2)}\right)(\mathrm du)^2
 + B^2(\mathrm d\varphi)^2 .
\]
At \(u=0\) the equatorial orbit is a geodesic of length \(2\pi\sin r\). From \(B''(0)=-d^2\sin r-c^2r\cos r\) its Gauss curvature there is
\[
 \frac{d^2+c^2r\cot r}{r^2c^2+d^2\sin^2r}<\frac{1}{\sin^2r}
\]
for \(0<r\le R\), using \(c>0\) and \(\sin r\cos r<r\). A round sphere with that great-circle length has curvature \(1/\sin^2r\). This recovers the nonround Fermi seam in the actual closing frame.

## Embeddedness and the exact attaching chart

For a fixed \(Q\), the cosine of its spherical displacement under \((h,m)\) is \(\operatorname{Re}(Q^{-1}hQe^{-2\pi i m/9})\). For \(h=\pm1\) and a nonidentity deck element the displacement is at least \(\pi/9\). For pure imaginary \(h\) the cosine is at most \(|\sin(2\pi m/9)|\le\cos(\pi/18)\). Thus at each time distinct \(K\)-translates of the centre have separation at least \(\pi/18\).

A point with Fermi distance at most \(R\) lies within spherical distance \(R\) of its centre and within physical time \(R\) of the centre's time. Two candidate centres differ in the unscaled base variable by at most \(2R/b\). If they were on different \(K\)-translates, their same-time separation would be at most \(2R(1+\alpha/b)<\pi/18\), which is impossible. Time deck identifications preserve the helix and give exactly the one-period identification of its framed tube. To see uniqueness on a single lift, let \(t_0=\tau/b\) for the proposed target \((\tau,Q)\). Possible feet lie in \([t_0-R/b,t_0+R/b]\). If any foot exists then throughout that interval \(\operatorname{dist}(p(t),Q)\le R+2\alpha R/b<\pi/2\). The spherical distance square is smooth there, with nonnegative Hessian by the spherical polar metric. The squared product distance \(b^2(t-t_0)^2+\operatorname{dist}(p(t),Q)^2\) is strictly convex in \(t\), and each normal foot is a critical point. The unique foot depends smoothly on the target by the implicit function theorem. Spherical logarithm and the time displacement then recover the unique normal vector. The strict margins also hold at radii slightly larger than \(R\), establishing the closed embedded tube and a collar. The section has primitive positive time degree.

The fibre chart is \(\Phi(t_0,y)=(bt_0,p(t_0)A(t_0)yA(t_0)^{-1})\), periodic under \(J\) with \(y\) unchanged. At a point of the Fermi chart its exact inverse coordinates are
\[
 t_0=t-rcu/b,\qquad
 y=A(t_0)^{-1}p(t_0)^{-1}Q A(t_0).
\]
In the fibre chart we use \(\rho=\operatorname{dist}(1,y)\) and \(v_{\rm fib}=\log(y)/\rho\). Thus the two time labels and two angular labels are related by the same point on the cover. The fibre balls up to \(\rho=1/50\) are embedded by the equal-time deck separation. Each such ball point is within distance \(1/50<3R/4\) of the helix, by its same-time segment. A shortest segment to the compact section is normal, so these points lie inside the inner edge \(r=3R/4\) of the retained band. Differentiating \(\Phi\) gives the pullback of the original product exactly
\[
 \Phi^*g_{\rm host}=b^2\,\mathrm dt_0^2+
 \big|\mathrm dy+[(\alpha-\pi/2)j y+(\pi/2)y j]\,\mathrm dt_0\big|^2_{S^3}.
\]
The issue preserves this tensor down to \(\rho=1/50\). The identity on the cover identifies the tensors including the entire band \(3R/4\le r\le R\). Local conformal flatness follows by the map \((\tau,Q)\mapsto e^\tau Q\) to Euclidean polar coordinates. [Master §7, spherical-host metric](../../manuscript/homotopy_four_spheres_by_cases.tex#L1446)

For an explicit equivalence of attaching framings, set \(z=z_j j+z_\perp\), \(\ell_\lambda=1-\lambda+\lambda d\) and use the charts
\[
 I_\lambda(t,z)=\left(bt-\lambda c z_j,\,
 p(t)\exp\big(\operatorname{Ad}_{A(t)}(\ell_\lambda z_j j+z_\perp)\big)\right),
 \qquad 0\le\lambda\le1.
\]
At zero this is the fibre chart with \(y=\exp z\). At one it is the Fermi chart in the projected orthonormal frame. For a fixed target \((bt_0,Q)\) the \(j\)-component of \(\log(p(t)^{-1}Q)\) is \(\ell_\lambda z_j\). Since this component equals \(-\partial_t \operatorname{dist}(p(t),Q)^2/(2\alpha)\), the possible times solve
\[
 b(t-t_0)+\frac{\lambda c}{2\alpha\ell_\lambda}
   \partial_t\operatorname{dist}(p(t),Q)^2=0 .
\]
The same spherical convexity and deck-separation estimates apply to these embeddings on \(|z|\le1/50\) and a slightly larger disk, uniformly in \(\lambda\). The isotopy lies strictly inside \(r<3R/4\) because the distance from each image to the same-time centre is at most \((1+\alpha/b)|z|\). Its velocity field extends to a smooth ambient velocity field supported inside that band by cutting off in the larger charts. Integrating this field identifies the parametrized surgery maps relative to the retained exterior.

In the actual fibre presentation the attaching map identifies \((e^{2\pi i t_0},v_{\rm fib})\) with the collar labels \((t_0,v_{\rm fib})\). The attached orientation is chosen to extend the oriented product host, so the induced boundary orientations are opposite along the seam. For the base-first host orientation \(\mathrm dt_0\wedge\mathrm d\rho\wedge\mathrm dA_{S^2}\) the cap orientation is \(-\mathrm ds\wedge\mathrm d\theta\wedge\mathrm dA_{S^2}\). The isotopy verifies this is the GTA framed surgery. The group in E08 is killed by the primitive section relation, since that relation identifies the two quaternion generators, makes their product equal to the second generator, and imposes square one on the odd-order cyclic generator. Surgery has Euler characteristic two. The framed closure is the selected smooth homotopy sphere. [GTA selected closing](../../../investigations-3/05_group_trisections_and_andrews_curtis/reviews/01_B04_BEARING_AND_P9.md) · [E08, section relation](RETURN_E08.md#the-marked-group-and-section-surgery)

## Smooth metric seams and cap

The convolution cutoff is zero through \(1/8\) and one from \(7/8\), with \(\Theta(1-u)=1-\Theta(u)\) by evenness of the bump and the ramp symmetry. Thus the shift interpolation has open constant germs at the two endpoints. On its inner side the round sphere metric is \(\operatorname{sech}^2x\,(\mathrm dx^2+g_{S^2})\) where \(x=\log\tan(\rho/2)\). The seam \(x=-6\) lies inside the untwisted band because \(2\arctan e^{-6}<1/100\). The unsmoothed \(q\) function is zero for \(x\le-40\) and equals \(-x\) on an open interval about \(-6\), starting at \(-8\). The convolution gives \(q=0\) near \(-41\), \(q=-x\) near \(-6\). Therefore \(v\) is constant near \(-41\) and equals \(\log\operatorname{sech}x\) near \(-6\). In the band of constant \(v\), proper length is \(a\,\mathrm dx\) and the circle radius is \(b/(2\pi)\). The value \(a>0\) satisfies \(a\le\operatorname{sech}6<1\) since \(q\ge0\) on \([-41,-6]\). The cap has \(F(s)=s\) near the core and \(F(s)=D/2=b/(2\pi)\) near the outer end, the latter by symmetry of \(\Theta\). It is smooth at the disk centre and has precisely the product germ for the stated outward proper-length identification. No new smoothing enters these equalities.

For the curvature operator normalization \(\mathcal R_{S^4}=\mathrm{Id}\), the cap has plane curvatures \(K=-F''/F\) and \(a^{-2}\) in its factors, with zero mixed curvatures. In the complementary-plane self-dual basis, the projected curvature eigenvalues are \(((K+a^{-2})/2,0,0)\). Removing the scalar term \(s_g/12=(K+a^{-2})/6\) gives
\[
 \mathrm{spec}(W^+)=(K+a^{-2})(1/3,-1/6,-1/6),\qquad
 |W^+|_{\rm HS}^2=(K+a^{-2})^2/6 .
\]
Both chiralities have this spectrum. Integrating at disk angle period \(2\pi\) and sphere area \(4\pi a^2\), and using \(F'(0)=1,\ F'(D)=0\), gives
\[
 E_+(\mathrm{cap})=\frac{4\pi^2}{3}
 \left(a^2\int_0^D\frac{F''(s)^2}{F(s)}\,\mathrm ds
          +2+a^{-2}\int_0^D F(s)\,\mathrm ds\right).
\]
For any smooth disk with a geodesic boundary, times a round \(S^2\) of constant radius \(a>0\), the same curvature block and Gauss–Bonnet on the disk give
\[
 E_+(D^2\times S^2)=\frac{16\pi^2}{3}
 +\frac{2\pi a^2}{3}\int_{D^2}(K-a^{-2})^2\,\mathrm dA.
\]
The bound is strict for a flat product disk collar. It exceeds the \(4\pi^2\) recognition threshold already on that cap class. For this particular cap, \(\Theta\) is nondecreasing, so \(F''\le0\) and \(F(s)\ge s/2\) by the chord from \((0,0)\) to \((D,D/2)\). Hence \(\int_0^D F(s)\,\mathrm ds\ge D^2/4\), and \(D=b/\pi\) and \(a<1\) give \(E_+(\mathrm{cap})> b^2/3+8\pi^2/3\). The whole integral is at least the cap integral. This excludes the frozen metric at both \(4\pi^2\) and \(8\pi^2\). The general bound concerns caps with a fixed round sphere factor and geodesic disk boundary. [First-master energy and entry normalization](../../../master/manuscript/chiral_weyl_energy_and_smooth_poincare.tex#L55) · [Chang–Gursky–Yang, Theorem A and Remark 2, published 2003, p. 107, checked 4 December 2026](https://www.numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3)

## Constant-frame unknot calibration

In the E06 product host let \(r\) measure round fibre distance to the antipode of the framed centre. Retain \(r\le\delta/4\). Put \(A_\delta'=-\sin r\,\eta(r/\delta)\), where \(\eta\) increases from zero to one on \((1/3,2/3)\), and \(A_\delta=\cos r\) for \(r\ge\delta\). With \(A_\delta\) constant in an open collar of the actual cut and base circumference \(2\pi A_\delta(0)\), the metric \(\mathrm dr^2+A_\delta^2\,\mathrm d\theta^2+\sin^2r\,g_{S^2}\) agrees with the retained host and attaches by the identity on \((\theta,u)\) in its constant framing. At the ends \(r=0,\pi/2\) the respective sphere and circle collapse smoothly. The marked join map is \((r,u,\theta)\mapsto(\sin r\,u,\cos r\,e^{i\theta})\).

The radial-circle and circle-sphere curvatures are \(P=-A_\delta''/A_\delta\) and \(Q=-A_\delta'\cot r/A_\delta\). The radial-sphere and sphere-sphere curvatures are one. The self-dual block after subtracting its scalar term is \((P-Q)\operatorname{diag}(1/3,-1/6,-1/6)\). The \(S^1\times S^2\) volume factor is \(8\pi^2 A_\delta\sin^2 r\), so
\[
 E_+=\frac{4\pi^2}{3\delta^2}\int_0^\delta
     \frac{\sin^4r}{A_\delta(r)}\eta'(r/\delta)^2\,\mathrm dr
 \le \frac{4\pi^2\delta^3}{3\cos\delta}
          \int_0^1 v^4\eta'(v)^2\,\mathrm dv .
\]
This recovers the same chiral factor \(1/6\) and orbit integral used for the prism cap. Both the retained radius and the period vary as \(\delta\downarrow0\). The sphere factor of this joining metric is \(\sin r\), so the constant-radius cap bound has no bearing on its small-energy limit. In a closed homotopy sphere the two operator chiral integrals agree by the signature formula. The full tensor norm squared is four times their operator sum, giving \(8E_+\), and Theorem A with \(\chi=2\) yields the strict \(4\pi^2\) recognition threshold in this convention. The smooth marked unknot join identifies \(S^4\) directly. [E06 calibration](RETURN_E06.md#trivial-knot-and-marking) · [Chang–Gursky–Yang, published p. 107](https://www.numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3)
