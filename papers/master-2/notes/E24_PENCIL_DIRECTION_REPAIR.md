# DEC E24 · Local promotion of a missing pencil direction

29 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. Actual serving model and effort are
unavailable. This producer proof uses the frozen 373588c input and
the E13–E22 receipts listed below. [E24 request](../research-progress/handoffs/REQUEST_DEC_SPHERE_REPAIR_20261129.md) ·
[03 cap and partial pencil](../../investigations-2/03_lines_and_broken_fibrations/manuscript/marked_caps_and_the_last_zero_circle.tex) ·
[Boundary carrier](E13_PENCIL_BOUNDARY_CARRIER.md) ·
[Axial selection](E19_AXIAL_SELECTION.md) ·
[Fixed-shell replay](../reviews/DEC_E22_ISOLATED_LINK_REPLAY.md)

Fix one boundary direction $v$, a compact $K\subset U_x$, and one
actual cap-degree-zero remainder $R$. The set to protect is the union
of the $K$-indexed pencil spheres and the support of $R$. There are
two constructions of an embedded $\bar\omega$-symplectic sphere in
the lifted class $H$ through $x$ with tangent $v$. A compatible
structure can make it holomorphic while keeping the original
standard cap and the protected curves. One construction uses a
projective affine contraction and localizes the structure change to
a core-side collar of the cap. The second uses the additional
axial-selected shell estimates and agrees with the entire selected
carrier germ on the cap. The result requires a changed compatible
structure, with the new pencil defined for that structure.

## Protected radial cap and a compatible extension

Let $w$ be the affine coordinate of the original normalized
projective cut, with $x=[1:0:0]$ after one unitary change of
coordinates. Protect the fixed closed radial cap
$$
 C=\{|w|\ge r_0\}\cup L,\qquad r_0>0,
$$
on which $J=J_{\rm std}$. The affine coordinate and the scaled
Fubini–Study form extend to a small core-side collar by the actual
open standard gluing collar. If the starting statement gives only
a standard neighborhood of $L$, fix a radial cap inside that
neighborhood. If it gives the whole radial cap as standard up to
its boundary, that whole cap is eligible. Standardness of the
old $J$ on the core side of the chosen radial boundary is unnecessary.

Every point of $C$ lies on a whole standard projective line in $C$.
At a nonzero affine point $w$, use the complex affine line
$w+\mathbb C\xi$ with $\langle w,\xi\rangle_{\mathbb C^2}=0$ and
$\xi\ne0$. Its minimum affine radius is $|w|$, so this includes
radial boundary points. At points of $L$ use $L$ itself or a
displaced line. Each of these lines has lifted class $H$. Positivity
then shows that every cap-degree-zero component misses $C$.
The proper remainder $R$ therefore misses some core-side collar
of the compact $C$ as well. The same argument applies to any
degree-zero component of a pencil limit.

Let $P_K$ be the union of the spheres indexed by $K$. It is compact
by the local smooth pencil and compactness of $K$. The carrier
$B_v$ meets each of these spheres only at $x$: their intersection
is one, is spent at $x$, and the compact sphere cannot be a
component of $B_v$. Every other component of the pencil limit
has degree zero and misses each such sphere. Thus on any fixed
compact interface collar disjoint from $x$, the pencil-limit
support is disjoint from $P_K$. Local support convergence and
compactness give a neighborhood of the limit support in the collar
that stays disjoint from $P_K$ for all sufficiently late $Q_i$.
This separation is between actual subsets of the collar, not
between the entire ambient collar and $P_K$.

Both constructions use this local adaptation of a compatible
structure to a form-positive embedded sphere. Where an initial
compatible metric $g$ already makes the tangent plane of the
sphere invariant, keep it. Along the sphere where a change is
needed, take the $\bar\omega$-orthogonal split
$T\Sigma\oplus(T\Sigma)^{\bar\omega}$ and use the block sum of the
restrictions. If the tangent was already invariant, this leaves
$g$ unchanged. Extend the block metric to a small tubular
neighborhood of the compact part needing a change and blend to
$g$ with a cutoff. Take the cutoff to be one near that part and
to be supported away from the protected sets. Along the sphere
where the cutoff differs from one, the starting metric and the
block metric agree. If $A$ is defined by $g(Au,w)=\bar\omega(u,w)$
for the resulting positive metric, $A(-A^2)^{-1/2}$ is compatible
and respects the split wherever the metric is block diagonal.
This keeps the original structure off the small supports. The
same construction fixes an already holomorphic region when
there is an open neighborhood of that region on the sphere
where the starting structure preserves its tangent.

## Construction 1 · Change the cap tangent while retaining the core

