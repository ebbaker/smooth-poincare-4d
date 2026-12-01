# QAF-E34 · Independent replay of the two traversing comparisons

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance.
E34 is a bounded analytical replay under B16. The request recommends
`gpt-6.2-sol`/ultra. Exact serving variant and effort are unavailable.
Request base `4e1ddafcd42a`, checkout `d3a456c74437`, request blob
`e56442e204ca`, E30 blob `5749a60c7871`, E31 blob `4e288382f23f`,
E29 blob `917b7221ab56`, and E22 blob `f10fc2904134`.
[Replay request](REQUEST_E34_TRANSIT_REPLAY_20261201.md) ·
[E30 request and result](REQUEST_R10_E29_E30_20261201.md) ·
[E30 return](RETURN_E30_TRANSIT_COMPARISON_20261201.md) ·
[E31 request](REQUEST_E31_TRANSVERSE_GRAPH_20261201.md) ·
[E31 return](RETURN_E31_TRANSVERSE_GRAPH_20261201.md)

The linked E30 return is now at blob `433f21a8c9d2` after a Markdown
notation correction. The historical input to this replay is the
E30 blob identified above.

Both positive results follow with their stated trace and marking
hypotheses. With the positive Cartesian orientation and
\(\iota_V\omega=d_WH\), the side-normalized exit action satisfies
\(\int S_\psi\,\omega=\mathcal H(b)-\pi^2s^4\). The proof uses the complete
characteristic curve, with the gauge qualification below. The native
existence problem for either positive certificate remains open.

## Relative traversal and its marking

In a product \(C=J\times \overline B_L\) on the outward-oriented cut, let
\(a\) be the restriction of the physical primitive and \(b=da\). For a
closed rank-two trace define the positive characteristic \(Y\) by
\(\iota_Y\nu=b\) using a common positive volume \(\nu\).
Cartan's formula gives \(\mathcal L_Yb=0\). Assume every point belongs to
one finite segment from the entry to the exit, with \(Y\) transverse and
forward at the two ends and tangent to the side. Transversality gives
smooth first exit time \(\tau(z)\) and smooth invertibility of the exit
map by backward flow. The pullback of \(b\) under the flow coordinates
is the full entry two-form \(\mu\) on the label disk. Varying traversal
time adds a multiple of \(Y\) to the derivative and so contributes
nothing to this pullback.

For the two E30 traces, choose \(0<c<\min\tau_i\) for both and a smooth
nondecreasing \(G\) equal to zero and one near the two ends of \([0,1]\).
The increasing travel time \(c\ell+(\tau_i(z)-c)G(\ell)\) gives a smooth
parametrization by \((z,\ell)\), with pullback \(\mu_i\) for each. Equal
\(\mu_i\) and identical full exit maps in the fixed end coordinates
then give the comparison \(\Phi_h\circ\Phi_e^{-1}\). It is the identity
on a neighborhood of entry by the common forward flow, and near exit
by the common backward flow from the same marked exit point. The
compact family of side trajectories stays in the common side germ.
Continuous dependence gives agreement on an open collar of that side.
The comparison extends by the identity to the entire cut if the
traces coincide off the box. Conversely any such relative
diffeomorphism preserves the entry two-form and exit map by restriction
and characteristic transport. Travel durations may differ.

