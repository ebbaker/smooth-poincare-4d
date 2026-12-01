# QAF-E44 · A Hamiltonian height bound from the full marked exit action

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. B19/B20 bounded analytical test. The [request](REQUEST_E44_ACTION_GENERATOR_20261201.md) assigns GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable to this writer. Baseline d3fa7e63d60a, request blob 9fda9a9c3888, [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) 472a0bb38806, [E34](RETURN_E34_TRANSIT_REPLAY_20261201.md) 888a900b133d and [E32](RETURN_E32_EXIT_GENERATOR_20261201.md) 9efb743bc7fc.

For the E38 native comparison, assume full smooth boundary-relative traversal in the fixed \(J\times\overline B_L\), \(J=[-T,T]\), with marked exit \(\psi=\mathrm{id}\) off \(B_l\), \(l<L\). Let \(A_+=\max S\) and \(A_-=-\min S\) for the side-zero exit action. In a standard comparator prism with available upward and downward \(I\)-heights \(h_+,h_->0\), the strict conditions
\[
 A_+<2T h_+,\qquad A_-<2T h_-
\]
suffice for a smooth positive graph competitor supported inside that prism and realizing the exact marked exit. This permits turning in physical \(t\) on the actual trace and negative \(P_y\) for its exit. The traversal and the two action margins are unmeasured for the selected native member.

## The characteristic action in the physical marking

