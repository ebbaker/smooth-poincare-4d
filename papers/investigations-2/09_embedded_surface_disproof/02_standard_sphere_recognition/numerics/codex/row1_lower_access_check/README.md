# Independent check of the lower-band access collars

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex. Bounded SSR-E03ce dispatch `gpt-6.2-sol`/ultra.
Exact serving telemetry unavailable. Frozen request baseline `8b71c689c1c9`.
The reader shares the input two-lobe disk and signed move data. It uses
the independent fixed-foot audit to replay the 132 raw operations.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_LOWER_ACCESS_REPLAY_20261130.md) ·
[Receipt](receipt.json)

Both feet of the all-over lower strip admit simultaneous upward access
to a common high slab for one ambient transport of the original disk.
The two rail interiors and the new lower saddle circle can be placed
disjoint from that transported disk. The argument constructs an
extension of the specified marked movie in the smooth oriented
interstage three-sphere. An arbitrary ambient extension can give
different geometric intersections of its disk with vertical rays.

## Signed local checks

The four initial germs are `27.1, 17.1, 17.2, 52.0`, on $(I_0,m,I_0,I_0)$,
respectively. The `27.1` edge lies over the positive-normal lobe with
endpoint heights 2 and 1. The other three have both incident faces
outside the lobes of the original move-4 disk. All four projection
neighborhoods miss the disk's joining strip at 0. Choose the access
points strictly inside the respective edges, with distinct projections.

| Stage and step | Path and crossing information |
| --- | --- |
| 7, op. 2 | `17.2→56.1` along $I_0$ and `17.1→56.2` along $m$. At 56, pass on $m$ under the accessible $I_0$ branch from `56.2` to `56.0`. |
| 13, op. 1 | `56.0→51.3` along $m$ and `52.0→51.2` along $I_0$. At 51, pass on $I_0$ under the accessible $m$ branch from `51.2` to `51.0`. |
| 13, op. 2 | `51.0→70.1` along $I_0$, then over $m$ from `70.1` to `70.3`. |
| 13, op. 17 | `70.3→4.1` along $I_0$, then over $I_1$ from `4.1` to `4.3`, then `4.3→36.2` along $I_0$. |
| 16 preparation, op. 3 | `36.2→70.3` along $I_0$. |

The raw arrow entries and mates verify every line. All longitudes
miss the seven transported punctures. At a crossing used for a
transfer, choose the crossing neighborhood small enough to miss
all nearby punctures, which are strictly inside subedges. In
particular both upper base points in the undercrossing transfers
are off the disk, and their strands differ from the boundary
component $I_1$. The two terminal upward access germs are
`27.1` and `70.3`, on the interiors of the correct foot edges
when approached on their edge side.

The retained germs miss the active crossing labels of every III and
deletion before their next use. Two births need a smaller germ.
At move 13 op. 2 the cuts from the far port `36.2` are $1/2,3/4$,
so keep `51.0` inside the original last quarter. At move 14 op. 3
the selected port at crossing 27 is `27.2`, on a different germ
from `27.1`. Choose the birth arc and its height support away
from `27.1`. These choices are compatible with the signed
material coordinates in the stored maps.

## Relative isotopy through a punctured rectangle

Choose a product projection collar and a high slab beyond the old
link and the initial disk. The finite local Reidemeister supports
and the static transfers can be placed below a common upper part
of the slab. At a puncture-free longitudinal subarc the compact
bottom longitude has a collar disjoint from the disk. At a simple
overcrossing the upward rectangle over that longitude avoids the
lower strand. The old segment together with the bottom longitude
and a high connector gives a path with the prospective new
segment's endpoints. Use arbitrarily thin parallel copies near
old segments and above the bottom longitude. This path is clear of
the disk. Sweeping through the rectangle gives an embedded arc
isotopy to a straight new segment relative to its endpoints and to
the link. Near the lower endpoint the paths can agree along a short
initial segment. The ambient extension fixing the link carries
the original disk to one disjoint from the new segment.

For a simple undercrossing take the rectangle over the lower
longitude and raise its bottom slightly off the lower strand
except at the intended fixed endpoint. The upper strand punctures
it once. Place the slit from this puncture to the high face along
the upper strand's accessible stem. Its exact crossing-point
access follows from the unpunctured rectangle on the upper branch
from the nearby verified stem. At the crossing the upper point
lies off the disk, so a small meridian can be taken in a ball
disjoint from it. Cut out a disk at the puncture and a narrow open
channel along the slit. The altered boundary replaces a short
high segment by two distinct parallel copies along the channel
and the connecting meridian. With corners rounded it gives
an embedded path avoiding the disk, made of that detour, the old
lower access and the puncture-free longitudinal push-off.
The remaining rectangle is a disk free of the link in its interior.
Moving between its two boundary arcs gives an embedded arc isotopy,
fixed near its endpoints. The channel includes the upper stem
itself and has room for its two push-offs. Unused retained stems
have distinct projections away from this thin longitude and the
local crossing ball. The top connecting arcs can avoid them in
the high slab. Therefore the relative ambient extension can be
supported away from unused retained stems. It fixes the full old
link, including every marked point and both complete foot intervals.
This justifies both undercrossing uses with the signed component
assignments in the table.

For the terminal intervals, the upward rectangle over the
remaining longitude on each open edge misses every other projected
strand. Its bottom has a compact disk-free collar. A single clear
vertical segment is enough for the whole prescribed interval.
In a thin product neighborhood of the rectangle, compress the
longitudinal interval at positive heights into a short interval near
the clear segment, interpolating to the identity in the bottom
collar. Compactness gives a common width above the bottom collar.
Take the inverse ambient isotopy to clear the entire upward
rectangle for the disk. The deformation fixes the link, and the
two edge neighborhoods can be chosen disjoint. Short upper
collars of the strip on the specified face sides can consequently
be kept disjoint from this same disk. Within the high slab connect
the two collars by parallel rails on the frozen route, placing
the positive half-twist in the last cell. A sufficiently small
transverse ellipse at the specified untwisted section lies in that
slab and within its open cell. Its boundary has zero intersections
with the disk. These clearance arguments give no independent
identification of either daughter with a cap slot. That signed
assignment belongs to the band-surgery replay.

## Reproduction

Run `python3 -B replay.py | cmp - receipt.json` from this directory.
The reader uses Python 3.10 and the standard library.