For the filling by comparison an extension over the ball is needed.
If both directions have \(dt(Y_i)>0\), write the disk transports
\(p_i(t,z)\) with \(dt=1\). Then the comparison keeps \(t\) and has
disk map \(l_t=p_h(t,\cdot)p_e(t,\cdot)^{-1}\). A supported isotopy
follows if \(\|D_Wl_t-\mathrm{id}\|_\infty<1\). The straight-line
interpolation in the convex disk fixes the side, its derivative is
invertible, and the same bound on the difference of images of any
two points gives injectivity. Each interpolating image is the full
disk by the open and closed image argument on its interior. An
explicit alternative supported angular isotopy also suffices. With a
radial cutoff \(\tau(r)\) equal to one around \(s\) and zero near the
center, extend an isotopy \(l_u\) by \(rn\mapsto r l_{\tau(r)}(n)\).
This gives a diffeomorphism and its inverse uses the inverse angular
map at the same radius. For the comparator \(d(h\alpha)\), \(h>0\), the
model ball with boundary \(\sqrt h\,n\) follows by the ray map
\(rn\mapsto k(r,n)n\), where
\[
 k=r\big[k_0+\chi(r)(\sqrt h/s-k_0)\big],
 \qquad 0<k_0<\min\sqrt h/s .
\]
With a nondecreasing cutoff as above one has \(k/r,k_r\ge k_0\) and
\((d(k^2\alpha))^2=2(k/r)^3k_r\,d^4x\). Pulling this cap primitive
back by the extension gives trace \(b_e\) in the original cut marking.
[E30 construction](RETURN_E30_TRANSIT_COMPARISON_20261201.md)

## Transverse normalization and Cartesian graph

Use \(z_1=\sqrt{2I-|W|^2}\,e^{it}\), \(z_2=e^{it}W\), \(W=X+iY\),
\(I_0=s^2/2\), \(Q=|W|^2/2\), and \(I>Q\). On a single \(t\)-branch the
physical Cartesian primitive and curvature are
\[
 \lambda=\tfrac12\operatorname{Im}(\bar z_1dz_1+\bar z_2dz_2)
        =I\,dt+\eta,\quad
 \eta=\tfrac12(X\,dY-Y\,dX),\quad
 \sigma=dI\wedge dt+\omega,\quad \omega=dX\wedge dY.
\]
Indeed the common \(dt\) terms in the numerator sum to \(2I\,dt\).
Then \(d^4x=dI\wedge dt\wedge\omega\), giving cut orientation
\(dt\wedge\omega\). Use \(a_0=I_0dt+\eta\) and \(b_0=\omega\) on the box.
In the following replay \(b=\omega_t+dt\wedge\beta_t\) agrees with
\(b_0\) near its side and both ends and throughout its complement.
Assume \(\omega_t>0\) on each disk. The closure equation is
\(\partial_t\omega_t=d_W\beta_t\), and the side germ gives
\(\int\omega_t=\pi L^2\) by Stokes and the entry value.

