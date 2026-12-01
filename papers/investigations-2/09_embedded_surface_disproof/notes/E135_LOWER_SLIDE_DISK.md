# E135 · The lower slide does not give a one-hit disk for \(U_1\)

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on baseline `726be8d`. Requested bounded `gpt-6.2-sol`/ultra. Actual
serving model and effort are unavailable. The input is signed #75
in the oriented smooth regular three-sphere, with inherited printed
arrows. The signed gluing has its inherited ordinary-precision
qualification. Write \(R=U_2\), \(h=m+\gamma_\ell\) for the actual
slid core specified below, and orient disks by \(U_1\).
[Frozen B63 test](../research-progress/REGISTER.md) ·
[Exact drawings, moves and polynomials](../numerics/e135_lower_slide_disk.json)

The actual \((U_1,h)\) sublink has Jones breadth seven. The
positive meridian extension of the same isolated \(h\) has
breadth five. Hence no smooth disk spanning \(U_1\) can meet \(h\)
once, even with arbitrary intersections on every omitted component.
The pair realizes three hits, so three is sharp there. The quartet
has an explicit comparison disk with five hits on \(h\), clearing
\(U_0,R\).

## The genuine framed slide

The source face in clockwise dart order is
`51.1, 70.3, 137.0, 140.2, 141.0, 135.0, 112.0, 116.1, 87.1`.
Attach the untwisted band at the midpoints of the \(m\) edge
`51.1 → 70.0` and of the corresponding face-side parallel to
the lower edge `140.2 → 141.1`. Both marking fractions avoid the
named points. The other core edges are outside the band's projected
interior. The lower circle has zero self-writhe and no self-crossing.
Its left blackboard parallel in this face realizes its zero framing.
The feet leave on the same oriented side of their respective curves,
so the splice includes the parallel with the same orientation as
\(\gamma_\ell\).

The full slide keeps both original framed saddles. It adds four
parallel-neighbor crossings, labelled 142–145, and gives a spherical
diagram with 132 crossings and 134 faces. The incidence
of \(h\) with \((U_0,U_1,R)\) is \((0,+1,0)\), with zero linking
to each retained saddle. The framed coefficient is
\(3+0+2\operatorname{lk}(m,\gamma_\ell)=3\), matching the resulting
blackboard writhe. Unbanding and deleting the parallel recovers the
old signed cycles. Forgetting the two original saddles and renaming
the four lower-parallel crossings gives exactly the oriented E133
quartet. [Full signed slide and deletion comparison](../numerics/e135_lower_slide_disk.json)

## Exact pair obstruction

After deleting \(U_0,R\) as well as both unchanged saddles, the
pair has 37 crossings. Fourteen empty signed type-II deletions
give the following nine-crossing pair.

| Component | Inward darts in printed order |
| --- | --- |
| \(U_1\) | `5.3, 17.0, 56.1, 141.2, 135.1, 18.0` |
| \(h\) | `21.0, 18.1, 10.3, 16.0, 135.0, 21.3, 5.0, 10.0, 16.3, 17.3, 56.2, 141.1` |

Crossings 18 and 135 are negative and the other seven are positive.
The three \(h\) self-crossings \(10,16,21\) give the alternating
positive trefoil diagram. On a short arc of this very diagram,
insert a small transverse meridian with two positive crossings,
one above and one below \(h\). This is the literal positive
meridian control used in the calculation.

The bracket calculation enumerates all 512 states of the actual
pair and all 32 states of the control. It takes the \(A\)-smoothing
to pair slots \(01,23\) and the other smoothing to pair slots
\(12,30\). Smoothing with the original edge involution gives
the state-circle count \(c\). The state weight is
\(A^{n_A-n_B}(-A^2-A^{-2})^{c-1}\).
The nonzero extreme degrees are \(-19,9\) for the actual pair,
and \(-11,9\) for the control. A global exchange of smoothing
conventions inverts \(A\) and preserves the span. Writhe
normalization changes only a monomial factor, and substitution
\(t=A^{-4}\) divides the span by four. Thus these diagrams represent
different links. [Kauffman, `2, Theorem 2.6](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kauffmanjones.pdf#page=5) ·
[Exact Laurent terms and control chart](../numerics/e135_lower_slide_disk.json)

If a transverse embedded disk spanning \(U_1\) meets \(h\) once,
then the hit is positive. Delete the other components and
shrink the boundary of the disk along its annulus toward a small
circle surrounding the hit. The shrinking isotopy extends in
the complement of \(h\), identifying the actual pair with the
positive meridian control. Their different Jones breadths exclude
this possibility. The signed intersection is \(+1\), so the
geometric count is odd. The two graph sides of the reduced pair
each attain three.

## Quartet graph diagnosis

In the initial 102-crossing quartet neither graph side clears
both \(U_0,R\). On the left the local obstruction includes a
segment of \(U_0\) from the high pin `19.3` to the low pin `7.0`.
One explicit sequence of supported height-slab detours and
empty Reidemeister II and III moves reaches 52 crossings while
retaining the quartet. The right graph is then feasible. The
height cut and integral flow give five \(h\) hits with signs
\(-,-,+,+,+\), while both other dots are disjoint. The inverse
reinserts the recorded local tangles and detours to return this
comparison disk to the original quartet. The left obstruction
persists in this redraw. The feasibility result concerns the
quartet, and no transported intersections on the two omitted
framed saddles are assigned. Their removal for the pair
obstruction is sufficient to exclude the proposed one-hit
cancellation with any restored placements.
[Height, flow, and inverse certificates](../numerics/e135_lower_slide_disk.json)

Run `python3 -B e135_lower_slide_disk.py | cmp - e135_lower_slide_disk.json`
in the numerical directory with Python 3.10 and NetworkX 3.1.
