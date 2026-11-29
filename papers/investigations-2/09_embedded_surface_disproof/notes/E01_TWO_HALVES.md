# ESD-E01 · The frozen BBMSX halves and their control

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Checkout `fe5ddadc280501b96af2b4d930a818c9c1528fdf`. The [opening dispatch](../research-progress/handoffs/REQUEST_OPENING_20261129.md) specified Sol 6.2 at ultra effort. The actual serving variant and effort are unavailable to this helper. Dispatch SHA-256 `cf515d96e026179c35d404602c3670ec34d68186fd1cb6c6a747c6b590f24937`. Evidence consists of checked primary passages, a local smooth construction and an exact integer calculation. The positive control and local construction are supplied for non-author replay.

**Source correction and disposition, 29 November, added by the lead.** Keep the actual Fig. 1.1 knot with its trivial tied companion, denoted \(R\). Its determinant is 9. The backward band returns the oriented \(16n68278\), of determinant 1, and has a disjoint maximum cap. The same oriented \(R\) on both halves gives the positive control. The original packet called \(R\) the stevedore knot. Friedl–Teichner give that name on p. 2136, but their claimed isotopy between the two band presentations in §7 is incorrect. The identification of the literal original band with a specific corrected diagram requires separate evidence. The authors' corrected Fig. 2 with \(n=-2\) gives an independently specified stevedore control. [2007 clarification, Lemma 1 and Figs. 1–2](https://friedl.app.uni-regensburg.de/papers/topslice_second_correction.pdf)

## Geometric reconstruction

Use the standard smooth oriented four-ball, outward radial time away from its center, and outward-normal-first orientations on its level spheres. All link arrows below are as boundaries of the outward sublevels. Boundary arrows for a cobordism traversed in reverse time are their simultaneous reversals. The letters \(B,M,S,X\) denote birth, merge saddle, split saddle and maximum.

