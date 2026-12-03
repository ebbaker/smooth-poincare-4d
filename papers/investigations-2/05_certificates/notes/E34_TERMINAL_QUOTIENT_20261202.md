# CERT E34 · Terminal quotients at exactly three products

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The freeze records Astra/ultra as lead and GPT-6.2 Sol/ultra for bounded execution. Actual runtime identifies Codex based on GPT-6. The served variant and effort are unavailable. Input checkout `cf64966eb4d2a835fc98a1dacf6ff0387a61a717` plus the signed-bridge B06 and E34 freeze. This fixed E packet checks a rank-two word condition and records a finite computation, with E35 assigned independent replay. [Freeze](../research-progress/handoffs/REQUEST_CERT_E34_TERMINAL_QUOTIENT_20261202.md) · [B06](../../08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge/brainstorm/notes/B06_TERMINAL_QUOTIENT_20261202.md)

**All 1,024 terminal comparisons fail.** There is no path of exactly three signed right products from the ordered CERT E31 endpoint to either exact target, up to arbitrary individual relator conjugation and inversion, interchange, and common free-basis changes. The exclusion allows arbitrary free conjugating words. It applies to the two stated target pairs in rank two, with no stabilization. Unrestricted Andrews–Curtis equivalence, smooth recognition and transport of geometric markings remain open.

## Exact endpoints and basis accounting

Write capitals for inverses in the ordered free basis \((x,y)\). The literal E31 source is `(XXXXXyxxxYxYXYXYxyy,XXXYxxy)`. Targets are \(P_4\), the checked \(K_3\) seed `(XyyyxYYYY,XYxxY)`, and \(\mathrm{AK}(3)\) `(xyxYXY,xxxYYYY)`. The execution replayed all 66 E31 moves from the symmetric native pair, and the 47-move E23 ledger from \(P_4\) to AK. [Ordered E31 ledger](../numerics/e31_ordered_classical_ledger.json) · [E23 receipt](../numerics/e23_k3_control_receipt.json)

Track the two original slot labels through every interchange. Conjugating the updated relator before a product only changes the relative conjugator of the multiplier, and conjugating the multiplier gives the same freedom. If the updated word has been inverted before a product, inverting the result and cyclically moving the left factor to the right puts the operation back in right-product form with reversed multiplier sign. The multiplier's own orientation also changes that sign. Thus all individual inversions and conjugations are represented by arbitrary relative conjugators, one sign per product, and the signed endpoint choices. A common free automorphism commutes with products and carries each individual conjugator to its image. Push all such automorphisms to the source, where they act by one substitution.

