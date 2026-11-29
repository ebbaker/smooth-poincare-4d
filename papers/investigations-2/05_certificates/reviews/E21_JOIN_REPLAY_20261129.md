# CERT-E21 · Independent replay of the two-ended and held-relator joins

29 November 2026 (America/New_York), for Edward B. Baker III, with OpenAI Codex assistance. Frozen E-type non-author packet. Exact serving model and reasoning effort unavailable. Base `7088ed5` with the working E15–E22 inputs. [Frozen replay request](../../../master-2/research-progress/handoffs/REQUEST_M2_COUPLED_REPLAYS_20261129.md) · [C++ replay](../numerics/e21_join_replay.cpp) · [Python word and permutation replay](../numerics/e21_held_replay.py)

**Replayed bounded conclusions.** The complete P1 component at height 24 and AK(3) component at height 18 share no orbit under a single simultaneous rank-two basis change. The capped AK(3) prefix at height 22 contains no member of the native first-relator orbit. Its seven occurrences of the selected common held word have partners distinguished from the P1 partner in a quotient of the free group. The distinction persists through every basis change preserving that signed cyclic held class.

## E19 graph and basis comparison

The replay uses the [E15 neighbor generator](../numerics/e15_n2_replay.cpp) on the two frozen roots. This is separate from E19's E16 engine. Its intersecting-axis case enumerates rotations of the two signed relators based at their common vertex. For disjoint axes the shortest bridge leaves both axes at its endpoints. In this case `R g S g^-1` is cyclically reduced. It has length `|R|+|S|+2|g|`, which bounds the bridge in the canonical height when the unchanged word is included. Multiplication by the inverse of the same conjugate of the unchanged relator yields the reverse edge. The replay exhausted both components, checked unimodularity at every discovery, and matched the sorted state digests. Exporting the two sets from the independent and author drivers gave byte-identical labelled rows (SHA-256 `f7a071bb8c64ceb5d2108bf7e69e7fdfd55bb50289e1977354cf80a0e45b4406`). [E15 graph analysis](E15_N2_ENDPOINT_AND_HEIGHT_REPLAY_20261129.md) · [E19 inputs](../notes/E19_TWO_ENDED_BASIS_20261129.md)

| Root | Height | States expanded | Emissions | State FNV-1a 64 | Distinct basis orbits |
| --- | ---: | ---: | ---: | --- | ---: |
| AK(3) | 18 | 2,128 | 69,240 | `d4bd4ad5b270117c` | 299 |
| P1 | 24 | 141,740 | 5,294,768 | `680675a618ecc017` | 11,475 |

