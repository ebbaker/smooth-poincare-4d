# SSR-E03c · carried top strand and literal row-1 joint projection

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on baseline `3d3099cedac4`. The fixed execution
packet was dispatched to `gpt-6.2-sol` at ultra effort. The serving
backend was not independently verified. This is an oriented smooth
framed-link isotopy on the one frozen #75 input and a direct replay of
the next two pure moves on its result. [Frozen request, revision 1](../../../../research-progress/handoffs/REQUEST_SSR_E03_MARKED_COLLAR_20261130.md)
· [Full move receipt and endpoint PD](receipt.json)

## Bounded lift of the blocked triangle

Start with the original 31-crossing joint PD and replay the eight saved
whole-link Reidemeister III moves. The checker forms every face by
pairing darts at the same PD edge label and alternating one positive
slot rotation with that edge pairing. Each saved move has its required
face, and the eight moves reach exactly the recorded signed endpoint.
At the blocked
pure triangle the whole link has precisely the following two inner
faces, glued along the core edge $(23,0)$–$(2,3)$.

| Region | Clockwise face darts |
| --- | --- |
| Pentagon | $(26,0),(0,3),(2,2),(23,0),(3,2)$ |
| Bigon | $(23,3),(2,3)$ |

Here a face dart $(i,p)$ abuts slots $p$ and $p+1$ at crossing $i$,
with arithmetic modulo 4. The bigon accounts for the region between
the bottom pure side and the interior core edge. These two entire faces
fill the pure triangle, so the triangle contains one core cap and no
undetected crossings. The bottom seed side joins $(3,2)$ to $(0,0)$ and
runs over core at 23 and under core at 2. The middle side joins
$(3,3)$ to $(26,0)$. The top side joins $(26,1)$ to $(0,3)$, with an
odd, overpassing slot at each end. In the local disk the core is directed
from exterior dart $(27,1)$ to exterior dart $(24,0)$ through 2 and 23.
The disk has six seed ends and two core ends. [Original joint PD](../row1_75/joint_pd.json)
· [Frozen near path and signed framing data](../row1_75/replay.json)

Use a mixed Reidemeister II insertion inside the pentagon between its
top seed edge and its internal core edge. The top edge crosses above
the core at both new crossings. One mixed RIII at each of the existing
bottom crossings lets the top side sweep across that side while carrying
both mixed heights. The pure triangle is now an empty face of the
whole diagram and admits its RIII. The boundary-fixed condition here
comes from the supporting whole-link faces and is checked again by
the eight perimeter darts and all four directed boundary pairings.
The two new crossings remain in the final joint drawing, where they
record the top side's passage across this cap.

| Move | Ordered site |
| --- | --- |
| Mixed RII insertion, new labels 31 and 32 | Over edge with head $(0,3)$, under edge with head $(23,0)$ in the pentagon |
| Mixed RIII at bottom crossing 2 | $(2,0),(31,2),(0,1)$ |
| Mixed RIII at bottom crossing 23 | $(23,3),(32,2),(0,3)$ |
| First required pure RIII | $(3,0),(26,2),(0,1)$ |
| Next required pure RIII | $(0,2),(25,0),(3,3)$ |
| Final pure RI deletion | The whole-link monogon $(3,1)$, removing crossing 3 |

The first and second pure RIII faces in this table match the next two
pure seed moves already selected in the collar path. Spherogram's
rebuild can rotate slots at a crossing by two. The actual ordered
darts in the current diagram are the ones above. Every new triangular
face is an orbit of length three on three distinct vertices, with
over/under parities admitting a three-level ordering. The original
crossing signs remain fixed until the last RI, and 31 and 32 have
signs $-1$ and $+1$ respectively. No searches or extra moves enter
this certificate.

## Endpoint

The endpoint has 32 crossings in the joint diagram. Forgetting the core
gives a 13-crossing projection with a unique planar map to the literal
row-1 seed. The map respects each crossing's over/under slots and both
local strand orientations, with zero slot rotation at every crossing.
The planar map extends over the faces of the connected seed projection,
so it carries the entire marked joint drawing onto the literal seed
chart. The map, ordered full endpoint PD, and local boundary data are
in the receipt.

The linking number stays $+1$, and the core retains its three positive
self-crossings and self-writhe $+3$. The moves realize an ambient isotopy
of the framed link carrying the original $+3$ Seifert framing on the
core. The seed coefficient is always measured from its Seifert longitude,
including after the seed RI. This supplies the whole-link placement on
the literal upper diagram of the [two-stage ribbon disk](../row1_movie/README.md).
The next geometric step is carrying that attachment through the disk
carving to the three dotted handles and two saddle attachments.
[Original signed filling identification](../row1_75/README.md)

## Replay

The independent face and boundary checks use raw PD adjacency; Spherogram
2.4.1 performs the local move rewrites. The run on Python 3.10.0, Darwin
arm64, completed in under one second. The receipt stores SHA-256 for
the initial joint PD, saved near-path receipt and literal seed archive.
It preserves all fourteen intermediate move outputs. In this directory,
the following regenerates the receipt byte for byte.

~~~sh
python -B check.py | cmp - receipt.json
~~~

