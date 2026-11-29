# CERT-E17 · Terminal free-basis changes of AK(3)

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Exact serving variant and reasoning effort are unavailable. Checkout `7088ed5`, using the [frozen E17/E18 request](../research-progress/handoffs/REQUEST_CERT_E17_E18_AK_ORBIT_20261129.md), the [E16 graph](E16_N2_CONJUGACY_HEIGHT.md), and its [height receipt](../numerics/e16_n2_height_receipt.json). [Driver](../numerics/e17_ak_orbit.cpp) · [Receipt with 60 explicit targets](../numerics/e17_ak_orbit_receipt.json)

The complete E16 component at height 22 contains none of the 60 canonical `AK(3)` images in its terminal free-basis orbit at that height. The conclusion concerns one final change of basis after an E16 path, with canonical cyclic height at most 22 throughout the E16 portion and at its endpoint. The minus boundary remains unresolved by this route.

## Enumeration

Use row exponent vectors in the fixed generator order `x,y`. For a basis with image words `(u,v)`, let $M$ have their exponent vectors as rows. Substitution takes any exponent row $b$ to $bM$. The ordered native pair `(xyxYXY,xxxYYYY)` has matrix

```text
A = [ 1 -1 ]       A^-1 = [ 4 -1 ]
    [ 3 -4 ]              [ 3 -1 ]
```

At height at most 22, the sum of the two row $\ell^1$-norms of the substituted pair is at most 22, because a cyclically reduced word has length at least its exponent norm. The driver enumerates all ordered signed row pairs $B$ with that bound and determinant $\pm1$. Each row is nonzero and primitive, so its norm is at most 21 and the gcd of its entries is 1. To lift $M=A^{-1}B$, the driver row-reduces its first column with integer Euclidean steps, fixes the diagonal signs, then clears the upper right entry. Starting with `(x,y)`, it undoes the recorded row operations with Nielsen swaps, inversions and right multiplications by powers of the other basis word. It checks $M$ on the resulting free basis and $B$ on the substituted relators.

The driver cyclically reduces both based substituted words, chooses their least signed rotations, sorts the pair and retains it if its total length is at most 22. The receipt stores a basis, its matrix and both based substituted words for each canonical target. Kassel and Reutenauer's Theorem 3.2 and Corollary 3.3(a) imply that two ordered bases of $F_2$ with the same ordered exponent rows are simultaneously conjugate, by comparison with the Christoffel basis for those rows. Thus all lifts of the same $M$ give the same two cyclic classes. The specified passages were read in arXiv v1 on 29 November. [Kassel–Reutenauer, §3, preprint pp. 16–17](https://arxiv.org/pdf/math/0507219#page=16)

## Results and replay

The driver tested 2,376 ordered matrices for $B$. The cyclic length bound retained 120 matrices, yielding 60 distinct canonical pairs. All omitted heights have zero targets.

| Total cyclic height | 13 | 15 | 16 | 17 | 19 | 20 | 21 | 22 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Distinct canonical targets | 4 | 8 | 8 | 4 | 12 | 4 | 12 | 8 |

The driver invokes the frozen E16 traversal at height 22 with an empty stop list so that a target match cannot interrupt component exhaustion. It verifies all 21,900 E16 states were expanded, 717,792 emissions were made, and the sorted state digest equals `22434a51deeccec9`. Testing the 60 canonical targets against this state set gave zero intersections. E18 independently reconstructed the same 60 target pairs and confirmed the empty intersection. The SHA-256 of the ASCII-sorted target pairs serialized as `first,second` followed by a line feed is `b43fbcbb2f20866870213852556087c48d897cd3c6d86347d1f8e6b71c0d0a7d`.

From the repository root, build with C++17. The recorded run used Apple Clang 15.0.0 on arm64 macOS 27.0.1.

```sh
c++ -std=c++17 -O3 -Wall -Wextra -Wpedantic \
  papers/investigations-2/05_certificates/numerics/e17_ak_orbit.cpp \
  -o /tmp/sp4-cert-e17-orbit
/tmp/sp4-cert-e17-orbit
```
