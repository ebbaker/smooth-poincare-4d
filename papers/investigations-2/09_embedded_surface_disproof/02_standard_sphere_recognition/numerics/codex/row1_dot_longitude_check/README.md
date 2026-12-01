# Independent check of the two collar loops in the trefoil exterior

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex on `31ec30b9b93e`. Exact serving telemetry unavailable.
SSR-E03ck uses the oriented smooth regular three-sphere of signed #75,
the 53-crossing normalized move-4 chart and its common transported
128-crossing image. The circles use the printed material direction from
$2^-$ to $3^+$ and the two specified disk-collar returns from 3 to 2.
[Frozen circles](../../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_COLLARS_20261130.md) ·
[Frozen calculation](../../../../research-progress/handoffs/REQUEST_SSR_E03_DOT_LONGITUDES_20261130.md) ·
[Exact replay](receipt.json)

## Circle comparison

At move 4, the spoke from puncture 2 follows the end of
`6.2→11.0` in the positive-normal lobe. The spoke from puncture 3
follows the start of `4.1→13.0` in the negative-normal lobe. The punctures
are at the midpoints. Each projected half-edge, together with a small
crossing ball at its cap end, is disjoint from the projections of both
spectators. The spoke and its adjacent trial fragment can therefore
slide to the short height connection between the trial and $I_1$ at
each end, within their complement. The cap $I_1$ lies a positive distance
from both spectators. A sufficiently thin collar and the short
roundings can move to the actual subarcs of $I_1$ in that complement,
including the parts of the collar crossing the narrow joining strip.
This compares the two prescribed loops, up to free homotopy, to their
trial entries through $11,18,5,17,29,14,8,4$ followed by the respective
cap arcs from 4 back to 11. [Lobes and punctures](../row1_cap2_upper_disk/independent/) ·
[Normalized signed chart](../row1_move4_face_replay/receipt.json)

## Signed products

Write $a_j$ for the meridian of the oriented trefoil arc beginning just
after its self-undercrossing at $j$. Deleting the other strands leaves
the three positive crossings at $10,16,21$. The triples
(incoming under arc, over arc, outgoing under arc) at those crossings
are $(16,21,10)$, $(21,10,16)$ and $(10,16,21)$ respectively. Send
$a_{21}$ to $(12)$, $a_{10}$ to $(23)$ and $a_{16}$ to $(13)$.
The replay verifies that the over image conjugates the incoming image
to the outgoing image at all three crossings. In the Wirtinger
construction the presentation arcs are based from above the projection.
Sliding a loop toward that level adds a meridian letter at each pass
under a trefoil arc. Passes over the trefoil and above the empty
projection add no letter. The displayed words use the sign of the
directed mixed crossing. Reversing the meridian convention gives the
same reflection factors since every image is an involution.

| Return along $I_1$ | Ordered trefoil underpasses | Trefoil word | Product | Linking with $(m,\gamma_u)$ |
| --- | --- | --- | --- | --- |
| Printed arrow | $18,17$ | $a_{21}^{-1}a_{10}$ | $(123)$ | $(0,-1)$ |
| Reverse arrow | $18,17,20,2$ | $a_{21}^{-1}a_{10}a_{16}^{-1}a_{21}$ | $(132)$ | $(0,0)$ |

Products compose functions right to left. The signed mixed sum is
twice the signed underpass sum for each spectator in each loop, with
crossing signs reversed on the reversed cap arc. The forward return
has negative upper-saddle crossings at 41 and 42. The reverse return
has cancelling signs at 43 and 44. [Ordered crossings, signed sums and products](receipt.json)

## Obstruction for the fixed boundaries

Both products are nonidentity, so neither loop bounds a disk in the
trefoil exterior. Since the ordinary trefoil linking numbers vanish,
every transverse spanning disk for either loop has at least two
trefoil intersections. The forward return additionally requires at
least one upper-saddle intersection by linking. The lower bounds apply
to any embedded bigon with exactly the specified boundary. The fixed
ambient transport carries the loops and the framed trefoil together,
and the marked endpoints lie on the surviving old subarc of $U_1$.
These obstructions therefore apply to each of their transported
images. Spanning disks with piercings, different collar windings,
the separate complementary material arc, and geometric cancellation
remain outside this calculation. [Marked postband endpoint](../row1_lower_strip/) ·
[Common ambient transport](../../../notes/codex/SSR_B03_LOWER_STRIP_DISK_20261130.md)

## Reproduction

From this directory run `python3 -B replay.py | cmp - receipt.json`.
The standard-library checker rebuilds the two cyclic returns, the
trefoil presentation arcs and the permutation products from the pinned
chart and disk records. It does not read the producer's collar result.
