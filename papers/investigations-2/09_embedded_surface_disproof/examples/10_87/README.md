# 10_87 — ribbon pilot

**Disk input.** The saved one-band control on the minimal diagram stores the starting PD, band move and terminal unlink checks at `['v1.json']['10_87']['certificate']`. The receipt reports both checks passed. [Ribbon certificate collection](../../numerics/claude/esd_friends/bands/tests_all.json) · [Band and unlink conventions](../../numerics/claude/esd_friends/bands/README.md)

**Search result.** At cutoff 5.0, 1257 geodesics yielded 13 friend geodesics in 13 classes. [Note 05, §2](../../notes/claude/05_BAND_SEARCH_AND_RIBBON_KNOT_PILOT_20261130.md) · [Pilot tables](../../numerics/claude/esd_friends/out/pilot/pilot_tables.json)

| Length | Dual type | Framing | Other unknotted lift found | Crossings / girth | Ordinary s (F₂, F₃) |
| ---: | --- | --- | --- | --- | --- |
| [4.565 · #570](friend_570/README.md) | T(2,3) | -5 | no | 127 / 16 | —, — |
| 4.800 | T(2,3) | -3 | no | 72 / 16 | —, — |

A dash records an unavailable value. Alternate lifts refer to the finite search window. [Marked rows, diagrams and computations](../../numerics/claude/esd_friends/out/pilot/pilot_records_and_results.json)

**[Friend #862](friend_862/README.md).** The lift is a left-handed trefoil of framing −3. Adjunction excludes the required definite disk for this lift. Other lifts remain possible. Independent projections and several runs gave no terminal ordinary s. The 6 GiB run exhausted memory at crossing 35 of 72. A verified nonzero ordinary s for the friend, with the signed friend and ribbon-disk data, would yield an exotic sphere. [Framing and chirality](../../numerics/codex/gap_replay/verification.json) · [Fields and resource receipts](../../numerics/codex/gap_replay/results.json)

**Paired test.** Use the one-band disk above, the stored two-cusp marking and an explicit representative of its surgery gluing. The transported zero-framed meridian has odd framing −3, so this boundary map cannot extend over the traces. Carry it to the ribbon-disk Kirby diagram and try simplifying the closed handlebody. [Manolescu–Piccirillo, Definition 3.6 and Theorem 3.7](https://arxiv.org/html/2102.04391) Compare new orders to the old peak before another homology run. [Signed seed check](signed_seed_transport.json) · [Replay code](signed_seed_transport.py)

[All case records](../README.md) · [Shared input conventions and provenance](../INPUTS.md)
