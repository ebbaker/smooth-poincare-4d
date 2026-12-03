# CERT E44 · Two-ended midpoint comparison with the P4 control

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead gpt-6.2-astra/ultra. The bounded E packet specifies gpt-6.2-sol/ultra. Runtime identifies Codex/GPT-6. Actual serving variant, effort and tier are unavailable. Checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the signed working inputs. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E44_NATIVE_CONTROL_MIDDLE_20261202.md) · [Executable](../numerics/e44_native_control_middle.py) · [Receipt](../numerics/e44_native_control_middle_receipt.json)

The canonical run excludes all **256** remaining four-product tags from $P_1=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})$ to $P_4=(\mathtt{XyyyxYYYY},\mathtt{XYxxY})$. Together with the preceding block exclusion and the source involution, this rules out acquisition of the P4 pair from $P_1$ with at most four products in the specified ordinary rank-two graph, allowing arbitrary whiskers, signed rebasing and a common free-basis change. Within the separate E31 comparison, seven more alternating tags are excluded. That leaves **91** of the 256 E31 alternating tags unresolved after E40 and E44. [Full-basis block obstruction for these endpoints](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/notes/B06_TERMINAL_QUOTIENT_PROOF_20261202.md) · [Prior paired review](../research-progress/handoffs/RETURN_CERT_E35_TERMINAL_REPLAY_20261202.md) · [Source involution and normalization](E42_NATIVE_FOUR_20261202.md) · [E40 outcome](E40_MARKED_LETTER_20261202.md)

## Signed midpoint equations

Fix an aligned source $(A,B)$ and signed ordered terminal $(C,D)$ in original slot order, with $a,b,c,d\in\{1,-1\}$ the product multiplier signs. Track ordered lists of factors, allowing each factor its own conjugator. A slot update appends the other slot's list, reversing order and inverting every factor if its sign is negative. This expansion includes the actual update, in which the multiplier factors can share an outer whisker. Run the first two operations forward and the last two backwards with their signs negated. The common midpoint word in each slot must be in both resulting products of conjugacy classes. Using powers of the whole lists to denote this inversion convention, the exact counts and signs are

| Schedule | From source, slots 0 and 1 | From target, slots 0 and 1 |
| --- | --- | --- |
| `0110` | $A B^a$, $B(AB^a)^b$ | $C D^{-d}$, $D(CD^{-d})^{-c}$ |
| `0101` | $A B^a$, $B(AB^a)^b$ | $C(DC^{-d})^{-c}$, $D C^{-d}$ |

The original-slot exchange gives the equations for the residual E31 schedule starting in slot 1. For each slot append the inverse of the target list in reversed factor order to the source list. This gives the four- and six-boundary rows in `0110`, and the two five-boundary rows in `0101`. For alternating schedules, the executable also compares the oriented canonical tuples to E38's equations and checks equality. A valid chain supplies both surfaces with related midpoint words and whiskers. Passing either equation individually proves the associated surface identity in the free group.

