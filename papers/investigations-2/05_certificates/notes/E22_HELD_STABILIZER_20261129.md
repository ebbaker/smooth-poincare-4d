# CERT-E22 · Free-basis stabilizer of the shared held relator

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E dispatch inherited its configuration. Exact serving model and reasoning effort are unavailable. Base `7088ed5d4a402e6cf0147008546d658dbb0c2367` with the working E20 receipt (SHA-256 `066631b64b3d2b0bbbb2799b4b1748e64bf5b65dfed57c4a04a94d9d4b2af36e`). [E20 input](../numerics/e20_ak_join_receipt.json) · [E22 checker](../numerics/e22_held_stabilizer.py) · [E22 receipt](../numerics/e22_held_stabilizer_receipt.json)

**Working project argument and finite check.** The stabilizer in `Aut(F₂)` of the unoriented cyclic class of `R = XXXYxyyxYY` is precisely `Inn(F₂)`. In the quotient by the normal closure of `R`, the P1 partner `YxxyXXX` is separated up to conjugacy and inversion from all seven AK partners in the E20 receipt. Consequently none of the seven shared-word comparisons can join by held-relator multiplications and a free-basis change that preserves that shared class.

## Exact stabilizer

Put `a=xy` and `b=y`, so `x=ab⁻¹`. Uppercase denotes the inverse of a lowercase letter throughout. In the new basis the cyclically reduced word is `AbAbABabaBB` with exponent row `(-1,0)`. An automorphism preserving the signed cyclic class of `R` has generator exponent rows `(ε,0),(k,δ)`, with `ε,δ ∈ {1,-1}` and `k ∈ ℤ`. A lift of these rows is
\[
 a\longmapsto a^\varepsilon,\qquad
 b\longmapsto a^k b^\delta.
\]
This is a free-basis change for every pair of signs and every integer \(k\), by successive generator sign changes and multiplication of one generator by a power of the other. All lifts of the same rows differ by an inner automorphism in rank two, so considering this lift for each matrix covers the full stabilizer. [Kassel–Reutenauer, arXiv:math/0507219v1, proof of Proposition 1.12, PDF p. 11, citing Nielsen](https://arxiv.org/pdf/math/0507219#page=11)

Index the six cyclic gaps between successive `b` letters by their triples \((s_i,r_i,s_{i+1})\) in \(b^{s_i}a^{r_i}b^{s_{i+1}}\). From the first lowercase `b` the triples are
\[
(+1,-1,+1),\quad (+1,-1,-1),\quad (-1,1,+1),\quad
(+1,1,-1),\quad (-1,0,-1),\quad (-1,-1,+1).
\]
After substitution, the run exponent is \(\varepsilon r_i+k(s_i+s_{i+1})/2\). A positive next letter contributes \(k\) before it and a negative previous letter contributes \(-k\) after it. Each gap between opposite signs keeps a nonzero exponent because its shear coefficient is zero. Any gap that vanishes between equal signs leaves two identically signed `b` letters. After cyclic reduction all six `b` letters therefore survive, and the cyclic length is exactly
\[
10+|k-\varepsilon|+|k|.
\]
In particular the fifth gap gives \(|k|\le5\) for length 11, and the exact formula gives \(k=0\) or \(k=\varepsilon\). The checker independently substitutes all 44 lifts with \(|k|\le5\) and verifies the length formula. For the eight that preserve length, it compares the least ASCII rotation across the word and its inverse.

| ε | δ | k | Signed cyclic representative of the image |
| ---: | ---: | ---: | --- |
| 1 | 1 | 0 | `ABAbaBaBabb` |
| 1 | 1 | 1 | `ABAbaBBabab` |
| 1 | −1 | 0 | `ABABAbaBabb` |
| 1 | −1 | 1 | `ABBAbaBabAb` |
| −1 | 1 | −1 | `ABBAbAbaBab` |
| −1 | 1 | 0 | `ABABAbbaBab` |
| −1 | −1 | −1 | `ABABabaBAbb` |
| −1 | −1 | 0 | `ABAbbaBaBab` |

Only the identity lift yields the original representative `ABAbaBaBabb`. Every inner automorphism preserves it, which gives the asserted exact stabilizer.

## Quotient comparison

Use the homomorphism into \(S_5\) with \(x=(2\ 3\ 4)\), \(y=(0\ 1\ 2\ 3\ 4)\), multiplying permutations by right-to-left composition. Direct evaluation gives \(R\mapsto 1\). The P1 partner maps to a 3-cycle, of full cycle type \((1,1,3)\), and each of the seven AK partners maps to a 5-cycle, of type \((5)\).

| E20 discovery index | AK partner |
| ---: | --- |
| 15148 | `XXYxyxY` |
| 15175 | `XYxYxyy` |
| 15215 | `XXXYxyXyxxY` |
| 27331 | `XYXyXYxyyxY` |
| 27386 | `XXXXyxxYY` |
| 27387 | `XXYYXyyyxYY` |
| 39262 | `XXXyyxYYXYY` |

The homomorphism factors through \(F_2/\langle\!\langle R\rangle\!\rangle\). Multiplication by a conjugate of \(R^{\pm1}\) leaves a partner image unchanged, and conjugation or inversion preserves its cycle type. All allowable free-basis changes here are inner, so they preserve the cycle type as well. This separates the seven partners for arbitrary held-relator multiplication sequences, without a rewrite height or length limit. The `S5` witness settles all seven and there are zero rewrite survivors. The frozen comparison concerns these seven states from E20's capped AK discovery and this one chosen held word.

From the repository root, run the independently written checker below. It reads the seven actual states from E20 and recomputes the stabilizer and permutation words. The measured run was 0.036 seconds. A replay by another reader and Lean formalization are pending.

```sh
python3 papers/investigations-2/05_certificates/numerics/e22_held_stabilizer.py
```
