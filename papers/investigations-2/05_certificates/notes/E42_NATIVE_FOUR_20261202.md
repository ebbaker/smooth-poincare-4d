# CERT E42 · Four products from the original symmetric native pair

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The request records an Astra/ultra lead and GPT-6.2 Sol/ultra for bounded execution. Actual runtime identifies Codex based on GPT-6. The served variant and effort are unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the signed-bridge freeze. [Request](../research-progress/handoffs/REQUEST_CERT_E42_NATIVE_FOUR_20261202.md) · [B10 decision](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/brainstorm/notes/B10_NATIVE_FOUR_PATTERNS_20261202.md)

**All 256 normalized tags fail.** The block lemma and native involution make these tests sufficient to exclude exactly four products from $P_1=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})$ to $\mathrm{AK}(3)=(\mathtt{xyxYXY},\mathtt{xxxYYYY})$. The class tested is rank two without stabilization, allowing arbitrary individual conjugating words, sign changes, slot exchanges and common changes of free basis. E42 starts from the original symmetric pair. E36 starts from the distinct endpoint of the 66-move E31 ledger. [E36 return](../research-progress/handoffs/TO_SPB_TWO_FACTORS_20261202.md)

## Reduction to two slot patterns

Track the two original slot labels through permutations, and group successive updates of the same slot into blocks. The terminal-quotient lemma for one or two blocks forces the original word of the last-updated slot to match the terminal partner up to signed conjugacy. For three blocks with one middle update, the original middle slot must match that partner. At $P_1$ either original word belongs to the signed free-basis orbit of $W_2=x^{-1}y^2xy^{-3}$. The exact AK braid-held quotient has an integral representation in which every transported $W_2$ has cube trace and the partner has trace 14. The power-held quotient has a representation over $\mathbb F_7$ in which the cubes are $0,1,6$ and the partner has trace 4. These trace tests are unchanged by inversion. Of the 16 unsigned four-product patterns, eight have at most two blocks and four have three blocks with a singleton middle. The four patterns that remain are `0110`, `0101` and their label exchanges. [B06 terminal-quotient proof](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/notes/B06_TERMINAL_QUOTIENT_PROOF_20261202.md) · [NSV E01 trace witnesses](../../08_last_circle_proof/01_named_spheres_and_variants/notes/E01_AK_TRACE.md) · [NSV E04 replay](../../08_last_circle_proof/01_named_spheres_and_variants/reviews/E04_WORD_RECONSTRUCTION.md)

Let $\sigma$ exchange the two generators. The transformation $(U,V)\mapsto(\sigma(V),\sigma(U))$ fixes the literal ordered $P_1$ and exchanges the update labels along the whole path, carrying all whiskers by $\sigma$. The two terminal words change by this transformation. Applying the common basis exchange $\sigma$ at the end yields the old terminal pair with its slots exchanged. This changes the target order bit and exchanges the two bits of the inversion mask. The checked eight terminal variants contain that result for every sign choice. Either remaining pattern can therefore start at slot 0, yielding two patterns times 16 signs times eight target variants. The computation makes the two literal source checks and all eight terminal mask checks.

