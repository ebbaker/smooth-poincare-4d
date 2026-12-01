# QAF-E39 · Independent replay of the changed exterior and small gate

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
assistance. Bounded E39 under B18, designated `gpt-6.2-sol`/ultra.
Exact serving variant and effort are unavailable. Scientific baseline
`4e1ddafcd42a`, checkout `d3a456c74437`, request blob
`2158fc65b427`, E38 request blob `ffe8945ff405`, E36 return blob
`99575e244417`, and E32 return blob `9efb743bc7fc`.
[Replay request](REQUEST_E39_MATCHED_REPLAY_20261201.md) ·
[Matched-complement request](REQUEST_E38_MATCHED_COMPLEMENT_20261201.md) ·
[Filled ordinary comparator](RETURN_E36_FILLED_TUBE_20261201.md) ·
[Exit map criterion](RETURN_E32_EXIT_GENERATOR_20261201.md)

The native construction can match a known smooth ball on an open
neighborhood of the thick complement of one smaller gate and realize
its signed helicity. A measured crossing with the stated mixed exit
condition then supplies a positive ball at the original cut. A second,
independently prescribed periodic tube can lie wholly inside the
remaining gate while preserving the full matched complement and both
flux values. Thus those prescriptions do not force the required
crossing. The countertest concerns a separately changed exterior.

## Auxiliary ball, placement and volume

Use the original positive \(q\) chart, \(s=a=1/128\), the cut \(S_s\),
the angular disk \(D=B_{S^3}(e_1,1/16)\), the closed thick sector
\(P=[3s/4,5s/4]\times(S^3\setminus D)\), and the original protected
tube \(T_b\) at \(b=a/4\). The positive radial primitive is
\(\lambda=\tfrac12\iota_E(dx^{12}+dx^{34})\). Let \(\widehat A\) be
E36's positively exact Cartesian comparator with that tube and
sector germ, and \(\mathcal H=\pi^2s^4\) on the outward cut.

