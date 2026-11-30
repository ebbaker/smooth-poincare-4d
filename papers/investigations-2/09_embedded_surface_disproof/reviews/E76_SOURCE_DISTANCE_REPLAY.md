# SP4-ESD-E76 · Independent replay of the ordinary source-distance bound

29 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded E replay on
`85c17134fcae03c981d31955dcdd28e75a893079` under the
[frozen request r1](../research-progress/handoffs/REQUEST_E75_E76_SOURCE_DISTANCE_20261129.md).
Helper launch requested as `gpt-6.2-sol`/ultra. Actual serving model and
effort are unavailable. The relative trace and homology sequences were
reconstructed before reading E75. The E74 target obstruction enters at its
reviewed scope.

## Source and target

Take the specified connected ordinary Seifert push-in \(G_0\) in the smooth
oriented ball \(B^4\). Its outward signed product collar carries
\(K=D_+(T_{2,3},2)\#D_+(T_{2,3},2)\), with the positive clasp, right-handed
companion, and \(+2\) twists on each summand. The boundary sum of the two
punctured tori has a disk-and-four-band decomposition. Akbulut–Kirby §2
glues the two sheets at the disk to obtain a single zero-handle and adds
one two-handle per band. This applies directly to the push-in of this
Seifert surface and gives \(H_1(\Sigma_2(B^4,G_0);\mathbb Z)=0\).
[Signed surface](../notes/E02_NATIVE_DOUBLE_SUM.md) ·
[Akbulut–Kirby, §2, pp. 113–114](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/akbukirb.pdf#page=3) ·
[E74, ordinary push-in](E74_TWISTED_CAP_REPLAY.md#ordinary-quotient-movies-and-isotopy).

For the target \(G\), keep E74's actual marked ordinary ball, original
two-belt puncture with both ordered framings and the reflected radius-
\(1/16\) outward marking, and the retained other cap. The target is a
connected oriented proper genus-two surface with the same signed collar.
It clears the auxiliary belt, meets the chosen restored original tube
in exactly one clean oriented product annulus with radial ends, and has
connected surface exterior of this annulus. The ordinary cover in its
actual sector \(s\) uses the marked quotient \(T_s/\langle b_s\rangle\).
The separate rotated cap in the odd sector supplies the integral
homology-ball comparison with its own signed boundary map. The smooth
type of that cap relative to the original puncture remains unresolved.
The reviewed bound \(r_s=\dim_{\mathbb F_3}(T_s/3T_s)\ge 3\) holds in both
sectors. Quotient by one generator can lower the rank by at most one, so
\(h(G)=b_1(\Sigma_2(B^4,G);\mathbb F_3)\ge 2\).
[E73, comparison fillings](../notes/E73_TWISTED_CAP_TRANSPORT.md#first-homology-and-the-inherited-signed-theorem) ·
[E74, actual sector and quotient](E74_TWISTED_CAP_REPLAY.md#ordinary-quotient-movies-and-isotopy).

## The proper branched trace of one move

Let \(C\) be the smooth oriented connected three-dimensional trace of an
allowed move in \(X=B^4\times I\). It is neat, product near the horizontal
end faces and stationary along the vertical signed collar. A nonseparating
compression uses the thickening \(D^2\times[-1,1]\) of an embedded disk
whose surface width extends along the disk. The incoming annulus is the
lateral boundary and the outgoing disks are its end faces. The local
branch time has two negative directions along \(D^2\) and one positive
direction across the width. The orientable tube addition has the reversed
model, with its two incoming disks on the connected surface and its handle
interior disjoint from that surface. Time on the branch has one critical
point, with index two for compression and one for addition.
[E56, compression trace](E56_NATIVE_COMPRESSION_REPLAY.md#the-forward-and-reverse-branched-trace).

A product-compatible tubular neighborhood of \(C\) has full normal disk
fibers over its boundary as well as over its interior. In the product
charts the inward boundary coordinate belongs to the branch directions.
Excision of this neighborhood gives the normal Thom group
\(H^2(X,X\setminus C;\mathbb F_2)\cong H^0(C;\mathbb F_2)\), using the
relative disk and punctured-disk fibers. Since \(H^1(X;\mathbb F_2)
=H^2(X;\mathbb F_2)=0\), the connecting homomorphism is an isomorphism
from \(H^1(X\setminus C;\mathbb F_2)\) to that Thom group. Its value on
each normal disk is the meridian value. The constant class one of the
connected branch gives the unique meridian-one cover of the complement.
In oriented normal circle charts this cover doubles each fiber. Its
transition rotations lift to the doubled circles and extend radially
as rotations of disks. Filling these disks gives a smooth branched
cover \(P\to X\) with local normal map \(z=\zeta^2\). The restricted
character gives the unique meridian cover of each end surface, by the
same Thom calculation on the ordinary ball. The vertical pair is a
product in time, so its cover and marked collar are products as well.

At the one critical point of \(t|_C\), use a branch Morse chart and a
local oriented orthonormal trivialization of the normal disks. The
ambient time differential is nonzero and annihilates the tangent branch
space there. Rotate the normal chart so its normal linear term at the
point is \(a\operatorname{Re}z\) for \(a>0\). In the cover write
\(\zeta=u+iv\). The quadratic part of the pulled-back time is the Morse
quadratic part on the branch plus \(a(u^2-v^2)\). A mixed branch-normal
term is at least cubic upstairs and a quadratic normal term is at least
quartic. This gives index \(k+1\) for branch time index \(k\). Elsewhere
the time derivative along the branch is nonzero at a branch point, or the
projection is a local diffeomorphism off the branch. Relative Morse
theory therefore gives one handle of index \(k+1\) from the incoming
four-manifold and one dual handle of index \(4-k\) from the outgoing
four-manifold. Owens–Strle Theorem 7.1 gives the same local handle shift
for radial levels in a ball. The time and boundary argument here gives
the relative five-dimensional version for this trace. E70 uses the
radial shift for a separate movie count.
[Owens–Strle, Theorem 7.1 and proof](https://arxiv.org/pdf/2207.09358#page=22) ·
[E70, radial replay](E70_MOVIE_REPLAY.md).

## Homology change and finite-path bounds

For a compression, the relative groups of the covered trace \(P\) are
concentrated in degree three from \(V_-\) and degree two from \(V_+\),
with one generator in each pair's corresponding degree. With coefficients
in \(\mathbb F_3\), the first pair gives \(H_1(V_-)\cong H_1(P)\).
The second pair gives the exact sequence
\[
H_2(P)\longrightarrow\mathbb F_3\longrightarrow H_1(V_+)
  \longrightarrow H_1(P)\longrightarrow 0.
\]
Thus \(H_1(V_+)\) surjects onto \(H_1(V_-)\) with kernel of dimension
at most one. Reversing the relative handles gives a surjection from
\(H_1(V_-)\) onto \(H_1(V_+)\) for an addition. A collar-relative ambient
isotopy carries the meridian cover and preserves its homology. These
arguments use the embedded framed trace in the unchanged ordinary ball,
so knotted attachments and supports crossing either interior surgery
region are allowed. The annulus and auxiliary-clearance hypotheses enter
when invoking E74 for the endpoint. Scope is the stipulated connected
embedded moves with one branch critical point each.

For a finite path with \(a\) additions and \(c\) compressions, the end
rank is at most \(c\) starting from rank zero, and the end genus is
\(2+a-c\). A reverse-ready genus-two endpoint requires \(a=c\ge h(G)\ge2\).
One addition and one compression with arbitrary intervening relative
isotopies have end rank at most one, excluding that entire endpoint
isotopy class from the E74 placements. A common stabilized surface of
genus \(q\) requires \(q-2\) additions on each side. Following the
source additions and the reverses of the target additions gives
\(q\ge2+h(G)\ge4\). For arbitrary interleavings the inequalities alone
permit the integer genus sequence \(2,3,2,3,2\) and rank sequence
\(0,0,1,1,2\). These sequences illustrate the move-count inference only.
E74 separately gives radial Morse floors \((3,7,1)\), and \((3,8,2)\)
when the actual mod-three boundary image is zero. A qualifying placement
and the realization of the move bounds remain open.

## Comparison and input versions

The corrected producer note agrees on the Thom character, relative
index directions, source cover, actual-sector endpoint, unrestricted
interior move support, and both finite-path conclusions. Its \(q\) is
the genus of the common stabilized surface, with both endpoints genus
two. E75 passes at the frozen scope.
[E75](../notes/E75_ORDINARY_SOURCE_DISTANCE.md) ·
[Producer return](../research-progress/handoffs/RETURN_E75_20261129.md).

| Input | SHA-256 |
| --- | --- |
| Frozen request r1 | `20e532361983ae0151875a29b7112846b63319bf955fcabfe2635232af271800` |
| E02 | `3d08384500077f43c85a634da7afccdb7ed6325de07952269e8f0b2766610efd` |
| E56 | `d3943a5f807e04de732bba0d0e19f0c157d02004373af5ebfbc37a9436018dcb` |
| E70 | `e232dc6497941e58b4abc52e0a0592b8c952ae3f46dcc7c69029a4dcc2061c97` |
| E73 | `ef6b064a522757397c239fa5b844f94729cd38b20ff1836347be130f9792731d` |
| E74 | `8e2befeaceb907de3bf7c774f6e2b710a74d4bb8d5ed8dd0f9401359e0327612` |
| E75, after reconstruction | `3bd5ebb0a5f9a5ede58a44771382772ed6070fc18914edf98f6434a9d5edf02d` |
| E75 return, after reconstruction | `0450fb773b908ce7e7464ff7c52ff234190e1a48d3f43c5517da12c7b30c435b` |
