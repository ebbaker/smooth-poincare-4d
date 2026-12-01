# QAF-E121 · Signed area of whole side sections and graph-defect extrema

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded non-author analytical E121 under B23.
Scientific baseline **634f5a9a4d50**, checkout **c273fe950b43**.
The [R48 request](REQUEST_R48_E121_20261201.md), blob **446ff4f95883**,
designates bounded gpt-6.2-sol/ultra dispatch. Exact serving variant
and effort are unavailable. Inputs include
[E105](RETURN_E105_CORE_HEIGHTS_20261201.md) **8d84d7f7a7fb**,
[E117](RETURN_E117_ANGULAR_PROJECTION_20261201.md) **1a3b72358bcc**,
and the [E120 freeze](REQUEST_R48_E120_20261201.md) **a768af6d03f0**.
No field coefficients or trajectories were sampled.

Keep the smooth oriented twice-punctured minus Miller–Schupp specimen,
the original E38 native exterior, E57 comparison \(B=B_U\) in E59's
physical inlet and the unamended E64/E70 path. The original pole and
end, both attachments and cap germs, comparison center \(J\), full
rounded \(C\) and curved germs stay fixed. Use \(s=1/128,\ I=r^2/2\),
\(I_0=s^2/2\) in the positive physical box
\([I_-,I_+]\times J_t\times J_x\times[a,b]\) with both radial margins
and literal time and side rims. The smooth real exact positive-square
curvature is \(F=dB\), and its physical side field obeys
\(\iota_Z F=-dx\). On the literal rims \(B=\lambda=I\,dt+(x\,dy-y\,dx)/2\)
and \(Z=\partial_y\).

## The signed area of an entirely returning flat time arc

Fix \(x\) and assume strict side return for every \(p\in J_t=[p_-,p_+]\)
started at \((I_0,p,x,a)\). Hold both literal time ends. The first
upper hit is \((I_0+U(p),V(p),x,b)\). Both radial clearances and upper
transversality give locally smooth return, so compactness gives a
smooth elapsed hit time \(\tau_b(p)\), a positive minimum radial
clearance on the swept set, and a finite maximum elapsed time.
The upper arc is embedded. Locally the section-to-section hit on the
full \((I,p)\) plane is a diffeomorphism by upper and lower
transversality and the reversed flow. Distinct launches cannot meet
at their upper hit, since uniqueness would put two entrances on
one orbit and the literal lower rim excludes reentry. Its endpoints
are \((I_0,p_\pm)\) with literal neighborhoods. Its interior time
coordinates stay in \((p_-,p_+)\) by the invariant time-face germs.

Use the smooth swept strip parametrized by \(p\) and elapsed time
\(\theta\tau_b(p)\), \(0\le\theta\le1\). Its pullback of \(F\) is
zero because one tangent is parallel to \(Z\) and the other lies
in \(x=\mathrm{const}\). Stokes for \(B\) matches the integral along
the outgoing arc, oriented by increasing lower \(p\), to the one
along the lower arc. The two vertical boundary flights have
opposite integrals \(x(b-a)/2\) and \(-x(b-a)/2\). Along the
upper and lower time arcs the \((x\,dy-y\,dx)/2\) part vanishes.
Consequently
\[
 \int_{p_-}^{p_+}(I_0+U)V_p\,dp=I_0(p_+-p_-),\qquad
 \int_{p_-}^{p_+} U\,dV=0. \tag{1}
\]
This derivation uses the whole actual time section and permits
turns of \(y\) and folds of \(V\).

If \(U\ge0\) and \(U>0\) somewhere, use upper-section planar
coordinates \((V,U)\). Close the oriented embedded arc from
right to left by vertical segments at \(p_\pm\) and a horizontal
segment at \(U=-d\), where \(0<d<I_0-I_-\). The closure lies in
the physical radial and time rectangle. The resulting piecewise
smooth Jordan curve is clockwise, as seen on its lower segment
where the bounded domain lies above it. Its interior contains
the open rectangle \((p_-,p_+)\times(-d,0)\), since this connected
rectangle misses the Jordan curve and lies on its interior side
next to the lower segment. An interior point of the upper arc
with \(U>0\) also has positive Jordan interior area above \(U=0\)
in a small neighborhood, by embeddedness and regularity of that
arc. Stokes with \(d(U\,dV)=-dV\wedge dU\) on this closure gives
\[
 \int_{\rm arc}U\,dV+d(p_+-p_-)
     =\operatorname{area}(\text{Jordan domain})
     >d(p_+-p_-).
\]
This contradicts (1). Reflection \(U\mapsto-U\) gives the
analogous contradiction for \(U\le0\) nonzero, using a closure
at a strictly legal positive height in the original section.
Therefore either \(U\equiv0\), or \(U\) takes both strict signs.
In the second case choose two interior labels of opposite signs.
Continuity places an interior zero between them in the original
\(p\) order. The zero may be nonisolated, nontransverse or coincident
with a fold. In the flat-exit case, injectivity and the marked
end germs imply that \(V\) is increasing. The argument gives no
bound on the size of a nonflat excursion. For a displaced input
\(D\), the corresponding strip identity is instead
\(\int U\,dV=\int D\,dp\), which allows one-signed outgoing heights.

