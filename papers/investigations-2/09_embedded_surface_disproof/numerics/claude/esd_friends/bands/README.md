# bands/ — oriented band-move (ribbon) search on planar diagrams

Task SP4-ESD-CL-E02.  Everything here was written from scratch for this task except that SnapPy/Spherogram are
used for (a) link objects (simplification, sublinks, exteriors), (b) the two unlink tests, (c) exterior isometry checks, and
(d) as an *independent cross-check* of the band construction (Spherogram 2.4.1 ships the Dunfield–Gong band code
`spherogram.links.bands`; it was used only for comparison in `tests/crosscheck_dg.py`, never in the search).

Claim labels used below: **[certificate]** = machine-checkable object stored on disk and re-verified;
**[validated]** = computation whose implementation was validated as described; **[heuristic]** = a search of
stated scope, which proves nothing when it finds nothing.

---------------------------------------------------------------------------------------------------------------

## 1. Files

| file | content |
|---|---|
| `bands.py` | library: `Diagram` (PD parsing, orientation, faces), band descriptors, `build_region`/`apply_band` (band move), `enumerate_bands`, `FastFilter` (ν-filter), linking numbers, knottedness test, `unlink_test_simplify`, `unlink_test_group`, `verify_certificate` |
| `search.py` | driver: 1-band stage on several diagrams, then 2-band stage; writes `runs/<tag>.json` and `runs/<tag>.log` |
| `summarize.py`, `finalize_readme.py`, `README_results.txt`, `README_weaknesses.txt` | regenerate the tables / text blocks of this README from the JSON files |
| `tests/selftest.py`, `tests/selftest.log` | conventions, Alexander system, band construction, fast filter vs direct computation |
| `tests/crosscheck_dg.py`, `tests/crosscheck_dg.json` | set comparison with the Dunfield–Gong implementation |
| `tests/run_validation.py`, `tests/v1.json`, `tests/v2.json`, `tests/v2b.json`, `tests/v2c.json`, `tests/v3.json`, `tests/v3friends.json` (+ `.log`, `.out`) | V1/V2/V2b/V2c/V3 (every found certificate is stored inside these JSON files) |
| `runs/<tag>.json`, `runs/<tag>.log` | target runs (exact counts per diagram) |
| `run_priority.sh`, `run_rest.sh`, `run_queue2.sh` … `run_queue6.sh` | the exact command sequences used (they ran one after another; `run_rest.sh` produced `tests/v3friends*` and the first V2 diagram, `run_queue2.sh` most of V2, `run_queue3.sh` V2b, `run_queue4.sh` V2c and the remaining targets, `run_queue5.sh` V2d (stopped, no output), `run_queue6.sh` the second pass on the two top targets; each queue was stopped and replaced by the next one at a step boundary, completed steps are resumed from the JSON files) |
| `certify.py` | independent re-verification of a target certificate, writes `CERTIFICATE_<tag>/` (never needed) |
| `make_friend_diagram.py` | diagram for 17nh10647 #1127, whose pipeline diagram step crashed |

## 2. Conventions

* PD codes: SnapPy/Spherogram/KnotTheory convention; each 4-tuple lists edge labels counterclockwise starting at
  the incoming under-strand (positions 0,2 under, 1,3 over).  A *slot* is `(crossing index, position)`.
  Orientation is read from the PD (position 0 incoming, 2 outgoing); over-strand directions follow by tracing.
  Components without under-passes are oriented from the labels exactly as Spherogram does.
  Checked against Spherogram's crossing signs on 8 diagrams (`tests/selftest.log` [1]).
* Faces: orbits of σ(s) = (j, l+1 mod 4) where (j,l) = glue(s); an orbit element s means "leave crossing s[0]
  through position s[1]; the face is on the right".  Connected diagrams have F = n+2 (asserted).
* Band descriptor (`band_to_json`): `{'a': slot, 'path': [slots], 'over': [bool], 'b': slot, 'h': int}`.
  `a` is an occurrence of the first foot's edge on face F_0; `path[i]` is the occurrence (on F_{i}) of the i-th
  crossed edge, F_{i+1} = face on its other side; `b` is the second foot's occurrence on the last face; `over[i]`
  = band passes over the i-th crossed edge (both band edges; 2 new crossings per crossed edge); `h` = half
  twists (|h| ≤ 2), all placed next to the a-foot.  Only *oriented* bands are generated: h is even iff the two
  feet traverse their face in the same rotational sense relative to the link orientation (this is forced, and
  checked again when the band region is oriented).  Fission only: both feet on the same component.
  The descriptor also stores the PD edge labels of the feet/crossed edges for human reading.