The local graphs of $Q_i$ and $B_v$ at $x$ have homogeneous
coordinates $[1:f_i(t):t]$ and $[1:f(t):t]$. Put
$c_i=f_i'(0)$ and $c=f'(0)$. E13 gives $c_i\to c$. Every slope
$e$ with $|e|\ge r_0$ already occurs in $U_x$: the affine line
$w_2=e$ has minimum radius $|e|$ and its entire projective
completion lies in $C$. Its tangent at $x$ is slope $e$. Thus a
boundary slope satisfies $|c|<r_0$, including the strict
inequality at the radial boundary of the cap.

Choose $a_i=1-\epsilon_i$ with $\epsilon_i\downarrow0$ and
$|c-c_i|/\epsilon_i\to0$, and put $b_i=c-a_i c_i$. The affine map
$$
 F_i(w)=a_i w+(0,b_i)
$$
extends to a projective automorphism fixing $L$ pointwise. Its
action on a graph at $x$ changes $t$ to $t'=t/a_i$ and the
dependent coordinate to $f_i(a_i t')+b_i t'$, which has
derivative $c$. Put $w_i=(0,b_i/\epsilon_i)$. Then
$w_i\to(0,c)$ and $F_i$ contracts toward $w_i$. For large $i$,
$$
 |b_i|<\epsilon_i r_0,\qquad m_i=\epsilon_i r_0-|b_i|>0 .
$$
Consequently $F_i$ maps the closed ball of radius $r_0$ into
the ball of radius $r_0-m_i$. The preimage of the target
collar $\{|w|>r_0-m_i/2\}\cup L$ lies in the original $C$.
This inward buffer is what permits use of the old standard
structure on $C$ alone.

Extend $F_i$ by taking the time-one flow $\Phi_i$ of the vector
field $\log(a_i)(w-w_i)$, multiplied by a radial cutoff that is
one on $C$ and a fixed thin core-side band, and zero farther into
the core. At $L$ use the same projective vector field, where it
is smooth. Take the band small enough that $|w|>|w_i|$ on its
support in the affine chart for all large $i$. At the radial
interfaces the velocity of $|w|^2$ is nonpositive because
$\log(a_i)<0$ and
$|w|^2-\operatorname{Re}\langle w,w_i\rangle>0$. Trajectories
from $C$ to its image stay where the cutoff is one for large
$i$, since the displacement at the compact radial boundary
is $O(\epsilon_i)$. Backward trajectories from the target
collar likewise stay there until they reach original $C$.
Thus the cutoff flow agrees with $F_i$ at the relevant points
of $C$ and its target collar. It equals the identity on the
remaining core and is $C^1$-small on its fixed compact support,
which is disjoint from $Z$.

Let $\Sigma_i=\Phi_i(Q_i)$. This is an embedded sphere in the
same lifted class $H$ because $\Phi_i$ is isotopic to the
identity through maps fixing a neighborhood of $Z$. It is
form-positive: on the fixed compact support the original
$J$-complex planes have a uniform strictly positive
$\bar\omega$-margin, and the ambient map is $C^1$-small there.
It is $J_{\rm std}$-holomorphic on the target collar of $C$,
which contains all of $C$, and its tangent at $x$ is exactly
$v$. On the core away from the cutoff collar it remains $Q_i$.

For the compatible modification, first use the standard
compatible metric around the moved sphere slightly outside
$C$ in the target collar. Blend to the original compatible
metric, using a cutoff local to the moved sphere and supported
in the core-side collar. Across the boundary of $C$ the two
metric tensors already agree on the cap side. This blending
is smooth and leaves $C$ fixed. Use a narrower target collar of
$C$ as a region where the base structure now already
preserves $T\Sigma_i$. Apply the block-metric modification to the
remaining compact subset where the tangent requires a change.
Its supports are separated from $C$ and lie in the chosen
core-side collar. The separation from $P_K$ follows from the
limit argument above and the smallness of the move. Choose
the collar thinner than the positive separation from $R$,
and disjoint from the specified exact zero tube. Thus the
new $J$ equals the old one on the whole fixed cap, the exact
zero tube, and a neighborhood of the protected outside-cap
curve portions. On the cap itself it also keeps every old
holomorphic curve there. The construction preserves the
desired tangent, whereas the higher cap Taylor coefficients
of $\Sigma_i$ can differ from those of $B_v$.

## Construction 2 · Exact cap germ using the regular shells

Use the additional axial-selected input. It gives $n_v=0$,
pencil limit equal to $B_v$ with multiplicity one and full area
$a$, a finite contact set $\overline B_v\cap Z$, and
$B_v\cap R=\varnothing$ on the open symplectic locus. Choose
finitely many disjoint physical coordinate balls about the
contacts in the exact twisted tube. Pick regular radii, with
a narrow band on each side, so that the shells meet $B_v$
transversely in its regular embedded locus. The two axial points
miss $\overline B_v$ by isolation of the contact. Such radii
exist by applying Sard on the smooth normalization and avoiding
the discrete singular values on compact punctured portions.
The exact tube makes the small physical chart single-valued
by choosing it inside a lift that projects injectively.

There are no singularities of $B_v$ on $C$. At any point of $C$
a whole line in $C$ meets $B_v$ with total intersection one
and cannot share a component. A second local branch would
give a second positive contribution. A critical preimage,
including a cusp, or a tangency to this line would have local
intersection greater than one. Thus there is one smooth local
branch there. After the contact balls are excised, the remaining
support of $B_v$ is compact and separated from $Z$, with only
finitely many singular points. Excise each in a smooth coordinate
ball disjoint from $C$, $Z$, and the other balls, again choosing
a regular shell. This argument allows arbitrary interior
singularities inside those balls. [Local intersection number and equality case, Wendl, *Lectures on Holomorphic Curves*, Theorem 2.16.1](https://www2.mathematik.hu-berlin.de/~wendl/pub/jhol_bookv33_2.pdf)

Use narrower bands inside the chosen shells. On the closed
exterior with enough band overlap, the truncated support of
$B_v$ is a compact embedded surface with boundary. The closed
$Q_i$ have no additional portions approaching the axis in this
exterior. To see the whole-exterior assertion, pass to a
hypothetical sequence of visits tending to the axis outside
the smaller contact balls. A subsequence converges to an
axis point outside the contact set. The uniform fixed-scale
form-area lower bound of E22 at the projected visit centers
contradicts convergence of the full form area to $a$, all
carried by $B_v$. Away from the axis, local support convergence
already excludes all visits away from the carrier. On a
finite cover of the compact regular exterior and the bands,
the calibrated multiplicity-one convergence of E22 thus gives
one $C^1$-small normal graph of $Q_i$ over the smooth exterior
sheet. There are no other $Q_i$ sheets in the exterior or
bands. Compact symplectic-locus patches suffice for the same
claim around the off-axis singularity balls.

Let $s_i$ be that normal section, chosen over the exterior with
band overlap. Replace it by $\theta s_i$, where $\theta=0$
on the exterior beyond the bands and $\theta=1$ near the inner
edge of each band. Inside all balls below the bands keep the
actual $Q_i$ pieces. For large $i$ a fiberwise translation
by $(\theta-1)s_i$ cut off in the normal neighborhood gives
an ambient isotopy of $Q_i$ to this patched sphere. The same
conclusion follows from the $C^1$-small interpolation of
embedded graphs. The graph remains form-positive, by the
strict compact margin of the regular exterior, and the
untouched inside pieces come from the original holomorphic
sphere. No separate condition on their genus or the number
of their disk pieces is needed, since the complete surface
is isotopic to the whole $Q_i$. The sphere equals $B_v$ on
the cap and in the entire outer region outside the bands.

The tangent needs a compatible adjustment only in the
transition bands and close to their portions of the smooth
carrier. This is crucial when a protected curve meets the
ambient shell at a different point. The actual sheet
$B_v$ is disjoint there from $P_K$ and $R$, and the relevant
band portion is compact and away from $Z$. Small neighborhoods
of the actual active portions therefore miss both protected
sets and the cap. The block-metric construction gives the
localized compatible adjustment. The zero germ is unchanged
on some entire smaller tube. Where the interpolation lies
inside the originally specified larger exact tube, this
second construction may alter its compatible structure away
from the zero germ. Construction 1 avoids that change and
does not use the multi-shell estimates.

## Effect on the pencil and the remainder

The new compatible structure equals the original structure
on $C$ and near $Z$. Multiplying its compatible metric by the
original positive scale factor on the symplectic locus, and
using the old metric in the unchanged zero neighborhood,
produces a smooth adapted metric on the capped manifold.
The original form is still closed, positive away from the same
zero circle, and self-dual and harmonic for this metric.
The cap form, cut chart, pole marking, preparation, leading
residue, and specified holomorphic remainder $R$ are preserved.
Its area and meridian pairing use the unchanged form and
orientation. This argument retains $R$ as a curve and does
not identify it with an actual limit of solutions of the new
Seiberg–Witten equations.

The new embedded sphere has class $H$ and normal degree one.
The embedded sphere's normal index is four, with automatic
regularity. The local evaluation argument from the 03 partial
pencil applies: a nonzero normal kernel section has at most
one zero, so imposing $x$ is regular and the tangent-line map
is a local diffeomorphism on that two-real-dimensional family.
Thus $v$ is interior for the new pencil, while every old sphere
indexed by $K$ is still holomorphic. A finite repetition of
this operation gives no limiting structure or simultaneous
coverage; the original properness argument still applies to
each newly formed pencil. No geometric disk spanning $Z$ or
relative removal follows from this promotion.
