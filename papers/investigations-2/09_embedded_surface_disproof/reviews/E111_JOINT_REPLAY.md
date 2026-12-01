# E111 · Independent replay of the joint five-component disk

1 December 2026. Prepared for Edward B. Baker III with OpenAI Codex on
baseline `726be8d`. Actual serving model and effort were unavailable.
Work in the oriented smooth regular three-sphere of signed #75 using the
printed arrows of the 128-crossing row-1 nested corner-13 B chart. The
signed exterior identification carries its inherited ordinary-precision
qualification. The fixed inputs are the [raw chart](../02_standard_sphere_recognition/numerics/codex/row1_lower_strip/receipt.json)
with SHA-256 prefix `ae12a8c785b4bf6c`, [E106 witness](../numerics/e106_joint_redraw/witness.json)
with prefix `3c2d0d06de419a29` and [return](../numerics/e106_joint_redraw/receipt.json)
with prefix `d1f77e5a8d30c076`.

The actual $R$ bounds a smooth disk clearing $U_1,\gamma_\ell$ and
meeting $m$ four times and $\gamma_u$ once negatively when $U_0$
is deleted. The original $U_1$-cover basing forces the trefoil
distribution $1,2,1$ on $m_{-1},m_0,m_1$ and the upper hit
on $(\gamma_u)_0$. Restoring $U_0$ subdivides the first move's
support, so the saved movie establishes the disk on the five-component
deletion. Full-chart clearance, both complete seam supports and the
old-dot intersection count require a different argument.

## Replay and ambient inverse

The [independent reader](../numerics/e111_joint_replay.py) uses only
the standard library and the three pinned inputs. It checks each
raw opposite-slot traversal against the PD edge numbers, erases
exactly the labels with a deleted $U_0$ branch, then reconstructs the
edge involution from consecutive retained visits. There are 83
crossings after deletion. The 28 signed moves give 14 decreasing II
moves, two III moves and 12 detours. Each chart is a connected
genus-zero rotation system with the printed arrows and the retained
component labels. The [numerical return](../numerics/e111_joint_replay.json)
has the full crossing count trajectory and, for each introduced
crossing, its moving component, height relative to the fixed strand,
fixed component and crossing sign.

Each II support is an empty face with two distinct vertices of opposite
sign. The same edge is over at both ends, with side parity sums $0,2$.
Each III support is an empty three-corner face whose three sides have
parity sums $0,1,2$, so its strands have strict bottom, middle and top
order. The reader reverses the two adjacent visits on each side of the
support and checks that the recorded inverse is again a face with
these ranks and restores the parent cycles.

Each detour starts with a consecutive interval all of whose visits have
one parity and distinct crossing labels. Its projected moving arc
therefore has no self-crossing. Erase the interval and place short
terminal collars at the two ends. The given gates follow a path in the
face dual from the initial collar to the terminal collar. Each face on
the path occurs once and each gate is an interior point of a fixed edge.
Choose an embedded arc inside each visited face to join its two gates,
or to join the collar to its gate at the ends. These arcs give a simple
replacement projection crossing exactly the named gates in order.
The reader checks the left-to-right traversal of each oriented gate
against the two new incoming slots and recomputes every sign. This
applies also when the gate crosses a stationary portion of the same
component, as at 149 and 159.

For a detour over the fixed graph, first choose short terminal collars
with disjoint projected neighborhoods and straighten their inner
ends to vertical posts. Raise the moving interior into a slab above
the fixed graph. At each old projected crossing it stays above the
other strand, so the elevation of the arc preserves disjointness. A
planar isotopy between the two simple arcs holds the two projected
ends fixed in the raised slab. It lifts to an isotopy of the moving
strand joining the fixed terminal collars. Lower the new arc with the
prescribed overpasses. For an under-detour use a lower slab and reverse
the height inequalities. Smooth the joins in the terminal collars.
Isotopy extension gives an ambient isotopy relative to the stationary
link away from the moving interval. Running these steps backwards
recovers the saved old arc. Deleting the new interval from each child
produces the identical open signed chart with the same endpoint darts,
which checks the attaching ends for this inverse. The supports are
certified in the five-component deletion.

