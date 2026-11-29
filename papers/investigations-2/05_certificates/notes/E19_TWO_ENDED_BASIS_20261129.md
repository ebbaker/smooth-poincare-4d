# CERT-E19 · Two-ended search with one change of free basis

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. This bounded E packet inherited the dispatch configuration. The exact serving model and reasoning effort are unavailable. Checkout `7088ed5d4a402e6cf0147008546d658dbb0c2367` with the working E16–E18 inputs. [Driver](../numerics/e19_two_ended_basis.cpp) · [Execution receipt](../numerics/e19_two_ended_basis_receipt.json) · [E16 graph](E16_N2_CONJUGACY_HEIGHT.md) · [E17](E17_AK_TERMINAL_ORBIT_20261129.md) · [E18 replay](../reviews/E18_AK_TERMINAL_BASIS_REPLAY_20261129.md)

**Working finite computation.** The complete E16 component of `P1 = (XyyxYYY,YxxyXXX)` at canonical height 24 and that of `AK(3) = (xyxYXY,xxxYYYY)` at height 18 have disjoint images under the rank-two free-basis orbit key. Both searches exhausted their components and every reached vertex on both sides contributed to the comparison. The tested path consists of an E16 path from P1, one simultaneous free-group automorphism applied to the two relators, and the reverse of an E16 path from AK(3). The respective canonical height bounds are inclusive. The height bound on each side applies in that side’s fixed generator basis.

## Exact orbit key

Use row exponent sums in the basis `x,y`. The two native exponent matrices have determinant of absolute value one. This property survives relator conjugation, inversion, exchange and multiplication, so the ordered exponent matrix \(A\) of every reached pair is unimodular. Substitution by a basis with exponent matrix \(M\) transforms \(A\) to \(AM\). The driver lifts \(A^{-1}\) by Euclidean row operations to the identity. To obtain the free basis it reverses those operations on `(x,y)` as swaps, inversions and multiplication of a basis word by an integer power of the other. It verifies the lifted exponent matrix and the identity exponent matrix of the normalized relator pair.

For each of the eight signed orders of the relators, retain the ordered least cyclic rotations of the normalized words. Take the ASCII-lexicographically least of these eight pairs. With \(P\) the signed permutation of relator rows, the new exponent matrix is \(PA\) and its inverse is \(A^{-1}P^{-1}\). The driver thus uses one Euclidean lift and follows it with the inverse signed permutation of the generators while applying \(P\) to the relator pair. This implements all eight choices while preserving the normalized exponent order \((1,0),(0,1)\).

**Working project argument.** Two lifts of the same rank-two integer basis change differ by an inner automorphism by Nielsen’s kernel theorem. Their actions on each cyclic conjugacy class therefore agree. Suppose an automorphism carries an ordered, oriented pair with exponent matrix \(A\) to one with exponent matrix \(B\), up to coordinatewise conjugacy. The automorphism then has matrix \(A^{-1}B\). Following it by a lift of \(B^{-1}\) gives the same conjugacy classes as a lift of \(A^{-1}\), which proves that the normalized ordered classes agree. Taking the minimum over the eight signed orders makes the key invariant under relator permutation and inversion. Conversely, equality of keys gives a choice of signed order on each side whose normalized pairs agree coordinatewise up to conjugacy. Following the left normalization by the exact inverse of the right yields a common free-group automorphism between these classes. Thus equal keys are equivalent to lying in the same free-basis orbit after the relator identifications. [Kassel–Reutenauer, arXiv:math/0507219v1, proof of Proposition 1.12, PDF p. 11, citing Nielsen](https://arxiv.org/pdf/math/0507219#page=11)

A match would trigger construction of a lift of \(A^{-1}B\) for the selected signed orders. The driver checks both compositions of the proposed basis and inverse on `(x,y)` and checks the two endpoint substitutions by ordered cyclic conjugacy. Each E16 path records signed cyclic words \(R,S\) and a connector \(g\) at every multiplication. For reversal one may take the new representative \(R g S g^{-1}\) and multiply by the inverse of the unchanged representative \(g S g^{-1}\). No equality of orbit keys was found.

## Bounds and replay

The driver reuses the E16 outgoing neighbor rule, including disjoint-axis connectors and the deterministic order. It exhausts or caps the AK component first, storing each distinct key with the first vertex that gives it. It then tests P1 keys as their states are discovered. The state digests use ASCII-sorted canonical pairs in the E16 `first,second` format with one line feed per pair and FNV-1a 64.

| Root | Height | State cap | Discovered and expanded | Frontier | Emissions | State digest |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| AK(3) | 18 | 10,000 | 2,128 | 0 | 69,240 | `d4bd4ad5b270117c` |
| P1 | 24 | 300,000 | 141,740 | 0 | 5,294,768 | `680675a618ecc017` |

The AK vertices yielded 299 distinct exact keys. All 141,740 P1 vertex keys were compared with that set. The run took 24.0333 seconds under a shared six-minute limit. The E16 source used by the driver has SHA-256 `98de70fc82559361951874608202857cc79b85eb0022a043a9890e99e193bede`. The run used Apple Clang 15.0.0 on arm64 macOS 27.0.1. The reverse-edge regression and orbit-key regressions against explicit basis changes and eight fresh normalizations passed. The computation awaits independent replay.

```sh
c++ -std=c++17 -O3 -Wall -Wextra -Wpedantic \
  papers/investigations-2/05_certificates/numerics/e19_two_ended_basis.cpp \
  -o /tmp/sp4-cert-e19-search
/tmp/sp4-cert-e19-search --self-test
/tmp/sp4-cert-e19-search
```

Since the AK component includes its native root, this also covers a single terminal basis change after any P1 path of height at most 24. The result leaves open paths exceeding these bounds, paths with further basis changes among the E16 moves, and paths with stabilization. The primary report of AC equivalence for the symmetric minus word and the smooth 5-ball result for the AK thickening remain the source motivation. The bounded nonintersection gives no smooth recognition of the original minus boundary. [Shehper et al., arXiv:2408.15332v2, §3.3](https://arxiv.org/html/2408.15332v2#S3.SS3) · [Gabai, arXiv:2212.02004v2, Remark 13.5(ii), PDF p. 62](https://arxiv.org/pdf/2212.02004v2#page=62)