For a schedule, update the source exponent rows by its three signed additions to obtain \(R\). If \(S\) is the exponent matrix of the chosen signed target order, the common basis has exponent matrix \(M=R^{-1}S\). All matrices are unimodular. The E32 implementation of the Euclidean Nielsen lift gives the lift of \(M\) and its exact inverse, then checks both compositions. Two lifts of the same matrix differ by a common inner automorphism in rank two. The terminal comparisons use individual conjugacy classes, so one lift covers every possible basis with matrix \(M\). [CERT E19](E19_TWO_ENDED_BASIS_20261129.md) · [CERT E20](E20_AK_HELD_RELATOR_JOIN_20261129.md) · [Kassel–Reutenauer, §3 and Corollary 3.3(a)](https://arxiv.org/pdf/math/0507219#page=17)

## The terminal comparison

Work in the terminal generator basis. For a schedule of slots \(i,j,i\) with \(i\ne j\), put \(W\) equal to the terminal word in slot \(j\), \(T\) equal to the terminal word in slot \(i\), and \(H\) equal to the slot-\(i\) word just before the single slot-\(j\) update. In \(F/\langle\!\langle W\rangle\!\rangle\) the last product gives \(H\sim_\pm T\), since the multiplier dies there. The middle product writes a conjugate of the original slot-\(j\) word or its inverse, times a conjugate of \(H^{\pm1}\), as the identity. This gives \(\operatorname{original}(j)\sim_\pm H\sim_\pm T\). For a schedule with one or two maximal blocks, the last-updated slot has its original signed conjugacy class before the last block. At every product in that block the terminal other slot is held up to signed conjugacy, and its normal closure vanishes in the quotient. Thus \(\operatorname{original}(\mathrm{last})\sim_\pm\operatorname{target}(\mathrm{last})\) is necessary. These exhaust the depth-three slot patterns. The comparison imposes a necessary condition on paths.

### Holding the first \(P_4\) relator

The quotient is exactly \(\langle x,y\mid x^{-1}y^3x=y^4\rangle\). The terminal partner has signed cyclic stable-letter length three, with opposite-turn residues \((2\bmod 3,3\bmod 4)\) on choosing positive \(x\)-degree. Cyclic stable-letter length and these two residues are conjugacy invariants for the degree-one three-letter pattern. Cyclic rotation preserves both turn types, and the HNN slides change their exponents by multiples of the indicated divisors. [Clay–Forester–Louwsma, Remark 2.6, p. 4757](https://mattclay.hosted.uark.edu/Papers/sclbs3.pdf#page=7)

| Original source slot, zero-based | Verified identification and exact applicable premise | Exclusions |
| ---: | --- | ---: |
| 0 | `XXXXXyxxxYxYXYXYxyy` is the literal rotation of E31 step 34 first word `XXyxxxYxYXYXYxyyXXX`. NSV E07 and its independent E10 replay treat this word under every free basis. Of the 128 tags using it here, 96 fail by length and 32 by residues. The latter have \((2,1)\) or \((1,3)\) after choosing positive degree. | 128 |
| 1 | `XXXYxxy` rotates to `YxxyXXX`, the symmetric native \(W_2(y,x)\). NSV E04/E05 compute length five for every transported \(W_2\) partner at a unimodular seam in this quotient. All 128 tags using it here have length five. | 128 |

E01's native trace tests concern the signed free-basis orbit of the symmetric native words. E04/E05 apply that orbit to power-switch itineraries. E07/E10 give the separate exact step-34 result for the changed first slot. E06 reconstructs independent boundary-period data and contributes no word premise. The execution also computes the HNN length and, at length three, the signed turn residues in every tagged basis using E07's cyclic reducer. [E01 K3](../../08_last_circle_proof/01_named_spheres_and_variants/notes/E01_K3_TRACE.md) · [E04](../../08_last_circle_proof/01_named_spheres_and_variants/reviews/E04_WORD_RECONSTRUCTION.md) · [E05](../../08_last_circle_proof/01_named_spheres_and_variants/notes/E05_PIVOT_RIGIDITY.md) · [E06](../../08_last_circle_proof/01_named_spheres_and_variants/reviews/E06_BOUNDARY_RECONSTRUCTION.md) · [E07](../../08_last_circle_proof/01_named_spheres_and_variants/notes/E07_K3_NATIVE_PREFIX.md) · [E10](../../08_last_circle_proof/01_named_spheres_and_variants/reviews/E10_COMMON_PARTNER_AND_PREFIX_REPLAY.md)

### Holding the other terminal relators

In each row \(a,b\) generate the respective cyclic factors. The held word and its inverse map to the identity. The indicated words recovering \(a,b\) also verify surjectivity.

| Target and held word in canonical order | Free-product image | Substitution and check |
| --- | --- | --- |
| \(P_4\), `XYxxY` | \(C_3*C_2\) | \(x=a, y=ba^{-1}\). Then \(x^{-1}y^{-1}=x^2y^{-1}=b\), so the relation maps to \(b^2\). Generators are the images of \(x,yx\). |
| AK, `xyxYXY` | \(C_3*C_2\) | \(x=a^{-1}b, y=ba^2\). Then \(xy=a\) and \(xyx=yxy=b\), so the braid relation holds. Generators are the images of \(xy,xyx\). |
| AK, `xxxYYYY` | \(C_3*C_4\) | \(x=a,y=b\). The relation maps to \(a^3b^{-4}=1\). |

Reduce by combining adjacent powers in the same factor and deleting zero powers. Then cyclically reduce by merging the first and last syllables whenever they occupy the same factor. The free-product conjugacy normal form for cyclically reduced words of length greater than one is their cyclic syllable sequence up to rotation. Length-zero and length-one classes reduce to the identity and classes within the indicated factors, respectively. Both factors are abelian. Taking the least rotation after also including the inverse implements signed conjugacy. An unequal image rules out the required equality in the held quotient.

**E32 tag 97.** This finite-image hit uses \(((0,+1),(1,-1),(0,+1))\), original endpoint order and endpoint inversion mask 1. The common lift is \((Y,x)\), with inverse \((y,X)\). The alternating comparison takes original slot 1, now `yyyXYYx`, against target slot 0, `yyyyXYYYx`, in the quotient holding `XYxxY`. In the indicated \(C_3*C_2\), the least signed cyclic representatives are \((ab)^3(a^2b)^2\) and \((ab)^4(a^2b)^3\), of lengths 10 and 14. Thus this tag fails even by cyclic syllable length. [E32 finite-image receipt](../numerics/e32_three_product_receipt.json)

## Coverage and replay

| Target | Canonical held word | Excluded | Surviving |
| --- | --- | ---: | ---: |
| \(P_4\) | `XyyyxYYYY` | 256 | 0 |
| \(P_4\) | `XYxxY` | 256 | 0 |
| AK | `xyxYXY` | 256 | 0 |
| AK | `xxxYYYY` | 256 | 0 |

Per target, the schedule prefix tree has levels \(1,4,16,64\). Each terminal schedule is checked against eight signed orders. All rows completed with no timeout or word-cap exclusions. The largest raw substitution lengths before free reduction were 373 for \(P_4\) and 762 for AK. The largest reduced lengths were 217 and 484. The caps were 1,024 comparisons, 15,000 symbols per transformed word and 600 seconds. The recorded computation took less than one second using Python 3.10.0 on arm64 macOS. The receipt includes one row per comparison, basis and inverse, lengths, exact fingerprints, source hashes and the empty surviving set.

Eight controls replay three-product routes obtained by reversing an exact target using nonempty whiskers and then changing the source basis. For each held quotient, both an alternating and a two-block control returned the required match, with swapped terminal order and both terminal signs reversed. Four negative controls return different fingerprints. The three projection controls kill the exact held words in both orientations and recover the asserted factor generators. Independent E35 replay is a separate packet. [Driver](../numerics/e34_terminal_quotient.py) · [Receipt](../numerics/e34_terminal_quotient_receipt.json)

```sh
python3 -B papers/investigations-2/05_certificates/numerics/e34_terminal_quotient.py \
  --output /tmp/e34_terminal_quotient_receipt.json
```
