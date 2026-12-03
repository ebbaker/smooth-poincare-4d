# CERT-E13 · Bounded native midpoint join

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen configuration assigns an Astra/ultra lead and a Sol/ultra executor. This helper inherited the active GPT-6 Codex route. The served variant, effort and tier are unavailable. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The [request](../research-progress/handoffs/REQUEST_CERT_E13_NATIVE_MIDPOINT_20261202.md) has SHA-256 prefix `e67492678218`. The row inventory uses the [E11 planar results](E11B_NATIVE_PLANAR_EXCLUSIONS_20261202.md), `7611d61032ae`, and the [E06 weight generator](../numerics/e06_pants_weights.py), `f6cdc58ead74`. The runner verified the original [E47 receipt](../../../05_certificates/numerics/e47_realized_partners_receipt.json) at SHA-256 `969b46b6d7ede64764dff8640c78a951aa507e37a22fc38aeae0a405f13490c6`. [Exact words and fitted arms](E02_NATIVE_INTAKE_20261202.md)

**Result.** All 22 signed rows have disjoint forward and reverse midpoint sets for the specified 25 relative whiskers. All 44 halves completed, totaling 716,144 raw prefix visits. This exhausts the frozen half-path subclass for tag 168. The unrestricted six-product equations remain open under this test.

## Fixed inputs and completeness of the join

Logical order \(A,B\) is native zero-based order \(1,0\). From the 82 signed E01 survivors the earlier surface tests leave the 22 E11 rows, namely the rows of orders \(\mathrm{ABAABA}\), \(\mathrm{ABABAB}\), and \(\mathrm{BABABA}\) whose E06 rational minimum is at least three. The exact based middle is \((H,U)\) to \((H,V)\) in logical order. The forward half uses the first three products at \((H,U)\). The reverse half starts at \((H^\alpha,V^\beta)\) for the row's terminal signs and uses the last three labels in reverse chronological order with negated product signs. All starts and all children are recorded as ordered pairs of oriented cyclic words. [E01 enumeration](E01_SIGNED_ROWS_20261202.md) · [E06 weights](E06_PANTS_WEIGHTS_20261202.md) · [E11 exclusions](E11B_NATIVE_PLANAR_EXCLUSIONS_20261202.md)

The literal whisker alphabet has 25 elements. It includes the 17 freely reduced words of length at most two, counted as \(1+4+12\). The five stored factor whiskers in the left and right mounts contain four distinct longer words and one already present short word, `Y`. Adjoining the four longer words and their four distinct inverses gives the complete set.

At a step with canonical pair \((a,b)\), an \(A_e\) uses exactly \(a\,w b^e w^{-1}\) and leaves the second slot at \(b\). A \(B_e\) uses the same rule with slots interchanged. Free reduction, cyclic reduction and the least ASCII cyclic rotation give the next canonical representatives. Equality of keys is equality of the two full strings in their given order. Within one half, identical pairs at the same depth have identical continuations under the remaining prescribed signed labels. The program uses one predecessor per such pair and visits every alphabet word at every retained parent. Neither inversion nor swapping is a key identification. Intermediate words are unrestricted in length.

The lifting relation can be checked at each edge. If a canonical product is \(T=a\,w b^e w^{-1}=q a' q^{-1}\), the basing \(q\) is the peeled free prefix followed by the prefix moved in the least cyclic rotation. From a live based pair \((p a p^{-1},r b r^{-1})\), take \(p w r^{-1}\) as the relative whisker. The updated live value is \((pq)a'(pq)^{-1}\). The canonical reverse edge uses the opposite sign and relative whisker \(q^{-1}w\), with updated value \(q^{-1}a q\) before the reverse normalization. Thus, if a common ordered pair were found, reversing the reverse-built half and rebasing would produce six based moves with the prescribed endpoint signs. The reverse-built half uses the fixed alphabet in its enumerated direction. Its forward re-reading is a legitimate based path with the conjugators given by these identities. The [checker](../numerics/e13_midpoint.py) includes the witness reconstruction, terminal alignment, and full forward and reverse replay through the original E47 arms for a hit.

## Exhausted midpoint sets

Both halves of every row have \(1,25,625\) distinct pairs at depths zero through two. This makes the raw prefix count per half \(1+25+625+15{,}625=16{,}276\), including candidates at depth three that duplicate another pair. The distinct depth-three counts are below. The intersection is empty in each row. The sums over the 22 rows are 343,650 forward pairs and 343,624 reverse pairs, with 358,072 raw visits per direction.

| Order | Product signs | Terminal mask | Forward pairs | Reverse pairs |
| --- | --- | --- | ---: | ---: |
| ABAABA | `-+--+-` | `--` | 15,618 | 15,625 |
| ABAABA | `-+-+-+` | `++` | 15,618 | 15,618 |
| ABAABA | `-++--+` | `++` | 15,623 | 15,623 |
| ABAABA | `+--++-` | `++` | 15,625 | 15,625 |
| ABAABA | `+-+-+-` | `++` | 15,625 | 15,625 |
| ABAABA | `+-++-+` | `--` | 15,625 | 15,615 |
| ABABAB | `--+--+` | `++` | 15,625 | 15,623 |
| ABABAB | `-+--+-` | `++` | 15,618 | 15,625 |
| ABABAB | `-+-+-+` | `--` | 15,618 | 15,608 |
| ABABAB | `-++-++` | `++` | 15,623 | 15,625 |
| ABABAB | `+--+--` | `++` | 15,625 | 15,580 |
| ABABAB | `+-+-+-` | `--` | 15,625 | 15,625 |
| ABABAB | `+-++-+` | `++` | 15,625 | 15,614 |
| ABABAB | `++-++-` | `++` | 15,597 | 15,625 |
| BABABA | `--+--+` | `++` | 15,625 | 15,623 |
| BABABA | `-+--+-` | `++` | 15,621 | 15,625 |
| BABABA | `-+-+-+` | `--` | 15,621 | 15,615 |
| BABABA | `-++-++` | `++` | 15,624 | 15,625 |
| BABABA | `+--+--` | `++` | 15,625 | 15,612 |
| BABABA | `+-+-+-` | `--` | 15,625 | 15,625 |
| BABABA | `+-++-+` | `++` | 15,625 | 15,618 |
| BABABA | `++-++-` | `++` | 15,594 | 15,625 |

Per-row peak prefix count was 32,552. The run completed all rows under the aggregate caps in 49.36331 s, with 42,287,104 bytes peak process RSS and 5,152 bytes of JSON output, on Python 3.10.0 and arm64 Darwin. A deterministic check compared canonicalizations of the endpoint words and alphabet with the E02 cyclic normalizer, checked an edge and its reverse, and replayed the original E47 arms and inverses. The midpoint join found no candidate for a complete ten-product route.

A concrete reopening input is an explicit proposed pair of normalized half-paths on a surviving row sharing an ordered midpoint, with a specified relative whisker outside the 25-word alphabet on an identified step. The finite join result alone leaves the remaining shared free-word equations unresolved.

```sh
python3 -B papers/investigations-2/14_andrews_curtis_and_handle_presentations/02_six_product_paths/numerics/e13_midpoint.py
```
