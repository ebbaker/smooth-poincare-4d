# The positive Hopf pair on the two cut faces

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on input `6945e9e9c890`. Bounded execution
SSR-E03cs specified `gpt-6.2-sol`/ultra. Exact serving telemetry was
unavailable. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_PIERCED_20261201.md) ·
[Normalized chart](../row1_move4_face_replay/receipt.json) ·
[Signed receipt](receipt.json)

In the smooth oriented regular $S^3$ of the nested corner-13 B lineage,
the negative-face closure $A$ of $2^-\to3^+$ and positive-face
closure $B$ of $6^+\to5^-$ form a **positive Hopf link** after
forgetting the opposite material arcs and other spectators. In this pair
$A$ is a positive meridian of $B$. An ambient spanning disk for $A$
has a single positive piercing on the retained material arc of $B$.
The scope is the ambient two-component comparison.

## Collars and signs

Work in the normalized move-4 projection, where the two-lobe disk $D$
has a half-twisted join at crossing $0$. Orient $D$ by the printed
cap $I_1$. The four chosen puncture edges have height change
$+1\to-1$, with normal $+1$ at 2 and 5 and normal $-1$ at 3 and 6.
Truncate the two arcs at a sufficiently thin product neighborhood of
$D$. The oriented material interval $2\to3$ has both new endpoints
on the negative face. The interval $6\to5$ has both on the positive
face. The open intervals have no other hits on $D$.

Use the printed cap route $4\to11$ for the negative connector and
$46\to3$ for the positive connector, with the four spokes along their
puncture edges. On the shared cap edge $46.3\to11.1$ the negative
collar is narrower. Place thin collars inside their lobes and round
the junctions at the rim. At 11 the negative material exits the
positive-normal lobe. In local coordinates with slots 0 and 1 incoming
from east and north, its material passes westward below both collars.
The negative connector coming south from 46 turns east just north of
that material. It crosses the wider positive collar first in the travel
order of the positive connector. This spoke crossing $11s$ is positive,
whereas the material crossing $11$ is negative. Both negative-loop
branches are below the positive connector. The negative connector
ends at its elbow and has no self-crossing there. At 46 the positive
connector joins its collar before reaching the narrower negative collar.
At 4 the negative spoke bends into the outgoing collar on the inward
side of the rim. At 3 the positive incoming collar bends into its
spoke on the inward side. These two elbows have no self-crossings.
Small regular crossing neighborhoods are disjoint, and the other loop
has no branch at 4 or 3.

At 0 the two collars follow distinct rim strands, with $A$ above $B$
across the negative crossing of the twisted join. The height gap there
is strict, so the face offsets may be taken smaller than this gap. At 45
the trefoil passes below the negative collar. At $2,22,34,48$ the
positive collar crosses its own material branch with the same heights
as in the signed chart. At 21 the positive material has a self-crossing.
The complete crossing count after the four elbow choices is below.
All signs use the printed directions along material and cap.

| Crossing | Strands | Over strand | Sign |
| --- | --- | --- | --- |
| 0 | Both collars | $A$ | $-$ |
| 2 | $B$ material and collar | Material | $-$ |
| 5 | Both material arcs | $A$ | $+$ |
| 11 | $A$ material and $B$ collar | $B$ | $-$ |
| $11s$ | $A$ spoke and $B$ collar | $B$ | $+$ |
| 17 | Both material arcs | $B$ | $+$ |
| 21 | $B$ material twice | $21.3$ | $+$ |
| 22 | $B$ material and collar | Collar | $-$ |
| 34 | $B$ material and collar | Collar | $+$ |
| 45 | $A$ collar and $B$ material | $A$ | $+$ |
| 48 | $B$ material and collar | Collar | $-$ |

The six mixed signs sum to $+2$. The underlying closed words, including
the position of the extra $11s$ on each component, and the normalized
PD are in the receipt. [Inherited linking calculation](../row1_dot_cut_check/) ·
[Two-lobe disk and height witness](../row1_cap2_upper_disk/)

## Exact simplification and a piercing

Normalize each underpass to enter slot 0, with the overpass entering slot
1 for a negative sign and slot 3 for a positive sign. The replayer
reconstructs the oriented sphere rotation system at every step. The
monogons and bigons in the table are face boundaries, with each bigon
side staying over at both ends or under at both ends.

| Move | Face darts | Crossings after |
| --- | --- | --- |
| RII | $11.0,11s.1$ | 9 |
| RII | $34.1,48.0$ | 7 |
| RI | $2.3$ | 6 |
| RI | $22.1$ | 5 |
| RII | $0.3,45.2$ | 3 |
| RI | $21.2$ | 2 |

The terminal projections are Jordan circles with two mixed crossings,
5 and 17. Both signs are positive, and each component has one overpass
and one underpass. Put $A$ at height zero and choose the Jordan disk
on the side containing the directed $B$ interval from crossing 5 to
crossing 17. On that projection interval $B$ runs from below $A$
to above it. Choose the height to change sign once there, keeping
the crossing heights. This gives a single transverse piercing, of
sign $+$ by the oriented linking. Inverting the six ambient diagram
moves carries the disk back to the reconstructed pair. The piercing
stays on the directed $B$ material interval between the retained
crossings 5 and 17.

## The requested return and full-link scope

The reverse-collar return with the track $Y^2X^{-1}Y^{-1}X$ gives a
simple arc on the negative face after truncation. In this reduced pair
the interior of that face has no other endpoints. Two simple returns in
the disk face joining the same two endpoints are isotopic fixing those
endpoints. The face isotopy extends in a collar avoiding $B$, which
only reaches the positive face. It can fix the two short normal end
segments of $A$. Thus the forward-collar computation gives the same
positive Hopf type for the requested return **in the reduced pair**.

The disk obtained by the diagram replay is an ambient disk. Whether its
interior can be made disjoint from the carried disk and the additional
cut-side arcs remains open here. The retained old arcs and their two
faces transport by the common ambient movie. The lower band preserves
these arcs and the physical disk. The source endpoint still carries the
21 material names, both closed seams, two positive half-twisted bands,
17 saved moves, three caps, $m(+3)$, the two zero-framed saddles and
the closing four-handle. The six diagram moves act on the extracted pair.
[Point-push construction](../row1_dot_push_check/) ·
[Strip and marked inverse](../row1_lower_strip/)

Run `python3 -B replay.py | cmp - receipt.json` in this directory.
The standard-library replayer checks input hashes, source intervals,
mixed signs, normalized faces, every deletion and the marked inventory.
The collar and spoke placements used by that discrete replay are
specified above.
