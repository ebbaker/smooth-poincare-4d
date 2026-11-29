# CERT-E26 · Native radius two and higher held-relator comparisons

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E dispatch inherited its configuration. Exact serving model variant and reasoning effort are unavailable. Base `7088ed5d4a402e6cf0147008546d658dbb0c2367` with working E16, E18, E20 and E23 inputs. [Search and elementary expansion](../numerics/e26_held_join.py) · [Receipt](../numerics/e26_held_join_receipt.json)

**Finite computation and elementary endpoint ledgers.** The two-product native ball and six AK(3) or $K_3$ search prefixes give 319 distinct shared-relator partner comparisons. Finite permutations exclude 318 while holding the shared class fixed in the native generators. One $K_3$ comparison survives the permutation test through degree nine and the held-relator search through cyclic height 54. CERT-E28 [separates that pair by two independent quotients](E28_LAST_HELD_WORD_20261129.md). The unrestricted $P_1$ chain and smooth recognition of the minus boundary remain open.

## Fixed generators and bounded search

With capitals for inverses, use the exact ordered pairs $P_1=$ `(XyyxYYY,YxxyXXX)`, $\mathrm{AK}(3)=$ `(xyxYXY,xxxYYYY)` and $K_3=$ `(XyyyxYYYY,XYxxY)`. Shehper et al. report the $P_1$ equivalence in §3.3, with `XXXYxxy` as the second word. That is a rotation of `YxxyXXX`. The separate $K_3$ chain to AK(3) is due to Carreras and has a project elementary replay in E23–E24. [Shehper et al., arXiv:2408.15332v2, §3.3](https://arxiv.org/html/2408.15332v2#S3.SS3) · [Carreras, arXiv:2607.23611, Theorem 4, p. 4](https://arxiv.org/pdf/2607.23611#page=4) · [Project control](E23_K3_POSITIVE_CONTROL_20261129.md)

Use the E16 graph of sorted pairs of least ASCII signed cyclic rotations. One edge replaces a relator by a product of signed conjugates and keeps the other relator class. Enumerate both overlapping axes, represented by signed rotations with empty connector, and disjoint axes connected by a reduced bridge. E16 fixes the neighbor order. Height is the sum of the two cyclic lengths. Keep the generators fixed throughout. [E16 graph and completeness at each vertex](E16_N2_CONJUGACY_HEIGHT.md)

Exhaust the $P_1$ radius-two ball of cyclic height at most 26. The counts by minimum product depth are 1, 900 and 5,214. The 901 expanded vertices emitted 79,704 products. The 6,115 discoveries have state digest `ac3aeba82d140de6` and contain 5,458 distinct signed cyclic classes. The 5,214 depth-two vertices are included in the join queries.

For each of the two target roots, traverse up to 100,000 discoveries at each of the heights below, including the frontier reached at the cap. Each run has its own 360-second limit. An incidence is an occurrence of an equal canonical word between a native vertex and one target discovery. The state digests are FNV-1a 64 of ASCII-sorted canonical pairs serialized as `first,second` with a line feed.

| Root | Height | Fully expanded | Emissions | State digest | Shared classes | Incidences |
| --- | ---: | ---: | ---: | --- | ---: | ---: |
| AK(3) | 24 | 50,928 | 2,641,216 | `0b15e4e3ff95290f` | 16 | 302 |
| AK(3) | 26 | 65,706 | 3,557,508 | `59363fe9121b14ac` | 3 | 3 |
| AK(3) | 28 | 20,405 | 1,625,708 | `135261f47ad6cc44` | 2 | 2 |
| $K_3$ | 24 | 81,532 | 4,036,254 | `214261fd8f01a81f` | 16 | 22 |
| $K_3$ | 26 | 28,956 | 1,864,877 | `df669fe12293183a` | 2 | 2 |
| $K_3$ | 28 | 8,455 | 892,500 | `53481e6572690818` | 0 | 0 |

Deduplication by the ordered triple `(held, native partner, target partner)` gives 319 comparisons across 31 shared classes. In 276 comparisons the native endpoint has two changed relator classes. Three comparisons repeat E20 triples and 316 are new to this packet. Search prefixes at different heights can differ in their order and discoveries. The receipt records all incidences by source and target discovery indices and the explicit permutation witnesses on the deduplicated triples.

## Promoted endpoints and explicit operations

The based endpoints in this table preserve the slots of their exact ordered roots. The receipt gives every inversion, conjugation by one of `xXyY`, and right multiplication by the unchanged relator, with freely reduced words after each move. The three ledgers from $P_1$ use 48, 55 and 33 elementary moves, respectively. The corresponding ledgers from the target roots use 149, 47 and 73 moves. No interchange is used in any of these six ledgers.

| Shared class | Endpoint from $P_1$ | Endpoint from target root | Zero-based native and target indices |
| --- | --- | --- | --- |
| `XXyyyxYxYYYxY` | `(XXyyyxYxYYYxY,XXyxyyxYYYxY)` | `(XXyyyxYxYYYxY,XyXyXyXyyyy)` | 4838 and AK(3) height 24, 67557 |
| `XXXYxYYYxyyyyyyXYxy` | `(XYYxyyy,XXXYxYYYxyyyyyyXYxy)` | `(XXyyyXYxy,XXXYxYYYxyyyyyyXYxy)` | 5656 and AK(3) height 28, 51210 |
| `XXXYxxxYXXyxxxyyyXY` | `(XXXYxxxYXXyxxxyyyXY,XXXYxxy)` | `(XXXYxxxYXXyxxxyyyXY,XXyxy)` | 1961 and $K_3$ height 24, 34509 |

The first row changes both native relators. From the canonical $P_1$ vertex `(XXXYxxy,XYYxyyy)`, retain `XYYxyyy` and multiply `XXYxxyX` by `yyyXYYx` to give cyclic product `XYxxyXyyyXYY`. The next canonical pair is `(XXyxyyxYYYxY,XYYxyyy)`. Retain `XXyxyyxYYYxY` and multiply `XyyxYYY` by `yyxYYYxYXXyx` to give cyclic product `yyxYxYYYxYXXy`. Its signed cyclic class gives the first row. The AK path to the matching target pair uses eight products. Both first-row partners are outside E20’s comparison with `XXXYxyyxYY`. [E20 scope](E20_AK_HELD_RELATOR_JOIN_20261129.md)

## Conjugacy tests and candidate rewrites

For a shared word $h$, take the quotient $F(x,y)/\langle\!\langle h\rangle\!\rangle$. A move on the partner by a conjugate of $h$ or $h^{-1}$ preserves its quotient value. Partner conjugations and inversions preserve its quotient conjugacy class up to inversion. Thus a homomorphism sending $h$ to identity and the partners to different cycle types precludes the indicated held join at every height.

For each $d=2,\ldots,7$, test one lexicographically first representative of each cycle type for $x$ and all permutations for $y$ in $S_d$. Simultaneous conjugation takes every assignment to one of these. When the cycle types agree, also test signed conjugacy inside the generated subgroup by closing the two signed partner images under conjugation by the generator images. Stop testing a pair when it separates. The 317 separations in this pass all use different cycle types. The first separating degrees 4, 5, 6 and 7 account for 12, 288, 3 and 14 comparisons respectively. [Finite permutation code](../numerics/e26_finite.py)

For the first promoted pair, send $x$ to `[0,1,2,4,5,3]` and $y$ to `[1,2,3,4,5,0]` in $S_6$. These are zero-based one-line permutations composed right to left. The held word maps to identity, and the native and AK partners have cycle types $(1,1,4)$ and $(2,2,2)$.

The second and third promoted pairs are the two survivors of the degree-seven pass. Each was searched again with its held class fixed and the source partner as the start. The component sizes at heights 32, 38, 44, 50 and 54 are $(1,4,47,1344,12509)$ for the AK pair and $(2,5,54,1653,15613)$ for the $K_3$ pair. All ten frontiers emptied without reaching the respective target partner. At height 54 the digests are `b1c58bb7699eaf04` and `677f3c6f091d3cc6` respectively.

The second pair separates in $S_8$. Use $x\mapsto$ `[0,2,3,4,5,6,7,1]` and $y\mapsto$ `[1,6,3,0,5,7,4,2]`. The held word maps to identity and the native and AK partners have cycle types $(1,3,4)$ and $(8)$. The $K_3$ pair survives all 887,040 degree-eight and 10,886,400 degree-nine assignments in the stated enumeration, including the signed subgroup test. Only 194 and 480 assignments, respectively, send the held word to identity. CERT-E28 supplements this finite permutation comparison with a separate quotient test.

These results concern the stated native radius, target discovery prefixes and shared class held fixed in the specified basis. They leave open AC chains that change that class, use other vertices or stabilize. None of the endpoint ledgers connects the original native pair to AK(3).

## Reproduction

The receipt records the frozen input hashes and the arm64 macOS Apple Clang 15.0.0 and Python 3.10.0 toolchain. Run from the repository root. Non-author replay is separate from this producing run.

```sh
python3 -B papers/investigations-2/05_certificates/numerics/e26_held_join.py
```
