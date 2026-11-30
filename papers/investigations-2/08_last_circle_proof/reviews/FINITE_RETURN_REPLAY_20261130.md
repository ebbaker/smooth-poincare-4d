# E-F · Finite return and action replay

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E-F assignment specifies GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable to this reader. Checkout `01ac1ed919b0`. Input SHA-256 prefixes are `a550098a0141` (request), `45bb2a172600` (azimuth note), and `db148feb3520` (base-window note). Analytic replay of two traversals on each of two smooth boundaries of already identified balls in the same marked Riemannian puncture. [Frozen request](../research-progress/handoffs/REQUEST_SECTION_DISK_20261130.md) · [Azimuth input, (1)–(11)](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md) · [Base window and collar](../notes/BASE_WINDOW_RETURN_20261130.md)

## Collar graph, orientation and full visits

Write \(H_3\) for the old boundary, and use its \(L\)-band. The exact positive lift of the trial graph is
\[
 F_\delta=W+G_\delta,\qquad
 G_\delta=\lambda B\bigl(3+2\delta+\cos 2\psi+(b_c+\delta)\sin 2\psi\bigr),
 \qquad \psi=\phi+S_h,\quad S(t,h)=\int_e^t W(v,h)\,dv.
\]
The graph is reflected by the old deck map on the other sheet. On the original collar add to the old collar height
\[
 \delta\lambda B\left((1-\theta)2\chi+
       \theta\,\frac{2+\sin 2\psi}{1+|h|/L^3}\right)
\]
with the same cutoffs and deck reflection. The expression is smooth on the cutoff supports and flat at the ends of the visits. In the guards the collar field fixes \(t,\phi,h\), so this adds the prescribed height in \(f\). The two angular contributions together are bounded in collar time by
\(\lambda(3+\sqrt{2}+3/8)<5\lambda\) for \(0\le\delta\le1/8\). Off the exact-germ cutoff the bound follows from \(0\le\chi,B\le1\) and \(3+2\delta\le13/4\). The same bound holds on the overlap by convexity. Thus both graphs remain below \(s_c/2\), from \(\epsilon<s_c/4\) and \(5\lambda<s_c/4\). The nonnegative additional height gives the trial inside by adding collar slabs to the old ball. The cutoff vertical flow in the inherited collar carries its smooth parametrization to the trial, maintaining the compact disk and zero circle in its interior.

