# MDW-E02 · Independent replay of the four local move paths

2 December 2026, America/New_York. Prepared for Edward B. Baker III by reader C with OpenAI Codex, GPT-6 family. Requested dispatch `gpt-6.2-sol` / ultra. Actual serving variant and effort are unavailable to this reader. Checkout `63512a30ce677b86941a2eee5d5ac670618195cf`. The [frozen final request](../research-progress/handoffs/REQUEST_MDW_E02_LAST_JOINT_20261202.md), [move transcript](../numerics/E02_moves/paths.json), and [producer face and cusp receipt](../numerics/E02_producer/receipt.json) have SHA-256 prefixes `01042c2787fd390b`, `6c7d4e876236092c`, and `54e0189c9b7dba22`, respectively. I used SnapPy 3.1.1 with its Python `t3mlite` and the pinned Spherogram 2.4.1 and snappy_manifolds 1.4. I did the local replay independently of the lead's checker.

## Elementary moves and their relative markings

| Leg | Tetrahedra at start and end | Peak | $2\to3$ | $3\to2$ |
| --- | --- | ---: | ---: | ---: |
| Primary joint link | $20\to24$ | 32 | 33 | 29 |
| Rebased archived Y | $22\to24$ | 27 | 22 | 20 |
| Literal recipient PD | $18\to21$ | 25 | 20 | 17 |
| Seed-zero partial filling of Y | $20\to21$ | 28 | 21 | 20 |

All 182 steps pass, including the 12 steps after the requested 50-step joint prefix. Step 50 recovers the request's oriented decorated signature on 26 tetrahedra. Every step's fourth field matches the in-place SnapPea replay with orientation, cusp order and both curve orientations retained. I loaded the published start spelling unchanged into a single `Triangulation` per leg and carried its labels forward. Its spelling is the producer's default decorated isosig. The later fields use `ignore_orientation=False`. The canonical spellings can differ even for one labelled starting object. A reserialization between moves would also change the coordinate indices. [SnapPy signature conventions](https://snappy.computop.org/triangulation.html#snappy.Triangulation.triangulation_isosig)

At each step I separately rebuilt the current exact face tables in Python `t3mlite`. For a $2\to3$ move I identified the two distinct tetrahedra adjacent to the specified face. For a $3\to2$ move I followed the two faces incident to the specified edge through three distinct tetrahedra. The cyclic return fixes both edge endpoint labels, so the orientation of the removed edge is consistent throughout the star. The local edge labels $0,\ldots,5$ have endpoint pairs $23,13,12,03,02,01$ in that order. The Python replacements gave an orientation-preserving face isomorphism to the corresponding shape-free SnapPea state for every step. The isomorphisms carry the identified exterior tetrahedra, and agreement was checked entrywise on every cusp index and every signed peripheral-flow entry in those unchanged tetrahedra. I checked opposite triangle-edge flows under each face pairing and zero total flow on each truncation triangle, for both generators and in every state.

There is one extra boundary-face pairing in the move support, at step 1 of rebased Y. On the abstract bipyramid take apices $0,1$ and equator $2,3,4$. The old tetrahedra $0,1$ have ordered vertex labels $(0,2,3,4)$ and $(1,2,4,3)$. In the in-place replay the new tetrahedra $0,1,2$ have labels $(1,0,4,3)$, $(1,0,3,2)$, and $(1,0,2,4)$. Under these labels the oriented boundary gluing still pairs $(0,2,4)$ with $(1,4,3)$ in the displayed order. I compared all six boundary faces with their complete gluing maps. The boundary faces that meet unchanged tetrahedra retain the same assignments, and the flow arrays agree along the paired faces inside this patch as well. Thus the replacement of this abstract bipyramid descends through its boundary quotient.

An ideal vertex of the abstract bipyramid sees a truncation disk. Its boundary is common to the two subdivisions. After checking the unchanged triangles and boundary weights, the difference of the two curve classes is supported on these disks and has zero periods. This applies before the boundary identifications in the exceptional step as well, since the paired faces retain both their gluing and their weights. The in-place move words therefore preserve each ordered pair of peripheral homology classes under the checked local identifications.

## Raw and terminal face and cusp checks

I checked the three pinned input digests and regenerated the four raw diagrams using the named front-end operations and seed 75. The regenerated raw face tables, cusp indices and curve arrays match the producer's raw arrays entrywise. In particular the primary joint and recipient come from their ordered PDs, the rebased Y keeps the seed basis and changes its second basis by $((1,0),(-3,1))$, and the Y partial filling uses cusp 0 slope $(0,1)$ before rebasing the survivor to $((0,1),(-1,0))$. The decoded raw signature and the producer's literal raw chart have a unique orientation-preserving comparison fixing the cusp labels and both generators on each cusp. The same statement holds for every last state and its literal producer terminal chart.

For these raw and terminal comparisons I enumerated oriented Python face maps from the literal tables, compared labels on every ideal vertex, and checked integral periods on the cusp links. A truncation triangle at tetrahedron vertex $v$ has corner $w$ where it meets the edge $vw$. The side opposite $f$ runs between the two corners in $\{0,1,2,3\}\setminus\{v,f\}$, ordered here so the permutation beginning with $(v,f)$ is even. Gluing the triangle sides gives the corner quotient from the actual face maps. For each candidate simplex map I took the difference of the old flow and the transported signed new flow on every oriented side. Starting with zero at a vertex in each component, I propagated a potential along the cusp graph with these differences and required agreement on every return edge. These vanishing periods check the directed classes of both meridian and longitude. They give a unique matching map with $+I$ on all cusps for each individual raw comparison and each individual terminal comparison.

Comparing the two joint endpoints gives the unique orientation-preserving match with $+I,+I$ in ordered cusp bases. Comparing the literal recipient endpoint to the endpoint of the Y partial filling gives the unique orientation-preserving match with $-I$ on its one cusp. These independent comparisons agree with the [producer's selected sewing maps](../notes/E02_MAP.md). The transcript verifies those four raw-to-terminal legs. The producer's alternate direct joint-fill comparison has its own terminal face certificate.

The explicit word starts after ordered PD import and, where used, the permanent seed-zero filling and peripheral rebase. Regeneration checks these front-end outputs on the frozen inputs under the pinned implementation. Its topological interpretation uses the documented diagram-to-exterior and solid-torus filling operations. This packet supplies a finite marked move replay for the four intervening retriangulations. The earlier geodesic identification and the smooth recognition and nonsliceness questions retain their separate evidence. [Frozen input request](../research-progress/handoffs/REQUEST_MDW_E02_20261202.md) · [SnapPy triangulation and filling conventions](https://snappy.computop.org/triangulation.html)

## Archived replay

Run this command from the marked-disk branch directory using Python with the pinned packages above. The [independent verifier](../numerics/E02_move_review/replay.py) resolves its inputs from its own location and asserts the frozen path and receipt digests, all local moves, the exceptional boundary pairing, and the expected signed endpoint maps.

```sh
python3 numerics/E02_move_review/replay.py
```

The archived verifier was rerun once from a different working directory. It passed all 182 moves, the chart and boundary checks, and the endpoint maps $+I,+I$ and $-I$. [Archive request](../research-progress/handoffs/REQUEST_MDW_E02_ARCHIVE_REVIEWER_20261202.md)
