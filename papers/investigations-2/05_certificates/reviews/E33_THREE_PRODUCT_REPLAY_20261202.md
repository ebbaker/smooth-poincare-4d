# CERT E33 · Independent three-product replay

2 December 2026, America/New_York, continued on 3 December UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. The packet designates gpt-6.2-astra/ultra for the lead and gpt-6.2-sol/ultra for bounded execution. The runtime identifies Codex/GPT-6, with actual serving variant, effort and tier unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the working signed-bridge handoffs. [Frozen E33 request](../research-progress/handoffs/REQUEST_CERT_E33_INDEPENDENT_THREE_20261202.md) · [Frozen graph and scope](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/research-progress/handoffs/TO_CERT_SIGNED_LEDGERS_AND_IMPORTS_20261202.md)

## Result

The two prescribed representations have **303 common survivors**. The replay reached the 100,000-state cap with 408 fully exhausted two-representation comparisons and a witnessed survivor in the comparison interrupted by the cap. The remaining 103 comparisons were unstarted. The survivor result supports the builder's finite-image prediction. A free-group join still requires compatible signed whiskers in the free group. [B05 predictions](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/brainstorm/notes/B05_THREE_PRODUCTS_20261202.md)

| Outcome | First representation | Second representation | Combined comparisons |
| --- | ---: | ---: | ---: |
| Pass | 303 | 345 | 303 |
| Fail | 106 | 64 | 106 |
| Undetermined | 103 | 103 | 103 |

The determined comparisons consist of 303 passes in both representations, 42 passes only in the second, and 64 failures in both. One of the 303 joint passes has a partially expanded graph. Of the 1,024 tagged representation runs, 817 finished, one stopped partway, and 206 were unstarted.

| Count | Depth 0 | Depth 1 | Depth 2 | Depth 3 |
| --- | ---: | ---: | ---: | ---: |
| Distinct discovered states within each tagged layer | 818 | 7,538 | 34,504 | 57,140 |
| Fully expanded parents | 818 | 7,538 | 34,471 | |
| Distinct class edges emitted from a parent | 7,538 | 57,752 | 240,805 | |
| Raw whisker emissions with multiplicity | 274,848 | 2,532,768 | 11,582,257 | |

All indices and move slots below are zero-based. The replay used the four operations `(0,+), (0,-), (1,+), (1,-)` in that order, original terminal order followed by swapped, and signs `(++), (-+), (+-), (--)`. Tag 408, second representation, stopped expanding depth-2 parent `((0,1,6,2),(0,1,6,1))` at the first raw whisker, `(0,1,6,0)`. Its next new child would have been `((0,1,6,2),(0,1,6,4))`. The parent and 32 further depth-2 parents remained unexpanded. The target was already reached among the 22 recorded depth-3 states of this representation run.

## Reduction and checks

Use ordinary rank two, with capital letters denoting inverses. Keep the two signed conjugacy classes oriented and ordered. If a move multiplies its changed relator by a conjugate of the other with sign $s$, a current choice of orientations $e_i,e_j$ changes the recorded multiplier sign to $e_i e_j s$. For $e_i=-1$ this follows by inverting the product and cycling its two factors. Arbitrary relator conjugations enter the relative whisker. Relabeling slots moves any intermediate permutation to the terminal comparison. Applying an automorphism to an entire move applies it to its whisker too, so intermediate generator changes can be collected into a common terminal lift. A product edge can be reversed with the same relative whisker and opposite multiplier sign before choosing class representatives.