## Strict local budgets at a returning flat zero

Suppose a flat launch at \((p_0,x_0)\) has strict two-sided
return and \(U=0\) there, whether or not the whole fixed-\(x\)
section is known. Extend the reference hit by a short true literal
upper overshoot. Smooth dependence before that time and both
positive radial clearances give an open flat-launch neighborhood
with actual smooth \(U,V,\tau_b\) and positive time. At the zero,
\(P=UV_p=0\), \(B_1=UV_x=0\) and the E105 envelope is \(M=|P|=0\).
In a smaller neighborhood the one identity inverse clock
\(\xi=p\) can be used with, for example,
\[
 L_\ell \xi_p+D\xi_x=L_\ell>0,\qquad
 (B_1+L_r)\xi_p-P\xi_x>L_r/2,\qquad
 |J_t|\,M/(2T_*d_*)<1/2<\xi_p .
\]
All widths and times are those of the physical rims and later
slot, including the latter's outward plateau. This proves strict
local margins for the same clock even if \(V_p=0\) at the
zero. The last pointwise estimate also bounds the integral over
the tested labels only. It gives no budget for the rest of the
time arc or for the rest of the \(x\) range, and gives no relative
joining condition across an artificial patch boundary.
[E105 one-clock conditions](RETURN_E105_CORE_HEIGHTS_20261201.md#a-common-retiming-of-the-displaced-graph).

## A full time strip at an extremal graph-restricted defect

Let \(D(p,x)\le0\) be a smooth relative launch graph with
strict radial clearance. The flat choice \(D=0\) is included.
Define the open set
\[
 \mathcal O_D=\{(p,x):\ \exists y\in(a,b),\
 (Z-\partial_y)(I_0+D(p,x),p,x,y)\ne0\}.
\]
It uses the genuine field on the entire straight reference line
at the selected height. It is open by continuity and projection,
and the literal collars separate it from the physical time and
\(x\) faces. If it is
empty, the graph returns literally everywhere. Otherwise let
\(x_*\) be the supremum of its \(x\) projection. Openness and
the held \(x\)-margin imply \(x_*\in\operatorname{int}J_x\) and
\((p,x_*)\notin\mathcal O_D\) for every \(p\). At \(x=x_*\)
and on its outer side all reference lines are actual. Their
upper data are \(U=D,\ V=p,\ \tau_b=b-a\).

The full compact set of lines at \(x_*\) has common positive
radial margins given by the minima of \(I_0+D-I_-\) and
\(I_+-I_0-D\) over \(p\in J_t\). Extend all of them to the same
short positive literal overshoot. A common smooth-flow
neighborhood then gives a positive-width \(x\)-strip about
\(x_*\) on which every \(p\) returns. In detail, restrict the
trajectory error through the overshoot time to less than half
the smaller of the two radial margins and the overshoot in the
physical coordinates. Radial contact is excluded before that
time, and the positive overshoot forces the upper hit. The
literal time faces are invariant, and the lower rim excludes
first exit there. Upper transversality gives the smooth true
elapsed time on this whole strip, approaching \(b-a>0\)
uniformly as the strip shrinks.

Smoothness and equality on the open outer side show that the
jets of \(U-D,V-p,\tau_b-(b-a)\) vanish at \(x_*\). In particular
\(V_p=1,\ V_x=0,\ P=D,\ B_1=0,\ M=0\) on the full section.
The last equality uses \(D\le0\). Compactness in \(p\) gives
the same strict identity-clock margins as above on a narrower
strip, with the appropriate displaced envelope
\(M=\max(0,D,P,|P-D|)\). Shrinking also gives \(V_p>0\),
so there are no folds on this certified strip. The analogous
statement holds at the infimum of the active \(x\) projection.

There are labels of \(\mathcal O_D\) arbitrarily close to
\(x_*\) from the active side, hence in the certified strip.
Their actual complete flights encounter a nonzero field defect
before the upper hit. If the actual field were literal along
one of those entire flights, it would be its straight
reference line and would sample the specified nonzero value,
a contradiction. This conclusion concerns the trajectory and
allows its outgoing height and time to equal the literal
values. As a separate local check, on a literal positive box
add \(\varepsilon f\,dt\) with smooth compact support inside
the box and \(f=\chi(I)u(t,x)v'(y)\), \(\chi(I_0)\ne0\).
Then \(h=1+\varepsilon f_I>0\) for small \(\varepsilon\),
\(F_{ty}=-\varepsilon f_y\), \(Z^t=0\), \(Z^y=1\), and
\(I+\varepsilon f\) is constant along the flight. The strictly
increasing function \(I+\varepsilon f\) equals \(I\) near both
radial faces and \(y\)-rims, so every flight retains both
clearances and has literal exit and elapsed time while some
flat flights are nonliteral inside. The flat-cut flux change
of this box is \(2\varepsilon\int f(I_0,t,x,y)\,dt\,dx\,dy=0\)
by the compact support of \(v\). This control provides no
coefficients on the frozen comparator.

The extremal-strip conclusion is qualitative and conditional
on nonempty \(\mathcal O_D\) for an actual nonliteral flight.
No nonemptiness or quantitative strip width was measured on
the original graph. Whole-core return, the common-clock budgets
on all labels, E40, E41 and recognition remain open.
