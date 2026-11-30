# SSR-E03t · independent lower move 3 and 4 replay

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance on checkout `797cedb6ec4a`. The packet requested
GPT-6.2-Sol/ultra. Actual serving model and effort were unavailable.
[Replay receipt](receipt.json)
· [Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_LOWER_BIGON4_20261130.md)

The independent replay carries the lower saddle circle through saved
stage-2 moves 3 and 4. It checks the four preparatory triangles of r and
its pure RIII from the signed lower chart immediately after move 2.
Each supporting face occurs in its current rotation system and every
triangle has bottom, middle and top strands. Every preparation has the
same signed pure chart. The pure move has the signed archived endpoint
with identity on the surviving labeled darts and arrows.
[Input result r](../row1_lower_move3/receipt.json)

The resulting move-4 obstruction is the quadrilateral through
`(10,1),(0,0),(12,0),(11,0)`. The independent word splice at
`(11,0),(0,0)` gives new signs `17:+1,18:-1`. The two recorded
triangles expose the legal bigon `[(0,0),(10,1)]`. Its removal gives
the exact 15-crossing signed four-component move-4 endpoint. The
recorded mixed RIII `[(16,0),(7,0),(13,1)]` is also legal and keeps the
pure move-4 diagram. The prepared move-5 sides have lengths `2,4`
and `2,2` for its two candidate bigons. The remaining face
`[(15,1),(14,1),(8,1)]` has the cyclic height ranks `1,1,1`.
In the pure archive both bigons are legal, and deleting `7,8`
isolates U1. U1 still has its signed word and linking number `−1`
with the lower circle in the full four-slot chart used here.
[Input result s](../row1_lower_bigons45/receipt.json)
· [Saved pure movie](../row1_movie/stage_2.json)

## Cap disk counts

The independent checker enumerates the relative height possibilities
over the U0 lobes and both U1 Jordan sides, checks the signed algebraic
counts against the diagram, and verifies the actual oriented punctures
of the recorded witnesses. For U0, the best one-passage count after
move 4 is `(2,2,1)` in slots U1, U2 and the lower saddle. For U1, both
Jordan sides retain best one-passage count `(2,0,1)` in slots U0, U2
and the lower saddle. At U1, the upper wall/lid now clears the other
dots with count `(0,0,3)`, and the lower wall/lid has count
`(2,0,1)`. The same values hold after the recorded move-5 preparation.

The tested disk family does not exhibit one lower-saddle passage with
the other dots clear. The (+3) trefoil and the zero-framed upper saddle
remain absent from the lower chart. The replay supplies no simultaneous
Kirby cancellation and imposes no bound on spanning disks outside
the tested height constructions.
[Independent signed disk checker](../row1_lower_disk_check/replay.py)

With Python 3.10.0, run `python3 -B replay.py | cmp - receipt.json` from
this directory. The program reads the frozen receipts and the earlier
independent disk and signed-word checkers. Its move replay uses
oriented word swaps, splices and deletions.
