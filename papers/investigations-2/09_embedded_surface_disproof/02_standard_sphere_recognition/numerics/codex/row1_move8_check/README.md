# SSR-E03ai · independent signed replay of interstage move 8

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex on the frozen request baseline `01ac1ed919b0`.
The bounded packet specifies `gpt-6.2-sol`/ultra. Exact serving telemetry
was unavailable. The replay concerns the smooth oriented regular
three-sphere of the signed #75 row-1 movie and the ordered link
$I_0,I_1,m,\gamma_u$. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE8_20261130.md)
· [Signed #75 input](../../../../examples/K13n3162/friend_75/README.md)

## Signed diagram replay

Starting from the independently normalized move-7 chart, Spherogram
reconstructs both interior faces of the subdivided move-8 triangle.
The bigon `8.3 50.0` has signs $(-1,+1)$. Its $I_0$ side goes over at
both corners and its trefoil side goes under at both. Spherogram
deletes exactly 8 and 50 and yields the literal interior triangle
`29.3 35.2 13.3`, identified with the saved pure support
`3.3 15.2 10.3`. The triangle has over–over on $I_1$, over–under
on one $I_0$ strand and under–under on the other. Its signs are
$(-1,-1,+1)$. Spherogram then executes this pure III. The crossing
counts are 54, 52 and 52 and the face counts are 56, 54 and 54.
[Independent starting chart](../row1_move7_check/receipt.json)
· [Spherogram move implementation](https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/simplify.py)

The replay checks all 216, 208 and 208 dart incidences, crossing
signs and signed cycles against the producing word in both slot
conventions. It separately matches every dart of the two-component
projection and both arrows to saved move 7 through the deletion,
then to saved move 8. The recorded self-writhes are $(2,-1,3,0)$
and the upper triangular linking entries are $(0,1,1,0,-1,0)$.
The attaching coefficients are $+3,0$ on $m,\gamma_u$. The two implementations
share the frozen starting diagrams, support and pure movie.
[Producing word](../row1_move8_faces/word.json) · [Replay receipt](receipt.json)

## Marked punctures

The three-edge paths and common exterior endpoints are recovered from
the diagram incidences. Each central II puncture travels to the midpoint
of its joined edge under the equal-thirds convention. The III carries
the middle interval of each strand to its new middle interval. Both
punctures keep positive intersection sign and parameter $1/2$.

| Mark | Move 7 raw edge | After mixed II raw edge | After pure III raw edge |
| --- | --- | --- | --- |
| Puncture 3 on $I_0$ | `8.3 → 50.1` | `29.3 → 13.0` | `13.2 → 29.1` |
| Puncture 6 on $m$ | `50.0 → 8.0` | `20.1 → 37.0` | `20.1 → 37.0` |

The normalized input edges are `8.3 → 50.3` and `50.2 → 8.0`.
After the deletion the two slot conventions give the same names
for both punctures. The III also carries the port `Rplus` on the same
strand's exterior subedge from `29.1 → 4.1` to `13.0 → 4.1` at $2/3$.
The other marks preserve their named edges and rational coordinates.
All 21 mark names retain their oriented cyclic orders and the two
inherited coincidences. Every marked row and every cyclic order
agrees with the separate material replay at each level.
Both lower feet project to the prescribed pure midpoints. The two
open intervals of unsurgered $I_0$ retain the orders
$(2^-,3^+)$ and $(4^+,1^-)$.
[Inherited marks](../row1_move7_marks/receipt.json) ·
[Foot trajectory](../row1_move5_feet/receipt.json) ·
[Separate material replay](../row1_move8_marks/receipt.json) · [Computed mark rows](receipt.json)

## Saved move 9 support

The saved pure corners are `1.0 15.2 7.1`. The directed sides in the
move-8 chart have lengths $(1,4,2)$, with the same slots in both
conventions.

| Side | Directed subedges in support order |
| --- | --- |
| 1 | `25.0 → 0.2` |
| 2 | `35.2 → 37.1`, `37.3 → 40.0`, `40.2 → 39.3`, `39.1 → 25.1` |
| 3 | `0.1 → 20.2`, `20.0 → 35.3` |

The interior faces are `0.1 25.0 39.1 40.3 37.3 20.1`,
`20.0 37.0 35.2` and `39.2 40.2`. Every directed side of the
three-corner face goes from under to over. Its cyclic heights exclude
a type III. It contains the $m$ edge `20.1 → 37.0`, carrying
puncture $6^+$ at $1/2$. Both edges of the two-corner face go from
under to over and both crossings have sign $+1$, so the face is
ineligible for type II. Its boundary edge `40.2 → 39.3` carries
puncture $1^-$ at $2/3$. These are the only two marks on or within the
support or on exterior edges at its crossings. The frozen replay ends
at the move-8 chart. [Stage-1 movie](../row1_movie/stage_1.json) ·
[Support and eligibility data](receipt.json)

Run `python -B replay.py | cmp - receipt.json` here with Python 3.10,
Spherogram 2.4.1 and SnapPy 3.1.1.
[Replay source](replay.py)