Move all common basis changes to the source and each individual relator inversion to the product signs and final orientation, as in E34. The unique exponent matrix is $R^{-1}S$, with $R$ the exponent rows after the prescribed signed additions and $S$ the signed terminal exponent rows. A Euclidean Nielsen lift and its exact inverse are checked in both directions. Every other lift of the same rank-two matrix differs by simultaneous conjugation, which preserves all independently conjugated product conditions. [E34 normalization](E34_TERMINAL_QUOTIENT_20261202.md#exact-endpoints-and-basis-accounting)

## Oriented reverse-factor tests

Start at the terminal tuple and kill the relator held at the last product. The surviving terminal partner has image $u$. Represent the terminal slots by one positive factor $u$ and an empty factor list, in their proper order. Undo an update of multiplier sign $s$ by multiplying the changed slot by a conjugate of the live other slot to the power $-s$. Append the other slot's list if $s=-1$. If $s=+1$, reverse its list and negate all signs to invert the whole product. A common conjugation of the current product conjugates each factor, so allowing independent factors gives a necessary condition. The two-factor membership test itself retains the signs and never identifies an oriented class with its inverse.

Write $a,b,c,d\in\{+1,-1\}$ for the four multiplier signs. Reversing `0110` makes original slot 1 a product of conjugates of $u^{-c},u^{-b}$. Reversing `0101` makes it a product of conjugates of $u,u^{bc}$. In each case original slot 0 has three factors. A failure at slot 1 settles the tag regardless of slot 0.

For AK braid held, use $C_3*C_2$ with $x=a_0^{-1}b_0$, $y=b_0a_0^{-1}$. Here $a_0,b_0$ generate the cyclic factors. Then $xy=a_0$ and $xyx=yxy=b_0$. For AK power held, use $C_3*C_4$ with $x=a_0,y=b_0$. The relation gives $a_0^3b_0^{-4}=1$. Both projections kill the held word in either orientation and recover both factor generators. The other relator is hyperbolic in both projections. The implementation reuses E36's oriented two-factor membership routine. It covers intersecting axes by aligning cyclic periods and a factor element at a shared tree vertex. For disjoint axes it aligns an oriented factor edge with an oriented edge of the product axis at every phase and verifies the oriented remainder. The independent E43 test uses the E37 method. [E36 computation](../numerics/e36_two_factors.py) · [E37 derivation and replay](../reviews/E37_FACTOR_REPLAY_20261202.md)

### First failed join

Tag 0 has pattern `0110`, all positive signs, original terminal order and no terminal inversions. It holds `xxxYYYY`. In $C_3*C_4$, the two factors required for source slot 1 are both conjugates of the inverse braid image. The source has cyclic syllable length 46 and the two factors have length six each. The intersecting-axes case would have length at most 12. In the disjoint case the product axis contains a six-edge factor segment between vertices. The five turns between consecutive edge midpoints on this segment must occur consecutively in both cyclic syllable lists.

Use `a,A` for $a_0,a_0^2$ and `b,c,B` for $b_0,b_0^2,b_0^3$. The factor class is `abABAb`, and the source cycle is `abAbAbAcAbAcAbAcABaBaBacaBacaBacaBaBacaBacaBac`. At all 46 circular starts its five-syllable windows differ from every five-syllable window in the factor cycle, including the reversed traversal `BabaBA`. Thus neither orientation of the required shared segment occurs. The exact free-basis lift, lifted source and based comparison data are in the receipt.

## Complete finite checks

| Canonical held word | Normalized tags | Failed slot-1 two-factor tests | Surviving tags |
| --- | ---: | ---: | ---: |
| `xyxYXY` | 128 | 128 | 0 |
| `xxxYYYY` | 128 | 128 | 0 |

The cap was 500,000 relative placements including controls. The run used 27,422, of which 24,590 were in the disjoint-axes test and 2,832 in the intersecting-axes test. The controls used 1,054 of these placements. The largest expanded free word before free reduction had 255 symbols, and the largest reduced free word had 175. The largest expanded projection had 274 factor symbols, and the largest based reduced projection had 273. All bounds were respected. The recorded computation took less than one second using Python 3.10.0 on arm64 macOS.

The local controls cover intersecting and disjoint axes, cancellation with an inverse factor and a negative case. Four additional controls reconstruct exact four-product routes to signed AK targets, one for each combination of normalized shape and held quotient. They use nonempty whiskers, signed products, inverted terminal words, both terminal orders and a common source-basis scramble. Every tested control slot gives an explicit oriented two-factor product in the indicated projection. The canonical receipt retains all per-tag basis, projection and oriented list data. [Driver](../numerics/e42_native_four.py) · [Receipt](../numerics/e42_native_four_receipt.json)

```sh
python3 -B papers/investigations-2/05_certificates/numerics/e42_native_four.py \
  --output /tmp/e42_native_four_receipt.json
```
