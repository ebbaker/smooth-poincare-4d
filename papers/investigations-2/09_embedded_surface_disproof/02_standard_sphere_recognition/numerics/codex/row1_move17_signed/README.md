# Independent signed replay for saved move 17

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex for fixed execution packet SSR-E03bx at baseline `9e102441525e`. The requested dispatch was gpt-6.2-sol/ultra. Exact serving telemetry was unavailable. The input is the oriented regular three-sphere chart of the smooth K13n3162 row-1 disk and signed #75 gluing. The ordered joint arrows are those of $I_0,I_1,m,\gamma_u$ in the entrance chart. The height convention puts odd crossing slots over even slots. The signed reconstruction uses the retained Spherogram chart from nested corner 13 and the two-component pure movie. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE17_MARKED_20261130.md) · [Signed entrance](../row1_move16_corner_check/nested13.json) · [Saved movie](../row1_movie/stage_1.json)

## Initial mixed III and its inverse

The interior face `11.2 47.3 18.3` has crossing signs $(-,+,-)$ and height order $I_1>m>I_0$ among its three local branches. Its inverse is `11.0 47.1 18.1` in both charts. The three first, central and last subedges are recorded in the printed orientation. Both directions use the identity affine map along matching subedges, where the reversed reading is $1-t$. The only named material on those nine subedges is the midpoint coincidence $R_-=2^-$ on the central $I_0$ edge and the midpoint $P_+$ on the last trefoil edge. Both attaching intervals are clear of the local support. [Signed replay](first.json)

| Material | Printed raw edge before | Printed raw edge after | Parameter |
| --- | --- | --- | --- |
| $R_-=2^-$ | `11.2→18.0` | `18.2→11.0` | $1/2$ |
| $P_+$ | `47.2→10.3` | `18.3→10.3` | $1/2$ |

The mixed III and its inverse check 348 joint darts, four joint arrows, the 48 pure darts and two pure arrows of index 15, all 21 names, both coincidences and both complete feet. Foot 1 retains center $1/2$ in $[5/12,7/12]$ on `27.1→19.0`. Foot 2 retains center $4/9$ in $[7/18,1/2]$ on `36.2→70.3`, with $L_-$ as its upper endpoint. Their receiving pure edges are `0.1→12.0` and `16.2→2.3`, both with center $1/2$ in $[5/12,7/12]$. [Receiving-foot archive](../row1_move5_feet/receipt.json) · [Signed replay](first.json)

## Outgoing bigon and exterior collar

The rim shortens from $(14,6)$ to $(13,5)$, the interior from ten faces to nine, and the whole-edge exterior collar from nineteen distinct faces to eighteen. Eight single-edge spectator arcs join rim visits, seven on $m$ and one on $\gamma_u$. The rim carries $H_+$, and both intervals are in the collar. The eligible interior mixed III is `5.2 11.2 34.3`; the eligible collar mixed III is `12.0 48.3 16.1`. The whole-edge audit found no legal mixed II deletion in this neighborhood. The outgoing signed visit sums, ordered by spectator and then higher strand, are $(-1,-1,-1,-1)$ on the long side and $(1,1,0,0)$ on the short side. The receipt lists every visit, rim edge, adjacent face and sign. [Signed replay](first.json)

After independently freezing the signed output, the two implementations agreed in both slot conventions on the local subedges and dart maps, the entire joint charts, the projected directed twins, every named point, both intervals, the bigon faces, its whole-edge collar and every signed rim visit. [Raw replay](../row1_move17_marked/word.json) · [Comparison](comparison.json)

Both preserved bands, the seventeen saved moves, signed endpoint identification, cap slots and framings are inherited from the selected movie. The result is a local, marked isotopy on that movie, with the smooth handle cancellation remaining open. [Retained lineage](../row1_move16_corner_check/nested13.json) · [Closing stage](../row1_movie/stage_2.json)

## Bounded preparation and literal pure II

The separately frozen list contains 34 operations. It starts with the initial III, uses 20 further mixed IIIs and 12 mixed births, and ends with the prescribed pure II at `11.2 13.3`. The signed replay reads this list and the archived signed entrance. It recovers the full chart and affine material in reverse at every step. The rim reaches $(1,1)$ on a 111-crossing joint chart. Deleting the two pure crossings gives 109 joint crossings and agrees with stage 1 index 16 on all 40 surviving pure darts and both arrows. [Bounded request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE17_PREP_20261130.md) · [Frozen operation list](../row1_move17_preparation/operations.json) · [Signed preparation](preparation.json)

The exact inverse of the pure II acts in the face `100.3 119.2 121.1 104.0`. Its over and under ports, in that order, are `121.1` and `100.3`. It restores labels 11 and 13 with the affine cuts $1/3,2/3$. The 40-dart signed endpoint composition respects the stored reversal of the printed $I_1$ arrow and recovers the archived lower-band slots `1.1→6.0` and `2.2→0.3` in band-top order. Both complete joint feet retain their original subedges and bounds. The foot-2 receiving path still begins at `36.2→70.3` and its pure edge is `16.2→2.3`. [Signed endpoint table and intervals](preparation.json) · [Saved movie](../row1_movie/stage_1.json)

The separately frozen raw replay agrees on the 34 supports, inverses, signed material changes, both complete intervals and their receiving paths, and every changed affine piece in both directions and slot conventions. At the endpoint the two replays match 436 joint darts, four joint arrows, all 21 names, and all 40 signed rows through to the stored chart, including the two band slots. This verifies the marked interstage isotopy on the chosen regular three-sphere. A joint placement of both sides of the framed lower strip and its attaching circle remains open. [Raw preparation](../row1_move17_preparation/word.json) · [Preparation comparison](preparation_comparison.json)

## Reproduction

Run in this directory with Python 3.10, Spherogram 2.4.1 and SnapPy 3.1.1.

```sh
python -B replay.py | cmp - first.json
python -B compare_first.py | cmp - comparison.json
python -B replay_preparation.py ../row1_move17_preparation/operations.json | cmp - preparation.json
python -B compare_preparation.py | cmp - preparation_comparison.json
```
