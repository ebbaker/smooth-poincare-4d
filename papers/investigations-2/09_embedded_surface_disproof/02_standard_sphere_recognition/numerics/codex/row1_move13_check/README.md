# Independent signed replay of saved move 13

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance for bounded E task SSR-E03bd on `a3373c7d93f0`. Dispatch specified `gpt-6.2-sol`/ultra. Exact serving telemetry was unavailable. This replay uses the oriented regular three-sphere of the signed K13n3162 #75 row-1 disk and its fixed gluing. Component order is $(I_0,I_1,m,\gamma_u)$. The starting chart is the 63-crossing descendant of move-9 B. [Request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE13_20261130.md) · [Normalized move-12 input](../row1_move12_check/receipt.json) · [Move-12 material](../row1_move12_marks/receipt.json)

## First III and the attaching interval

The interior mixed III has raw face `36.3 51.2 54.0`, normalized face `36.3 51.2 54.2` and crossing signs $(-,+,+)$. It moves trefoil visits 51 and 54 off sides 1 and 3, giving rim lengths $(6,1,6)$ from $(7,1,7)$. The incoming exterior germ carries all of the closed second attaching interval from `23.1 → 51.0` to `23.1 → 36.0` by $t\mapsto t$. Both endpoints retain their fractions $1/6,1/2$. Foot 2 retains $1/3$, and $L_-$ retains its coincidence with the closed endpoint at $1/2$. The interval is part of the directed pure edge `4.1 → 16.0`, with ordered pure labels $[5/12,7/12]$. [First independent receipt](first.json)

The raw inverse is `36.1 51.0 54.2`, normalized `36.1 51.0 54.0`. It restores all 252 signed joint darts, all four arrows, both closed attaching intervals and all 21 point rows. Both pure projections agree with saved stage 1 index 11 on all 56 darts and both arrows. [Replay source](replay.py)

The permitted exterior III at `4.0 67.3 44.2` gives sides $(5,2,6)$ and retains the attaching interval on the receiving pure edge. Each of the exterior `23.0 36.0 54.3` and interior `23.1 53.2 36.3` moves it to `36.2 → 23.3`, which leaves the required pure edge. These checks cover the three legal second steps without births. [Geometry and material receipt](receipt.json)

## Selected marked word

The protected pass supplies a 17-operation word with five mixed II births and one mixed II deletion. The Spherogram replay agrees with the raw producer on every signed joint dart, every face and local strand, and all 56 projected darts and both projected arrows at all 18 levels. The first 17 levels project to stage 1 index 11. The literal pure III at joint `4.1 25.0 36.3` gives stage 1 index 12. The endpoint has 71 crossings and 73 faces. The independent peer comparison agrees on all 21 named rows, both closed intervals in both joint conventions, and the signed foot-to-foot puncture orders at every level. [Raw producer](../row1_move13_faces/word.json) · [Independent material](../row1_move13_marks/receipt.json) · [Replay receipt](receipt.json)

The deletion at `23.1 69.0` carries the second interval from the central edge `23.1 → 69.1` to the stitched edge `64.2 → 36.0` by $t\mapsto(1+t)/3$. The closed interval becomes $[7/18,1/2]$ with foot 2 at $4/9$ and $L_-$ at $1/2$. The inverse uses $s\mapsto3s-1$ on the middle third. Its signed chart is recovered by a birth with over port `36.0`, under port `54.0`, returning labels 69 and 23 with a two-slot rotation at each. The replay also checks the directed affine pieces of all five births. [Type-II inverses and affine pieces](receipt.json)

The pure III carries the entire second interval, foot 2 and $L_-$ by the central-to-central map from joint `4.1 → 36.0` to `36.2 → 4.3`. This induces the saved directed pure correspondence `4.1 → 16.0` to `16.2 → 4.3` with ordered pure interval $[5/12,7/12]$. Puncture $1^-$ remains at $2/3$ on `29.2 → 35.0` in B. The puncture in the static A comparison is at $2/3$ on `39.1 → 25.1`. [Endpoint marked comparisons](receipt.json)

## Next bigon and pure closure

Saved move 14 is the pure II with joint corner darts `1.1 25.0`. The two sides have lengths $(4,8)$. The interior mixed bigon `53.2 54.3` is height-legal. Neither deleting strand carries any named site on its three local subedges. $H_+$ is in the exterior collar at $1/2$ on `12.1 → 48.3`. The replay stops at move 13. [Static bigon support](receipt.json)

The underlying pure replay reexecutes the two archived band records, all 17 interstage moves and all nine final-stage moves. The seam multiplies the two pure arrows by $+1,-1$, and the lower stage isolates the caps $U_1,U_2,U_0$ at moves 5, 8 and 9. The handle framings retain the right trefoil at $+3$ and both saddles at zero. A joint continuation of the spectators and common placement of the framed lower strip, its attaching intervals, the lower saddle circle and disk remain open. [Pure stage 1](../row1_movie/stage_1.json) · [Pure stage 2](../row1_movie/stage_2.json)

## Reproduction

Run in this directory with Python 3.10, Spherogram 2.4.1 and SnapPy 3.1.1.

```sh
python -B replay.py --first-only | cmp - first.json
python -B replay.py | cmp - receipt.json
```

The first-only replay reads the frozen move-12 inputs and earlier records. [Replay source](replay.py)
