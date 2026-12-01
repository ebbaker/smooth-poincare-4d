# QAF-E92 · Contracting folded upper arcs with their endpoint parametrizations

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded analytical E92 under B23. The
[R39 request](REQUEST_R39_E92_E93_20261201.md), blob **28f22bce7875**,
designates GPT-6.2 Sol/ultra. Exact serving settings are unavailable.
Baseline **c6c8e6e93775**. Inputs are the physical placement in
[E59](RETURN_E59_INLET_FACTORIZATION_20261201.md) **80cc1450a497**,
[E81](RETURN_E81_SIDE_SWEEP_20261201.md) **45f9f6168d84**,
[E84](RETURN_E84_SIDE_FLIGHT_BUDGET_20261201.md) **9e550f3a9126**,
[E85](RETURN_E85_FOLDED_SIDE_ARCS_20261201.md) **7c166e95bb64**,
[E87](RETURN_E87_ACTUAL_EDGE_FLIGHTS_20261201.md) **a6708cf68f55** and
the working [side-swept manuscript](../../manuscript/side_swept_cut.tex)
**ae364c61ad80**. This is a conditional smooth topology and
embedding check.

The full measured side-return hypothesis gives a smooth family
of proper parametrized upper arcs. It admits a jointly smooth
contraction through proper planar arcs with common time collars
and the given stationary \(x\) collars. A positive-scale
dilation gives an explicit initial portion of the replay.
Upon fitting the signed rim budgets, the whole cut has E81's
relative three-ball extension, also for physical \(y\) turns.

## Physical hypotheses and the marked upper family

