# SSR-E03bs · Marked corner-4 lift of saved move 16

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex from `fa997b9bb68c`. Fixed E dispatch requested at `gpt-6.2-sol/ultra`. Exact serving telemetry is unavailable. The input is the oriented smooth regular three-sphere of the K13n3162 row-1 disk on the signed #75 B chart. The signed gluing uses the archived ordinary-precision drilled-exterior identification. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_CORNERS_20261130.md) · [Signed input and reserves](../../../../continuation-notes/CLOSING_MOVE16_LONG_SIDE_20261130.md)

## Lift through corner 4

Four marked-clear type-II births and eight mixed type-III moves at corner 4 expose the literal pure III. All four births place the spectator below the short $I_0$ strand at cuts $1/2$ and $3/4$ from each specified port. The first four passages move an endpoint of each nested chord. The remaining four pass the other endpoints in reverse chord order, using the existing triangles. The final pure III reaches stage-1 index 15 on all 48 pure darts and both arrows. The four signed counts below use spectator height relative to the long $I_1$ side, in order $m$ over, $m$ under, $\gamma_u$ over, $\gamma_u$ under. [Selected operations](candidate.json) · [Replay and ledger](receipt.json)

| Step | Raw operation | Rim lengths after step | Signed long-side counts |
| ---: | --- | --- | --- |
| 0 | B entrance chart | (9,1,1) | (1,1,1,1) |
| 1 | Birth with `4.1` over `60.2`, labels 91,92 | (9,1,3) | (1,1,1,1) |
| 2 | III `78.0 91.0 4.1` | (8,1,2) | (0,1,1,1) |
| 3 | Birth with `4.1` over `20.1`, labels 93,94 | (8,1,4) | (0,1,1,1) |
| 4 | III `76.0 93.0 4.1` | (7,1,3) | (1,1,1,1) |
| 5 | Birth with `4.1` over `3.0`, labels 95,96 | (7,1,5) | (1,1,1,1) |
| 6 | III `73.3 95.0 4.1` | (6,1,4) | (1,2,1,1) |
| 7 | Birth with `4.1` over `43.0`, labels 97,98 | (6,1,6) | (1,2,1,1) |
| 8 | III `72.0 97.0 4.1` | (5,1,5) | (1,2,0,1) |
| 9 | III `43.3 98.2 4.1` | (4,1,4) | (1,2,0,0) |
| 10 | III `3.3 96.2 4.1` | (3,1,3) | (1,1,0,0) |
| 11 | III `20.0 94.2 4.1` | (2,1,2) | (0,1,0,0) |
| 12 | III `60.1 92.2 4.1` | (1,1,1) | (0,0,0,0) |
| 13 | Pure III `13.3 6.2 4.1` | Stage 1 index 15 | — |

The best-first test ranks the current long-side length, total rim length, births and elementary operations in that order. A birth enters the queue with an immediate legal III using a new crossing. While the long side is subdivided, the admitted birth pairs decrease its length at corner 4 and put the spectator below the short strand. Existing mixed nonbirths can prepare or finish a corner-4 word, with corner 13 excluded. The test stopped on its first marked completion after 913 trial charts, including 838 clear birth trials, 74 mixed III trials and one pure III trial. It expanded nine charts and left 16 offers pending. No literal completion was rejected during the run. The tested class supplies a witness within the frozen limits of 12 births, 45 operations, 60,000 trials and 180 seconds. The search makes no minimality claim. [Search code](search.py) · [Run record](candidate.json)

## Exact material and inverse

All 21 names, both closed feet, the signed counts and the two unsurgered open-arc lists round-trip. Only $6^+$ changes its directed edge, from `37.2→73.2` to `37.2→95.0` at $1/2$ in the raw chart. The pure III has inverse `4.3 13.1 6.0`. For each III the paired directed subedges preserve $t$ and read as $1-t$ in reverse. The full reverse word reconstructs the 79-crossing entrance, including all 316 darts and four arrows. The 87-crossing exit records all 348 darts and four arrows. [All signed levels and inverses](receipt.json)

| Foot | Joint directed edge at the exit | Joint interval and center | Pure receiving edge at the exit |
| --- | --- | --- | --- |
| 1 | `27.1→19.0` | $[5/12,7/12]$, center $1/2$ | `0.1→12.0` |
| 2 | `36.2→70.3` | $[7/18,1/2]$, center $4/9$ | `16.2→2.3` |

Foot 2 has upper endpoint port $L_-$ at joint coordinate $1/2$ and pure coordinate $7/12$. Its pure receiving edge before the literal III ends at `4.3`. Both pure closed intervals are $[5/12,7/12]$, with center $1/2$. The disk counts on $(I_0,m,\gamma_u)$ remain $(4,2,1)$ unsigned and $(0,0,-1)$ algebraic. The two unsurgered lists are $(2^-,3^+)$ and $(4^+,1^-)$ in printed direction. Common placement of both framed strip sides and the zero-framed lower attaching circle against the disk remains open. [Receipt](receipt.json)

## Saved move 17 and closure

The saved pure bigon `10.3 8.2` is subdivided at joint corners `13.3 11.2`. The rim lengths are $(22,6)$, with 14 interior faces and 27 distinct whole-edge exterior faces. The rim has $H_+$ and $R_-=2^-$ at two sites, with no named material strictly inside. Both complete feet lie off the rim in the collar. Three mixed III supports occur in that neighborhood, one interior and two exterior. The four short bigons have equal-sign pairs. The packet records this inventory and ends at stage-1 index 15. [Next support](receipt.json)

The receipt inherits both positive-half-twist bands, all 17 saved pure moves, the signed 40-dart endpoint identification with arrow multipliers $(+1,-1)$ and the closures $U_1,U_2,U_0$ at stage-2 steps 5, 8 and 9. It retains the right trefoil at $+3$, the two zero saddles and the closing 4-handle. The move-9 A chart and material have their own recorded identities. The chosen lift completes the sixteenth interstage move. A handle cancellation requires a separate common diagram with the surviving handles and cap. [Inherited closure and A provenance](../row1_move16_interior_marks/receipt.json)

## Reproduction

Python 3.10.0 with the standard library. A new search prints fresh elapsed time. The recorded word replays byte for byte.

```sh
python3 -B search.py
python3 -B replay.py | cmp - receipt.json
```
