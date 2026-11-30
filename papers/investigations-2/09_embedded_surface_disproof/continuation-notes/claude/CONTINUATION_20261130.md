# Continuation note — Claude session of 30 November 2026

Prepared for Edward B. Baker III by Claude Fable 5.2 (`claude-fable-5-2`, effort max, Cowork session; Opus helpers at max effort for packets E01–E03). Task ID prefix `SP4-ESD-CL`. Repository HEAD at the start and end of the session: `75adc0e` (nothing committed; the author commits).

## 1. Status boundary

**Done in this session**

- Read the master-2 manuscript, overview and plan, and the manuscript, overview, plan and register of investigation 09 (inputs: manuscript `a8fcb7df29dc2a86`, overview `8900999c69742e1c`, plan `8cacfeabdc35b851`, register `34180b4a39a10387`).
- Read the primary sources in full text (receipt: `references/claude/SOURCE_NOTES_FRIENDS_AND_ADJUNCTION_20261130.md`).
- Notes `notes/claude/01`–`05`; scripts and data `numerics/claude/esd_friends/`; brainstorm `brainstorm/notes/claude/PATHS_FORWARD_AFTER_THE_FRIEND_CENSUS_20261130.md`.
- Manuscript: new Section 3 "Other knots with the same zero surgery" (one criterion, two propositions with proofs, one table), four sentences in the abstract, one paragraph in "Outstanding constructions", one in "Evidence and provenance", four bibliography entries, date line. Compiles with pdflatex without errors or undefined references (31 pages). New manuscript hash prefix: see §4.