For every pair and each of its eight signed orders, the replay finds a basis of exponent matrix $A^{-1}$, where the ordered relator exponent matrix is $A$. It reduces $A$ to the identity using column operations and postcomposes the corresponding Nielsen substitutions, keeping $A^{-1}$ as the accumulated basis matrix. This lifts by columns in a different reduction order from the E19 row lift. It uses eight independently normalized signed orders, checks every normalized exponent matrix and takes the least pair of oriented cyclic representatives. On reading Kassel–Reutenauer v1, Theorem 3.2 and Corollary 3.3(a) give simultaneous conjugacy of any two ordered bases with the same exponent rows. Their proof of Proposition 1.12 also states the rank-two kernel theorem attributed to Nielsen. It follows that each ordered normalization is independent of the lift. An automorphism with exponent matrix $M$ takes $A$ to $AM$ and produces the same ordered normalization since $M(AM)^{-1}=A^{-1}$. Conversely equal normalized cyclic pairs give a basis equivalence by composing one normalization with the inverse of the other. Taking the eight signed orders permits the relator inversions and interchange. The 141,740 P1 keys had zero hits against the 299 AK keys. [Primary preprint, printed pp. 10 and 15–16](https://arxiv.org/pdf/math/0507219) · [E19 frozen receipt](../numerics/e19_two_ended_basis_receipt.json)

The exclusion concerns one basis change between the recorded height-bounded paths in their respective native bases. Paths with multiple interspersed basis changes, larger height and stabilization remain open.

## E20 exact prefix and native held orbit

I independently listed all reduced connectors in the frozen preorder and applied the cyclic junction tests, preserving the specified order of unchanged index and signed rotations. The graph stopped after 80,000 discovered vertices, 68,748 fully expanded, 11,252 pending and 2,911,164 emitted products. The sorted state FNV-1a 64 was `c507a9972c5fe14d`. All 80,000 ordered pair rows agree in discovery order with the author traversal. [E20 graph and receipt](../notes/E20_AK_HELD_RELATOR_JOIN_20261129.md)

For the native held word $r=x^{-1}y^2xy^{-3}$ the exponent row under a basis $(u,v)$ is minus that of $v$. The primitive row of $v$ has $\ell^1$-norm at most 21 because its image is a nonempty relator with a nonempty partner at height 22. A determinant-positive complement and its negative cover all complements modulo integral multiples of the $v$ row. Replacing $u$ by $v^k u$ leaves $u^{-1}v^2uv^{-3}$ unchanged, so these multiples add no signed cyclic class. The rank-two kernel theorem ensures any other lift of those exponent data gives a conjugate. I selected determinant-one complements by a finite integer scan and used the column lifts. All 560 primitive rows gave exactly the same 40 retained classes of cyclic length at most 21 as the author list. Their intersection with every relator appearing in the prefix is empty. The seven length-seven, exponent-$(0,\pm1)$ direct candidates each have four $x^{\pm1}$ letters, whereas the native held word has two. [E20 frozen receipt](../numerics/e20_ak_join_receipt.json)

## Seven quotient obstructions and E22 stabilizer

From the native source, a nonempty bridge changing the first relator has minimum height $7+2\cdot7+2=23$. The signed-rotation products of height at most 22 therefore determine the common one-move held words for this control. The least by length and then ASCII order is `XXXYxyyxYY`. I recomputed its single source move and each reported path from AK using signed cyclic representatives and ordinary free reduction. The independent pointwise permutation evaluator takes $x=(2\ 3\ 4)$ and $y=(0\ 1\ 2\ 3\ 4)$ with right-to-left composition. It sends the common held word to the identity and $P_1$'s partner to $[0,3,1,2,4]$.

| AK discovery index | Partner | Image in one-line notation |
| ---: | --- | --- |
| 15,148 | `XXYxyxY` | `[4,0,3,1,2]` |
| 15,175 | `XYxYxyy` | `[4,2,0,1,3]` |
| 15,215 | `XXXYxyXyxxY` | `[1,2,4,0,3]` |
| 27,331 | `XYXyXYxyyxY` | `[2,3,1,4,0]` |
| 27,386 | `XXXXyxxYY` | `[2,3,1,4,0]` |
| 27,387 | `XXYYXyyyxYY` | `[3,4,0,1,2]` |
| 39,262 | `XXXyyxYYXYY` | `[2,3,1,4,0]` |

The common class becomes `AbAbABabaBB` in $a=xy,b=y$, where capital letters denote inverses. Its exponent row $(-1,0)$ means a stabilizer has rows $(\varepsilon,0),(k,\delta)$ with $\varepsilon,\delta\in\{1,-1\}$. Use $a\mapsto a^\varepsilon$, $b\mapsto a^k b^\delta$ for these rows. The six $b$-signs are $(+,+,-,+,-,-)$ and the original cyclic $a$-run exponents are $(-1,-1,1,1,0,-1)$. After substitution the gaps are $(k-\varepsilon,-\varepsilon,\varepsilon,\varepsilon,-k,-\varepsilon)$. Each zero gap joins equal signs, so the cyclic length is $10+|k-\varepsilon|+|k|$, even for $\delta=-1$. Length 11 forces $k=0$ or $k=\varepsilon$. The independent word check tested all 44 triples with $|k|\le5$ and found only $(\varepsilon,\delta,k)=(1,1,0)$ preserves the signed cyclic class. The rank-two kernel theorem then gives exactly the inner automorphisms as stabilizer. [E22 calculation](../notes/E22_HELD_STABILIZER_20261129.md)

The permutation map factors through the quotient by the normal closure of the held word. All stabilizing basis changes descend to conjugations in that quotient. Held-relator multiplications also preserve the partner's value there, and partner conjugation and inversion preserve permutation cycle type. The source type $(1,1,3)$ differs from $(5)$ for each of the seven rows. This excludes their held-word joins at any rewrite length and allows arbitrary stabilizing basis changes in those joins. The prefix is capped, and the alternate-word calculation concerns the one selected common class. Smooth recognition of the native minus boundary remains open.

## Reproduction

The replay ran with Apple Clang 15.0.0 and Python 3.10.0 on arm64 macOS. Run these commands from the repository root.

```sh
src=papers/investigations-2/05_certificates/numerics
c++ -std=c++17 -O3 -Wall -Wextra -Wpedantic "$src/e21_join_replay.cpp" \
  -o /tmp/sp4-cert-e21-replay
/tmp/sp4-cert-e21-replay
/tmp/sp4-cert-e21-replay --held-prefix > /tmp/sp4-cert-e21-prefix.csv
/tmp/sp4-cert-e21-replay --held-orbit > /tmp/sp4-cert-e21-orbit.txt
python3 "$src/e21_held_replay.py" /tmp/sp4-cert-e21-prefix.csv \
  /tmp/sp4-cert-e21-orbit.txt "$src/e20_ak_join_receipt.json"
```

With `--two-ended-members` the replay also emits the two sorted sets for direct set comparison. No further graph heights or discovery prefixes were explored.
