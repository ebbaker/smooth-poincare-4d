# ESD-E41 · Two local meridional turns on the separated lower band

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E41 on checkout `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8`. Actual serving model and effort unavailable. The [request](../research-progress/handoffs/REQUEST_SEPARATED_FEET_20261129.md), [E17 switch certificate](E17_TORSION_RECHECK.md), [E22 upper](E22_AXIS_PATTERN.md) and [E32 placement](E32_SEPARATED_CONTROL.md) have SHA-256 prefixes `506769906104`, `12acd6463de6`, `6c3fc6d60219` and `eb14e184f0a4`. Use the first [WEX-E08 signed diagram](../../07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md#literal-diagrams-and-primary-row-check), compact JSON SHA-256 `f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348`. Work in smooth oriented standard \(S^3\), with the increasing traversal of \(K=16n68278\), its preferred-longitude tube \(V\), and coherent oriented saddles in product slabs.

The specified lower band has an unknot short output and a ribbon long output. The long output is reached by the actual E22 birth and fusion applied to the bare two-switch unknot. The two signed turns cancel in the mutual linking number, and the reference framing is the unique algebraically admissible full-twist member. The output link is smoothly concordant to a 52-crossing marked bare link with both components unknotted. Simultaneous ordinary-ball disks require a certificate for this pair.

## Actual placement and choice of local turns

Keep the feet on the interiors of arcs 1 and 13 and let \(I\) be the increasing traversal between them. Place the upper foot and split birth circle \(Y\) at arc 17 as in E32. Use the E22 embedded upper ribbon with its positive preferred-longitude detour and its local \(y\)-turn. The upper longitudinal part lies in a radial sector of the companion tube disjoint from the lower access sector along \(I\). For a blackboard representative use the right planar normal along \(I\); the signed WEX writhe is \(-2\), and the preferred upper framing can be realized by the \(+2\) normal correction on the complementary interval away from the upper foot. [E22 transport and framing](E22_AXIS_PATTERN.md#the-marked-band) · [E32 sectors](E32_SEPARATED_CONTROL.md#endpoints-and-access-disks)

Start with the product access disk \(S\) from \(I\) to a close right parallel \(p\). In this rival the two local turns replace the single [E28 arc-3 excursion](E28_EXTERIOR_ARC.md#embedded-arc-and-local-knot-check). In each of two disjoint original crossing balls for rows 1 and 7, use oriented coordinates \((x,y,z)\) with the under strand pointing along \(+x\), the left page direction \(+y\) and height \(+z\). The original over strand points along \(\tau y\), where \(\tau=-1\) at row 1 and \(\tau=+1\) at row 7. Use distinct height slabs for the entire over and under tubes. The right offset is \(y=-\epsilon\) on the under strand and \(x=\tau\epsilon\) on the over strand.

On only the over copy of \(p\), keep the projected arc and its end germs. Lower its height through the middle of the chart so the resulting arc \(q\) is below the complete under tube at all projected encounters, then restore its height at the other end. Interpolate on intervals outside the encounter window. The region between the old and new arc at fixed \(x\), after smoothing the ends, is a disk \(D_i\) for row \(i\). Orient it by \(\partial D_i=q_{\rm forward}-p_{\rm forward}\). It contains a cross section of the under tube and connects to \(p\) on its lower radial side in the over tube. Each \(q\) leaves the over tube, travels around the under tube, and rejoins the same over tube with the original endpoint germs. Both new arcs and a sufficiently thin lower ribbon miss the fixed E22 upper rectangle, including its two free edges and its local birth chart. The interiors of \(D_i\) can meet the upper ribbon at the under tube. The upper strip stays fixed throughout the placement; the disks only record the relative turns.

Take the lower rectangle along the resulting parallel return between the two feet. For its reference framing put the short edge next to the disks, with the complementary edge offset farther right in the page. Allow a small normal displacement when needed and use product collars at the feet. The two lanes are the near and far parallels of the same deformed core, so the framed strip is embedded by narrowing before rounding. In a foot chart each core interval joins its corresponding parallel by nested arcs, with the short join inside the long one. They have no projected crossings in the foot chart. Denote the outputs \(C_0\) for the short one, following \(I\) forward and the near return backward, and \(C_1\) for the long one, following the far detour forward and the complementary original traversal with the E22 fusion inserted at arc 17. A pushed input \(J'\) is the other boundary of a thin collar of the original midpoint \(J=P(K)\), displaced off the access disk in its free normal direction. These collars and offsets can be fixed away from the turn charts.

## Relative signs and framing

The normal disk orientation to the under strand is \(dy\wedge dz\). Its bottom boundary runs toward increasing \(y\). Consequently \(D_i\) has oriented intersection \(\tau\) with a positive longitudinal strand in the under tube. The disk pieces in a spanning surface for \(C_0\) have the opposite orientation, since its parallel runs backward. In row 1 the under arc is on \(I\), so the unmodified parallel along arc 4 is the bare long strand through \(D_1\). In row 7 the under arc 29 lies on the complement, so the bare long strand is the retained original strand. In both rows the two E22 longitudinal edges contribute opposite signs to the intersection with the under meridian disk. The pushed input \(J'\) has one positive core strand and the same canceling upper pair in each disk.

| Original row | Over incoming arc | Under incoming arc | \(D_i\) against a positive under longitudinal strand | Short piece against \(C_1\) or \(J'\) |
| --- | ---: | ---: | ---: | ---: |
| 1 | 1 | 4 | \(-1\) | \(+1\) |
| 7 | 10 | 29 | \(+1\) | \(-1\) |

The rest of the access disk can be kept off \(C_1,J'\) by the specified offsets. To compute linking, the access disk with the attached turn disks gives a two-chain bounded by \(C_0\); self-intersections of that two-chain are allowed. This gives \(\operatorname{lk}(C_0,C_1)=\operatorname{lk}(C_0,J')=0\) at the reference framing. A full twist in a regular lower-band ball away from the turn disks and upper rectangle changes mutual linking by one in the increasing-linking convention. The two free edges have opposite orientations along the band coordinate. Choose the sign of a counted twist by its effect on their mutual linking. The reference linking is zero, so the family has linking \(n\) at \(n\) such twists. Each individual edge in that ball can be straightened when the companion edge is forgotten. The push-off \(J'\) lies outside the twist ball, so \(\operatorname{lk}(C_0,J')\) stays zero. At \(n=0\) the slope of the saddle parallel on \(C_0\), with longitude coefficient one, has meridional coefficient \(\operatorname{lk}(C_0,J')-\operatorname{lk}(C_0,C_1)=0\). The meridian-filling exclusion from the single-turn band used a coefficient of absolute value one. [Slope identity](../reviews/E30_MARKED_LOWER_TRIAL.md#the-surgery-determined-by-the-saddle-surface)

## Short component

Separate each turn disk into a meridian subdisk \(M_4\) or \(M_{29}\) and a thin stem back to the old \(p\). The disks lie in disjoint crossing balls and have disjoint boundary circles \(O_4,O_{29}\). The access disk with both stems is an embedded disk with two attaching intervals, one on each circle. Its interior misses both circles. It is a band between the split meridian unknots and its oriented surgery is \(C_0\). A birth of each circle and this fusion give a ribbon disk for the short component by itself.

The access disk can meet the interior of \(M_4\) along the section at arc 4. The chart at arc 29 is on the complementary interval. Shrink \(M_{29}\) to the under-tube cross section with its boundary just outside that tube. The access disk passes through the row-7 chart only at its separated over strip and stem. Thus the access disk with both stems and \(M_{29}\) meet only along the designated attaching interval. Their union is an embedded disk disjoint from the remaining arc of \(O_4\), and sliding across it carries \(C_0\) to \(O_4\) after forgetting the other component. This proves that \(C_0\) is an unknot. The move uses a meridian disk at arc 29 that meets the long component.

There is a separate signed diagram check. Only rows 1, 2 and 3 have both visits on \(I\). Retain original core and near return, with crossing IDs \(4(i-1)+1+2o+u\) at row \(i\), where each of \(o,u\) is 0 for the original and 1 for the near return. In the following signed visit word, negative means over, positive means under. The hands, sorted by crossing ID, are \((+,-,+,-,+,-,-,+,+,-,-,+)\).

```text
-1 -2  7  5 -9 -10 -3  1 -5 -6 11 9 10 12 -8 -7  2 -4 -12 -11  6 8  4 3
```

Following the twin-then-counterclockwise face rule of E17 gives the deletion certificate below. Crossing IDs remain fixed, while the cyclic arc labels are regenerated after each deletion, taking arc 1 outgoing at the first remaining visit.

| Move | Crossing IDs at the face | Current face-edge labels |
| --- | --- | --- |
| II | 9, 10 | 12, 5 |
| II | 11, 12 | 9, 15 |
| II | 8, 6 | 13, 8 |
| I | 4 | 10 |
| II | 7, 5 | 3, 7 |
| II | 1, 2 | 4, 1 |
| I | 3 | 2 |

The respective crossing counts are \(12,10,8,6,5,3,1,0\).

## Long component and the upper concordance

Take the lower outputs before carrying out the E22 upper saddle. Call the bare long component \(K_*\). Moving the parallel onto the original traversal outside the turn charts is an ambient isotopy of \(K_*\) alone. In the charts the new path projects onto the old lane and passes below the other retained strand. The resulting signed diagram is the original WEX PD with only rows 1 and 7 switched. The [E17 checker](../numerics/e17_unknotting_witness.py) verifies its eighteen Reidemeister moves through crossing counts `16 16 16 14 13 11 9 9 8 6 6 6 5 5 4 4 3 1 0`. So \(K_*\) is an unknot.

The upper foot is on the retained arc 17 and the small upper birth ball misses both bare outputs. The E22 upper rectangle misses the lower rectangle and the surviving strands away from the upper foot. Consequently the very same upper birth and fusion gives an embedded ribbon concordance from \(K_*\) to \(C_1\), disjoint from the product annulus on \(C_0\). The two saddle rectangles have disjoint supports, so upper-then-lower and lower-then-upper have the same final oriented link. The upper annulus makes \(C_1\) ribbon by capping its bare unknot end. The isotopy used to find the bare unknot need not preserve its upper band; it is applied only after the actual concordance has been constructed.

For the follow-up upper exterior computation, let \(A\) be the based positive preferred-longitude excursion of the upper strip, with access whiskers on the knot side of the sphere splitting \(Y\). This loop lies in the bare knot factor before fusion. Its meridional exponent with respect to the original knot is zero. Compare the exponent with respect to \(K_*\) using the product access disk disjoint from \(A\) and the two forward turn disks. The loop \(A\) passes exactly once positively through the under tube of each turn disk, so the difference of exponents is \(-1+1=0\). A whisker change inside that factor conjugates the element and preserves the exponent. This computation establishes the exponent, which is the datum required for the relative Alexander calculation.

## Bare pair for a simultaneous disk test

The fixed upper movie gives a smooth link concordance between \((C_0,K_*)\) and \((C_0,C_1)\). Product boundary collars allow two disjoint proper disks at either end to be glued to the two annuli, reversing their time coordinate when necessary. Thus simultaneous ordinary-ball sliceness is equivalent for these pairs. Direction matters for a prescribed Morse event count. For the full disk route, two disjoint disks for \((C_0,C_1)\) can be followed by the reverse lower saddle and the reverse E22 concordance to give one embedded ordinary-ball disk for \(K\). The two independent component disks and the vanishing mutual linking do not certify this gluing with disjoint disks.

An exact bare diagram uses three ordered parallel lanes of each visit on \(I\). Lane 0 is the original, lane 1 the near return followed backward, lane 2 the far route followed forward. Only lane 0 exists on the complementary interval. Take \(0=\epsilon_0<\epsilon_1<\epsilon_2\) in the right offset convention. On the forward under visit, encounter active over lanes in increasing order for \(\tau=+1\) and decreasing order for \(\tau=-1\). On the forward over visit, encounter active under lanes in decreasing order for \(\tau=+1\) and increasing order for \(\tau=-1\). At rows 1 and 7, only over lanes 1 and 2 pass below the opposing lanes. Denote this height switch by \(s=1\), taking \(s=0\) otherwise. For over lane \(o\) and under lane \(u\) at row \(i\), the signed hand and crossing ID are

\[
h=-\tau(-1)^{[o=1]+[u=1]+s},\qquad N=9(i-1)+1+3o+u.
\]

Use traversal intervals of original incoming arcs \(1,\ldots,12\) and \(13,\ldots,32\), and retain the following signed visit words. The first has 48 visits and the second 56, giving 52 crossings. The connected planar rotation system has 54 faces by the twin-then-counterclockwise rule. Both components retain the endpoint pairings above. The sum of signs at mixed crossings vanishes, in agreement with the disk calculation.

```text
C0: -1 -2 -3 16 13 10 -19 -20 -21 -7 -4 1 -28 37 -10 -11 -12 25 22 19 46 -55 64 -73 -76 65 58 47 20 23 26 -15 -14 -13 38 -31 2 -5 -8 -24 -23 -22 11 14 17 6 5 4
K*: 7 8 9 18 15 12 -25 -26 -27 -9 -6 3 -34 39 -16 -17 -18 27 24 21 48 61 66 -79 82 28 31 34 -39 -38 -37 -46 -47 -48 -91 100 109 -82 73 76 79 -118 -127 91 136 -109 118 -66 -65 -64 55 -58 -61 127 -100 -136
```

The original E17 double points occur in a separate immersed disk. Here the same signed row changes identify one knot after forgetting its partner. The lower-band construction supplies an embedded saddle, followed by a remaining two-component disjoint-disk question. [Independent Whitney test](E36_WHITNEY_ARCS.md) · [Conditional exotic-sphere implication, Dunfield–Gong, Thm. 5.14 and Table 11](https://arxiv.org/pdf/2512.21825#page=47)
