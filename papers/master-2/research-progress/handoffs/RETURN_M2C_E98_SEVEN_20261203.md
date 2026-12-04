# SP4-M2C E98 · The first \(x\)-hole seed detects the meridian at \(+7\)

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on `cdedd8e58a0addc51970a9662977857fe6cfced5` and the B50 frozen request. The request specifies `gpt-6.2-sol`/ultra for this fixed E search. Actual model and realized effort were unavailable to this reader. The case is the smooth oriented outward minus index-two Miller–Schupp specimen on untied B43, with station-four slope \(\mu_4+7\lambda_4\). The experiment uses the signed B50 marking and both physical fillings. [B50 request](REQUEST_M2C_E96_E98_SEVEN_20261203.md) · [Replay](../../numerics/m2c_e98_seven.py) · [Execution receipt](../../numerics/m2c_e98_seven.json)

## Search and transfer

The cut-17 join found a witness in its first scheduled seed \((h,x,y)=(1,4,0)\). It completed 461 of 4,440 endpoint rows from 74 openings before stopping. Twenty visited rows were eligible and four reached cut 17 in both directions. Peak layers contained 512 forward and 499 reverse keys. The run stayed inside the one-million-key limit and the inherited 90-second outer bound. The remaining eleven representatives were unvisited. [E90 method and completeness of completed joins](RETURN_M2C_E90_FOURTH_TWIST_20261203.md) · [B46 representatives](../../numerics/m2c_b46_orbits.json)

The restored crossing sequence was reproduced through the first three station-four events. Each inserted positive pair maps \((a,b)\) to \((bab^{-1},baba^{-1}b^{-1})=\operatorname{Ad}_{ba}(a,b)\). It preserves \(ba\), so seven ordered pairs act by \(\operatorname{Ad}_{(ba)^7}\). The replay checks all fourteen literal inserted rows (1317–1330), every incoming \(A_5\) pair (3,600), and exact inclusion in the signed projection. Here \(a=g_{1348}\) and \(b=g_{1349}\). The unchanged cut-17 kernel reads the actual changed tape and checks its earlier and later donor multipliers and local rail identity on 8,000 inputs per station, 232,000 in total. The projection checks matching signed low reads within each early donor block and symbolically compares the late four-block action with all 874 literal late crossings. [Signed tape and local transfer](../../numerics/m2c_e98_seven.py) · [Projection](../../numerics/m2c_e77_literal.py) · [Kernel](../../numerics/m2c_e78_reverse.cpp)

## Literal witness

Use zero-based lexicographic ranks on the even permutations of \(0,\ldots,4\). The first 30 entries are the root colors and the last 31 are the initial-section colors. The first cup receives \(q_0\) and the remaining cups receive \(q_i^{-1}\).

```text
1 2 28 39 10 15 1 29 6 5 6 51 22 24 40 51 37 5 10 15 37 28 37 28 37 28 5 10 29 1
4 0 2 29 6 24 40 10 2 24 7 9 39 24 5 10 28 22 29 6 51 6 28 4 39 4 24 22 2 22 2
```

The generator-order and chronological expansions agree on all 16,295 generators. Every one of the 16,234 crossing rows, 30 cap rows, 31 seam rows and two inverse hole words passes, for 16,297 filled rows. The indexed rank list has compact-JSON SHA-256 `5168ad0d1fdd4a28585db1c518cfe510b3c380cbcafae7ea1552a821c55dbda1`. The marked movie, planar diagram and three physical words match all five B50 digests. The framed longitude has its \(+14\) meridian correction and refills to \(+y\). Images of \(g_{32}\) and \(g_6\) generate all 60 elements of \(A_5\). [Full counts, hashes and endpoint replay](../../numerics/m2c_e98_seven.json)

| Peripheral word | Length or based word | Rank | One-line image | Order |
| --- | --- | ---: | --- | ---: |
| Inverse physical \(x\)-hole longitude | 1,494 letters | 0 | `01234` | 1 |
| Inverse physical \(y\)-hole longitude | 193 letters | 0 | `01234` | 1 |
| Positive knot meridian \(\mu_K\) | \(+g_{32}\) | 1 | `01342` | 3 |
| Zero-framed knot longitude \(\lambda_K\) | 14,561 letters | 0 | `01234` | 1 |
| Drilling longitude \(\lambda_4\) | \(W=g_{1349}g_{1348}\) | 34 | `24103` | 5 |
| Drilling meridian \(\mu_4\) | \(W^{-7}\) in this representation | 50 | `40312` | 5 |

With the inherited drilled-exterior identification, this restriction descends exactly for \(n\equiv 7\equiv 2\pmod 5\), since the image of \(\mu_4\lambda_4^n\) is \(W^{n-7}\). Throughout that progression its positive knot meridian stays the three-cycle \((2\,3\,4)\). [Signed filling identification](../../notes/M2C_STATION_FOUR_TWIST_20261203.md#complete-presentation-and-three-different-peripheral-measurements)

Reproduce from the repository root with `python3 -B papers/master-2/numerics/m2c_e98_seven.py`. The elapsed milliseconds vary.
