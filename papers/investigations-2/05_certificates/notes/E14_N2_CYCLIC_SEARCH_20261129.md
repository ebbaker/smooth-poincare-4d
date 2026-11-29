# SP4-CERT-E14 · Bounded cyclic-word search from \(P_1\) and \(\mathrm{AK}(3)\)

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Execution inherited the lead configuration. The actual serving model variant and reasoning effort are unavailable. Repository baseline `7088ed5d4a402e6cf0147008546d658dbb0c2367` with the [frozen E14 request](../research-progress/handoffs/REQUEST_CERT_E14_N2_20261129.md), SHA-256 `b222fe19fbc4a48acbbfd8752c1a5165f9a4ffcf25887b4bd16c91278bb69125`.

**Finite computation.** At total cyclically reduced length at most 18, the two forward searches exhausted their queues without a common vertex. Each arc encountered had a reverse arc in the same reached set.

| Starting presentation | Discovered and expanded states | Pending states | Admissible signed products | Distinct arcs between different states | Arcs with a reverse |
| --- | ---: | ---: | ---: | ---: | ---: |
| \(P_1\) | 99 | 0 | 2,052 | 224 | 224 |
| \(\mathrm{AK}(3)\) | 2,128 | 0 | 69,240 | 7,428 | 7,428 |

The search uses rank two, with no stabilization or change of generator basis. Its cap of 150,000 expanded states per side was inactive. The [receipt](../numerics/e14_n2_receipt.json) gives the discovery counts at each depth.

## Signed endpoints

Uppercase denotes the inverse of the corresponding lowercase generator. The frozen ordered words and the least representatives under inversion, cyclic rotation and reordering are as follows.

| Presentation | Frozen ordered words | Canonical pair |
| --- | --- | --- |
| \(P_1=\langle x,y\mid x^{-1}y^2x=y^3,\ y^{-1}x^2y=x^3\rangle\) | `XyyxYYY,YxxyXXX` | `XXXYxxy,XYYxyyy` |
| \(\mathrm{AK}(3)=\langle x,y\mid xyx=yxy,\ x^3=y^4\rangle\) | `xyxYXY,xxxYYYY` | `XXXyyyy,XYXyxy` |

In the first displayed family of Shehper et al., arXiv:2408.15332v2, §3.3, the \(n=2\) positive-sign choice is \(x=x^{-2}y^{-1}x^2y\). Its based second word is `XXXYxxy`, a cyclic rotation of `YxxyXXX`. The article reports equivalence to \(\mathrm{AK}(3)\) in that passage. The unmarked conversion from the original minus presentation precedes this search. Inverting the generator \(y\) gives `XYYxyyy,XYxxyXX`. Inverting and rotating the first relator and rotating the second yield the frozen start. [Primary source, §3.3](https://arxiv.org/html/2408.15332v2#S3.SS3) · [Master-2 endpoint handoff](../../../master-2/research-progress/handoffs/TO_CERT_N2_EQUIVALENCE_20261129.md) · [E05 and the original based words](E05_BOUNDED_AC_BALL.md)

## Move rule and completeness

A vertex is a sorted pair of cyclically reduced relator words, each replaced by its ASCII-lexicographically least signed rotation. For each choice of relator to change, the search enumerates every distinct rotation of either sign of each of the two words. It replaces the chosen relator by the cyclic free reduction of the product, placing that relator's representative first and leaving the other relator's class fixed. It keeps the canonical target if the total cyclically reduced length is at most 18. The admissible-product column counts emissions before deduplicating target vertices and excluding loops. A product step could be expanded by sign changes and conjugations to choose the representatives, then right multiplication and conjugation to cyclically reduce and normalize the result. Rotation by a prefix \(u\) is conjugation by \(u^{-1}\).

Both searches use a breadth-first queue. A newly discovered vertex is reached by an admissible edge from an earlier discovered vertex. Conversely, if a vertex lies on a shortest directed path from its root, the predecessor on that path must be discovered at a smaller depth. When that predecessor is expanded, enumeration of both changed indices and all signed rotations generates the last edge. Exhaustion therefore covers both forward reachable sets. Their disjointness rules out a directed path between these roots, or a vertex reachable by directed paths from both roots, with this product rule and bound.

The general product rule is directional. For example, keeping `y` and multiplying `xyxYXY` by `y` shortens the first cyclically reduced word to `x`. Rotations and signs preserve lengths, so the reverse would have to produce a word of length six from words of lengths one and one. All arcs inside the two reached sets are reciprocal, but this test did not enumerate incoming arcs from outside those sets. Exhaustion here applies to the outgoing rule and leaves the undirected edge closure, general bounded Andrews–Curtis searches and the unmarked smooth type of \(\Sigma_P\) unresolved. The four-move directed computation E05 had distinct endpoints and bounds. [E05](E05_BOUNDED_AC_BALL.md)

## Reproduction

The [search](../numerics/e14_n2_search.cpp) uses C++17 with only the standard library. The recorded run used Apple Clang 15.0.0 on Darwin arm64. The commands below run from `05_certificates/numerics/`.

```sh
run_dir=$(mktemp -d)
c++ -std=c++17 -O3 -Wall -Wextra -Wpedantic e14_n2_search.cpp -o "$run_dir/search"
"$run_dir/search" | python3 -m json.tool > "$run_dir/receipt.json"
cmp e14_n2_receipt.json "$run_dir/receipt.json"
```

The saved receipt has SHA-256 `6788cb62a3a79e06f99be09435a086452237f6bcd5946514214084502461c121`. A scratch cross-check in this execution used a Python free-reduction stack and reproduced the receipt counts, disjointness and arc reciprocity. E15 is the separately assigned replay.
