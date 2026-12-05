# CET-E05 · RibbonLinks rows 32–34

5 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance at `fcf83d50164b7568fcc7212ee15d4667bd702708`. The frozen packet requested a bounded Sol/ultra reader. Actual serving model and effort were unavailable to this reader. [Frozen issue and input digests](08_RIBBONLINKS_FREEZE.md) · [Execution environment and SHA-256 checks](../../numerics/03_ribbonlinks/environment.json)

**Result.** The row 5 benchmark matched. Rows 32–34 each replayed the oriented ribbon certificate and completed the prescribed search in source order. Row 34 produced three marked drilling records with an \(S^3\) filling witness. Rows 32 and 33 produced no hits in the tested window, with one unresolved drill on row 32. Row 35 is the first unexamined table index.

## Row 5 benchmark

The run recovered the archived certificate and oriented meridian-preserving cusp basis, 94 geodesics and one noncore hit. That hit was again index 6, word `hfiH`, with complex length \(1.9691028881526647-0.46974128154255923i\). The re-run reproduced the exact decorated two-cusp signature in the archived basis. The found slope was \((0,1)\), the seed-side homological longitude was \((-1,1)\), the resulting framing was \(+1\), and the seed-side lift gave the infinite-cyclic unknot presentation. The full archived and replayed hit records agree, so there was no reindexing to resolve. [Benchmark comparison](../../numerics/03_ribbonlinks/row_05_control.json) · [Archived row 5](../../../../investigations-2/09_embedded_surface_disproof/numerics/codex/census/short/seed_5.json)

## Candidate searches

The single-worker harness invoked the unchanged owner runner at Python 3.10.0, SnapPy 3.1.1, snappy_manifolds 1.4, Spherogram 2.4.1 and SymPy 1.14.0. The search used native precision, cutoff 3.5, all 25 slopes \((n,1)\) for \(-12\le n\le12\), recursion limit 20000, and the runner's seed-index randomization. The worker required a meridional comparison to the table entry before searching in the certificate PD's orientation. Rows 32 and 33 used five and two of the runner's own Dirichlet restarts, respectively. All four final spectra used the default basepoint mode. [Series-2 search and evidence conventions](../../../../investigations-2/09_embedded_surface_disproof/numerics/codex/census/README.md#shorter-search-on-additional-ribbon-knots) · [Dunfield–Gong, §§2.10 and 5.1–5.2](https://arxiv.org/pdf/2512.21825v1#page=23)

| Table row | Certificate PD seed | Geodesics | Non-generators | Old core | No \(S^3\) witness | Drill failures | Hits | Wall seconds | Peak sampled RSS, KiB |
| ---: | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 5 | `ribbon_1_13_e0b8a385` | 94 | 59 | 1 | 33 | 0 | 1 | 48.922 | 393,312 |
| 32 | `ribbon_1_14_a68d6b07` | 100 | 71 | 1 | 27 | 1 | 0 | 189.116 | 577,920 |
| 33 | `ribbon_1_14_5c132122` | 96 | 57 | 1 | 38 | 0 | 0 | 72.069 | 308,544 |
| 34 | `ribbon_1_12_67e0ce06` | 104 | 68 | 1 | 32 | 0 | 3 | 44.877 | 305,216 |

Row 32's unresolved index 40 has word `CjAKDceCLfCLF` and complex length \(3.1447843310755355-2.1258489383697334i\). The native-precision retracing reported termination in the wrong cell. The complete frozen runner message, including its own truncation, and the precise partial record are preserved. A successful drill with no \(S^3\) witness means that the simplifier did not give a trivial presentation on the tested slopes. [Row 32 result](../../numerics/03_ribbonlinks/row_32_result.json) · [Row 32 stdout](../../numerics/03_ribbonlinks/row_32_stdout.log) · [Row 33 result](../../numerics/03_ribbonlinks/row_33_result.json)

### Row 34 local leads

| Geodesic index | Word | Complex length, rounded | Filling slope | Seed-side longitude | \(k\) | Seed-side dual |
| ---: | --- | --- | --- | --- | ---: | --- |
| 5 | `DGhehe` | \(2.174873+0.740732i\) | \((0,1)\) | \((1,1)\) | −1 | Unknot |
| 55 | `aGCHgAhegEHaGhc` | \(3.034151+0.395437i\) | \((-1,1)\) | \((-1,1)\) | 0 | Unknot |
| 84 | `aaGCHgAhegEHEHEHgA` | \(3.310088+1.542974i\) | \((0,1)\) | \((-2,1)\) | +2 | Unknot |

The #55 record has the framing-zero seed-side unknot condition that motivates a trace comparison. Its exact decorated two-cusp signature and the signatures for the other two leads are in the raw result. These are three drilling records on one seed. The runner's unknot test concerns the seed-side dual. A signed trace comparison would also require the restored seed marking, the friend slope and boundary map, and the four-dimensional trace identification. This return establishes the native-precision search results on these marked inputs. [Row 34 exact result](../../numerics/03_ribbonlinks/row_34_result.json)

## Execution receipts

The supervisor used a 240-second wall cap per child and sampled child RSS every 0.5 seconds against the intended 2 GiB working-set ceiling. It checkpointed each complete seed certificate and its PD digest before verification and updated the checkpoint after replay. Certificate and PD identifiers below are SHA-256 prefixes of compact JSON. The byte hashes of all copied stdout, JSON outputs and checkpoints were checked against the terminal receipts.

| Row | Certificate digest prefix | PD digest prefix | Certificate and meridional map | Terminal receipt |
| ---: | --- | --- | --- | --- |
| 5 | `679237fce97fc9ac` | `25c13fbf06aec4ea` | [Seed](../../numerics/03_ribbonlinks/row_05_seed.json) | [Receipt](../../numerics/03_ribbonlinks/row_05_receipt.json) |
| 32 | `21dccbdbf17f6cd0` | `c6b8bd8dec917cf5` | [Seed](../../numerics/03_ribbonlinks/row_32_seed.json) | [Receipt](../../numerics/03_ribbonlinks/row_32_receipt.json) |
| 33 | `b43a0275369d91b9` | `63ae956563dc62dd` | [Seed](../../numerics/03_ribbonlinks/row_33_seed.json) | [Receipt](../../numerics/03_ribbonlinks/row_33_receipt.json) |
| 34 | `5b58a458465a1902` | `1a8007c442a3f7ca` | [Seed](../../numerics/03_ribbonlinks/row_34_seed.json) | [Receipt](../../numerics/03_ribbonlinks/row_34_receipt.json) |

The first supervisor launch hit a sandbox permission error invoking `/bin/ps` immediately after process creation. That launch was stopped at the monitor check and left an empty worker log and no seed checkpoint. A separate harmless child confirmed direct Darwin `proc_pid_rusage` sampling. The corrected supervisor completed the benchmark and candidate rows with one frozen search per row. The completed logs and receipts are stored alongside the harness. [Darwin replay supervisor](../../numerics/03_ribbonlinks/replay.py)
