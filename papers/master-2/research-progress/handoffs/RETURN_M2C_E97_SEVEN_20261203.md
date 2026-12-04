# SP4-M2C E97 · A meridian-detecting coloring at the seventh filling

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance on base checkout `cdedd8e58a0addc51970a9662977857fe6cfced5`. This is bounded E work on the smooth oriented outward minus index-two Miller–Schupp specimen with untied B43 bands. The packet selects `gpt-6.2-sol`/ultra for E97. Independent serving and realized-effort telemetry were unavailable. The request SHA-256 begins `e9e06c578984`, the B46 orbit list begins `f614228a4429`, and the regenerated signed projected tape begins `de457b3c34a9`. [Frozen request](REQUEST_M2C_E96_E98_SEVEN_20261203.md) · [Replay](../../numerics/m2c_e97_seven.py) · [Execution receipt](../../numerics/m2c_e97_seven.json)

## First witness

The first seed \((h,x,y)=(1,0,4)\) gives a surjection onto \(A_5\) for filling slope \(\mu_4+7\lambda_4\). Ranks are zero-based lexicographic ranks of the even permutations of \(0,1,2,3,4\), with right-to-left composition. The seed fixes \((+g_{32},g_1,g_2)\). The kernel completed 588 of the 3,720 endpoint rows, with 8 eligible and 580 rejected, and joined at opening 10 with endpoint color \(V=47\). The search stopped on its first witness. The remaining 3,132 endpoints of this seed and the other eleven seeds were unvisited. Peak forward and reverse layer sizes were 182 and 22, respectively, within the one-million-key bound. The search took 130 ms in the recorded kernel run, within the 180-second per-seed bound. [Complete counters and stop row](../../numerics/m2c_e97_seven.json)

The first 30 entries below are the ordered root colors \(q_0,\dots,q_{29}\). The untouched initial sections use the final 31 entries. The first cup takes \(q_0\) and the other raw cups take \(q_i^{-1}\). The compact assignment SHA-256 is `17fb6079e13d3adbc322dde9023e2d9a8cf8543a95a06ab2470714d0990d493a`. The array of all 16,295 generator ranks has SHA-256 `e4a8735a87e94ba291be8eb8a1d58597896f718e1d26b96509262e3b20ad5e9b`. [Exact lift](../../numerics/m2c_e97_seven.json)

~~~text
1 5 1 10 1 10 5 15 5 22 5 1 5 24 22 7 2 2 2 7 2 7 19 28 4 5 1 10 5 1
0 4 2 6 2 6 1 10 19 4 22 22 9 5 40 10 7 51 9 9 2 4 2 39 40 10 37 7 7 7 7
~~~

## Check on the changed signed tape

The literal fourth station follows the three old crossings \(B/R-, A/L-, B/L-\) with seven copies of \(A/B+,B/A+\). Each copy, on entry \((a,b)\), gives the two signed definitions \(a'=bab^{-1}\), \(b'=a' b(a')^{-1}\). Their product satisfies \(b'a'=a'b=ba=W\), and the definitions also give \((a',b')=\operatorname{Ad}_{W}(a,b)\). The fourteen verified inserted rows 1317–1330 therefore carry \((g_{1348},g_{1349})\) to \((g_{1362},g_{1363})\) by simultaneous conjugation by \(W^7\). The fourth projected station increases from 328 to 342 crossings, including each of those alternating positive crossings in the prescribed location. All other stations are unchanged on their named tracks, and the reader checks the whole 874-crossing late braid against the 34-block action. [Inserted rows and projection](../../numerics/m2c_e97_seven.json) · [E90 transfer audit](RETURN_M2C_E90_FOURTH_TWIST_20261203.md#pruning-audit)

The cut-17 kernel reads the new station directly. In the checked seed it evaluates all \(20^2\cdot20=8{,}000\) local inputs to that station, and 232,000 inputs across all 29. It checks the earlier donor multiplier against \(A_iA_{i-1}^{-1}\), where \(A_i=q_ih^{-1}x_i\), the later donor multiplier against \(y_i^{-1}y_{i-1}\), and the corresponding cap/rail identity \(\widehat d_i a_i=b_i\widehat c_i\). The absent donor block at either end has identity multiplier. The forward and reverse keys retain the active root, the two current hole colors, both actual longitude factors and both ordered donor products. The join fixes the same absolute endpoint and respects the terminal cap. Only the deadline constant changed in the E90 kernel. The search admits every intermediate root in the conjugacy class of \(h\) and places no gate on \(W\). [Cut-17 code](../../numerics/m2c_e78_reverse.cpp) · [Reproduction of its actual input and deadline](../../numerics/m2c_e97_seven.py)

## Literal peripheral images

Indexed defining equations and chronological tracking agree on every generator. The witness passes all 16,297 filled relations, including 16,234 crossings, 30 caps, 31 seams, and the two distinct physical inverse-product hole words. The compact JSON digests of the entire marked package, planar diagram, two hole words and zero-framed knot longitude agree with the frozen request. The knot longitude follows the entire oriented knot; the blackboard word has meridional degree \(-14\), so the correction is \(+14\) positive meridians. Its refilled ambient word reduces to \(+y\). [Frozen digests](REQUEST_M2C_E96_E98_SEVEN_20261203.md#b50--the-seventh-filling-of-the-untied-fourth-circle) · [Framed word reader](../../numerics/m2c_e89_replay.py) · [Readback](../../numerics/m2c_e97_seven.json)

| Physical word | Length or expression | Rank | One-line permutation | Order |
| --- | --- | ---: | --- | ---: |
| Inverse \(x\)-hole product longitude | 1,494 letters, SHA-256 prefix `c56348632596` | 0 | `01234` | 1 |
| Inverse \(y\)-hole product longitude | 193 letters, SHA-256 prefix `0d8ed197083d` | 0 | `01234` | 1 |
| Positive knot meridian \(\mu_K\) | \(+g_{32}\) | 1 | `01342` | 3 |
| Zero-framed knot longitude \(\lambda_K\) | 14,561 letters, SHA-256 prefix `6fa99cdabf1f` | 1 | `01342` | 3 |
| Fourth drilling longitude \(\lambda_4\) | \(W=g_{1349}g_{1348}\) | 11 | `04321` | 2 |
| Fourth drilling meridian \(\mu_4\) | \(W^{-7}\) in the filled image | 11 | `04321` | 2 |

The image has order 60. On the common drilled exterior this restriction evaluates \(\mu_4\lambda_4^n\) as \(W^{n-7}\), which is trivial exactly for odd \(n\). The same witness detects the positive knot meridian at every such index, including 7, 13, 17 and 23 modulo 30. On the knot torus it evaluates \(\mu_K^u\lambda_K^v\) as \((2\,3\,4)^{u+v}\). The meridian detection rules out a sphere meeting this attaching knot once in the actual exterior comparison, and hence rules out obtaining that singleton by ambient isotopy of the original \(y\)-belt carrying the full framed link. [Drilled marking and old-belt criterion](../../notes/M2C_STATION_FOUR_TWIST_20261203.md#old-belt-higher-attachments-and-first-missing-map)

Run from the repository root with Python and a C++17 compiler.

~~~sh
python3 -B papers/master-2/numerics/m2c_e97_seven.py
python3 -B papers/master-2/numerics/m2c_b49_fourth.py --export --turns 7
~~~
