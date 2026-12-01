# E132 · Independent replay of the two-face slides under \(U_0\)

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex
on baseline 726be8d. Actual serving model and effort were unavailable.
Use the oriented smooth signed #75 regular three-sphere and raw printed
arrows of the 128-crossing nested corner-13 B chart. The signed exterior
identification has its inherited ordinary-precision qualification.
The [raw input](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)
has SHA-256 prefix ae12a8c785b4bf6c. The [frozen E130 return](../numerics/e130_one_dot_portal.json)
has SHA-256 e7fe4d57a535a8cd8666a3eaae10b940392daef0c49d7af1eb13c1013be49c54.

The independent replay finds twelve compatible marked slides in the
tested two-face family. After each slide, a disk for \(R=U_2\) clearing
both other dots cannot meet the slid curve once. All twelve actual
quartets differ in twisted first homology from the corresponding
meridian extensions of their actual three-component deletions.

## Signed slide and inverse

Reconstruct edge mates from the raw directed cycles and walk each
face by turning one negative slot at each arrival dart. Choose a
trefoil foot in the first face, an edge of \(U_0\) incident to two
distinct faces and an upper foot in the other face. Exactly one
foot must point against its printed direction as traversed in its own
face boundary. This compatibility gives \(m-\gamma_u\) on joining
the two feet by a no-turn strip. The twelve ordered port triples
exhaust this enumeration. Their rational centers lie in open edges
and avoid the archived edge marks and seam junction points. Four
gates lie on the archived lower \(U_0\) rail. At every gate the
closure of the band stays below the fixed strand.

The projected upper curve is a Jordan curve with 26 distinct crossing
labels. Move its complete parallel toward the second face at the
upper foot. At an inward dart the projected tangent points opposite
the radial dart, so the rightward offset lies one positive slot from
that radial dart. This offset fixes the order of each pair of old
and copied visits on the other strand. The copy preserves the upper
strand's over or under position at every crossing. It has blackboard
self-linking zero, so it is a zero-framed parallel. The no-turn strip
is obtained from simple arcs in the two face interiors that meet
transversely at the gate. Reverse the parallel direction and join
it to the trefoil. Kirby's framing formula gives
\(3+0-2\operatorname{lk}(m,\gamma_u)=3\).
[Kirby, *A Calculus for Framed Links in \(S^3\)*, §1, pp. 35–36](https://math.berkeley.edu/~kirby/papers/Kirby%20-%20A%20calculus%20for%20framed%20links%20in%20S%5E3%20-%20MR0467753.pdf#page=2)

Orient the gate by its listed dart and mate. The outbound center
crosses from left to right and has tangent along the gate's right
normal. Its sign is negative when \(U_0\) runs along the gate and
positive when it runs oppositely. The returning encounter has the
opposite sign. If the trefoil foot runs along its first face boundary,
the outbound encounter is later along the listed gate. If that foot
runs against that boundary, the outbound encounter is earlier. This
ordering comes from following the two edges of the narrow untwisted
strip from the trefoil foot. In the first route the faces have ordered
darts \((31.2,80.1,83.0,61.1,38.3)\) and
\((80.0,126.1,128.2,83.1)\). The gate runs \(80.1\to83.1\)
along \(U_0\), and the outbound and returning visits are \(169.0\)
and \(168.2\), below \(U_0\), with signs \(-1,+1\). The upper
parallel is on the right of the printed upper arrow.

All twelve full diagrams have \(128+26+2=156\) crossings. Each
independently reconstructed chart has the saved full-chart digest.
The linking row of the new curve is the difference of the old
trefoil and upper rows, with dot entries \((0,0,+1)\).
Undo the band connections at both saved feet, close the two cut
intervals, then erase the auxiliary parallel and the two intersections
it contributes on the gate. This reconstructs every original directed
cycle and crossing. The corresponding inverse framed move slides
back along an adjacent return strip using the positive framed
upper parallel. The opposite copies cancel along their annulus,
and the two strips retract in a neighborhood of the original strip.
This is the inverse in the handle calculus.

## Character comparison

Delete the upper and lower companions after making each full slide.
A disk for \(R\) clearing the other dots and meeting the slid curve
once would allow shrinking \(R\) around its positive hit while fixing
all three base curves. The meridian extension adds a generator \(e_R\)
and the commutator relation with the actual slid-curve meridian.
Use the same character \(-1\) over \(\mathbb F_3\) on each positive
named meridian. The new commutator column has \(e_R\) coefficient
\(1-\rho(\mu_{m-\gamma_u})=2\), so the control dimension equals
that of its three-component deletion.
[Relative comparison and boundary maps](../notes/E123_BOTH_DOTS.md)

The actual and control presentations have 126 and 87 generators,
each with first boundary of rank one. The following lists the
second boundary ranks and twisted first dimensions in actual/control
order. The first saved literal 88-crossing control independently
gives dimension zero.

| Trefoil foot | Gate | Upper foot | Ranks | Dimensions |
| --- | --- | --- | --- | --- |
| 31.2 | 80.1 | 128.2 | 124 / 86 | 1 / 0 |
| 31.2 | 38.3 | 41.0 | 124 / 86 | 1 / 0 |
| 45.2 | 31.3 | 83.0 | 124 / 86 | 1 / 0 |
| 37.2 | 40.0 | 40.3 | 124 / 84 | 1 / 2 |
| 65.2 | 37.3 | 98.1 | 125 / 85 | 0 / 1 |
| 81.0 | 84.1 | 84.0 | 124 / 84 | 1 / 2 |
| 80.0 | 126.1 | 127.2 | 124 / 86 | 1 / 0 |
| 80.0 | 83.1 | 83.0 | 124 / 86 | 1 / 0 |
| 132.2 | 81.1 | 67.0 | 124 / 84 | 1 / 2 |
| 132.2 | 130.1 | 130.0 | 124 / 84 | 1 / 2 |
| 126.0 | 128.3 | 128.2 | 124 / 86 | 1 / 0 |
| 131.2 | 132.3 | 84.0 | 124 / 84 | 1 / 2 |

The disparities exclude a one-passage rim disk with both other dots
clear on all twelve tested slides. The comparison covers two
adjacent original faces, one gate under \(U_0\), the face-side
upper zero-parallel and a strip without band turns. Other corridors
and further handle moves remain separate questions.

The [independent reader](../numerics/e132_portal_replay.py) starts
from the raw chart and pinned E130 return. Its
[exact replay](../numerics/e132_portal_replay.json) has SHA-256
a6ef3bf96bc4e2f44e423a9aac2f35cc3fa7f3eef4829cc9e78e8e84c19f07f3.