**Forward midpoint.** Take the two birth circles and the lone band of Friedl–Teichner Figure 1.1, with \(C\) the trivial companion. Run the two free sides of the strip straight through the local \(C\) region in the displayed framing, retaining the rest of the band and its over/under choices. For an orientation, parameterize this framed strip by \((u,v)\in[0,1]^2\) with \(v=0\) on the left birth disk and \(u\) increasing along that foot in lexicographic page coordinates \((x,y)\), right and up. Give the first circle direction \(+\partial_u\) at its foot and the second direction \(-\partial_u\) at its foot. The band orientation is \(-du\wedge dv\), whose attaching edges oppose those arrows. The free sides at \(u=0,1\) then run respectively toward increasing and decreasing \(v\). This specifies an oriented surgery knot \(J_f\), using the literal figure as its ambient handedness. The uncorrected paper labels this untied boundary as \(6_1\) in the remark on p. 2136, and §7 claimed to identify their Figure 7.1 projection \(K_2\) with \(K_3\) by comparing the band pictures in Figures 1.1 and 7.2. [Friedl–Teichner, Fig. 1.1, p. 2130](https://math.berkeley.edu/~teichner/Papers/topslice.pdf#page=2) · [§2, Fig. 2.3 and remark, p. 2136](https://math.berkeley.edu/~teichner/Papers/topslice.pdf#page=8) · [§7, Figs. 7.1–7.2, pp. 2152–2153](https://math.berkeley.edu/~teichner/Papers/topslice.pdf#page=24)

Realize the two unlink circles by local minima in disjoint product charts, at distinct outward times. Carry their level unlink to the input for Figure 1.1, then trace the prescribed band in a regular spherical slab using an oriented Morse saddle. The birth disks have interiors below that slab. The band is embedded in the level sphere with its interior off the link, which permits the standard embedded saddle model with smoothed collars. The source's §2 gives this realization for \(s\) minima and \(s-1\) saddles and takes \(s=2\) for Figure 1.1. This realizes `BBM` with a product collar at \(J_f\). [Friedl–Teichner, §2, pp. 2135–2136](https://math.berkeley.edu/~teichner/Papers/topslice.pdf#page=7)

**Backward midpoint.** The terminal input \(K\) is the first PD of WEX-E08, with compact ASCII JSON SHA-256 `f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348`. Its arcs run \(1,\dots,32\) in increasing cyclic order. Use a small positive chart \(P=(-3,3)^3\) in the interior of arc 1, with only the straight strand \((x,0,0)\) of \(K\) in the chart, oriented toward increasing \(x\). This is the traversal fixed by the packet. WEX-E09's ambient-orientation-preserving transport to retained cusp 1 reverses the traversal and both peripheral signs. [WEX-E08, literal named PD](../../07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md#literal-diagrams-and-primary-row-check) · [WEX-E09, verified transport](../../07_counterexample_tests/01_examples/notes/E09_PERIPHERAL.md#verified-comparisons)

Choose \(0<\epsilon<1/4\) and the closed chart ball
\[
Q=\overline B\bigl((0,3\epsilon,0),3\epsilon/2\bigr)\subset P .
\]
In \(z=0\), round the corners of the planar rectangle \([-3\epsilon/4,3\epsilon/4]\times[2\epsilon,4\epsilon]\) to obtain a smooth disk \(D_U\subset\operatorname{int}Q\). Keep its bottom edge straight for \(|x|\leq\epsilon/2\) and slightly beyond. Let \(U=\partial D_U\) be clockwise in the \((x,y)\) plane, so its bottom edge is directed toward decreasing \(x\). The two feet of the backward merge are the straight intervals on \(K\) at \(y=0\) and on \(U\) at \(y=2\epsilon\), both with \(|x|\leq\epsilon/2\). Use the rectangle
\[
R=[-\epsilon/2,\epsilon/2]\times[0,2\epsilon]\times\{0\}
\]
in its planar framing, oriented by \(-dx\wedge dy\). Its boundary at the feet runs toward decreasing \(x\) at \(y=0\) and increasing \(x\) at \(y=2\epsilon\), so the oriented band surgery replaces the deleted arc of \(K\) by the path up the left side, around the remaining long arc of \(U\), and down the right side. This path runs from the left endpoint to the right endpoint. Its union with the deleted interval of \(K\) bounds the planar disk \(R\cup D_U\) after rounding, with interior free of the surviving knot. The supported bigon isotopy across this disk carries the detour back onto the interval of \(K\), fixing the rest outside a small neighborhood in \(P\). This gives the actual oriented midpoint \(J_b=K\#U\cong K\), with the prescribed increasing traversal.

**Split cap at its level.** Start the backward half with \(K\), birth \(U\) separately inside \(Q\), and apply the above merge saddle in a product slab. Read outward, this gives a split to exactly \(K\sqcup U\) at a regular level \(s_0\) with its displayed \(Q\). The entire ball lies in \(y\geq 3\epsilon/2\) and misses \(K\). The circle \(U\) bounds the planar disk there. For the outward maximum, carry \(K\) as a product and work inside \(Q\) in an upper slab. Use a disk coordinate \(w\in D^2\) on \(D_U\) and the graph \(s=s_X-\delta|w|^2\) to cap \(U\), with \(s_X-\delta>s_0\) and with a regular product collar spliced into the outer edge. The level radii can be constant at the bottom collar and decrease toward the graph model near the top. The graph has one interior nondegenerate maximum. Orient it by the pullback of \(dx\wedge dy\) under projection to the disk, so its incoming boundary opposes the clockwise level arrow on \(U\). The cap lies inside the upper product on \(Q\), disjoint from the product on \(K\).

## Exact invariant on the two midpoints

For the literal \(J_f=R\), the ribbon disk in Fig. 1.1 has exterior group \(SR=\mathbb Z\ltimes\mathbb Z[1/2]\) by the two-generator computation in §2. Boundary inclusion surjects for this ribbon disk. Friedl–Teichner's necessary Alexander condition for an \(SR\) homotopically ribbon disk therefore gives \(\Delta_R(t)=(t-2)(t^{-1}-2)=5-2(t+t^{-1})\), and \(\det R=9\). This calculation requires no identification with either projection in the disputed figure. Both corrected examples \(K(0)=9_{46}\) and \(K(-2)=6_1\) have that same polynomial. [Original group and Theorem 1.3 / Corollary 3.4](https://arxiv.org/pdf/math/0505233) · [Corrected matrices](https://friedl.app.uni-regensburg.de/papers/topslice_second_correction.pdf)

For \(J_b\), the determinant can be computed on the literal PD because the local isotopy above takes \(J_b\) to \(K\). Split the Wirtinger arcs at outgoing under-labels \(c\) in each tuple \((a,b,c,d)\), assigning both over-labels to the same generator. Abelianize all meridians to \(t\). For over-traversal \(b\to d\), the relation \(x_c=x_bx_ax_b^{-1}\) gives coefficients \((t,1-t,-1)\) in columns \((a,b,c)\). For \(d\to b\) use inverse conjugation and multiply the row by \(t\), giving \((1,t-1,-t)\). Reversing the global crossing convention amounts to inverting \(t\) and scaling rows by units. The Alexander ideal for a knot is generated by the size-15 minors of this size-16 matrix, so a unit minor suffices. The first-row, first-column deletion has determinant \(t^6\), verified by exact evaluations at 16 distinct integers for a polynomial of degree at most 15. Thus \(\Delta_{J_b}=1\) with symmetrized normalization, and \(|\Delta_{J_b}(-1)|=1\). This agrees with the value on the named knot in Dunfield–Gong §5.13. [Fox, *Free Differential Calculus II*, §§4, 6](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/fox2.pdf#page=9) · [Dunfield–Gong v1, §5.13, p. 47](https://arxiv.org/pdf/2512.21825#page=47)

Run from the repository root with Python 3 to replay the minor. Compact JSON excludes the final newline.

```python
import hashlib
import json
from pathlib import Path
import re

source = Path(
    "papers/investigations-2/07_counterexample_tests/01_examples/notes/"
    "E08_SIGNED_INPUT.md"
)
pd = json.loads(re.search(r"```json\n([^\n]+)", source.read_text())[1])
canonical = json.dumps(pd, separators=(",", ":")).encode("ascii")
assert hashlib.sha256(canonical).hexdigest() == (
    "f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348"
)
size = len(pd)
cuts = sorted(c for _, _, c, _ in pd)
starts = {label: col for col, label in enumerate(cuts)}
strand = {}
column = size - 1
for label in range(1, 2 * size + 1):
    column = starts.get(label, column)
    strand[label] = column


def first_minor(t):
    rows = []
    for a, b, c, d in pd[1:]:
        row = [0] * size
        assert strand[b] == strand[d]
        if d == b % (2 * size) + 1:
            weights = (t, 1 - t, -1)
        else:
            assert b == d % (2 * size) + 1
            weights = (1, t - 1, -t)
        for label, weight in zip((a, b, c), weights):
            row[strand[label]] += weight
        rows.append(row[1:])
    return rows


def determinant(matrix):
    """Fraction-free elimination with row pivoting."""
    n = len(matrix)
    entries = [row[:] for row in matrix]
    previous, sign = 1, 1
    for k in range(n - 1):
        pivot_row = next((i for i in range(k, n) if entries[i][k]), None)
        if pivot_row is None:
            return 0
        if pivot_row != k:
            entries[k], entries[pivot_row] = entries[pivot_row], entries[k]
            sign *= -1
        pivot = entries[k][k]
        for i in range(k + 1, n):
            for j in range(k + 1, n):
                numerator = pivot * entries[i][j] - entries[i][k] * entries[k][j]
                entries[i][j], remainder = divmod(numerator, previous)
                assert remainder == 0
            entries[i][k] = 0
        previous = pivot
    return sign * entries[-1][-1]


assert size == 16
assert all(determinant(first_minor(t)) == t**6 for t in range(-7, 9))
print(determinant(first_minor(-1)))
```

Python 3.10.0 returned `1` after the digest and polynomial checks. The handed midpoint mismatch follows already from the two absolute determinants.

## Positive control and disposition

Take the terminal knot to be the literal depicted \(J_f\), with the traversal specified on the forward half. Apply the backward template in a chart on an oriented free arc of that knot. The same disk isotopy sends its backward midpoint to the literal oriented \(J_f\) by an ambient isotopy in the chart. Insert the trace of that isotopy in a regular interval to match the parametrized collars. The upper split carries that same terminal knot, and the cap lies in its disjoint \(Q\). The resulting properly embedded oriented surface is connected, with a single terminal component and Euler characteristic \(2-2+1=1\), so it is a disk. Its critical word is `BBMSX`, with both minima below the two saddles and the maximum above them.

For the named target the cap and the local backward midpoint identification both pass. The determinant excludes the midpoint match for the single prescribed forward band and the prescribed local backward band. Any future test on \(K\) needs a different choice of at least one of those halves or a different movie.
