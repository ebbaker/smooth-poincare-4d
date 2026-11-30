# KnotJob on the marked Dunfield–Gong friends

30 November 2026. Bounded numerical packet E-KJ and sign check B-KJ, prepared for Edward B. Baker III with OpenAI Codex assistance on checkout `4e46d2c58e5f`. The actual serving model and effort were unavailable. The author authorized acquiring and executing the official release for these three targets.

## Results by target

| Signed input | Crossings | Ordinary $s_{\mathbb F_2},s_{\mathbb F_3}$ from KnotJob | Even Sq¹ from KnotJob | Other modes |
| --- | ---: | --- | --- | --- |
| `17nh_0010647` #20 | 72 | unresolved | unresolved | See [original panel](receipts/17nh10647_20.json) and [reordered retry](receipts/17nh10647_20_retry_even.json). |
| `18nh_00098198` #11 | 87 | unresolved | unresolved | See [original panel](receipts/18nh98198_11.json) and [reordered retry](receipts/18nh98198_11_retry_even.json). |
| `17nh_0010647` #48 (b) | 45 | $0,0$ | $(2,2,0,0)$ | Odd Sq¹ $(0,0)$, sum Sq¹ $(2,2,0,0)$, odd BLS modulo 32768 $(0,0)$, complete reduced LS $(0,2)$, and $s_{\mathbb Q}=0$. |

The first published friend-b diagram, with one subtracted from its edge labels, also gives **odd Sq¹ $(0,0)$** in 170.14 seconds. This diagram has a signed peripheral identity match to the supplied PD. The crossing order matters even when two projections have the same peak width. [Odd Sq¹ receipt](receipts/17nh10647_48_published_odd.json) · [Signed diagram identity](../friend_markings/README.md)

The first archived published PD completed the rational and sum calculations in 11.47 and 30.00 seconds, respectively. On that input the odd BLS and complete reduced LS calculations finished in 80.17 and 159.64 seconds. The table uses the tuples exactly as printed by chartreuse KnotJob. [Rational and sum Sq¹](receipts/17nh10647_48_published_rational_sum.json) · [BLS and complete reduced LS](receipts/17nh10647_48_published_bls_complete.json)

The [second published diagram](../friend_markings/alternate/b/panel.json) independently returned the same even tuple in 32.96 seconds, and both finite-field ordinary values again returned zero. For each trace the packed even computation exhausted 1,200 seconds with a 4 GiB heap. Reversing the 81-region order of #11 exhausted another 780 seconds. The supplementary khoca finite-field runs reached 680 seconds on each trace. These resource stops do not determine the corresponding values. [Packed #20](receipts/17nh10647_20_packed.json) · [Packed #11](receipts/18nh98198_11_packed.json) · [Reverse #11](receipts/18nh98198_11_reversed.json) · [Khoca #20](receipts/17nh10647_20_khoca_f2.json) · [Khoca #11](receipts/18nh98198_11_khoca_f2.json)

The preprint's ancillary log also reports odd Sq¹ $(0,0)$ and $s_{\mathbb Q}=0$ for b. All completed signed control tuples were checked coordinate by coordinate. The standard inputs of 72 and 87 crossings reached their wall limits in all eight modes, 140 seconds per mode with 3 GiB heaps. A second even Sq¹ attempt in each case ran 720 seconds with a 3,500 MiB heap. The packed even inputs group the crossings into 69 and 81 twist regions, giving scan widths 14 and 16. The crossing orders, packed diagrams and separate attempts are retained in this directory. [Published log from the author](https://hexagonmath.org/api/v1/works/2611.00989v1/source?path=anc/knotjob_output.log)

A final timing-based search tested eight signed even-chain prefixes for #20 and seven scan orders for #11. The chosen #20 and #11 inputs again reached 600 seconds without a tuple. The #11 process used 825.87 combined CPU seconds and 3.23 GiB peak resident memory. [Empirical #20 order and run](trace20_empirical/README.md) · [Empirical #11 order and run](../friend_markings/alternate/trace11/README.md)

## The sliceness obstruction from friend b

On the supplied signed 45-crossing PD, Schütz's even Sq¹ computation gives $(r_+,s_+,r_-,s_-)=(2,2,0,0)$. The order is the return order of `SqOneInvariant.lipSarkize` in the release sources. The original run took 19.92 seconds. The ancillary preprint diagram and the supplied signed diagram have an orientation-preserving peripheral match with matrix $I$. The two trace friends independently recover the zero-framed unknot lift. The archived quick-access *named-knot* PDs have the opposite mirror convention to the blue RBG cores. Mirror both members to use those PDs. [Original stdout](receipts/17nh10647_48.json) · [Marked drilling, signed PDs and peripheral matches](../friend_markings/README.md) · [Niedbala Giraudin, v1](https://hexagonmath.org/2611.00989v1)

