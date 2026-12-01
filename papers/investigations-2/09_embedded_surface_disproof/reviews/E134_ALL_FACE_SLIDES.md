# E134 · Independent replay of the original-face slide panel

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
`726be8d23549`. Actual serving model and effort are unavailable.
Use the smooth oriented regular three-sphere of the signed #75
128-crossing chart and the inherited printed arrows.
Write \(G=\gamma_u\) and \(L=\gamma_\ell\).
The original signed exterior identification retains its inherited
ordinary-precision qualification.
[Raw chart, SHA-256 `ae12a8c785b4bf6c`](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json) ·
[B62 test](../research-progress/REGISTER.md)

**There are 32 cofacial port pairs and 32 corresponding unit-dot
comparisons. The marked ranks differ in 31.** The positive
\(m+L\) slide from `51.1` to `140.2` is the only comparison
that agrees at every multiplicative character over
\(\mathbb F_3,\mathbb F_5,\mathbb F_7\).
The rank agreement supplies no one-passage disk.

## Band geometry and both slide orders

I reconstructed the 512-dart edge involution and walked all 130
original faces by applying \(d\mapsto \operatorname{rot}_{-1}(d^*)\),
where \(d^*\) is the edge mate. Choose one port from each member
of an unordered framed pair on the same face. Each face is an
open disk in the projection sphere, since the signed rotation is
connected and planar. Its boundary can revisit a vertex, so
keep the incident darts and their sides. The two chosen interior
edge points can be joined in that open face with short collars at
the ends. Each foot fraction in the receipt avoids the named
material points on its source edge. A narrow untwisted band
projects to a neighborhood of this chord. Height interpolation
between its ends is disjoint from every other strand because
the intervening open face contains no projected strand.

Orient the pair in the fixed order \(m,G,L\), keeping the printed
arrow on the first member \(A\). The face boundary directs its
two attaching intervals in opposite directions across the band.
If the two chosen face darts are both incoming or both outgoing,
the printed arrows on \(A,B\) match these directions with the
same factor. This gives \(A+B\). If only one is incoming, use
the reversed arrow on \(B\), giving \(A-B\). In both cases a
product thickening connects the cut ends with no crossing or turn
added. The band can be kept narrow relative to all other edges
and to the old material sites. Its geometry is defined on the
original full chart before taking a deletion.

The actual companion parallel is chosen in its framed normal
tube. The original blackboard framings of \(m,G,L\) are
\(3,0,0\), which equal their handle framings. A small blackboard
push on the face side at the companion foot therefore uses the
prescribed framing in either slide order. Switching that local
side by reversing the normal section globally preserves the
integer framing. In the reverse-order moves over \(m\), the
blackboard normal section represents the \(+3\) framing even
though the trefoil projection has self-crossings. The tube and
parallel live in three dimensions. A fixed radial section of the
framed normal tube traces an embedded annulus.

