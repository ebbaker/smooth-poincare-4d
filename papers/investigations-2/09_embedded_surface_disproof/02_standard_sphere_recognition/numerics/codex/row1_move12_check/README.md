# Independent signed replay of saved move 12

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance for bounded E task SSR-E03ba on `55f7b9737ede`. Dispatch specified `gpt-6.2-sol`/ultra. Exact serving telemetry was unavailable. The replay uses the oriented regular three-sphere of the signed K13n3162 #75 row-1 disk and its fixed gluing. Component order is $(I_0,I_1,m,\gamma_u)$. The inputs are the B-descended normalized move-11 chart, its signed material, the frozen raw baseline and the two archived pure movies. [Request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE12_20261130.md) · [Move-11 normalized input](../row1_move11_check/receipt.json) · [Move-11 material](../row1_move11_marks/receipt.json)

## Prescribed first III

The interior III has raw corners `29.1 58.2 64.1` and normalized corners `29.1 58.0 64.1`, with crossing signs $(-,+,-)$. The trefoil lies over both pure branches. The target side lengths go from $(5,3,3)$ to $(4,3,2)$. Visits 58 and 64 leave the rim. Puncture $3^+$ is initially on side 3, one third from `64.2` to `29.1`. Its central strand maps to the exterior edge `29.3 → 64.0` with the same fraction and induced arrow. Puncture $6^+$ stays in the interior at the midpoint of `37.2 → 3.0`, and port $R_+$ stays at two thirds along `4.3 → 13.2`. The new legal choices are interior `29.1 57.2 63.1` and side-adjacent exterior `4.1 20.0 63.3`. The inverse at raw `29.3 58.0 64.3` restores all 236 joint darts, crossing signs, four joint arrows, all 21 mark rows and both closed attaching intervals. The pure projection at each end has all 56 darts and both arrows of stage 1 index 10. [Independent first reconstruction](first.json)

## Selected word and next support

The nine forward operations end in a literal height-legal pure III on `25.1 4.0 29.1`. The two births add labels 65–66 and 67–68, with a pair of opposite signs in each case. The first birth subdivides the $R_+$ edge at $5/6,11/12$ and takes the port to $4/5$ of the first subedge. The other three birth edges use cuts at $1/2,3/4$. Both closed attaching intervals are disjoint from every local strand operation. The independent material comparison agrees on all 21 rows, the closed intervals in both joint chart conventions and the puncture order at every level. The two open foot-to-foot intervals retain the punctures $(2^-,3^+)$ and $(4^+,1^-)$. The B endpoint has puncture $1^-$ at $2/3$ on `29.2 → 35.0`, and the static A comparison has it at $2/3$ on `39.1 → 25.1`. [Signed word](../row1_move12_faces/word.json) · [Material replay](../row1_move12_marks/receipt.json)

The 63-crossing endpoint has 65 faces. The full Spherogram reconstruction agrees with the raw producer in both chart conventions at all ten levels. It checks every joint dart, sign and arrow, and both pure arrows on all 56 projected darts per chart. Each step is supported in the interior or shares a whole rim subedge. The first nine levels project to stage 1 index 10, and the final level projects to index 11. The replay checks the signed joint inverse of every operation. The transported handle framings are $(+3,0,0)$ on $(m,\gamma_u,\gamma_l)$. [Replay receipt](receipt.json)

Saved move 13 has target sides of lengths $(7,1,7)$. Two legal mixed III faces meet the neighborhood. The interior face `36.3 51.2 54.0` has no mark on a face edge. The side-adjacent exterior face `4.0 67.3 44.2` carries $R_+$ at $4/5$ along `67.3 → 4.1` on a face edge. The third puncture is on the first rim side at $1/3$ along `63.2 → 64.0`, and puncture $6^+$ is interior at the midpoint of `65.2 → 37.0`. The joint movie ends at move 12. [Endpoint support and face audit](receipt.json)

## Underlying pure closure

The check also reexecutes both archived pure bands, all 17 interstage moves and all nine final pure moves. The stage seam gives $I_0$ arrow multiplier $+1$ and $I_1$ multiplier $-1$. It verifies the split caps in order $U_1,U_2,U_0$ at final-stage moves 5, 8 and 9. This replay applies to the original pure row-1 disk movie. A joint continuation of the spectators and a common placement of the actual framed lower strip, both attaching intervals, the lower saddle circle and the disk remain open. [Pure stage 1](../row1_movie/stage_1.json) · [Pure stage 2](../row1_movie/stage_2.json)

## Reproduction

Run in this directory with Python 3.10, Spherogram 2.4.1 and SnapPy 3.1.1.

```sh
python -B replay.py --first-only | cmp - first.json
python -B replay.py | cmp - receipt.json
```

The first-only replay reads no move-12 producer or material files. [Replay source](replay.py)
