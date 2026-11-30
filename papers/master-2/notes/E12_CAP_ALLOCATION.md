# DEC E12 · Component allocation on the original projective cap

29 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Actual serving model and reasoning effort are
unavailable. This is the bounded analytical return to
[request r1](../research-progress/handoffs/REQUEST_DEC_ALLOCATION_20261129.md)
on checkout `373588cbba38785bec07cb6ea0d544568c1baa0d`.
The cap, pairing, partial pencil and two-point inputs are from the
[03 manuscript](../../investigations-2/03_lines_and_broken_fibrations/manuscript/marked_caps_and_the_last_zero_circle.tex),
“Closed curves and pointed currents of cap degree one.” The argument
below is a producer proof awaiting independent reconstruction.

## Result on the fixed input

Keep the original smooth oriented capped pair $(Y,\bar\omega)$, its
adapted $J$ standard on the projective cap near $L_\infty$, its one
transverse twisted zero circle $Z$, and $x\in L_\infty$. Write
$W=Y\setminus Z$, $H=[L_\infty]$ also for the lift to $H_2(W)$,
$a=\int_{L_\infty}\bar\omega>0$, and $P>0$ for the absolute primitive
period at $Z$. Orient the meridian $S$ by $T_0\cdot S=+1$.

There is one open neighborhood $N$ of $L_\infty$ disjoint from
every cap-degree-zero component of every positive finite-energy
current in the manuscript's proper-normalization class. For each
$y\in N\setminus\{x\}$, both marks of every determinant-$5h$ pointed
current lie on its unique weight-one cap-degree-one component.

There are choices of $y\in N$ arbitrarily close to $x$ outside
the pencil for which that component is necessarily noncompact and
has meridian pairing $n\le 0$. For each such $y$ constructed
below, its support is determined by a germ of the limit of a fixed
sequence of pencil spheres. At least one cap-degree-zero component
is still required, carrying with the other such components the total
meridian pairing $1-n$.

## Uniform exclusion on the cap

In the dual projective plane, restrict to an open neighborhood
$\mathcal V$ of $L_\infty$ all of whose whole lines lie in the
standard part of the fixed cap. Such a neighborhood exists by
compactness of the marked line and of the projective incidence
space. The union $N$ of the lines of $\mathcal V$ is open since
the incidence projection to the point variable is a submersion.
In particular $N$ contains the entire marked line, including $x$.
The lines of $\mathcal V$ are allowed to miss $x$.

