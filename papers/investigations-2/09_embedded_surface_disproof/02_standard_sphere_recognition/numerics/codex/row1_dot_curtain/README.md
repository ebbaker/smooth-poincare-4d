# SSR-E03cg · Vertical curtain on the inherited arc of $U_1$

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex on checkout `31ec30b9b93e`. The bounded request specifies
gpt-6.2-sol/ultra. Exact serving telemetry is unavailable. The comparison
uses the smooth oriented regular three-sphere of the signed row-1 #75
gluing, the inherited printed arrows, and the orientation of the carried
disk with boundary $I_1$, subsequently $U_2$. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_BIGON_20261130.md)

**The vertical curtain first fails at normalized crossing 11.** Starting
at puncture 2, the projection runs inside the positive-normal lobe up
to `11.0`, where the longitude passes under the cap boundary at
`11.1`. The zero-height endpoint of that vertical fiber lies on the
cap boundary. The next open edge `11.2→18.0` lies outside both projected
lobes, so the required zero-height closing trace leaves the disk there.
It re-enters at `4.3`, over cap boundary `4.0`, on the negative-normal
lobe. The joining strip at crossing 0 can be supported in a ball whose
projection misses the tested longitude. [Fixed disk and height construction](../../../notes/codex/SSR_E03_UPPER_SADDLE_CAP2_20261130.md)

## Move-4 interval

With fractions measured from the first dart of each edge, puncture
$2^-$ lies at $1/2$ on `6.2→11.0` and puncture $3^+$ at $1/2$
on `4.1→13.0`. Both edge heights decrease linearly from $+1$ to
$-1$. The disk normals at the two hits are $+1$ and $-1$,
respectively. From puncture 2 the curtain approaches the first boundary
from below. The final fragment enters the other lobe from above. Each
open fragment over a lobe has injective projection and no intervening
strand. The original oriented smoothing has 18 faces in the
positive-normal lobe and 7 in the negative-normal lobe. The seven
open inter-crossing edges between 11 and 4 all project into the exterior.
[Exact edge and passage data](receipt.json)

| Trial entry in order | Trial passage | Other entry | Crossing sign |
| --- | --- | --- | --- |
| `11.0` | Under | `11.1` on $I_1$ | $-$ |
| `18.0` | Under | `18.1` on $m$ | $-$ |
| `5.3` | Over | `5.0` on $m$ | $+$ |
| `17.0` | Under | `17.3` on $m$ | $+$ |
| `29.1` | Over | `29.0` on $I_0$ | $-$ |
| `14.3` | Over | `14.0` on $I_0$ | $+$ |
| `8.1` | Over | `8.0` on $m$ | $-$ |
| `4.3` | Over | `4.0` on $I_1$ | $+$ |

Each crossing label occurs once on the trial, so its projected trace
has no self-identification. The other branches at 29 and 14 belong to
the remaining material of $I_0$. The middle six visits occur outside
the lobes. The upper-saddle puncture $7^-$ is at $1/2$
on `42.3→41.0`, in the positive-normal lobe on a decreasing height edge.
There is no upper-saddle projection crossing anywhere on the original
trial. [Signed input](../row1_move4_face_replay/receipt.json) · [Disk witness](../row1_cap2_upper_disk/receipt.json)

## Limits of the comparison after the band

In the raw 128-crossing chart the same material interval on $U_1$
starts at `18.2→5.3` at $1/2$, coincident with $R_-$, and ends
at `64.2→36.0` at $1/3$. Its 36 ordered visits involve $m$ 26
times, $\gamma_u$ 8 times, and $U_0$ twice. The $U_0$ visits are
`6.0` under with sign $+$ and `29.1` over with sign $-$.
The upper-saddle visits are `103.1` over $-$, `106.2` under
$-$, `105.2` under $+$, `104.3` over $+$, `98.2` under
$+$, `97.2` under $-$, `68.1` over $-$, and `67.3` over
$+$. There are no projected visits with $U_2$, either rail, or
the lower belt, and no repeated crossing label on this interval.
These are diagram incidences. The inherited closure at height zero
already fails on the original disk. The 128-crossing projection
supplies no height comparison to the interior of the carried disk.
The other material arc follows the $U_1$ rail from foot 2 back to
foot 1 in the printed direction and is a separate test.
[Ordered raw visits](receipt.json) · [Framed surgery](../row1_lower_strip/)

The open endpoint fragments of the original curtain carry by the
ambient transport relative to the old link. The constructed lower
strip, its rails and belt use the cleared feet and high slab. At each
puncture the carried comparison can be restricted to a small
neighborhood disjoint from the new material because the puncture
lies off the seams and the exhibited strip and belt miss the carried
disk. This gives local endpoint comparisons. Extension to a full
postband closing arc with clear interior remains unverified.
[Ambient extension and disk counts](../../../notes/codex/SSR_B03_LOWER_STRIP_DISK_20261130.md) · [Strip access replay](../row1_lower_access/)

The exhibited disk still has unsigned counts $(2,2,2,1,0)$ and
signed counts $(0,0,0,-1,0)$ against
$(U_0,U_1,m,\gamma_u,\gamma_\ell)$. The upper-saddle puncture
keeps its original edge, parameter and printed sign. The full
signed data include 21 named sites, both complete seam records and both
seam centers. $L_-$ is the high-coordinate foot-2 junction on $U_0$.
The handle inventory is $(1,3,3,0,1)$, with framed curves $m(+3)$,
$\gamma_u(0)$, $\gamma_\ell(0)$, and the closing 4-handle.
The failure is confined to the prescribed material arc and its vertical
curtain in the original lobe chart. Existence of another relative
bigon or a cancellation remains open. [Postband disk and seam data](receipt.json)

## Reproduction

Run `python3 -B replay.py | cmp - receipt.json` from this directory.
The standard-library script checks the frozen hashes, reuses the
earlier signed diagram parsers and lobe face reconstruction, and reads
both puncture intervals directly from the signed cycles. It uses the
existing lower-strip placement for the geometric disk counts.
