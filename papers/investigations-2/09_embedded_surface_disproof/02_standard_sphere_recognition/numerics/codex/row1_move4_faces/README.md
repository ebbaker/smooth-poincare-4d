# SSR-E03o · fourth interstage move with the upper saddle marked

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on checkout `797cedb6ec4a`. The packet requested
GPT-6.2-Sol/ultra. Actual serving model and effort were unavailable. The
[receipt](receipt.json) contains the ordered supports, input hashes and
full signed endpoint. [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE4_20261130.md)

Eight mixed RIII moves and three inverse mixed RII pairs uncover the
literal triangle `[(36,1),(14,0),(29,1)]`. Its pure RIII gives a
53-crossing endpoint. The 11 preparatory moves recover the same signed
pure diagram on forgetting the trefoil and upper circle. The final move
gives the signed stage-1 move-4 chart with zero dart rotations at all
16 retained crossings and the original component orientations.

The side lengths begin at `3,3,5`. The two initial mixed moves at the
corners of `29` and `14` reduce these lengths to `2,2,3`.
The first insertion and the next three mixed moves clear the first side
and leave `1,2,2`. The remaining two insertions and three mixed moves
clear the other sides, giving `1,1,1`. Each inverse move in the
receipt records its whole face, ordered ports and the two new labels.
The first port passes over the second port in each inserted bigon.

All preparations involve seed slot 0 and the trefoil. The upper
circle's six crossings `39–44` retain every incident edge and arrow.
The pure move involves only seed slot 0. All four component arrows,
linking numbers and self writhes pass the check, with the last two
framings `+3` and `0`. This endpoint carries the upper saddle and
trefoil through the fourth saved move in the same interstage movie.

## Search and replay

For each state the search finds the interior faces by cutting along
the three subdivided sides and retaining their inward dual region.
The admissible exterior moves use faces sharing one of those side edges.
Every mixed RIII and legal mixed RII deletion in these faces enters the
search. Inverse RII candidates use either height ordering. The search
keeps at most 18 inverse candidates per expansion after requiring a
new local RIII option, ranking by that count, interior location and
incidence near the sides. The queue prioritizes clearing occupied sides,
then reduces the total number of side subdivisions with move and
insertion costs. It tested 86 of 588 admitted states, with maximum
tested preparatory depth 11. The witness uses 12 total moves under the
18-move, 18,000-state, 180-second and three-inverse-pair bounds.

The same program replays every move from the exact input and verifies its
actual face, signed projection, component arrows and self writhes. The
terminal chart and the replayed side lengths are in
`witness.endpoint` and `witness.replay_steps`. On Python 3.10.0, run
`python3 -B search.py | cmp - receipt.json` from this directory.
[Input chart after move 3](../row1_upper_common/receipt.json)
· [Saved pure movie](../row1_movie/stage_1.json)
