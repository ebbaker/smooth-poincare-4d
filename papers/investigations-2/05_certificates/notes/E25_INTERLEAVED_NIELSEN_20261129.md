# CERT-E25 · Interleaved Nielsen changes at cyclic heights 26 and 24

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E execution under Master-2 B09 at checkout `7088ed5d4a402e6cf0147008546d658dbb0c2367` with the working E16, E19 and E23 inputs. The exact serving model variant and reasoning effort are unavailable. [Frozen request](../../../master-2/research-progress/handoffs/REQUEST_M2_EXTERIOR_AND_INTERLEAVED_JOIN_20261129.md) · [Driver](../numerics/e25_interleaved.cpp) · [Ledger expansion](../numerics/e25_interleaved.py) · [Receipt](../numerics/e25_interleaved_receipt.json) · [Non-author replay](../reviews/E27_INTERLEAVED_AND_HELD_REPLAY_20261129.md)

**Bounded computation.** The directed searches from the native symmetric \(P_1\) and \(\mathrm{AK}(3)\) exhausted their respective queues at total cyclic heights 26 and 24. The 226,549 native keys and 157,146 AK keys are disjoint, even allowing any single rank-two free-basis change at the meeting point. The AK side contains all 407 target keys from E19 and E23 and 156,739 additional keys. Sampled paths on both sides have a strict intervening Nielsen decrease and use products that change both original relators. The native recognition link remains open.

## Graph and scope

