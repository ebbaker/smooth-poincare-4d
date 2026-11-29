# CERT-E15 · Independent endpoint and height replay

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. This bounded E execution inherited the lead configuration. The serving model variant and reasoning effort are unavailable. Checkout `7088ed5d4a402e6cf0147008546d658dbb0c2367`. The [E15 request](../research-progress/handoffs/REQUEST_CERT_E15_N2_REPLAY_20261129.md), [E14 receipt](../numerics/e14_n2_receipt.json) and [E16 receipt](../numerics/e16_n2_height_receipt.json) had SHA-256 hashes `ab59a4c0ffa0b75b424421edc438b3850faae23b4104f1ffa6ec173ab43bdd36`, `6788cb62a3a79e06f99be09435a086452237f6bcd5946514214084502461c121` and `14947cf7cec0e2ca4bd96e3574707bae3b406d09cc313336e32d0ed2be78b82f`, respectively.

**Replayed finite computation.** The symmetric presentation $P_1$ for the minus boundary has no path to the native $\mathrm{AK}(3)$ endpoint or any of its signed-generator images in the full rank-two conjugate-product graph at canonical total relator length at most 22. Both engines exhausted the bounds 18, 20 and 22. Both reached 100,000 discovered states at 24 with no target. The height-24 component and the unmarked smooth recognition of the minus boundary remain unresolved.

## Signed endpoints

Use uppercase for inverse letters. Taking left side times inverse right side in the frozen equations gives the following words without free cancellations. The canonical state sorts the ASCII-least signed rotations of the two cyclic words. [Owner equations and convention](../../../master-2/research-progress/handoffs/TO_CERT_N2_EQUIVALENCE_20261129.md)

| Presentation and equations | Ordered words | Canonical state |
| --- | --- | --- |
| $P_1$, $x^{-1}y^2x=y^3$ and $y^{-1}x^2y=x^3$ | `XyyxYYY,YxxyXXX` | `XXXYxxy,XYYxyyy` |
| $\mathrm{AK}(3)$, $xyx=yxy$ and $x^3=y^4$ | `xyxYXY,xxxYYYY` | `XXXyyyy,XYXyxy` |

