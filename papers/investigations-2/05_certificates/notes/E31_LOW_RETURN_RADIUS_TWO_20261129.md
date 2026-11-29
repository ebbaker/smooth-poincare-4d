# CERT-E31 · Radius two from the 56 new low returns

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. The serving model variant and reasoning effort are unavailable. This is an E packet with fixed roots, edge rule, comparison sets and stopping bounds. The input revision is `7088ed5d4a402e6cf0147008546d658dbb0c2367` with the working E16, E19, E25 and E27 code and the E30 addendum. The receipt records the exact input hashes. [E27 replay and E30 addendum](../reviews/E27_INTERLEAVED_AND_HELD_REPLAY_20261129.md) · [E31 receipt](../numerics/e31_valley_receipt.json)

**Bounded computational result.** The radius-two search exhausts all 56 roots at total cyclic height at most 26. It discovers 5 states at radius one and 190 at radius two. Every one of the 195 additional exact keys belongs to the earlier E25 native height-26 set. All 251 keys, including the 56 roots, are disjoint from the 157,146 E25 AK(3) height-24 keys. The native-to-AK(3) equivalence and smooth recognition of the native minus sphere remain open.

## Graph and input

Use the free group in the fixed basis `x,y`, with uppercase letters denoting inverses. At every vertex, replace each cyclically reduced relator by the lexicographically least rotation of either sign and sort the two words. Height is the sum of the word lengths. One edge multiplies one relator by a signed conjugate of the other, allowing independent signed representatives of both relators before multiplication. E16 enumerates all such bounded edges by trying signed rotations with an empty connector and all reduced disjoint-axis connectors. Cyclic and signed choices, including slot reorderings, carry no height charge. [E16 edge enumeration](E16_N2_CONJUGACY_HEIGHT.md#finite-enumeration-of-the-exact-outgoing-edges)

The exact native input is `(XyyxYYY,YxxyXXX)` and AK(3) is `(xyxYXY,xxxYYYY)`. The reported equivalence in Shehper et al. motivates the comparison. Start from Carreras's step 8 in E30's replay direction, with ordered words `(XYXYxyyXXY,xxyXXXY)` and canonical representative `(XXXYxxy,XXYXYXYxyy)`. The first E16 product reaches any height in the inclusive range 27–36 and the second returns to height at most 26. This reconstructs 535 distinct signed cyclic return states, whose 535 distinct exact keys have 479 matches in E25's native height-26 set. E31 takes the actual 56 remaining signed cyclic pairs as roots. [Shehper et al., §3.3](https://arxiv.org/html/2408.15332v2#S3.SS3) · [Carreras, Theorem 1](https://arxiv.org/pdf/2607.23611#page=4) · [E30 replay](../reviews/E27_INTERLEAVED_AND_HELD_REPLAY_20261129.md#e30-addendum--two-product-excursion-from-the-carreras-intermediate)

The extension applies at most two more E16 products, each with raw cyclic height at most 26. The frontier is deduplicated by its fixed-basis pair, with the exact free-basis key used for membership queries in the E25 comparison sets. The search can pass through old native keys. It expands the roots in lexicographic order, then expands the complete radius-one layer in lexicographic order. At each expansion, the unchanged slot runs in order zero then one, unique signed rotations are sorted lexicographically, and the empty connector precedes depth-first nonempty connectors in `xXyY` order. The 150,000-state and 180-second caps on the extension were inactive. Each E25 comparison set was regenerated and checked against its E27 counts and digests before extension. [E19 exact key](E19_TWO_ENDED_BASIS_20261129.md#exact-orbit-key) · [E27 E25 reproduction](../reviews/E27_INTERLEAVED_AND_HELD_REPLAY_20261129.md#e25--disjoint-exact-keys-and-worked-routes)

| Radius | States first discovered | Sources expanded | Product emissions from those sources | Distinct keys outside E25 native | Fixed-basis digest | Exact-key digest |
| ---: | ---: | ---: | ---: | ---: | --- | --- |
| 0 | 56 | 56 | 924 | 56 | `979ef46a242e8f6b` | `1888c6fe94238015` |
| 1 | 5 | 5 | 894 | 0 | `4bbdf7b2f64f304b` | `1f56685f36ad3bea` |
| 2 | 190 | 0 | 0 | 0 | `1c7fb8a5a3b83004` | `8c2b89ae5dcad879` |
| Union | 251 | 61 | 1,818 | 56 | `5b5ba962d7c71596` | `480f50846855acf6` |

The digests are FNV-1a 64 over sorted pairs serialized as `first,second` followed by a line feed. Intersections use the actual key sets. E25's native and AK(3) key digests are `7b8c40304caabca6` and `af5fb8d203f96ec9`.

## Based witness

The receipt replays a 61-move ledger from the exact native pair to a genuine low return outside the E25 native key set. The first 12 moves end at Carreras's ordered based intermediate. Signed representative changes then realize two products, with every freely reduced ordered pair listed. The maximum total based length is 32, and the maximum single based length is 19. The ledger uses 52 single-letter conjugations, 3 inversions, 5 right multiplications and one explicit relator interchange. It keeps the original free basis throughout.

| Stage | Canonical pair | Total cyclic height |
| --- | --- | ---: |
| Carreras intermediate | `(XXXYxxy,XXYXYXYxyy)` | 17 |
| First product | `(XXXXXyxxxYxYXYXYxyy,XXYXYXYxyy)` | 29 |
| Second product | `(XXXXXyxxxYxYXYXYxyy,XXXYxxy)` | 26 |

For the first product the changed factor is `XXyxxxY` and the signed multiplier is `YXYXYxyyXX`, conjugated by `x`. For the second, the changed factor is `XXYXYXYxyy` and the signed multiplier is `YYXyxyxyXyXXXYxxxxx` with empty connector. The second product's exact key is `(XXYxxxy,XXXXXXXYxxxyxxxyxyxyxYXXY)`. The extension found no further outside-native key, so the ledger ends at a radius-zero seed.

## Reproduction

The recorded run used Apple Clang 15.0.0 and Python 3.10 on arm64 macOS. The first command rebuilds both E25 key sets, the E30 excursion and the bounded extension. The second checks the elementary ledger and recomputes the witness's exact key using the E27 interpreter.

```sh
n=papers/investigations-2/05_certificates/numerics
d=$(mktemp -d /tmp/sp4-e31.XXXXXX)
python3 -B "$n/e31_valley.py" --output "$d/e31.json"
python3 -B "$n/e31_valley.py" --replay "$n/e31_valley_receipt.json"
```

**Ordered classical expansion (master integration).** Replacing the single relator interchange by six invert/right-multiply operations gives a [66-move ledger](../numerics/e31_ordered_classical_ledger.json) in the fixed original generators. Its total based peak is 32. It has exactly the original ordered start and the selected new native endpoint.
