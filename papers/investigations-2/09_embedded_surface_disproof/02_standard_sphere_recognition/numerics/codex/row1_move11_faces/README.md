# SSR-E03aw · The negative curl at saved move 11

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex on `06ad1b07554f`. Requested dispatch
`gpt-6.2-sol`/ultra. Exact serving telemetry unavailable. This
certificate starts with the ordered oriented link $(I_0,I_1,m,\gamma_u)$
in the smooth oriented interstage three-sphere of the signed #75 row-1
disk. The input is the B-descended move-10 endpoint. Move-9 arm A keeps
its own chart and puncture $1^-$ at $2/3$ from `39.1` toward `25.1`.
[Frozen request and input hashes](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE11_20261130.md) ·
[Signed disk and gluing](../../../../examples/K13n3162/friend_75/README.md) ·
[Arm A chart](../row1_move9_corner_search/arm_a.json) ·
[Arm A material](../row1_move9_corner_marks/arm_a.json)

## Two forward moves

| Level | Operation in raw slots | Full crossings | Full darts | Faces | Saved pure index and matched darts |
| --- | --- | ---: | ---: | ---: | --- |
| Start | B-descended move-10 endpoint | 60 | 240 | 62 | Index 9, 60 darts |
| 1 | Mixed III `0.1 20.0 60.2` | 60 | 240 | 62 | Index 9, 60 darts |
| 2 | Pure RI at `0.1` | 59 | 236 | 61 | Index 10, 56 darts |

The raw curl rim starts at `0.1` and follows three subedges to `0.2`.
The two visits have positive sign, with $I_1$ over $m$ at 60 and under
$m$ at 20. The interior bigon at 20 and 60 has equal signs. The
prescribed III has normalized support `0.1 20.0 60.0`. Its returning
exterior edge `20.2–60.1` becomes the literal empty face
`0.1–0.2`. Inverse III on raw `0.3 20.2 60.0` recovers all 240
oriented darts. [Full diagrams, faces and strand germs](word.json)

The negative RI deletes full crossing 0, saved pure crossing 7. In
the recorded positive-arrow direction, it joins the three subedges
`60.1 → 0.3`, `0.1 → 0.2`, and `0.0 → 20.2` to
`60.1 → 20.2` (normalized `60.3 → 20.2`). The three successive
segments map to successive thirds, with complemented coordinates in the
reverse direction. Reinserting the local data recovers the full
post-III chart. The raw and normalized pure projections independently
check the twin and arrow at every retained dart and compare both
oriented pure cycles. [Raw and normalized witnesses](word.json) ·
[Saved stage 1](../row1_movie/stage_1.json)

The ordered self-writhes go from $(2,-1,3,0)$ to $(2,0,3,0)$.
The nonzero pairwise linking entries are
$\operatorname{lk}(I_0,m)=1$, $\operatorname{lk}(I_0,\gamma_u)=1$
and $\operatorname{lk}(I_1,\gamma_u)=-1$ at all levels. The attaching
framings carried by the references are $+3$ on the right trefoil and
zero on the two saddle circles. [Signed data](word.json) ·
[Lower saddle reference](../row1_belts/receipt.json)

All 21 named marks and both closed attaching intervals lie off the
replaced segments and retain their exact coordinates and signs. This
includes $R_+$ at $2/3$ from `4.3` toward `13.2` and B's $1^-$
at $2/3$ from `25.3` toward `35.0`. The two open intervals between
the feet on unsurgered $I_0$ keep $(2^-,3^+)$ and $(4^+,1^-)$.
The pure feet and the inverse-III-13 choice agree with the saved
reference. The two band records and cap closure order $U_1,U_2,U_0$
are retained. A diagram of the actual framed lower strip uses a path
with prescribed heights and twists, in addition to its feet. Its common
placement with the disk and lower saddle circle remains open.
[Material coordinates](word.json) · [Pure foot replay](../row1_move5_feet/receipt.json) ·
[Saved stage 2](../row1_movie/stage_2.json) ·
[Dunfield–Gong §2.2 and Fig. 7](https://arxiv.org/pdf/2512.21825v1#page=16)

## Static inspection of saved move 12

Saved move 12 is the pure triangle at `1.1 4.0 3.1` in the stage
chart. Both full conventions give corners `25.1 4.0 29.1`. The
three sides have lengths $(5,3,3)$ and bound five interior faces
with ten exterior faces sharing rim subedges. The raw directed side
starts are `25.1 40.0 37.1 57.2 58.2`,
`4.0 3.3 43.3` and `29.1 64.0 63.0`. Boundary puncture $3^+$
lies $1/3$ from `64.2` toward `29.1`. Interior puncture $6^+$
lies $1/2$ from `37.2` toward `3.0`. The immediate exterior
collar contains $R_+$ and puncture $1^-$. [Full static support](word.json)

| Region | Raw face | Normalized face | Height or sign test |
| --- | --- | --- | --- |
| Interior | `29.1 58.2 64.1` | `29.1 58.0 64.1` | Legal mixed III |
| Exterior | `4.1 20.0 63.3` | `4.1 20.0 63.3` | Legal mixed III |
| Interior | `25.1 43.3 40.1` | `25.1 43.3 40.1` | Cyclic heights |
| Exterior | `25.0 40.2 44.2` | `25.0 40.2 44.2` | Cyclic heights |
| Exterior | `37.0 57.0` | `37.0 57.2` | Two negative crossings exclude II deletion |

The replay ends after the RI. The next support records all incident
faces and the tests for existing monogons, bigons and triangles.
[Machine-readable local faces](word.json)

## Reproduction

Run from this directory with Python 3.10.

```sh
python3 -B replay.py | cmp - word.json
```