* Band move construction (`build_region`, `apply_band`): the band strip is given coordinates x (from a to b),
  y (left).  New crossings: |h| twist crossings, then for each crossed edge a "top" and a "bottom" crossing.
  The gluing is explicit (slot ↔ slot), the orientation of every new slot is obtained by tracing each strand of
  the band region from its outgoing old end, and the result is written as a PD with labels consecutive along
  components (Spherogram's orientation rule).  Every banded diagram is checked to have #components+1 components
  and n+|h|+2·len(path) crossings; Spherogram re-checks planarity when the PD is loaded.

## 3. Search space and enumeration (deterministic)

For a diagram D: every simple face path F_0,…,F_m (m ≤ max_len, default 2) with distinct crossed edges, every
pair of feet a ∈ ∂F_0, b ∈ ∂F_m on distinct edges (distinct from the crossed edges) of the same component,
every over/under pattern (2^m) and every h ∈ [−2,2] of the orientation-compatible parity.  A band and its
reverse (same band read from b to a) are counted once.  A band whose foot is adjacent (at a crossing c, along
the face) to the first/last crossed edge and can slide through c to a *valid, strictly shorter* band (the foot's
strand at c is over iff the band is over that edge) is pruned: the slid band is an isotopic band move and is
itself enumerated.  Counts `raw`, `pruned_slide`, `enumerated` are recorded for every diagram.
Cross-check: for 4_1, 5_2, 6_1, 7_4, 8_20 the sets of hyperbolic link types (isometry signatures of the link
exteriors) produced by all my bands of path length ≤ 1, |h| ≤ 2 are *identical* to those produced by the
Dunfield–Gong implementation (`simple_bands`, max_band_len 3) (`tests/crosscheck_dg.json`) **[validated]**.

Optional extension used in the `_pass2` runs (`enumerate_long_uniform_bands`, `--long L`): for every foot a and
every face at dual distance 3..L from a's face, one BFS-shortest face path (deterministic), every foot b on that
face, and only the two uniform patterns (band entirely over / entirely under every crossed edge).

## 4. Filters — each is a NECESSARY condition (proofs)

**The invariant.**  For an oriented link L with group G and φ: G → ⟨t⟩ sending oriented meridians to t, let
A_φ(G) = H_1(X̃, p̃) be the Alexander module (presented by the Fox Jacobian of *any* finite presentation of G).
For a field F = F_p and t0 ∈ F^×, put ν_{p,t0}(L) = dim_F A_φ(G) ⊗ F_{t0}.  It is computed as N − rank of the
"edge system" (one variable per edge, two rows per crossing: x[o_in] − x[o_out] = 0 and
x[u_out] − t0^s x[u_in] − (1 − t0^s) x[o_in] = 0, s = crossing sign), which is the Wirtinger system with arcs
subdivided; its kernel is the space of Alexander-quandle colourings (Fox p-colourings at t0 = −1).
Checked: ν ≥ 2 exactly at the roots of Δ for 7 knots × mirrors × 2 diagrams × 6 primes × all t0
(`selftest` [2]) **[validated]**.

* (U) Unlink of m components: G free on meridians, A_φ ≅ Λ^m, so ν = m for every (p,t0).
* (B) **One oriented band changes ν by at most 1.**  Let L' = L + band b, Y = S³ − ν(L ∪ b).  Then
  S³ − ν(L) = Y ∪ (2-handle along the meridian of the core arc of b) and S³ − ν(L') = Y ∪ (2-handle along the
  meridian of the dual arc).  Because b is oriented, L and L' are homologous in ν(L ∪ b), so φ_L and φ_L'
  restrict to the same map on π_1(Y) and both kill the attaching curves.  Hence the Fox matrices of
  π_1(S³−L), π_1(S³−L') are that of π_1(Y) plus one row each, ranks increase by ≤ 1, and
  ν(L), ν(L') ∈ [ν(Y)−1, ν(Y)].
* (R) In any n-band ribbon presentation, read from K downward, K = L_0 → L_1 → … → L_n = U_{n+1} by oriented
  *fission* bands (each band splits one component; the bands are disjoint, so any order works).  By (U),(B):
  **ν_{p,t0}(L_j) ≥ j+1 = #components(L_j) for every p, t0.**
* (lk) All pairwise linking numbers of every L_j vanish (lk(A,B) = lk(A,B₁)+lk(A,B₂) when a band disjoint from A
  splits B, and the final unlink has lk = 0).
* (Kn) Every component of U_{n+1} is unknotted; a component of L_j that no later band touches is a component of
  U_{n+1}.  Knottedness test (sound): the first minor of the arc Alexander matrix of the component at (p,t0)
  equals ±t0^k·Δ(t0); for the unknot it is in {±t0^k : |k| ≤ 2n+3}; any other value proves Δ ≠ 1, hence knotted.
  (Checked against Δ of 6 knots, mirrors and messy diagrams; K11n34 (Δ = 1) and unknotted components are not
  flagged.)

**Filters actually applied** (5 pairs (p,t0): (2³¹−1, 48271), (10⁹+7, −1), (998244353, 3141592),
(2³¹−1, −1), (10⁹+9, 271828); each test is necessary, so any conjunction is necessary):

| stage | object | test | justification |
|---|---|---|---|
| 1 | L_1 = K + band (2 comp.) | ν_{p,t0}(L_1) ≥ 2 for all 5 pairs (fast filter, early exit) | (R), j=1; covers "det = 0" (t0 = −1) and "Alexander nullity ≥ 2" (generic t0) |
| 1 | survivors | all pairwise lk = 0 (exact, from crossing signs) | (lk) |
| 1 (1-band final) | survivors | ν = 2 exactly at all 5 pairs; no component certainly knotted | (U), (Kn) |
| 1 (1-band final) | survivors | skip the expensive test if R1/R2 moves split off unknots and the rest is isometric to K | then K is a component, not an unlink |
| 2 (intermediate) | L_1 | not both components certainly knotted; the 2nd band is attached only to a component whose partner is not certainly knotted | (Kn) |
| 2 | L_2 = L_1 + band (3 comp.) | ν ≥ 3 at all 5 pairs; lk = 0; ν = 3 exactly; no knotted component | (R) j=2, (lk), (U), (Kn) |

Scope reductions in stage 2 (these are *not* necessary conditions, they only restrict the heuristic search
and are counted): duplicate L_1 (same isometry signature of the link exterior) are searched once; L_1 that is
K ⊔ (split unknot) is skipped, since a 2-band presentation through it yields a 1-band presentation of K, which
is searched directly; the second band is searched with path length ≤ 1 (`--len2`, default 1) on the
Spherogram-simplified L_1 diagram when that is verified to be the same link (isometry extending to the link),
otherwise on the raw L_1 diagram; L_1 are processed in order of crossing number until the stage-2 CPU budget
is exhausted (`timeout_skipped` counts the rest).

**Fast filter (how ν(L_1) is computed without building L_1).**  For each (p,t0), the RREF of [S | I] of the base
edge system S is computed once.  Cutting the edges in C (feet + crossed edges) gives the tangle system
S x + Σ_{e∈C} h_e δ_e = 0 (h_e = coefficients at the head slot of e, δ_e = value jump across the cut).  Its
solution space is parametrised injectively by ker S plus particular solutions T(−h_e) for δ in the null space of
the solvability conditions (left-kernel rows of T).  The band region (new crossings and gluings, from the same
`build_region` used to build the PD) adds a few equations in the cut-edge values and internal band variables;
ν(L_1) = (#parameters) − rank(small matrix).  Validation: 1350 random bands (knots and 2-component bases)
fast = direct (`selftest` [4],[4b]); in every run a random 0.2% of all candidates (all five or up to the first
failing (p,t0)) and the first 25 filter survivors (plus 2% more, ≤ 60 per diagram) are recomputed directly from the
full PD of the banded link: 12114 sampled candidates and 1952 survivors across all runs and V1–V3, **0 disagreements** (fields `sample_mismatch`, `direct_nu_disagree`) **[validated]**.

## 5. Unlink certificates

Only these count: (i) Spherogram `simplify('basic')`, or `simplify('global')` (with up to 4 `backtrack`
retries), reaches a diagram with 0 crossings and exactly m unknotted components; (ii) SnapPy's simplified
presentation of π_1 of the exterior has m generators and no relators (a link with free group of rank m is
trivial).  In the search, the order is basic simplify → group test → one global simplify; whenever one test
succeeds the other is run too and both outcomes are recorded.  A certificate stores the original PD, for each
band the diagram PD it is applied to, the band descriptor, the PD after the band, and the test outcomes.
`verify_certificate(cert)` rebuilds every band move from the stored diagram and descriptor, checks the rebuilt PD
equals the stored one, checks (if the diagram of band 1 is not the original PD) exterior isometry with the
original, checks that each later diagram is identical or link-isometric to the previous result, and re-runs both
unlink tests from scratch.

## 6. Validation

### V1 — ribbon knots on minimal diagrams  [certificates]

| knot | crossings | certificate | bands | band (path length, h) | certificate tests | re-verified | CPU s |
|---|---|---|---|---|---|---|---|
| 6_1 | 6 | yes | 1 | [[2, 1]] | (i)+(ii) | [True, True] | 0.2 |
| 8_8 | 8 | yes | 1 | [[1, 0]] | (i)+(ii) | [True, True] | 0.4 |
| 8_9 | 8 | yes | 1 | [[2, 0]] | (i)+(ii) | [True, True] | 0.3 |
| 8_20 | 8 | yes | 1 | [[2, 0]] | (i)+(ii) | [True, True] | 0.3 |
| 9_27 | 9 | yes | 1 | [[2, 0]] | (i)+(ii) | [True, True] | 0.4 |
| 9_41 | 9 | yes | 1 | [[1, 0]] | (i)+(ii) | [True, True] | 0.4 |
| 9_46 | 9 | yes | 1 | [[0, 0]] | (i)+(ii) | [True, True] | 0.6 |
| 10_3 | 10 | yes | 1 | [[1, -1]] | (i)+(ii) | [True, True] | 0.7 |
| 10_22 | 10 | yes | 1 | [[0, 1]] | (i)+(ii) | [True, True] | 0.6 |
| 10_35 | 10 | yes | 1 | [[2, 1]] | (i)+(ii) | [True, True] | 0.6 |
| 10_42 | 10 | yes | 1 | [[2, 1]] | (i)+(ii) | [True, True] | 0.5 |
| 10_48 | 10 | yes | 1 | [[2, 1]] | (i)+(ii) | [True, True] | 0.6 |
| 10_75 | 10 | yes | 1 | [[0, 1]] | (i)+(ii) | [True, True] | 0.5 |
| 10_87 | 10 | yes | 1 | [[0, 1]] | (i)+(ii) | [True, True] | 0.4 |
| 10_99 | 10 | yes | 1 | [[2, 0]] | (i)+(ii) | [True, True] | 0.6 |
| 10_123 | 10 | yes | 1 | [[2, 1]] | (i)+(ii) | [True, True] | 0.3 |
| 10_129 | 10 | yes | 1 | [[2, 0]] | (i)+(ii) | [True, True] | 0.4 |
| 10_137 | 10 | yes | 1 | [[0, -1]] | (i)+(ii) | [True, True] | 0.4 |
| 10_140 | 10 | yes | 1 | [[0, 0]] | (i)+(ii) | [True, True] | 0.8 |
| 10_153 | 10 | yes | 1 | [[0, 0]] | (i)+(ii) | [True, True] | 0.8 |
| 10_155 | 10 | yes | 1 | [[0, 0]] | (i)+(ii) | [True, True] | 0.5 |
| 3_1#-3_1 | 6 | yes | 1 | [[0, 1]] | (i)+(ii) | [True, True] | 0.5 |
| 4_1#-4_1 | 8 | yes | 1 | [[2, 2]] | (i)+(ii) | [True, True] | 0.9 |
| 5_2#-5_2 | 10 | yes | 1 | [[0, 1]] | (i)+(ii) | [True, True] | 1.3 |

All certificates were re-verified by `verify_certificate` (both tests).  With the given minimal diagrams every
listed knot has a ribbon disk found by ONE band of path length ≤ 2 and |h| ≤ 2 in at most ~1.5 s CPU.

### V2 — messy diagrams (40–90 crossings) of the same ribbon knots  [validated computation; calibration]

Diagrams: `backtrack(60–120 steps)` of the minimal diagram, optionally `simplify('basic')`, kept if 40–90
crossings and exterior isometric to the minimal diagram.  Search: exhaustive 1-band (path ≤ 2, |h| ≤ 2), then
2-band (second band path ≤ 1) for 30 s CPU.

| diagram | crossings | found | bands | band (path length, h) | stage-1 bands | stage-1 filter pass | L1 searched (stage 2) | CPU s |
|---|---|---|---|---|---|---|---|---|
| 6_1_messy0 | 84 | yes | 1 | [[0, 1]] | 1040832 | 102304 | None | 179.7 |
| 6_1_messy1 | 61 | yes | 1 | [[1, 2]] | 229888 | 23817 | None | 37.6 |
| 6_1_messy2 | 82 | yes | 1 | [[0, 1]] | 215296 | 20723 | None | 38.0 |
| 8_8_messy0 | 86 | yes | 1 | [[0, 1]] | 249088 | 19879 | None | 39.3 |
| 8_8_messy1 | 68 | yes | 1 | [[1, 1]] | 206779 | 10924 | None | 32.0 |
| 8_8_messy2 | 81 | yes | 1 | [[0, 1]] | 223488 | 15000 | None | 37.4 |
| 8_20_messy0 | 62 | yes | 1 | [[1, 0]] | 125969 | 12237 | None | 21.0 |
| 8_20_messy1 | 71 | yes | 1 | [[0, -1]] | 188857 | 17156 | None | 33.8 |
| 8_20_messy2 | 90 | yes | 1 | [[0, -1]] | 196096 | 15277 | None | 37.4 |
| 9_46_messy0 | 57 | yes | 1 | [[0, -1]] | 140800 | 23332 | None | 30.2 |
| 9_46_messy1 | 70 | yes | 1 | [[0, 0]] | 175436 | 29757 | None | 34.0 |
| 9_46_messy2 | 63 | yes | 1 | [[0, 0]] | 158090 | 26655 | None | 31.4 |
| 10_140_messy0 | 66 | yes | 1 | [[0, 0]] | 210176 | 20742 | None | 38.2 |
| 10_140_messy1 | 80 | yes | 1 | [[0, 0]] | 224768 | 15171 | None | 38.2 |
| 10_140_messy2 | 46 | yes | 1 | [[0, 0]] | 109280 | 16088 | None | 20.9 |
| 10_153_messy0 | 73 | yes | 1 | [[2, 1]] | 232841 | 13856 | None | 36.3 |
| 10_153_messy1 | 86 | yes | 1 | [[2, 2]] | 227072 | 17498 | None | 37.8 |
| 10_153_messy2 | 58 | yes | 1 | [[2, -1]] | 115800 | 9757 | None | 18.7 |

V2 success: 18 / 18 messy diagrams

These diagrams are random Reidemeister perturbations of the minimal diagram, so the short ribbon band of the
minimal diagram usually survives as a short band; V2 is therefore an *optimistic* calibration.  Two further
calibrations were added that are closer to the situation of the targets (a knot presented by a diagram produced
by `simplify('global')`, unrelated to any ribbon presentation):

### V2b/V2c — random fusion-number-1 ribbon knots in simplified diagrams  [validated computation; calibration]

Construction (`tests/run_validation.py v2b|v2c`, fixed seeds): take the 2-component unlink produced by a V1
certificate, scramble it by `backtrack` (V2b: 20–60 steps, V2c: 80–160 steps; the unlink is re-certified by the
group test), join the two components by a *random long fusion band* (random simple face path of length 5–12 in
V2b, 12–30 in V2c, random over/under pattern, random admissible twist), and apply `simplify('global')`; keep the
knot if it is hyperbolic with 15–90 (V2b) or 30–90 (V2c) crossings.  Each such knot is ribbon with fusion
number ≤ 1 *by construction*; the search (exactly as for targets, with a 40 s stage-1 cap) is then run on the
simplified diagram, which carries no trace of the construction.

| ribbon knot (construction) | crossings (simplified) | unlink diagram | fusion band path length | found | bands | band found (path length, h) | stage-1 bands | CPU s |
|---|---|---|---|---|---|---|---|---|
| R06_from_3_1#-3_1_18cr | 18 | 39 cr. (from 3_1#-3_1) | 12 | yes | 1 | [[2, 0]] | 7431 | 1.2 |
| R08_from_6_1_16cr | 16 | 32 cr. (from 6_1) | 8 | yes | 1 | [[2, 1]] | 5587 | 0.8 |
| R09_from_10_35_21cr | 21 | 50 cr. (from 10_35) | 5 | yes | 1 | [[0, 1]] | 10535 | 1.6 |
| R11_from_10_48_26cr | 26 | 46 cr. (from 10_48) | 8 | yes | 1 | [[1, 1]] | 12815 | 1.8 |
| R13_from_4_1#-4_1_16cr | 16 | 53 cr. (from 4_1#-4_1) | 11 | yes | 1 | [[2, -2]] | 8655 | 1.3 |
| R14_from_4_1#-4_1_17cr | 17 | 69 cr. (from 4_1#-4_1) | 8 | yes | 1 | [[0, 0]] | 6222 | 0.8 |
| R15_from_10_48_25cr | 25 | 74 cr. (from 10_48) | 8 | yes | 1 | [[0, 0]] | 10872 | 1.4 |
| R18_from_10_22_17cr | 17 | 28 cr. (from 10_22) | 8 | yes | 1 | [[2, 0]] | 6733 | 1.1 |
| R26_from_10_3_15cr | 15 | 25 cr. (from 10_3) | 5 | yes | 1 | [[0, 1]] | 6240 | 0.9 |
| R27_from_9_27_20cr | 20 | 31 cr. (from 9_27) | 11 | yes | 1 | [[2, 1]] | 9320 | 1.3 |

V2B success: 10 / 10

| ribbon knot (construction) | crossings (simplified) | unlink diagram | fusion band path length | found | bands | band found (path length, h) | stage-1 bands | CPU s |
|---|---|---|---|---|---|---|---|---|
| R04_from_10_155_41cr | 41 | 113 cr. (from 10_155) | 16 | yes | 1 | [[0, -1]] | 20104 | 3.3 |
| R08_from_8_20_39cr | 39 | 93 cr. (from 8_20) | 12 | yes | 1 | [[2, 1]] | 19307 | 5.3 |
| R16_from_10_22_34cr | 34 | 80 cr. (from 10_22) | 14 | yes | 1 | [[2, -1]] | 15269 | 2.0 |
| R18_from_10_42_41cr | 41 | 111 cr. (from 10_42) | 14 | yes | 1 | [[1, 0]] | 21951 | 3.2 |
| R21_from_10_129_34cr | 34 | 124 cr. (from 10_129) | 14 | yes | 1 | [[0, 0]] | 17729 | 2.8 |
| R36_from_10_129_38cr | 38 | 159 cr. (from 10_129) | 15 | yes | 1 | [[2, -1]] | 19264 | 3.3 |
| R38_from_6_1_31cr | 31 | 89 cr. (from 6_1) | 13 | yes | 1 | [[2, -1]] | 16853 | 2.7 |
| R43_from_4_1#-4_1_39cr | 39 | 162 cr. (from 4_1#-4_1) | 21 | yes | 1 | [[0, 1]] | 27699 | 4.2 |
| R44_from_10_42_33cr | 33 | 110 cr. (from 10_42) | 15 | yes | 1 | [[2, 0]] | 15523 | 2.3 |
| R63_from_10_153_30cr | 30 | 89 cr. (from 10_153) | 13 | yes | 1 | [[2, -1]] | 16487 | 3.4 |

V2C success: 10 / 10

V2d (same construction, unlink scrambled by 200–260 moves, fusion band path length 30–60, kept if 45–90
crossings) was started but produced no admissible instance in 4.5 CPU minutes (each attempt needs a
`simplify('global')` of a ~250-crossing diagram) and was stopped: **the calibration stops at 41 crossings.**

### V3 — non-slice controls  [validated computation]

Small knots (1-band exhaustive + 2-band stage, 30 s):

| knot | crossings | certificate | stage-1 bands | filter pass | unlink-tested | L1 searched | stage-2 bands | CPU s |
|---|---|---|---|---|---|---|---|---|
| 3_1 | 3 | none | 210 | 18 | 18 | 18 | 3348 | 6.7 |
| 4_1 | 4 | none | 390 | 24 | 24 | 0 | 0 | 0.4 |
| 5_1 | 5 | none | 950 | 50 | 50 | 50 | 18420 | 26.8 |
| 5_2 | 5 | none | 704 | 36 | 36 | 0 | 0 | 0.7 |
| 6_2 | 6 | none | 1079 | 42 | 42 | 0 | 0 | 0.9 |
| 7_4 | 7 | none | 1694 | 54 | 54 | 0 | 0 | 1.3 |
| 8_19 | 8 | none | 1670 | 56 | 56 | 12 | 6439 | 34.6 |
| K11n34 | 11 | none | 3186 | 140 | 140 | 4 | 2813 | 25.7 |

Friend controls (known non-slice, 40–50 crossings; 1-band exhaustive + 2-band 60 s):

| knot | crossings | certificate | stage-1 bands | filter pass | unlink-tested | L1 searched | stage-2 bands | CPU s |
|---|---|---|---|---|---|---|---|---|
| 16n68278_22 | 50 | none | 22136 | 402 | 359 | 15 | 39591 | 88.8 |
| 17nh10647_13 | 40 | none | 18776 | 693 | 233 | 25 | 61522 | 59.6 |
| 17nh10647_48 | 45 | none | 20867 | 530 | 286 | 18 | 46796 | 76.9 |

No control produced a certificate.

## 7. Target runs  [heuristic]

| tag | diagrams (crossings) | stage-1 bands (len<=2) | long uniform bands | ν-filter pass | lk≠0 | knotted comp. | K⊔U (R1/R2 + isometry) | full unlink tests | stage 2: L1 total / dupes / K⊔U / searched / skipped | stage-2 bands | stage-2 ν pass | stage-2 unlink tests | certificates | CPU s |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 16n68278_i104 | given(75), backtrack0(75) | 67783 | - | 1607 | 0 | 280 | 600 | 727 | not run | 0 | 0 | 0 | 0 | 138.1 |
| 16n68278_i164 | given(138) | 76715 | - | 960 | 0 | 185 | 552 | 223 | not run | 0 | 0 | 0 | 0 | 103.4 |
| 16n68278_i166 | given(96), backtrack0(96) | 99251 | - | 1037 | 0 | 28 | 768 | 241 | 507 / 1 / 503 / 3 / 0 | 19046 | 980 | 0 | 0 | 113.8 |
| 16n68278_i246 | given(70), backtrack0(70) | 70093 | - | 937 | 0 | 144 | 560 | 233 | 429 / 23 / 391 / 2 / 13 | 10607 | 527 | 0 | 0 | 89.2 |
| 16n68278_i35 | given(64), backtrack0(64) | 59250 | - | 880 | 0 | 205 | 512 | 163 | 414 / 59 / 334 / 5 / 16 | 11891 | 783 | 32 | 0 | 75.2 |
| 16n68278_i35_lowgirth | given(64) | 30774 | - | 587 | 0 | 238 | 256 | 93 | not run | 0 | 0 | 0 | 0 | 21.5 |
| 16n68278_i88 | given(84), backtrack0(84) | 89215 | - | 948 | 0 | 26 | 672 | 250 | 465 / 9 / 451 / 4 / 1 | 23362 | 1109 | 0 | 0 | 102.9 |
| 16n68278_i88_lowgirth | given(84) | 48436 | - | 506 | 0 | 24 | 336 | 146 | not run | 0 | 0 | 0 | 0 | 38.2 |
| 17nh10647_i1019 | given(71), backtrack0(71) | 75517 | - | 900 | 0 | 104 | 568 | 228 | 445 / 29 / 405 / 8 / 3 | 36872 | 2030 | 3 | 0 | 96.7 |
| 17nh10647_i1127 | given(98) | 47748 | - | 987 | 0 | 200 | 392 | 395 | 972 / 78 / 80 / 0 / 814 | 0 | 0 | 0 | 0 | 120.1 |
| 17nh10647_i12 | given(35), backtrack0(35), backtrack1(35), backtrack2(35), exterior0(37), exterior1(38), exterior2(37) | 124136 | - | 1675 | 0 | 207 | 1008 | 460 | 241 / 28 / 208 / 5 / 0 | 9414 | 578 | 2 | 0 | 71.3 |
| 17nh10647_i12_pass2 | given(35), exterior0(35) | 32947 | 33406 (len 3..6) | 465 | 0 | 169 | 280 | 213 | 655 / 153 / 493 / 9 / 0 | 88858 | 1401 | 6 | 0 | 72.7 |
| 17nh10647_i20 | given(72), backtrack0(72), backtrack1(72), backtrack2(72), exterior0(72), exterior1(72), exterior2(72) | 230940 | - | 5855 | 0 | 1613 | 2016 | 2226 | 660 / 253 / 379 / 12 / 16 | 54054 | 3181 | 902 | 0 | 669.1 |
| 17nh10647_i20_pass2 | given(72) | 31607 | 41471 (len 3..4) | 698 | 0 | 377 | 288 | 486 | 1032 / 521 / 475 / 20 / 16 | 90959 | 5372 | 65 | 0 | 270.9 |
| 18nh98198_i11 | given(87), backtrack0(87), backtrack1(87), backtrack2(87), exterior0(93) | 205505 | - | 5323 | 0 | 1572 | 1764 | 1987 | 1029 / 532 / 455 / 4 / 38 | 18032 | 1209 | 375 | 0 | 702.3 |
| 18nh98198_i11_pass2 | given(87) | 39289 | 54279 (len 3..4) | 1115 | 0 | 696 | 348 | 632 | 1427 / 718 / 512 / 0 / 197 | 0 | 0 | 0 | 0 | 316.6 |
| 18nh98198_i11_pass3 | given(87) | 39289 | - | 1115 | 0 | 343 | 0 | 772 | 1029 / 0 / 348 / 26 / 655 | 122300 | 9371 | 1431 | 0 | 536.7 |
| 18nh98198_i22 | given(60), backtrack0(60) | 55618 | - | 1027 | 0 | 376 | 480 | 171 | 481 / 148 / 312 / 11 / 10 | 38919 | 2333 | 8 | 0 | 75.1 |
| 18nh98198_i591 | given(152) | 79168 | - | 1219 | 0 | 59 | 608 | 552 | not run | 0 | 0 | 0 | 0 | 231.3 |

Column meanings: diagrams = given diagram and alternative diagrams (`backtrackK` = random Reidemeister moves +
`simplify('global')`, `exteriorK` = `exterior_to_link` of a randomized triangulation in a subprocess, then
`simplify('global')`); every alternative diagram was confirmed isometric to the given one before use
(`isometric_to_given` in the JSON; the two `lowgirth` diagrams were checked against the friend diagrams in
`runs/lowgirth_isometry_check.json`).  "ν-filter pass" = bands with ν ≥ 2 at all five (p,t0); of these,
"knotted comp." were rejected by (Kn), "K⊔U" by the R1/R2+isometry shortcut, and "full unlink tests" went through
simplify('basic') → group test → simplify('global') (all failed).  Stage 2: "L1 total" counts first-stage
survivors kept for stage 2 (given diagram only, unless `--keep-all-L1`), minus duplicates and K⊔U, of which
"searched" were searched and "skipped" ran out of budget; "not run" = stage 2 not requested (`lowgirth` and
#164 runs) or no budget left after stage 1 (#104, #591).  `_pass2` runs: second, deeper pass (long uniform bands,
larger stage-2 budget, for #12 also second bands of path length ≤ 2 and stage 2 on the alternative diagram).
For 18nh98198 #11 the stage-2 preparation (global simplification and signature deduplication of ~1000 L_1 of
~90 crossings) consumed the whole pass-2 stage-2 budget, so `_pass3` searched the second band directly on the raw
L_1 diagrams (`--cheap-prep`: only the cheap K⊔U test, no deduplication).
No 1-band or 2-band certificate was found in any target run.  Total stage-1 candidates over all target runs:
see the sum of the third and fourth columns.

## 8. What the negative results do and do not show

**No certificate was found for any target, and none for any control.**  For the targets this is a
**[heuristic]** negative result of the stated scope and nothing more.

* *What it shows.*  For each target and each listed diagram (crossing numbers in the run table): no oriented
  fission band whose dual path has length ≤ 2 (plus, where listed, "long uniform" bands of length 3..L), with
  |h| ≤ 2 half twists and any over/under pattern, turns the diagram into a 2-component link recognised as the
  unlink by Spherogram simplification or by SnapPy's presentation of π_1.  Every enumerated band was either
  rejected by a *proven necessary* condition (ν-filter, linking numbers, exact ν, knotted component,
  "= K ⊔ unknot") or failed the unlink tests (exact counts in `runs/<tag>.json`).  For two bands the statement is
  restricted to the first bands of that set whose intermediate link L_1 was actually searched (`L1_searched`;
  duplicates and L_1 = K ⊔ unknot are excluded as explained in §4) and to second bands of path length ≤ 1
  (≤ 2 in pass 2 of 17nh10647 #12) on the L_1 diagram.
* *Calibration.*  The same search found a 1-band ribbon certificate for every V1 knot (minimal diagrams),
  every V2 diagram (random Reidemeister perturbations, 46–90 crossings), and every V2b/V2c knot: random
  fusion-number-1 ribbon knots constructed from a scrambled unlink and a random long fusion band, presented by
  their `simplify('global')` diagrams of 15–41 crossings, i.e. diagrams that carry no trace of the construction
  (a 45–90 crossing version, V2d, could not be generated in time, so the size range 60–152 of most targets is not
  calibrated).  So for fusion-number-1 ribbon knots *of that random type* a ribbon band of
  path length ≤ 2 is almost always visible in a simplified diagram, and our search finds it.
* *What it does not show.*  It is not a proof, and not strong evidence, that any friend is not ribbon: ribbon
  knots of fusion number ≥ 2 were not calibrated (no 2-band ribbon disk was ever needed in V1–V2c), the random
  ribbon knots of V2b–V2c are a particular distribution that need not resemble a hypothetical ribbon friend, and
  only a handful of closely related diagrams of each friend were searched.  The controls (V3) show only that the
  pipeline produced no false certificate on 11 non-slice knots, including three known non-slice friends of
  40–50 crossings.
* *Soundness.*  A certificate would have been a machine-checkable object (band + PDs + two independent unlink
  tests, re-verified by `verify_certificate` in a fresh process, plus `certify.py`); no such object exists for
  any target.

## 9. Reproduce

```
cd /home/claude/work/bands
PY="nice -n 10 /home/claude/work/venv/bin/python -W ignore"
$PY tests/selftest.py                       # conventions, Alexander system, construction, fast filter
$PY tests/crosscheck_dg.py 4_1 5_2 6_1 7_4 8_20
TWO_BAND_BUDGET=60 $PY tests/run_validation.py v1
TWO_BAND_BUDGET=30 $PY tests/run_validation.py v3
TWO_BAND_BUDGET=60 $PY tests/run_validation.py v3friends
STAGE1_CAP=40 TWO_BAND_BUDGET=15 PER=3 $PY tests/run_validation.py v2 6_1,8_8,8_20,9_46,10_140,10_153
NV2B=10 STAGE1_CAP=40 TWO_BAND_BUDGET=15 $PY tests/run_validation.py v2b     # also v2c; v2d with NV2B=5 STAGE1_CAP=60
./run_priority.sh; ./run_queue4.sh; ./run_queue6.sh   # target runs (see the scripts for every command line)
$PY bands.py search1 pd.json                # 1-band search on a single PD code (JSON list of 4-tuples)
$PY bands.py verify runs/<tag>.json         # re-verify a stored certificate
$PY summarize.py                            # tables
```
(`6_1_messy0` in V2 was run before the 40 s stage-1 cap was introduced; all other V2 diagrams used the cap.)
Searches are deterministic given the diagram (enumeration order, seeds); alternative diagrams depend on fixed
seeds but SnapPy's `exterior_to_link` and Spherogram's `simplify('global')` may still vary between versions.

## 10. Known weaknesses

1. **Scope.**  Stage 1 is exhaustive only for bands whose dual path has length ≤ 2, |h| ≤ 2, on the specific
   diagrams listed (the second pass adds, on some diagrams, the narrow class of "long uniform" bands of length
   3..L along one BFS-shortest path, entirely over or entirely under).  Stage 2 uses second bands of path
   length ≤ 1 (≤ 2 in the second pass for 17nh10647 #12) and covers only the L_1 that fit in the CPU budget
   (`L1_searched` vs `timeout_skipped` in the run table).  Fusion number ≥ 3, bands with more twists, longer or
   non-uniform long bands, and bands that are short only in diagrams we did not generate are not covered.
2. **Diagram variety is low.**  For the friend knots, `simplify('global')` of random Reidemeister moves or of
   `exterior_to_link` output returns to diagrams of the same (minimal-known) crossing number, so the
   "alternative diagrams" are close relatives of the given one.
3. **The unlink tests are one-sided.**  A banded link that is an unlink but on which both Spherogram's
   simplification and SnapPy's presentation simplification fail would be missed.  In V1 (24 knots) the first
   successful band was always recognised by both tests, and in V2 every found band was recognised by both.
4. **Scope reductions in stage 2** (duplicate L_1, L_1 = K ⊔ unknot, choice of the simplified diagram, budget
   order by crossing number) are heuristics; they cannot create false certificates but can lose solutions.
5. **The 1-band "split K ⊔ U" shortcut** relies on SnapPy's `is_isometric_to` (numerical); an error there could
   only cause a missed solution, never a false certificate.
6. **Calibration is limited.**  V2 (perturbations of minimal diagrams) is optimistic; V2b/V2c (random
   fusion-number-1 ribbon knots in simplified diagrams) cover only 15–41 crossings and one band; the targets have
   35–152 crossings and, if ribbon, might need two or more bands or be of a non-random type.  No detection
   probability for the targets can be derived from these numbers.
7. **Pure Python**, ≈1–2 ms per candidate band; a 72–90 crossing diagram costs 1–2 CPU minutes for stage 1.
   The machine was shared with other jobs (all runs at `nice 10`).
8. **Missing targets.**  17nh10647 #1127 had no diagram in the pipeline file (the pipeline's diagram step
   crashed); a diagram was generated here with `make_friend_diagram.py` (exterior from the friend record +
   `exterior_to_link`, checked isometric to the friend exterior) and searched with a small budget (run table).
   18nh98198 #94 and #268 never received diagrams (the 18nh98198 pipeline crashed on #94 in
   `friend_exterior`) and were not searched; 18nh98198 #4 (control) was absent.
9. **Stage-2 coverage is partial on the large targets**: see "searched / skipped" in the run table; for several
   16n68278 friends stage 2 was not reached within the per-target budget.
