# A base-dependent change at the disk joint and the return of the original winding

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Lead thread configured as GPT-6.2 Astra/ultra, input `797cedb6ec4a`. This calculation concerns one embedded ball in the original smooth marked Riemannian puncture. The geometry and the action received separate bounded readings. [Issued packet](../research-progress/handoffs/REQUEST_BASE_WINDOW_RETURN_20261130.md) · [Independent action replay](../reviews/BASE_WINDOW_RETURN_REPLAY_20261130.md)

**Result.** One outward change at a short interval of base positions moves an open part of the rounded disk joint and intersects every phase of the two previously exhibited periodic families. On the replacement, both of their old torus labels now have irrational return rotations. The original winding \((-1,-n)\) closes on a nearby torus in the altered face, with action \(<-551P/512\). The old \(R/7\) winding also closes at a nearby label. In fact both tested bands carry negative invariant probabilities at every label, including the irrational ones. These measures settle the whole-boundary sign for this ball.

## The compact side and one base window

Start with the actual displaced ball \(V_1\), \(H_1=\partial V_1\), the enclosed spanning disk \(\Delta\) and the complete twisted zero circle \(Z\subset\operatorname{int} V_1\). Keep the ambient pole \(p\), signed coefficient \(u\in\Lambda^-_p\) in the inverted frame, original self-dual \(\Omega=d\alpha\), its Riemannian preparation, standard end, marked cap with line and attaching collar, and outward orientation. The exact twisted double cover has base \(t\bmod 2\ell\) and deck map \((t,x,y,z)\mapsto(t+\ell,x,-y,-z)\). Put \(\rho^2=x^2+y^2,\ N^2=\rho^2+z^2,\ q=|z|/N\), and \(\phi=\arg(x+iy)\). The handoff fixes \(P=\int_Z\alpha>0,\ a=P/\ell,\ R=12\ell/(13\pi n),\ R^2\le a/2\), and \(L=R+\delta\le9R/8\). On the retained shell the graph of \(H_1\) is \(N=R+\delta\beta(q)\), round of radius \(R\) for \(1/8<q<1/6\) and of radius \(L\) for \(1/5\le q\le3/5\). The cap-free exact chart contains \(N\le2R\). [Original handle and rounding](SWEPT_TUBE_BALL_20261130.md) · [Input displacement and its clearance](DISPLACED_LATITUDE_20261130.md)

Choose an actual shell-side seam of the old rounding. To locate a connected path to the adverse band, take a fiber of the tube and follow the increasing-\(z\) meridian from the equatorial attaching center, at its own azimuth. The center lies strictly inside the ball. The entire meridian above the old closed footprint (\(q<1/8\) on \(N=R\)) lies on the retained shell up to the first earlier displacement at \(q=1/6\). Take the last point where the retained round germ fails before \(q=1/8\). It is a limit of that face in the smooth rounded joint. Continue along \(N=R+\delta\beta(q)\) from this seam to \(q=2/3\). Choose an interior point of the rounded patch close enough to the seam that a short joining arc lies in \(3R/4<N<5R/4\) and spans less than \(\ell/32\) in the base. Let \(t_0\bmod\ell\) be this rounded point's base coordinate. The attaching longitude itself is already interior. The part being moved here is the actual boundary of the disk attachment.