Use \(F(x,y)\) with capitals for inverse letters and exact ordered input pairs \(P_1=(\mathtt{XyyxYYY},\mathtt{YxxyXXX})\) and \(\mathrm{AK}(3)=(\mathtt{xyxYXY},\mathtt{xxxYYYY})\). Shehper et al. report the \(n=2\) equivalence for the rotation \(\mathtt{XXXYxxy}\) of the second \(P_1\) relator. Gabai records the AK thickening identification in Remark 13.5(ii). [Shehper et al., arXiv:2408.15332v2, §3.3](https://arxiv.org/html/2408.15332v2#S3.SS3) · [Gabai, arXiv:2212.02004v2, PDF p. 62](https://arxiv.org/pdf/2212.02004v2#page=62)

Canonicalize by cyclic reduction, independent relator inversion and rotation, and interchange as in E16. Take the ASCII-least pair among the canonical images under the eight signed permutations of the generators. In this quotient try the four right Nielsen substitutions in this order:

\[
 (x,y)\mapsto (xy,y),\quad (xY,y),\quad (x,yx),\quad (x,yX).
\]

Left multiplication of an affected generator is obtained from the corresponding right multiplication by simultaneous conjugation by the multiplying letter. Conjugating these four moves by a signed generator permutation thus gives the same moves on cyclic classes. The twist inverses are in the list. Equal-height edges are undirected on the signed-generator quotient.

At the root and after each product, run a breadth-first search of the current equal-height plateau in the displayed twist order, ignoring increases. At the first strict decrease, descend and restart the plateau search. If the equal-height queue empties, retain its ASCII-least state as representative and use every pair on that terminal plateau as a product departure point. Run a breadth-first search of the resulting directed graph. From each departure pair use the E16 signed conjugate products \(RgSg^{-1}\), including the empty connector, in E16 order. The side bound applies to the raw cyclic pair, before descent. Length is the sum of the two cyclically reduced lengths. The search covers every terminal plateau exit under this first-decrease rule. Basis images above a terminal plateau, intermediate plateaux discarded by the rule, and stabilization are outside its product graph. This graph definition requires only the stated deterministic algorithm. [E16 edge rule and proof](E16_N2_CONJUGACY_HEIGHT.md)

At every discovery use the E19 exact free-basis orbit key. Lift the inverse of the unimodular exponent matrix by rank-two Nielsen operations and take the least normalized ordered cyclic pair over the eight signed relator orders. The kernel of abelianization on \(\operatorname{Aut}(F_2)\) consists of the inner automorphisms, which preserve cyclic classes. The key comparison therefore allows any middle free-basis change between retained pairs. The searches run outward from both endpoints. Reversal of an AK route reverses its basis directions and its products. [E19 exactness proof](E19_TWO_ENDED_BASIS_20261129.md) · [Kassel–Reutenauer, arXiv:math/0507219v1, PDF pp. 14–15](https://arxiv.org/pdf/math/0507219#page=14)

## Exhausted searches

Each side had caps of 250,000 discoveries, 15,000,000 emissions and 170 seconds, with a combined 355-second traversal limit. Both queues exhausted without reaching a cap. Emissions include repetitions and loops. The reported maximum raw height equals the side’s bound. The digests are FNV-1a 64 of ASCII-sorted pairs serialized as `first,second` followed by one line feed.

| Root | Height | Discovered and expanded | Exact keys | Plateau exits | Emissions | Maximum product depth |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| \(P_1\) | 26 | 226,549 | 226,549 | 240,908 | 10,725,502 | 62 |
| \(\mathrm{AK}(3)\) | 24 | 157,146 | 157,146 | 170,333 | 7,313,486 | 24 |

| Root | Largest plateau | Representative digest | Exact-key digest | Keys in old target union | Keys outside |
| --- | ---: | --- | --- | ---: | ---: |
| \(P_1\) | 8 | `8141bd0318761c5d` | `7b8c40304caabca6` | 0 | 226,549 |
| \(\mathrm{AK}(3)\) | 7 | `a09c4a8af4b799f9` | `af5fb8d203f96ec9` | 407 | 156,739 |

The old union comes from the AK and \(K_3=(\mathtt{XyyyxYYYY},\mathtt{XYxxY})\) fixed-generator height-18 components, whose prior state counts and digests were verified. Carreras’s Theorem 4 and E23 realize separate equivalences from \(K_3\) to AK(3). This traversal starts directly from AK. [E19](E19_TWO_ENDED_BASIS_20261129.md) · [E23](E23_K3_POSITIVE_CONTROL_20261129.md) · [Carreras, arXiv:2607.23611, PDF p. 4](https://arxiv.org/pdf/2607.23611#page=4)

## Exact routes and replay

The receipt gives the normalizations, signed substitutions, product witnesses and exact ordered based pairs after each elementary operation. It uses inversion, single-letter conjugation, interchange, right multiplication and explicit common basis substitution. Substitution records give both generator images and both inverse images, and the checker tests the compositions by free reduction. Original relator labels travel through interchanges and basis substitutions.

| Root and zero-based discovery | Retained pair | Products | Cyclic peak | Based peak |
| --- | --- | ---: | ---: | ---: |
| AK 1, first beyond prior keys | `(XXXXYXyxyXyyy,XXXXyyy)` | 1 | 20 | 20 |
| AK 456, intervening strict descent and both labels changed | `(XXXYXYXyXXyyy,XXYYXXyyy)` | 2 | 22 | 26 |
| AK 1,110, product from a nonleast plateau pair | `(XXXXYYYxYxy,XXXYYYxYxxyXy)` | 2 | 24 | 26 |
| AK 157,139, first at depth 24 | `(XXXYXXyXY,XYXYYxYxyyxyy)` | 24 | 24 | 32 |
| \(P_1\) 3,496, intervening strict descent and both labels changed | `(XXYXyxxy,XXYxyxYYxyy)` | 3 | 20 | 23 |
| \(P_1\) 226,547, first at depth 62 | `(XXXXXYXXY,XXYXyxyyyyXYXYYYY)` | 62 | 26 | 35 |

At AK 456 the initial basis substitution is \((Y,x)\) and the resulting canonical pair is \((\mathtt{XXXXYYY},\mathtt{XYxYXy})\). The first product uses \(R=\mathtt{XYxYXy}\), \(S=\mathtt{YYXXXXY}\) and the empty connector, giving raw height 18. The twist \((x,yX)\) lowers it to 17 and gives \((\mathtt{XXXYYxxYY},\mathtt{XXXYxYxY})\). The second product uses \(R=\mathtt{XXXYxYxY}\) and \(S=\mathtt{YYXXXYYxx}\) with the empty connector. The signed permutation \((y,X)\) then gives the recorded pair. The replaced original relators are \(\mathtt{xyxYXY}\) and \(\mathtt{xxxYYYY}\), in that order.

```sh
python3 -B papers/investigations-2/05_certificates/numerics/e25_interleaved.py --output /tmp/sp4-e25.json
python3 -B papers/investigations-2/05_certificates/numerics/e25_interleaved.py --replay /tmp/sp4-e25.json
```

The run took 93.51 seconds including compilation, using Apple Clang 15.0.0 and Python 3.10.0 on arm64 macOS 27.0.1. The receipt gives the input and driver hashes. The E16 reverse-edge and E19 orbit regressions ran before enumeration. E27 independently reproduced both discovered sets and replayed the sample routes. This comparison leaves the reported \(P_1\)-to-AK equivalence and geometric marking transport open.
