# Auxiliary test on the sixteen crossings of the original signed diagram

29 November 2026, America/New_York, for Edward B. Baker III with OpenAI Codex assistance. Checkout fe5ddadc2805, first WEX-E08 PD with ascending traversal and SHA-256 f8102835b2008bc535970e1ac34a868333d2ce338bed21b364bc0ac1c13e5348. The E16 question fixes the existing diagram. Switch one crossing, leave the other fifteen unchanged, and test the result for being an unknot. This is an auxiliary geometric approach to the undecided numerical input in [E05](../research-progress/REGISTER.md#e05-disposition-at-the-milestone).

For each row, rotate its four entries by one or three places so that the new understrand is listed first in incoming orientation. This exchanges the heights of the strands at that crossing and preserves the cyclic order of all four half-edges. Applying the exact normalized bracket calculation to each switched diagram, then removing the unknot factor and taking the absolute value at the determinant specialization, gives the following integers in WEX row order.

| WEX crossing | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Determinant | 123 | 31 | 31 | 69 | 69 | 379 | 13 | 13 |
| WEX crossing | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 |
| Determinant | 5 | 5 | 101 | 7 | 101 | 33 | 167 | 51 |

The unknot has determinant one. All sixteen switches fail. This gives no lower bound of two on the unknotting number minimized over all diagrams, and no upper bound on the target's Floer torsion order.

To reproduce in the investigation's `numerics/` directory, run the following with Python 3.10 or later. The separate skein and cube files also supply their normalization controls. [Skein calculation](../numerics/e04a_skein_replay.py) · [Signed input loader](../numerics/e07_kh_comparison.py)

```python
from e04a_skein_replay import determinant_from_euler, mirror, summarize
from e07_kh_comparison import source_pd

original = source_pd()
for index, switched_row in enumerate(mirror(original)):
    diagram = original.copy()
    diagram[index] = switched_row
    print(index + 1, determinant_from_euler(summarize(diagram)["euler"]))
```

A separate bounded Sol 6.2/ultra computation used the Fox coloring matrix. Merge labels on each overstrand and put one copy of each incoming and outgoing underarc and minus two copies of the overarc in the crossing equation. Fraction-free elimination gave the same absolute determinant for every one of the 256 row/column cofactors for each switched diagram and the same sixteen integers as the skein calculation. The unchanged input had determinant one and the trefoil control had determinant three. The two evaluations share the signed PD and use different polynomials and implementations. Actual serving metadata unavailable.