Here is the implication conditional on those numerical identifications. Write $K$ for the signed blue core of `17nh_0010647`. On the friend-b surgery map the framed meridian lifts to $(U,-1)$ in the original three-sphere. A punctured projective line in $\mathbb{CP}^2$ gives the required disk for $(U,-1)$, since its square is $+1$. If $K$ were smoothly slice in the four-ball, Nakamura's Lemma 3.5 with $X=S^4$ and $W=\mathbb{CP}^2$ would give a null-homologous disk bounded by b in the outward boundary of the punctured **negative** projective plane. Deleting a small interior ball on this disk gives an annulus from the unknot to b. Its Euler characteristic, its square and its class norm all vanish. Ren's Theorem 1 would then imply $s_+^{Sq^1}(\mathrm b)\le s_+^{Sq^1}(U)=0$. The computed second coordinate is $2$. Thus the computation reproduces the obstruction to smooth sliceness of $K$. The diffeomorphic zero traces transfer that nonsliceness to #20 by the trace embedding lemma. None of this computes a coordinate of #20. The argument singles out these knots and does not decide sliceness throughout their zero-surgery class. [Nakamura, Lemmas 2.2 and 3.5](https://arxiv.org/pdf/2203.14270#page=8) · [Ren, Theorem 1](https://arxiv.org/html/2502.20728v1) · [Trace criterion, note 02](../../../notes/claude/02_FRIENDS_DUAL_FRAMED_KNOTS_AND_TRACE_CRITERIA_20261130.md)

## Inputs and execution

The official chartreuse release archive has SHA-256 `90896bf16d32dafa852ef50837bc1cbb632a171b0a3fd682961a08f2eb23889c`. Its `KnotJob.jar` has SHA-256 `b63daf5f689660a276ed37bbca3393cb26fe62e097427cdd599647b874304718`. The unmodified command-line program ran in headless Temurin 25.0.5.1+2 on macOS arm64. The JRE archive had SHA-256 `70adbb3ce5cf924c8b60dd84272fdd5fba6d021014aa0c1f5cf66a198bd270c5`. Both archives were unpacked outside the repository. [Schütz's release and documentation](https://www.maths.dur.ac.uk/users/dirk.schuetz/knotjob.html)

[run.py](run.py) reads `pd` at keys `20` and `48` of [the 17-crossing family](../../claude/esd_friends/out/pipeline_17nh10647.json), and at key `11` of [the 18-crossing family](../../claude/esd_friends/out/pipeline_18nh98198.json). Each calculation starts a fresh JVM. Receipts give the digest of the exact input bytes, heap and wall bound, elapsed time and terminal output or failure. Each three-crossing signed control returned $+2$ or $-2$ respectively in all eight modes and all coordinates. [Positive trefoil](receipts/positive.json) · [Negative trefoil](receipts/negative.json)

| KnotJob flag | Quantity |
| --- | --- |
| `-s0`, `-s2`, `-s3` | Ordinary $s$ over $\mathbb Q,\mathbb F_2,\mathbb F_3$ respectively |
| `-sqe`, `-sqo` | Even and odd Sq¹ refinements |
| `-sqs` | Sum Sq¹ refinement, $s^\beta$ |
| `-sbls15` | Odd BLS with modulus $2^{15}$ |
| `-scr` | Reduced complete LEO refinement |

To reproduce the original friend-b computation, provide the Java executable and the official JAR. Use an output path that does not already exist.

```sh
python3 run.py 17nh10647_48 sqe --java "$JAVA_BIN" --jar "$KNOTJOB_JAR" \
  --heap 3g --seconds 240 --output /tmp/friend_b_even_replay.json
```

The following command runs all eight modes on the first published drawing, whose projection graph is nonisomorphic to that of the supplied PD even after forgetting crossing signs. The table combines the independently identified inputs, and the receipts identify the exact successful drawing for each result.

```sh
python3 run.py 17nh10647_48 s0 s2 s3 sqe sqo sqs sbls15 scr \
  --diagram ../friend_markings/hexagon/friend_K1_PD.txt --java "$JAVA_BIN" --jar "$KNOTJOB_JAR" \
  --heap 3500m --seconds 530 --output /tmp/published_b_panel.json
```

The alternative PD scans use [Reidemeister moves](reduce_diagram.py), [tie searches in the scan order](beam_order.py), and [the actual Java ordering calls](knotjob_order.py). The optional [twist-region exporter](twist_scan.py) calls KnotJob's own `combineCrossings`, permutes the resulting regions, and remaps the orientation marker. The `.kjb` files contain only those diagram records. Its bounded beam minimizes the largest cut first, then the sum of $3^{\mathrm{cut}}$. The width for that *twist-region* scan can differ from the crossing-by-crossing PD scan. KnotJob chooses a new crossing-by-crossing order in its odd engines. Signed trefoil controls also passed on the packed inputs. Example from this directory, after writing the supplied PD array to `/tmp/inputPD.json` and installing JPype in a scratch environment:

```sh
python twist_scan.py /tmp/inputPD.json /tmp/input.kjb --jvm "$JVM_LIB" --jar "$KNOTJOB_JAR" --beam 600
python3 run.py 17nh10647_20 sqe --packed /tmp/input.kjb --java "$JAVA_BIN" --jar "$KNOTJOB_JAR" \
  --heap 4g --seconds 1200 --output /tmp/trace20_even_replay.json
```

The supplementary fasts runs use the original signed PDs. For the 72- and 87-crossing diagrams the [first order](17nh10647_20.ord) and [second order](18nh98198_11.ord) are zero-based crossing indices from a 1,000-prefix connected beam. For b the [rational adaptation](../gap_replay/fasts_rational.py) was run with `--check`. All three reached the outer 1,600 MiB resident-memory limit. Separate supplementary khoca runs use the saved `*_khoca_path.json` inputs and [the same path runner as for the ribbon controls](../gap_replay/khoca_replay.py). Each input cyclically relabels the PD so that the final crossing meets the cut arc. Raw output labels distinguish the programs. No successful knot Floer or ordinary-field calculation supplies an uncomputed refinement.
