# CERT-E18 · Independent replay of the terminal basis test

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. This E execution inherited the lead configuration. Exact serving model variant and reasoning effort are unavailable. Checkout `7088ed5d4a402e6cf0147008546d658dbb0c2367`. The [frozen request](../research-progress/handoffs/REQUEST_CERT_E17_E18_AK_ORBIT_20261129.md) and [E15 component engine](../numerics/e15_n2_replay.cpp) have SHA-256 hashes `07ad1cb82fb51d734a3820c44f1fe985ffb1260b5ced0f7e0032c130011ec236` and `4773cd470832c7e95ff55cc023856067646113022546c1fce372696a4e979fcb`, respectively.

**Replayed finite computation.** None of the 60 canonical states in the free-basis orbit of the ordered AK(3) words at canonical total length at most 22 belongs to the 21,900-state component of the symmetric $P_1$ presentation at that height. In particular, a rank-two E16 path of canonical height at most 22 followed by one final free-basis change cannot reach AK(3). The unmarked smooth recognition question remains open.

## Candidate completeness and word lifts

The ordered relators `xyxYXY,xxxYYYY` have exponent rows $(1,-1)$ and $(3,-4)$. Write $A$ for their matrix. Write $M$ for the matrix whose rows record the images of $x$ and $y$ under substitution. An exponent row $(a,b)$ transforms to $aM_1+bM_2$, so the ordered exponent matrix of the substituted relators is $B=AM$. The code therefore uses $M=A^{-1}B$. If the rows of $B$ are $r,s$, the rows of $M$ are $4r-s,3r-s$. The checker recomputes the exponent sums from the substituted free words for every candidate and checks that they equal $r,s$ in this order.

The absolute determinant of $B$ is one, and the sum of the two row $\ell_1$ norms is bounded above by the canonical height. Cyclic reduction and rotation preserve each exponent row, while inversion and relator interchange preserve the sum of its norms. Consequently every eligible ordered substitution yields one of the enumerated $B$. Both rows are nonzero. Their entries belong to $[-21,21]$ at height 22, since each other row contributes at least one unit to the bound.

The independent checker row-reduces $M$ to the identity using the Euclidean algorithm on the first column. Unimodularity gives diagonal entries of absolute value one after the lower left entry vanishes. Sign changes and one more row addition complete the reduction. The checker reverses the operations on the free basis $(x,y)$, using interchange, inversion and $u_i\mapsto u_i u_j^k$ for the signed integer row additions. These maps preserve a free basis, and the checker verifies the exponent matrix of the resulting words. It substitutes the resulting basis in the native ordered AK words, freely reduces and canonicalizes both cyclic words, then tests their canonical total length.

For rank two, each ordered integer basis has a corresponding Christoffel basis lifting it. All free bases with those exponent rows are simultaneous conjugates of this basis. This is the consequence of Kassel–Reutenauer, Theorem 3.2 and Corollary 3.3(a), checked in the primary paper. Thus the checker may use its Euclidean lift, since simultaneous conjugation of the generator images simultaneously conjugates both relator images and preserves their canonical state. The inverse of any terminal change is also a free-basis change. An E16 state that could be carried to AK(3) must therefore belong to the enumerated orbit. [Kassel–Reutenauer, arXiv:math/0507219v1, §3](https://arxiv.org/pdf/math/0507219#page=16)

## Exact comparison

The checker processed 2,376 exponent matrices. Of these, 120 produced eligible canonical pairs, yielding the following distinct counts. The four height-13 targets equal the four E15 signed-permutation targets.

| Canonical height | 13 | 15 | 16 | 17 | 19 | 20 | 21 | 22 | Total |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Distinct targets | 4 | 8 | 8 | 4 | 12 | 4 | 12 | 8 | 60 |

The full list and an explicit Euclidean basis lift per target are emitted by the [independent checker](../numerics/e18_ak_orbit_replay.py). All 60 canonical pairs agree individually with the [E17 receipt](../numerics/e17_ak_orbit_receipt.json). Sorted in ASCII order and serialized as `first,second` followed by LF per pair, the list has SHA-256 `b43fbcbb2f20866870213852556087c48d897cd3c6d86347d1f8e6b71c0d0a7d`.

A temporary C++ driver exhausts the frozen E15 search at height 22. It emits the actual canonical states. The checker recovers 21,900 distinct states and the independently recorded sorted-state FNV-1a 64 digest `22434a51deeccec9`. Exact set intersection with the 60 targets is empty. This test concerns a single terminal basis change. With changes interspersed along a path, earlier canonical heights can change. [E15 replay](E15_N2_ENDPOINT_AND_HEIGHT_REPLAY_20261129.md)

The reproduction used Python 3.10.0 and Apple Clang 15.0.0 on arm64 macOS 27.0.1. Run from the repository root.

```sh
python3 papers/investigations-2/05_certificates/numerics/e18_ak_orbit_replay.py
```