For each source and normalized sign schedule the unimodular endpoint exponent matrices determine a unique common generator matrix. The existing Euclidean lift gives an inverse, and the rank-two kernel theorem identifies other lifts with it up to a common inner map. For shortening, work in the fitted target coordinates as the initial trial. Try the inverse source lift as a single alternative. Then try all eight elementary left and right shears $x\mapsto xy^{\pm1},y^{\pm1}x$ and $y\mapsto yx^{\pm1},x^{\pm1}y$, holding the other generator fixed. Keep the candidate of smallest total oriented cyclic boundary length if it gives a strict decrease, with fixed index for ties. Keep the accumulated map and its inverse and check both compositions on the generators and on the literal row. The chosen substitution acts on all words of a row together, so existence of the genus-zero surface is unchanged. The two row identities can be checked in different coordinates because the passing conjugators are transported through each inverse to its own original row. [Euclidean lift](../numerics/e32_three_product.py) · [Rank-two kernel input](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/references/README.md#rank-two-automorphisms-and-tree-lengths)

The solver uses the marked arc with the fewest inverse endpoints and the full separating partition test of E40. On different circles the cut merges by the oriented product of the rotations at the two chosen letters. On one circle the rotation is $sUs^{-1}V$, so the sides have boundary words $U,V$ and the original other circles split into two groups. An exponent-balanced proper allocation is required. For quotient-free reconstruction, merging replaces the collapsed factor with the rebased product of its two rotations. For a separating cut reconstruct the parent by arranging the other child factors to give $V^{-1}$ and $sU^{-1}s^{-1}$, then multiply those after $sUs^{-1}V$. These steps are exact because they give literal products of conjugated boundary words equal to $1$ in $F(x,y)$. [E40 proof and witnesses](E40_MARKED_LETTER_20261202.md)

## Coverage and caps

Every tag was fitted and shortened before ordering the root comparisons. The frozen $P_1$ class ran before the E40 residual class. Within each class the order was total shortened length of the two rows, then cheapest shortened row length, then tag. Within a tag it was shortened length, nonempty boundary count, then slot. The cheaper row was tested first and a failed row ended the tag. The optional $C_3*C_2$ test was unused. The receipt, SHA-256 `b11bb7324d015f78310fdde0dd32690e09bb3a71190d01486369b0917f4c7b39`, records each visited tag and the ordered unstarted list.

| Quantity | P1 class | E40 residual class |
| --- | ---: | ---: |
| Prepared tags | 256 | 98 |
| Excluded tags | 256 | 7 |
| Partial tags | 0 | 1 |
| Unstarted tags | 0 | 90 |
| Passing individual midpoint rows | 3 | 0 |
| Both rows pass | 0 | 0 |

The seven E31 exclusions in execution order were 241, 242, 12, 15, 53, 54 and 229. The cap stopped E31 tag 230 in slot 1 after three unresolved recursive states were entered. The global graph, including fixtures, used **639,828 endpoint attempts and 360,172 proper-subset attempts**. Of 26,846 admitted nontrivial states, 26,821 rejected, 22 passed and three remained pending. There were 464,146 primitive leaf checks. The shortening took 14,447 candidates and 1,505 strict descents, with none reaching the 48-step per-row ceiling. The maximum admitted expansion before free reduction was 10,453 letters in a trial shortening and 583 letters in a source fit. Python 3.10.0 on arm64 Darwin took 7.259939 seconds for the recorded run.

The native fixtures used the graph on four relatively long rows and consumed 885,755 of the common candidate checks. The campaign used the remaining 114,245 checks, reaching all 256 native tags before the cutoff within the second class. E44 stops at its declared attempt cap.

## Literal outcomes and controls

The first rejection is native tag 48, schedule `0110` with signs $(+,-,-,+)$, literal target order and no target inversions. The aligned source is `(XYYxyyy,yxxYXXX)` with basis `(x,Y)`. Its slot-0 row is `(XYYxyyy,yxxYXXX,XYxxY,yyyyXYYYx)`. One attempted join uses the rotations `YxYX` and `xyyyyXYYY` at inverse letters, tightening to `XYYYYxyyy`. The other annulus edge reads `XYYxyyy`, of different length. The tag rejects upon completion of its slot-0 row. This recorded attempted join illustrates a literal failed branch within that root.

The three native passing individual midpoint rows are tag 168 slot 1, tag 219 slot 1, and tag 182 slot 0. Each companion row rejected. For tag 168, slot 1 used the shortening `(yxxx,x)` with inverse `(y,xYYY)`. The receipt restores its product to the original aligned coordinates. Read the factors in the order shown and conjugate each boundary by its displayed whisker to obtain the identity.

| Boundary | Whisker |
| --- | --- |
| `yyyXyyxYYYYYY` | `yyyXYxYYxYXyxYXYYxyyyXYYxYYY` |
| `yyyyXYYYx` | `yyyXYxYYxYXyxYXyxYYYY` |
| `xYYYxYYYxYXyyyXy` | `yyyXYxyXyyyX` |
| `yXXyx` | `yyyXYYxxY` |
| `yyyyyyXYYxYYY` | `YYY` |

The positive controls start on literal $P_1$ and carry out the two update shapes with signs ((- ,+,-,+)) and whiskers `(xy,Yx,yx,xY)`. The four resulting midpoint equations pass. Before testing each surface the common shear `(xyyy,y)` moves the fixture into longer coordinates. The solver's shortening and both inverse maps were replayed to reconstruct literal conjugate products in the native coordinates. The negative control starts from `(xxyXXY,yxYX,xyXY)` in the same scrambled coordinates, and the shortening restores a row of total cyclic length 14 from 20. In the integral upper-unitriangular quotient with $x=(1,0,0)$, $y=(0,1,0)$ and central coordinate law $t+t'+pq'$, its three oriented images are central with third coordinates $2,-1,1$. Thus their product cannot be the identity for any choice of whiskers. [Orientation fixture at E41](../reviews/E41_MARKED_ARC_REPLAY_20261202.md#controls-and-literal-witnesses)

A separate stack reducer verified all 528 literal row plans retained for visited tags, all seven accepted row witnesses in both tested coordinates, all four native-coordinate fixture products, the 12 source hashes and the exact E40 residual partition. This checks the positive identities and transformation data. The exclusions use the complete marked recursion for each failed root. E45 is the separate comparison of the resulting negative scope.

~~~sh
python3 -B papers/investigations-2/05_certificates/numerics/e44_native_control_middle.py
~~~
