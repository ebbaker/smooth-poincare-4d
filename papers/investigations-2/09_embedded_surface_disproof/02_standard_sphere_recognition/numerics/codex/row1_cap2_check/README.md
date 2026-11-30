# SSR-E03e · independent determinant check on cap 2 and the #75 core

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on baseline `3d3099cedac4`, with the first-saddle
input fixed in the working tree. This bounded E packet was dispatched to
`gpt-6.2-sol` at ultra effort. Serving telemetry was unavailable.
[Frozen E03e request](../../../../research-progress/handoffs/REQUEST_SSR_E03_CAP2_20261130.md)

The selected oriented two-component link has **absolute determinant 8**
and signed linking number **0**. In this level $S^3$, every smoothly
embedded spanning disk for the cap-2 boundary, transverse to the core,
meets the core in an even number of points and at least two. The
calculation concerns this marked pair before any handle slide.
[Exact bracket receipt](receipt.json) · [Cap trace](lineage.json)

## Marked input and cap lineage

The first-saddle reconstruction uses the unique shortest joint band
with ordered slots $(25,3),(25,0),(23,1),(21,1),(11,3)$, one positive
half-twist and ordered flags $(\mathrm{false},\mathrm{true},\mathrm{true})$
for the strands passing under the band. The extra interior crossing
above the core is at $(21,1)$. Applying this band on the oriented
joint collar yields a 39-crossing diagram with the core in slot 2.
Its Seifert coefficient is $+3$. Keep slots 1 and 2. The resulting
12-crossing pair has three self-crossings on each component and six
mixed crossings with signs $-,+,-,+,-,+$. The signed half-sum is zero.
The extracted PD is identical to the [first-saddle receipt](../row1_joint_band/receipt.json)
in every crossing tuple.

The signed projection map from the first pure saddle to the joint
saddle identifies pure slot 1 with joint slot 1 and arrow multiplier
$+1$. Replaying all 17 pure interstage moves retains slot 1. The
endpoint chart takes it to slot 1 in the stored intermediate, with
arrow multiplier $-1$ relative to the stored arrow. Both feet of the
second saddle are on slot 0. Its pure output source map sends surviving
slot 1 to slot 2 with multiplier $+1$. The cap's induced arrow then
agrees with the literal stage-2 arrow because the first saddle had
multiplier $-1$ on its first-stage output slot 1. All nine pure terminal
moves replay. Move 8, the Reidemeister II deletion of crossings 4 and
5, makes slot 2 an isolated crossing-free circle. Thus the tested
circle represents terminal cap 2 in the marked pure disk movie.
[Independent lineage replay](lineage.py) · [First-stage movie](../row1_movie/stage_1.json)
· [Second-stage movie](../row1_movie/stage_2.json)

## Exact state sum

For each crossing, the two smoothings pair the cyclic PD slots as
$(0,1)(2,3)$ and $(0,3)(1,2)$. Each original PD edge label occurs twice.
The state loop count is the number of equivalence classes of those
labels after the smoothing pairings. Set $A=e^{\pi i/4}$ and
$\delta=-A^2-A^{-2}=0$. With the unknot bracket normalized to 1,
a state with $\ell$ circles contributes
$A^{\#A-\#B}\delta^{\ell-1}$, so only the one-circle states remain.
The integer calculation reduces powers by $A^4=-1$. Swapping the two
smoothing conventions everywhere replaces $A$ by $A^{-1}$ and
preserves the norm. The writhe correction to the Jones polynomial is
a unit at this root, so the absolute bracket equals the absolute Jones
value at $A^{-4}=-1$.

Of the 4,096 states, 178 have one circle. Their $A$-exponents and
multiplicities are $-8\mapsto4$, $-4\mapsto37$, $0\mapsto89$ and
$4\mapsto48$. The evaluated bracket is $4-37+89-48=8$.
The positive Hopf link gives 2, the right trefoil gives 3, and the
split two-component unlink drawn with two separate curls gives 0.
The controls have two, three and two crossings respectively.
[Integer state enumeration](bracket.py) · [Full outputs](receipt.json)

A split link admits a diagram with its parts in separate disks.
Each smoothed state of that diagram has at least two circles, so the
normalized bracket vanishes at $\delta=0$. The nonzero determinant
here rules out splitting. A spanning disk disjoint from the core
would have a small ball neighborhood containing its cap boundary
and excluding the core, which would split the link. For any transverse
spanning disk, the signed sum of intersections is the linking number
and is zero. Thus any nonempty intersection set has at least two
points. This constrains the cap and core at the specified level.
A later cancellation test requires the actual transported attaching
curves, dotted circles and saddle handles.

## Replay

Python 3.10.0, SnapPy 3.1.1 and Spherogram 2.4.1 on Darwin arm64.
The determinant run used about 0.17 s and had peak RSS 115,195,904 bytes.
The saved geometric script was updated by its owner after that run.
The lineage checker verifies that its signed band and cap-2/core PD
are unchanged in the updated first-saddle receipt. The original
source hashes and raw integer output remain in the determinant receipt.

~~~sh
python -B bracket.py
python -B lineage.py | cmp - lineage.json
~~~

