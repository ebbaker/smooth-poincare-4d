# SP4-M2C E99 · An inverse knot-longitude character at every odd fourth twist

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on `cdedd8e58a0addc51970a9662977857fe6cfced5` and the B50 local returns. The request specifies `gpt-6.2-sol`/ultra for this fixed E search. Actual model and realized effort were unavailable to this reader. The input is the smooth oriented outward minus index-two Miller–Schupp specimen with untied B43 bands and the signed station-four index \(+7\), using both physical hole fillings. All five marked digests agree with the B50 freeze. [Original freeze](REQUEST_M2C_E96_E98_SEVEN_20261203.md) · [E99 order-two request](REQUEST_M2C_E99_ODD_PAIR_20261203.md) · [Execution receipt](../../numerics/m2c_e99_odd_pair.json)

The first distinguishing witness occurs at \((h,x,y)=(1,0,5)\). Its positive physical knot meridian and framed knot longitude map to \((h,h^{-1})\), with \(h=(2\,3\,4)\). The drilling longitude and meridian have the same image of order two. This restriction to the common drilled exterior therefore descends exactly at odd fourth-twist indices, preserving these knot-peripheral images. It gives a different longitude character from the \((h,h)\) character recorded by E97. [Signed filling identification](../../notes/M2C_STATION_FOUR_TWIST_20261203.md#complete-presentation-and-three-different-peripheral-measurements) · [E99 literal replay](../../numerics/m2c_e99_odd_pair.py)

## Gate on the actual signed tape

Indexed rows 1314–1316 are \((-1347,1346,1346,-1346)\), \((-1348,32,-1099,-32)\) and \((-1349,32,1347,-32)\). Raw cups \(g_{1099}\) and \(g_{1346}\) have images \(q_3^{-1}\) and \(q_4^{-1}\). Hence the two entering rail labels have images \(h q_3h^{-1}\) and \(h q_4^{-1}h^{-1}\). The drilling longitude \(W=g_{1349}g_{1348}\) has image conjugate to \(q_4^{-1}q_3\). The fourth transition requires this product to be nonidentity with square equal to the identity. The join applies the condition before merging its forward states at station four, on the same signed tape audited in E98. Since station four is before the cut at 17, the reverse sweep remains unchanged. Every accepted vector is also checked directly on the two incoming indexed labels. [E98 signed transfer checks](RETURN_M2C_E98_SEVEN_20261203.md) · [Generated gate and exact checks](../../numerics/m2c_e99_odd_pair.py)

## Finite search

The seed order begins with \((1,4,0)\), followed by the B46 interleaving \((1,k,0),(1,0,k)\) with that first seed omitted at its original position. The cap was one million keys per layer per endpoint and 180 seconds per seed. Ten seeds were visited, with no resource frontier. The two rows with witnesses stop at their first full assignment. In particular the \((1,0,4)\) result samples its order-two fiber and leaves the remainder of that fiber open. The other fourteen seeds were unvisited. [Frozen representatives](../../numerics/m2c_b46_orbits.json) · [Counts and exact retained vectors](../../numerics/m2c_e99_odd_pair.json)

| Seed | Completed endpoint rows | Eligible rows visited | Disposition |
| --- | ---: | ---: | --- |
| \((1,4,0)\) | 4,440 / 4,440 | 127 | Order-two fiber empty |
| \((1,1,0)\) | 6,120 / 6,120 | 66 | Order-two fiber empty |
| \((1,0,1)\) | 3,240 / 3,240 | 30 | Order-two fiber empty |
| \((1,2,0)\) | 4,680 / 4,680 | 126 | Order-two fiber empty |
| \((1,0,2)\) | 4,320 / 4,320 | 114 | Order-two fiber empty |
| \((1,3,0)\) | 7,260 / 7,260 | 154 | Order-two fiber empty |
| \((1,0,3)\) | 4,020 / 4,020 | 74 | Order-two fiber empty |
| \((1,0,4)\) | 588 / 3,720 | 8 | First witness has \(\lambda_K\mapsto h\) |
| \((1,5,0)\) | 5,280 / 5,280 | 127 | Order-two fiber empty |
| \((1,0,5)\) | 3,842 / 4,260 | 86 | First witness has \(\lambda_K\mapsto h^{-1}\) |

## Distinguishing witness

Use zero-based lexicographic ranks of the even permutations of \(0,\ldots,4\). The compact vector lists 30 root colors, followed by 31 initial-section colors.

```text
1 52 7 52 1 52 29 15 37 37 15 9 4 2 4 9 29 15 9 15 49 9 2 4 39 52 29 15 6 1
0 5 5 52 40 37 28 15 6 9 22 7 15 2 2 2 7 6 49 9 9 49 29 15 10 4 52 39 37 9 19
```

The indexed rank list has compact-JSON SHA-256 `42edb116a73415aaadf235ed2ed2eddaacb88db63dc5b2bd47283eea5f720601`. Both expansions pass all 16,234 crossings, 30 caps, 31 seams and the two physical inverse hole longitude words, for 16,297 filled rows. The images of \(g_{32}\) and \(g_6\) generate \(A_5\). The second accepted vector in the run has the checks below. The first, in \((1,0,4)\), is preserved separately in the receipt with longitude rank 1 and drilling rank 11. [Full indexed verification](../../numerics/m2c_e99_odd_pair.json)

| Marking | Based word or length | Rank | One-line image | Order |
| --- | --- | ---: | --- | ---: |
| Inverse physical \(x\)-hole longitude | 1,494 letters | 0 | `01234` | 1 |
| Inverse physical \(y\)-hole longitude | 193 letters | 0 | `01234` | 1 |
| Positive knot meridian \(\mu_K\) | \(+g_{32}\) | 1 | `01342` | 3 |
| Zero-framed knot longitude \(\lambda_K\) | 14,561 letters | 2 | `01423` | 3 |
| Drilling longitude \(\lambda_4\) | \(W=g_{1349}g_{1348}\) | 53 | `41320` | 2 |
| Drilling meridian \(\mu_4\) | \(W^{-7}\) in this representation | 53 | `41320` | 2 |

Reproduce from the repository root with `python3 -B papers/master-2/numerics/m2c_e99_odd_pair.py`. The elapsed milliseconds vary.
