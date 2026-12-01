# E145 · A one-hit disk for the positive trefoil-turn pair

1 December 2026, for Edward B. Baker III with OpenAI Codex. Baseline
`131bcb3f06e1`. Requested `gpt-6.2-sol`/ultra. Actual serving model
and effort are unavailable. Use the oriented smooth regular three-sphere
of positive #75 with the original row-1 arrows and inherited
ordinary-precision gluing. The positive signed E142 rotation is the
input. Its receipt has SHA-256
`40ff07ea717fbe3e8df65686ec96927ed512b6c9ce0c54f1a1af3334d37a3027`.
[Frozen request](../research-progress/handoffs/REQUEST_E145_RESTORE_DOTS_20261201.md) ·
[Two signed rotations](E142_TREFOIL_GATE.md)

In the positive two-component deletion, the actual \(U_1\) bounds a
smooth embedded disk meeting the oriented slid knot exactly once,
transversely and positively. The movie starts with the positive full
rotation and deletes only \(U_0,U_2,\gamma_u,\gamma_\ell\). Every
crossing with two remaining visits is retained, including the four
self-crossings of the wound band. The retained pair has 41 crossings
and signed linking \(+1\).

## Exact movie and inverse

The search tested 27 states before finding a one-hit disk, under the
bounds of 20,000 reduced states, 20 nondecreasing steps and no
crossing creation. It processes smaller crossing counts first, then
uses fewer type-III steps to break ties. The endpoint is reached by
16 empty type-II deletions and three type-III moves.

| Move | Supporting face darts | Crossing count after move |
| --- | --- | ---: |
| II | `91.1 93.0` | 39 |
| II | `92.3 94.2` | 37 |
| II | `63.2 64.3` | 35 |
| II | `95.2 96.3` | 33 |
| II | `65.2 66.3` | 31 |
| II | `101.2 102.3` | 29 |
| II | `107.2 108.3` | 27 |
| II | `117.2 118.3` | 25 |
| II | `115.2 116.3` | 23 |
| II | `111.2 112.3` | 21 |
| II | `99.2 100.3` | 19 |
| II | `123.0 125.3` | 17 |
| II | `131.0 133.3` | 15 |
| III | `135.0 149.1 144.0` | 15 |
| III | `135.0 148.1 143.1` | 15 |
| II | `148.1 149.0` | 13 |
| III | `21.3 135.1 55.0` | 13 |
| II | `21.3 147.2` | 11 |
| II | `55.1 143.2` | 9 |

Each face is empty in the diagram at that step. The type-II sides
lie at distinct levels and have opposite crossing signs. Each
type-III triangle has three ordered levels and a unique checked
inverse face. For each type-II deletion the receipt gives the signs
and complete oriented words for reinsertion. Replaying in reverse
recovers the signed starting pair fields. The type-III moves let
the twisted rails pass old crossings \(144,143\) and let \(21\)
pass \(135,55\). The following type-II deletions remove
\(148,149\), \(21,147\) and \(55,143\).
[Full charts and inverse movie](../numerics/e145_positive_pair.json)

## Disk in the endpoint diagram

At the endpoint the projected \(U_1\) is an embedded Jordan circle
with visits `5.3 17.0 56.1 135.1 144.2 18.0`. Use the closed
projected region on its right, which contains four faces, and set
the boundary and disk height to zero. Smooth the diagram near the
arcs with the crossing order fixed. The six slide visits bounding
projected arcs on that side admit these heights.

| Slide visit | Height |
| --- | ---: |
| `5.0` | \(-1\) |
| `17.3` | \(+1\) |
| `18.1` | \(+1\) |
| `56.2` | \(-1\) |
| `135.0` | \(-1\) |
| `144.1` | \(+1\) |

There are no slide self-crossings on this side. The three slide
arcs there run along the edges `144.3→18.1`, `135.2→5.0`
and `17.1→56.2`. The first arc can be kept above the disk and
the second below it. Interpolate affinely on the third arc to give
a unique transverse zero at its midpoint. Its sign is positive
when the disk is oriented by the printed \(U_1\), also forced
by the signed linking \(+1\) of this pair. The exterior slide
segments can be assigned heights respecting each of their crossings
and the same boundary heights. Smooth the interpolations with
the transverse zero retained. The inverse movie transports this
disk to the actual signed starting pair.

The construction is on the two-component deletion. Any placement
of the disk relative to the omitted components, and an actual
handle cancellation, require the corresponding full marked movie.
[Side-height method](E135_LOWER_SLIDE_DISK.md) ·
[Replay script](../numerics/e145_positive_pair.py)
