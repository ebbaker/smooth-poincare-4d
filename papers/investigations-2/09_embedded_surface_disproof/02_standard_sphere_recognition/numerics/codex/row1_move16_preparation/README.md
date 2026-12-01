# Two cleared sides of the sixteenth triangle

30 November 2026, America/New_York. For Edward B. Baker III with OpenAI Codex, on `455500f61110`. SSR-E03bo executed by the selected lead. Exact serving telemetry unavailable. This finite test starts with the frozen mixed III on the signed #75 B chart. Its endpoint still projects to stage 1 index 14. [Request and limits](../../../../research-progress/handoffs/REQUEST_SSR_E03_MOVE16_PREP_20261130.md) · [Signed geometry, closure and scope](../../../../research-progress/handoffs/RETURN_SSR_E03_MOVE16_INTERIOR_20261130.md)

| Step | Operation in raw slots | Crossings | Rim after the operation |
| --- | --- | ---: | --- |
| 0 | Move-15 B input | 73 | (9,6,6) |
| 1 | Interior III 6.2 15.2 18.3 | 73 | (9,5,5) |
| 2 | Birth, 70.2 over 78.0, new 85,86 | 75 | (11,5,5) |
| 3 | III 85.0 70.2 4.1 | 75 | (10,5,4) |
| 4 | III 5.2 6.2 49.1 | 75 | (10,4,3) |
| 5 | III 6.2 52.2 17.3 | 75 | (10,3,2) |
| 6 | Birth, 51.2 over 56.0, new 87,88 | 77 | (10,3,4) |
| 7 | III 56.0 6.2 88.1 | 77 | (10,2,3) |
| 8 | Whole-edge exterior III 4.0 51.0 85.1 | 77 | (11,2,2) |
| 9 | III 85.0 87.0 4.1 | 77 | (10,2,1) |
| 10 | Birth, 4.1 over 55.2, new 89,90 | 79 | (10,2,3) |
| 11 | III 86.0 89.0 4.1 | 79 | (9,2,2) |
| 12 | III 55.2 6.2 90.1 | 79 | (9,1,1) |

All births are on empty edges inside the projection disk. Their cuts are at 1/2 and 3/4 in the specified port directions. On a III each central subedge and each subedge attached to a fixed outer germ carry its directed parameter to its counterpart. At step 3 the full foot-2 interval moves to 36.2→70.3, with center 4/9 and endpoint port at 1/2. Step 4 moves the port T−. The [word](word.json) records each inverse, every changed named edge, both complete endpoint charts, the 21 material names, both attaching intervals, the projected darts and all terminal support faces.

The birth-free pass tests all three reachable charts within the prescribed neighborhood and reaches (9,3,3). The selected word comes from a separate pass ranking completed blocks by rim sum, total births and total length. A block uses at most one birth followed immediately by a new corner III, and up to three nonbirth operations in total. Intermediate rim increases within a block are allowed. The constructive pass tested 1,884 clear birth placements, of which 283 offered a new corner. It reached the twelve-root cap with 74 block offers pending. The recorded run took about 2.7 seconds. Its partial word gives no minimality or impossibility certificate for the full move. The four signed height counts give a separate lower bound on further corner moves. [Search record](search.json) · [Side audit](../row1_move16_rim_audit/)

Reproduce the selected word from this directory with Python 3.10, using the standard library. With no arguments the script runs the two bounded searches and prints their results. The elapsed time field is run-specific.

```sh
python3 -B prepare.py --replay search.json | cmp - word.json
```