The original minus convention uses `XyxxYXX` for the second relator, obtained by placing $x^{-1}$ before $yx^2y^{-1}x^{-2}$. Inverting the generator $y$ sends the ordered pair to `XYYxyyy,XYxxyXX`. Invert the first relator and rotate off the prefix `YYY`. Rotate off the prefix `X` of the second relator. This gives the frozen $P_1$ pair. In the first family of Shehper et al., §3.3, the positive-sign choice $x=x^{-2}y^{-1}x^2y$ gives the based word `XXXYxxy` by placing $x^{-1}$ on the left, a rotation of the same second relator. Section 3.3 reports its equivalence to $\mathrm{AK}(3)$. [Original minus convention](../../../investigations-1/07_positive_subcritical_entry/notes/PRESENTATION_SOURCES.md) · [Shehper et al., arXiv:2408.15332v2, §3.3](https://arxiv.org/html/2408.15332v2#S3.SS3)

The eight signed changes of generator labels give four canonical targets. Native matching tests the first row alone. Orbit matching tests all rows. Direct substitution in the ordered words and a separate signed-rotation calculation reproduced all eight images in the E16 receipt.

| Images of $(x,y)$ | Canonical target |
| --- | --- |
| $(x,y)$, $(X,Y)$ | `XXXyyyy,XYXyxy` |
| $(x,Y)$, $(X,y)$ | `XXXYYYY,XYxYXy` |
| $(y,x)$, $(Y,X)$ | `XXXXyyy,XYXyxy` |
| $(y,X)$, $(Y,x)$ | `XXXXYYY,XYxYXy` |

## Edge proof and regression

The exponent-sum rows of the signed start are $(0,-1)$ and $(-1,0)$. Row addition, changes of sign and interchange preserve absolute determinant one. Conjugation preserves each exponent row. Thus any reached relator is nontrivial. The checker tests the determinant of every newly discovered state.

Consider a product $AB$ of independently signed and based representatives of the two cyclic relators, changing the class of $A$ and keeping the class of $B$. In the free Cayley tree use the left group action and right-labelled edges. Basing an element at any vertex on its axis gives a cyclically reduced representative of its oriented cyclic word. Indeed, for a cyclically reduced word the axis is the line of repeated copies of that word, and its translation segment read from another vertex is a rotation. For intersecting axes choose a common vertex $v$ and simultaneously conjugate both factors by $v^{-1}$. The product has the same conjugacy class and is obtained by freely and cyclically reducing a product of signed rotations.

For disjoint axes use their unique bridge from $v$ to $w$, with reduced label $g=v^{-1}w$. Set $R=v^{-1}Av$, $S=w^{-1}Bw$. The same product class now has representative $R g S g^{-1}$. The bridge leaves each axis in a direction different from either direction along that axis. At the $R$ end its first letter differs from $R$'s first letter and the inverse of its last. At the $S$ end its last letter differs from the inverse of $S$'s first letter and from its last. These four tests make the product cyclically reduced with length $|R|+|S|+2|g|$. Including the unchanged relator leaves exactly the bound $2|g|\le H-|R|-2|S|$. This proves the enumeration covers all products. Each emitted product is realized by right multiplication using the chosen representative $S$ or $gSg^{-1}$. The inverse multiplication uses $B^{-1}$. In the bridge case the inverse uses rotations alone. Rotate $R g S g^{-1}$ to $g^{-1}R g S$, then right-multiply by $S^{-1}$ and cyclically reduce to $R$. Thus the full graph is the undirected closure of the rotation-only edge relation at the same height. [E16 edge definition and proof](../notes/E16_N2_CONJUGACY_HEIGHT.md)

For the regression with second relator `y`, free and cyclic reduction of `xyxYXYy` gives `xyxYX`, then `yxY`, then `x`. A rotation-only reverse move from `x,y` can emit at most two letters for its changed relator. A full reverse move inverts `y` to `Y`, conjugates it by `yx` to `yxYXY`, multiplies the first word by this representative and restores `y` by inverse conjugation and inversion. The changed word is `xyxYXY`. The checker confirms availability at height 7 and the height-6 exclusion.

## Enumeration and cutoff

The [independent checker](../numerics/e15_n2_replay.cpp) was written without using either search engine. It uses a stack to reduce words, comparisons of doubled-string windows to canonicalize rotations, and a breadth-first queue indexed by a hash map. It generates reduced connector prefixes recursively and tests their allowed first and last letters before emission. Every newly discovered vertex is reached by the generating edge. At exhaustion all successors of all reached vertices have been generated, so no finite path from the start can leave the recorded set.

The E14 outgoing searches at height 18 both exhausted. Their depth histograms match the receipt entry by entry. The two reached sets are disjoint, and each distinct nonloop arc in either reached set has a reverse arc there. The reverse check covers the emitted arcs from the reached sets, so E16's expanded edge rule was needed to check for missing incoming edges. [E14 mathematical scope](../notes/E14_N2_CYCLIC_SEARCH_20261129.md)

| E14 root | Discovered and expanded | Signed product emissions | Distinct nonloop arcs | Missing reverse arcs |
| --- | ---: | ---: | ---: | ---: |
| $P_1$ | 99 | 2,052 | 224 | 0 |
| $\mathrm{AK}(3)$ | 2,128 | 69,240 | 7,428 | 0 |

The full search found zero native matches and zero signed-orbit matches at every listed level. Complete levels agree with E16 in discoveries, expansions, emissions and the common-format FNV-1a 64 digest of the sorted canonical states. The digest supplies an additional reproducibility check.

| Full height | Status | Discovered | Fully expanded | Pending | Rotation emissions | Bridge emissions | Digest |
| ---: | --- | ---: | ---: | ---: | ---: | ---: | --- |
| 18 | Exhausted | 99 | 99 | 0 | 2,052 | 0 | `5fd0f298a2b3f814` |
| 20 | Exhausted | 945 | 945 | 0 | 26,824 | 0 | `3c9f2e179417c2db` |
| 22 | Exhausted | 21,900 | 21,900 | 0 | 717,792 | 0 | `22434a51deeccec9` |
| 24 | Discovery cap | 100,000 | 97,672 | 2,328 | 3,760,064 | 4,280 | `936061126c2212b1` |

The cap includes the root and stops on the 100,000th discovery. The pending count includes any vertex interrupted during expansion. The replay visits changed indices in ascending order and connectors in ASCII order. E16 visits unchanged indices in ascending order and connectors in `xXyY` order. At 24 E16 fully expanded 97,320 states, with 2,680 pending and 3,754,144 total emissions. The different prefixes at 24 are consequences of the exploration order. The E15 sweep took 15.46 seconds and E16 took 14.24 seconds, each with a single 200-second sweep deadline. Neither engine started height 26 or 28. E16's witness field is null.

This result concerns cyclic length of canonical states under rank-two relator moves with the fixed generators, without stabilization. The signed changes of generator labels were used only to define optional target endpoints. Gabai's Remark 13.5(ii) records Gompf's standard smooth five-ball identification for the Akbulut–Kirby thickening, so a verified native sequence would supply the missing algebra for unmarked recognition through the specified handle model. The bounded replay yields no sequence or marked geometric transport. [Gabai, arXiv:2212.02004v2, p. 62](https://arxiv.org/pdf/2212.02004v2#page=62) · [Actual minus handle model](../notes/E06_PRESENTATION_HANDLES.md)

## Reproduction

The recorded run used Apple Clang 15.0.0 on arm64 macOS 27.0.1. Run from the repository root.

```sh
run_dir=$(mktemp -d)
c++ -std=c++17 -O3 -Wall -Wextra -Wpedantic \
  papers/investigations-2/05_certificates/numerics/e15_n2_replay.cpp \
  -o "$run_dir/replay"
"$run_dir/replay"
```
