# CERT-E08 · Connected cuts for native tag 168

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen configuration specifies an Astra/ultra lead and a Sol/ultra executor. This helper inherited the active GPT-6 Codex route. The served variant, effort and tier are unavailable. The checkout was `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The [frozen E08 request](../research-progress/handoffs/REQUEST_CERT_E08_CONNECTED_CUTS_20261202.md) has SHA-256 prefix `86c317004588`. The runner checked the [E47 receipt](../../../05_certificates/numerics/e47_realized_partners_receipt.json) against SHA-256 `969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6` and used the exact tag-168 based words \((H,U,V)\) in the fitted marking. [E02 native intake](E02_NATIVE_INTAKE_20261202.md)

**Result.** The four oriented boundaries \(V,U^{-1},H,H^{-1}\) admit a connected genus-one surface in the two-petal rose. Two degree-one copies each of \(V,U^{-1}\) require connected genus two. The lower-genus double failure excludes four signed rows requiring degree-two Euler cost at most four. The \(H\)-cuff condition and the double at cost six both pass their respective necessary tests.

## Connected surface test

A state contains \(g\) and the multiset of oriented boundary necklaces of a connected, compact, orientable surface of genus at most \(g\) mapping to the rose for \(F(x,y)\). The circles are individually degree one. Capping a trivial necklace, or restoring it by puncturing and mapping the new boundary to a point, preserves genus and connectedness. The empty list has a constant realization. Cyclic reduction, rotation and boundary permutations preserve realizability by boundary free homotopies and relabeling. Inverting a boundary orientation is a different input.

Choose one occurrence of an edge letter \(a\) on a boundary. Near a regular point of that edge, a relative perturbation of the surface map makes the preimage a properly embedded one-manifold. The component through the chosen occurrence is an interval. Its other endpoint is an occurrence of \(a^{-1}\), as the two oriented boundary crossing signs of a cooriented interval are opposite. The possible cuts are as follows.

| Match placement | New boundary data | Genus and components |
| --- | --- | --- |
| Different circles \(as\) and \(a^{-1}t\) | Join to \(st\) | Connected, same genus |
| Same circle \(asa^{-1}t\), nonseparating cut | Split to \(s,t\) | Connected, genus drops by one |
| Same circle \(asa^{-1}t\), separating cut | Split to \(s,t\), one on each piece | Two connected pieces, their genera sum to the parent genus |

Each boundary segment follows its induced orientation. The interval maps to the edge point, so the two half-edge remnants cancel in the new boundary classes. A cut with endpoints on different circles is nonseparating since the complement of one endpoint in its boundary circle joins the two local sides. The boundary counts and the increase of one in Euler characteristic under cutting give the genus formulas. For the separating case, test every placement of the other circles on the two pieces and every nonnegative genus split. Each piece must have total exponent row zero because its boundary is null-homologous. Sufficiency follows by reversing the cut with a mapped rectangle, after positioning the attaching intervals using boundary homotopies. For a smaller-genus realization inside a genus budget, adding trivial mapped handles supplies any spare genus. Every cut removes at least two letters before further reductions, so the test is finite without a length bound on conjugators.

For genus zero, a single nontrivial circle is impossible, and two nontrivial circles are possible precisely when they form an inverse-necklace annulus. The annular base also applies at larger genus budgets when the entire connected state consists of those two circles.

## Exhaustion and controls

The [C++20 search](../numerics/e08_connected_surfaces.cpp) chooses an occurrence with the fewest inverse-letter mates, breaking ties by the normalized circle/letter order. Every distinct inverse position is considered unless a witness already establishes existence. Each split counts its partitions and every genus split allowed by the partition's homology. Memoization stores complete negative states and compares exact packed keys after hashing. States use length-then-lexicographic order of least oriented rotations, retaining boundary multiplicities. Each supplied test starts a fresh process. The [Python runner](../numerics/e08_connected_surfaces.py) independently replays every successful cut tree, including the cuts into separate components, before printing its result.

| Boundary data | Genus budget | Verdict | Memo misses | Transition and partition visits | Root matches completed |
| --- | ---: | --- | ---: | ---: | ---: |
| \(V,U^{-1},H,H^{-1}\) | 1 | Yes | 10,927 | 28,052 | 3 / 17 |
| \(V,U^{-1},V,U^{-1}\) | 1 | No | 63,995 | 175,704 | 20 / 20 |
| \(V,U^{-1},V,U^{-1}\) | 2 | Yes | 8,284,176 | 25,454,581 | 7 / 20 |
| \(V,U^{-1}\) | 1 | No | 136 | 339 | 10 / 10 |
| \(V,U^{-1}\) | 2 | Yes | 1,110 | 3,491 | 3 / 10 |
| \(xy,y^{-1}x^{-1}\) | 0 | Yes | 1 | 0 | 0 / 0 |
| \(x,y,y^{-1}x^{-1}\) | 0 | Yes | 2 | 1 | 1 / 1 |

The memo counts include all calls absent from the negative cache. The visit counter includes each candidate match, each attempted nonseparating branch, each separating partition tested for homology, and each tested genus assignment of a homology-admissible partition. The largest run took 17.6332 s with peak RSS 475,463,680 bytes. The memo table and packed-key arena have a fixed combined storage limit of 488 MiB. All seven tests finished under their caps, with 3,357 bytes of printed records across them. The run used Apple Clang 15.0.0 and Python 3.10.0 on arm64 Darwin.

### Witness cuts

The following positions are zero-based \((\text{circle},\text{letter})\) pairs of each current oriented normalized state. Read the cuts from the listed input toward the base cases. Each child is normalized again before the next cut.

| Cut | \(H\)-cuff witness | Genus-two double witness |
| ---: | --- | --- |
| 1 | Join \((0,0),(1,13)\) | Join \((0,0),(2,13)\) |
| 2 | Join \((0,0),(2,26)\) | Join \((0,0),(2,13)\) |
| 3 | Join \((0,0),(1,13)\) | Join \((0,0),(1,18)\) |
| 4 | Nonseparating \((0,0),(0,2)\) | Nonseparating \((0,0),(0,42)\) |
| 5 | Annulus with boundaries \((y^{-1},y)\) | Nonseparating \((1,0),(1,9)\) |
| 6 |  | Separating \((2,0),(2,2)\), each child at genus zero |
| End |  | Two annuli, each with boundaries \((y^{-1},y)\) |

In the separating double cut the parent has the oriented list \((y^{-1},y,x^{-1}yx y^{-1})\). The first resulting arc goes with the first of the two other circles, giving \((y,y^{-1})\), and the other goes with the remaining circle, giving \((y^{-1},y)\). These are the two children independently replayed from the cut record.

## Effect on six-product rows

On the single-copy surface, the exponent row \([U]=[V]=(-1,2)\) forces the partners into one component. The single-copy genus-one failure gives cost at least four for that component. If a four-pants assembly carries an internal \(H\) cuff, all its pants lie in this component. A separating \(H\) cuff would have class in the span of the external boundaries in the rose. Its row \((1,-3)\) is independent of \((-1,2)\), so cutting it must give the connected genus-one four-boundary test. This test succeeds and leaves the corresponding rows open.

On the double, a disconnected realization would split the two partner pairs into distinct components, each costing at least four. Thus any realization at total cost four or six must be connected. Its four boundary circles give \(-\chi=2g+2\). Failure at genus one therefore excludes the four \(\mathrm{ABAABA}\) schedules with positive terminal mask and signs \(\texttt{---+++}\), \(\texttt{--+-++}\), \(\texttt{++-+--}\), and \(\texttt{+++---}\), which require a degree-two cost-four surface from their unique half-integer weight minimum. The genus-two success meets the cost-six test used for the rational minimum three. These are surface conditions on the fixed tag-168 endpoints. The surviving based free-group equations, including their shared live words, remain open. [E06 weight calculation](E06_PANTS_WEIGHTS_20261202.md) · [Independent weight and recurrence review](../reviews/E04A_SURFACE_RECURRENCE_20261202.md)

Replay from the repository root with

```sh
python3 -B papers/investigations-2/14_andrews_curtis_and_handle_presentations/02_six_product_paths/numerics/e08_connected_surfaces.py
```
