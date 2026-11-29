# CERT-E27 · Independent replay of interleaved and held-relator searches

29 November 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex assistance. The fixed-input E packet inherited the lead's configuration. The serving model variant and reasoning effort are unavailable. Working base `7088ed5d4a402e6cf0147008546d658dbb0c2367` plus the working E15, E19–E21, E25 and E26 inputs. Both producing drivers were rerun and their receipts agreed after removing measured timings. [Frozen source and target](../../../master-2/research-progress/handoffs/REQUEST_M2_EXTERIOR_AND_INTERLEAVED_JOIN_20261129.md) · [E25 input](../numerics/e25_interleaved_receipt.json) · [E26 input](../numerics/e26_held_join_receipt.json) · [Independent replay receipt](../numerics/e27_replay_receipt.json)

**Replayed finite bounds.** The two E25 interleaved searches exhaust their respective reduced graphs and have disjoint exact free-basis keys. The E26 native radius-two ball and six ordered target prefixes give 319 distinct held-relator comparisons. All six promoted endpoint ledgers and all 318 recorded permutation obstructions replay exactly. The last comparison survived the E26 permutation enumeration through degree nine and the independently reconstructed held search through height 54. E28 gives its separate quotient obstruction. The native $P_1$-to-AK(3) chain and smooth recognition of the native minus boundary remain open. [E26](../notes/E26_HIGHER_HELD_JOINS_20261129.md) · [E28 replay](E28_HELD_CLASS_TWO_REPLAY_20261129.md)

## E25 · Disjoint exact keys and worked routes