Use the positive real Cartesian chart of E38 with
\(\lambda=I\,dt+\eta\), \(I_0=s^2/2\), \(\eta=(x\,dy-y\,dx)/2\),
\(\omega=dx\wedge dy\), and cut orientation \(dt\wedge\omega\).
Write \(a=j_s^*A'\) for the actual cut primitive and \(b=da\).
The E38 collars give the literal primitive \(I_0dt+\eta\) near the
side and both faces. In full traversal the positively directed
characteristic field \(X\) satisfies \(\iota_X b=0\). The flow pulls
\(b\) back to the entrance \(\omega\), including under the
label-dependent hit time, since the extra derivative is in the kernel.
Thus \(\psi^*\omega=\omega\), and \(\psi\) extends smoothly to the
plane by the identity.

For a characteristic \(\gamma_z\) from \((-T,z)\) to
\((T,\psi(z))\), let \(\mathcal A(z)=\int_{\gamma_z}a\).
Differentiate the integral in a smooth parametrization on a fixed
parameter interval. The interior variation contracts \(b\) with the
characteristic, so it is zero. The moving endpoints give
\[
 d\mathcal A=\psi^*\eta-\eta .
\]
In the side germ the trajectory is a standard vertical segment
with action \(2TI_0\). Consequently
\[
 S(z)=\mathcal A(z)-2TI_0,\qquad dS=\psi^*\eta-\eta .
\]
This formula holds regardless of the sign of \(dt(X)\) inside the
box. If boundary face primitives are changed, the endpoint restrictions
enter the derivative and an arbitrary exact gauge adds its difference
of endpoint values to \(\mathcal A\). Under E38's literal germs the
subtraction above agrees with the side-zero normalization. Smooth
full traversal and compactness make \(S\) bounded. The complement of
\(B_l\) is connected, and \(dS=0\) there, so \(S=0\) off \(B_l\).
In the traversal coordinates the signed integral of \(a\wedge b\)
is the area integral of \(\mathcal A\). Since the cut primitives agree
off the box, \(\int_{B_L} S\,\omega\) is the helicity difference from
the E38 comparator and is zero for its exact Hopf scalar input.
This fixes the mean and leaves both extremal margins to be checked.
[Full flight-action and orientation replay](RETURN_E34_TRANSIT_REPLAY_20261201.md#action-of-the-full-exit)

## Dilation and initialization

Let \(D_\lambda z=\lambda z\) and \(\psi_\lambda=D_\lambda\psi D_\lambda^{-1}\).
Because \(D_\lambda^*\omega=\lambda^2\omega\), \(\psi_\lambda\) preserves
\(\omega\). For the Euler field \(E=x\partial_x+y\partial_y\), its
Eulerian velocity and contraction are
\[
 V_\lambda=\partial_\lambda\psi_\lambda\circ\psi_\lambda^{-1}
     =\lambda^{-1}\big(E-(\psi_\lambda)_*E\big),\qquad
 \iota_{V_\lambda}\omega=\frac{2}{\lambda}
           \big(\eta-(\psi_\lambda^{-1})^*\eta\big).
\]
Since \(D_\lambda^*\eta=\lambda^2\eta\), one has
\(S_\lambda(z)=\lambda^2 S(z/\lambda)\) with
\(dS_\lambda=\psi_\lambda^*\eta-\eta\), and hence
\[
 H_\lambda(z)=\frac{2}{\lambda}S_\lambda(\psi_\lambda^{-1}z)
             =2\lambda S\big(\psi^{-1}(z/\lambda)\big).
\]
It has \(dH_\lambda=\iota_{V_\lambda}\omega\) and side constant zero,
because \(\psi_\lambda=\mathrm{id}\) and \(S_\lambda=0\) off
\(B_{\lambda l}\). For \(u=\lambda^2>0\), the Hamiltonian per unit \(u\)
is
\[
 K_u(z)=S\big(\psi^{-1}(z/\sqrt{u})\big),\qquad
 -A_-\le K_u\le A_+ .
\]
The use of \(\psi^{-1}\) is forced by the Eulerian derivative. An
endpoint of a shrinking support does not supply spatial \(C^1\)
convergence to the identity in general. Only positive \(\lambda\) is
used here.

Choose \(\rho\) with \(l<\rho<L\). A genuine smooth area-preserving
initial path from the identity to \(\psi\), with common compact support
in \(B_\rho\), follows even with ordinary traversal. Use a smooth
orientation-preserving chart \(B_\rho\to\mathbb R^2\), for example
\(z\mapsto z/(\rho^2-|z|^2)\). The conjugated map is identity near the
boundary of some closed square containing its support. Smale's
Theorem B supplies a continuous path in spatial \(C^r\), \(r\ge1\),
of smooth diffeomorphisms of this square fixing a neighborhood of
its boundary, from the identity to the conjugate. Extend each map by
identity to the plane during the path construction. Choose finitely
many successive values on the path close enough in \(C^1\) that their
linear interpolants have invertible, positive derivatives. This is
possible by compactness of the path and a uniform positive lower
bound on the least singular value on the square. Each interpolant is
a proper local diffeomorphism of \(\mathbb R^2\) and thus a
diffeomorphism by the covering property and simple connectivity.
Using smooth ramps stationary near their endpoints gives a jointly
smooth path. Its support is contained in the fixed square, whose
inverse chart image is compact in \(B_\rho\). This argument only uses
the relative square theorem in its \(C^1\) path sense.
[Smale, *Diffeomorphisms of the 2-sphere*, Theorem B, p. 621](https://doi.org/10.1090/S0002-9939-1959-0112149-8) ·
[Primary text transcription](https://doczz.net/doc/8562804/diffeomorphisms-of-the-2)

Pull this path back to the disk as \(f_v\), \(0\le v\le1\).
The forms \(f_v^*\omega-\omega\) have zero integral on \(B_\rho\),
uniformly compact support and vanish near \(v=0,1\). For a fixed
compact-support primitive construction, use the disk chart and write
the difference as \(m_v(x,y)\,dx\wedge dy\). Put
\(g_v(y)=\int_\mathbb R m_v(x,y)\,dx\),
\(G_v(y)=\int_{-\infty}^y g_v(r)\,dr\), and
\(C(x)=\int_{-\infty}^x\zeta(r)\,dr\) for a fixed compactly supported
smooth \(\zeta\) with integral one. Then
\[
 \gamma_v=
 \left(\int_{-\infty}^x m_v(r,y)\,dr-C(x)g_v(y)\right)dy
       -\zeta(x)G_v(y)\,dx
\]
has \(d\gamma_v=f_v^*\omega-\omega\) in these coordinates.
The zero integrals give common compact support in a chart rectangle.
Pull back and extend by zero from \(B_\rho\). For each \(v\) the
positive interpolation \(\omega_{a,v}=(1-a)\omega+a f_v^*\omega\),
\(0\le a\le1\), gives a relative Moser flow \(m_{a,v}\) from the
velocity \(\iota_Y\omega_{a,v}=-\gamma_v\).
It depends smoothly on both parameters, is identity near \(v=0,1\),
and \(m_{1,v}^* f_v^*\omega=\omega\). Thus \(g_v=f_v\circ m_{1,v}\)
is the desired area-preserving path with fixed compact support in
\(B_\rho\). Its velocity has a closed contraction with \(\omega\),
whose smooth primitive \(J_v\) is obtained by the planar Poincaré
formula and subtraction of its value in the exterior of \(B_\rho\).
This primitive has common compact support inside \(B_\rho\), since
the velocity is supported in a smaller closed disk. In particular
\(M_+=\sup_{v,z}J_v\) and \(M_-=-\inf_{v,z}J_v\) are finite.
When the physical \(t\)-transverse path is known, E34's relative
Moser normalization also supplies such an initialization, with end
maps fixed and no height estimate needed.
[E34 transverse normalization](RETURN_E34_TRANSIT_REPLAY_20261201.md#transverse-normalization-and-cartesian-graph)

The path \(D_\epsilon g_v D_\epsilon^{-1}\) ends at \(\psi_\epsilon\)
and has normalized Hamiltonian \(\epsilon^2 J_v(z/\epsilon)\).
This follows by pulling its velocity contraction back by \(D_\epsilon\).
Choose \(\epsilon\rho<l\), so the initialization and its Hamiltonian
are supported in \(B_l\), as is the dilation path through \(\lambda=1\).

## Strict budgets and the physical collar

Let the collar be the E38 standard prism, or an asymmetric one with
faces \(I_0-h_- ,I_0+h_+\), whose full closed product with the cut box
lies inside the regular chart and literal standard comparator germ.
Choose \(0<b_\pm<h_\pm\) still satisfying \(A_\pm<2T b_\pm\).
Choose a tail interval of length \(D\) with
\(\max(A_+/b_+,A_-/b_-)<D<2T\), leaving a positive initial interval
of length \(d=2T-D\). On an interval of length \(D\) there is a
nonnegative smooth bump \(q\), compactly supported in its interior,
with \(\int q=1\) and \(\|q\|_\infty\) as close to \(1/D\) from above
as desired. Use a bump equal to one outside thin endpoint strips and
divide by its integral. Choose it so that
\(A_\pm\|q\|_\infty<b_\pm\).
On the tail let \(u=\epsilon^2+(1-\epsilon^2)\int q(t)\,dt\), with
integral taken from the start of the tail, and set \(H=u'K_u\).
On the initial interval choose a smooth nonnegative bump with
integral one and sup norm at most \(2/d\). Its integral \(v(t)\)
runs from zero to one there, and the Hamiltonian is
\(H=v'\epsilon^2 J_v(z/\epsilon)\).
After fixing the time intervals take \(\epsilon\) sufficiently small
that \(2\epsilon^2 M_\pm/d < b_\pm\) as well as \(\epsilon\rho<l\).
Both pieces are stationary around their join and both physical faces,
so their union is smooth with
\[
 -b_-< H(t,W)<b_+,\qquad
 \operatorname{supp}H\Subset(-T,T)\times B_L.
\]
The first flow reaches \(\psi_\epsilon\). On the tail the prescribed
family \(\psi_{\sqrt u}\), viewed as a map of the initial entrance
labels, starts at that very map and obeys the new velocity equation.
Thus the final flow is exactly \(\psi\).

On the graph \(I=I_0+H\), the cut primitive and curvature are
\[
 a_H=(I_0+H)dt+\eta,\qquad b_H=\omega+d_WH\wedge dt,\qquad
 \ker b_H=\mathbb R(\partial_t+X_H),\qquad
 X_H=H_y\partial_x-H_x\partial_y .
\]
The \(\partial_t\) contraction is \(-d_WH\) and \(d_WH(X_H)=0\),
giving the stated orientation and Hamiltonian sign. The graph has
standard germs at the side and both ends.

For a uniform \(\delta>0\) smaller than both \(h_\pm-b_\pm\), use
a smooth cutoff \(\chi\) equal to one near zero and with compact
support in \((-1,1)\). The ambient velocity
\[
 Y_v=H(t,W)\chi\big((I-I_0-vH(t,W))/\delta\big)\partial_I,\qquad
 0\le v\le1,
\]
has support inside the closed comparator prism with strict clearance
in each direction. Choose \(\delta\) also below the regular chart
margin if that is smaller. Along a fixed fiber the scalar flow has
positive \(I\)-derivative \(\exp\big(\int_0^v\partial_I Y_\tau^I\,d\tau\big)\).
It keeps \((t,W)\) fixed and moves \(I_0\) to \(I_0+vH\) by
uniqueness. Extension by identity is smooth near the center,
at both end faces, the side, and the held regions away from this
prism. Its pullback of the E38 filled comparator has positive
curvature square on the full ball and trace \(b_H\) in the box.

With full ordinary traversal, the E34 characteristic-coordinate
comparison pulls \(b_H\) back to the actual trace and is identity
near all box faces, since the marked exits agree and both traces
have standard germs there. As in E32 and E38, this supported
orientation-preserving comparison lies in a smooth rounded
three-ball inside the box. Hatcher's relative three-ball isotopy,
with the smooth parameter and fixed-collar refinement in E32,
extends the comparison into the ball by a radial cutoff. E38's
relative collar Moser argument then matches the full primitive on a
two-sided open collar in the original marking and preserves the
held complement outside the buffered sector. This is conditional on
the actual full traversal and measured action inequalities.
[E32 relative extension](RETURN_E32_EXIT_GENERATOR_20261201.md#relative-comparison-on-the-original-cut) ·
[Hatcher, *A proof of the Smale conjecture*, Appendix (1), p. 604](https://pi.math.cornell.edu/~hatcher/Papers/SmaleConjecture.pdf#page=52) ·
[E38 relative gluing](RETURN_E38_MATCHED_COMPLEMENT_20261201.md#relative-collar-and-remaining-measurement)

## Exact-Hopf full-traversal control with \(P_y<0\)

In the ordinary model let \(Q=|W|^2/2\), let \(0<\delta=q_*/4\)
with \(q_*>0\) small, and choose a smooth even cutoff
\(\zeta\in C^\infty_c((-1,1))\) equal to one near zero. Set
\[
 h(Q)=\pi(Q-q_*)\zeta((Q-q_*)/\delta),\qquad
 H(t,W)=\vartheta(t)h(Q),\qquad \int_{-T}^T\vartheta(t)\,dt=1
\]
for a fixed nonnegative smooth \(\vartheta\) supported strictly
between the faces. The support is an interior annulus of the disk,
and smoothness at the transverse origin follows from its zero germ.
The fixed area is \(\omega=dQ\wedge d\varphi\), the velocity is
\(-\vartheta h'(Q)\partial_\varphi\), and the exact exit rotates by
\(-h'(Q)\). Near \(Q=q_*\), this is the linear rotation \(-\mathrm{id}\),
so \(P_y=-1\) there. Since \(\eta=Qd\varphi\), the side-normalized
action is \(S=h-Qh'\), and its two extrema tend to zero as
\(q_*\to0\). Indeed \(\|h\|_\infty=O(q_*)\),
\(\|h'\|_\infty=O(1)\), and the action has support where \(Q=O(q_*)\).
Oddness in \(Q-q_*\) gives \(\int h\,dQ=0\).
Consequently \(\int S\,\omega=2\int h\,\omega=0\), and the
helicity is exactly round Hopf. The graph itself has
\(\|H\|_\infty=O(q_*)\), so for sufficiently small \(q_*\) it has
the positive exact cap constructed by the cutoff flow. This is a
full-traversal ordinary model and does not measure a native exit.

## Partial labels and the missing test

For finite crossing labels in a partial traversal the physical
formula \(S=\int_{\gamma_z}a-2TI_0\) still holds as the observable,
with \(dS=\psi^*\eta-\eta\) on the open crossing domain. The differential
alone leaves additive constants on components that miss the side.
If \(X\) is the smooth field \(\iota_X(dt\wedge\omega)=b\), then
\[
 |S(z)|\le \|a(X)\|_\infty\tau(z)+2TI_0
\]
for residence time \(\tau\). An area-integral residence bound controls
an area tail. In fact, \(\mathcal L_X(dt\wedge\omega)=0\) by \(db=0\).
The entrance flow pulls the volume back to elapsed time times the
entrance area. Distinct entrance trajectories cannot meet or return
through entry, and the side is invariant. The entrance tube over
\(\{\tau>R\}\) up to time \(R\) therefore gives
\(R\,\omega\{\tau>R\}\le\operatorname{Vol}(J\times B_L)\).
This forces almost-everywhere crossing but supplies no supremum.
If a sequence of crossing labels had unbounded physical action,
this would exclude a full smooth relative exit realization,
regardless of any helicity equality. The conclusion concerns the
chosen traversal comparison.

The distinction can occur on an ordinary smooth cut with the same
primitive germs and exact Hopf scalar. Take a radial annulus using
\(Q,\varphi\) as above. On the box use
\[
 a=G\,dt+F\,d\varphi,\qquad
 F(t,Q)=Q+k(t) f(Q),\qquad
 X=F_Q\partial_t-F_t\partial_Q-G_Q\partial_\varphi .
\]
Take \(k\) smooth with compact support in the interior time interval,
positive and strictly increasing then decreasing inside its support,
with maximum \(k(0)=1\) and \(k''(0)<0\).
Take \(f\ge0\) a smooth bump supported strictly in the annulus with
\(f'=-1\) at exactly two radii \(Q_1<Q_2\) in its falling part, and
\(f''(Q_2)>0\). For example, dilate and multiply the bump
\(e^{1-1/(1-v^2)}\) for \(|v|<1\), zero outside. The magnitude of
its negative derivative on \(0<v<1\) increases then decreases
since the logarithmic derivative has sign \(1-3v^4\).
Multiplication can put its maximum slope magnitude above one.
The only critical points of \(F\) are then \((0,Q_1),(0,Q_2)\).
Choose \(G=I_0+\chi(t)g(Q)\), with \(\chi\ge0\) supported in the
interior of the time interval and equal to one near zero, \(g\)
smooth supported in the annulus, \(g'>0\) near both \(Q_i\) and
\(g'\ge0\) on \(Q\ge Q_2\). Such a \(g\) is the integral from the
left of smooth derivative bumps, with positive bumps near the two
radii and the cancelling negative integral confined strictly below
\(Q_1\). Then \(X\) has no zero and is standard near the side, axis
and end faces. The saddle at \((0,Q_2)\) gives an interior periodic
characteristic.

Set \(c_* = F(0,Q_2)>0\). For entrance labels with \(Q=c>c_*\)
sufficiently close to \(c_*\), the unique root
\(F(t,Q(t,c))=c\) with \(Q(t,c)>Q_2\) is defined throughout the
box. Indeed \(F(t,Q_2)\le c_*\) and \(F_Q>0\) to the right of
\(Q_2\). In particular \(c_*\) is strictly below the upper support
bound of \(f\), where \(F(0,Q)=Q\). These trajectories have
\(t\)-forward full flights and
\(Q(t,c)\le c\). At the saddle the nondegenerate local minimum of
\(F(0,\cdot)\) and \(1-k(t)=O(t^2)\) give
\(Q(t,c)-Q_2\le C\sqrt{c-c_*+t^2}\) near \(t=0\), and thus
\(0<F_Q(t,Q(t,c))\le C'(\sqrt{c-c_*}+|t|)\) there. Along the
flight, the contribution \(G\,dt\) is bounded, while the term
\(F\,d\varphi=-cG_Q\,dt/F_Q\) has one sign on the branch and
tends in integral to \(-\infty\) by the logarithmic lower bound
on \(\int dt/F_Q\) near \(t=0\). Hence the physical normalized
action is unbounded below on partial crossing labels. The unwrapped
exit angle displacement \(-\int G_Q\,dt/F_Q\) also tends to
\(-\infty\) continuously as \(c\downarrow c_*\), so the marked exit
has no continuous extension at labels with this limiting radius.

To impose the exact Hopf scalar, add to \(G\) a smooth time-radial
bump supported at larger \(Q\) than the supremum of these labels
and the support of \(f\), with nonzero integral and the required
real coefficient. In this bump region \(F=Q\), the shift of
\(\int a\wedge da\) is \(4\pi\) times the bump's integral against
\(dt\,dQ\), by integration by parts in \(Q\). This leaves the
saddle, rank and above flights unchanged. The trace is genuinely
the boundary of a positive exact two-sided germ: choose a smooth
one-form \(p\) on the cut with \(p(X)>0\) in the box and
\(p=dt\) near its faces, using a metric dual of \(X\) and a convex
cutoff. Then the extension \(a+(I-I_0)p\) has positive square
at the cut and on a thin open collar by compactness. It equals
\(\lambda\) near the boundary of the box and extends there by
\(\lambda\). This local example has an interior trapped set, so the
conditional graph theorem does not apply to it.

For the frozen E38 member, one must still certify full smooth
traversal of the actual transported trace, including its relative
germs, and measure both extrema of its physical flight action.
Partial crossing data do not give either the full marked disk map
or the required height inequalities. Unbounded action is possible
in the comparison class above and is unmeasured on the frozen
native member. E40 remains held.
