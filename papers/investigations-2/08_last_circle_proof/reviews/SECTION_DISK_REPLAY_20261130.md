# Independent replay of the marked section disk

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. This is the bounded E-D execution packet of `SP4-LCP-SECTION-DISK`. The request specifies GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable. Reading checkout `01ac1ed919b0`. SHA-256 prefixes are `a550098a0141` for request revision 1, `45bb2a172600` for the azimuth calculation, `db148feb3520` for the base-window calculation and `c996b8af0944` for the azimuth handoff. The smooth embedded collar, exact prepared germ and known compact ball are shared geometric inputs. The disk, winding and action estimates below are analytic checks on those inputs with two complete visits. [Frozen E-D request](../research-progress/handoffs/REQUEST_SECTION_DISK_20261130.md) · [Azimuth equations (1)–(11)](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md) · [Base-window input](../notes/BASE_WINDOW_RETURN_20261130.md) · [Azimuth handoff](../continuation-notes/AZIMUTH_WINDOW_AND_HYPERBOLIC_RETURN_20261130.md)

## Reference disk and return

Use the \(L\) sheet of the smooth marked Riemannian puncture. On the normal double cover set \(f=\rho^2/2-z^2\), \(h=z\rho^2\), \(\phi=\arg(x+iy)\) in the product orientation \(dt\wedge dx\wedge dy\wedge dz\). The original self-dual form is \(\Omega=dt\wedge df+d\phi\wedge dh\). The deck involution shifts \(t\) by \(\ell\) and reverses \(h,\phi\). The exact graph \(f=F(t,\phi,h)\) has smaller \(f\) on the compact side. Its outward volume is \(-J\,dt\wedge d\phi\wedge dh\), with \(J>0\) as in azimuth equation (3). Pullback of \(\Omega\) gives \(F_\phi\,dt\wedge d\phi+F_h\,dt\wedge dh+d\phi\wedge dh\). Thus the field defined by \(\iota_K\nu=\Omega|_{TH}\) has \(dt(K)=-1/J\) and its paths obey \(d\phi/dt=-F_h, dh/dt=F_\phi\). The decreasing traversal of \(2\ell\) uses both positive-sheet visits. Since the deck mate is on the negative sheet, the positive guarded sheet projects injectively. These coordinates use the exact flat product model in the prepared tube. [Taubes, §1, equations (1.1)–(1.2), p. 222](https://arxiv.org/pdf/math/9901142#page=2) · [Prepared embedded boundary and physical clock](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md#passage-and-return-in-physical-coordinates)

Write \(h(q)=L^3q(1-q^2)\), \(F_L(h)=L^2(1-3q^2)/2\), \(h_-=h(6/25)\), \(h_+=h(3/10)\), and \(k=\lambda I\). The source condition \(4k<d\) puts \(J_h=[h_--4k,h_++4k]\) strictly in the positive guard, where \(0<q<1/\sqrt3\). Let \(b=k/L^3\), \(g=g_L\) in azimuth equation (5) and \(g(h_*)=-\pi n\) at the unique resonance \(q_*\in(1/4,2/7)\). The resonance equation is \(m_L(q_*)=n+\eta\). The strictly increasing \(m_L\) gives \(m_L(1/4)=nR/L<n+\eta\) and \(m_L(2/7)=91nR/(74L)\ge 364n/333>n+\eta\), using \(L\le9R/8\), \(n\ge1\) and \(\eta<1/256\). Start on each successive lift with centered coordinates \(u=(x,y)=((h-h_*)/L^3,\phi-\pi/2+j\pi n)\) at the \(j\)-th entrance. The actual angles remain real on the lift. Define \(G(x)=g(h_*+L^3x)-g(h_*)\). The one-half map and the full double return in these coordinates are
\[
 T(x,y)=(x_1,y+G(x_1)),\qquad x_1=x-b\sin(2y),\qquad R_0=T\circ T .
\]
The sine and cosine are identical on both centered lifts since \(n\) is an integer. Every starting \(h\in[h_-,h_+]\) has total height variation at most \(2\sqrt2 k<4k\) through the two visits by equation (4). Applied up to any first guard exit, this yields the actual complete paths and the intermediate sections used in \(T\circ T\).

For \(q_+=q(h_++4k)\), the frozen maxima in scaled height and the height maximum are
\[
 \begin{aligned}
 p&=\frac{3\ell}{L}\frac{1+3q_+^2}{(1-3q_+^2)^3},&
 s&=\frac{36\ell}{L}\frac{q_+(2+3q_+^2)}{(1-3q_+^2)^5},&
 h_{\max}&=h_++4k .
 \end{aligned}
\]
Indeed \(q_x=(1-3q^2)^{-1}\), and differentiating \(g=-3\ell q/[L(1-3q^2)]+\pi\eta\) gives negative first and second derivatives in \(x\). Their absolute values increase with \(q>0\). The kick shear in \(T\) has Jacobian norm at most \(1+2b\) and Hessian norm at most \(4b\). The drift shear has corresponding bounds \(1+p\) and \(s\) in \(J_h\). Thus \(\|DT\|\le C=(1+p)(1+2b)\), \(\|D^2T\|\le H=4b(1+p)+s(1+2b)^2\), and \(\|D^2R_0\|\le H_2=H(C^2+C)\) on the reference disk. These are Euclidean operator norms, using the bilinear operator norm for Hessians. The estimates use the intermediate heights and the kicked heights in \(J_h\).

At the center \(M=DT(0)=\left(\begin{smallmatrix}1&-2b\\G'(0)&1-2bG'(0)\end{smallmatrix}\right)\) has determinant \(1\) and trace greater than \(2\). For \(A=M^2-I_2\), where \(I_2\) is the identity matrix, \(\det A=4-(\operatorname{tr}M)^2<0\). The least singular value of \(A\) is at least \(m=|\det A|/\|A\|_F>0\) by the product of the two singular values and the Frobenius bound for the larger one. Set \(B_1=h_{\max}p(1+2b)+k\) and \(V=(1+C)B_1\), the action bound verified below. The prescribed radius is
\[
 r=\min\left\{\frac{\min\{h_*-h_-,h_+-h_*\}}{2L^3},\ \frac1{4(1+C^2)},\ \frac{m}{2H_2},\ \frac{P}{32V}\right\}>0.
\]
Let \(D_r=\{u:|u|\le r\}\) in the Euclidean \((x,y)\) section. Its entry heights lie strictly in the old band. The Taylor bound along each radius is
\[
 |R_0(u)-u-Au|\le \tfrac12 H_2 |u|^2\le \tfrac14 m|u|.
\]
It gives \(\left|R_0(u)-u\right|\ge 3m|u|/4\) on \(D_r\), including \(3mr/4\) on the boundary. The upper bound is \(|R_0(u)-u|\le (1+C^2)|u|\le1/4\), since \(R_0(0)=0\). The straight homotopy from the reference displacement to \(Au\) avoids zero on \(\partial D_r\), so its displacement winds once negatively when \(\partial D_r\) is oriented counterclockwise in \((x,y)\). The reference center is the unique zero of this lifted displacement on \(D_r\).

## Whole-disk action in one primitive

Use the tube representative \(\alpha_0=(a-f)dt-h\,d\phi\), where \(a=P/\ell\). It is smooth across the axis since \(h\,d\phi=z(x\,dy-y\,dx)\), descends through the deck map, and has the same core period as the original ambient primitive. Their difference is exact on the tube, which retracts to the core circle. A cutoff of this exact potential gives a single ambient representative equal to \(\alpha_0\) near the compact set of paths on both surfaces. This fixes the gauge for comparisons of raw open-segment actions.

Write \(W=F_L+\epsilon B(t)(1+h/L^3)\) and \(S(t,h)=\int_e^tW(v,h)\,dv\) during a half turn. With \(\psi=\phi+S_h\) and the added height denoted by \(F-W\), the primitive on the graph is
\[
 \alpha_0=(a-(F-W))\,dt-h\,d\psi+d(hS_h-S).
\]
The phase \(\psi\) is constant along the complete half path. The integral of the odd part \(B(t)(t-c)/w\) vanishes, and the endpoint term uses the actual outgoing height \(h_1=h_*+L^3x_1\). Thus the exact half action is
\[
 \mathcal B_0(u)=-P+\mathcal E(h_1)+\frac{k}{2}(3-\cos2y),\qquad
 \mathcal E(h)=\int_{e-\ell}^e(W-hW_h)(t,h)\,dt .
\]
In particular \(\mathcal E'(h)=-h\,g'(h)\). Its derivative in scaled height has absolute value at most \(h_{\max}p\). The kick and the cosine give \(\|D\mathcal B_0\|\le h_{\max}p(1+2b)+k=B_1\). The full raw integral \(\mathscr A_0=\mathcal B_0+\mathcal B_0\circ T\) has \(\|D\mathscr A_0\|\le V\) all along each radius of \(D_r\).

At the center the half-map preserves the entrance height and its centered angle. The complete path closes with \(\Delta t=-2\ell\) and \(\Delta\phi=-2\pi n\). Its action is
\[
 \mathscr A_0(0)=-2P+\ell L^2\frac{1+3q_*^4}{1-3q_*^2}+\epsilon I+2k
  < -\frac{535}{512}P .
\]
Here \(L^2\le81a/128\), \(q_*^2<1/12\), \(\epsilon I\le P/16\) and \(2k\le P/32\). Consequently \(\mathscr A_0(u)\le\mathscr A_0(0)+Vr<-519P/512\) throughout \(D_r\). This bound uses the full reference paths even at starting points that do not close.

## Finite comparison on the prescribed graph

For a continuous comparison return \(R_\delta\) through both guarded visits in the same lift, a return error strictly below \(3mr/4\) on \(\partial D_r\) preserves the winding by a straight homotopy. Nonzero winding forces a zero of \(R_\delta-\mathrm{Id}\) in the open disk, since an everywhere nonvanishing displacement on the disk has a null-homotopic boundary loop. Such a zero closes in the quotient with the specified winding. A uniform upward change of raw action strictly below \(519P/512\) on \(D_r\), measured in the common primitive, gives negative action at that zero. Both estimates concern the actual comparison paths through the two visits. The physical time is always the positive finite integral of the comparison clock along its own trajectory.

For the prescribed trial, the added term \(\delta\lambda B(2+\sin2\psi)\) depends on the same phase. Its height contribution in either half is \(\delta b\cos2y\) in scaled units, and the drift is evaluated at that new outgoing height. The phase identity and the change of primitive above hold on the entire trial visit and subsequent gap. The raw half action adds \(\delta k(2-\sin2y)/2\) to the explicit cosine expression and evaluates \(\mathcal E\) at the new height. For \(0<\delta\le1/8\), the total unscaled height variation is at most \((2\sqrt2+2\delta)k<4k\), so the first-exit argument again proves completeness through the guard. Using the old collar field and cutoffs, the additional collar height is
\[
 \delta\lambda B\left((1-\theta)2\chi+\theta\frac{2+\sin(2\psi)}{1+|h|/L^3}\right)
\]
on the positive sheet and its deck pullback on the other sheet. This is nonnegative and at most \(3\delta\lambda\). The old azimuth addition is bounded by \((3+\sqrt2)\lambda\), so the combined additions are less than \(5\lambda<s_c/4\). The base-window graph has height \(s_2<s_c/4\). The trial therefore stays in the embedded collar with the same compact side convention. Flatness and the old cutoffs give a smooth graph. The vertical flow in the collar takes the known reference ball to the larger trial ball by the source construction. The graph remains disjoint from the protected disk, zero set and cap.

For the same incoming coordinates the half map and half raw action errors are at most \(\delta U\) and \(\delta Q\), respectively, where
\[
 U=b(1+p),\qquad Q=h_{\max}p b+3k/2.
\]
The second entrance arguments and the straight segment joining them have unscaled heights within \((1+\delta)k\) of the old interval. The reference kick of any point on this segment stays within \((2+\delta)k<4k\) of the old interval, so the \(C,B_1\) derivative bounds apply to that segment. Comparing the two full returns and the two full raw actions gives
\[
 E=(1+C)U,\qquad D_2=2Q+B_1U,\qquad
 \sup_{D_r}|R_\delta-R_0|\le\delta E,\qquad
 \sup_{D_r}|\mathscr A_\delta-\mathscr A_0|\le\delta D_2 .
\]
The lead's explicit amplitude \(\delta=\min\{1/8,r,mr/(4E),P/(128D_2),1/(4pb)\}\) is positive. It gives a trial boundary displacement at least \(mr/2\). Since \(m\le\|A\|\le1+C^2\), the trial displacement is at most \(5/16\) on \(D_r\) in the centered lift. The trial action throughout \(D_r\) is \(<-515P/512\). This choice also changes the return at the reference center. The first new scaled height is \(\delta b>0\) and the new centered phase \(G(\delta b)\) lies in \([-1/4,0)\). The next trial kick \(-b\sin(2G(\delta b))+\delta b\cos(2G(\delta b))\) is positive. The center is therefore moved by the full trial return, while winding \(-1\) supplies a fixed point in the disk interior.

At that fixed point the path returns after the two visits with the prescribed base and azimuth winding and a strictly negative closed action. It is simple because \(t\) decreases strictly and the positive guard excludes a deck identification after one visit. Its elapsed-time probability yields a strictly negative invariant mean on the entire trial boundary. These conclusions pertain to the two embedded replacement surfaces on the same marked prepared puncture.
