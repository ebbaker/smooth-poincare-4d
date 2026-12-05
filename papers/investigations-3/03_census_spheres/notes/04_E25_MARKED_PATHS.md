# E25 · Nonincreasing Pachner search with the R07 simplex fixed

4 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex. Independent bounded E packet
[SP4-M3-E25, R10](../../../master-3/research-progress/03_PROGRESS.md#r10--direct-relative-pl-search-on-the-same-refined-region--4-december-2026),
checkout `1c7c4dc8b301ef3534dd407e5b9b2fd9cb9997cb`. Selected helper
`gpt-6.2-sol` / `ultra`, with serving effort unavailable for independent
verification. SHA-256 of the R10 E25 issue paragraph after trimming
trailing whitespace is
`c307b02a71981dbd638bddfc6bbada169cca78d43378a0a56f2e81dc427a342d`.
This is an exact bounded computation on an oriented generalized PL
triangulation. I used Python 3.10.0 and the Regina 7.4.1 Python distribution
(`versionString()` reports `7.4`). The procedure uses Regina's checked
Pachner legality and simplex locks.

## Fixed input and admissible moves

I used the shared [R07 input constructor](../../../master-3/numerics/refined_q.py)
(SHA-256 `06a3a472645883c62e62f6fac42a014bc7e5b2486750a39a44c07931c1ce1e53`)
on the Eq. (1) signature of native \(Q\). It gives the 16-cell stellar
refinement and marks the descendant `0.0.1.2` with local slots
`[b0,b1,b2,3,4]` as \(D\). The closed unmarked signature is
`qLAAvAMLPwPQQQcccbbcffhhjlmkolmnopnmpoppAajbsb5a+a2a2aPbfaaaZbaaqbobgafakbobrbkbvarbgavafa`.
Regina's locked signature adds the suffix `.aaaaaaaaaaaaaaaG`. All five
ordered slots are fixed, and the orientation is fixed by its value on
the ordered \(D\). The starting complement has 15 cells with the
five labelled seam tetrahedra. [Faber–Murphy, §1, equation (1)](https://arxiv.org/html/2610.27283v1#S1) ·
[Burke–Burton–Spreer, v2, §§2.1–2.2](https://arxiv.org/pdf/2412.04768v2#page=4) ·
[R07 marked construction](../../../master-3/research-progress/03_PROGRESS.md#r07--actual-refined-cap-and-e18-freeze--4-december-2026) ·
[E19 independent seam check](../../../master-3/research-progress/handoffs/04_E19_NATIVE_AND_REFINED_REPLAY.md#three-steps-and-the-labelled-collar)

For each expanded state, the [queue search](../numerics/e25_marked_paths.py)
checks every vertex, edge and triangle, in that dimension order and in
Regina face order within each dimension. Their legal Pachner moves are
respectively \(5\to1\), \(4\to2\) and \(3\to3\). The complete support
is the set of pentachora in the face embeddings. I exclude any support
containing \(D\) and check legality on the locked triangulation before
applying it. The move fixes the boundary of its support. This gives the
identity on \(D\), and hence on its labelled seam, even when a cell
on the other side of a seam facet is changed. I check the existence and
lock of that same \(D\) object after the move, its five distinct vertices,
the absence of self-paired facets on \(D\), the new rank, and validity,
closedness, connectedness and orientability. Reconstructing a state from its
key restores the exact glued table and the lock at \(D\). The search imposes
no numerical bound on the number of neutral moves along a path, outside
the prescribed expansion limit. It admits only these three Pachner types.

## Exact marked deduplication

The queue is FIFO and stores the full rooted table as bytes. Start with
\(D\) as canonical cell 0 and the identity local relabelling. Visit cells
in discovery order and scan each cell's facets in canonical slot order.
Let \(p_a\) send old slots of the scanned cell \(a\) to canonical slots,
and let \(g\) be the old gluing from \(a\) to the target \(b\). At the
first encounter with \(b\), assign the next unused cell index and set
\(p_b=p_a g^{-1}\). In each directed facet entry store the canonical
target index and the full permutation \(p_b g p_a^{-1}\), using its
Regina second-generation permutation code. There are ten bytes per cell.

A marked isomorphism fixes the starting ordered slots. It carries the
next scanned facet to the next scanned facet and identifies the first
encounter with each neighbour. Induction on those encounters shows that
both tables get the same canonical indices, local coordinates and
normalized gluings. Conversely, matching complete tables gives the
isomorphism by matching canonical cells and slots. This isomorphism
respects the five slots at \(D\) and therefore the anchored orientation.
The search compares full byte keys, so the SHA-256 values below are
replay checksums. I decoded and re-encoded the start and each new
minimum, and checked invariance under index reversal and nonuniform
local relabellings that keep the marked slots. Swapping root slots 0 and 1
on the input preserves the isomorphism signature but changes the full
marked key. Only the marked keys determine revisits.

## Bounded result

The queue reached the **5,000 complete expansion limit** with 393 marked
states pending. It had discovered 5,393 distinct marked states including
the input. The least discovered closed count was **10**. Every outgoing
move from each expanded state was processed. The legal move counts include
those leading to already discovered states.

| Closed count | Discovered | Expanded | Pending |
| ---: | ---: | ---: | ---: |
| 16 | 3,829 | 3,515 | 314 |
| 14 | 1,338 | 1,263 | 75 |
| 12 | 211 | 207 | 4 |
| 10 | 15 | 15 | 0 |
| **Total** | **5,393** | **5,000** | **393** |

The outgoing counts were 0 of type \(5\to1\), 1,173 of type
\(4\to2\) and 16,781 of type \(3\to3\). The first discovery at count
10 was discovery 136, after 16 complete expansions and during the next
expansion. The first path to that minimum was three edge-centred
\(4\to2\) moves. Rebuild canonical cell numbers and slots at each step
using the rooted rule above. In the following table use the indicated local
edge in the pre-move canonical cell. The key checksum is for the state
after the move. The start checksum is
`6b8e494b184a6b0b55a60aea0cc93f7420eb9c38375ac548549b092f20d39f32`.

| Step | Canonical cell | Local edge slots | Resulting count | Resulting key SHA-256 |
| ---: | ---: | --- | ---: | --- |
| 1 | 1 | 0, 2 | 14 | `905d71d4713756a959ff739867b46b9115705973e73331d12fafa7e324a7e04b` |
| 2 | 2 | 1, 2 | 12 | `4ca9f69f65ede4f5826271b1137c3b972174c10f1a1e744dae590e4c79650030` |
| 3 | 4 | 0, 1 | 10 | `5455d63e94d0d73b32d751abc8578240de529bd5075fb6ff560affa7e2559def` |

The script replayed this path after the queue stopped, rechecking the
locked support, legality and complete resulting keys. From the repository
root, with Regina 7.4.1 on the Python import path, run
`python3 -B papers/investigations-3/03_census_spheres/numerics/e25_marked_paths.py`.

This is a certified relative simplification of the refined presentation
from 16 to 10, leaving nine cells in the complement of \(D\). The net
cost against native Q is six extra cells. The search found no exit below
10 within the explored prefix. The 393 pending states leave both such an
exit and the two-cell return undecided for the complete nonincreasing
component. The explored data give no result about paths with uphill moves,
and the calculation did not extend past the stipulated state bound.
