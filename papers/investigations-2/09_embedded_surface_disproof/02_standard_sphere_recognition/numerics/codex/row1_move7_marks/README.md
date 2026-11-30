# SSR-E03ag · All 21 marks through pure move 7

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on checkout `01ac1ed919b0`. Bounded E dispatch
`gpt-6.2-sol/ultra`. Actual serving model and effort were unavailable.
The replay concerns the smooth oriented four-component link in the upper
regular $S^3$ of the signed #75 row-1 disk movie.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE7_20261130.md)
· [Accepted word](../row1_move7_faces/word.json) · [Exact receipt](receipt.json)

## Material transport

The 12 ports, seven signed punctures and two lower-band feet travel
together through three mixed III moves and the literal pure III. All five
levels have 54 crossings. Each oriented strand pairs its exterior
portions by boundary germ and its central portion by strand, with the
same increasing map preserving normalized edge fractions for every mark.
The four III moves require zero II births and zero II deletions. One
forward pass matches both saved chart conventions at each level. One
reverse pass restores every marked row exactly at each preceding level.
[Move-six input](../row1_curl6/receipt.json)
· [Puncture input](../row1_cap2_upper_disk/transport/receipt.json)

The only changed mark is `Rplus`. The ordered raw dart and mate
`(4,3),(55,1)` become `(4,3),(29,3)` at the third mixed III and
`(29,1),(4,1)` at the pure III. The fraction from the named dart
to its mate stays $2/3$, with signed component $+1$. At every level
the exact coincidences are `Rminus` with `disk-2` and `Pminus` with
`disk-5`. Each of the four oriented cyclic orders is unchanged.
The disk spans $I_1$, which continues to $U_2$. Its geometric
intersection counts are $(4,2,1)$ and its algebraic sums are $(0,0,-1)$
on $I_0,m,\gamma_u$, respectively. [Mark rows and strand maps](receipt.json)

## Lower-foot comparison

Both joint paths are unchanged, with one and three subedges,
respectively. Their projected pure edges agree with the saved move-6
and move-7 trajectory, with ordered pure dart and mate
`(0,1),(12,0)` and `(10,2),(16,0)`. The marks are both at the
midpoint in the inherited pure-edge subdivision and both pure foot
edges are free of punctures. In the printed $I_0$ direction the
first open interval contains `disk-2`, `disk-3` with signs (-,+).
The return contains `disk-4`, `disk-1` with signs (+,-). Thus
the split remains $(2,2)$ with algebraic sum zero on each interval.
[Pure foot trajectory](../row1_move5_feet/receipt.json)
· [Move-six intervals](../row1_cap2_upper_disk/intervals/receipt.json)

The receipt retains both band encodings and their diagrammatic data,
all 17 interstage moves, the stage-1 signed endpoint map, the three
cap slots and their closure order, and the coefficients $+3,0$
on $m,\gamma_u$. Carrying the full lower band strip against the
disk at a common level remains open. The historical band encodings
include a dual-graph path, crossing information and twist count.
[Stage 1](../row1_movie/stage_1.json) · [Stage 2](../row1_movie/stage_2.json)
· [Dunfield–Gong, §2.2 and Fig. 7](https://arxiv.org/pdf/2512.21825v1#page=16)

Run `python3 -B replay.py ../row1_move7_faces/word.json | cmp - receipt.json`
from this directory. The replay uses the Python standard library
and one forward and reverse pass through the supplied word.
