# SP4-ESD-E75 · Tube and compression counts from the ordinary genus-two source

29 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Producer for the
[frozen request r1](../research-progress/handoffs/REQUEST_E75_E76_SOURCE_DISTANCE_20261129.md)
at `85c17134fcae03c981d31955dcdd28e75a893079` with bounded helper launch
requested as `gpt-6.2-sol`/ultra. Actual serving model and effort are
unavailable. This working result uses the signed source and E74 at their
recorded evidence levels. Separate E76 reconstruction is pending.

One internal orientable tube followed by one embedded surface-framed
nonseparating compression cannot take the ordinary Seifert push-in to a
reverse-ready placement. The first mod-three Betti number of a branched
cover cannot increase under a tube addition and increases by at most one
under a compression. These conclusions apply with arbitrary interior
support for the embedded moves. Starting and ending at genus two requires
at least two moves of each kind to reach a reverse-ready placement in
either parity sector.

## The ordinary source and the reverse-ready target

Fix a smooth oriented ordinary ball \(B^4\) with the outward signed knot
\(K=D_+(T_{2,3},2)\#D_+(T_{2,3},2)\) and its product collar. Each summand
uses the positive clasp on the right-handed trefoil and \(+2\) twists
relative to the Seifert longitude. The source \(G_0\) is the ordinary
push-in of the boundary sum of the two genus-one Seifert surfaces. Its
one-disk, four-band presentation gives the double branched cover one
zero-handle and four two-handles, so its integral first homology vanishes.
[E02, signed source](E02_NATIVE_DOUBLE_SUM.md#ordinary-genus-and-filling-tests-on-k) ·
[E70, ordinary control](../reviews/E70_MOVIE_REPLAY.md) ·
[Akbulut–Kirby, §2](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/akbukirb.pdf#page=3)

A target \(G\) is a connected, oriented, smooth, proper genus-two surface
with the same collar in E74's marked ordinary ball. Its native input is the
outward oriented minus Miller–Schupp puncture with reflected north boundary
chart \(u\mapsto\chi(Ru/16)\) and the two original ordered framings. Keep the
other original cap and require auxiliary-belt clearance, exactly one clean
product annulus with radial ends in the chosen restored original tube and
connected surface exterior of that annulus. For every such \(G\), E74
gives \(h=b_1(\Sigma_2(B^4,G);\mathbb F_3)\ge2\). At even parity the original
cap gives the comparison. At odd parity the rotated attachment supplies a
separate integral homology-ball comparison invoking the general genus-one
theorem. Its smooth type relative to the original puncture is unresolved.
In both cases the bound is for the actual ordinary cover.
[E73, rotated attachment](E73_TWISTED_CAP_TRANSPORT.md) ·
[E74, signed hypotheses and actual quotient](../reviews/E74_TWISTED_CAP_REPLAY.md#ordinary-quotient-movies-and-isotopy)

## The meridian character on a move trace

Write \(X=B^4\times[0,1]\), with time \(t\). Each move joins connected
oriented properly embedded surfaces \(F_-\) and \(F_+\) by a connected
oriented smooth embedded three-dimensional trace \(C\subset X\), product
at the two end faces and stationary on the signed outer collar. In an
embedded surface-framed nonseparating compression, the width direction
on the annulus extends as a normal section of the embedded compression
disk. Its thin three-dimensional thickening \(D^2\times[-1,1]\) meets
the original surface in the lateral annulus and provides the two disks
with the required opposite boundary signs. The trace exchanges this
annulus for the two disks. Its unique interior branch critical point has
index two. In coordinates \(x\in\mathbb R^2\) on the core disk and
\(a\in\mathbb R\) across the width, the local level model is
\(t=t_0-|x|^2+a^2\). The annulus is on the lower side of this saddle.
The product collars complete the handle trace. An internal orientable
tube addition uses the lateral annulus of an embedded three-dimensional
one-handle with both end disks on the surface and interior disjoint
from it. Its trace is the reverse local model, with index one. These
are the moves of the request, with the framing and orientations carried
by the actual attachments.
[E56, embedded compression trace](../reviews/E56_NATIVE_COMPRESSION_REPLAY.md#the-forward-and-reverse-branched-trace)

The normal Thom isomorphism and the cohomology sequence of
\((X,X\setminus C)\) over \(\mathbb F_2\) give
\[
  0=H^1(X;\mathbb F_2)
  \longrightarrow H^1(X\setminus C;\mathbb F_2)
  \longrightarrow H^2(X,X\setminus C;\mathbb F_2)
  \cong H^0(C;\mathbb F_2)
  \longrightarrow H^2(X;\mathbb F_2)=0 .
\]
The middle arrow evaluates on normal meridians. The tubular model is
product at the faces, so this is the Thom calculation for the whole
proper \(C\), including its boundary. Since \(C\) is connected, the
constant class \(1\) gives the unique meridian-one character. It gives a
connected cover of the complement. On the normal circle bundle the cover
has degree two in every fiber. Oriented normal circle trivializations
lift along the covering of the rotation group, and filling the lifted
circles by normal disks extends the cover with local model
\((x,\zeta)\mapsto(x,\zeta^2)\). It is smooth across the branch. The
character restricts to the meridian-one character on both end
complements, where uniqueness follows from the same calculation in
\(B^4\). On the vertical collar the pair is a product in time, so the
cover there is the corresponding marked product. This yields a smooth
five-dimensional cobordism \(P\) from
\(V_-=\Sigma_2(B^4,F_-)\) to \(V_+=\Sigma_2(B^4,F_+)\) with that product
vertical boundary.

## The covered handle and the rank inequalities

At a critical point of \(t|_C\) of index \(k\), use Morse coordinates
\(x=(x_1,x_2,x_3)\) on \(C\) and an oriented normal disk coordinate \(z\).
The ambient time is a submersion and its derivative along \(C\) vanishes
there. Its normal linear term is therefore nonzero. Write that term
\(\operatorname{Re}(A(x)z)\), with \(A(0)\ne0\). In the cover the linear
normal term becomes \(\operatorname{Re}(A(x)\zeta^2)\). Terms quadratic
in \(z\) are at least fourth order in \(\zeta\). Thus the Hessian upstairs
has the tangential Morse block of index \(k\) and a separate normal
block with one negative and one positive eigenvalue. It has index
\(k+1\). At all other branch points the tangential time derivative is
nonzero. Away from the branch the covering projection is a local
diffeomorphism. Relative Morse theory with the product vertical collar
therefore gives just one \((k+1)\)-handle from \(V_-\), and its dual
\((4-k)\)-handle from \(V_+\) in dimension five. Owens–Strle's Theorem 7.1
gives the same local index increase in the radial ball setting. The
time-submersion and product-collar argument here supplies the relative
trace statement.
[Owens–Strle, Theorem 7.1 and proof](https://arxiv.org/pdf/2207.09358#page=22) ·
[E56, index-two dual](../reviews/E56_NATIVE_COMPRESSION_REPLAY.md#the-forward-and-reverse-branched-trace)

For a compression (\(k=2\)), the relative handle degrees are three
from \(V_-\) and two from \(V_+\). With all groups in the next display
over \(\mathbb F_3\), the first pair gives
\(H_1(V_-)\xrightarrow{\sim}H_1(P)\), while the second gives
\[
  H_2(P)\longrightarrow \mathbb F_3
  \longrightarrow H_1(V_+)
  \longrightarrow H_1(P)\longrightarrow 0.
\]
This gives a surjection from \(H_1(V_+)\) to \(H_1(V_-)\) with kernel
of dimension at most one. A tube addition reverses the handle degrees,
so \(H_1(V_-)\) surjects onto \(H_1(V_+)\) with kernel of dimension at most
one. A collar-fixing ambient isotopy induces a branched-cover
diffeomorphism and preserves both ranks.

The handle indices and relative groups use the existence of the
embedded, correctly framed trace and its product boundary. Attachments
can be knotted and supports can cross the marked interior surgery
regions of the ordinary ball. Throughout this move path the ambient
manifold remains \(B^4\). The original and auxiliary surgeries enter
only the target comparison in E74. Immersed disks, separating
compressions and operations without the stipulated one-critical-point
trace are outside the move class.

## Consequences for finite paths

Let \(a\) count additions and \(c\) count compressions, with every
regular surface connected and the signed outer collar fixed. The source
rank is zero. By the one-move inequalities the final rank is at most
\(c\). The final genus is \(2+a-c\). Hence a genus-two endpoint has
\(a=c\), and a reverse-ready endpoint further requires
\[
        a=c\ge h\ge2 .
\]
In particular the path consisting of one addition and one compression,
with arbitrary intermediate relative isotopies, ends at rank at most
one. Its entire endpoint relative ambient-isotopy class is excluded
from the E74 placements in both sectors. Let a common stabilization
of \(G_0\) and a reverse-ready genus-two \(G\) have genus \(q\). Go from
\(G_0\) to that common surface by additions and reverse the additions
from \(G\).
The resulting path has \(c=q-2\), giving \(q\ge 2+h\ge4\). The
inequalities count moves and permit an interleaved sequence of genus
values \(2,3,2,3,2\) at the level of integers. They give no genus-four
peak claim for interleaved paths.

The separate E74 radial Morse floor for a reverse-ready endpoint is
\((3,7,1)\), or \((3,8,2)\) when its actual mod-three boundary image
vanishes. Those are counts for the radial movie of a single surface.
The present counts apply to interior moves between surfaces. Existence
of a reverse-ready surface and realizability of the move bounds remain
open. [E74, radial bounds](../reviews/E74_TWISTED_CAP_REPLAY.md#ordinary-quotient-movies-and-isotopy)

## Input versions

SHA-256 prefixes were `20e532361983ae01` for request r1,
`711c2540d6f5ba8f` for the
[frozen manifest](../../../master-2/research-progress/handoffs/INPUTS_DEC_SHELL_20261129.json),
`15964444802c5ddd` for the
[lead decision](../../../master-2/brainstorm/notes/B01_SHELL_ACTION_AND_SURFACE_DISTANCE_20261129.md),
`3d08384500077f43` for E02, `d3943a5f807e04de` for E56,
`e232dc6497941e58` for E70, `ef6b064a52275739` for E73 and
`8e2befeaceb907de` for E74. The four frozen scientific hashes match
the manifest. I inspected the radial handle theorem in Owens–Strle
arXiv v2 and the pushed-in Seifert construction in Akbulut–Kirby.
