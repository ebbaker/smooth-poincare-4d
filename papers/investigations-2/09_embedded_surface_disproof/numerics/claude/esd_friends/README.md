# esd_friends: friends of the Dunfield–Gong knots and of ribbon knots

Scripts and data behind `notes/claude/01`–`05` (30 November 2026). Written in a Claude Cowork session for Edward B. Baker III; `fasts/` and `bands/` were written by Opus helpers (packets E01, E02) and have their own READMEs.

Environment: Python 3.11 with `snappy` 3.x and `spherogram` 2.4.1 from PyPI (no Sage); `khoca` from PyPI for the oracle in `lib/kh.py`; `g++ -O3 -march=native -std=c++17 -o fasts/fasts fasts/fasts.cpp` for the s-invariant program. Scripts take this folder as root (override with `ESD_ROOT`); create `logs/` before running.

| path | content |
|---|---|
| `lib/friends.py`, `run_friends.py` | geodesic friend search with dual framed knot (m, k) |
| `lib/dual_J.py`, `dual_hand.py` | knot types of both dual curves; handedness of knotted duals |
| `lib/table11.py`, `check_side.py`, `inputs.py` | rebuild of the Table 11 links; identification of the low-crossing side |
| `lib/diagrams.py`, `diagrams2.py`, `order.py`, `pipeline.py` | diagrams from exteriors with orientation check; girth; s over F₂, F₃ |
| `lib/kh.py` | khoca oracle |
| `lib/hfk_*.py` | τ, ν, ε through SnapPy |
| `lib/ribbon_pilot.py`, `pilot_tables.py` | friends of ribbon knots; tables of note 05 |
| `fasts/` | s-invariant over F_p (C++), wrapper, validation set of 1168 diagrams |
| `bands/` | band search (`bands.py`, `search.py`, `certify.py`), `runs_all.json`, `tests_all.json` |
| `data/*.tri` | exteriors of the three knots with standard framing |
| `out/friends_*_L5.0.json` | every geodesic up to length 5 with its status; friend records carry isometry signatures and peripheral data |
| `out/pipeline_*.json`, `friend_diagrams_K0_L5.0.json`, `lowgirth_K0.json` | PD codes with checked orientation, s values |
| `out/hfk_friends.json`, `out/hfk_pilot.json` | knot Floer invariants |
| `out/pilot/` | friend records for the ribbon-knot pilot and its pipeline outputs |

Record keys in the friend files: `index`, `length` (real, imaginary), `word` (in the unsimplified fundamental group, as used by `drill_word`), `class` (image in H₁), `status`, `S3_slopes` (n with (n,1) filling S³ in the drilled basis), `k`, `m_unknot`, `m_longitude`, `X_isosig`, `Y_isosig`, `X_volume`.

Known weaknesses: completeness of geodesic lists is numerical; `exterior_to_link` leaks memory (each search runs in a child process); `friend_exterior` can fail when SnapPy does not simplify a trivial group presentation (two friends of `18nh_00098198` have no diagram for this reason).
