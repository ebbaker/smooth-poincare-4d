# 05 — Two direct searches: ribbon disks for the friends, and friends of ribbon knots

Date: 30 November 2026. Prepared for Edward B. Baker III by Claude Fable 5.2 (`claude-fable-5-2`, effort max, Cowork session); the band search was written, validated and run by an Opus helper at max effort (packet `SP4-ESD-CL-E02`). Inputs as in note 02. Data: `numerics/claude/esd_friends/bands/`, `.../out/pilot/`.

Both searches look for a counterexample to SPC4 directly. Neither found one.

## 1. Ribbon disks for the friends of the Dunfield–Gong knots

**Why.** By note 02, Remark 2.1, a ribbon disk for any friend of a Dunfield–Gong candidate gives an exotic 4-sphere; for the two trace friends it also makes the Dunfield–Gong knot slice.

**Program (`bands.py`, `search.py`).** Band moves on a planar diagram: bands inside a face and bands along dual paths of length at most 2 passing over or under the strands they cross, with at most two half twists and the parity forced by orientation. Necessary filters before the expensive test, each proved in the README: after j bands of an n-band ribbon presentation the Alexander nullity at every (prime, t) must be at least j + 1, and all linking numbers vanish. Unlink certificate: simplification to a zero-crossing diagram with the right number of components, or a free fundamental group of the right rank as simplified by SnapPy. A second band is searched on the survivors within a budget. Every certificate is re-verified from its stored band description in a fresh process.

**Validation (validated computation).**

| test | content | result |
|---|---|---|
| V1 | the 21 prime ribbon knots through 10 crossings and three sums K # −K, minimal diagrams | 24 of 24 found with one band, at most 1.3 s each |
| V2 | 6 of these knots, 3 scrambled diagrams each, 46 to 90 crossings | 18 of 18 found with one band |
| V2b, V2c | random fusion-number-one ribbon knots built from a scrambled unlink and a long band, then simplified: 15 to 26 and 30 to 41 crossings | 10 of 10 and 10 of 10 |
| V3 | non-slice controls: 3₁, 4₁, 5₁, 5₂, 6₂, 7₄, 8₁₉, the Conway knot, and the three published non-slice friends with diagrams | no certificate |
| cross-check | all bands of length at most 1 on 4₁, 5₂, 6₁, 7₄, 8₂₀ | same set of links as the Dunfield–Gong band code shipped in Spherogram 2.4.1 |

Calibration stops at 41 crossings and at fusion number one; V2 is optimistic because its diagrams are a few Reidemeister moves from minimal ones.

**Runs.** One-band stage exhaustive in the stated class on each diagram; second stage budgeted.

| target | diagrams (crossings) | one-band candidates | second stage | certificate |
|---|---|---|---|---|
| 17nh_0010647 #20 (trace friend) | 7 × 72 | 231k + 41k longer | 32 of 64 intermediate links, 145k bands | none |
| 18nh_00098198 #11 (trace friend) | 4 × 87, 93 | 206k + 54k longer | partial, 140k bands | none |
| 17nh_0010647 #12 | 7 (35 to 38) | 190k | all intermediate links, 98k bands | none |
| 17nh_0010647 #1019, #1127 | 2 × 71; 98 | 76k; 48k | partial; not reached | none |
| 18nh_00098198 #22, #591 | 2 × 60; 152 | 56k; 79k | partial; not reached | none |
| 16n68278 #35, #88, #104, #164, #166, #246 | 64 to 138 | 68k to 138k each | partial | none |

Not searched: `18nh_00098198` #94 and #268 (no diagram).

**What this shows (heuristic).** No friend has a ribbon disk with one band in the stated class on the diagrams used, nor with two bands within the budget. It is not evidence that the friends are not ribbon: the diagrams are far from minimal and the search is local. The scale is below Kegel–Spreer's (30,000 bands on each of 184 diagrams) per diagram family but covers friends they did not have.

**A resource.** Spherogram 2.4.1, already installed with SnapPy, contains the Dunfield–Gong band search and the census `snappy.RibbonLinks`. Further ribbon searches should use that code alongside `bands.py`.

## 2. Friends of ribbon knots

**Why.** If K is ribbon, every friend K″ is slice in a homotopy 4-ball. A nonzero Rasmussen invariant on any friend would be an exotic sphere. By note 02 this can only happen on a friend whose dual framed knot (m, k) is knotted and lies in the gap left by the definite-disk argument; so the search records (m, k) and computes s only where it is not forced.

**Seeds.** The prime ribbon knots through 10 crossings. Not usable: 6₁, 9₄₆, 10₃ (genus one, so the 0-surgery contains an incompressible torus), 8₂₀ and 10₁₄₀ (0-surgery not hyperbolic as computed). Sixteen seeds remain.

**Results (validated computation; completeness of each list is heuristic as in note 02).** "Classes" are friend exteriors up to volume.

