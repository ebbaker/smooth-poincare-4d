# SSR-E03ah · signed production of interstage move 8

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex on checkout `01ac1ed919b0`. The requested helper dispatch
was `gpt-6.2-sol`/ultra. Exact serving telemetry was unavailable.
The word records the six frozen input hashes and the hashes of the
request and both reused rotation-system implementations.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE8_20261130.md) ·
[Run receipt](receipt.json) · [Complete word](word.json)

Both prescribed operations replay in the oriented smooth three-sphere
at the regular level between the saddles of the signed #75 row-1 disk.
The ordered components are $I_0,I_1,m,\gamma_u$. The local moves carry
the Seifert coefficient $+3$ on the right trefoil $m$ and the disk
coefficient zero on $\gamma_u$. Self-writhes remain $(2,-1,3,0)$ and
the upper triangular linking entries remain $(0,1,1,0,-1,0)$.
[Signed disk and gluing](../../../../examples/K13n3162/friend_75/README.md)

| Operation | Raw support in cyclic order | Normalized support | Heights |
| --- | --- | --- | --- |
| Mixed II deletion | `8.3 50.0` | `8.3 50.2` | $I_0$ over at both crossings, $m$ under at both |
| Pure III | `29.3 35.2 13.3` | `29.3 35.2 13.3` | $I_1$ on top, with the two $I_0$ strands in the middle and at the bottom |

The starting interior consists of the bigon and the pentagon
`8.0 29.3 35.2 13.3 50.3`. The deletion removes crossing 8 with sign
$-1$ and crossing 50 with sign $+1$. It changes the side lengths from
$(3,1,1)$ to $(1,1,1)$. The literal triangle is saved at pure darts
`3.3 15.2 10.3`. Its three crossings retain their signs $(-1,-1,+1)$
in table order. The word gives the local strands' directed paths before
and after each move. Every retained crossing preserves its sign.

| Level | Vertices | Edges | Faces | Pure chart |
| --- | ---: | ---: | ---: | --- |
| Input | 54 | 108 | 56 | Saved move 7 |
| After II | 52 | 104 | 54 | Saved move 7 |
| After III | 52 | 104 | 54 | Saved move 8 |

All three charts are connected with Euler characteristic $2$. Each
raw and normalized chart records the signed planar diagram, its ordered
component cycles and every face cycle. Contracting through crossings
with either attaching component projects all 60 directed darts onto
the corresponding saved stage, with both oriented pure cycles and zero
slot rotations after relabeling. The word includes the directed
subdivision of each projected dart in both full-chart slot conventions.
[Saved stage-1 charts](../row1_movie/stage_1.json)

These charts concern two regular-level isotopies on the fixed signed
disk. The separate material transport carries the punctures and feet
on the same two moves. The framed lower strip and saddle require their
own placement in a common chart. The two feet alone do not specify the
band's arc, crossing data and twist. [Dunfield–Gong, §2.2 and Figure 7](https://arxiv.org/pdf/2512.21825v1#page=16)

Replay in this directory with Python 3.10.0.

```sh
python3 -B replay.py --replay word.json | cmp - word.json
```

[Replay source](replay.py)
