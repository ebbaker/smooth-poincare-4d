# E03b · Even second Steenrod square on the literal marked #75 recipient

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Input `4181028aab6d` plus the working NMS-M4 material and the frozen E03b issue. E03b was routed as bounded `gpt-6.2-sol`/ultra work. Independent serving telemetry is unavailable. The input is the signed 28-crossing \(J\) of the original row-1 disk and signed zero-surgery sewing, with compact-JSON PD digest `c03d1b98efd54dece57d8815309e4e198b3313a4587941e01db22415368dd45b`. [Frozen issue](24_ISSUE_E03_REVERSE_75.md) · [Signed dossier](../../../../investigations-2/09_embedded_surface_disproof/examples/K13n3162/friend_75/README.md)

The literal run printed `Even Sq^2 Invariant : null`. Unreduced integral even Khovanov cohomology and \(s_{\mathbb F_2}(J)=0\) force \(r_+^{\mathrm{Sq}^2}(J)=0\). The three other coordinates remain undecided in this packet. The nonzero \(9_{42}\) calibration passed after changing from the archived combined-crossing entry to the published nine-crossing planar diagram. [Full stdout, hashes, commands and timings](../../numerics/01_REVERSE_75_LITERAL.json)

## Four bounded invocations

Each KnotJob invocation used the archived chartreuse JAR verified against the release ZIP, local Eclipse Temurin 25.0.5.1+2-LTS, `-Xmx1536m`, `-XX:ActiveProcessorCount=2`, `-XX:+ExitOnOutOfMemoryError`, `-Djava.awt.headless=true` and a 240 s subprocess timeout. One JVM ran at a time. The three-crossing unknot and literal diagram passed through the verified M2C loader. All runs used `-sq2e -nf -s2`. I added `-ku0` on the literal target and recovery control to expose the unreduced integral groups for the support calculation. Both \(9_{42}\) files were built fresh from diagram fields. [Previous loader](../../../../master-2/numerics/m2c_e03/replay.py) · [Chartreuse release](https://www.maths.dur.ac.uk/users/dirk.schuetz/knotjob.html)

| Input | Even Sq² output in order \((r_+,s_+,r_-,s_-)\) | \(s_{\mathbb F_2}\) | Exit | Wall time |
| --- | --- | ---: | ---: | ---: |
| Release `Rolfsen.kjb` entry `09_42`, fields `0`, `2`, `3`, `9` only | \((0,0,0,0)\), failed sensitivity | 0 | 0 | 0.519 s |
| Archived three-crossing unknot | \((0,0,0,0)\) | 0 | 0 | 0.389 s |
| Literal 28-crossing \(J\) | `null` | 0 | 0 | 5.870 s |
| Knot Atlas nine-crossing PD for \(9_{42}\), recovery | \((0,2,0,0)\) | 0 | 0 | 0.702 s |

The release control encodes five twist blocks with exponents \((-1,2,-1,-2,-3)\), preceded in its `2:` field by the separate count of zero unlinked components. Its all-zero output fails in either handedness. The recovery input is a direct transcription of the Knot Atlas PD used as an alternative presentation. Its mod-two unreduced dimensions at \(q=-1\) are \((1,2,1)\) in degrees \((-2,-1,0)\), and at \(q=1\) they are \((2,2)\) in degrees \((-1,0)\). These agree with the grading data in the authors' proof of Theorem 2, and its tuple agrees with Table 1 for their handedness. The cause of the discrepancy between control runs remains undetermined within the four-invocation budget. [Knot Atlas planar diagram](https://katlas.org/wiki/9_42#Knot_presentations) · [Lipshitz–Sarkar, arXiv:1206.3532v2, proof of Theorem 2 and Table 1](https://arxiv.org/pdf/1206.3532v2#page=22)

## What the CLI did

The archived source accompanying the JAR was verified against the release ZIP. `KnotJobCommand.checkSInvariant` maps `-sq2e` to `sqTwoEven`, `checkPrintOptions` makes `-nf` suppress file output, and `printData` reads `LinkData.sqtEven`. The calculator initializes from ordinary integral even cohomology and \(s_{\mathbb F_2}\) if needed. `LinkData.getRelevant` selects possible refinements from the unreduced mod-two support at \(q=s\pm1\). In `SqTwoInvariant`, the four entries start at \(s\), and selected entries use the framed-category refinement for the knot or its mirror, with the mirror correction subtracted. The printer orders the entries \((r_+,s_+,r_-,s_-)\). The completed refinement adds zero or two on the positive side. The private abort paths do not supply terminal integer evidence.

The CLI constructs `SqTwoCalculator` with a size bound of 20, a minimizer budget of 10,000 and optimization enabled. `CombMinimizer` can take random Reidemeister III steps and adopts a presentation only if it reduces the number of stored crossing blocks. On a positive relevance mask the calculator exits without setting `sqtEven` if the chosen diagram still exceeds 20 crossing blocks. There is no partial tuple on this path. The literal target has relevance mask 14 by the support calculation below. Its `null` and clean exit are consistent with the size gate. The CLI does not print the post-minimization block count. The requested 240 s wall bound did not expire. Inside the refinement, the flow-category filler uses homological bounds \([-10000,10000]\), far outside the diagram's homological range, and a chosen quantum grading for its one-dimensional moduli spaces. [Archived source hashes and exact stdout](../../numerics/01_REVERSE_75_LITERAL.json)

## Support computation for the literal diagram

In the unreduced even cohomological grading, let \(b_{h,q}\) be the integral free rank and \(a_{h,q}\) the number of order-two torsion summands. The integral printout has no other torsion order. The cohomological universal coefficient sequence gives
\[
\dim_{\mathbb F_2}\mathrm{Kh}^{h,q}(J;\mathbb F_2)
=b_{h,q}+a_{h,q}+a_{h+1,q}.
\]

| \(q\) and groups | \(h=-2\) | \(-1\) | \(0\) | \(1\) | \(2\) | \(3\) |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| \(-1\), free | 1 | 5 | 6 | 1 | 0 | 0 |
| \(-1\), order-two torsion | 0 | 3 | 8 | 3 | 1 | 0 |
| \(-1\), mod-two dimension | 4 | 16 | 17 | 5 | 1 | 0 |
| \(+1\), free | 0 | 0 | 4 | 5 | 3 | 1 |
| \(+1\), order-two torsion | 0 | 0 | 2 | 6 | 3 | 2 |
| \(+1\), mod-two dimension | 0 | 2 | 12 | 14 | 8 | 3 |

At \(q=s+1=1\) the candidate half-full condition for \(r_+\) uses \(\mathrm{Sq}^2:\mathrm{Kh}^{-2,1}\to\mathrm{Kh}^{0,1}\). The source is zero. The long exact sequence of the quantum filtration then takes every would-be witness with zero projected class to the higher filtration \(F_3\), whose image in Bar–Natan cohomology is zero for \(s=0\). Lemma 4.2 gives \(r_+^{\mathrm{Sq}^2}(J)=0\). The test for \(s_+\) at \(q=-1\) has dimensions \(4\to17\). Mod-two mirror duality reverses both gradings. The two mirror tests for \(r_-\) and \(s_-\) have dimensions \(1\to17\) and \(8\to12\), respectively. Those support tests leave the three maps and their filtered compatibility uncomputed. The possible values remain \(s_+\in\{0,2\}\) and \(r_-,s_-\in\{-2,0\}\). In the stable Khovanov spectrum the displayed homological degree is shifted from the degree of a space realization, so the space-level instability inequality does not impose vanishing merely because the normalized source degree is \(-2\). [Khovanov, Proposition 32](https://arxiv.org/pdf/math/9908171v2#page=43) · [Lipshitz–Sarkar, §3.1](https://arxiv.org/pdf/1206.3532v2#page=9) · [Definitions 1.1–1.2, Lemma 4.2 and Corollary 4.4](https://arxiv.org/pdf/1206.3532v2#page=18)

Theorem 1 bounds each of the four absolute values by twice the smooth slice genus in the ordinary four-ball, by comparing with the unknot. The forced zero removes one coordinate's capacity to obstruct here. Ordinary smooth sliceness of \(J\) and the smooth type of the marked \(\Sigma_{75}\) remain open in this check. [Lipshitz–Sarkar, Theorem 1](https://arxiv.org/pdf/1206.3532v2#page=3)