The first II face uses darts `41.1` and `61.0`. In the full original
chart they belong to the different faces
`(38.1,39.0,41.1)` and `(38.0,61.0,39.1)` respectively.
The separating projected edge is on $U_0$, whose raw incoming
visits are `39.3` then `38.1`. Thus the literal first II
support fails once the old dot is restored.

## The endpoint disk and original lift marking

The 25-crossing endpoint has an embedded projected rim. Cutting the
projection sphere along it gives nine right faces and eighteen left
faces. Place projection infinity on the left. Set the rim at height
zero and use the 16 stated nonzero heights on all spectator visits
bounding right-side edges. At a rim crossing the parity of the
spectator visit decides its sign of height. At each interior crossing
the over strand has greater height than the under strand. The reader
checks these inequalities and checks that every right-side edge has
its two heights. The table names each physical edge by its departure
dart and arrival dart. The height at the departure end is attached
to the visit at the opposite slot of that crossing. Choose compatible levels at the outside
crossings, interpolate monotonically between the assigned endpoint
levels on each arc and smooth in small neighborhoods. Right-side
edges with opposite level signs each give one transverse intersection
with the flat disk, and all other right-side edges miss it. The
disk normal points down because its boundary orientation puts the
domain on the right. Transport the disk back by inverse ambient
isotopy to the original five-component chart.

| Component | Directed endpoint edge | Intersection | Original lift |
| --- | --- | --- | --- |
| $m$ | `155.3 → 60.2` | $+1$ | $m_1$ |
| $m$ | `157.1 → 158.2` | $+1$ | $m_0$ |
| $m$ | `22.2 → 2.1` | $-1$ | $m_{-1}$ |
| $m$ | `161.2 → 155.1` | $-1$ | $m_0$ |
| $\gamma_u$ | `62.2 → 42.1` | $-1$ | $(\gamma_u)_0$ |

The $U_1,R$ deletion in the original chart gives two disjoint
projected circles and hence an unlink. Write $a,b$ for its positive
meridians in the indicated order. In the $U_1$-cyclic cover $a$
advances the sheet by one. Replaying the raw chart using high basing
just after undercrossing 2 for $R$, 123 for $m$ and 39 for
$\gamma_u$ gives 30 and 13 spectator underpasses to $U_1,R$,
respectively. Their cyclic reductions are

$$
 b^{-1}a^{-1}b a b a b^{-1}a^{-1},\qquad b^{-1}.
$$

For a spanning disk clearing $U_1$, cutting the unlink exterior
along its trimmed disk leaves the $U_1$ exterior with a ball
removed. The complementary ball comes from thickening the spanning
disk together with its rim tube. This gives an adapted free basis of ordered positive
meridians, by choosing a loop through the cut for the second
generator. Any other such basis differs by a common conjugation.
After normalizing its first element to $a$, the second is
$g b g^{-1}$. Remove any leading $a$ powers and trailing $b$
powers from $g$. If a nonempty word remains, it starts in the
$b$ factor and ends in the $a$ factor. Then each reduced
alternating expression using $a,g b g^{-1}$ and containing the
second element retains an $a$ syllable when rewritten in the
original basis, so it cannot represent $b$. The basis property
forces $g$ to be empty after those two removals.

The four surviving $b^{\pm1}$ letters of the trefoil word exhaust
the four actual trefoil crossings of the disk. The signs and
negatives of the accumulated $a$-levels, in cyclic order, are
$(0,-1),(1,+1),(0,+1),(-1,-1)$ up to a common sheet shift.
The literal linking sums from the based PD read give $-1$ on
$m_{-1}$, $+1$ on $m_1$, and zero elsewhere, fixing the
shift. Here a crossing of $R_j$ by $m_0$ translates to a
crossing of $R_0$ by $m_{-j}$. The two consecutive positive
hits determine the unique cyclic alignment with the directed
endpoint edges. The upper signed linking is $-1$ on
$(\gamma_u)_0$ and zero elsewhere, fixing its sole hit.
These are lift labels of the pulled-back disk with rim on $R_0$
in the original five-component exterior. [E99 comparison](../notes/E99_DIRECT_DISK.md)