**Not touched** (lead's files): `research-progress/REGISTER.md`, `research-plan/PLAN.md`, `research-overview/OVERVIEW.md`, `DRAFT_HISTORY.md`, `README.md`, the lead's `notes/`. The manuscript edit is not yet recorded in `DRAFT_HISTORY.md`; a suggested entry is in §5.

**Established at what level**

| statement | where | level |
|---|---|---|
| Any slice knot with the 0-surgery of a candidate gives an exotic sphere | note 02 §2; manuscript Criterion 3.1 | immediate from the existing criterion |
| (unknot, 0) dual implies diffeomorphic 0-traces | note 02 Prop. B; manuscript Prop. 3.2 | project theorem, working; refereed by E03 |
| unknotted dual, framing k: definite stabilization and one-sided H-sliceness | note 02 Prop. C, Cor. C′; manuscript Prop. 3.3 | project theorem, working; refereed by E03 |
| spheres from unknotted duals: Σ # N_k ≅ N_k | note 04 Prop. E | project theorem, working; refereed |
| presentation spheres: Σ_P # (n−1)(S²×S²) standard | note 04 Prop. F | project theorem, working; refereed; probably classical |
| 7 + 6 + 6 friends of the three open Dunfield–Gong knots with their (m, k) | note 02 §6 | validated computation; completeness heuristic |
| trace friends of `18nh_00098198` and `17nh_0010647` | note 02 §6–7 | Prop. B applied to a validated computation |
| s over F₂, F₃ and τ, ν, ε of the friends: all zero where computed | note 03 | validated computation |
| no ribbon disk for 13 of the 15 unpublished friends in the stated band class | note 05 §1 | heuristic negative search |
| friends of 16 ribbon knots; knotted duals; gap cases | note 05 §2 | validated computation |

**Open, in order of value** (details in the brainstorm note)

1. KnotJob on the two trace friends and on friend b of `17nh_0010647` (replay of the preprint value). Needs your permission to download and run KnotJob.
2. Question Q of note 04 for the Miller–Schupp presentation used in K6 (is one projective plane enough?), with the three properties of the lasagna invariant confirmed against Ren–Willis.
3. The ribbon-knot census restricted to gap friends (P3), and the constructive family from two surgery descriptions of one 3-manifold (P4).
4. An H-slice inequality for the refined invariants (P5), after tabulating the signs of the published values.

## 2. The two results that most need a second look

1. **The gap friend of 10₈₇** (note 05 §2, item 3). To be re-derived independently: that the dual curve is the left-handed trefoil with framing −3 (read from cyclic surgeries; the framing convention was checked only against the five links of Table 11), and that no published theorem constrains its Rasmussen invariants. The decisive computation, s over F₂, F₃ and ℚ on the 72-crossing diagram, was out of reach of this machine. If it is nonzero, SPC4 fails; that claim would need the friend relation, the ribbon disk of 10₈₇ and the invariant each replayed from scratch.
2. **The trace friends** (note 02 §6). The inputs to Proposition B, "m unknotted and k = 0" for `18nh_00098198`#11 and `17nh_0010647`#20, are single machine computations (one filling with infinite cyclic group, one homological longitude). Replay them on an independent triangulation before building on them.

The preprint value for `17nh_0010647` (even Sq¹ refinement (2, 2, 0, 0) on the 45-crossing friend) is still unreplayed; this session confirmed only the knot identification and s_{F₂} = s_{F₃} = 0.

## 3. Routing

| if you want to | read | then run or edit |
|---|---|---|
| see the mathematics | note 02 §2–5, note 04 | — |
| re-run a friend search | `numerics/claude/esd_friends/README.md` | `lib/run_friends.py <exterior.tri> 5.0 <out.json>` |
| compute s on a diagram | `fasts/README.md` | `fasts/fasts <pd.json> 2` |
| search a diagram for ribbon disks | `bands/README.md` | `bands/search.py run --pd-json FILE --key K --tag TAG --two-band` |
| extend the ribbon pilot | note 05 §2 | `lib/ribbon_pilot.py 5.0 <knot names>` then `lib/pipeline.py` on knotted-dual records |
| integrate into the register | this note §1 table | lead's decision |

## 4. Exact outputs

SHA-256 prefixes of the files as written to the repository (paths relative to this investigation):

| file | sha256 prefix |
|---|---|
| `manuscript/embedded_surfaces_and_exotic_spheres.tex` | `653b6a23b480fb17` |
| `notes/claude/01_PUBLISHED_RECORD_AND_OBSTRUCTION_WINDOW_20261130.md` | `ee3ada0a63c21b0b` |
| `notes/claude/02_FRIENDS_DUAL_FRAMED_KNOTS_AND_TRACE_CRITERIA_20261130.md` | `8679b65045216ce6` |
| `notes/claude/03_S_INVARIANT_AND_FLOER_COMPUTATIONS_20261130.md` | `6e7861c2c08476ed` |
| `notes/claude/04_STABILIZATION_AND_DISSOLUTION_20261130.md` | `fa7950a3d21b1147` |
| `notes/claude/05_BAND_SEARCH_AND_RIBBON_KNOT_PILOT_20261130.md` | `293c8568267dc6b5` |
| `brainstorm/notes/claude/PATHS_FORWARD_AFTER_THE_FRIEND_CENSUS_20261130.md` | `a4915e629b732ea4` |
| `numerics/claude/esd_friends/out/pilot/pilot_records_and_results.json` | `1e8ff13c0ecbf2fe` |

Also written: `notes/claude/README.md`, `numerics/claude/esd_friends/` (scripts, `fasts/`, `bands/`, `out/`, `data/`), and `references/claude/SOURCE_NOTES_FRIENDS_AND_ADJUNCTION_20261130.md` at the repository root. Manuscript before this session: `a8fcb7df29dc2a86`.

## 5. Suggested draft-history entry (for the lead)

> **30 November 2026 · Claude session.** Added Section 3, "Other knots with the same zero surgery": any slice knot with the candidate's zero surgery suffices (Criterion 3.1); dual framed knots; equal traces for an unknotted lift with k = 0 (Proposition 3.2); definite stabilization and one-sided H-sliceness for unknotted lifts (Proposition 3.3); Table 1 with seven knots sharing the zero surgery of 16n68278; trace companions for 18nh_00098198 and 17nh_0010647; band search and ribbon-knot control. Sources: `notes/claude/01`–`05`, `numerics/claude/esd_friends/`. Proofs independently read (packet E03).

## 6. Prompt for the next session

> Continue investigation 09 from `continuation-notes/claude/CONTINUATION_20261130.md`. Read `notes/claude/02`, `04`, `05` and the brainstorm note of 30 November. First tasks: (1) if KnotJob is authorised, compute the refined invariants on the trace friends of `17nh_0010647` and `18nh_00098198` and on friend b, using the PD codes in `numerics/claude/esd_friends/out/`; (2) a proof packet on Question Q for the native Miller–Schupp presentation; (3) scale the ribbon-knot census with the gap filter (start from `lib/ribbon_pilot.py`, seeds from `snappy.RibbonLinks`), recomputing first the gap cases recorded in note 05 on an independent diagram and with khoca. Keep Claude files in `claude` subfolders, do not edit the lead's register, do not commit.

## 7. Session record

Chat history: not captured by this session. It is listed under "Awaiting capture" in `chat-histories/claude-cowork/README.md` of this investigation, with session id `cse_017B3FcV257x4PfvM1n3oVQL`. Reason: the reader's output must pass through the conversation twice, and the session did not have the working context left for it after a long run.
