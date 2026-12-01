# Independent signed replay of the Move 16 corner words

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance for fixed execution task SSR-E03bu at baseline `fa997b9bb68c`. The requested dispatch was gpt-6.2-sol/ultra. Exact serving telemetry was unavailable. The input is the 79-crossing oriented regular three-sphere diagram of the K13n3162 row-1 ribbon disk under the signed #75 gluing. Its ordered oriented components are $I_0,I_1,m,\gamma_u$. Spherogram starts from the archived signed chart and reads only each candidate's operation list before freezing its independent return. [Frozen corner request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_CORNERS_20261130.md) · [Nested corner-13 request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_NESTED_13_20261130.md) · [79-crossing prefix](../row1_move16_prefix_check/receipt.json)

## Three literal completions

Each completed word exposes the saved face at raw `13.3 6.2 4.1` and applies the literal pure III. The signs at the three corners are $(+,+,+)$. Its inverse is raw `4.3 13.1 6.0`. Each step preserves every joint twin, signed arrow and crossing sign away from its prescribed local chart change. The independent inverse passes recover the raw and normalized signed maps, all four ordered arrows, and all oriented face cycles at each level. Erasing the spectators agrees with every one of the 48 pure darts and both pure arrows of index 14 through the preparation and of index 15 after the literal III. [Saved stage 1](../row1_movie/stage_1.json) · [Producer comparisons](comparison.json)

| Replayed word | Births | Mixed IIIs | Final crossings | Saved Move 17 rim | Interior faces | Whole-edge exterior faces |
| --- | ---: | ---: | ---: | --- | ---: | ---: |
| [Nested corner 13](nested13.json) | 4 | 8 | 87 | $(14,6)$ | 10 | 19 |
| [Corner 4](corner4.json) | 4 | 8 | 87 | $(22,6)$ | 14 | 27 |
| [Two corners](two_corners.json) | 5 | 9 | 89 | $(21,7)$ | 14 | 27 |

The ledger orders the four oriented crossing-sign sums by $(m,I_1),(m,m),(\gamma_u,I_1),(\gamma_u,\gamma_u)$, with the second entry in each pair the higher component on the long side. All three paths start at $(1,1,1,1)$ and finish their preparation at $(0,0,0,0)$. Eight mixed III passages at the ends change the long-side counts in each word. The two-corner word also uses a mixed III at corner 6. The [separate ranked corner-13 prefix](corner13_prefix.json) returns the same zero long-side counts on an 89-crossing chart with rim $(1,9,1)$. All its inverses replay, and its terminal projection is still index 14. This is a scoped result of the ranked word. [Entrance chord audit](../row1_move16_rim_audit/README.md)

## Receiving edges and saved Move 17 support

Each completion preserves all 21 names, their cyclic orders and both coincidences. Foot 1 stays on joint edge `27.1→19.0` and pure edge `0.1→12.0`, with center $1/2$ in $[5/12,7/12]$. Foot 2 stays on joint edge `36.2→70.3`, with center $4/9$ in $[7/18,1/2]$ and $L_-$ at the upper endpoint. It is the first subedge of the receiving pure edge `16.2→2.3` after the literal III. Its prescribed pure center and interval remain $1/2$ and $[5/12,7/12]$. The two ordered puncture lists on the unsurgered open arcs are $(2^-,3^+)$ and $(4^+,1^-)$, and the disk counts on $(I_0,m,\gamma_u)$ are $(4,2,1)$ with signed sums $(0,0,-1)$. [Receiving-edge archive](../row1_move5_feet/receipt.json) · [Charts and material](nested13.json)

The next saved pure bigon `10.3 8.2` lifts to raw corners `13.3 11.2` in each completed diagram. The three charts have $H_+$ and $R_-=2^-$ on the rim, and no named points in the interior. Their whole-edge exterior collars contain $L_-,L_+,P_+,Q_+,T_+,4^+$ and both full feet. Each support has an eligible interior mixed III `11.2 47.3 18.3` and two eligible collar mixed IIIs `10.3 34.2 47.1` and `12.0 48.3 16.1` in both slot conventions. The tested faces have no eligible II deletion. These are inventories of the saved Move 17 support at the three particular endpoints. The recorded words end after Move 16. [Nested endpoint inventory](nested13.json)

Both bands, 17 saved interstage moves, the signed endpoint map, cap order $U_1,U_2,U_0$, the right trefoil at $+3$, both zero-framed saddles and the closing 4-handle enter as retained movie data. Move-9 A remains separate. The two framed strip sides and the lower attaching circle still need joint placement relative to the carried disk. [Cap movie](../row1_movie/stage_2.json) · [A chart](../row1_move9_corner_search/arm_a.json) · [A material](../row1_move9_corner_marks/arm_a.json)

## Reproduction

Run from this directory with Python 3.10, Spherogram 2.4.1 and SnapPy 3.1.1. Each replay reads the old inputs and the selected operations. The comparison reruns these replays before checking the peer artifacts.

```sh
python -B replay.py ../row1_move16_nested13/candidate.json | cmp - nested13.json
python -B replay.py ../row1_move16_corner4/candidate.json | cmp - corner4.json
python -B replay.py ../row1_move16_two_corners/candidate.json | cmp - two_corners.json
python -B replay.py ../row1_move16_corner13/candidate.json | cmp - corner13_prefix.json
python -B compare.py | cmp - comparison.json
```
