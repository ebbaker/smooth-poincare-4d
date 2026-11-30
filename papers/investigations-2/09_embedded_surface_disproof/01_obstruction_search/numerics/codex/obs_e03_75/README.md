# The positive even Sq¹ coordinate on friend #75

30 November 2026, America/New_York, for Edward B. Baker III with OpenAI Codex assistance. The selected lead ran OBS-E03 on checkout `4ff25d1426b5`. Precise serving variant and effort unavailable. The author authorized this bounded use of the local release. [Frozen question and limits](../../../research-progress/handoffs/REQUEST_E03_E05_COORDINATE_75.md)

Let $J$ be the signed recipient of row 1, word 75. The selected coordinate is the second entry $s^{\mathrm{Sq}^1}_+(J)$ in the even, mod-two Lipshitz–Sarkar tuple $(r_+,s_+,r_-,s_-)$. In the chartreuse release, `SqOneInvariant.lipSarkize` builds this tuple in that order. The order-two summands in the [reduced integral groups](../obs_e02_75/README.md) leave this test open under Schütz's Theorem 5.8. On the signed 28-crossing recipient the command printed **(0, 0, 0, 0)**, giving $s^{\mathrm{Sq}^1}_+(J)=0$. The ordinary-ball sliceness question for $J$ and the smooth type of the row-1 capped union both remain open. [Terminal receipt](recipient.json) · [Schütz, Theorem 5.8](https://arxiv.org/pdf/2202.00445v1#page=15)

| Signed input | Expected second entry | Output tuple | Wall seconds | Peak RSS in bytes |
| --- | ---: | --- | ---: | ---: |
| Signed #75, original | open | (0, 0, 0, 0) | 2.299 | 456572928 |
| Signed green $b$, ordered 45-crossing PD | 2 | (2, 2, 0, 0) | 11.787 | 732037120 |
| Unknot, single positive curl | 0 | (1, 1, 1, 1), failed control | 0.526 | 55050240 |
| Unknot, closure of $\sigma_1\sigma_1^{-1}\sigma_1$ | 0 | (0, 0, 0, 0) | 0.422 | 58753024 |

The single-curl result is a normalization failure for this exact CLI input. The release terminated successfully and its output is retained. The three-crossing control reduces by a type-II move and a type-I move to the unknot. It passed, as did the signed positive control on a diagram with the nonzero refined coordinate and zero ordinary invariant. The origin of the one-crossing discrepancy has not been diagnosed. The group calculation has its own independent controls. [Single curl](unknot.json) · [Three-crossing unknot](unknot-braid.json) · [Signed positive control](b.json) · [Original control identification](../../../../numerics/codex/friend_markings/alternate/b/README.md)

[coordinate.py](coordinate.py) launches one fresh headless JVM on each specified PD, verifies the archived JAR digest, and preserves stdout, exact CLI-input hashes, CPU time, elapsed time and OS-reported peak memory. Use the case names `recipient`, `b`, `unknot` and `unknot-braid` with a fresh output path, `--java` pointing to Temurin 25.0.5.1+2 and `--jar` to the official chartreuse JAR. Per JVM the heap bound is 1536 MiB, RSS is sampled against a 2 GiB limit, and the wall bound is 240 s. The fallback control uses Spherogram 2.4.1 to convert the braid closure. [Release provenance](../../../../numerics/codex/knotjob/README.md) · [Author's program](https://www.maths.dur.ac.uk/users/dirk.schuetz/knotjob.html)
