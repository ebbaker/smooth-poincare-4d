# Empirical scan ordering for trace friend #20

30 November 2026. Bounded numerical packet E for Edward B. Baker III, prepared with OpenAI Codex assistance at repository revision `4e46d2c58e5f`. The actual serving model and effort were unavailable.

**The 600-second official even Sq¹ run timed out after 600.08 seconds, leaving all four coordinates for #20 unresolved.** The captured process output contains only the JVM option acknowledgement. [Full-run receipt](result.json)

The input is the oriented 72-crossing PD for the marked friend #20 of `17nh_0010647`. Each trial permutes its crossing rows, preserves their cyclic entries, translates every edge label by one for KnotJob's native format, and carries the orientation at original crossing zero, strand zero to its new position. Every trial checks against KnotJob's own link object after `Reidemeister.freeOfOne` that the diagram has one component and that the native paths agree, row by row, with the source permutation. The signed crossing counts are recorded for each trial. [Canonical input, key 20](../../../claude/esd_friends/out/pipeline_17nh10647.json)

[rank_scans.py](rank_scans.py) includes the previous width-16 order and its reverse. A seeded connected growth search starts at different crossings and minimizes the boundary width at each step, with random tie breaks. For the extra trials it retains geometrically competitive orders with different initial 22-crossing sets. This geometric screen supplies candidates. The final ranking uses actual chain computation in KnotJob's even Sq¹ routine over ℤ/4, including its truncation of homological degrees. [probe.py](probe.py) calls the release's `SInvComplex` operations through JPype in the order used by `SqOneInvariant.getComplex`, with one fresh JVM per trial and 2,200 MiB heap. After each completed tensor, simplification and truncation step, the probe saves its crossing number, remaining chain-generator count and cumulative wall time in seconds. Each process gets 10.5 seconds including startup. The order that completes the most crossings wins, with ties settled by fewer remaining generators, then less elapsed time at the last completed crossing. The ranking is machine- and load-dependent. Prefix counts measure cost and supply no refinement values. [Official release](https://www.maths.dur.ac.uk/users/dirk.schuetz/knotjob.html)

Eight scans took 84.66 seconds in total. All attained maximum girth 16. At the common depth of 27 crossings their remaining chain populations ranged from 5,024 to 32,072 generators. The following depths are completed prefixes out of 72. Each order had 40 positive and 32 negative crossings.

| Original row at start (zero-based) | Last completed crossing | Generators there |
|---:|---:|---:|
| 2 | 34 | 14,600 |
| 71 | 31 | 15,896 |
| 35 | 31 | 10,476 |
| 44 | 29 | 19,716 |
| 43 | 28 | 37,436 |
| 27 | 31 | 23,194 |
| 24 | 27 | 18,580 |
| 58 | 33 | 10,272 |

The winning permutation is the existing crossing-by-crossing beam order. The exact native input used here has SHA-256 `b851939b0e80c779a59d25509a8d5f02159643e7653896458152ac22047ddee6`. Earlier even Sq¹ receipts used other native inputs or PD import. [Earlier width-16 order](../17nh10647_20.ord) · [Earlier full attempts](../receipts/)

The full calculation uses the winning single-crossing path in native `.kjb` format so the command-line importer retains the chosen order. It uses the unmodified official jar, the `-sqe` flag, serial garbage collection, a 3,900 MiB heap and a wall limit of 600 seconds. The ordinary PD and native input have the same diagram and orientation. [Best PD](best_pd.json) · [Native input](best.kjb) · [All orders and chain-prefix measurements](ranking.json) · [Full-run receipt](result.json)

With the official jar and a matching JRE installed, JPype in the Python environment and the current directory here, the commands are

```sh
python rank_scans.py "$JVM_LIBRARY" "$KNOTJOB_JAR"
JAVA_TOOL_OPTIONS=-XX:+UseSerialGC python ../run.py 17nh10647_20 sqe \
  --java "$JAVA" --jar "$KNOTJOB_JAR" --heap 3900m --seconds 600 \
  --packed best.kjb --output fresh-result.json
```