After deleting the unslid companion and the third framed core,
shrink the companion parallel down this annulus to the original
core. Choose the band sufficiently narrow that its only
attachment to this collapsing collar is at the companion foot.
The small end rectangle follows that foot during the collapse.
Isotopy extension applies to the band sum relative to the three
dotted cores, which are disjoint from the narrow companion tube
and band. This proves that the reduced quartet can be constructed
by splicing the two **old** oriented words at those feet and then
deleting the unused strands. No framing is changed in the
original slide by this auxiliary isotopy after deletion.
Swapping the sliding and companion handles gives the same
collapsed core splice up to overall reversal of its arrow
in a negative case. Such reversal reindexes multiplicative
characters on the slid meridian by inversion and preserves
these tests. The original pairwise framed linkings vanish.
The retained framing in all rows involving \(m\) is \(+3\)
by the framed slide formula. This comparison keeps the other
dots fixed in both slide orders.
[Kirby, *A Calculus for Framed Links in \(S^3\)*, `1, operation 2 and framing, pp. 35–36](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kirbycal.pdf#page=2) ·
[Full fixed-band example and inverse](E127_SLIDE_REPLAY.md)

## Marked finite comparisons

For each row, rotate the chosen oriented word of each framed
curve to the arrival just after its foot, join the words, and
keep the old crossing slots. Reverse an incoming slot by two
when the second arrow reverses. Deleting nonretained branches
and recomputing signs gives a connected planar quartet in all
32 cases. The signed dot-to-slide linking coordinates are
read from the remaining mixed crossings. Compare each
algebraically unit index with its own three-component deletion
by adding the positive or negative geometric normal meridian
as prescribed by its linking sign. Its group presentation
adjoins the new oriented meridian \(e\) with relation
\([e,u]=1\) for a retained arc meridian \(u\) of the slid core.
A transverse disk clearing both other dots and meeting the
slid core exactly once would give that extension by shrinking
along the disk.
[Meridian extension argument](../notes/E123_BOTH_DOTS.md)

The independent calculation reconstructs the Wirtinger arcs from
each quartet and its own deletion. For the relator
\(o^{-s}a o^s b^{-1}\), let \(x=\rho(a)=\rho(b)\) and let
\(y=\rho(o)\). Its twisted boundary column has contributions
\(y^{-s}[a]-[b]\) and
\(y^{-1}(x-1)[o]\) for \(s=+1\), or \((1-x)[o]\) for \(s=-1\).
Coincident arc entries sum. The commutator column is
\((1-\rho(u))[e]+(\rho(e)-1)[u]\).
I checked that the character boundary on edges annihilates
every column and reduced the sparse matrices over their prime
fields. The character assignments always follow
\((U_0,U_1,U_2,\text{slid curve})\).
The table lists the first field that detects each row.

| Pair and band orientation | Port pairs | Dot incidence | Unit target | First at \(\mathbb F_3\) | First at \(\mathbb F_5\) | All tested fields agree |
| --- | ---: | --- | --- | ---: | ---: | ---: |
| \(m-G\) | 27 | \((0,0,1)\) | \(U_2\) | 26 | 1 | 0 |
| \(m-L\) | 3 | \((2,-1,0)\) | \(U_1\) | 0 | 3 | 0 |
| \(m+L\) | 2 | \((0,1,0)\) | \(U_1\) | 1 | 0 | 1 |
| \(m+G\) | 0 | | | | | |
| \(G,L\), either orientation | 0 | | | | | |

The \(m-G\) row at `21.2,42.1` first differs over
\(\mathbb F_5\) at \((1,3,3,3)\), with actual and control
dimensions \(2,1\). The \(m+L\) row at `116.1,140.2` first
differs over \(\mathbb F_3\) at \((2,2,1,2)\), also with
dimensions \(2,1\). Each \(m-L\) row differs over
\(\mathbb F_5\) with dimensions \(1,0\). The receipt
contains all ports, coordinates, signs, ranks and characters.

The remaining ports `51.1,140.2` are both outgoing in
their printed arrows, on edges `51.1→70.0` and
`140.2→141.1`. Both midpoints are available. Their
common face runs through
`51.1,70.3,137.0,140.2,141.0,135.0,112.0,116.1,87.1`.
The resulting \(m+L\) quartet has 102 generators and its
meridian extension for \(U_1\) has 63. It agrees for all
\(16+256+1296=1568\) characters in the three fields. A
geometric disk or a stronger obstruction on this marked
quartet is a separate test.

I compared all 32 row keys, signed incidences and target
choices with E133, and all 31 detecting characters and
rank-derived dimensions agree. The finite survivor is the
same. The receipts test these original untwisted cofacial
supports and one subsequent original-dot disk.
[Independent replay](../numerics/e134_all_face_slides.py) ·
[Exact receipt, SHA-256 `62358118f4e226a1`](../numerics/e134_all_face_slides.json) ·
[E133 producer receipt](../numerics/e133_all_face_pairs.json)
