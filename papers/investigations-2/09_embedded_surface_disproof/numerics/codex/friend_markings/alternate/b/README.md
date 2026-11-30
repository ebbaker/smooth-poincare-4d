# Alternate signed diagram for friend b

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed execution check on checkout `4e46d2c`. Actual serving model and effort unavailable.

Niedbala Giraudin supplies a second 45-crossing KnotJob diagram for friend b. The source bytes in `knotjob_friend_diagram2.txt` have SHA-256 `a3acf1cd1f8f8e1c2a01616955a7f3e6f809e29e28ac4f304a4234f2e96d5b82`. The authors' ancillary material is licensed under CC BY 4.0. [Source file](https://hexagonmath.org/api/v1/works/2611.00989v1/source?path=anc/knotjob_friend_diagram2.txt) · [Source inventory](https://hexagonmath.org/src/2611.00989v1/files)

**Signed identification.** SnapPy 3.1.1 computed a simplicial exterior isomorphism to published diagram 1 for each of the four PDs below. Every cusp matrix was −I in meridian–longitude coordinates. This map preserves the orientation of the ambient three-sphere and reverses the traversal of the knot. Geometric construction of the canonical retriangulations used floating point, followed by discrete isomorphism comparison. The maps, input hashes and both KnotJob width sequences are in [signed_profiles.json](signed_profiles.json). The [main friend replay](../../README.md) identifies published diagram 1 with the supplied friend-b PD by +I.

| Second diagram | Crossings | Peak scan width, even and odd | Sum of 3 raised to each width |
| --- | ---: | ---: | ---: |
| [Published row order](input2.json) | 45 | 12 | 1,377,325 |
| [Optimized published row order used for the panel](ordered.json) | 45 | 12 | 1,371,493 |
| [Local-move trial 12](trial_012.json) | 45 | 12 | 1,370,845 |
| [Local-move trial 44](trial_044.json) | 45 | 12 | 1,365,013 |

**Search scope.** The [order search](order.py) enumerates prefixes respecting the modeled greedy crossing-priority rule. It explored 2,433 memoized states with width cap 10 and found no admissible order for the published second PD. At width 12 it explored 10,367 states and minimized the sum of exponential costs over the viable orders. A further [Reidemeister search](reduce.py) tested 220 seeded trials, accepting 220 distinct unsigned DT keys in 109.7 seconds. These trials give a finite search of diagrams and do not give a lower bound on the girth of the knot over all diagrams. The official jar's actual even and odd preprocessing gave the widths tabulated above. The optimized original supplied diagram in the companion packet gave peak 12 and cost 1,900,909 for both variants. [Order receipt](order_result.json) · [Reidemeister receipt](reduction_search.json) · [Original diagram comparison](actual_profiles.json)

Four additional SnapPy exterior-to-link restarts on the signed second exterior used seeds 48020 through 48023 with five Pachner search tries and global simplification. They yielded 45, 49, 45 and 81 crossings. The first three all admitted width 12, with best greedy-order costs 2,968,813, 1,606,393 and 1,954,693. The last exceeded the 55-crossing scoring window. Trial 44 remained the lowest-cost diagram in this search.

**Exact lower bounds for these fixed projections.** The four-valent projection graph has one vertex per crossing and one edge per PD label. Appending a crossing toggles its four incident edges in the boundary of the prefix. A subset's boundary depends only on the subset, so a dynamic program can retain one boundary per reachable subset. Starting with the empty set, we enumerated every subset obtainable while every prefix boundary has size at most 10, including disconnected prefixes. The first empty layers for the second drawing, trials 12 and 44, and the original supplied drawing occurred at prefix sizes 31, 29, 30 and 30, respectively. The corresponding counts of reachable subsets were 12,525, 12,470, 13,245 and 10,544. Every boundary has even cardinality. Since orders of maximum width 12 exist, the minimum crossing-scan width for each of these four fixed projection graphs is exactly 12. [Implementation](cutwidth.py) · [Full layer counts](cutwidth.json)

To repeat the order search use Python 3.10 or later. The move search also needs SnapPy 3.1.1. The verification reads the published first input from the adjacent friend-markings packet and requires JPype1. Set JAR, JVM and JAVA to the installed jar, shared JVM library and Java executable, respectively.

```sh
python -B order.py
python -B cutwidth.py
python -B reduce.py
python -B verify.py --jar "$JAR" --jvm "$JVM"
python -B panel.py --jar "$JAR" --java "$JAVA" --limit 300 s0 s2 s3 sqo sbls15 scr sqs sqe
```

**KnotJob runs.** Each flag uses its own Java process, in sequence, with a 3 GiB maximum heap and two active processors. The [runner](panel.py) accepts a value only for exit 0 and a matching invariant output line. [The machine-readable receipt](panel.json) reports wall time, user plus system CPU time and peak resident memory from macOS wait4. RSS includes Java allocations beyond the heap.

| Local flag | Observed result | Wall seconds | CPU seconds | Peak RSS, MiB |
| --- | --- | ---: | ---: | ---: |
| Even Sq¹ (`-sqe`) | (2, 2, 0, 0) | 32.96 | 15.12 | 634.9 |
| Odd Sq¹ (`-sqo`) | 300-second cap | 300.42 | 86.32 | 1623.5 |
| Sum Sq¹ (`-sqs`) | 300-second cap | 300.81 | 76.53 | 1663.0 |
| Odd BLS mod 32768 (`-sbls15`) | 300-second cap | 300.55 | 90.82 | 1401.5 |
| Complete reduced LS (`-scr`) | 300-second cap | 300.39 | 80.13 | 1315.1 |
| Rasmussen over ℚ (`-s0`) | 300-second cap | 300.30 | 84.97 | 1627.0 |
| Rasmussen over 𝔽₂ (`-s2`) | 0 | 15.12 | 5.59 | 394.8 |
| Rasmussen over 𝔽₃ (`-s3`) | 0 | 52.87 | 15.31 | 437.3 |

Each cap terminated the child process before it printed a value. The observed peak RSS for these five rows ranged from 1,315 to 1,663 MiB.

**Published comparison.** The author's ancillary log gives odd Sq¹ equal to (0,0) on both signed diagrams and on the mirror. It gives the same even tuple (2,2,0,0) on both signed diagrams. The recorded commands and outputs omit wall time, CPU, memory, host hardware and Java or jar version. [Niedbala Giraudin, Proposition 3.1 and ancillary instructions](https://hexagonmath.org/pdf/2611.00989v1#page=3) · [Published KnotJob output](https://hexagonmath.org/api/v1/works/2611.00989v1/source?path=anc/knotjob_output.log)