A smooth family of compactly supported disk primitives for
\(\omega_t-\omega\) follows from the zero integrals. For example, in a
fixed positive chart from the open disk onto \(\mathbb R^2\), write the
difference \(m(x,y)dx\wedge dy\). Let \(G(y)=\int_\mathbb Rm(x,y)dx\),
\(K(y)=\int_{-\infty}^{y}G(v)dv\), and \(C(x)=\int_{-\infty}^x\chi_0(v)dv\)
for a fixed compactly supported \(\chi_0\) of integral one. Set
\[
 \gamma=\left(\int_{-\infty}^x m(v,y)dv-C(x)G(y)\right)dy
            -\chi_0(x)K(y)dx .
\]
The first coefficient cancels beyond a fixed rectangle and \(K\)
vanishes at both ends because \(\int G=0\). Direct differentiation
gives \(d_W\gamma=m\,dx\wedge dy\). This construction is smooth in \(t\),
has uniformly compact support, and gives zero on the end germs.
For \(\omega_{u,t}=(1-u)\omega+u\omega_t\), the positive disk form
makes \(\iota_{V_{u,t}}\omega_{u,t}=-\gamma_t\) uniquely solvable.
The flow \(f_{u,t}\) in \(u\) gives
\(f_{u,t}^*\omega_{u,t}=\omega\). This is a relative angular isotopy
\(g_u(t,W)=(t,f_{u,t}(W))\). Write \(f_t=f_{1,t}\), \(g=g_1\), and
\(U_t=(\partial_t f_t)\circ f_t^{-1}\). Evaluation on
\((\partial_t,\zeta)\) gives
\[
 g^*b=\omega+dt\wedge\beta'_t,\qquad
 \beta'_t=f_t^*(\beta_t+\iota_{U_t}\omega_t).
\]
Closedness gives \(d_W\beta'_t=0\). Integration along radial segments
in the disk, followed by subtraction of the side value, gives the
unique \(H\) with \(d_WH=-\beta'_t\) and \(H=0\) near the connected side.
It vanishes on both end germs. Consequently
\[
 g^*b=\omega-dt\wedge d_WH=d\big((I_0+H)dt+\eta\big).
\]
The kernel in these coordinates is \(\partial_t+V_t\), where
\(\iota_{V_t}\omega=d_WH\), or \(V_t=(H_Y,-H_X)\). Let
\(\Phi_t\) transport this field from the entry. In the physical
coordinates the kernel is \(\partial_t+Z_t\), with
\(\iota_{Z_t}\omega_t=-\beta_t\). Differentiating \(g\) gives
\(Z_t\circ f_t=\partial_t f_t+Df_t\,V_t\). Thus the actual transport
from \(v\) to \(t\) is \(f_t\Phi_t\Phi_v^{-1}f_v^{-1}\) and its exit from
entry is \(\psi=\Phi_{t_+}\), since both end maps \(f_t\) are the
identity near their respective faces. Both end areas are \(\omega\)
and \(\psi^*\omega=\omega\).

The graph \(I=I_0+H\) has the given trace in normalized coordinates.
Its strict coordinate condition is \(I_0+H>Q\) on the closed box.
By compactness choose \(\delta>0\) smaller than the gaps to \(I=Q\)
along \(I=I_0+uH\), uniformly in \(0\le u\le 1\). A smooth bump \(\chi\)
equal to one near zero and supported in \((-1,1)\) defines the compactly
supported ambient field
\[
 H(t,W)\chi\big((I-I_0-uH(t,W))/\delta\big)\partial_I .
\]
Its flow \(\Xi_u\) carries \(I_0\) to \(I_0+uH\). On each affected
fiber the flow is increasing in \(I\), and it is the identity near
the coordinate edge, near all box faces, and near the Cartesian
center. The image of the round ball is a smooth Cartesian graph ball
with the standard positive \(\sigma^2\). There is no upper bound on \(H\)
in the auxiliary Cartesian target. The preliminary cap
\(\Xi_1^*\lambda\) on the physical coordinate ball has trace \(g^*b\).
Extend \(g_u\) to a radius-preserving \(\Gamma\) by a radial cutoff.
The inverse pullback \((\Gamma^{-1})^*\Xi_1^*\lambda\) has trace \(b\)
and keeps the standard center. [E31 construction](RETURN_E31_TRANSVERSE_GRAPH_20261201.md)

Both preliminary caps use the same collar argument. For
\(u=r-s\) write the cap and exterior curvatures as \(du\wedge p_i+b_i\),
with common tangential \(b\) at \(u=0\). There their positive squares
mean \(p_i\wedge b>0\). This condition is linear on the normal
coefficient with \(b\) fixed, so the convex path of closed curvatures
is positive on a common thin two-sided collar. Integrating \(p_e-p_c\)
from \(0\) gives a primitive of \(F_e-F_c\) that vanishes at the cut.
The collar Moser flow therefore fixes the cut and its inverse pullback
from the cap gives \(F_e\) on a smaller open collar. Compactness and
vanishing of the Moser field on the cut allow its support to be
cut off away from the center. The remaining closed primitive
difference is exact since \(H^1(S^3;\mathbb R)=0\); a cutoff gauge
gives literal equality with the actual \(A_e\) on a full neighborhood
of the cut. Thus the retained physical exterior and held primitives
are preserved. [Collar proof](../../manuscript/ball_filling.tex)

## Action of the full exit

Fix the physical entry and exit markings, time faces \(t_-,t_+\),
side germ, outward orientation, and common area \(\omega=d\eta\).
The Hamiltonian normalization is \(H=0\) near the side. Cartan's formula
with the sign above gives
\[
 \frac{d}{dt}\Phi_t^*\eta
     =d_W\big[(H+\eta(V_t))\circ\Phi_t\big],\qquad
 S_\psi(z)=\int_{t_-}^{t_+}(H+\eta(V_t))(t,\Phi_t z)\,dt .
\]
The right-hand side vanishes near the side, and \(d_WS_\psi=\psi^*\eta-\eta\).
It is the normalized action of the full exit. With
\(a_H=(I_0+H)dt+\eta\), the characteristic action is
\[
 \int_{(t,\Phi_t z)}a_H=I_0(t_+-t_-)+S_\psi(z).
\]
For the actual primitive this same path is pulled back by \(g\), so the
physical path is \((t,f_t\Phi_t z)\). On the box
\(g^*a-a_H=dF\), for a smooth real \(F\). Hence the actual action changes
by the endpoint term \(F(t_+,\psi z)-F(t_-,z)\). If the full primitive
is the fixed Hopf primitive near the connected side and end-face union,
\(F\) is constant there with the same value at both ends and the actual
action is exactly the displayed action. If only the restrictions to
the two face disks are fixed as \(\eta\), those constants can differ.
Subtracting the actual side action then gives \(S_\psi\). An arbitrary
gauge changing the face restrictions requires the explicit endpoint
term, whose area integral is \(\int(F_+-F_-)\omega\).

Helicity on the whole cut is gauge independent, since \(H^1(S^3)=0\)
and the domain is closed. The normalized primitive \(a_H\) extends
by \(a_0=j_s^*\lambda\), since \(H\) is supported away from all faces.
Cartan's formula and area preservation imply
\[
 \int_{B_L} S_\psi\,\omega
 =\int_J\int_{B_L}(H+\eta(V_t))\omega\,dt
 =2\int_J\int_{B_L}H\omega\,dt,
\]
because \(\eta(V_t)\omega=\eta\wedge d_WH=H\omega-d_W(H\eta)\).
The physical wedge product independently gives
\[
 a_H\wedge g^*b-a_0\wedge b_0
   =dt\wedge(2H\omega-d_W(H\eta)).
\]
Orientation-preserving \(g\), the side support, and the standard
integral \(\int_{B_s}\sigma^2=\pi^2s^4\) prove the stated helicity
identity. The same result follows for a general traversing box,
without \(dt(Y)>0\) in its interior, when the actual primitive is fixed
to \(a_0\) near and outside the box. In characteristic coordinates
\(\Phi^*b=\omega\), so integrating the pulled-back \(a\wedge b\)
integrates the full characteristic action against \(\omega\).
Differentiating the path integral in its entry labels gives
\(\psi^*\eta-\eta\) because the interior term contracts \(b\) with the
characteristic. The side action is \(I_0(t_+-t_-)\). These arguments
involve the full exit and the complete entry area. An internal return
map on a section of trapped characteristics supplies neither datum.
[Flux normalization](../../manuscript/signed_flux.tex)

## Controls

**E30 radial graph.** With \(q_w=|w|^2\) in the unit angular
marking, \(\alpha=\tfrac12(dt+q_wd\varphi)\) and
\(\nu=dt\wedge dx\wedge dy\); equivalently \(W=sw\) on the cut.
Use the E30 disjoint radial bumps with radial combination \(f\)
of integral zero in \(q_w\), \(f>0\) and \(f'<0\) on the inner
band, and its nonnegative time bump \(g_*(t)\). For
\(k=(1+\varepsilon g_*f)^{1/2}\) and \(h=s^2k\) take \(\varepsilon\)
as in E30. The transverse coefficient is \(s^2(k+q_w k_{q_w})\)
in \(dx\wedge dy\) and is positive. Differentiating
\((s^2/2)k(dt+q_wd\varphi)\) gives the mixed coefficients
\((s^2/2)k_{q_w}\,dq_w\wedge dt\) and
\((s^2/2)q_w k_t\,dt\wedge d\varphi\). The marked solutions obey
\(q_w(t)k(t,q_w(t))=q_0\) and
\(\dot\varphi=-k_{q_w}/(k+q_w k_{q_w})\).
The radial map is invertible by \(k+q_w k_{q_w}>0\) and is the
identity at exit. For \(0<q_0<R_b^2/4\), its root lies in
\((0,q_0]\). There \(k_{q_w}<0\) on the active time band, so the
angle obtained by integrating \(-k_{q_w}/(k+q_w k_{q_w})\) is positive
and less than \(\pi\) by the E30 bound. The field is smooth at the
axis by the positive Cartesian transverse coefficient and is standard
near every face. The return of the radius together with the nonzero
exit angle gives a nonidentity full exit. The physical primitive
\(h\alpha\) has volume \(h^2\nu/2\) and zero integrated excess by
\(\int f\,dq_w=0\). The ordinary-chart shear in the disjoint time
band, \(w\mapsto w+\delta f(q_w)g_*(-t)\) with displacement real,
gives a distinct trace with the same exit. Its smallness bound makes
the straight-line isotopy valid, and its radius-preserving extension
pulls back the positive cap and preserves the face germs. In its
active band the pulled-back standard trace has a nonzero
\(dt\wedge dy\) term \(s^2\delta f(q_w)\partial_t(g_*(-t))\)
somewhere; thus the traces really differ.
[E30 control and choices](RETURN_E30_TRANSIT_COMPARISON_20261201.md)

**E31 Hamiltonian graph.** Let \(H=\varepsilon\chi_1(t)p'(Q)\)
with \(\int\chi_1dt=1\) and nonzero \(p\in C_c^\infty((0,L^2/2))\).
As \(\omega=dQ\wedge d\vartheta\) off the axis, the transverse area is
standard, \(\int H\omega=0\) on every slice, and the full exit is
\((Q,\vartheta-\varepsilon p''(Q))\). For small positive \(\varepsilon\)
the height inequality is strict and the angle lies strictly between
\(-2\pi\) and \(2\pi\), with some nonzero value. The graph gives a
positive exact cap with Hopf helicity. In this example
\(S_\psi=\varepsilon(p'(Q)-Qp''(Q))\), also verifying the action sign
and its zero integral. Large rescaling of the same zero-mean height
keeps the positive transverse area and Hopf helicity but violates the
bound for this specific normalizer. The two-sided collar primitive
\(\lambda+Hdt\), extended independently of \(I\) there, still has
\((d(\lambda+Hdt))^2=2d^4x\). Thus the trace and scalar tests alone
do not bound the chosen normalized height. A different normalizer can
alter that height. [E31 control](RETURN_E31_TRANSVERSE_GRAPH_20261201.md)

**Negative action in a graph that fills.** Choose \(Q_*\) strictly
inside the disk and \(m\in\mathbb N\) with \(mQ_*>I_0\). For an even
smooth bump \(\zeta\) equal to one near zero, let
\(H(t,W)=\chi_1(t)h(Q)\) with
\(h(Q)=2\pi m(Q-Q_*)\zeta((Q-Q_*)/\delta)\). Choose the radial support
sufficiently narrow to lie strictly inside the disk and make
\(\|H\|_\infty<(s^2-L^2)/2\). The integral of \(h\) vanishes by oddness
and this graph fills with exact Hopf helicity. The characteristic
at \(Q_*\) leaves the box, travels through the standard region and
closes after one complete \(2\pi\) advance of the common phase \(t\).
Its disk angle changes by \(-2\pi m\), and its action is
\(2\pi(I_0-mQ_*)<0\). The height inequality controls the Cartesian
coordinate, while the action also includes the transverse velocity.
This supplies a positive exact graph cap with a negative-action
closed characteristic whose orbit traverses the finite box.
The trapped E29 core has a different location and dynamics.

## Physically free disk and the remaining implication

On the native cut \(s=1/128\), the held Hopf primitive is fixed on a
neighborhood of the complement of the angular ball
\(D=\{d(n,e_1)<1/16\}\). The E30 control box lies strictly inside \(D\).
For a native comparison using that box, agreement off the box includes
the unmeasured portion \(D\setminus C\). It must come from the candidate
exterior or a verified comparison, beyond agreement on
\(S^3\setminus D\). The E31 box
\([-1/8,1/8]\times\overline B_{s/8}\) strictly contains \(\overline D\)
because \(|t|\le\theta\) and \(|W|\le s\sin\theta\) for
\(\theta\le1/16\) on the branch. Its standard off-box, side and end germs
then follow from the held physical primitive. An arbitrary relative
Moser normalization in the containing box is supported in that box.
It can move points of the cut outside \(D\), even though the final
collar restores the actual marked primitive there.

A normalization supported strictly in \(D\) is also available if the
transverse forms are positive. The section of \(D\) at \(|t|<\theta\)
has radius \(R(t)=s\sqrt{1-(\cos\theta/\cos t)^2}\), where
\(\theta=1/16\). The trace difference has compact support inside \(D\)
by the fixed open germ. Work on a compact subinterval of
\((-\theta,\theta)\) containing the time support, where the rescalings
\(W/R(t)\) are smooth. After rescaling, the supports lie uniformly
inside the unit disks. The area difference integrates to zero on each
aperture slice by the whole-box area identity and its vanishing
outside that slice. Apply the compact-support primitive formula
there, pull back, and extend by zero near the time endpoints.
The resulting Moser field and angular map are supported strictly in
\(D\). The normalized \(H\) also vanishes outside \(D\), since its
disk derivative vanishes there and the outside annulus on each slice
is connected to the box side. This support choice alone gives no
bound on \(H\).

The first missing positive input is a single actual native exterior
with positive full transverse disk form throughout the chosen box
for E31, followed by a supported normalization satisfying the
pointwise graph bound. For E30 it is a single actual transiting native
trace with the full germ and off-box comparison, a concrete matching
graph with the same area and full exit, and a verified angular
extension. Hopf helicity would impose \(\int S_\psi\omega=0\) on a
traversing member. That scalar cannot identify its exit or produce
its height, as the explicit controls show.

For the measured E29 member, the two-sided tube primitive
\(s^2[(u-1)d\varphi-vdt]\) gives
\(F_T=s^2(du\wedge d\varphi+dt\wedge dv)\) with positive square and
\(b_T=s^2dt\wedge dv\) on the cut. It has a genuine meridional
return of period \(2\pi(a+v)/s^2\) for
\(Y=(s^2/(a+v))\partial_\varphi\), area \(s^2dt\wedge dv\), and
identity first return. The positive core is trapped inside \(D\),
has \(dt(Y)=0\), and has intrinsic action \(-2\pi s^2\).
Any box containing \(D\) has this closed interior characteristic.
A diffeomorphism supported in \(D\) or in the containing box keeps
such an orbit inside the box, so through-going transport there is
impossible after those changes of marking. Negative action excludes
an orientation-preserving comparison with any positive radial Hopf
graph, and the one-cut pinching class has a primitive with the same
positive contact sign. This negative sign persists under gauge
since \(H^1(S^3)=0\). The extra graph control above shows why the sign
by itself supplies no obstruction to a general positive exact ball.
Other cuts and other actual exteriors require their own trace
measurements. The protected germs and Hopf flux of the selected member
provide no way to recover the missing affirmative hypothesis.
[Native aperture](../../manuscript/aperture.tex) ·
[Actual periodic member](RETURN_E29_PERIODIC_TUBE_20261201.md) ·
[Whole-disk orbit bound](RETURN_E22_NATIVE_ORBIT_20261201.md)
