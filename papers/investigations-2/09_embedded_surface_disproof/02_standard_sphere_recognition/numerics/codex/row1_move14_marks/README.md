# SSR-E03bh · Move 14 with all named material

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex at request baseline `4fd38228698d`. This bounded E packet was
dispatched as `gpt-6.2-sol/ultra`. Exact serving telemetry is unavailable.
The receipt verifies the frozen input hashes. The signed gluing inherits
the ordinary-precision scope of the drilled-exterior comparison. Work
takes place in the oriented smooth regular three-sphere of the signed #75 row-1 disk, with ordered
components `I0, I1, m, gamma_u`. A is retained as its separate move-9 chart
and material record. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE14_20261130.md) ·
[Signed disk and gluing](../../../../examples/K13n3162/friend_75/README.md)

## First mixed II

The initial short replay was recorded before comparing the current production
data. No named point or closed attaching interval lies on the six affected
subedges. From the printed arrows the two directed splices are

| Strand | Raw subedges | Normalized subedges | Joined edge |
| --- | --- | --- | --- |
| `I0`, over | `28.2→54.1, 54.3→53.3, 53.1→25.1` | `28.2→54.3, 54.1→53.1, 53.3→25.1` | `28.2→25.1` |
| `m`, under | `51.1→54.2, 54.0→53.2, 53.0→70.0` | `51.1→54.0, 54.2→53.0, 53.2→70.0` | `51.1→70.0` |

Each source subedge with coordinate $t$ occupies the corresponding third via
$t\mapsto(i+t)/3$ for $i=0,1,2$. Both strands encounter $54^+$ before $53^-$.
In both conventions the inverse insertion uses `25.1` over `51.1` in
newborn order 53,54. The raw insert uses unrotated slots and the normalized
one uses two half-turn offsets of two slots. The inverse restores all 284
signed darts. The recomputed saved side lengths are $(2,8)$.

$H_+$ stays at $1/2$ from `12.1→48.3`. Its exterior face across the rim
changes from the face sharing raw `28.2→54.1` to the one sharing
`28.2→25.1`. The same exterior collar also retains $R_+$, $1^-$ and $3^+$.
[First marked receipt](first.json)

## Whole marked word

The 12-operation word ends in the saved pure II and a 73-crossing joint
chart. At every level before this deletion, forgetting $m$ and $\gamma_u$
matches all 56 saved pure darts and both ordered arrows at stage 1 index 12.
The terminal chart matches all 48 surviving pure darts and both ordered arrows
at index 13. The material replay agrees with the producer on chart levels,
face cycles and both pure projection maps. It agrees with the independent
normalized replay on all named positions, cyclic orders, closed intervals and
normalized signed darts. Every local signed geometry has a literal inverse and
the rational material maps invert in reverse word order.

All 21 rows keep identical darts, mates and positions at all 13 chart levels
in the respective coordinates. Both closed attachments remain on their signed
receiving paths, with full interval and center checks.

| Material | Directed joint edge in both conventions | Joint parameter |
| --- | --- | --- |
| Foot 1 and its complete interval | `27.1→19.0` | $1/2$ in $[5/12,7/12]$ |
| Foot 2 and its complete interval | `36.2→4.3` | $4/9$ in $[7/18,1/2]$ |
| Endpoint port $L_-$ | `36.2→4.3` | $1/2$, the upper endpoint |

The three births use unmarked supports and the two cut coordinates $(1/2,3/4)$
on each directed edge. The intersections of the transported disk with
$(I_0,m,\gamma_u)$ have transverse counts $(4,2,1)$ and signed sums $(0,0,-1)$.
The coincidences are $(R_-,2^-)$ and $(P_-,5^-)$. On unsurgered $I_0$ the open
arc from foot 1 to foot 2 carries $(2^-,3^+)$, and the return arc carries
$(4^+,1^-)$. [Full receipt](receipt.json) · [Production word](../row1_move14_faces/word.json) ·
[Independent normalized comparison](../row1_move14_check/receipt.json)

## Saved movie and next support

The saved upper and lower bands are `23160407_2_1` and `0a05_0_1`, with one
positive half-twist each and lower dual path 10,9,6. The 17 saved pure operations
and the signed 40-dart endpoint map reproduce with fixed component slots and
arrow multipliers $(+1,-1)$. The lower saddle splits $I_0$ into the cap slots
$U_0,U_1$. The component $I_1$ survives as $U_2$. The nine lower pure
operations discharge the caps in order $U_1,U_2,U_0$ at steps 5,8,9.
The right trefoil retains coefficient $+3$ and the two saddles retain their
zero disk framings. The closed presentation still has handle counts
$(1,3,3,0,1)$. [Band convention, Dunfield–Gong §2.2](https://arxiv.org/pdf/2512.21825v1#page=16) ·
[Ribbon exterior, Nash–Stipsicz §2 and Figure 2](https://arxiv.org/pdf/1103.5571#page=3) ·
[Saved stage 1](../row1_movie/stage_1.json) · [Saved stage 2](../row1_movie/stage_2.json)

The inspected move-15 support is the literal pure triangle with raw and
normalized corners `6.2 33.2 11.3`. Its sides have lengths $(1,1,1)$.
The first side carries $R_-=2^-$, the second carries $L_+$ and $4^+$, and
the third and the interior are clear. Both closed feet lie off the support.
The next lift requires the material map on these incident named sites.
A common lower placement requires both framed strip sides, both attaching
intervals and the lower saddle circle relative to the carried disk. Any
proposed handle cancellation separately requires replay of the survivors
$U_0,U_1,m(+3),\gamma_\ell(0)$ and the closing 4-handle.

## Reproduction

Python 3.10.0, SnapPy 3.1.1, and Spherogram 2.4.1 on Darwin arm64.

```sh
python -B replay.py | cmp - first.json
python -B replay.py ../row1_move14_faces/word.json \
  --independent ../row1_move14_check/receipt.json | cmp - receipt.json
```
