# The inherited longitude from puncture 2 to puncture 3

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on `31ec30b9b93e`. Execution packet SSR-E03ch
specified `gpt-6.2-sol`/ultra. Exact serving telemetry was unavailable.
The ambient regular level is the oriented smooth three-sphere of the
signed #75 row-1 movie. Directions and intersection signs use the
incoming printed arrows, with disk orientation from its boundary
$I_1$, later $U_2$. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_BIGON_20261130.md)

## The first obstruction

On the normalized move-4 chart, the selected longitude starts at the
midpoint of `6.2→11.0` in the positive-normal lobe. It goes under the
$I_1$ rim at `11.0`, with heights $-1$ and $0$ on the longitude and rim,
respectively. The very next edge, `11.2→18.0`, is exterior. The height-zero
edge of the curtain meets the rim at 11 and then has no counterpart on
the lobe. Seven exterior edges separate the two interior segments.
At `4.3` the longitude returns from the exterior over the opposite rim
at height $+1$ and reaches puncture 3 halfway along `4.1→13.0`, in the
negative-normal lobe. The closing strip at the self-crossing 0 projects
away from the longitude. The rim contacts and the change of lobe suffice
to rule out the specified vertical closure, independently of choices of
exterior heights. [Move-4 signed chart](../row1_move4_face_replay/receipt.json) ·
[Two-lobe construction](../row1_cap2_upper_disk/independent/README.md)

The eight visits are below. The last two columns use the archived interior
height assignments and the admissible exterior realization with heights
$-2$ and $-1$ on underpass and overpass, respectively. In this realization the
exterior part of the formal vertical curtain would be pierced by the
trefoil at 18 and 17. There is no projected self-identification on this
arc. The second visits at same-component crossings 29 and 14 lie on the
complement of the selected arc. The upper saddle has no projected crossing
with the selected arc in this starting chart. [Computed edge sides,
crossings, heights and marked positions](receipt.json)

| Longitude entry | Other material | Longitude height | Other height |
| --- | --- | ---: | ---: |
| `11.0` | $I_1$ | $-1$ | $0$ |
| `18.0` | $m$ | $-2$ | $-1$ |
| `5.3` | $m$ | $-1$ | $-2$ |
| `17.0` | $m$ | $-2$ | $-1$ |
| `29.1` | $I_0$ | $-1$ | $-2$ |
| `14.3` | $I_0$ | $-1$ | $-2$ |
| `8.1` | $m$ | $-1$ | $-2$ |
| `4.3` | $I_1$ | $+1$ | $0$ |

## Marked transport and geometric counts

The replay reconstructs the lobe faces by flooding the face graph with the
$I_1$ sides removed. It computes the seven zeros of the affine height
functions on 35 projected interior edges and checks their signs with
the two lobe normals. It then uses the raw Reidemeister engine and the
archived local cut parameters to carry all 21 names and the four closed
interval endpoints through 132 elementary operations. The final
interstage comparison matches the 436 signed darts and the endpoint
marking table. [Original witness](../row1_cap2_upper_disk/receipt.json) ·
[Raw operation lineage](../row1_lower_foot_access/replay.py) ·
[Signed transfer](../row1_move17_signed/preparation.json)

On the 128-crossing chart the selected directed arc has 36 visits. Its
endpoints are $1/2$ on the raw edge `18.2→5.3` and $1/3$ on
`64.2→36.0`. All visit labels are distinct. The arc has no projected
incidences with the new rails, lower belt or either foot. The core
traverses eight cells by crossing five trefoil edges and two upper saddle
edges. The complement of the selected arc on $U_1$ uses the $U_1$ rail
and both seams. The selected arc has eight projected upper-saddle visits
in the postband chart, none at the open-edge position of puncture 7.
The signed diagram gives their crossing orders but supplies no
height-zero comparison with the transported disk. The original trial
already fails before transport. [Both terminal routes and cross-check
against the raw surgery](receipt.json) · [Thin strip and access extension](../../../notes/codex/SSR_B03_LOWER_STRIP_DISK_20261130.md)

| Seam | Closed printed interval, center | Low and high junctions |
| --- | --- | --- |
| Foot 1 on `27.1→19.0` | $[5/12,7/12]$, $1/2$ | `27.1→124.3` on $U_0$, `19.0→123.3` on $U_1$ |
| Foot 2 on `36.2→70.3` | $[7/18,1/2]$, $4/9$ | `36.2→137.2` on $U_1$, `70.3→137.1` on $U_0$ |

Both centers are inverse-seam points at seam parameter $1/2$.
$L_-$ is the high endpoint of foot 2 and the indicated $U_0$
junction. $R_-$ still coincides with puncture $2^-$ and $P_-$
with $5^-$. The other named sites retain their transported edge
parameters. The point audit compares all 21 sites with the surgery
archive and the chart audit removes the new spectator crossings and
restores both old foot edges. The positive geometric half-twist
exchanges the rails at the far foot, with the $U_0$ rail going from
foot 1 low to foot 2 high. The $U_1$ rail connects the other two
junctions. [Surgery, inverse and belt](../row1_lower_strip/README.md) ·
[Diagrammatic band convention, Dunfield–Gong §2.2](https://arxiv.org/pdf/2512.21825v1#page=16)

For the same disk, the postband counts on $(U_0,U_1,m,\gamma_u,\gamma_\ell)$
are $(2,2,2,1,0)$, with signed sums $(0,0,0,-1,0)$. In printed order,
$U_0$ carries $(4^+,1^-)$, $U_1$ carries $(2^-,3^+)$, the trefoil
carries $(5^-,6^+)$, and the upper saddle carries $7^-$.
The geometric zero contributions from both rails and the lower
saddle use the archived common ambient extension with two complete
clear foot collars and a high slab. The signed diagram on its own
permits other off-link choices. The lower belt's own transverse disk
and parallel copy supply its zero framing. [Independent access
replay](../row1_lower_access_check/) · [Belt station comparison](../row1_lower_strip_check/) ·
[Saddle framing, Nash–Stipsicz, proof of Lemma 2.1](https://arxiv.org/pdf/1103.5571#page=3)

The inventory is one 0-handle, three dotted 1-handles, the framed
attaching curves $m(+3),\gamma_u(0),\gamma_\ell(0)$, zero 3-handles
and the closing 4-handle. The inherited reference includes both
positive half-twisted bands, seventeen interstage moves and the cap
closures $U_1,U_2,U_0$ at saved steps 5, 8 and 9. The signed gluing's
original ordinary-precision exterior qualification applies. The
result is limited to the prescribed vertical curtain, the retained
same-disk construction and the stated terminal comparison.
[Signed #75 collar](../row1_75/README.md) · [Receipt](receipt.json)

## Reproduction

The script uses Python 3.10 or later with its standard library.
Input hashes are recorded in the receipt.

```sh
python3 -B replay.py | cmp - receipt.json
```
