# DEC E14 · Replay of the boundary-direction carrier

29 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. The frozen E14 request specifies Sol
6.2/ultra. Actual serving variant and effort were unavailable. Input
checkout 373588cbba38, marked-cap manuscript SHA-256 prefix
9e4782fa678d, E13 prefix 2cc6c06e398e, and corrected E12 prefix
54e828b7c1cd. I reconstructed the compactness, intersection and period
arguments from the marked manuscript and the primary compactness
statement before comparing E13. [Frozen request](../research-progress/handoffs/REQUEST_DEC_PENCIL_LIMIT_20261129.md) ·
[Marked manuscript, “Closed curves and pointed currents of cap degree one”](../../investigations-2/03_lines_and_broken_fibrations/manuscript/marked_caps_and_the_last_zero_circle.tex) ·
[E12](../notes/E12_CAP_ALLOCATION.md) · [E13](../notes/E13_PENCIL_BOUNDARY_CARRIER.md)

**Verdict.** On the fixed capped input, each boundary direction \(v\)
determines one noncompact weight-one cap carrier \(B_v\). Through two
distinct marks on its specified cap germ, every determinant-\(5h\)
chamber current includes it and has a degree-zero remainder. The
carrier has meridian \(n_v\in\mathbb Z\) with \(-a/P<n_v\le0\).
Exhaustive Gromov convergence of the pencil spheres also gives
genus zero for the normalization of \(B_v\). The geometry at the
circle, including the number of ends and the existence of a smooth
collar, remains open.

## Fixed input and proper limit