| knot | cutoff | vol of 0-surgery | geodesics | friend geodesics | classes | framings with unknotted dual | knotted duals |
|---|---|---|---|---|---|---|---|
| 8_8 | 4.0 | 6.3849 | 220 | 20 | 5 | -3, -1, 1 | 1 knotted-only |
| 8_9 | 4.0 | 5.6562 | 234 | 16 | 2 | -2, -1, 1, 2 | none |
| 8_20 | — | — | — | — | — | 0-surgery not hyperbolic as computed |
| 9_27 | 4.0 | 9.8417 | 214 | 12 | 3 | -2, 1 | none |
| 9_41 | 5.0 | 10.8535 | 1248 | 15 | 3 | -1, 1 | 1 knotted-only |
| 10_22 | 5.0 | 8.4538 | 1255 | 28 | 7 | -3, -2, -1, 1 | 1 knotted-only |
| 10_35 | 5.0 | 9.1128 | 1268 | 32 | 8 | -3, -2, -1, 1 | 1 knotted-only |
| 10_42 | 4.0 | 12.2428 | 213 | 8 | 2 | -2, 1 | none |
| 10_48 | 5.0 | 8.6478 | 1247 | 10 | 5 | -1, 0, 1, 2 | none |
| 10_75 | 5.0 | 12.4861 | 1123 | 24 | 2 | -1, 1 | none |
| 10_87 | 5.0 | 13.1782 | 1257 | 13 | 13 | -3, -2, -1, 0, 1 | 2 knotted-only |
| 10_99 | 4.0 | 13.0929 | 234 | 0 | 0 | — | none |
| 10_123 | 4.0 | 16.0754 | 242 | 0 | 0 | — | none |
| 10_129 | 5.0 | 6.9658 | 1271 | 17 | 5 | -2, -1, 1, 2, 3 | none |
| 10_137 | 5.0 | 7.5177 | 1202 | 23 | 7 | -2, -1, 1, 2, 3 | 1 knotted-only, 1 with both |
| 10_140 | — | — | — | — | — | 0-surgery not hyperbolic as computed |
| 10_153 | 4.0 | 4.9095 | 216 | 5 | 5 | -1, 0, 1, 2, 3 | none |
| 10_155 | 5.0 | 7.4058 | 1218 | 14 | 4 | -3, -2, -1, 1 | none |

Friends with knotted dual, with the invariants computed on them:

| knot | length | friend volume | dual m | k | also has an unknotted-dual lift | diagram (crossings / girth) | s_F₂ | s_F₃ | τ, ν, ε |
|---|---|---|---|---|---|---|---|---|---|
| 8_8 | 3.551 | 11.9699 | T(2,3) | -6 | no | 51 / 12 | 0 | 0 | 0, 0, 0 |
| 9_41 | 4.106 | 16.5803 | T(2,3) | +5 | no | 62 / 12 | 0 | 0 | 0, 0, 0 |
| 10_22 | 4.316 | 15.0709 | T(2,3) | -6 | no | 144 / 20 | — | — | — |
| 10_35 | 4.966 | 15.5093 | 7_2 | +4 | no | 44 / 10 | 0 | 0 | 0, 0, 0 |
| 10_87 | 4.565 | 19.2592 | T(2,3) | -5 | no | 127 / 16 | — | — | — |
| 10_87 | 4.800 | 19.4558 | T(2,3) | -3 | no | 72 / 16 | — | — | — |
| 10_137 | 4.306 | 13.0996 | T(2,5) | +10 | yes | 42 / 10 | 0 | 0 | 0, 0, 0 |
| 10_137 | 4.917 | 14.2987 | T(2,3) | -6, -5 | no | 41 / 12 | 0 | 0 | 0, 0, 0 |

The handedness of the torus-knot duals was read off from their cyclic surgeries (`dual_hand.py`): the trefoils with k = −6, −5 and −3 are left-handed (cyclic surgeries at −5 and −7), the one with k = +5 is right-handed, and the T(2,5) with k = +10 is positive. The 7₂ dual has τ = +1 (orientation-reversing isometry onto the census manifold, whose diagram has τ = −1).

**Reading.**

1. Below length 3.5 every friend has unknotted duals. This is the range of the published census (cutoff 3), where s is forced to vanish on friends of slice knots.
2. Seven friend classes occur only with knotted duals. In five of them the dual is a trefoil whose framing has the sign of its cabling slope and absolute value at least 5 (and in the class that also has an unknotted lift, a T(2,5) with framing 10). Such a framed knot bounds a disk of square −k in a definite sum of projective planes, so the one-sided inequality of note 02 applies; if these pairs are special, Nakamura's Lemma 3.11 supplies the other side and s is again forced to vanish. The computed zeros are consistent with that.
3. **A friend in the gap.** The friend of 10₈₇ at length 4.800 (volume 19.4558) has dual m = left-handed trefoil with k = −3. A disk of relative square +3 for the left-handed trefoil would have to lie in a positive definite manifold in a class of square 3, which the τ-adjunction inequality excludes (2τ + |Σ| + Σ² = 2 for the mirror in class (1,1,1)). So no definite-disk argument applies to this lift, and Nakamura's Theorem 3.13 does not cover a trefoil with framing in this range. (Other lifts of the same curve, obtained by sliding over K, were not examined; an unknotted one would put the friend back under note 02.) Since 10₈₇ is ribbon, this knot is slice in a homotopy 4-ball, and its Rasmussen invariants are a test of SPC4 that no theorem known to me decides in advance. The diagram found has 72 crossings and girth 16, which is beyond `fasts` on this machine; reordering the crossings does not lower the girth. **This is the first computation to run on a larger machine or with KnotJob.** PD code: `numerics/claude/esd_friends/out/pilot/pilot_records_and_results.json`, key `10_87`, index 862.
4. **A possible second gap friend.** The friend of 10₃₅ has dual m = 7₂ with τ(m) = +1 and k = +4. The τ-adjunction inequality allows a definite disk of square −4 only in the class 2e of −CP²; whether 7₂ bounds one was not determined. Here s_{F₂} = s_{F₃} = 0 on a 44-crossing diagram. A band search on that diagram (one band exhaustive in the class of §1, two bands partial) found no ribbon disk; under SPC4 the knot is slice.
5. τ, ν, ε are zero on every friend, as they must be (note 02, remark on τ); this checks the pipeline.