The tube isotopy travels from the core center near \(s e_1\) to
\(8s e_1\) inside \(B_{10s}\). In the remote part its farthest radius
is less than \(8s+2s\) by the explicit bound on the image normal
coordinates. Its compact ambient velocity support is taken inside
the same ball. The first packing and outward transport can be
supported in \(r<s+\epsilon<2s\), off both protected sets. For the
second transport the original two-form is standard past \(10s\).
The radius-\(2s\) source centered at \(32s e_1\) has square-volume
\(16\pi^2s^4\), and its larger radius-\(3s\) shrink chart lies in
\(B_{35s}\). The source center travels along the positive real ray
to a target below \(S_s\), with the arc avoiding \(P,T_b\) and the
preserved center. A small supported arc neighborhood is contained
in \(B_{48s}\). Thus the composition \(\Theta\) of the ambient
diffeomorphism and the appropriate inverse transports is the identity
outside \(B_{48s}\), and \(d\widehat A=\Theta^*\sigma\). The cutoffs of
the exact gauge affect no curvature. Since \(\Theta\) sends
\(B_{48s}\) onto itself,
\[
 \int_{B_{2s}}(d\widehat A)^2\le\pi^2(48s)^4
       <\pi^2(64s)^4=\pi^2/16 .
\]
Only \(B_{2s}\) of this ordinary model is transplanted into the native
chart. [E36's support and exact primitive](RETURN_E36_FILLED_TUBE_20261201.md)

By compactness of the portion \(r=s,n\in\partial D\) of the held
sector and literal agreement on an open neighborhood, some
two-sided radial and angular neighborhood of it has
\(\widehat A=\lambda\). The original tube has angular extent
less than \(3a<1/32\). Choose a center \(n_*\) in this open strip
strictly inside \(D\), near \(\partial D\), with positive clearance
from the angular projection of the whole tube. Explicitly choose a
point on the common-phase meridian at distance \(1/16-\epsilon_c\)
from \(e_1\), for \(0<\epsilon_c<a\) sufficiently small for the literal
germ. A buffer of angular radius \(\epsilon_c/2\) around it stays in
\(D\) and at distance at least \(1/16-3\epsilon_c/2>3a\) from \(e_1\).
A unitary rotation
sending \(n_*\) to \(e_1\) preserves \(\lambda\) and the positive
orientation. Choose nested angular neighborhoods and a closed
product box \(C=J\times\overline B_L\) on the cut, \(J=[-T,T]\),
about this center inside the literal chart. Choose a slightly
larger chart neighborhood and \(\Delta>0\) such that
\[
 |I-I_0|\le\Delta,\quad (t,W)\in C,
 \qquad I=r^2/2,\quad I_0=s^2/2
\]
lies entirely in the literal region, with clearance, and all its
angular directions miss the projections of \(P,T_b\). This follows
by shrinking \(L,T,\Delta\) since \(n_*\) has fixed positive
clearance from the two closed projections. We can also require
\(L<s/4\) and \(I_0-\Delta>L^2/2\). Then take \(D_0=B_{S^3}(n_*,\theta_0)\)
compactly inside \(C\), leaving room to shrink \(\theta_0\) after
the box and \(\Delta\) are fixed. At \(r=s\) its coordinates satisfy
\[
 \sqrt{1-|W|^2/s^2}\cos t>\cos\theta_0,\qquad
 |t|<\theta_0,\qquad |W|<s\sin\theta_0 .
\]
The cut and the original angular disk \(D\) are kept in their given
marking. [Physical aperture](../../manuscript/aperture.tex)

## Native exterior with the matched complement

Prescribe the complete one-form \(\widehat A\) near
\([3s/4,5s/4]\times(S^3\setminus D_0)\). To make the relative data,
write \(w=r-s,\ z=\exp_{-n_*}^{-1}n\), and set
\[
 L_0=\pi-\theta_0,\quad L_1=\pi-\theta_0/2,\qquad
 \Xi(w,z)=(2w/s)^{2m}+(|z|^2/L_1^2)^m .
\]
Choose \(m\) so \(2^{-2m}+(L_0/L_1)^{2m}<1\). Choose \(d_0\) strictly
between this upper bound and \(1\). The two smooth rounded balls
\(P_0=\{\Xi\le d_0\}\subset\operatorname{int} P^+=\{\Xi\le1\}\)
have connected boundaries and contract to the origin in \((w,z)\).
The full prescribed thick complement lies in the interior of
\(P_0\). In particular the entire original \(P\), across its closed
radial width, is included because \(D_0\Subset D\); the entire
four-dimensional \(T_b\) is included because its angular projection
misses \(D_0\) and \(|u|\le b<1/4\). Both have their whole primitive
germs on open neighborhoods. Also \(P^+\subset B_{2s}\), and it
avoids the concentric angular half-disk of radius \(\theta_0/2\).

In the native end-relative positive coframe, use the positive
coframe \(\Theta^*dx\) of \(d\widehat A\) on \(P^+\). Its ratio to
the native coframe is smooth into \(GL^+(4,\mathbb R)\); contract
the ratio over the rounded ball to its value at the center, join
that constant to the identity in \(GL^+\), and evaluate the
homotopy using a cutoff with plateaus near \(P_0\) and
\(\partial P^+\). This gives the positive tensor \(d\widehat A\)
near \(P_0\), with the old tensor beyond \(P^+\). Cut off the
actual \(\widehat A\) with a supported plateau equal to one near
\(P_0\), and combine with the disjoint prescribed one-forms on
the tail, both original Cartesian caps and one remote ordinary
ball. Use the symmetric derivative of this underlying one-form
plus half the positive tensor for the derivative part of the
formal first jet. It is genuine near all held sets since the
alternation is the prescribed curvature there.

The initial auxiliary ball is the opposite native Cartesian
ball of E29, disjoint from \(B_{2s}\), the caps and tail. Give
it the same rescaled radial primitive with total square-volume
\(2\Phi_{R_*}\), \(R_*=2R\). Its formal coframe adjustment is over a
second contractible disjoint ball. Boundary detours make the
complement of the disjoint held balls, caps and tail connected,
also after small enlargements. The radial ray \(n=n_*\) tends to
\(q\) in the free part, so that component has an exit. The open
diffeomorphism-invariant nondegeneracy relation on the first jets
of one-forms has the relative holonomy property by the open
invariant relation theorem. The preserved genuine neighborhoods,
and the positive starting component of the relation, yield a
smooth positive exact \(A\) on the original twice-punctured
manifold with all whole germs prescribed. The smooth type and
the native signed attachment maps have undergone no replacement.
[Eliashberg–Mishachev, Theorem 7.2.4, printed p. 64](https://www.nzdr.ru/data/media/biblio/kolxoz/M/MD/MDdg/Eliashberg%20Y.%2C%20Mishachev%20N.%20Introduction%20to%20the%20h-Principle%20%28AMS%2C%20Graduate%20Studies%20in%20Math.%2C%20vol.%2048%2C%202002%29%28216s%29_MDdg_.pdf#page=78) ·
[Native relative exterior](../../manuscript/relative_exterior.tex)

For the native annulus \(K\) from \(H_{R_*}\) to \(S_s\) set
\(\mu=(dA)^2\). The exterior cap costs are \(17\pi^2\) apiece.
The tail slab costs \(\Phi_{R_*}-\Phi_R\) in the physical orientation,
\(\Phi_R=\pi^2R^4/2\). Release only the auxiliary volume ball. The
retained exterior cost is bounded by
\[
 V_Z\le \Phi_{R_*}-\Phi_R+34\pi^2+\pi^2(48s)^4 .
\]
There is no additional cost for the original \(T_b\) or \(P\)
because both are inside \(P_0\). Hence \(V_Z+\pi^2+\pi^2s^4<\Phi_{R_*}\)
for \(R\ge32\). The initial auxiliary volume, by Stokes
\(\mathcal H=\Phi_{R_*}-\int_K\mu\), gives a value below
\(-\Phi_{R_*}\). [Native volume and signs](RETURN_E28_FLUX_RANGE_REPLAY_20261201.md)

For the upper endpoint, the exterior part above \(S_s\) of the
free coordinate region leaves \(P_0\) along increasing \(r\) because
the radial term of \(\Xi\) is nondecreasing there. The rest connects
by cap and tail boundary detours. The small cylindrical extension
of this free open exterior across the cut in a gate of radius
less than \(\theta_0/2\) reaches a thin inner collar with
\(\mu\)-volume smaller than \(\pi^2/2\). Pack the free exterior
up to loss \(\pi^2/2\) by finitely many disjoint closed balls.
Shrink and carry them into the inner collar with compactly
supported flows in this connected set, fixing neighborhoods of
all retained pieces. Successive arcs can avoid previous targets
and other source balls by their connected-boundary detours.
For the resulting isotopy \(h_\tau\),
\[
 A_\tau=(h_\tau^{-1})^*A,\qquad
 \int_K (dA_1)^2=\mu(h_1^{-1}K)<V_Z+\pi^2 .
\]
The inverse annulus excludes the transported original balls and
gains at most the old measure of the thin inner collar. The final
helicity exceeds the target. Fix the genuine completion and all
relocation choices and choose the first crossing of \(\pi^2s^4\).
This gives the changed exterior \(A'\). Its cutoff supports are
compact away from the closed protection, and \(A'=\widehat A\)
literally on a neighborhood of the entire thick complement of
\(D_0\). Subtraction off \(D_0\) gives exact signed equality on
\(D_0\), whose value for \(\widehat A\) is the local round value.

At \(z=j_s(n)\) and \(y=h_\tau^{-1}(z)\) the measured trace would
be the evaluation of \((dA)_y\) on
\(D(h_\tau^{-1})_zDj_s\,\xi,\ D(h_\tau^{-1})_zDj_s\,\zeta\).
For the inverse derivative integrate the terminal-value
variational equation \(\dot M=(DX_\tau)M\), \(M(\tau)=\mathrm{id}\),
along the inverse path, using the differential of the actual
cutoff velocity in each chart. It includes normal components and
all cutoff derivatives. Thus it is the identity on a neighborhood
of the cut off the crossing support. Within the moving support
the scalar fixes no coefficients, and elsewhere in the free
region the holonomic completion also remains unmeasured.
[Relative packing and inverse transport](../../manuscript/signed_flux.tex)

## Reconstruction conditional on the actual small-gate exit

Assume on \(C\) the actual trace of \(A'\) has positive full
transverse forms and gives genuine full traversal. Its side and
face germs are the standard ones by the matched complement and
the literal chart. The actual entry area is exactly \(\omega=dX\wedge dY\);
closedness carries it to the exit, also \(\omega\). The physical
field is standard for \(|W|\ge l\), where take \(l=2s\theta_0<L\)
and \(\theta_0<T/4\). Uniqueness gives the identity exit outside
the transverse support. Strict monotonicity in the physical \(t\)
is sufficient. A measured smooth boundary-relative traversal
also works if it gives a single finite segment from entry to exit
through each point, with the prescribed side and face behaviors.
Using the characteristic field equal to \(\partial_t\) in those
germs, its positive travel time is smooth by transversality.
Choose a smooth increasing time parametrization on each segment
using the same short time forward at entry and backward at exit.
The resulting relative flow coordinates pull back the whole
trace to the same entry area, with identity trajectories off the
transverse support. The measured full exit map
\(F(x,y)=(Q,P)\) is area preserving. Suppose \(P_y>0\) on the marked
disk. The mixed coordinates \((x,P)\) are global and fix the
boundaries of every vertical line in the transverse support disk.
The mixed potential \(f\) is characterized by
\(f_x=y-P,\ f_P=Q-x\), normalized to zero on the connected complement.
It satisfies \(\|f\|_\infty\le2l^2\) by integrating \(|f_x|\le2l\)
from the nearer fixed endpoint of the horizontal chord. Interpolation
through \(xP+uf\) is invertible since the mixed derivative is a convex
combination of \(1\) and \(y_P>0\). The Hamiltonian on the output
plane is \(+f(\xi_u(Q,P),P)\) for \(\iota_V\omega=dH\),
where \(\xi_u\) solves \(Q=x+uf_P\). The support stays inside
the disk by the vertical and horizontal convex interpolations of
the input and output maps. A smooth ramp with derivative at most
\(1/T\) gives a product-box graph of height
\[
 \|H\|_\infty\le2l^2/T=8s^2\theta_0^2/T .
\]
Thus choose \(\theta_0\) so this bound is smaller than \(\Delta/4\).
All estimates use the actual marked exit. The scalar is compatible
with this competitor: equality of the signed helicities also
follows from the endpoint action formula once the exits agree.
[Generating function and support](RETURN_E35_GENERATOR_REPLAY_20261201.md) ·
[Endpoint action](RETURN_E34_TRANSIT_REPLAY_20261201.md)

To patch the actual ball \(\widehat A\), work in its literal chart
\(\lambda=I\,dt+(X\,dY-Y\,dX)/2\). Use the compactly supported graph
velocity
\[
 H(t,W)\,\chi\big((I-I_0-uH(t,W))/\delta\big)\partial_I ,
 \qquad 0<\delta<\Delta/4,
\]
where \(\chi\) is one near zero and supported in \((-1,1)\).
For all \(u\) its support and the moving graph stay in the
literal chart. The flow is a diffeomorphism preserving \((t,W)\)
and carrying \(I_0\) to \(I_0+H\); it fixes a neighborhood of
the chart boundary, the center and the original \(P,T_b\).
Pull \(\widehat A\) back by its time-one map, giving the graph
trace and leaving the full primitive off the support.

Use the actual flow coordinates from entry and the graph flow
coordinates to obtain the cut diffeomorphism from actual to graph.
Both pull back the trace to the same complete entry area. On the
side and entry it is the identity by the shared smooth germs.
At exit the two original evolutions are constant in a face
neighborhood with the same full \(F\), so it is also the identity
there. The relative diffeomorphism is compactly supported in \(C\).
A smoothly rounded three-ball containing that support still fits
strictly inside the literal angular patch, and the relative
three-ball isotopy stated and checked in E32 and E35 gives a
smooth angular isotopy fixed on a common boundary collar. Its
radius-preserving extension with a radial cutoff supported in
the literal neighborhood, equal to one near the cut, gives the
additional pullback of the graph cap. This preliminary primitive
now has exactly the physical trace of \(A'\) everywhere. The
extension and graph supports are away from all of \(P,T_b\);
the ball's remaining region retains \(\widehat A\).
[E32 relative three-ball isotopy](RETURN_E32_EXIT_GENERATOR_20261201.md#relative-comparison-on-the-original-cut)

For the final collar, choose an angular ball with closure inside the
literal patch, containing the angular supports and \(D_0\) and
disjoint from the projections of \(P,T_b\). Off this angular ball
the two primitives already agree on a uniform thin open two-sided
collar, by compactness and the thick matched complement. The
positive convex curvature path at the cut follows from the half-space
condition on its normal factor for a fixed tangential trace.
Its collar Moser right-hand side obtained by integrating the
difference of the normal curvature components vanishes on the
already matched collar sector. The cutoff flow fixes that
sector and fixes the cut pointwise. By the inverse pullback the
curvatures agree on a thinner open collar. The difference of
primitives there is exact, and the difference potential is constant
on the connected matched collar sector (the complement of the
angular ball). Normalize that constant to zero and cut the potential
off radially. This restores literal agreement with the actual
\(A'\) across the cut, preserves the complete old \(P,T_b\)
wherever the cap is used, and leaves the retained exterior
unchanged. The enlarged matched complement was an intake
prescription; the preliminary graph need not keep its full interior
width where the comparison support approaches the gate.
[Relative collar argument](../../manuscript/ball_filling.tex)

## Second periodic germ inside the small gate

Take a separate changed exterior, with another protected tube
in the rotated gate coordinates. Put \(a_0=\theta_0/128\),
\(b_0=a_0/4,\ b_+=a_0/3\), and
\[
 u=r/s-1,\quad v=|w|-a_0,\quad
 (z_1,z_2)=s(1+u)e^{it}(\sqrt{1-|w|^2},w),\qquad w=|w|e^{i\phi}.
\]
Use the closed tube \(u^2+t^2+v^2\le b_0^2\) and the larger radius
\(b_+\) for cutoffs. Its angular distance from \(n_*\) is at most
\(|t|+\arcsin |w|\le a_0/3+2(4a_0/3)=3a_0<\theta_0/2\).
It is disjoint from \(P^+\) and hence also from the original \(T_b\).
The central radial ray \(n=n_*\) and its angular subgate of radius
\(a_0/4\) clear the new tube, since its angular \(|w|\) is at least
\(3a_0/4\) on the protected tube. The new primitive and curvature are
\[
 A^{(0)}_T=s^2[(u-1)d\phi-vdt],\qquad
 F^{(0)}_T=s^2(du\wedge d\phi+dt\wedge dv),\qquad
 (F^{(0)}_T)^2=2s^4\,du\wedge dt\wedge dv\wedge d\phi .
\]
The rotated Cartesian orientation is positive since its Jacobian
in this order is \(sr^3(a_0+v)>0\).

The positive tensor cone in the global coframe retracts onto
\(S^2\). The prescribed tensor on the enlarged tube retracts to
a loop, which contracts in this cone. Evaluating its contraction
with a cutoff in the transverse radius holds \(F^{(0)}_T\) on an
open neighborhood of the smaller tube while returning to the old
tensor before the enlarged boundary. A separate primitive cutoff
has the same plateau, so the formal jet is genuine there. The
new boundary is \(S^1\times S^2\), with connected exterior
portion \(S^1\times\) open hemisphere above \(S_s\). Boundary
detours give the relative exit toward \(q\) and the movable
exterior path for the relocation. Use the still free central
subgate for transports crossing the cut. The new protected
exterior square-volume is
\((8\pi^2/3)s^4 b_0^3<\pi^2\). The native slack fits this in addition
to the old costs and packing tolerance. The same first-crossing
argument gives an actual positive exact \(A''\) with equal
signed flux, the same full primitive off \(D_0\), the old
end/caps/\(P,T_b\), and the literal second tube germ.

On \(u=0\) the new trace is \(s^2dt\wedge dv\), with oriented
characteristic \(s^2(a_0+v)^{-1}\partial_\phi\). The core is
strictly inside \(D_0\) and its action is \(-2\pi s^2\).
The cross-sectional identity first return is on an internal
meridional section, while full entrance-to-exit data on \(C\)
do not exist. The core remains in \(C\) under any reparametrization
supported in \(C\). This rules out comparison to the standard
traversing trace of \(\widehat A\) there by such a reparametrization.
It neither supplies a general filling obstruction for \(A''\)
nor bears on favorable choices of \(A'\). In particular, the first
genuine native crossing test cannot be inferred from angular
size, the known matching ball, and signed helicity. Even for
a model with actual crossing, small support does not force
\(P_y>0\): a compact radial Hamiltonian equal to \(\pi |W|^2/2\)
near the center, with a disjoint radial bump adjusting its disk
mean to zero, yields exact Hopf helicity and exit derivative
\(-\mathrm{id}\) on a small central disk. Its amplitude scales as
\(O(l^2/T)\), allowing the local positive graph construction.
[Protected periodic-tube replay](RETURN_E33_PERIODIC_REPLAY_20261201.md)

## Per-type partial extension and missing implication

With only a marked pole end held, the same construction works
after choosing \(q\) off the end and any disjoint remote
auxiliary coordinate ball in the compact side. Shrink \(s>0\)
so \(B_{2s}\) lies in the positive \(q\)-chart and
\(\pi^2(64s)^4+\pi^2s^4<\Phi_R\).
For a reference radius \(s_{\rm ref}\), let
\(\mathcal D_\gamma(x)=\gamma x\) and use
\(\widehat A_s=(s/s_{\rm ref})^2\mathcal D_{s_{\rm ref}/s}^*
\widehat A_{s_{\rm ref}}\).
This preserves the Cartesian model normalization and the fixed
dimensionless tube radius. The support and all volume inequalities
scale with \(s\). The
end-relative coframe and exit are available on the original
twice-punctured smooth type. The end slab is the only other
protected volume and the remote auxiliary scale can be made
arbitrarily large before release. Pick a positive relocation
tolerance smaller than the new strict slack. This yields on each
type a changed exterior with a known comparison ball on the
thick complement of one small gate and equal signed gate flux.
The choice of \(s\), supported charts and actual completion is
per type. A single entire matched trace, and a fortiori a
closed witness, does not follow.

For the named native exterior the first remaining positive
input is one actual member whose characteristic crossing is
measured on the entire gate box, followed by its no-fold exit
or another verified graph-height competitor. A different
direct comparison of the entire trace would also suffice by
the collar lemma. The present prescribed germs, scalar and
formal tensor data leave these positive possibilities open.

I checked the finalized E38 return at blob `472a0bb38806`. Its smaller choice
\(\ell=s\theta_0\) is valid since \(s\sin\theta_0<s\theta_0\). Its
ramp bound \(2/T\) therefore gives \(4s^2\theta_0^2/T\), sufficient
for its specified literal prism. The independent reconstruction
above uses a more conservative projection radius. E38's angular
buffer places the original sector and tube in the same connected
fixed collar region, so one normalization of the exact difference
potential preserves both. The geometry, relative formal and genuine
extension, signed volume comparison and inverse transport, and
conditional matching agree at their stated scope. The final wording
does not change the data or estimates used in this replay.
[Final E38 return](RETURN_E38_MATCHED_COMPLEMENT_20261201.md)
