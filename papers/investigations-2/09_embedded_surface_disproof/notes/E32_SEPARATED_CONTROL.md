# ESD-E32 · The separated unthreaded control

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving model and effort unavailable. Bounded geometry and exact integer calculation on `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8`. The [request](../research-progress/handoffs/REQUEST_SEPARATED_FEET_20261129.md), [E22 upper strip](E22_AXIS_PATTERN.md) and [E28 exterior arc](E28_EXTERIOR_ARC.md) have SHA-256 prefixes `6bbdda5efd7b`, `6c3fc6d60219` and `532a999747ee`. Use the first signed WEX-E08 diagram, compact JSON SHA-256 `f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348`. Work in smooth oriented standard \(S^3\) with the preferred-longitude tube \(V=\nu K\), \(K=16n68278\), and the oriented winding-one upper knot \(J=P(K)\). [Signed PD](../../07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md#literal-diagrams-and-primary-row-check)

The clean-interval output \(C_0\) is an unknot, and the pair \((C_0,J')\) is isotopic to the arc-3 companion meridian paired with the same held parallel \(J'\). The complementary output \(C_1\) is nontrivial at every integer lower-band full twist, including the unique zero-linking twist. A ribbon concordance from an explicit four-crossing modification of the signed source detects this nontriviality. Its exact isotopy class beyond the displayed birth-and-fusion description is undetermined. This packet concerns the specified unthreaded return.

## Endpoints and access disks

Use the increasing WEX traversal. Let \(I\) run from the first foot on arc 1 to the second on arc 13. In particular arc 3 is on \(I\). Place the upper foot and the birth ball in a short tube chart on the complementary interval, for instance arc 17. Represent E22's \(a\)-excursion by a thin parallel of the positively oriented preferred longitude with its two access sides in that chart. In the Hopf model a normal meridian of the unknotted axis is such a longitude of the complementary solid torus. Its meridional disk and attaching strip can be taken with the access portion near the chosen upper foot chart. After transplanting to \(V\), the longitudinal part of the upper ribbon runs once through the arc-3 meridian subdisk, with one point on each free edge and opposite signs on the oriented surgery knot. Keep the two free edges at a distinct radial position from the lower access sector along \(I\). The untouched core, the two detour edges, and no other strands of \(J\) pass through this chosen arc-3 subdisk. The local \(y\)-turn and its transported framing remain those of E22. [Upper geometry](E22_AXIS_PATTERN.md#the-marked-band) · [Independent upper replay](../reviews/E26_AXIS_PATTERN_REPLAY.md)

Write \(D_3\) for the E28 meridian disk enlarged slightly across \(T=\partial V\), \(O=\partial D_3\), and \(R_E\) for the exterior stem attaching \(O\) to the joining interval \(\delta\subset T\) at arc 1. Thus the rounded lollipop disk \(D_3\cup R_E\) has boundary \(e\cup\delta\). Build the inside access disk \(R_V\) with boundary made of \(I\), \(\delta\), and the two inside tracks. Start with a thin product strip along \(I\) on the side clear of the upper ribbon. In the regular arc-1 chart bend the free end up to \(\delta\), keeping the product collar along \(I\) tangent to the original core at its end. The two tracks are the short, direct arc-1 access and the parallel along \(I\) from the other mouth to the arc-13 foot. They are disjoint from \(J\) in their interiors. Use the mouth order in which \(C_1\), followed from its complementary core interval onto the band edge at arc 1, goes from \(p_-\) to \(p_+\) along the positively oriented \(e\) of E28. The end order can be chosen when placing the free end of the product strip in the arc-1 chart off the core. A narrow normal neighborhood of the resulting lower core gives the oriented splitting band, with product mouth collars. Choose its reference position so \(C_0\) follows the boundary of \(R=R_V\cup R_E\) with the short missing part of \(O\) restored, and \(C_1\) runs on the close parallel edge off \(R\). Smooth the corners and choose the small offsets at the feet toward the respective retained core intervals. Along \(I\) and the feet, choose the pushed input \(J'\) in a normal direction off \(R_V\), as the unused boundary of the annulus in the saddle pair of pants. Compactness and thin collars arrange \(R\cap J'=\varnothing\). Off the attaching arc, \(R\) also misses \(O\), and by the reference product framing it misses \(C_1\). [E28 disk and stem](E28_EXTERIOR_ARC.md#embedded-arc-and-local-knot-check) · [Reference pair-of-pants construction](../reviews/E30_MARKED_LOWER_TRIAL.md#the-surgery-determined-by-the-saddle-surface)

The distinction between the access strip and the lollipop disk matters here. With the inside path held fixed, the exterior band edge of a single component can be slid across the literal \(D_3\cup R_E\) onto a copy of \(\delta\) if its interior misses that held path. The stem has no intersections away from the mouth collars. For the selected placement the test reduces to these intersections with the meridian subdisk of \(D_3\).

| Held path after forgetting the other output | Original retained core | Parallel arc-13 access track | Upper longitudinal edges | Total |
| --- | ---: | ---: | ---: | ---: |
| \(C_0\), the clean interval | \(+1\) | \(-1\) | none | two, algebraic zero |
| \(C_1\), the complementary interval | none | \(+1\) | one of each sign | three, algebraic \(+1\) |

The mouth chart and local full-twist straightening keep this table fixed. Neither single-edge slide across the literal lollipop disk is available. After closing the complementary held path by a slight parallel of the mouth interval, its algebraic intersection with the lollipop disk is \(+1\). This is a linking number with the corresponding disjoint closure of the exterior edge, so an alternate spanning disk for that closure cannot miss the closed complementary path. On the clean interval the algebraic test vanishes.

## Marked meridian and the zero-linking twist

For \(C_0\) the useful boundary arc slide is across \(R\) instead. Shorten the finger by moving its tip along the product strip toward \(O\), holding \(J'\) fixed. Use isotopy extension with support near \(R\). This makes \(C_0\) the meridian \(O\) with the negative orientation in the chosen mouth order. The interior of \(R\) may meet the interior of \(D_3\). A spanning disk for \(C_0\) is the inverse image of \(D_3\) under the ambient slide, with its orientation chosen along \(C_0\). At the reference framing the slide can also fix \(C_1\) by the offset above. Hence \(\operatorname{lk}(C_0,J')=-1\) by the winding of \(J'\), and \(\operatorname{lk}(C_0,C_1)=-1\) by the complementary row of the table. Insert full twists in a small exterior product ball. A full twist there changes the mutual linking by one in absolute value. Straighten either individual edge as a single section over the band core coordinate in that ball, rel its ends. This keeps \(J'\) fixed and may transport the other output. If \(n\) counts full twists in the direction increasing linking, the unique zero-linking choice is \(n=1\). The meridian identification relative to \(J'\) still holds there. [Relative slide and twist straightening](../reviews/E31_LOWER_SURGERY_REPLAY.md#the-relative-meridional-isotopy)

With \(\partial F=J'-C_0-C_1\) for the saddle pair of pants, the parallel of \(C_0\) along \(F\) has coefficient \(\operatorname{lk}(C_0,J')-\operatorname{lk}(C_0,C_1)=-1\) at the zero-linking twist. Fill on that slope. Capping the truncated pair of pants gives an annulus identifying \(C_1\) with \(J'\) in the filled sphere. The fixed-relative meridian identification carries the filling to a disk twist along \(D_3\) that preserves \(V\) and the winding of \(J'\). Nonzero winding in the nontrivially knotted torus makes the filled \(J'\) nontrivial. If the original outputs split, the filling could be done on a meridian disk inside the ball of \(C_0\) and would preserve the original type of \(C_1\). This is an independent exclusion of the unlink at the zero-linking twist. [Filling, annulus and winding argument](../reviews/E31_LOWER_SURGERY_REPLAY.md#filling-and-the-surviving-winding)

## Nontriviality of the individual complementary output

Forget \(C_0\) and straighten the exterior edge of \(C_1\) to the reference position. Before performing the upper fusion, retain the same complementary path and the same lower-band edge and call the resulting bare knot \(K_*\). The two upper feet are on the retained knot and on the split born circle respectively. The actual upper band is disjoint from the remaining bare knot away from its foot: the access sector along \(I\) was chosen off the upper strip, the exterior edge lies outside \(V\), and the upper chart is on the retained complement. The original birth ball is disjoint from \(K_*\). Carrying out the same upper birth and fusion therefore gives a smooth ribbon concordance from \(K_*\) at the bottom to \(C_1\) at the top. This argument keeps the upper band until after the bare knot has been defined.

For the diagram of \(K_*\) alone, ignore the upper strip and move the parallel route from arc 1 to arc 13 back onto the old core interval using the product along \(I\), rel the mouth chart and complementary core outside the ends. That isotopy keeps the exterior edge fixed. In the arc-1 and arc-13 charts the track then joins smoothly to the old traversal, with only the exterior lollipop remaining as an insertion on arc 1. Its stem follows E28 from face 0 to face 5 above diagram arc 9, giving two stem passes over arc 9. At arc 3 attach the narrow stem on the side facing face 5. In WEX face numbering the outgoing dart of arc 3 sees right face 4 under the twin-then-advance convention, so face 5 is on its left. In the chart with oriented arc along \(+x\), page left \(+y\) and height \(+z\), the positive circle in the normal \(yz\)-disk from its \(+y\) side meets its overcrossing first. Tilt the disk slightly toward the \(x\)-direction to separate the two projected visits along arc 3. A stem approaching from beyond the projected extremum on the face-5 side and descending there produces no additional crossings. The lollipop has two visits with arc 3, one over and one under. There are exactly four added crossings in this diagram.

Number the new crossings \(17,18,19,20\) in lollipop traversal, let \(O,U\) mark over- and under-visits, and insert each entry inside the indicated WEX arc before its original terminal crossing.

| WEX arc | Inserted visits |
| --- | --- |
| 1 | \(17O,18O,19U,20O\) |
| 3 | \(18U,19O\) |
| 9 | \(20U,17U\) |

The orders on arcs 3 and 9 are also forced by planar Gauss parity: each chord has an even number of visits between its ends, so its endpoints have opposite parity in the full cyclic visit list. For just the two reciprocal choices of the orders on arcs 3 and 9, the other three combinations fail this check. The sign of an oriented crossing is irrelevant to the Fox relation at \(t=-1\). Use one variable per interval between underpasses and the equation \(2x_{\mathrm{over}}-x_{\mathrm{in}}-x_{\mathrm{out}}=0\) at each crossing. A deleted-row-and-column determinant has absolute value \(121\); the unmodified signed PD gives \(1\). As a traversal check, reversing the arc-1 inserted visits and then enforcing planar parity reverses both other rows and gives \(123\). [Literal PD and traversal](../../07_counterexample_tests/01_examples/notes/E08_SIGNED_INPUT.md#literal-diagrams-and-primary-row-check) · [Existing Fox evaluator](../numerics/e11_shortcut_determinants.py)

Run from the repository root to check the determinants. The existing evaluator numbers the old rows from zero, so the four indices below start at 16.

```python
from runpy import run_path

source = run_path(
    "papers/investigations-2/09_embedded_surface_disproof/numerics/"
    "e11_shortcut_determinants.py"
)
original = source["visits_in_arc_order"](source["WEX"])
additions = {
    1: [(16, False), (17, False), (18, True), (19, False)],
    3: [(17, True), (18, False)],
    9: [(19, True), (16, True)],
}
assert source["fox"]([original[arc] for arc in range(1, 33)]) == 1
for reverse, expected in [(False, 121), (True, 123)]:
    visits = []
    for arc in range(1, 33):
        added = additions.get(arc, [])
        visits.extend(reversed(added) if reverse else added)
        visits.append(original[arc])
    positions = {}
    for index, (crossing, _) in enumerate(visits):
        positions.setdefault(crossing, []).append(index)
    assert all((second - first) % 2 for first, second in positions.values())
    assert source["fox"](visits) == expected
```

Friedl–Powell, Theorem 1.1, makes the lower Alexander polynomial divide the upper Alexander polynomial for an oriented smooth ribbon concordance in \(S^3\times I\). In their notation the upper end is \(J\), the lower end \(L\), and the concordance read from \(J\) has no minima. Here the bottom-to-top movie is one birth and one fusion, so reading it from \(C_1\) has no minima. Substituting \(t=-1\) gives \(121\mid\det C_1\) for the selected mouth order. This certifies the nontrivial individual knot before any filling. The calculation uses an actual diagram of the bare core and the upper placed band, both of which must be reconsidered for a route threaded around a free upper edge. [Friedl–Powell, *Homotopy ribbon concordance and Alexander polynomials*, Theorem 1.1 and its preceding ribbon-concordance conventions](https://doi.org/10.1007/s00013-020-01517-5)
