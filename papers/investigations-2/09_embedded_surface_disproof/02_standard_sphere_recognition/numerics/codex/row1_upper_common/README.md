# SSR-E03l · upper saddle through the first three interstage moves

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on checkout `2369602547e4`. The packet requested
GPT-6.2-Sol/ultra. Actual serving model and effort were unavailable. The
[receipt](receipt.json) gives input hashes, legal supports, full signed
diagrams, arrow transports and exact chart comparisons.
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_UPPER_MARK_20261130.md)

The 47-crossing endpoint carries four components through the specified
third interstage move. The ordered slots are the two first-saddle seed
descendants, the `+3` trefoil and the zero-framed upper saddle circle.
The last component retains the two disk intersections of signs `+1,-1`
with the two seed descendants, and its linking number with the trefoil
is zero. All four arrows carry with multiplier `+1`.

## Insert the upper circle and clear move 2

The local transverse disk at the joint twist `38` meets the two near
sections beginning at `(38,1)` and `(38,2)`. Their old far ends are
`(35,2)` and `(32,0)`. The exact section adds crossings
`39,40,41,42` of signs `+,+,-,-`. The circle passes under once and
over once on each seed component, has no self crossings, and inherits
the zero coefficient from the section disk. Contracting only its
crossings recovers the signed 39-crossing joint chart. The initial first
move is the saved RIII at `[(24,2),(25,0),(38,3)]`.
[Section construction](../row1_belts/replay.py) · [Joint source](../row1_joint_band/receipt.json)

The second move's face becomes
`[(24,2),(32,3),(42,2),(41,0)]` with the new circle present. A
bounded search tested 29 states and found the following repair.

1. Insert a mixed RII in `[(24,1),(41,1),(39,0),(25,1)]` at
   ordered ports `[(24,1),(39,0)]`, with new crossings `43,44`.
2. Perform a mixed RIII at `[(41,1),(43,0),(24,1)]`.
3. Perform a mixed RIII at `[(42,3),(24,2),(43,3)]`.
4. Delete the now literal saved bigon `[(24,2),(32,3)]`.

The repair uses a common face and adjacent faces of the subdivided
bigon, tests both inverse height choices, and preserves the signed chart
when the upper circle is forgotten. The final deletion leaves a
43-crossing marked chart. Contracting the upper circle gives the exact
saved 37-crossing diagram with the same old labels and arrows. The
repair admitted 49 states within the frozen caps of 2,500 tested states,
75 seconds, one inverse RII, four mixed RIII and two mixed RII deletions.

## Glue the third move with the upper circle present

Every old internal edge and the five bounded faces of the overpass
patch match literally in the four-component source. This lets the disk
use those faces and cut the incident edges before any upper-circle
subdivision. The 12 ports preserve their order and signed component
entries. All old chart shifts are zero. Eleven ports attach immediately
to their saved exterior darts. At the H-minus port, the old exterior
dart `(38,2)` is reached through the upper-circle subdivisions
`(42,2),(41,3)`, listed outward from the support. The new patch
attaches at the near dart `(42,2)` and carries both subdivisions in the
exterior. Its four added labels `39,40,41,42` are renamed
`45,46,47,48` to fit the marked chart. The exterior rotation system,
arrows, linking numbers and individual self writhes pass the gluing
checks. Forgetting only the upper circle reproduces the checked move-3
endpoint with these four renamings.
[Overpass chart](../row1_move3_isotopy/receipt.json)

From this directory, run `python -B replay.py | cmp - receipt.json` with
SnapPy 3.1.1 and Spherogram 2.4.1 on Python 3.10.0. In the receipt,
`move3.endpoint` is the full four-component endpoint and `move3.ports`
lists the actual substitutions. The packet reaches the end of move 3.
