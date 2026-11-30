# 10_35 — ribbon pilot

**Disk input.** The saved one-band control on the minimal diagram stores the starting PD, band move and terminal unlink checks at `['v1.json']['10_35']['certificate']`. The receipt reports both checks passed. [Ribbon certificate collection](../../numerics/claude/esd_friends/bands/tests_all.json) · [Band and unlink conventions](../../numerics/claude/esd_friends/bands/README.md)

**Search result.** At cutoff 5.0, 1268 geodesics yielded 32 friend geodesics in 8 classes. [Note 05, §2](../../notes/claude/05_BAND_SEARCH_AND_RIBBON_KNOT_PILOT_20261130.md) · [Pilot tables](../../numerics/claude/esd_friends/out/pilot/pilot_tables.json)

| Length | Dual type | Framing | Other unknotted lift found | Crossings / girth | Ordinary s (F₂, F₃) |
| ---: | --- | --- | --- | --- | --- |
| 4.966 | 7_2 | +4 | no | 44 / 10 | 0, 0 |

A dash records an unavailable value. Alternate lifts refer to the finite search window. [Marked rows, diagrams and computations](../../numerics/claude/esd_friends/out/pilot/pilot_records_and_results.json)

**[Friend #1159](friend_1159/README.md).** The independent signed lift is the positive-chirality twist knot 7₂ of framing +4. A verified positive crossing switch gives a disk of square −4 after blowup, closing the suspected one-sided definite-disk gap on this lift. Khoca returned ordinary s = 0 over F₂, F₃ and ℚ. [Switch and square](../../notes/codex/PILOT_DEFINITE_DISK_20261130.md) · [Field checks](../../numerics/codex/gap_replay/results.json) · [Disk boundary identification](../10_87/signed_seed_transport.json)

The signed seed replay finds two isometries inducing the identity peripheral matrix. Choose one actual map for the closed comparison. The even framing +4 allows a property U test after transporting its framed meridian. Even parity alone only gives topological trace extension. [Manolescu–Piccirillo, Definition 3.6 and Theorem 3.7](https://arxiv.org/html/2102.04391)

[All case records](../README.md) · [Shared input conventions and provenance](../INPUTS.md)
