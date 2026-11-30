# Prefix complexity of crossing orders for trace friend #11

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed computational check on checkout `4e46d2c`. Actual serving variant and effort unavailable.

The starting diagram was the supplied 87-crossing `18nh98198` trace friend at index 11. Every candidate permuted its signed PD rows, preserving each crossing and every edge label. For each selected candidate the official jar parsed its PD and ran the exact even-mode `Reidemeister.freeOfOne` preprocessing. We compared the resulting ordered rows and all 87 width entries to the modeled result. [Selected PD](best.json) · [Original input](../../../../claude/esd_friends/out/pipeline_18nh98198.json)

**Search.** We sampled 1,150 orders with deterministic random tie breaks in KnotJob's greedy order. We chose six starting crossings distinct from the supplied order's start and from one another. The six criteria gave weight to overall, early, central or late cut sizes or to positive or negative signs among the first 28 crossings. Each of the seven final candidates ran serially in `fasts` with a fixed explicit order over 𝔽₂. Each had up to 12 seconds and 600 MiB of resident memory. All seven stopped at the memory cap, taking 44.81 seconds in aggregate. The completed crossing count ranked the candidates, with fewer remaining terms as a tiebreaker. The open tangle complex used here estimates the expense of the eventual KnotJob calculation. Its prefix values have no interpretation as a refined knot invariant. [Ranking code](rank.py) · [Sampled orders, all prefix counts, digests and run measurements](prefixes.json)

| Selection criterion | First original row | Peak width | Crossings completed | Generators left | Terms left |
| --- | ---: | ---: | ---: | ---: | ---: |
| Supplied order | 0 | 16 | 41 | 51,407 | 2,399,817 |
| Width and total cost | 9 | 16 | 42 | 46,804 | 1,941,953 |
| Early cuts | 14 | 18 | 39 | 38,660 | 3,176,136 |
| Early positive crossings | 77 | 18 | 32 | 47,090 | 2,646,239 |
| Early negative crossings | 25 | 16 | 40 | 46,792 | 2,151,358 |
| Central cuts | 6 | 18 | 39 | 33,756 | 2,521,892 |
| Late cuts | 79 | 18 | 35 | 44,218 | 2,175,393 |

One official KnotJob even Sq¹ calculation used the selected order starting at original crossing 9, a 3 GiB heap, two active processors, a 4 GiB resident-memory ceiling and a 600-second wall limit. The runner records elapsed and CPU time, peak RSS, sampled RSS and the invariant line on success. The run reached its 600.06-second wall limit with 825.87 CPU seconds and 3,464,232,960 bytes peak RSS. It printed no invariant or heap error. The even Sq¹ refinement of #11 remains undetermined by this test. [Runner](attempt.py) · [Final receipt](knotjob.json)

To replay, set JAR, JVM and JAVA to the KnotJob jar, JVM shared library and Java executable, respectively. FASTS is a compiled copy of the investigation's fasts program. Use Python 3.10 or later with JPype1 installed for the order search. Elapsed-time ordering and memory cutoffs can vary with the machine.

```sh
python -B rank.py --jar "$JAR" --jvm "$JVM" --fasts "$FASTS"
python -B attempt.py --jar "$JAR" --java "$JAVA"
```