In the oriented flat product germ the ambient form is \(dt\wedge df+d\phi\wedge dh\) and the volume is \(D^{-1}dt\wedge df\wedge d\phi\wedge dh\), \(D=\rho^2+4z^2\). The orthogonal covectors \(dt,df,d\phi,dh\) have squared norms \(1,D,\rho^{-2},\rho^2D\). Consequently the outward conormal \(df-F_{\delta,t}dt-F_{\delta,\phi}d\phi-F_{\delta,h}dh\) gives outward volume \(-J_\delta\,dt\wedge d\phi\wedge dh\), where
\[
 J_\delta=D^{-1}\sqrt{D+F_{\delta,t}^2+F_{\delta,\phi}^2/\rho^2+
                                 \rho^2D F_{\delta,h}^2}.
\]
Contraction with the outward volume recovers the restricted two-form for \(K_\delta=(-\partial_t+F_{\delta,h}\partial_\phi-F_{\delta,\phi}\partial_h)/J_\delta\). Thus forward time has decreasing \(t\), with \(\phi'=-F_{\delta,h}\) and \(h'=F_{\delta,\phi}\) in base coordinates. [Taubes, §1, (1.1)–(1.2)](https://arxiv.org/pdf/math/9901142#page=2) · [Prepared tube and orientation](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md#passage-and-return-in-physical-coordinates)

With \(\psi\) held fixed the added graph has no \(h\)-dependence. It follows that \(G_{\delta,h}=S_{hh}G_{\delta,\phi}\) in physical coordinates, which cancels \(S_{hh}h'\) in \(\psi'=-F_{\delta,h}+W_h+S_{hh}h'\). At each entrance \(\psi\) is therefore the real entrance angle \(\phi\) throughout that half, including its gap. For every intermediate base time,
\[
 h_\delta(t)=h+2\lambda\int_e^t B(v)
 \bigl(-\sin 2\phi+(b_c(v)+\delta)\cos 2\phi\bigr)\,dv,\qquad
 \phi_\delta(t)=\phi-S_h(t,h_\delta(t)).
\]
Here the formulas use the selected entrance for the current half and \(B=0\) on its gap. The total absolute \(h\)-variation on two halves is bounded by
\(2k\sqrt{1+(1+\delta)^2}<4k\), with \(k=\lambda I\), from the bound \(|b_c|\le1\) on the pulse. This estimate applies up to any hypothetical first departure from the guard and is smaller than the original margin \(d>4k\) for every starting point of the old closed band. The guard is uniform over all base positions and angles through the collared graphs. The estimates thus cover both complete visits and gaps on each surface. On these paths the elapsed time is \(\int_{e-2\ell}^e J_\delta\,dt\), strictly positive and finite, evaluated at the actual trajectory points on that surface.

The even pulse has integral \(I/2\) per half and its product with \(b_c\) has integral zero. This yields the half map
\[
 h_1=h+k(\sin2\phi-\delta\cos2\phi),\qquad
 \phi_1=\phi+g(h_1),\qquad
 g(h)=\int_{e-\ell}^e W_h(v,h)\,dv.
\]
The second half is another copy on the positive lift. The deck map reverses \(h\) and \(\phi\), and the section retains the positive representative. The lifted angle increments arise by integrating the very same physical \(\phi'\) through each half. Both surfaces share the entrance section since \(B\) vanishes there.

## Frozen disk and return comparison

Let \(x=(h-h_*)/L^3\), \(y=\phi-\pi/2\), \(b=k/L^3\), and \(g^\circ(x)=g(h_*+L^3x)+\pi n\). Subtracting the reference drift \(-\pi n\) at each half leaves the kick unchanged because it has period \(\pi\). Let \(M_\delta\) be the resulting half map, a height kick followed by the angle shear \(g^\circ\). The lifted full map is \(R_\delta=M_\delta^2\).

On the old \(h\)-interval enlarged by \(4k\) at each end, define \(p,s\) as in the request. With \(q_+\) the largest \(q\) on this interval and \(h=L^3q(1-q^2)\), differentiating \(g=-3\ell q/[L(1-3q^2)]+\pi\eta\) in \(x\) gives
\[
 p=\frac{3\ell(1+3q_+^2)}{L(1-3q_+^2)^3},\qquad
 s=\frac{36\ell q_+(2+3q_+^2)}{L(1-3q_+^2)^5}.
\]
Both absolute derivatives increase with \(q\) on the relevant positive interval below \(1/\sqrt3\). The closed enlarged interval lies inside the guard by \(4k<d\).

For the old height kick the first derivative has norm at most \(1+2b\) and the second derivative at most \(4b\). The old angle shear has corresponding bounds \(1+p\) and \(s\). Composition gives \(C=(1+p)(1+2b)\) and \(H=4b(1+p)+s(1+2b)^2\) for the first and second derivatives of \(M_0\). The second derivative of \(R_0\) is bounded by \(H_2=H(C^2+C)\). If \(u=(g^\circ)'(0)<0\), then
\[
 DM_0(0)=\begin{pmatrix}1&-2b\\u&1-2bu\end{pmatrix}.
\]
It has determinant one and trace \(2-2bu>2\), so \(A=DR_0(0)-\mathrm{Id}\) has determinant \(4-(2-2bu)^2<0\). Its least singular value is at least \(m=|\det A|/\|A\|_F>0\).

Use \(r\) for the frozen disk radius in the request and \(\mathcal D\) for the closed disk. The bound \(r\le m/(2H_2)\) gives
\(\|R_0(z)-z-Az\|\le H_2r^2/2\le mr/4\) for \(z\in\mathcal D\).
In particular on \(\partial\mathcal D\) the old displacement is at least \(3mr/4\) and winds with degree \(\operatorname{sgn}\det A=-1\). The parameter along each Taylor segment is in \(\mathcal D\), and the half maps at these starts stay in the enlarged interval.

Put \(U=b(1+p)\) and \(E=(1+C)U\). For the same input, the half-map change has Euclidean norm at most \(b\delta\sqrt{1+p^2}\le U\delta\). Comparing the two compositions and applying the old \(C\)-Lipschitz estimate to the distinct first-half outputs gives
\[
 \sup_{z\in\mathcal D}\|R_\delta(z)-R_0(z)\|\le E\delta .
\]
For that Lipschitz estimate, the segment joining the two first-half outputs has \(h\) inside the old interval enlarged by \((1+\delta)k\). The old second kick can use at most a further \(k\), so derivative control applies on the entire segment.

## One primitive and the explicit amplitude

Use the same tube primitive \(\beta=(a-f)dt-h\,d\phi\) with \(a=P/\ell\). It descends under the deck action and is smooth at the axis since \(h\,d\phi=z(x_{\rm cart}dy_{\rm cart}-y_{\rm cart}dx_{\rm cart})\) in the original Cartesian coordinates. Its period on the core agrees with the ambient primitive \(\alpha\). The difference is therefore exact on the tube by retraction onto the core. Integrate \(\beta\) for all the raw actions below. On a closed path its integral equals that of \(\alpha\).

Along a half itinerary the identity
\[
 (a-F_\delta)dt-h\,d\phi=(a-G_\delta)dt-h\,d\psi+d(hS_h-S)
\]
gives the exact action
\[
 j_\delta(h,\phi)=-P+U_0(h_1)
             +\frac{k}{2}\bigl(3+\cos 2\phi+\delta(2+\sin2\phi)\bigr),
 \qquad U_0(H)=\int_{e-\ell}^e W(v,H)\,dv-Hg(H).
\]
Indeed the endpoint term at the next entrance is \(U_0(h_1)\), the \(d\psi\) term is zero and the pulse's odd term integrates to zero. The full raw action \(J^{\rm act}_\delta\) is \(j_\delta+j_\delta\circ M_\delta\) in the centered coordinates, since the action is periodic in the removed \(\pi n\) angle. It includes the physical gaps and the endpoint terms.

Write \(H_{\max}=\max|h|\) on the same enlarged interval. The derivative of \(U_0\) in scaled height is \(-h(g^\circ)'(x)\), so its absolute value is at most \(H_{\max}p\). Define
\[
 V_1=H_{\max}p(1+2b)+k,\quad V=(1+C)V_1,\quad
 D_1=H_{\max}pb+\frac{3k}{2},\quad D_2=2D_1+V_1U .
\]
The old half action has derivative norm at most \(V_1\) and the old full action derivative at most \(V\). The half-action change at a fixed input is at most \(D_1\delta\). Comparing the second half on the old and new first-half outputs gives a full change at most \(D_2\delta\), uniformly on the disk. The same segment control as for the return applies to the old half action here.

For the common center the old action is
\[
 -2P+\ell L^2\frac{1+3q_*^4}{1-3q_*^2}+\epsilon I+2k
 <-\frac{535}{512}P.
\]
In fact \(L^2\le81a/128\), \(q_*^2<1/12\), \(\epsilon I\le P/16\), and \(2k\le P/32\). The ratio in the formula is less than \(49/36\). The frozen \(r\le P/(32V)\) thus gives \(J^{\rm act}_0<-519P/512\) everywhere on \(\mathcal D\).

Take the lead's explicit choice
\[
 \delta=\min\!\left\{\frac18,\ r,\ \frac{mr}{4E},\
                     \frac{P}{128D_2},\ \frac{1}{4pb}\right\}>0 .
\]
The constraints give the collar and guard estimates above, a lifted full return error at most \(mr/4\) and an action error at most \(P/128\). Hence the linear homotopy of old and trial displacements stays at least \(mr/2\) from zero on \(\partial\mathcal D\). The trial degree is \(-1\), and the **whole disk** satisfies \(J^{\rm act}_\delta<-515P/512\). The lift is the same as in the reference comparison. In particular \(m\le\|A\|\le1+C^2\), and the cut \(r\le1/[4(1+C^2)]\) gives \(\|R_\delta(z)-z\|\le5/16\) for every \(z\in\mathcal D\). Thus no other angular winding occurs at physical fixed points within this disk.

## Changed return and explicit closed orbit

At the old center the first trial kick is \(k\delta\), and the centered angular drift \(\gamma=g(h_*+k\delta)-g(h_*)\) satisfies \(-1/4\le-pb\delta\le\gamma<0\). The second kick is \(k(-\sin2\gamma+\delta\cos2\gamma)>0\). The normalized height displacement of the trial return there exceeds \(b\delta\), whereas the reference return fixes the center.

The trial has an exact fixed point with \(h=h_*\) and \(\phi=\pi/2+\tfrac12\arctan\delta\), strictly inside the disk since \(\delta\le r\). On this phase \(\sin2\phi=\delta\cos2\phi\), and each half kick vanishes. The half drift is the original \(-\pi n\). During either visit its \(h-h_*\) excursion is the old excursion divided by \(\sqrt{1+\delta^2}\), by the intermediate-time formula. The two halves close with winding \((-1,-n)\) in double-base and angle units. Monotone base time forces any earlier repeat to have a base shift of \(-\ell\) on the lift. That deck shift would reverse \(h\), which is positive throughout the orbit. The full return is therefore its first period.

The kick slope at the shifted phase in scaled coordinates is \(-2b\sqrt{1+\delta^2}\). The shear derivative is still \(u<0\). The half derivative has determinant one and trace \(2-2bu\sqrt{1+\delta^2}>2\). The full derivative is its square, so the shifted orbit is hyperbolic.

At the shifted orbit the exact trial action exceeds the old center action by \(k(1+2\delta-\sqrt{1+\delta^2})\), a positive amount smaller than \(2k\delta\le k/4\le P/256\). Its action is \(<-533P/512\). Dividing by the positive physical period gives the corresponding strictly negative invariant mean on the trial boundary. This tests one finite graph and the reference disk through two visits. A positive least invariant mean on another enclosing boundary remains an independent existence question.