Let \(w=\ell/8\), \(d(t)=\operatorname{dist}_{\mathbb R/\ell\mathbb Z}(t,t_0)\), and \(B(t)=b(2-2d(t)/w)\), where \(b\) is the flat step in the [input construction](DISPLACED_LATITUDE_20261130.md#one-deformation-of-the-known-compact-side). It satisfies \(b(x)+b(1-x)=1\). The bump is one for \(d\le w/2\) and positive precisely for \(d<w\). On the double cover it includes both lifts and
\[
 I=\int_0^{2\ell}B(t)\,dt=3w=3\ell/8.
\]
Fix a smooth radial cutoff \(\chi\) equal to one on \([3R/4,5R/4]\), supported in \((R/2,3R/2)\), with values in \([0,1]\). Use the height factor \(B(t)\chi(N)\) on \(H_1\), extended by zero outside the tube. Its positive set contains the seam-crossing arc, the meridian up to \(2/3\), and all azimuths across the band \(1/8<q\le2/3\) over the open window. On the lift containing the seam arc, this component reaches every azimuth of both test bands. The other lift has the same height prescription, as does any additional piece of the original handle in the window.

## A single outward collar of the actual boundary

Use Taubes's exact tube functions \(f=\rho^2/2-z^2,\ h=z\rho^2\), with original form \(\Omega=dt\wedge df+d\phi\wedge dh\). In the tube the ambient primitive equals \((a-f)dt-h\,d\phi\) up to an exact differential. This is fixed by its core period \(P\). Let \(D=\rho^2+4z^2\). Away from the polar axis, the \((\rho,z)\)-Jacobian of \((f,h)\) is \(\rho D\), \(\nabla f\cdot\nabla h=0\) and \(\partial_f|_{t,\phi,h}=\nabla f/D\). On a round shell
\[
 \partial_f N=\frac{1-3q^2}{N(1+3q^2)} .
\]
It is positive on open neighborhoods of both closed bands below. [Taubes, (1.1)–(1.2), p. 222](https://arxiv.org/pdf/math/9901142#page=2) · [Marked exact preparation](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md)

Prescribe the ambient collar field \(Y=(1+|h|/L^3)\partial_f\) near the bands
\[
 U_R:\quad N=R,\quad 7/50\le q\le3/20,\qquad
 U_L:\quad N=L,\quad 6/25\le q\le3/10 .
\]
Their closures have room within the respective round germs. Use slightly larger neighborhoods separated from every other sheet of \(H_1\) and from \(h=0\). Glue \(Y\) there into an extension of the outward unit normal of \(H_1\) (scaled by \(1/R\)) using smooth cutoffs equal to one in neighborhoods of those closed bands and zero near the joint. The outward transverse half-space is convex at every point of \(H_1\). The prescription is invariant under the deck map, which reverses both \(h\) and \(\phi\). At the actual rounding it moves in the outward normal direction.

Denote the signed flow collar by \(C(x,s)\), with \(C(x,0)=x\in H_1\). Fix a closed collar of half-width \(s_c>0\) on which \(C\) is embedded, misses the compact disk, zero set and protected cap, and stays in the prescribed exact-field neighborhoods on both bands. Such a joint width is positive. Transversality gives local flow coordinates, and any collisions at widths tending to zero would converge by compactness to the same boundary point and contradict those coordinates. Shrink by the minimum of the positive exit times from the larger open neighborhoods of the two compact bands. For a definite width one can take half the supremum of the admissible half-widths bounded by \(R^2\), with the fields and neighborhoods fixed. The disk is compact in the interior, including the core of the old handle. These clearances concern the actual smooth compact side, including any nearby return of a handle face.

Choose \(j\) to be the first positive integer for which
\[
 \eta=\sqrt2\,2^{-j}<1/256,\qquad
 \epsilon=\frac{2\pi L^3\eta}{I}<s_c/4,\qquad
 \epsilon I\le P/16 .
 \tag{1}
\]
All three bounds hold eventually. For this one amplitude the new boundary is
\[
 H_2=\{C(x,\epsilon B(t(x))\chi(N(x))):x\in H_1\}.
\]
The new compact side \(V_2\) is \(V_1\) together with the outward collar slabs up to this graph. A smooth vector field \(B(t(x))\chi(N(x))\psi(s)\partial_s\) in collar coordinates, with \(\psi=1\) for \(|s|\le s_c/2\) and zero near the ends, realizes the graph at time \(\epsilon\). Its flow composed with the old ball parametrization gives a parametrization of \(V_2\). In particular \(Z\subset\operatorname{int}V_1\subset\operatorname{int}V_2\). All boundary evaluations below use the physical metric and the original form at the new points.

## Actual phase coverage

Write \(s=t/(2\ell),\ v=\phi/(2\pi)\). On the old \(R/7\) torus the winding magnitude is \(p_7/k=91n/184\) in lowest terms. Its phase is \(k v-p_7s\bmod1\). On the old \(L\) torus with winding \(n\) the phase is \(v-ns\bmod1\). At **every** base point with \(d(t)<w\), the entire azimuthal circle of each torus moves into \(\operatorname{int}V_2\). Each phase map restricts surjectively to that azimuthal circle. Every old periodic orbit therefore loses an open arc. The positive-height portion of each old orbit occupies exactly \(2w/\ell=1/4\) of its original physical period, since its old \(t\)-speed is constant. At \(d(t)>w\) the old germ on those tori remains. The compact support on their labels has phase image the entire circle.

The original \(N=R,\ q=1/4\) torus and the old \(R\)-critical torus are already strictly inside \(V_1\). The new window displaces the corresponding directions on \(H_1\) itself. It also crosses the critical latitude of the \(L\)-plateau. For either \(r=R,L\) the old round normalized density is \((1+3q^4)/2+(a/r^2)(3q^2-1)\). It increases between its negative value at \(1/4\) and positive value at \(1/\sqrt3\), since \(a/r^2\ge128/81\). Both critical latitudes therefore lie below \(3/5\) on the current plateau. This coverage assertion needs no periodicity at the critical level. [Old latitude tests](DISPLACED_LATITUDE_20261130.md#coverage-on-the-old-shell)

## Return map and physical time on the replacement

Use the positive sheet of either band, with reference radius \(r=R\) or \(L\). Label a transported torus by its starting value \(h=r^3q(1-q^2)>0\). This is strictly increasing in the relevant \(q\). The label \(q\) refers to \(H_1\); along a new characteristic the physical latitude generally varies with \(t\). Set \(F_r(h)=r^2(1-3q^2)/2\). On the new surface the exact collar prescription integrates to
\[
 f=F(t,h)=F_r(h)+\epsilon B(t)(1+h/L^3),\qquad
 F_r'(h)=-\frac{3q}{r(1-3q^2)} .
 \tag{2}
\]
Here \(t,\phi,h\) are fixed by the collar flow on this band. Pulling back \(\Omega\) gives \((F_h\,dt+d\phi)\wedge dh\). For the physical clock the ambient volume in \((t,f,\phi,h)\) is \(D^{-1}dt\wedge df\wedge d\phi\wedge dh\). The outward conormal \(df-F_tdt-F_hdh\) has squared norm \(D+F_t^2+\rho^2D F_h^2\). Hence the outward induced volume and physical vector field are
\[
 \nu=-J\,dt\wedge d\phi\wedge dh,\quad
 J=\frac{\sqrt{D+F_t^2+\rho^2D F_h^2}}{D},\qquad
 K=\frac{-\partial_t+F_h\partial_\phi}{J},
 \qquad T(h)=\int_0^{2\ell}J(t,h)\,dt .
 \tag{3}
\]
The quantities \(D,\rho\) are evaluated on (2). In particular \(t\) decreases strictly and \(T(h)>0\) is the physical time for one decreasing traversal of the double base. A fixed \(h>0\) gives an entire invariant torus. Its deck mate lies at \(h<0\), so its positive sheet represents the quotient torus injectively.

Integrating \(d\phi/dt=-F_h\) over that traversal gives the section map
\[
 v\longmapsto v-m_r(q)+\eta\pmod1,\qquad
 m_r(q)=\frac{3\ell q}{\pi r(1-3q^2)} .
 \tag{4}
\]
On the transported \(R/7\) label and on the transported \(n\)-return label the old \(m_r(q)\) is rational. In both cases (1) makes the new rotation irrational. None of the characteristics on either of those labels closes.

For the same winding \((-1,-n)\), seek \(m_L(q)=n+\eta\). Strict monotonicity, the old solution \(q_\delta\) to \(m_L(q_\delta)=n\), and \(R=12\ell/(13\pi n)\) give
\[
 q_\delta< q\le\frac{L}{4R}(1+\eta/n)
       <\frac{2313}{8192}<\frac27,\qquad q^2<1/12 .
\]
Indeed \(q/(1-3q^2)=4L(1+\eta/n)/(13R)\) there, and the left side at the stated upper bound is at least the right side. This is in the interior of \(U_L\). Every starting phase at this label closes simply after \(T(h)\), with \((\Delta t,\Delta\phi)=(-2\ell,-2\pi n)\). On \(U_R\), \(m_R(3/20)=195n/373>91n/184+\eta\). There is also a unique \(q\in(1/7,3/20)\) restoring the original \(R/7\) winding. Its first period is \(kT(h)\).

## Sign and its implication for the whole boundary

In the displayed primitive the segment integral for one double-base traversal on any of the tested tori is
\[
 \begin{aligned}
 A(h)&=-2P+2\ell F_r(h)+\epsilon I(1+h/L^3)+2\pi h(m_r(q)-\eta)\\
     &=-2P+\ell r^2\frac{1+3q^4}{1-3q^2}+\epsilon I .
 \end{aligned}
 \tag{5}
\]
The \(h\)-dependent contribution of the height cancels the change in winding because \(\epsilon I/L^3=2\pi\eta\). For an open segment a change of primitive adds an endpoint term. For the simple restored \(n\) orbit this integral is a closed action. By \(L^2\le81a/128,\ q^2<1/12\), and (1),
\[
 \oint\alpha=A(h)
 <\left[-2+\frac{81}{128}\frac{49}{36}+\frac1{16}\right]P
 =-\frac{551}{512}P .
 \tag{6}
\]
Its uniform physical-time probability has mean \(A(h)/T(h)<0\). The independent replay also bounds \(T(h)\) by \(326\ell/(73R)+\pi/128+13P/(15R^2\ell)\) for the specified pulse, using \(I=3\ell/8\) and \(\int_0^{2\ell}|B'|=4\). More generally \(J(t,h)\,dt\,d\phi/(2\pi T(h))\) is an invariant probability on **each** torus in the two bands, by (3). Its mean is (5) divided by \(T(h)\) in every exact gauge. Throughout both bands \(q\le3/10\) implies \((1+3q^4)/(1-3q^2)<10/7\); hence \(A(h)<-463P/448\). The two irrational rotations themselves carry negative invariant probabilities. A boundary primitive on \(H_2\cong S^3\) differs from the ambient restriction by an exact differential, so all these mean signs are intrinsic.

For the physical step \(\tau=T(h)\) of (6), every cell meeting its torus has an actual self-transition of action (6) in a cover containing all realizable edges and overlap memberships. At any other step \(\tau>0\), the same invariant probability averages the raw segment action to \(\tau A(h)/T(h)<0\). The orbit stays entirely on the replacement. The unknown trace on other handle faces and the rounding cannot raise this upper bound on the least action. The original marked puncture may still admit another enclosing ball with positive least action. [Independent return and clock calculation](../reviews/BASE_WINDOW_RETURN_REPLAY_20261130.md) · [Dated handoff](../continuation-notes/BASE_WINDOW_AND_CONSERVED_LEVELS_20261130.md)
