# SSR-E03bk · Marked lift of saved move 15

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex on request baseline `0e13b02f16fa`. The bounded E assignment specified `gpt-6.2-sol/ultra`. Exact serving model and effort are unavailable. The input is the oriented smooth regular three-sphere of the K13n3162 row-1 disk on the signed friend #75 gluing. Its ordered arrows are `I0, I1, m, gamma_u`. The signed gluing inherits the archived ordinary-precision identification of the drilled exteriors. The separate move-9 A chart and material enter only as a frozen source identity. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE15_20261130.md) · [Signed #75 dossier](../../../../examples/K13n3162/friend_75/README.md) · [Move-9 A material](../row1_move9_corner_marks/arm_a.json)

## Forward and inverse

The script reads the signed PD and component entries from the frozen move-14 records. At the face `6.2 33.2 11.3` it traces the three printed-direction branches through their two crossing visits. In each branch it reverses the visit order, taking opposite slots on the old central edge, and reconnects the two fixed exterior germs. The three heights are under, intermediate and over. The before and after paths record all nine local directed subedges and the six exterior incidences in both chart conventions. The derived outgoing face `6.0 33.0 11.1` gives the inverse by the same rule and restores all 292 signed darts. Directed affine coordinates satisfy $t\mapsto t$ on each matched directed subedge and are read as $1-t$ from the mate. [Independent old-input receipt](receipt.json)

| Incoming central edge | Outgoing central edge | Sites in the common directed parameter |
| --- | --- | --- |
| `6.2 → 11.0` | `11.2 → 6.0` | $R_-=2^-$ at $1/2$ |
| `33.2 → 6.3` | `6.1 → 33.0` | $4^+$ at $1/3$, followed by $L_+$ at $1/2$ |
| `11.3 → 33.3` | `33.1 → 11.1` | Empty |

The inverse rim reads the second branch from `33.0` toward `6.1`, placing the port at $1/2$ before the puncture at $2/3$. The four moving names and all other rows round-trip exactly in both chart conventions. The 12 ports, seven punctures and two feet give 19 distinct sites. The two coincidences are $(R_-,2^-)$ and $(P_-,5^-)$. The oriented intersections with $(I_0,m,\gamma_u)$ retain counts $(4,2,1)$ and signed sums $(0,0,-1)$. The unsurgered open arcs in printed direction carry $(2^-,3^+)$ from foot 1 to foot 2 and $(4^+,1^-)$ on the return. The self-writhes of the four components are $(2,0,3,0)$. The signed linking matrix agrees at both levels. [Rows, cyclic orders, disk counts and signed linking](receipt.json)

| Closed attaching material | Joint edge in both conventions | Joint interval and center | Pure edge and coordinates |
| --- | --- | --- | --- |
| Foot 1 | `27.1 → 19.0` | $[5/12,7/12]$, center $1/2$ | `0.1 → 12.0`, $[5/12,7/12]$, center $1/2$ |
| Foot 2 | `36.2 → 4.3` | $[7/18,1/2]$, center $4/9$ | `16.2 → 4.3`, $[5/12,7/12]$, center $1/2$ |

The port $L_-$ is the upper endpoint of foot 2, with joint coordinate $1/2$ and pure coordinate $7/12$. The complete intervals use the inherited affine representatives about the pure midpoints. These orders and interval contacts describe the unsurgered level. Common placement of both framed strip sides and the lower saddle circle relative to the carried disk remains open. A candidate cancellation of $(U_2,\gamma_u)$ needs an independent before-and-after replay including $U_0,U_1,m(+3),\gamma_\ell(0)$ and the closing 4-handle. [Inherited receiving-edge checks](../row1_move5_feet/receipt.json) · [Lower attaching geometry](../../../../continuation-notes/CLOSING_MOVE14_MARKED_20261130.md)

## Comparison and next support

The old-input receipt was generated before reading either new peer output. The comparison independently parses both peer charts and checks their 292 signed darts, four arrows and 75 oriented faces in each convention and at both levels. All 48 retained pure darts, projected mates and both arrows agree at stage-1 indices 13 and 14. The peers agree on all nine directed subedges in each direction, their exterior germs, all 21 named rows and orders, both closed intervals and the disk counts. [Producer](../row1_move15_faces/word.json) · [Independent normalized receipt](../row1_move15_check/first.json) · [Comparison](comparison.json)

The next saved support `10.3 2.2 4.1` lifts to joint corners `13.3 6.2 4.1` in both conventions, with side lengths $(9,6,6)$. Its ten interior faces and 18 collar faces agree across the comparisons. The rim and interior are clear of named sites and attaching intervals. The exterior collar contains foot 2 and its endpoint $L_-$ on the face through raw darts `4.2 36.2 58.2 78.3`. The packet ends with this inspection of saved move 16. [Next support](receipt.json)

## Movie and closure

The right trefoil retains framing $+3$ and the two saddle circles retain their zero framings. Both saved bands `23160407_2_1` and `0a05_0_1` have one positive half-twist. The lower band has dual path 10,9,6. This check retains the 17 saved interstage moves and verifies all 40 darts of the signed endpoint map with component multipliers $(+1,-1)$. The complete previously replayed movie and cap lineage are inherited. The lower saddle splits $I_0$ into $U_0,U_1$, and $I_1$ continues to $U_2$. The stage-2 movie archives their three cap closures at steps 5,8,9 in order $U_1,U_2,U_0$. The retained closed handle counts are $(1,3,3,0,1)$. [Saved stage 1](../row1_movie/stage_1.json) · [Saved stage 2](../row1_movie/stage_2.json) · [Dunfield–Gong §2.2 for band paths and twists](https://arxiv.org/pdf/2512.21825v1#page=16) · [Nash–Stipsicz §2 and Figure 2 for ribbon exterior handles](https://arxiv.org/pdf/1103.5571#page=3)

## Reproduction

Python 3.10.0, standard library only. The first command reads the frozen handoff and older hashed inputs. The second compares the independently reconstructed data with the two new artifacts.

```sh
python3 -B replay.py | cmp - receipt.json
python3 -B replay.py --compare ../row1_move15_faces/word.json ../row1_move15_check/first.json | cmp - comparison.json
```
