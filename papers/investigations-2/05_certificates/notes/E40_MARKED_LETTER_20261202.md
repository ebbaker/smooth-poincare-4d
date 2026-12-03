# CERT E40 · Five-boundary equations cut at a prescribed letter

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead gpt-6.2-astra/ultra. The bounded E packet specifies gpt-6.2-sol/ultra. Runtime identifies Codex/GPT-6. Actual serving variant, effort and tier are unavailable. Checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the signed-bridge working inputs. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E40_MARKED_LETTER_20261202.md) · [Executable](../numerics/e40_marked_letter.py) · [Receipt](../numerics/e40_marked_letter_receipt.json)

The marked-letter comparison excludes **158** of the 256 alternating four-product tags from the literal E31 endpoint to the literal P4 seed. Two $K$ equations have explicit surfaces mapped to the free-group rose, and the corresponding $H$ equations both reject. The cut-off is in tag 73's $K$ equation. Ninety-seven tags were unstarted, leaving **98** without a verdict. This is the new graph specified by E40. E38 and E39 remain separate stopped executions. [E38 implementation and tag generator](../numerics/e38_five_boundaries.py) · [E39 replay](../reviews/E39_FIVE_BOUNDARY_REPLAY_20261202.md)

## The fixed-letter recursion

The equations ask for a product of independently conjugated oriented boundary words equal to $1$ in $F(x,y)$. This is equivalent to a genus-zero surface mapped to the two-edge rose with those induced boundary words. Cutting to a disc gives the conjugate product, and a freely trivial product conversely extends across that disc. Cyclic rotations and reordering the boundary circles preserve this existence test. The latter follows also from $uv=v(v^{-1}uv)$. Cap empty boundaries; their reinstatement removes a small disk mapped constantly. For zero or one surviving circle the test is respectively true or false. For two circles it is equality of their oriented cyclic classes after inverting exactly one.

As in E39, draw a disjoint inverse-letter pairing by taking regular preimages of the two edge midpoints, or by drawing arcs for free cancellations on the cut disc and then gluing the whisker cuts. Each prescribed boundary position has one paired inverse endpoint. Select one position on the oriented canonical state by least inverse-occurrence count, then by circle length, circle word and position. Use the first identical entry to break a duplicate-circle tie. From this single position the solver tries every inverse endpoint in circle and position order. The topological alternatives give the following exhaustive recursion.

- For an endpoint on another circle, cut along the joining arc. The two boundaries merge. Read one rotation ending at the selected letter and the other starting at its inverse. Concatenate, freely and cyclically tighten, and retain the merged word with the untouched circles. Conversely the two oriented rotations multiply to a conjugate representative of the merged word, so replace its factor in a child conjugate-product identity with the two suitably rebased rotations. If the merger tightens to the identity, insert the two factors as a cancelling product.
- For an endpoint on the same circle, read the oriented rotation as $sUs^{-1}V$. In genus zero the arc separates and creates the oriented boundary words $U,V$. Allocate the untouched circles to the two components. Neither new boundary represents $1$ because the letters are nonadjacent on the original cyclically reduced circle and each piece is a nonempty linearly reduced subword. Therefore neither side can have no other boundary. Test all nonempty proper subsets for the $U$ side. Its total exponent vector must be $-[U]$, which also balances the complementary $V$ side because the parent was balanced. For the converse, rebase the product of the other factors in the first child to equal $sU^{-1}s^{-1}$ and the other factors in the second child to equal $V^{-1}$. In the parent, the order consisting of the rotated original word, the second group of factors, then the first gives the identity. This is the oriented joining of the two planar sides along their marked cut intervals.

Each child has strictly fewer nonempty boundary circles. Sort least oriented rotations for memoization, without independent inversion. The checker counts candidates before balance rejection or a leaf test. For a balanced self-cut partition it checks the smaller child first, including any available annulus before a recursive larger child. Accepted roots store the cut trace and fully based whiskers for a product of the original literal words. Rejecting a root proves failure of precisely that five-boundary surface equation with arbitrary whiskers. The $K$ and $H$ equations are the two necessary E38 comparisons for the signs and common basis fit of the tag.

