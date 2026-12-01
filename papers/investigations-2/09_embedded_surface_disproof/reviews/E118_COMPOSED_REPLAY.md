# E118 · Independent replay of the composed detours

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
`726be8d23549`. Actual serving settings are unavailable. Use the
oriented smooth regular three-sphere of the signed positive #75 row-1
nested corner-13 B chart, with the inherited printed orientations
and ordinary-precision qualification of the signed exterior
identification. The disk is oriented by \(R=U_2\).
[Signed chart](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)

The two selected movie orders yield the same 128-crossing signed
chart up to renaming new crossings. Its left graph pulls back to a
smooth disk on the original six-component link with geometric counts
\((4,0,8,1,0)\) in \((U_0,U_1,m,\gamma_u,\gamma_\ell)\).
The \(U_0\) pairs are on integral sheets 0 and \(-1\). The sole upper
hit is negative at original site 7, on sheet zero.
[Producer witness](../notes/E118_COMPOSED_DETOURS.md) ·
[Independent replay](../numerics/e118_independent.py) ·
[Receipt and all original hit parameters](../numerics/e118_independent.json)

## The selected movies and their inverses

I replayed the selected trefoil-first and upper-first movies from
the raw cycles without loading the producer's code. Both use the
\(U_1,m\) type-II bigon with face darts `91.1,93.0`. Its face
is empty and its two crossings have opposite signs. Push the
overpassing trefoil strand while fixing \(U_1\). The other two
moves replace contiguous uniform-height intervals. The four
detours, including their different new signed crossings, were
reconstructed separately.

| Order | Moved arc | Stationary terminal darts | Old visits | New visits |
| --- | --- | --- | ---: | ---: |
| Trefoil first | \(m\) over | `60.0,82.2` | 5 | 5 |
| Trefoil first | \(\gamma_u\) under | `106.1,40.3` | 5 | 7 |
| Upper first | \(\gamma_u\) under | `106.1,40.3` | 4 | 8 |
| Upper first | \(m\) over | `60.0,82.2` | 6 | 4 |

For each move the old interval is simple in projection because
its visits all have one parity. The new path crosses distinct
edges of the erased stationary chart and enters distinct disk
faces from its first terminal germ to the second. It therefore
has an embedded projection made of one arc in each visited
face. The slot and sign of each new crossing follow from the
direction across that stationary edge and the chosen over or
under height. Removing the newly inserted interval returns the
same stationary darts, mates and endpoint germs in every case.
Place the old and new simple arcs in the common upper or lower
ball. The embedded projected arc gives a curtain to its upper
or lower boundary, so both arcs are boundary-parallel there and
isotopic relative to the two stubs. Moving the old arc into this
ball respects every initial crossing with a stationary branch.
Moving the new one back to the projection collar respects every
new crossing order. The extension keeps stationary material
fixed and the inverse follows the original interval through
the same ball. On the endpoints I checked the stated renaming
on all 512 darts, their mates, slots, components and arrows.
It fixes every surviving old label. The linking matrix is
constant through both movies. [Height-slab inverse for the overpass](E117_FULL_REPLAY.md) ·
[Independent underpass inverse](E119_ONE_UPPER_REPLAY.md)

## Eight trefoil hits in this graph family

The final rim is Jordan with 103 faces on the left and 27 on the
right. The integer witness for the left graph has correct strict
under/over levels and rim pins, and both \(U_1,\gamma_\ell\) lie
strictly below. Setting the rim to height zero, interpolating the
prescribed edge heights and smoothing away from all crossings and
hit positions gives the counted graph. A fiber-preserving height
isotopy to these levels and the inverse of either selected movie
give a disk on the original link.

Independently of the witness levels, the rim pins force a negative
upper change on `42.3→41.0`. If the upper count is one, each other
pair of adjacent upper visits in the interior must have equal signs.
I collapsed these equalities on the left and propagated the strict
crossing implications. A high underpass forces a high overpass,
and a low overpass forces a low underpass. The rim pins and the low
\(U_1,\gamma_\ell\) visits seed the two propagations. In printed
order the following eight trefoil intervals have opposite fixed
signs. They have disjoint interiors, so each needs a distinct
intersection.

| Incoming pin | Next incoming pin |
| --- | --- |
| `74.2` low | `142.1` high |
| `142.1` high | `131.0` low |
| `65.0` low | `149.1` high |
| `149.1` high | `73.2` low |
| `2.1` high | `123.0` low |
| `144.1` high | `135.0` low |
| `135.0` low | `147.1` high |
| `133.2` low | `143.1` high |

These eight are attained on this projection. The general spanning-disk
bound with \(U_1\) clear is four trefoil hits, by the signed cyclic
word in the actual unlink exterior. The eight-hit inference requires
the left graph, the two low placements, and the single upper passage.
[General four-hit argument](E107_FIVEFOLD_REPLAY.md)

## Original positions and sheets

The original high basings after 52, 2, 123 and 39 determine the zero
lifts of \(U_0,R,m,\gamma_u\). Since \(U_1\) is below the graph,
the upward paths from the graph give its continuous high sheet
zero. Reading the axis underpasses directly on both the endpoint
and original material gives the same signed phases at the reconstructed
hits. The trefoil lift counts on \(-1,0,1\) are \(1,6,1\), with
signed sums \(-1,0,+1\). The table uses the original edge directions
and the inherited subdivision choices on old-dot material.

| Curve | Original directed edge | Parameter | Sign | Integral sheet |
| --- | --- | ---: | :---: | ---: |
| \(U_0\) | `36.3→58.2` | \(1/6\) | \(+\) | −1 |
| \(U_0\) | `36.3→58.2` | \(5/6\) | \(-\) | −1 |
| \(U_0\) | `38.3→31.3` | \(1/2\) | \(-\) | 0 |
| \(U_0\) | `137.1→70.3` | \(1/12\) | \(+\) | 0 |
| \(\gamma_u\) | `42.3→41.0` | \(1/2\) | \(-\) | 0 |

The last \(U_0\) passage is on the positive rail before the foot-2
junction. The other three lie on the complementary old material. The
upper midpoint is precisely \(7^-\). The disk carries a rail
intersection, so this witness does not satisfy the more restrictive
marked cancellation data. The replay verifies the two selected
movies and the conditional graph pins.

From the investigation directory run
`python3 -B numerics/e118_independent.py | cmp - numerics/e118_independent.json`.