The exponent rows of the E31 endpoint `(XXXXXyxxxYxYXYXYxyy, XXXYxxy)` are `(-2,-1), (-1,0)`. Each product applies the appropriate elementary row operation. With the resulting row matrix $A$ and the signed ordered target row matrix $B$, the common generator matrix is $A^{-1}B$. Indeed substitution transforms the row matrix by right multiplication, giving $AM=B$. Euclidean row elimination and reversal construct the basis independently of E32. Every lift was checked on both generator compositions with its inverse and on the aligned exponent matrix. The rank-two Nielsen kernel theorem gives the same ordered relator classes for all lifts of a fixed matrix, since their difference is a common inner automorphism. The theorem statement was checked in Kassel–Reutenauer §3. [E19 basis convention](../notes/E19_TWO_ENDED_BASIS_20261129.md#exact-orbit-key) · [Kassel–Reutenauer, arXiv version, PDF p. 14](https://arxiv.org/pdf/math/0507219#page=14)

The implementation enumerates all determinant-one matrices over $\mathbb F_7$, giving 336 elements and class sizes `1,1,24,24,24,24,42,42,42,56,56`. It uses least row-major matrix class representatives. A multiplier orbit contributes one conjugate matrix at a time, with its centralizer size supplying the raw whisker multiplicity. The implementation checked this table against all 336 raw whiskers for every ordered pair of class representatives and verified the reverse class edges. Each saved witness was independently multiplied forward as matrices and replayed backward at the level of classes. The fixed positive control was also searched backward. No extra reverse campaign through the tagged comparisons was needed. Allowing every element of $\mathrm{SL}_2(\mathbb F_7)$ as a relative whisker preserves the necessary condition even if a representation's image is proper.

The three frozen file hashes match B01. The replay read the E06 native signed slot words `(XyyxYYY, XyxxYXX)` and checked all 66 ordered E31 moves from the symmetric seed and 47 E23 moves from P4, each forward and backward. The independent positive control used E23 products 5, 18 and 22 on literal P4, after pushing the two intervening relator inversions to the comparison. The normalized pattern is `((1,-),(0,+),(0,+))` and resulting target is `(YYYxxYXyx, YYYxyyyXYx)`. Both representations passed. Appending the exponent-zero word `YxyX` to the second target changes the first representation's result to a miss while preserving the abelianized matrix. [Frozen hashes](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/brainstorm/notes/B01_SOURCE_OR_SIGNED_SEAM_20261202.md) · [E31 ledger](../numerics/e31_ordered_classical_ledger.json) · [E23 ledger](../numerics/e23_k3_control_receipt.json)

## Matched canonical survivor

E32's shortest literal survivor is tag 97. Its pattern is `((0,+),(1,-),(0,+))` and its signed target is `(yyyyXYYYx, XYxxY)`. The generator matrix has rows `(0,-1),(1,0)`, the lift is `(Y,x)`, and the inverse is `(y,X)`. The lifted source is `(yyyyyxYYYXYXyXyXYxx, yyyXYYx)`. To expand this lift, invert the second basis word and then exchange the two basis words. Both compositions freely reduce to `(x,y)`.

In the table, each digit string denotes a row-major matrix in $\mathrm{SL}_2(\mathbb F_7)$, such as `0163` for `(0,1,6,3)`. Each whisker multiplies the indicated slot of the previous ordered class pair, with the sign in the pattern above. The representatives and whiskers suffice to verify the finite paths by direct multiplication.

| Depth | First representation classes | Whisker | Second representation classes | Whisker |
| ---: | --- | --- | --- | --- |
| 0 | `(0163,0161)` | | `(0160,0160)` | |
| 1 | `(0161,0161)` | `1001` | `(0161,0160)` | `3005` |
| 2 | `(0161,0322)` | `3152` | `(0161,0162)` | `1061` |
| 3 | `(0160,0322)` | `5023` | `(0160,0162)` | `1001` |

## Canonical comparison and reproduction

The independent traversal first used a different order for the middle two terminal sign choices. After both implementations had produced results, E33 matched E32's inversion-mask order and used lexicographic literal whiskers near the state cap to reproduce the same partial expansion. The optional comparison checked all 409 started basis matrices and 818 started quotient runs, including their endpoint class pairs, pass outcomes, per-depth counts, the cap event, and the list of all 303 joint survivor indices. Class witnesses may use different matrices representing valid relative whiskers. Python 3.10.0 on Darwin arm64 took about 0.66 seconds for the replay. The compared E32 receipt had SHA-256 `33ed434d12f34a13cfd6936b5032e688ac68e169a12cde07fbca60590775c778`. [Independent checker](../numerics/e33_three_product_replay.py) · [Canonical E32 receipt](../numerics/e32_three_product_receipt.json)

From the CERT `numerics` directory, run

```sh
python3 e33_three_product_replay.py --compare e32_three_product_receipt.json
```

Add `--full` to emit every started comparison and the retained finite witness paths.
