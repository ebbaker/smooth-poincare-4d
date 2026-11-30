# Independent Spherogram replay of the negative curl

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen SSR-E03ax dispatch specifies `gpt-6.2-sol`/ultra and baseline `06ad1b07554f`. Exact serving telemetry is unavailable. The replay uses the signed oriented three-sphere level on the row-1 disk for K13n3162 #75. Component order is $(I_0,I_1,m,\gamma_u)$. [Request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE11_20261130.md) · [Move-10 normalized input](../row1_move10_check/receipt.json)

## Two moves

The interior mixed III uses raw face `0.1 20.0 60.2`, normalized `0.1 20.0 60.0`. Its crossing signs in order $(0,20,60)$ are $(-,+,+)$. The two trefoil visits leave the three-subedge rim at 0. One exterior edge already joins two boundary germs of the III disk. Under the III, that edge, raw `20.2–60.1`, becomes the empty monogon `0.1–0.2`. The inverse at raw `0.3 20.2 60.0` restores all 240 darts, signs, four arrows, and 21 mark rows in the original chart. Both sides of the III agree with all 60 pure darts and both pure arrows of stage 1 move index 9. The [first reconstruction](first.json) uses only the frozen move-10 inputs.

The pure RI removes negative $I_1$ crossing 0, stage crossing 7. Its three directed subedges join at raw `60.1 → 20.2`, normalized `60.3 → 20.2`. The endpoint has 59 crossings and 61 faces. All 236 remaining joint darts and four arrows agree with the production chart. The 56 remaining pure darts and both pure arrows agree with stage 1 move index 10. The self-writhe vector goes from $(2,-1,3,0)$ to $(2,0,3,0)$. The only nonzero pairwise linking numbers are $\operatorname{lk}(I_0,m)=1$, $\operatorname{lk}(I_0,\gamma_u)=1$, and $\operatorname{lk}(I_1,\gamma_u)=-1$. The movie carries the trefoil framing $+3$ and both saddle-circle framings zero. [Full replay](receipt.json) · [Raw producer](../row1_move11_faces/word.json) · [Material replay](../row1_move11_marks/receipt.json)

## Static support for saved move 12

The raw corners are `25.1 4.0 29.1`, with rim lengths $(5,3,3)$. The heights below describe the spectator relative to its pure branch, in rim order.

| Side | Traversal | Visits |
| --- | --- | --- |
| 1 | $I_0$, `25.1 → 29.2` | $\gamma_u$ over at $40^+$, then $m$ under at $37^-$ and over at $57^-,58^+$ |
| 2 | $I_1$, `4.0 → 25.2` | $m$ under at $3^+$, then $\gamma_u$ under at $43^+$ |
| 3 | $I_0$, `29.1 → 4.1` | $m$ over at $64^-,63^+$ |

Sides 1 and 3 lie above side 2 at 25 and 4, respectively. Side 3 lies above side 1 at 29. The interior triangle `25.1 43.3 40.1` is cyclic because $I_0$ crosses above $I_1$ at 25, $I_1$ crosses above $\gamma_u$ at 43, and $\gamma_u$ crosses above $I_0$ at 40. The exterior triangle `25.0 40.2 44.2` is cyclic as well. The exterior bigon `37.0 57.0` has two negative crossings and incompatible heights. The legal interior III `29.1 58.2 64.1` has $m$ above both pure strands and puncture $3^+$ on its central rim edge. The legal exterior III `4.1 20.0 63.3` also has $m$ above both pure strands. The port $R_+$ lies on its exterior germ `4.3 → 13.2` at $2/3$. Puncture $6^+$ is interior at the midpoint of `37.2 → 3.0`, away from both legal faces. Puncture $1^-$ remains on the exterior at $2/3$ from `25.3` to `35.0` in this B-descended chart. Move-9 A retains its separate coordinate $2/3$ from `39.1` to `25.1`. The replay stops at the two-step endpoint.

The checks here concern the interstage projection and its transported markings. The unsurgered $I_0$ foot intervals each contain two disk punctures. Placement of the actual framed lower strip, its attaching intervals, the lower saddle circle and the disk in one diagram remains a separate geometric check.

## Reproduction

Run from this directory with Python 3.10, Spherogram 2.4.1 and SnapPy 3.1.1.

```sh
python -B replay.py --first-only | cmp - first.json
python -B replay.py | cmp - receipt.json
```

The [replay source](replay.py) reconstructs the normalized endpoint from the independent move-10 receipt, freezes the stage-to-joint maps, verifies the first capture and compares all three joint and pure charts with the raw producer after the independent replay. It then compares the three joint charts, all 21 marks and both attaching intervals with the material reader.