Use the oriented capped manifold \(Y=M\#\mathbb{CP}^2\) of 03, the
original smooth near-symplectic form \(\bar\omega\), and its positive
compatible \(J\) on \(W=Y\setminus Z\), standard on a neighborhood of the
marked projective line \(L\). Keep the one transverse twisted zero circle
\(Z\), basepoint \(x\in L\), and chamber and residue fixed. Write
\(H=[L]\in H_2(W;\mathbb Z)\), \(a=\int_L\bar\omega>0\), and let \(S\)
have orientation \(T_0\cdot S=1\), with \(P>0\) the corresponding signed
primitive period. For a proper irreducible curve use the pairings
\(b=B\cdot L,\ n=B\cdot S\). The manuscript gives the area
\(a b+P n\), including for noncompact proper components. The pencil
spheres \(Q_i\) have class \(H\) in \(W\), so each has area \(a\) and
pairings \((1,0)\). The chamber currents have pairings \((1,1)\).

Check the compactness claim on \(W\) itself. In Taubes's 1998 paper,
Proposition 3.3 applies to any smooth symplectic four-manifold with
compatible \(J\) and a uniform finite \(\bar\omega\)-area bound.
Definition 3.1 gives both compact-local support convergence and
convergence on compactly supported smooth two-forms with positive
integer weights. The smooth model in Definition 1.1 and (3.15) is
proper into the open symplectic locus. The original product metric
near the model zero circle in that paper is irrelevant to this
application of Proposition 3.3. Properness here is into \(W\).
[Taubes, *Geom. Topol.* 2 (1998), pp. 223, 239–240, 245–247](https://arxiv.org/pdf/math/9901142)

Take any distinct \(Q_i\) with directions tending to \(v\in\partial U_x\)
and any geometric subsequential limit \(C\). Both \(L\) and \(S\) have
compactly supported Thom forms in \(W\), so weak convergence gives
\((C\cdot L,C\cdot S)=(1,0)\). Positivity on compact exhaustion gives
\(\int_C\bar\omega\le a\). The point \(x\) persists by local support
convergence. As in E12, the open union of nearby whole projective
lines lies inside the fixed integrable cap. Existence of the family
follows from compactness of the original line and openness of the
cap, and openness of its union follows from the projective incidence
submersion. Each of these lines represents \(H\). Positivity against
a displaced line gives \(b\ge0\) on each component, including a line
component. A degree-zero component misses the entire union: any line
through a point of intersection would either share a component of
degree one or contribute a positive isolated intersection. This
one tube works for all pencil limits and chamber currents, so the
unique cap-one component \(B\) of \(C\) has weight one and contains
\(x\). [03, area and degree calculations](../../investigations-2/03_lines_and_broken_fibrations/manuscript/marked_caps_and_the_last_zero_circle.tex)

If \(B\) were compact, \([\bar\omega]=a\,\mathrm{PD}(H)\) on \(Y\)
would give it area \(a\). Choose a fixed closed shell of positive
thickness around \(Z\) disjoint from \(B\) and \(x\), contained in
\(W\). Each sufficiently late \(Q_i\) crosses its middle hypersurface
since it contains \(x\), is connected, and approaches \(Z\) by the
partial-pencil theorem. Proper local convergence gives a point of
\(C\) on that hypersurface. There is positive area in an open ball
there disjoint from \(B\), contradicting the total area bound.
Equivalently, on a slightly enlarged compact shell the compatible
metric \(\bar\omega(\cdot,J\cdot)\) supplies a uniform lower area
bound for balls of one small fixed radius centered at the crossing
points. A cutoff equal to one near \(B\) and supported away from
those balls gives the same contradiction. The cutoff can have
compact support in \(W\). This also excludes \(B=L\). Since \(B\)
is closed in \(W\) and \(Y\) is compact, its closure in \(Y\) meets
\(Z\). This argument gives no regularity at that meeting.
[Taubes, Lemma 3.4](https://arxiv.org/pdf/math/9901142#page=22) ·
[Fish, Proposition 3.4 and (8)](https://msp.org/gt/2011/15-2/gt-v15-n2-p06-s.pdf)

## Tangent and intersection multiplicity

Local positivity against \(L\) spends \(B\cdot L=1\) at \(x\).
In the complex cap, intersection multiplicity one with the smooth
divisor \(L\) means one reduced smooth branch transverse to \(L\).
Choose coordinates \((z,w)\) with \(L=\{z=0\}\) and a bidisk on
which the only limiting branch is \(w=f(z)\). Shrink its \(z\)
radius until the fixed boundary where \(|w|\) equals the other
radius misses the limiting support. Local support convergence
makes the same boundary disjoint from \(Q_i\). Their projection to
the open \(z\)-disk is then proper. There can be no vertical
component, since a compact complex curve in an open disk of the
vertical fiber is impossible. The fiber at zero has degree one
since \(Q_i\cdot L=1\) and \(Q_i\ne L\) for all sufficiently late
indices. Thus the whole local \(Q_i\) is a single holomorphic
graph \(w=f_i(z)\), with \(f_i\to f\) locally uniformly by support
convergence, and with derivative convergence by Cauchy's formula.
The branch of \(B\) has tangent \(v\). The tangent of \(L\) belongs
to \(U_x\), so \(v\) is distinct from it.

Let \(D\) be any other proper irreducible finite-energy cap-one
curve through \(x\). If \(D\ne L\), it is also a graph there.
For each sufficiently late \(Q_i\ne D\), the intersection with
the compact cycle \(Q_i\) is the homological number \(D\cdot H=1\)
with nonnegative local multiplicities. For distinct germs of
graphs with tangent \(v\) at \(x\), their difference has a zero of
order at least two. A small circle enclosing only this zero has
nonzero boundary values. Uniform convergence of the graph
differences and the argument principle force at least two
intersections counted with multiplicity against \(Q_i\), a
contradiction. Equality of a germ gives equality of the proper
irreducible images by local unique continuation and continuation
along the normalization. This proves uniqueness of the entire
carrier among proper cap-one curves with the given tangent,
including across subsequences and pencil sequences. It also proves
the analogous forcing statement for a chamber current whose cap
carrier has this tangent. [Wendl, Lemmas 2.30–2.31 on local coincidence and branching](https://www.mathematik.hu-berlin.de/~wendl/SFT/SFTlecture2.pdf)

For \(y\ne x\) sufficiently close to \(x\) on the chosen graph,
the whole cap-zero family misses both marks. If a different
cap-one graph contains both, the differences have a zero in
each of two disjoint small disks about their projected marks.
Uniform convergence and the argument principle give two
intersections against \(Q_i\), again impossible. One can phrase
this with the local holomorphic equation of each branch if the
test curve is singular at the second point. A shared branch
already identifies its global irreducible image. The line cannot
carry the second point. Thus all two-point chamber currents
contain \(B=B_v\), with weight one, and such currents exist by
03's two-point result. The limit carries neither mark on a
different cap-zero component, so shared components elsewhere do
not enter this local count.

There is also support exclusion away from the cap. Every point
of \(C\setminus\{x\}\) lies outside \(\Omega_x\). Otherwise
points of \(Q_i\) tending to such a point eventually lie in
\(\Omega_x\), where continuity of the pencil map would force their
directions to tend to a value of \(U_x\). For isolated intersections
against a fixed proper test curve off the cap one can use the
local version of Taubes's argument (3.16). Choose a small
parameter disk for each relevant local test branch with boundary
disjoint from the entire limiting support. Its boundary collar
and a sufficiently small normal thickening stay disjoint from
all late \(Q_i\). After a small immersed perturbation, an oriented
normal Thom form with a tangential cutoff in this collar
represents the relative intersection with the disk. Weak
convergence gives convergence of these integral counts, hence
eventual equality to the count against \(C\). One obtains the
same count for the original branch by homotopy inside the
support-free collar. Positivity of the local intersection of
distinct \(J\)-holomorphic branches gives a positive count.
This argument applies to a critical test disk by first
perturbing its map to an immersion and using its relative local
intersection degree, including its branch multiplicity. It
excludes off-\(x\) intersections with any distinct cap-one
proper curve through \(x\), since each \(Q_i\) spends its sole
intersection at \(x\). It excludes intersections with a test
degree-zero component when that component is absent from \(C\).
If a test component is shared with the limit, a disk boundary
can lie on the limiting support and the argument does not apply.
For example the local curves \(zw=\epsilon\) avoid \(w=0\), while
their limit contains \(w=0\) and meets it along the other
branch at the origin. [Taubes, pp. 246–247, (3.16) and its proof](https://arxiv.org/pdf/math/9901142#page=26)

## Meridian, shape and remaining end question

The area \(a+P n_v\) of \(B_v\) is in \((0,a]\), hence
\(-a/P<n_v\le0\). Each degree-zero component has positive integer
meridian and area at least \(P\). Their weighted sums are
\(-n_v\) for \(C-B_v\) and \(1-n_v\) for each chamber remainder.
Each remainder therefore has finitely many components. The
whole pencil limit has area exactly \(a\), and the whole chamber
current has area \(a+P\), by summing the period identity. If
\(n_v=0\), forced in particular when \(a\le P\), the pencil limit
has only \(B_v\) and each chamber remainder is one irreducible
component of weight and meridian one. In that case the preceding
persistence test shows \(B_v\) misses every cap-zero proper curve
off \(Z\), including any chamber remainder. If \(n_v<0\), the
degree-zero pieces of a pencil limit are permitted to depend on
the sequence, and the degree budget allows more than one chamber
remainder component. Every component of either remainder has
closure containing all of \(Z\), as does \(B_v\) when \(n_v<0\):
a missed point of \(Z\) would give a small disjoint meridian
sphere in the same homology class. This is a statement about
support and algebraic degree.

**Genus of the selected normalization.** E12's separate
Fish–Hofer compactness argument is applicable to these same
parametrized spheres. Put \(g_\omega=\bar\omega(\cdot,J\cdot)\)
on \(W\), choose nested open relatively compact smooth
exhaustion sets containing \(Q_i\) at stage \(i\), and use the
restriction of the same \((J,g_\omega)\) at each stage. Each
embedded parametrization is proper and stable, with the
preimage of \(x\) marked. The target-local inverse images have
area at most \(a\), genus zero, and at most one mark and no nodes.
These meet (C1)–(C3) of Theorem 1. Its proper boundaryless limit
is a map of a nodal surface. Any compact subsurface of a
normalization component away from the nodes identifies
diffeomorphically with a subsurface of \(S^2\) on sufficiently
late terms of the sequence, by the domain identifications in the
two convergence definitions. A compact positive-genus
subsurface could be moved slightly to miss the discrete nodes.
Thus each normalization component of this parametrized limit
has genus zero. [Fish–Hofer, *Astérisque* 415 (2020), Theorem 1 and Definitions 2.16, 2.20–2.21](https://arxiv.org/pdf/1811.09321#page=10)

Extract the two limits on a common subsequence. The target-local
domain trimming in Definition 2.21 includes preimages of any
fixed compact cap set, with uniform convergence on the compact
trimmed domains after the nodal comparison. Hence the
Fish–Hofer image contains the cap graph of \(B_v\), and its
nonconstant images lie in the Taubes support. Properness and
finiteness of the preimage components meeting a compact set
give one nonconstant normalization component \(D_*\) over that
graph near \(x\), by taking distinct graph points tending to
\(x\). Its germ belongs to \(B_v\), and properness and local
unique continuation identify its whole image with \(B_v\).
The map factors through the normalization of \(B_v\): lift
on the embedded part and extend using local branch
factorization at a singular point. The resulting holomorphic
map of Riemann surfaces is proper and surjective.

Its degree is one. At a generic point on the cap graph any
distinct preimages on \(D_*\) have disjoint regular
neighborhoods that avoid the nodes. Project their maps to the
cap normal coordinate \(z\). Each disk has positive winding
around the projected value, so each of the corresponding
disjoint approximating domain disks has a preimage of that
value for large \(i\). The images stay in the cap bidisk and
belong to the unique graph of \(Q_i\), and the original
parametrizations are embeddings. Hence there is only one
preimage. The proper degree-one map of normalizations is an
isomorphism, proving the claimed genus zero. This identifies
the genus of the actual cap carrier without using a claim of
uniqueness of the full nodal limit or any of its remainders.

This confirms E12's uniform tube and the noncompactness for its
selected marks, with E13 specifying the boundary-direction
quantifier and establishing the cap and meridian of the whole
geometric pencil limit. The first further missing input is
end control for a specified component at the actual twisted
circle. A genus-zero normalization and a signed meridian sum
leave the number and type of end branches, their local
densities, and a relative collar to be determined. Reopen the
compactness argument if the fixed smooth compatible structure
on the open locus or the properness of test curves is lost, and
reopen an intersection argument when its boundary collar meets
the full limiting support.
