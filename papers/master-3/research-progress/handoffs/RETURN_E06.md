# SP4-M3-E06 · Matched chiral energy on the trivial-knot surgery

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The launch specifies gpt-6.2-sol / ultra for this bounded E calculation. Independent serving telemetry is unavailable. Baseline 2eb438a31d7d, issue blob f9861e00be69, frozen third-master TeX SHA-256 prefix 9903021e26674114 (§§6–7), first-band TeX blob 03c6447f3d60 and first-master main TeX blob 9a691c820f86. The trivial-knot result and the collar tests are direct calculations in the oriented smooth Riemannian category. The prism uses the E39 marking and its inherited topology. [Issue](ISSUE_E06.md) · [First band](../../../master/manuscript/first_band.tex) · [First-master normalization](../../../master/manuscript/chiral_weyl_energy_and_smooth_poincare.tex#L53) · [Third-master source](../../manuscript/homotopy_four_spheres_by_cases.tex)

Use the Hilbert–Schmidt norm on the real rank-three self-dual Weyl block, with the unit round curvature operator \(+\mathrm{Id}\). Entry requires \(e=E_+<2T=8\pi^2\) and a positive Yamabe constant. Chang–Gursky–Yang's Theorem A and Remark 2 compare the full four-index Weyl integral to \(16\pi^2\chi\) on a smooth closed four-manifold of positive Yamabe constant. The factor four between squared tensor and full operator norms, together with \(E_+=E_-\) and \(\chi=2\) on a homotopy sphere, makes their recognition inequality \(e<4\pi^2\). The smooth gluing in this calibration identifies \(S^4\) directly. [Chang–Gursky–Yang, published 2003, p. 107, checked 4 December](https://numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3)

## Trivial knot and marking

Take unit round \(S^3\) times a circle, with the weight circle over \(p\in S^3\) and its constant normal frame. Choose the spin structure with bounding restriction in that frame. Let \(\rho\) be fibre distance to \(p\) and \(r=\pi-\rho\) fibre distance to \(-p\). Fix a smooth cutoff \(\eta=0\) on \([0,1/3]\), \(\eta=1\) on \([2/3,\infty)\), and \(\eta'>0\) on \((1/3,2/3)\). For example, let \(\eta\) be the normalized integral from zero of the bump \(\exp[-1/((v-1/3)(2/3-v))]\) extended by zero off that interval. For \(0<\delta<\pi/4\) set
\[
 A_\delta(r)=
 \begin{cases}
 \displaystyle\cos\delta+\int_r^\delta \sin t\,\eta(t/\delta)\,dt,&0\le r\le\delta,\\
 \cos r,&\delta\le r\le\pi/2 .
 \end{cases}
 \qquad L_\delta=2\pi A_\delta(0).
\]
The angle \(\theta\) has period \(2\pi\). Use the embedded geodesic tube \(U_\delta=\{\rho<\pi-r_0\}\) with \(r_0=\delta/4\), so \(r\le r_0\) is retained. The normal-sphere coordinate \(u\in S^2\subset p^\perp\) of the actual cut is specified by \(\exp_p(\rho u)=\cos\rho\,p+\sin\rho\,u\). The same \(u\) labels the rays from \(-p\).

Attach \(D^2\times S^2\) by the identity on \((\theta,u)\), with the boundary orientation of the gluing. Its \(D^2\) radial coordinate is \(\pi/2-r\). On the join take
\[
 g_\delta=dr^2+A_\delta(r)^2\,d\theta^2+\sin^2 r\,g_{S^2}.
\]
It equals the host metric on the retained region and an open collar of the cut because \(A_\delta\) is constant for \(r\le\delta/3\). At \(r=0\) the sphere collapses in the smooth round three-ball polar chart and the circle factor is constant. At \(r=\pi/2\) the circle collapses with coefficient \(\sin^2(\pi/2-r)\), and the sphere factor has coefficient \(\cos^2(\pi/2-r)\). Both polar ends are smooth. The map \((r,u,\theta)\mapsto(\sin r\,u,\cos r\,e^{i\theta})\) identifies the join with the unit smooth \(S^4\subset\mathbb R^3\oplus\mathbb C\), using the orientation extending that of the exterior. A full turn of the normal framing changes the attaching map to \((\theta,u)\mapsto(\theta,R_\theta u)\). Its pullback of the product boundary metric has a mixed term. The constant-frame calculation thereby leaves the opposite framed matching problem open.

## Curvature and bound

The curvature operator on coordinate two-planes of an orthonormal frame ordered radial, circle, and two sphere directions is diagonal. The radial Jacobi terms, mixed warping terms and intrinsic sphere term give the sectional curvatures
\[
 K_{01}=a=-A_\delta''/A_\delta,\qquad K_{0i}=1,\qquad
 K_{1i}=b=-A_\delta'\cot r/A_\delta\quad(i=2,3),\qquad K_{23}=1.
\]
Set \(d=a-b=\sin r\,\eta'(r/\delta)/(\delta A_\delta(r))\). The scalar curvature is \(s=6+2a+4b\ge6\), since \(b=\cos r\,\eta(r/\delta)/A_\delta(r)\ge0\) and \(a=b+d\). Each Hodge block of the projected curvature has diagonal values \((a+1)/2,(1+b)/2,(1+b)/2\) in the complementary-plane-pair basis. Subtracting \(s/12\) gives
\[
 \operatorname{spec} W^+=\operatorname{spec} W^-=(d/3,-d/6,-d/6),
 \qquad |W^+|_{\rm HS}^2=d^2/6 .
\]
These formulas extend smoothly at the poles as tensors. All Weyl curvature is supported on \(\delta/3\le r\le2\delta/3\), strictly inside the surgery region. The round control \(A=\cos r\) has \(s=12\) and \(e=0\).

The volume factor after the orbit integral is \(8\pi^2 A_\delta\sin^2r\,dr\). Thus
\[
 \begin{split}
 e(g_\delta)
 &=\frac{4\pi^2}{3\delta^2}\int_0^\delta
       \frac{\sin^4 r}{A_\delta(r)}\eta'(r/\delta)^2\,dr\\
 &\le \frac{4\pi^2}{3\cos\delta}\,\delta^3 I_\eta,\qquad
 I_\eta=\int_0^1 v^4\eta'(v)^2\,dv>0 .
 \end{split}
\]
Use \(A_\delta\ge\cos\delta\) for \(r\le\delta\) and \(\sin r\le r\). Every positive parameter gives positive energy, and \(e(g_\delta)/\delta^3\to4\pi^2 I_\eta/3\) by rescaling \(r=\delta v\). The compact Sobolev inequality and \(s\ge6\) give \(Y([g_\delta])>0\) from the Yamabe quotient. For example, \(0<\delta<\min\{\pi/4,(1+I_\eta)^{-1/3}\}\) yields \(e(g_\delta)<4\pi^2<8\pi^2\). Each such \(\delta\) gives an entering metric for its fixed pair \((L_\delta,U_\delta)\) on the constant-frame gluing.

The zero energy limit varies the matching data. The circumference increases to \(2\pi\) as \(\delta\) decreases to zero, with
\[
 2\pi-L_\delta
 =2\pi\int_0^\delta\sin t\,(1-\eta(t/\delta))\,dt
 =2\pi\delta^2\int_0^1 v(1-\eta(v))\,dv+O(\delta^4).
\]
At fixed length the formula selects at most one positive \(\delta<\pi/4\), by strict increase of \(\delta\sin(\delta v)\) for \(0<v<1\). At \(L=2\pi\) it selects no positive \(\delta\). At fixed proper round tube radius \(R<\pi\) a match requires \(\pi-R\le\delta/3\), because that is the extent of the constant interval. The small-energy limit uses \(R_\delta=\pi-\delta/4\to\pi\), with the exterior shrinking to the antipodal circle. The family gives upper bounds at the fixed pairs it realizes and infimum zero over its varying pairs. The unconstrained infimum is attained by the round metric. This calculation leaves the infimum over all metrics at a specified fixed pair undetermined.

## Pole and circle action for E07

Use \(z\mapsto e^{i\varphi}z\) on the complex coordinate of the same join \((x,z)\in S^4\). The metric is invariant, the cap core \(z=0\) is its fixed \(S^2\), and every point off it has trivial stabilizer. Take \(p_*=(1,0,0;0)\) on the fixed sphere. A neighbourhood of the pole is round for all sufficiently small \(\delta\). The isotropy on the tangent space is the trivial tangent two-plane plus standard rotation of the normal two-plane. In an oriented orthonormal coframe adapted to this split the fixed line of \(\Lambda^+_{p_*}\) is generated by \(e^1\wedge e^2+e^3\wedge e^4\). The complementary real two-plane rotates with weight one up to sign.

In a fixed chart \(v=ru\) near the antipodal circle, the metric difference from round is \((A_\delta(|v|)^2-\cos^2|v|)d\theta^2\). Its coefficient has uniform \(C^0\), first derivative and second derivative bounds \(O(\delta^2)\), \(O(\delta)\) and \(O(1)\), respectively. The radial first derivative divided by \(r\), needed for Cartesian second derivatives at zero, is bounded by the factor \(\sin r/r\) in \(A_\delta'\) and \((\cos r)'\). Interpolation gives convergence on the fixed join in \(C^{1,\alpha}\) for every \(0<\alpha<1\). The family supplies E07 with the specified \(C^{0,\alpha}\) proximity and exact round agreement on a neighbourhood of the pole at one sufficiently small fixed positive \(\delta\).

## Three-twist-spun trefoil: first failed transfer

Use the fixed-centre isometric presentation with fibre \(Y=Q_8\backslash S^3\), physical time period \(b>0\) and \(H[q]=[\omega q\omega^{-1}]\), \(\omega=(1+i+j+k)/2\), in the convention \((t+b,q)\sim(t,Hq)\). The marked section is the suspension of \([1]\) on the fixed branch fibre. PHI-E08 verifies the smooth marked puncture in these coordinates, allowing handedness and inverse-generator convention. Plotnick–Suciu's Type II passage at \(m=1\) describes the polar rotation and the regular branch fibre of the threefold cyclic trefoil cover. Zeeman's Main Theorem and Lemma 6 with its corollary identify the punctured cyclic cover and its deck monodromy for a nonzero twist spin. Here the conformally flat host metric is the one induced by the product cover in the stated presentation. A time-dependent fibre coordinate change in the smooth host can change the induced metric. [PHI-E08 marked model](../../../investigations-2/12_hypercomplex_forms_and_quaternionic_lines/01_punctured_hypercomplex_integrability/research-progress/handoffs/RETURN_PHI_E08_20261202.md) · [Plotnick–Suciu, published 1987, §5 Proposition 5.1, p. 523, checked 4 December](https://deepblue.lib.umich.edu/bitstream/handle/2027.42/135209/jlms0514.pdf?sequence=1#page=10) · [Zeeman, published 1965, pp. 486 and 490–493, checked 4 December](https://www.lms.ac.uk/sites/default/files/1965%20Twisting%20spun%20knots.pdf#page=16)

Parallel transport on the vertical lifted section is constant. The return applies \(D H_{[1]}=\operatorname{Ad}_\omega\), the rotation of angle \(2\pi/3\) about \(\mathbb R(i+j+k)\), so the normal holonomy has order three for every \(b\). The reverse time convention gives the inverse. The embedded tube metric is the quotient of \(dt^2+d\rho^2+\sin^2\rho\,g_{S^2}\) by this rotation and a translation of length \(b\). The largest open embedded fibre ball has radius \(\pi/4\), since the nearest distinct points of \(Q_8\cdot1\) are at distance \(\pi/2\). The antipode \(-1\) lies in the same fibre orbit as \(1\). The trivial-knot construction requires a separate antipodal point and normal tube radii tending to \(\pi\). Both requirements fail here for every length and either framing. The threefold time cover removes the tube monodromy and keeps the same fibre and radius bound.

A periodic product frame can write the collar by setting \(u=R_{\kappa t}v\), where \(R\) rotates the normal sphere, \(\kappa b=-2\pi/3+2\pi k\), and \(v\) is periodic. The sphere term becomes \(\sin^2\rho\,|dv+\kappa X(v)\,dt|^2\), where \(X\) generates rotations of period \(2\pi\). A unit change of \(k\) switches framing parity and preserves the metric holonomy. This smooth twisted collar has scalar curvature six. One can bend to a smaller cylinder and gradually interpolate its connection to a product. At fixed sphere radius \(\varepsilon\), every constant-connection slice is locally a product of scalar curvature \(2/\varepsilon^2\). Stretching the interpolation preserves positivity by Gromov–Lawson Lemma 3, and a product cap can use a concave-warped disk times the round sphere with a product collar. Equivalently their local framed surgery construction gives positive scalar curvature for either framing, preserving the exterior. E06 stops the energy transfer at the failed antipodal calibration, and this collar construction supplies no quantitative Weyl bound. [Gromov–Lawson, published 1980, Theorem A and the codimension-three construction, pp. 429–430, checked 4 December](https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/827.pdf#page=8)

## Order seventeen: marked normal-boundary test

Use the E39 lift \(\widetilde\gamma(t)=(t,p_0e^{j\pi t/6})\), \(t\) dimensionless, \(p_0jp_0^{-1}=(i+j+k)/\sqrt3\), and \(b^2dt^2+g_{S^3}\) on the cover. The return at \(t=1\) uses \(J(q)=\omega qj^{-1}\), whose order on \(S^3/(Q_8\times C_{17})\) is six. With \(L\) the length of a principal suspension orbit, \(L=6b\), while the marked geodesic itself has length \(\sqrt{b^2+(\pi/6)^2}\). A constant frame of the two-plane perpendicular to the spherical great circle is parallel along this geodesic. The other parallel normal is the mixed time/great-circle line. The return rotates the two-plane by \(5\pi/6\) in the E39 convention and fixes the mixed line. This gives order-twelve normal holonomy at every length. A path to the inverse rotation makes the frame periodic, and an additional full turn switches parity. Neither periodic frame changes the holonomy. [E39 coordinates and angles, blob 3d9233618769](../../../investigations-1/08_cut_geometry_and_chirality/03_tubes_and_exteriors/notes/E39_PRISM_FILLINGS.md#the-canonical-suspension-and-the-actual-marked-torus)

The embedded geodesic normal tube has radius at most \(\pi/17\), uniformly in \(b\). At equal \(t\), take the distinct lift given by the right cyclic generator \(z=e^{2\pi i/17}\) acting as \(q\mapsto qz^{-1}\). The segment \(q e^{-i\sigma}\), \(0\le\sigma\le2\pi/17\), at that time joins the two lifts and is normal to both. At \(q\) this follows from \(i\perp j\). At the far endpoint it follows by right translation under \(z^{-1}\), which commutes with the segment rotation. The midpoint thus lies in the images of two normal disks at radius \(\pi/17\). The tubular neighbourhood theorem gives embedded normal tubes at sufficiently small positive radii.

A strictly rotational profile requires round induced metrics on the true Fermi normal two-spheres of its matching seam. For any finite \(b>0\) and any embedded radius \(0<\rho<\pi/17\), the prism spheres fail this condition. Put \(\alpha=\pi/6\), \(c=\alpha/\sqrt{b^2+\alpha^2}\), and \(d_0=b/\sqrt{b^2+\alpha^2}\). The mixed unit normal has time component of magnitude \(c\) and great-circle tangent component of magnitude \(d_0\). Write \(u\) for the component of a unit normal on the mixed line and \(\phi\) for the angle in the perpendicular two-plane. The product exponential has time displacement of magnitude \(\rho c|u|\) and spherical tangent length \(\rho w(u)\), where \(w(u)=\sqrt{1-c^2u^2}\). Consequently the radius of the rotational orbit at \(u\) is
\[
 B(u)=\sqrt{1-u^2}\,\frac{\sin(\rho w(u))}{w(u)}.
\]
At the equator the meridian metric coefficient is \(g_{uu}(0)=c^2\rho^2+d_0^2\sin^2\rho\), by differentiating the two product factors. Since \(B'(0)=0\) and \(B''(0)=-d_0^2\sin\rho-c^2\rho\cos\rho\), the Gauss curvature at the equatorial geodesic is
\[
 K_{\rm eq}=-\frac{B''(0)}{g_{uu}(0)B(0)}
  =\frac{d_0^2+c^2\rho\cot\rho}{c^2\rho^2+d_0^2\sin^2\rho}
  <\frac1{\sin^2\rho}.
\]
The inequality uses \(c>0\) and \(\sin\rho\cos\rho<\rho\). The equator has length \(2\pi B(0)=2\pi\sin\rho\). On a round sphere, the equatorial orbit of this effective rotational action is a great circle traversed once, and would have curvature \(1/\sin^2\rho\). Thus even a rotational connection with the correct holonomy cannot make round normal spheres match the true constant-radius Fermi seam, in either framing. A fibrewise moving ball uses different disks and has shear in product-frame coordinates.

At fixed sufficiently small radius the normal spheres approach round as \(b\to\infty\), while the holonomy and radius upper bound persist. At fixed length the small-radius spheres approach round after rescaling, which gives only a limiting agreement. Gromov–Lawson gives positive-scalar-curvature matches in sufficiently small tubes of both framings in the unrestricted collar class. The host exterior is locally conformally flat by \((q,x)\mapsto e^xq\) on the unit spherical product cover, so the Weyl energy is supported in the surgery region. No comparison to \(8\pi^2\) on the prism follows from the local matches or the limits. This is a necessary boundary test in the specified profile and adds no recognition claim. [Gromov–Lawson, pp. 429–430](https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/827.pdf#page=8)
