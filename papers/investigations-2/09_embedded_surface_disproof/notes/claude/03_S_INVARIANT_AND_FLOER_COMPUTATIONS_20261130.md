# 03 — Rasmussen and knot Floer invariants of the friends; the `fasts` program

Date: 30 November 2026. Prepared for Edward B. Baker III by Claude Fable 5.2 (`claude-fable-5-2`, effort max, Cowork session); the program `fasts` was written and validated by an Opus helper at max effort (packet `SP4-ESD-CL-E01`). Inputs as in note 02.

## 1. Result

Every Rasmussen invariant and every knot Floer concordance invariant that could be computed on the friends of `16n68278`, `18nh_00098198` and `17nh_0010647` is zero. By note 02 this is what the theorems force on friends with unknotted duals if the Dunfield–Gong knot is slice, and it is also what one sees for the published non-slice friends; so these values decide nothing. Their uses are (i) a consistency check on the pipeline, (ii) an independent partial replay of two published values, and (iii) the record of which computations are out of reach on this machine and should be given to KnotJob.

## 2. Programs

- **khoca** (Lewark–Lobb, from PyPI) as oracle: `lib/kh.py` reads s from the last page of the unreduced spectral sequence. Checks: left-handed trefoil in SnapPy's diagram −2, 8₁₉ +6, K14n19265 s_ℚ = 0 and s_{F₂} = −2, `16n68278` 0 over ℚ, F₂, F₃, F₅, F₇. Too slow beyond about 45 crossings here (82 minutes for one 50-crossing run over F₃).
- **fasts** (`numerics/claude/esd_friends/fasts/`): C++17, no dependencies. Bar-Natan's scanning algorithm on the filtered complex of the Frobenius algebra with X² = X, with Schütz's homological truncation; reads s from the surviving generators. Conventions were fixed against the oracle, not from memory (README).
  - Validation (validated computation): 1168 diagrams (knots up to 13 crossings, mirrors, and scrambled diagrams), 3504 comparisons with khoca over F₂, F₃, F₅, no disagreement. Internal check `--check` recomputes the linear algebra at the end.
  - Large-diagram cross-check: the 50-crossing friend of `16n68278` over F₃: khoca 0 (4921 s), fasts 0 (3 s).
  - Cost is governed by the girth of the diagram (maximal number of strands cut by the scanning front): girth 12 takes seconds, girth 14 about half an hour and close to 4 GB, girth 16 is out of reach on a machine with 8 GB.
- **Knot Floer homology**: SnapPy's `knot_floer_homology` (Szabó's program); 2 s to 11 minutes on diagrams with 35 to 152 crossings.

## 3. Values

s is over F₂ and F₃; "—" means not finished (time or memory); τ, ν, ε from knot Floer homology. The Seifert genus is 3 for every friend, and the total rank of knot Floer homology is constant on each family (97, 97, 65), as it must be for the genus and plausibly for the rank since both are read from the 0-surgery.

| knot | friend | k | crossings / girth | s_{F₂} | s_{F₃} | τ, ν, ε |
|---|---|---|---|---|---|---|
| 16n68278 | #22 (Dunfield–Gong) | +1 | 50 / 12 | 0 | 0 (also khoca) | 0, 0, 0 |
| | #35 | +1 | 64 / 14 | 0 | — | 0, 0, 0 |
| | #88 | +3 | 84 / 14 | — | — | 0, 0, 0 |
| | #104 | −1 | 75 / 16 | — | — | 0, 0, 0 |
| | #164 | −1 | 138 | — | — | 0, 0, 0 |
| | #166 | +3 | 96 | — | — | 0, 0, 0 |
| | #246 | +3 | 70 / 12 | 0 | 0 | 0, 0, 0 |
| 18nh_00098198 | #11 (trace friend) | 0 | 87 / 16 | — | — | 0, 0, 0 |
| | #22 | +2 | 60 / 14 | 0 | — | 0, 0, 0 |
| | #591 | −2 | 152 / 18 | — | — | 0, 0, 0 |
| 17nh_0010647 | #12 | +2 | 35 / 10 | 0 | 0 | 0, 0, 0 |
| | #13 (Dunfield–Gong a) | −1 | 40 / 10 | 0 | 0 | 0, 0, 0 |
| | #20 (trace friend) | 0 | 72 / 16 | — | — | 0, 0, 0 |
| | #48 (Dunfield–Gong b) | −1 | 45 / 12 | 0 | 0 | 0, 0, 0 |
| | #1019 | −1 | 71 / 14 | — | — | 0, 0, 0 |
| | #1127 | −2 | 98 | — | — | 0, 0, 0 |

Not computed at all: `18nh_00098198` #94 and #268 (no diagram: the exterior check in `diagrams.py` failed on presentation simplification; a retry with re-triangulation is the fix).

Remarks.

1. For `17nh_0010647` #48 the values s_{F₂} = 0 and s_{F₃} = 0 agree with the KnotJob values reported in Niedbala Giraudin's preprint for the same knot (s_ℚ = s_{F₂} = 0). The refined values in that preprint (even Sq¹ refinement (2, 2, 0, 0)) are *not* replayed: `fasts` computes only the unrefined invariant.
2. For the two trace friends, a nonzero value of *any* slice obstruction would prove the corresponding Dunfield–Gong knot not slice (note 02, Corollary B′). Knot Floer homology gives nothing. The Rasmussen invariants and all refinements are open; the diagrams found have girth 16.
3. A longer diagram search is likely to help for #20: its volume (18.08) lies between those of #13 (40 crossings) and #48 (45 crossings), while the diagram found in 200 s has 72.

## 4. What to run next (ready-made inputs)

PD codes with checked orientation are in `numerics/claude/esd_friends/data/pipeline_*.json` and `friend_diagrams_K0_L5.0.json`.

1. KnotJob on `17nh_0010647` #20 and `18nh_00098198` #11 after diagram reduction: s over ℚ, F₂, F₃, both Sq¹ refinements, s^β, s^{β₁₅}, s̃_c. Any nonzero value settles the Dunfield–Gong knot (not slice).
2. KnotJob on `17nh_0010647` #48 to replay the preprint's Sq¹ value.
3. `fasts` on a machine with 64 GB or more for the girth-14 diagrams (#88, #1019, F₃ for #35 and `18nh` #22). By note 02 a nonzero value there would also prove the Dunfield–Gong knot not slice.

KnotJob was not downloaded or run in this session.
