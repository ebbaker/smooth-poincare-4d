# To SPB · CERT E32 bounded three-product comparison

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The selected lead is gpt-6.2-astra/ultra. The packet specifies gpt-6.2-sol/ultra for bounded execution. The actual serving variant, effort and tier are unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the working signed-bridge freeze. [CERT request](REQUEST_CERT_E32_THREE_PRODUCT_20261202.md) · [SPB frozen graph](../../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/research-progress/handoffs/TO_CERT_SIGNED_LEDGERS_AND_IMPORTS_20261202.md) · [Canonical code](../../numerics/e32_three_product.py) · [Receipt](../../numerics/e32_three_product_receipt.json)

**The two finite-image tests have 303 common survivors among the 409 comparisons with determined results.** At least one evaluation separates each of the other 106 comparisons. The aggregate 100,000-state cap leaves 103 comparison outcomes open. A common survivor still requires a lift to an actual three-product join in the free group.

## Endpoints and the finite graph

The exact ordered source is `(XXXXXyxxxYxYXYXYxyy, XXXYxxy)`, the end of the 66-step E31 ledger. The target seed is the literal `P4 = (XyyyxYYYY, XYxxY)` with capitals for inverses. Both the E31 ledger and the 47-step P4-to-AK(3) control were replayed after verifying their frozen SHA-256 hashes. [E31 ordered ledger](../../numerics/e31_ordered_classical_ledger.json) · [E23 control](../../numerics/e23_k3_control_receipt.json) · [E24 replay](../../reviews/E24_SEED_REPLAY_20261129.md)

Each of the three updates sends the chosen oriented conjugacy class of a relator $U$ to that of $UgV^\varepsilon g^{-1}$, where $V$ is the other relator and $\varepsilon=\pm1$. If the updated relator has been inverted, inverting its product and cycling the two factors restores its orientation and reverses the sign of the multiplier. Inversions of the other relator also change only that multiplier sign. A relator swap relabels subsequent slots. An automorphism moves past a product by substituting into both relators and its whisker. Thus the comparison uses three successive choices of slot and multiplier sign, followed by the two slot orders and four endpoint sign choices.

Use row exponent sums in $x,y$. Each update adds the signed held row to the updated row and preserves the determinant. With $A$ the row matrix after the three updates and $B$ the ordered signed target matrix, the required basis has row matrix $A^{-1}B$. The Python port of the E19 Euclidean lift checks that matrix and both word compositions with the exact inverse. Any two rank-two lifts of this matrix differ by common conjugation, by the Christoffel basis theorem and uniqueness corollary. The relevant primary passage was rechecked for this packet. [E19 lift convention](../../notes/E19_TWO_ENDED_BASIS_20261129.md#exact-orbit-key) · [Kassel–Reutenauer, Theorem 3.2 and Corollary 3.3(a), arXiv v1, PDF p. 17](https://arxiv.org/pdf/math/0507219#page=17)

Evaluate the lifted source and ordered signed target in terminal generators under the following ordered assignments in $\mathrm{SL}_2(\mathbb F_7)$. The tuples list row-major entries reduced modulo seven.

| Evaluation | $x$ | $y$ |
| ---: | --- | --- |
| 0 | `(1,1,0,1)` | `(1,0,6,1)` |
| 1 | `(0,6,1,6)` | `(0,6,1,0)` |

The class representative is the lexicographically least row-major tuple in each of the 11 classes. For each of the 336 group elements $g$, multiply the changed class representative by the $g$-conjugate of the signed held representative. Independent changes of representatives can be absorbed into $g$. Using the ambient group admits every possible evaluated free-group whisker. [NSV E01 matrix assignments](../../../08_last_circle_proof/01_named_spheres_and_variants/notes/E01_AK_TRACE.md)

## Enumeration and cutoff

Index the products lexicographically by the ordered alphabet `(0,+), (0,−), (1,+), (1,−)`. For each of the resulting 64 patterns use original target order then swapped order. In each order the inversion mask runs from 0 to 3, with bit zero acting on the first ordered slot. Evaluation 0 precedes evaluation 1. Each tag has its own root and deduplicates classes within each depth. At each expansion sort the source states and whiskers lexicographically. The counts of whisker emissions include duplicates. The counts of distinct edges deduplicate the outcomes of each source expansion.

| Evaluation | Graphs completed | Pass | Fail | Outcome open | Discoveries at depths 0, 1, 2, 3 |
| ---: | ---: | ---: | ---: | ---: | --- |
| 0 | 409 | 303 | 106 | 103 | 409, 3,827, 17,603, 28,730 |
| 1 | 408 | 345 | 64 | 103 | 409, 3,711, 16,901, 28,410 |
| Total | 817 | | | | 818, 7,538, 34,504, 57,140 |

Of the determined paired results, 303 pass both evaluations, 42 pass only evaluation 1, and 64 fail both. The first 408 comparisons have both graphs exhausted. For zero-based comparison 408, evaluation 0 exhausted and evaluation 1 had already reached the target before the cutoff. The receipt includes the class path and three finite whiskers exhibiting that hit. The cap stopped evaluation 1 at the first whisker of the thirteenth depth-two source. There were 33 unexpanded depth-two sources including the partial source, and 206 further tagged runs were unstarted. The twelve previously expanded depth-two sources in this tag had produced 22 distinct terminal states. The run took about 2.8 seconds under the 600-second cap.

| Depth expanded | Fully expanded states | Whisker emissions | Distinct class edges |
| ---: | ---: | ---: | ---: |
| 0 | 818 | 274,848 | 7,538 |
| 1 | 7,538 | 2,532,768 | 57,752 |
| 2 | 34,471 | 11,582,257 | 240,805 |

## Literal survivor and positive control

Among the common survivors, comparison 97 has the smallest sum of the freely reduced based lengths of the two lifted source words, with ties broken by comparison index. Its pattern is `(0,+), (1,−), (0,+)`, ending in the original target order with the first relator inverted. The common basis `(Y,x)` has inverse `(y,X)`.

| Pair | First slot | Second slot |
| --- | --- | --- |
| Lifted source | `yyyyyxYYYXYXyXyXYxx` | `yyyXYYx` |
| Signed target | `yyyyXYYYx` | `XYxxY` |

The lifted source has total based length 26. The receipt preserves both finite paths, and it indexes every two-evaluation survivor. Each of the two paths in the example uses its own finite whiskers. A free-group candidate must realize the signed pattern and the prescribed terminal conjugacy classes in a single exact path.

The same code also passes an exact positive control built by running three inverse products from the swapped target with the first slot inverted, then applying the basis `(xy,y)` to manufacture the source. The forward control uses signs `−,+,+` in slots `0,1,0`, with free whiskers `xy,Yx,yx` after alignment by the computed inverse shear `(xY,y)`. Each of its three freely reduced ordered intermediate pairs is checked before evaluation. Both finite graphs contain the control target. The control has its own small run counts in the receipt, outside the 512 frozen comparisons.

```sh
n=papers/investigations-2/05_certificates/numerics
python3 -B "$n/e32_three_product.py" --output /tmp/e32_three_product_receipt.json
```