Use the smooth oriented twice-punctured minus Miller–Schupp
specimen, the fixed E38 native \(A'\), one actual E57 ball \(B_U\)
in the E59 first inlet, the original end, both framed attachments
and cap germs, the comparison center \(J\), and the full rounded
held set \(C\). Use the actual product in \((I,t,x,y)\), with
\(I=r^2/2\), \(I_0=s^2/2\), \(s=1/128\) and
\(I_-<I_0<I_+\). Its closed radial lifts lie inside the free
cone and miss the later slot and the curved box. The full
germs on the box's exterior faces and on the lower and upper
rims are \(\lambda=I\,dt+(x\,dy-y\,dx)/2\). For \(F=dB_U\),
use \(Z\) with \(\iota_ZF=-dx\), so \(Zx=0\) and \(Z=\partial_y\)
on those literal germs. Assume every \((I_0,T,x,a)\) has a finite
first hit at \(y=b\) and stays in the true product, with strict
two-sided radial clearance throughout. Here \(a<b\) are the
inner boundaries of the two literal rims.
[E81 field and clock](RETURN_E81_SIDE_SWEEP_20261201.md#hamiltonian-side-flow-and-the-core-trace)

Transversality gives smooth first-hit times \(\tau_+(T,x)\).
A trajectory stays in \(a<y<b\) between launch and first hit.
A return to \(a\) from above would have nonpositive \(dy(Z)\)
there, whereas the literal collar has \(dy(Z)=1\). The first
upper hit has the same positive speed. Uniqueness prevents
two distinct launches at a fixed \(x\) from having the same
upper hit. An immersed marked arc also results. For the full
map of launch directions and \(Z\), independence follows from
transversality at launch and the differential of the flow.
Taking a transverse upper section projects along \(Z\) and
preserves independence of the launch directions. The resulting
map is
\[
       (T,x)\longmapsto (\Gamma_x(T),x,b),\qquad
       \Gamma_x(T)=(I_b(T,x),t_b(T,x)).
\]
Each \(\Gamma_x\) is a proper parametrized arc in the same
physical \((I,t)\) rectangle \(R=[I_-,I_+]\times[t_0,t_1]\).
The literal time-face and \(x\)-wall germs give
\(\Gamma_x(T)=e(T)=(I_0,T)\) on common time collars and for
\(x\) in the \(x\)-end collars. The physical time collars are
invariant under the side field, which is \(\partial_y\) there.
Thus one can choose the planar working rectangle inside those
time margins, with the deformed arcs clear of the portions
held fixed and with the omitted flat ends extended by identity.
The statement allows zeros or changes of sign of
\(\partial_T t_b\). [E84 folded versus oriented output](RETURN_E84_SIDE_FLIGHT_BUDGET_20261201.md#terminal-orientation-and-inverse-support)

## A smooth contraction relative to the planar and parameter collars

For this step the only inputs are a smooth \(x\)-family
\(\Gamma_x\) of those proper parametrized arcs, the standard
endpoint parametrizations and common boundary collars. Work
with the group of smooth planar diffeomorphisms of \(R\) equal
to the identity near its boundary. In affine rectangle
coordinates Smale's Theorem B gives its contractibility in the
\(C^r\) topology, and \(r=1\) suffices here. Checked the theorem
statement on printed p. 621 and the homotopy formulation on
p. 624 in the primary transcription.
[Smale 1959, Theorems B and 4](https://doczz.net/doc/8562804/diffeomorphisms-of-the-2)
· [Article DOI](https://doi.org/10.1090/S0002-9939-1959-0112149-8)

First lift the arc family explicitly to an ambient path \(g_x\)
starting at the identity. On the moving arc prescribe the
planar vector field \(V_x(\Gamma_x(T))=\partial_x\Gamma_x(T)\).
The variation has compact planar support away from the outer
faces. Extend using a normal tubular neighborhood of each arc,
constant in its normal coordinate near the arc and cut off
outside a smaller tube. The extensions can be chosen smoothly
over the compact \(x\) interval. For instance use unit normals
and a uniform normal width on the compact nonstationary subarc,
with an additional cutoff in the source parameter inside the
fixed-end collars. Integration in \(x\) gives
\(g_x e=\Gamma_x\) and a common planar support margin. At the
last parameter \(g_x\) fixes \(e\) pointwise.

The stabilizer of the parametrized \(e\) is path connected in
this group. In coordinates \((t,n)\) with \(n=I-I_0\), a terminal
lift fixing \(e\) has the form
\((t+nA(t,n),nD(t,n))\), with \(D(t,0)>0\) by
orientation. In a thin common strip put
\[
 (t,n)\longmapsto
 (t+n\eta(n)A,\ n[1+\eta(n)(D-1)]),
\]
where \(\eta=0\) near zero, \(\eta=1\) outside the strip, and
\(\sup |n\eta'|\) is arbitrarily small using a smooth logarithmic
ramp. Interpolating \(\eta\) from the constant one keeps positive
Jacobian. In fact the tangential diagonal term is \(1+O(n)\),
the lower normal diagonal term is a convex combination of \(1\)
and \(D\) up to a uniformly small error, and the product of the
two off-diagonal terms is \(O(n)\). Extend by the original
diffeomorphism outside the strip. Each interpolation is a
diffeomorphism, by positive Jacobian and properness and degree
one after extending it by identity outside \(R\). It fixes
\(e\) and the given ambient boundary collar. The new map is
the identity on a strip about \(e\). Its restrictions to the two
sides are diffeomorphisms of rectangles, each equal to the
identity near all of its boundary. Apply Smale's theorem to
join both to the identity and keep the seam fixed.

Here is a precision about the use of Smale's boundary
neighborhood convention. On a compact parameter family of
diffeomorphisms as supplied by the theorem, all the boundary
jets through order one equal those of the identity. Continuity
in \(C^1\) makes \(D(g-\mathrm{id})\) uniformly small in a thin
boundary neighborhood. Thus \(|g-\mathrm{id}|\) is bounded
there by that small derivative norm times the distance to
the boundary. Multiply \(g-\mathrm{id}\) by a fixed smooth
cutoff that is zero near the boundary and one beyond a small
fixed collar. In a rectangle one can use a product of
one-variable face cutoffs. Derivatives of these cutoffs are
\(O(\text{width}^{-1})\), and on their supports the displacement
is \(O(\text{width}\,\|D(g-\mathrm{id})\|)\). The resulting
family keeps positive Jacobian and the same endpoint maps by
choosing the collar inside their common fixed region. Properness
and the degree argument give diffeomorphisms. The two half-box
paths can now be joined along a uniform fixed strip. Continuous
parameter paths suffice for the topological contraction below.

Append to \(g_x\) a stabilizer path back to the identity,
forming a based loop of ambient diffeomorphisms. In projection
to the arc \(e\), the appended path is constant. Apply Smale's
contraction to the based loop. A contraction of the group can
be made based by composing with the inverse of the image of
the identity at each stage. It yields a based contraction
of the original \(x\)-loop of arcs, since the appended constant
segment can be removed by a based reparametrization. To
preserve preassigned stationary \(x\) collars, do this on the
intervening \(x\) interval and extend by constant arcs on the
rest. The ambient collar cutoff in the preceding paragraph
can be used on the compact contraction before projecting to
the arcs. It preserves the lifted initial loop by taking that
collar inside the initial loop's common fixed neighborhood.

Make the contraction jointly smooth while retaining the
initial family and the prescribed flat parameter parts.
It is continuous into the \(C^1\) space of arcs, equal to
\(e\) on a common time collar, flat on the specified \(x\)
collars and at the final stage, and equal to the given smooth
\(\Gamma_x\) initially. On this closed relative parameter set
the values agree with the smooth family
\(e+\chi(v)(\Gamma_x-e)\), where \(\chi\) equals one near the
initial stage and zero near the final stage. This smooth
family is uniformly close to the continuous contraction in
\(C^1\) on a sufficiently small neighborhood of the relative
set. On the rest, take finite interpolation of fixed smooth
arcs sampled at nearby parameters using a smooth partition
of unity. Its uniform \(C^1\) error in \(T\) can be arbitrarily
small. Blend with the named smooth relative values in the
small neighborhood. Compactness of the original family and
openness of proper embeddings in the \(C^1\) topology with
these fixed collars preserve all embeddings. The approximate
maps are unchanged on the common time collars and smooth in
all variables. A smooth stage change, constant near both
ends, gives stationary stages for joining. This supplies a
smooth contraction \(H_{x,v}(T)\), \(0\le v\le1\), through
proper parametrized arcs with \(H_{x,0}=\Gamma_x\) and
\(H_{x,1}=e\).

## Explicit positive-scale initialization in the original coordinates

Choose \(t_c\) strictly inside the working time interval and
write \(o=(I_0,t_c)\). Extend \(\Gamma_x\) and the contraction
in \(T\) as the same straight marked line outside that interval.
For \(0<\epsilon\le d\le1\) put
\[
 C_d(x,T)
 =o+d\bigl(\Gamma_x(t_c+(T-t_c)/d)-o\bigr).
\]
For each positive \(d\) this is the composition of one
orientation-preserving reparametrization of the extended line,
one embedding and one ambient dilation about \(o\). The
nonflat source and its image both shrink towards \(o\) in their
respective coordinates. Their \(I\) bounds are the convex
combinations of the measured bounds and \(I_0\). The same
holds for the physical time bounds with \(t_c\). This gives
common actual time and \(x\) collars and both radial margins
throughout \(d\in[\epsilon,1]\). For the part following
\(C_\epsilon\), use
\[
       o+\epsilon\bigl(H_{x,v}(t_c+(T-t_c)/\epsilon)-o\bigr).
\]
The whole contraction part then lies inside the
\(\epsilon\)-scaled support in physical time and radius and has
uniform derivative bounds from the fixed smooth unscaled
family. Stationary stage collars give smooth joins from the
actual \(\Gamma_x\) at \(b\) to the dilation, from the dilation
to the scaled contraction, and then to the flat upper face.
No orientation of the physical time projection enters.
Taking a limit of the dilation alone at \(d=0\) generally
fails in \(C^1\). Indeed its \(T\) derivative at \(t_c+d\sigma\)
is \(\Gamma'_x(t_c+\sigma)\), which need not agree with the
constant tangent even as \(d\downarrow0\). The positive
initialization scale followed by the true scaled contraction
avoids that limit. The rim width and the signed trace
cost are separate calculations in E93.

## Embedded core plus rims and the E81 ambient extension

Use the normalized E81 increasing clock \(\tau(T,x,Y)\),
with the unit physical \(y\)-slope in both edge collars of
the core. Its first and last formulas are
\(\tau=Y-a\) and \(\tau=\tau_+(T,x)+Y-b\), respectively. Since
the field is \(\partial_y\) near the two sections, the planar
coordinates are constant in these collars and \(y=Y\).
The core map has rank three by independence of the launch
directions and \(Z\), with \(\tau_Y>0\), and is injective by the
first-hit and uniqueness argument. The pullback on it is
\(dx\wedge d\tau\). This requires no sign for \(dy(Z)\) away
from the two collars. The physical \(y\) coordinate on the
core lies strictly between \(a\) and \(b\) away from its end
sections.

In the lower rim use the flat parametrization. In the upper
rim use \(x=x,\ y=Y\) and the smoothly scheduled planar arc.
At each \(x,Y\) the upper arc is embedded. If its scale or
stage schedule depends smoothly on \(x,Y\), its \(T\)
derivative is still the derivative of a single planar arc.
The rim pieces and core have disjoint physical \(y\)-interiors.
Their collar parametrizations coincide at the joins. At each
fixed \(x\) the joined piece is a proper parametrized embedded
disk in the physical three-dimensional \((I,t,y)\) box,
standard on all boundary collars and for \(x\) near both
ends. Rounding the rectangle and the three-ball in the
already flat margins leaves the compact nonflat portion in
the interior. The radial clearance permits this rounding
without changing the physical support or touching the
protected external sets.

The family of joined disks is a based loop in the space of
smooth proper \(D^2\) embeddings in \(D^3\) with prescribed
parametrized boundary. Hatcher's Appendix (5), printed
p. 605, gives contractibility of this space in the smooth
category. The primary passage, including the fibration just
preceding (5), was checked in the indexed page of the
author's PDF. The collar and smoothing step of E81 applies.
In its collar coordinates along the equator the embedding
has components \((z+uA,uB,uD)\) with \(D>0\). On the compact
parameter family, the logarithmic cutoff in \(u\) retains
positive normal derivative and a degree-one angular
coordinate on each collar circle. At fixed target angle,
the inward component strictly increases in \(u\). This
keeps the modified collar embedded. A thinner supported
modification stays disjoint from the unchanged compact
interior by their uniform distances to the ambient boundary.
E81's relative parameter smoothing then gives smooth
isotopies with common fixed collars and the given flat
\(x\)-end families. [Hatcher 1983, Appendix (5), p. 605](https://pi.math.cornell.edu/~hatcher/Papers/SmaleConjecture.pdf#page=53)
· [E81 collar and ambient extension](RETURN_E81_SIDE_SWEEP_20261201.md#relative-isotopy-of-the-folded-closed-piece)

Reverse the contraction to move the flat disk to the given
parametrized one and extend its velocity by a smooth
tubular neighborhood at fixed \(x\). The support of the moving
velocity is compact in the interior because the disk family
has common fixed collars. The extension is smooth jointly
in \(x\) and isotopy stage and can be zero in the \(x\) collars.
Integrating it at each fixed \(x\) gives an ambient isotopy
inside the original physical first product. It extends by
identity elsewhere and induces the actual parametrized
pullback of the comparison curvature on its cut. The ambient
pullback is smooth with positive curvature on the same ball.
The isotopy step uses the topology of the completed
parametrized disks. E85's more explicit planar flow isotopy
has the additional increasing-\(y\) hypothesis.
[E85 explicit planar isotopy](RETURN_E85_FOLDED_SIDE_ARCS_20261201.md#signed-cost-and-an-explicit-relative-ambient-isotopy)

This closes the conditional relative topology check. The
actual E87 support-edge strip has measured regional flights.
Full first-hit data and strict physical and signed budgets
remain to be verified on the same ball's residual core.
The [sole register](../REGISTER.md) retains the E40/E41
release conditions.