All these lines represent $H$ in $W$. If an irreducible component
$B$ of cap degree zero contained a point of $N$, choose any such
line $\ell$ through that point. A common branch would make the
line a component, of degree one. Otherwise positivity gives a
positive local contribution to $B\cdot\ell=B\cdot L_\infty=0$.
There are finitely many intersections by properness and compactness
of $\ell$. This contradiction applies to every $B$, regardless
of the choice of limit or mark. The same displaced-line argument
gives nonnegative cap degree on each component. The two-point
current has total cap degree one, so the positive integral
multiplicities give exactly one degree-one component of weight one.
[Taubes, Theorem 2.2 and §7(f)](https://arxiv.org/pdf/math/9907199) ·
[Gromov, §2.4.A](https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/945.pdf)

## Limits at a missing pencil direction

Use the manuscript's partial pencil at $x$, with open proper
direction set $U_x\subset\mathbb{CP}^1$. Choose distinct directions
in $U_x$ tending to a point of $\partial U_x$, and let $Q_i$ be
their spheres. The manuscript's last assertion about the pencil gives
$\min_{Q_i}\operatorname{dist}(\cdot,Z)\to0$. Each $Q_i$ is
embedded and represents $H$ in $W$, with area $a$.

Use the smooth almost Hermitian metric
$g_\omega=\bar\omega(\,\cdot\,,J\,\cdot\,)$ on $W$. This
auxiliary metric computes areas on $J$-curves as $\bar\omega$-areas
and changes neither $J$ nor the metric in the two-point theorem.
Choose a nested relatively compact open smooth exhaustion $W_i$ of
$W$, with $\overline W_i\subset W_{i+1}$ and $Q_i\subset W_i$.
For instance the tube radii discarded around $Z$ can be chosen
successively smaller to achieve the inclusions. Restrict the same
$(J,g_\omega)$ to each $W_i$. The embedded parametrizations of
$Q_i$ are proper stable boundaryless curves into $W_i$, with the
preimage of $x$ marked and with no nodes. Over each fixed $W_k$
the induced areas are bounded by $a$, all preimage surfaces are
planar, and the number of marked and nodal points is bounded by one.
These are the hypotheses of Fish–Hofer's exhaustive Gromov
compactness theorem. Pass to a subsequence with proper boundaryless
marked nodal limit $u_\ast$ into $W$.
[Fish–Hofer, *Exhaustive Gromov compactness for pseudoholomorphic
curves*, Astérisque 415 (2020), pp. 87–112, Theorem 1,
Definitions 2.16, 2.20 and 2.21](https://doi.org/10.24033/ast.1101)
· [Inspected arXiv:1811.09321v1, §§2.4–3](https://arxiv.org/pdf/1811.09321)

Two consequences of this convergence suffice. A limit of points
of $Q_i$ in a fixed compact subset of $W$ belongs to
$\operatorname{im}u_\ast$. The trimmed domains contain the
whole preimage of that compact subset, and their maps converge
uniformly on the compact domains with nodes blown up. In addition,
$\int u_\ast^*\bar\omega\le a$. To see this, use smooth convergence
on each compact portion of the limit domain away from nodes. Its
image in the approximating domain contributes at most $a$. Exhaust
the complement of the discrete nodes and use nonnegativity of
$u_\ast^*\bar\omega$. The same argument on compact portions mapping
into an open relatively compact subset of $W$ gives a lower
bound on approximating areas there.

There is a nonconstant connected normalization component of
$u_\ast$ through $x$. Each sufficiently small coordinate sphere
about $x$ meets all sufficiently late $Q_i$: the spheres are
connected, contain $x$, and go near $Z$, which is outside the
coordinate ball. Limits of intersection points give image points
of $u_\ast$ on every such coordinate sphere. Properness makes
the preimage of a fixed closed ball compact, so it meets only
finitely many connected normalization components. Points at
distinct radii tending to zero therefore accumulate at a preimage
of $x$ on a nonconstant component. Choose $y$ arbitrarily close
to $x$ on this component's image, in $N$, with a noncritical
preimage away from all domain nodes. Discreteness of critical and
nodal points allows this selection.

## Persistence excludes a closed carrier

A nonconstant compact normalization component of $u_\ast$ would
have area at least $a$: its homology class in $Y$ is integral
and $[\bar\omega]=a\,\operatorname{PD}(H)$. Choose a relatively
compact open set $G\subset W$ containing its image and $x$.
For a sufficiently small fixed tube about $Z$, a compact shell
of positive thickness is disjoint from $\overline G$. Every
sufficiently late $Q_i$ meets the middle of the shell on its way
from $x$ to a point closer to $Z$. Smoothness on the shell
gives fixed-radius $g_\omega$-balls about those intersections,
contained in the shell, with a uniform lower area bound
$\varepsilon>0$ by monotonicity. A ball may be treated inside a
slightly larger compact annulus in $W$. The restricted spheres
have no boundary inside it. Thus
$\operatorname{Area}_{\bar\omega}(Q_i\cap G)\le a-\varepsilon$.
Smooth convergence on compact portions of the supposed component
away from its nodes gives area at least $a$ in the limit on
those portions as they exhaust the component. This is impossible.
[Fish, *Target-local Gromov compactness*, Geom. Topol. 15 (2011),
Prop. 3.4 and (8)](https://msp.org/gt/2011/15-2/gt-v15-n2-p06-s.pdf)

Take any irreducible cap-degree-one curve $B$ of the proper
normalization class containing $(x,y)$, whether closed or a
component of the pointed current. Its pairing with $Q_i$ is one
because $Q_i$ represents the lift $H$. Apart from a possible
single index where $B=Q_i$, positivity spends the entire
intersection at $x$.

Let $D$ be the connected normalization component of $u_\ast$
with the chosen preimage of $y$. Near this preimage, let the
limit map embed a small disk whose image is in the integrable cap
and misses $x$. The proper normalization of $B$ has finitely
many local holomorphic branches at $y$. If the limit disk shared
none of these, a local reduced holomorphic defining function of
those branches would have an isolated zero when composed with the
disk map. Its nonzero winding along a small boundary circle would
persist on the approximating disks in $Q_i$, by uniform
convergence there. This would produce an intersection away from
$x$. Thus the disk shares a branch with $B$.

The local coincidence extends to all of $D$. More explicitly,
the set of preimages in $D$ at which the limit map has a germ
lying in $B$ is open. At an accumulation point, properness of
the normalization of $B$ gives a convergent subsequence of its
branch preimages. Two distinct pseudoholomorphic germs in real
dimension four have isolated intersections, so the limit germs
coincide. This makes the set closed. The restriction
$u_\ast|_D$ is proper. Its image is closed in $W$ and contains
an open and closed subset of the connected regular part of $B$:
on that part use the open mapping theorem on the smooth complex
curve. The regular part is connected because its normalization
is connected with a discrete exceptional set. Consequently
$u_\ast(D)=B$. A compact $B$ would force $D$ compact by
properness, contrary to the area argument. This excludes every
closed degree-one carrier through $(x,y)$, including singular and
positive-meridian ones. In particular $y$ lies outside the pencil.
[Wendl, *Lectures on Contact 3-Manifolds, Holomorphic Curves and
Intersection Theory*, preliminary lecture notes, Lemmas 2.30–2.31,
local coincidence and branching](https://www.mathematik.hu-berlin.de/~wendl/SFT/SFTlecture2.pdf)

Apply the manuscript's two-point theorem to the chosen $(x,y)$.
Its degree-one component $B$ has the image just identified, and
the limit covers its regular part at least once. The area formula
and the limit area bound give
$$
  0<a+Pn_B=\int_B\bar\omega\ \le\ \int_D u_\ast^*\bar\omega\ \le\ a.
$$
Thus $-a/P<n_B\le0$. The determinant-$5h$ current has total
meridian pairing $1$, so degree-zero remainders are mandatory
for these marks, although their supports avoid the whole tube.
This is an existence and allocation statement for selected points
on the fixed $J$. The first further gap is control of the
normalization and its geometric sheets at $Z$. The bound permits
negative pairing when $a>P$ and does not specify the sheet
number, a collar, a disk, or a deformation.