The replay uses the ordered rank-two inputs `(XyyxYYY,YxxyXXX)` and `(xyxYXY,xxxYYYY)` with capitals denoting inverse letters. The reported $P_1$-to-AK(3) equivalence motivates the search. The known smooth 5-ball AK thickening would supply the target for unmarked recognition from a completed applicable move chain. [Shehper et al., §3.3](https://arxiv.org/html/2408.15332v2#S3.SS3) · [Gabai, Remarks 13.5(ii), PDF p. 62](https://arxiv.org/pdf/2212.02004v2#page=62)

The independent C++ driver reuses the non-author E15 free-word primitives and E21 Euclidean column lift. It constructs signed cyclic representatives, enumerates overlapping-axis products and disjoint-axis bridges, and runs its own equal-height basis-twist breadth-first scan. At each raw product it minimizes over the eight signed generator maps, takes the first strict descent in the specified four-twist breadth-first order, repeats when a descent occurs, and otherwise chooses the least pair on the exhausted equal-height plateau. It emits products from every equal-height exit of each retained representative. The independent E25 product scan uses a different connector order. Full component reachability is independent of this order because each expansion and both queues finish. At traversal stops the driver computes the distinct exact keys and intersects the two actual sets. FNV-1a 64 digests serve as comparisons with the producing run. [Independent driver](../numerics/e27_graph_replay.cpp) · [E15 primitives](../numerics/e15_n2_replay.cpp) · [E21 basis lift](../numerics/e21_join_replay.cpp)

| Root | Raw cyclic bound | Discovered and expanded | Product emissions | Representative digest | Exact-key digest |
| --- | ---: | ---: | ---: | --- | --- |
| $P_1$ | 26 | 226,549 | 10,725,502 | `8141bd0318761c5d` | `7b8c40304caabca6` |
| AK(3) | 24 | 157,146 | 7,313,486 | `a09c4a8af4b799f9` | `af5fb8d203f96ec9` |

The 250,000-state, 15,000,000-emission and 175-second per-side caps were inactive in this replay. Each side had one distinct key per representative. The previous AK(3) and $K_3$ height-18 union independently regenerates all 407 keys with digest `da9bf2f77b8310d0`. All 407 appear on the E25 AK side and zero on the native side. The AK side adds 156,739 keys beyond that earlier union. Exactness of the keys uses Nielsen's rank-two abelianization kernel theorem. Lifts with the same integer matrix differ by an inner automorphism and induce the same based-to-cyclic conjugacy map. The statement proved by exhaustion concerns the particular bounds and normalization above. It leaves open other bounds, other basis policies and stabilization. [E19 key argument](../notes/E19_TWO_ENDED_BASIS_20261129.md#exact-orbit-key) · [Kassel–Reutenauer, proof of Proposition 1.12, PDF p. 11](https://arxiv.org/pdf/math/0507219#page=11)

A separate Python interpreter compares each freely reduced based pair after every operation in the ten recorded route entries, checks both compositions of each free-basis substitution and its inverse, and checks the raw signed factors at each product. It rebuilds orbit keys using a Euclidean row lift and checks the explicit outside-union samples at native index 0 and AK index 1 against all 407 baseline keys. The shortest listed samples changing both original relator labels have the following profiles. The labels in this table are one-based.

| Root | Discovery index | Based moves | Labels changed by successive products | Strict intervening cyclic lengths | Peak canonical height |
| --- | ---: | ---: | --- | --- | ---: |
| $P_1$ | 3,496 | 121 | 1, 1, 2 | (20,19,18) | 20 |
| AK(3) | 456 | 55 | 1, 2 | (18,17) | 22 |

The changing labels are transported through every relator swap. The independent interpreter also checked an equal-height exit before a product on each side and the recorded 62-product native route and 24-product AK route. [Independent elementary and key interpreter](../numerics/e27_ledger_replay.py)

## E26 · Exact prefix incidences, endpoint ledgers and quotient distinctions

The independent driver uses the frozen connector order `xXyY` to reproduce the first 100,000 discoveries at each target height. It exhausts the native height-26 radius-two ball at 6,115 vertices with 901 expansions and 79,704 emitted products, and compares the complete list of incidences by exact held and partner words and source and target discovery indices. The six ordered prefixes reproduce the receipt's sizes, expansion counts, emissions and state digests. Deduplication yields 319 triples across 31 signed held classes. For 276 comparisons, neither class at the native vertex is an original native relator class. Three triples also occur in E20. [E26 receipt](../numerics/e26_held_join_receipt.json) · [E20 comparison](../numerics/e20_ak_join_receipt.json)

| Target | Height | Expanded | Incidences | State digest |
| --- | ---: | ---: | ---: | --- |
| AK(3) | 24 | 50,928 | 302 | `0b15e4e3ff95290f` |
| AK(3) | 26 | 65,706 | 3 | `59363fe9121b14ac` |
| AK(3) | 28 | 20,405 | 2 | `135261f47ad6cc44` |
| $K_3$ | 24 | 81,532 | 22 | `214261fd8f01a81f` |
| $K_3$ | 26 | 28,956 | 2 | `df669fe12293183a` |
| $K_3$ | 28 | 8,455 | 0 | `53481e6572690818` |

From the actual ordered native root, the three based ledgers use 48, 55 and 33 moves. From the exact ordered AK(3), AK(3) and $K_3=$ `(XyyyxYYYY,XYxxY)` roots, their partners use 149, 47 and 73 moves. All six ledgers preserve the basis and slot order. The signed product factors reproduce each literal pre-multiplication pair, and the final representatives give the promoted triples. The last comparison is `(XXXYxxxYXXyxxxyyyXY, XXXYxxy, XXyxy)`, at native discovery 1,961 and $K_3$ height-24 discovery 34,509. $K_3$ is itself linked to AK(3) by the separate E23–E24 chain. [Carreras, Theorem 4](https://arxiv.org/pdf/2607.23611#page=4) · [E24 seed replay](E24_SEED_REPLAY_20261129.md)

For each witness, the interpreter reads words left to right by explicit right-to-left composition of zero-based one-line permutations. It recomputes the identity image of the held word and derives cycle lengths from the orbits of both partner images. Different cycle lengths exclude signed conjugacy in the target symmetric group and therefore in the held-word quotient. The recorded witnesses split by degree as (12,288,3,14,1) for degrees (4,5,6,7,8). For the promoted AK(3) height-28 pair, the checked $S_8$ witness uses $x=[0,2,3,4,5,6,7,1]$ and $y=[1,6,3,0,5,7,4,2]$ and gives types $(1,3,4)$ and $(8)$. These 318 obstructions apply at every rewrite height to the specified partners and held class in the fixed basis.

The two independently rebuilt held-only components at height bounds (32,38,44,50,54) have sizes (1,4,47,1344,12509) and (2,5,54,1653,15613). Each frontier empties without its target partner. At height 54 their digests are `b1c58bb7699eaf04` and `677f3c6f091d3cc6`. The complete producing finite-permutation enumeration was also rerun, including the last comparison's 887,040 degree-eight and 10,886,400 degree-nine assignments. The independent interpreter verifies the explicit separating permutations and the last surviving match. The degree-eight and degree-nine enumeration counts use the producing implementation. E28 independently certifies the last comparison using a class-two quotient.

## E30 addendum · Two-product excursion from the Carreras intermediate

The twelve supplied elementary moves replay from the exact native pair to the ordered based pair `(XYXYxyyXXY,xxyXXXY)`. Its canonical pair is `(XXXYxxy,XXYXYXYxyy)`. The receipt includes every based pair. The producing context is Carreras's certificate for the symmetric presentation and the native minus presentation. The replay starts from the native pair and uses the supplied travel direction. [Carreras, Theorem 1, PDF p. 4](https://arxiv.org/pdf/2607.23611#page=4)

The independent product driver emits every E16 product with first total cyclic height at most 36. From each distinct first state with height from 27 through 36 it emits every second product with total cyclic height at most 26. This two-product excursion uses the original free basis throughout. The 180-second excursion cap was inactive. The first step emitted 113,680 products and the second step emitted 949,866. The graph compared the exact key sets against all 157,146 E25 AK(3) keys. Both intersections were empty.

| Set | Distinct states | State digest | Distinct keys | Key digest | Keys also in E25 native height 26 | Keys outside E25 native height 26 |
| --- | ---: | --- | ---: | --- | ---: | ---: |
| First, height at most 36 | 56,700 | `d749c07cf7a94a5b` | 56,700 | `07a98a7eedafc6ef` | 277 | 56,423 |
| First, height 27 through 36 | 56,466 | `dd41925961d37a51` |  |  |  |  |
| Second, return to height at most 26 | 535 | `f7eb5dc0eb849cd6` | 535 | `a9c782a6b7a0a652` | 479 | 56 |

## E31 addendum · Radius two from the 56 return states

The independent C++ driver rebuilt both E25 key sets and extracted exactly the 56 signed cyclic return states whose keys were outside the E25 native height-26 set. Starting from all 56 in lexicographic order, it expanded the complete depth-zero and depth-one layers in the original generator basis with inclusive height 26. The 150,000-state and 180-second growth caps were inactive. A separate Python pass regenerated each level from the exact seeds using a product generator with independent free reduction and bridge enumeration. [E31 input receipt](../numerics/e31_valley_receipt.json) · [Independent E31 replay](../numerics/e27_e31_replay_receipt.json)

| Depth | States and distinct keys | Expanded states | Product emissions | State digest | Exact-key digest |
| ---: | ---: | ---: | ---: | --- | --- |
| 0 | 56 | 56 | 924 | `979ef46a242e8f6b` | `1888c6fe94238015` |
| 1 | 5 | 5 | 894 | `4bbdf7b2f64f304b` | `1f56685f36ad3bea` |
| 2 | 190 | 0 | 0 | `1c7fb8a5a3b83004` | `8c2b89ae5dcad879` |

All 251 exact keys are disjoint from the E25 AK height-24 set. The 56 seeds are exactly the keys outside the E25 native height-26 set. The combined state and key digests are `5b5ba962d7c71596` and `480f50846855acf6`. The selected 61-move ledger also replays from the original ordered native pair to `(XXXXXyxxxYxYXYXYxyy,XXXYxxy)` in the fixed basis. The two cyclic product heights after the Carreras intermediate are 29 and 26, and the based total peaks at 32. The ledger verifies the route to a seed. The finite comparison covers the stated two-product ball and fixed E25 target. [Independent selected-ledger interpreter](../numerics/e27_e31_replay.py)

The strict classical expansion independently replays all 66 based steps from the same ordered source to the same ordered endpoint. Steps 13–18 implement the recorded interchange by inversions and right multiplications. The ledger uses 52 single-letter conjugations, eight right multiplications and six inversions. The peak based total and peak single-relator length are 32 and 19. [Ordered classical ledger](../numerics/e31_ordered_classical_ledger.json)

## Reproduction

Apple Clang 15.0.0 and Python 3.10.0 on arm64 macOS. The E15 and E21 source SHA-256 prefixes are `4773cd470832` and `b190cd897423`. From the repository root,

```sh
n=papers/investigations-2/05_certificates/numerics
d=$(mktemp -d /tmp/sp4-e27.XXXXXX)
python3 -B "$n/e25_interleaved.py" --output "$d/e25.json"
c++ -std=c++17 -O3 -Wall -Wextra -Wpedantic -Wno-unused-function \
  "$n/e27_graph_replay.cpp" -o "$d/graph"
"$d/graph" --baseline > "$d/baseline"
"$d/graph" --reduced > "$d/reduced"
"$d/graph" --held > "$d/held"
"$d/graph" --portal > "$d/portal"
"$d/graph" --portal-native > "$d/portal-native"
"$d/graph" --return-ball > "$d/return-ball"
fixed() {
  comparison=$1
  shift
  for height in 32 38 44 50 54; do
    printf '%s %s\n' "$comparison" "$height"
    "$d/graph" --fixed "$height" "$@"
  done
}
{
  fixed ak XXXYxYYYxyyyyyyXYxy XYYxyyy XXyyyXYxy
  fixed k3 XXXYxxxYXXyxxxyyyXY XXXYxxy XXyxy
} > "$d/fixed"
python3 -B "$n/e27_ledger_replay.py" --e25 "$d/e25.json" --baseline "$d/baseline" \
  --reduced "$d/reduced" --held "$d/held" --fixed "$d/fixed" \
  --portal "$d/portal" --portal-native "$d/portal-native"
python3 -B "$n/e27_e31_replay.py" "$d/return-ball"
```
