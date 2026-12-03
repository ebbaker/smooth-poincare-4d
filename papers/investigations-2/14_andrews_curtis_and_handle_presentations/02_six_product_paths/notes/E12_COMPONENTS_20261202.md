# CERT-E12a · Exposed components at primitive integer weights

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance at checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The frozen configuration specifies GPT-6.2 Astra/ultra as lead and GPT-6.2 Sol/ultra as the bounded executor. This helper inherited the active GPT-6 Codex route. Actual served variant, effort and tier are unavailable. Input SHA-256 prefixes are `f9d742ac98bf` for the request, `263bfa2ab6ea` for the E11 generator and `0cf2f77672e8` for the E08 result. [Frozen request](../research-progress/handoffs/REQUEST_CERT_E12_PRIMITIVE_WEIGHTS_20261202.md) · [E11 incidence rules](E11_EXPOSED_COMPONENTS_20261202.md) · [E08 connected certificates](E08_CONNECTED_CUTS_20261202.md)

**Result.** The 22 frozen rows give 19 retained component keys. Five admit connected sums of annuli, ten inherit positive E08 certificates, and four require new tests. All six retained `ABAABA` rows carry only positive keys within the packet's topology bounds.

## Frozen rows and weights

The preceding exclusions leave six `ABAABA` rows and eight each of `ABABAB` and `BABABA`. The generator reads the E01 order and sign triples, keeps only those three orders with E06 rational minimum at least three, and keeps the terminal masks separately. For each surviving row, the primitive coefficient pairs are

$$
(1,0),\quad (-2,1),\ (-1,1),\ (0,1),\ (1,1),\ (2,1),
\quad (-1,2),\ (1,2).
$$

For the terminal mask $(\alpha,\beta)$, the final coefficients are $(p,q\beta)$ and the initial coefficients are $(p\alpha,q)$ by E01. If $w_j(t)=a_j t+b_j$ was the E06 weight for final coefficients $(t,\beta)$, then the new integer weight is $p a_j+q b_j$. This uses the terminal sign in $b_j$ and clears the denominators of the half-integer optimizers with the primitive choice $q=2$. The weights for $q=0$ expose every individual partner cuff despite the signed total partner coefficient being zero.

The E11 functions create the oriented pants and pair every positive interior cuff with a negative cuff of the same formal symbol. They keep all occurrences of the two initial and two terminal slot symbols exposed. The canonical component key records genus and the least of the two globally reversed oriented lists. It retains the multiplicity of each signed $H,U,V$ cuff. If a component has $k$ pants and $b$ exposed cuffs, its genus is $(2+k-b)/2$, and it passes E11's separate checks for both genus integrality and zero exponent row.

## Exact inventory and positive certificates

Each balanced inverse pair is an annulus with the specified oriented boundary circles. Taking interior connected sums combines these annuli and a previously verified connected surface while preserving the genus of that surface. Trivial mapped handles supply any additional genus in the component key. The script tries this test at either whole-surface orientation, keeping the certificate's entire oriented boundary as a submultiset. Its only nonannular positive inputs are the three native E08 certificates at their recorded genera. There were no keys inheriting an E08 or E11 negative at a compatible genus.

All rows assigned to the four new keys are shown below. Strings denote the chronological multiplier signs.

| Genus | Canonical signed cuffs | Order | Mask | Sign strings |
| ---: | --- | --- | --- | --- |
| 0 | `+H +H +U +U -H -H -U -V` | `ABABAB` | `++` | `+--+--`, `-++-++` |
| 0 | `+H +H +U +U -H -H -V -V` | `ABABAB` | `++` | `++-++-`, `--+--+` |
| 0 | `+H +H +U +U -H -H -V -V` | `BABABA` | `++` | `+--+--`, `-++-++` |
| 0 | `+H +H +U +V -H -H -V -V` | `BABABA` | `++` | `++-++-`, `--+--+` |
| 1 | `+H +H +U +U -H -H -V -V` | `ABABAB`, `BABABA` | `--` | `+-+-+-`, `-+-+-+` on each order |

The genus-zero inputs with a single net partner pair carry two $H$ inverse pairs and one $U$ or $V$ inverse pair. The double partner boundary with two $H$ inverse pairs is required at genus zero for the four listed `++` rows and at genus one for the four listed `--` rows. A negative at genus one for that boundary would apply to both groups.

## Reproduction

| Quantity | Count |
| --- | ---: |
| Schedules | 22 |
| Schedule/coefficient pairs tested | 176 |
| Pairs with Euler cost between one and eight | 104 |
| Partial and complete pairing nodes | 1,640 |
| Complete pairings | 698 |
| Component occurrences | 826 |
| Component occurrences omitted | 16 |
| Canonical retained keys | 19 |

The 16 omitted occurrences have ten cuffs and genus zero. The computation records omissions by boundary number, genus and closedness. Each of the 16 exceeds only the eight-cuff limit. The genus calculation bounds $b\le10$ with at most eight pants, and the zero exponent assertion forces even $b$ since $[H]$ and $[U]=[V]$ are independent.

The JSON contains every retained canonical key, exact row membership, classification, and one example with row labels, $p,q$, six chronological weights, full pairing and component pants indices. The underlying E11 pairing function is reused with its counters reset at each row/weight pair. Its local caps are inactive in this packet. In at most eight pants, a formal symbol occurs at most once per pants, so each of the four interior symbols has at most four positive cuffs. There are at most twelve paired cuffs counted on the positive side. Thus per weight there are at most $4!^3$ completed pairings and at most $5\cdot4!^3$ recursion nodes, both below the original E11 local caps. The E12 global counters cover all 104 admissible weights.

Run from the six-product branch directory. Python 3.10.0 completed in 0.0179 seconds, with peak resident data 15,532,032 bytes and 8,373 JSON output bytes. The output SHA-256 is `dd5cfce9d6af417d516f262adb640eb44ea281d56814b8ef397876140f64b325`. [Generator](../numerics/e12_exposed.py)

```sh
python3 -B numerics/e12_exposed.py
```

The result is a formal-cuff inventory. The unrestricted word constraints enter when the connected surface roots are tested, and a positive connected root still leaves both terminal equations in the same word ledger.
