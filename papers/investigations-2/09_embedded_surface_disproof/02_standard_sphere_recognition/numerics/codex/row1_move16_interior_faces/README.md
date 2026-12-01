# Interior mixed triangle inside saved move 16

30 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. This is fixed execution task SSR-E03bl
on baseline `455500f61110`, with requested dispatch gpt-6.2-sol/ultra.
Exact serving telemetry was unavailable. The input is the oriented
smooth regular three-sphere of the K13n3162 row-1 disk and signed #75
gluing, at the 73-crossing B level after saved move 15. The four oriented
components in order are \(I_0,I_1,m,\gamma_u\).
[Frozen request](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_INTERIOR_20261130.md) ·
[Raw input](../row1_move15_faces/word.json) ·
[Independent signed input](../row1_move15_check/receipt.json) ·
[Marked input](../row1_move15_marks/receipt.json)

The interior face `6.2 15.2 18.3` has crossing signs \((+,+,-)\).
The branch heights from bottom to top are \(I_0,I_0,m\). The six fixed
exterior germs pair the first and last subedges in the table, and the
central subedges pair with one another. The directed affine parameter is
\(t\mapsto t\) in either direction through the move. Reading from the
opposite endpoint replaces \(t\) by \(1-t\).
[Raw and normalized correspondences](word.json)

| Branch and subedge | Before | After |
| --- | --- | --- |
| Bottom, first | `11.2→6.0` | `11.2→18.0` |
| Bottom, central | `6.2→18.0` | `18.2→6.0` |
| Bottom, last | `18.2→5.3` | `6.2→5.3` |
| Middle, first | `49.1→15.0` | `49.1→6.3` |
| Middle, central | `15.2→6.3` | `6.1→15.0` |
| Middle, last | `6.1→33.0` | `15.2→33.0` |
| Top, first | `46.2→18.1` | `46.2→15.3` |
| Top, central | `18.3→15.3` | `15.1→18.1` |
| Top, last | `15.1→47.0` | `18.3→47.0` |

Both conventions give the inverse face `6.0 15.0 18.1`. Replaying
it restores the exact twin and arrow maps on all 292 joint darts and the
four component arrows. Both forward levels project to saved stage 1
index 14 on all 48 pure darts and both arrows. The complete map in
each convention is specified by the displayed images and identity on
every unlisted dart.
[Signed chart and inverse](word.json) · [Saved interstage](../row1_movie/stage_1.json)

The first bottom subedge carries \(R_-=2^-\) at \(1/2\). The last
middle subedge carries \(4^+\) at \(1/3\) then \(L_+\) at \(1/2\).
These four names move with their coordinates. Both complete attaching
intervals avoid the nine subedges. Their centers remain \(1/2\) in
\([5/12,7/12]\) on `27.1→19.0` and \(4/9\) in \([7/18,1/2]\) on
`36.2→4.3`, with \(L_-\) at the upper endpoint of the second. The two
coincidences, cyclic orders, disk counts and open arcs on unsurgered
\(I_0\) are recovered on reversing the move.
[All named rows and closed intervals](word.json)

## Entrance and exit support inventories

Saved face `10.3 2.2 4.1` pulls back to corners `13.3 6.2 4.1`
at both levels. Its side lengths drop from \((9,6,6)\) to \((9,5,5)\).
The interior face count drops from ten to nine. The collar of exterior
faces sharing a whole rim subedge goes from eighteen to sixteen faces.
The rim and interior are clear of named sites and attaching intervals at
both levels. The entrance collar contains \(H_+,L_-,L_+,R_-=2^-,
T_-,4^+,6^+\) and foot 2. The exit collar contains \(H_+,L_-,T_-,6^+\)
and foot 2. The collar contains the full second closed interval at both
levels, and foot 1 and its interval are outside.
[Full inventory in both slot conventions](word.json)

The only eligible new mixed III in the exit inventory is the interior
face `5.2 6.2 49.1` in raw slots and `5.2 6.2 49.3` in normalized
slots. Its signs are \((+,+,-)\), and its heights run from \(m\) at the
bottom through one \(I_0\) strand to the other at the top. The legal
inverse lies outside the surveyed interior and collar. The interior
bigon `43.3 72.1` and the three collar bigons `17.1 56.1`,
`20.2 60.0` and `51.0 70.0` have sign pair \((+,+)\) and equal
corner parities at both levels. All four fail the type-II test.
[All face and legality tests](word.json)

The reference lineage carries the two bands, 17 saved pure moves,
signed endpoint map, caps \(U_1,U_2,U_0\), right trefoil at \(+3\),
both zero-framed saddles and the closing 4-handle. Arm A remains a
separate chart and marking. Saved pure move 16 awaits a literal
three-sided support. The split on unsurgered \(I_0\) supplies the
two open-arc lists \((2^-,3^+)\) and \((4^+,1^-)\). Placement of
the two framed strip sides and the lower attaching circle against the
disk is still required for the cancellation test.
[Saved lower closure](../row1_movie/stage_2.json) ·
[Independent A chart](../row1_move9_corner_search/arm_a.json) ·
[A marks](../row1_move9_corner_marks/arm_a.json)

## Reproduction

Python 3.10.0 on Darwin arm64. The script uses the archived integer
rotation-system routines and exact rational coordinates.

```sh
python3 -B replay.py | cmp - word.json
```