## Executed comparisons

E40 reuses E38's literal orientation, exponent fit, 256 tags, and the traversal by increasing aligned freely reduced source length then tag number. It tries $K$ before $H$ and stops at the first rejected row. The maximum expanded aligned input word was 583 letters. The main graph and the separate control graph have distinct counters. The request, sources, pinned ledgers, and runtime are recorded in the receipt, SHA-256 `42f1ee18e1234d30ade0c449eed6db2ee9e552fe271ef5cecedca2b962f15e1b`.

| Item | Count or boundary |
| --- | ---: |
| Signed tags resolved by $K$ failure | 156 |
| Signed tags resolved by $H$ failure | 2 |
| Partial / unstarted tags | 1 / 97 |
| Completed root rows | 160 |
| Literal root passes / failures | 2 / 158 |
| Nontrivial states started / resolved | 39,256 / 39,253 |
| Primitive leaf checks | 664,990 |
| Inverse endpoint attempts | 791,208 |
| Proper subset attempts | 208,792 |
| Subsets rejected by exponent balance | 197,955 |
| Main-run wall time including setup and fixtures | 52.338420 s |

The main graph stops at its inclusive 1,000,000 endpoint and subset cap. The fixture graph takes 43 separately counted attempts. Even if those are charged against the same cap, attempt 999,957 falls within the same partial row. The last completed tag, 186, ends at 998,390 attempts, so the tag and row verdicts are the same under either accounting. The receipt records the main graph's exact stop, all three pending states, the unstarted tags in order, and every reached literal root. Neither the nontrivial-state cap nor the expanded-word cap interrupted a root.

Tag 17's $K$ root is the first completed failure. It takes 41 nontrivial states and 359 endpoint or subset attempts. The first local failure in its recursion pairs the designated ends of the rotations `YYYxyyX` and `xyyyyyxxxyXYXYYYYYYXyyyXYY`. Their merged cyclic word `XYXYYYYYYXyyyXYYYYYxyyyyyyyxxxy` has length 31, against 9 for its only remaining annulus partner `XYYYxyyyy`. The root rejects after all branches of the prescribed-letter recursion have been accounted for. This is the same literal root left partial by E38 and E39.

The two accepted literal rows are tag 34 $K$ and tag 81 $K$. Their receipts specify the five ordered boundary indices, their actual free-group conjugators, and all cuts. For example, the tag 34 witness uses the following order, with indices in the table numbered from zero. The product in this order of each boundary conjugated by its displayed whisker freely reduces to the empty word.

| Index | Boundary | Whisker |
| ---: | --- | --- |
| 2 | `xYYXyyy` | `xYxYXyyXYYYxyyX` |
| 3 | `XYxxY` | `xYxYXyyXyxYXXyx` |
| 0 | `YYYxyyX` | `xYxYXyyXyxYXXyyyyxYYXyyy` |
| 1 | `xYxYXyyXyyXXYYYxyyyy` | `YYYYXyyyxxYYxYYxyXyX` |
| 4 | `XyyyxYYYY` | `YYYY` |

The separating control is `("xyXY","Y","y")`. From the rotation `XYxy`, the marked `X` is paired to `x`. Its two sides contain the pieces `Y` and `y`, and each receives one opposite boundary, giving two annuli. Reversing the input `Y` gives `("xyXY","y","y")`, which fails the exponent precheck. The intercircle control `("x","y","YX","")` merges `x` with the rotation `XY` at the indicated inverse letters and leaves the annulus `("Y","y")`. Five copies of `xyXY` fail despite balance. A separate stack reduction of the two fixture identities and both literal root witnesses verified all four exact products. A separate transcription verified all 161 recorded root rows and the receipt's nine input hashes.

~~~sh
python3 -B papers/investigations-2/05_certificates/numerics/e40_marked_letter.py
~~~

The completed negative rows exclude their own alternating four-product comparisons for all free-group whisker lengths. The isolated positive $K$ surfaces certify their row equations. A bridge requires the synchronized intermediate relators across both comparisons, and the 98 unresolved tags and other update orders remain outside this result.
