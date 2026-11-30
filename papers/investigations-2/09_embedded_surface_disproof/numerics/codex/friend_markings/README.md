# Marked surgery replay for the three supplied diagrams

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed computational check on checkout `4e46d2c`. Actual serving model and effort unavailable. The run used SnapPy 3.1.1. Input hashes, new triangulations, peripheral maps and simplified group presentations are in [results.json](results.json).

| Supplied PD | Crossings | Friend meridian in new drilled basis | Lift's Seifert longitude | Framing | Lift |
| --- | ---: | --- | --- | ---: | --- |
| `17nh_0010647` #20 | 72 | (0,1) | (0,1) | 0 | unknot |
| `18nh_00098198` #11 | 87 | (0,1) | (0,1) | 0 | unknot |
| `17nh_0010647` #48 (b) | 45 | (0,1) | (1,1) | −1 | unknot |

**Marked construction.** For each candidate we rebuilt the three-component link from the published DT data. We filled red by (−1,1) and green by (0,1) to recover the blue exterior. For the 17-crossing case an independent published 17-crossing PD gives the actual search input. For the 18-crossing case we used a new triangulation of the blue exterior. We zero-filled, located the candidate geodesic by complex length on a fresh triangulation, and drilled a new word. The old geodesic words and old friend exteriors were never used to build the witnesses. The resulting two-cusp exterior matches the archived one with both cusp indices and both meridians preserved up to sign. On #11 the new-to-old drilled cusp map is `[[1,-1],[0,1]]`. It sends (0,1) to the historical (−1,1). [Dunfield–Gong, Table 11](https://arxiv.org/pdf/2512.21825v1#page=48)

On cusp 0 use the candidate's meridian and Seifert longitude. On cusp 1 the meridian of the drilled curve is (1,0). Filling cusp 1 along (1,0) recovers the candidate, including its peripheral marking. Filling cusp 0 along (0,1) gives the friend exterior. We tested slopes (n,1) for −12 ≤ n ≤ 12 on this exterior. For the listed slope the group simplified to the empty presentation. By closed three-dimensional Poincaré this filling is the 3-sphere. With basis ((n,1),(−1,0)) the resulting friend exterior has an orientation-preserving simplicial match to the supplied knot exterior carrying both meridian and longitude up to simultaneous sign. Consequently zero surgery on *either* knot is the very same filling of the two-cusp manifold, at (0,1) on cusp 0 and (1,0) on cusp 1.

To recover the lift in the original ambient 3-sphere, instead fill cusp 0 along (1,0). In every case its knot group simplified to one generator and zero relators. The image of the peripheral pair is recorded. The primitive longitude therefore bounds a disk in the exterior by Dehn's lemma, and the corresponding knot is unknotted. Subtraction of the coefficients of the friend meridian and the lift longitude gives the stated framing. For #20 and #11 this independently checks the two inputs to Proposition B of [note 02](../../../notes/claude/02_FRIENDS_DUAL_FRAMED_KNOTS_AND_TRACE_CRITERIA_20261130.md).

**Signed check for b.** The 45-crossing ancillary friend diagram matches the archived #48 PD and the green knot in the second Table 11 RBG link. Both peripheral matrices are the identity. Removing 1 from every label of the preprint's first KnotJob input gives exactly that ancillary PD. The three text files in `hexagon/` match the authors' advertised SHA-256 prefixes. They reproduce data from David Niedbala Giraudin, v1, under CC BY 4.0. The paper reports (2,2,0,0) for that signed diagram. This replay tests its input identification. [Ancillary sources and license](https://hexagonmath.org/2611.00989v1) · [File inventory](https://hexagonmath.org/src/2611.00989v1/files)

**Signs of the named candidate diagrams.** For both candidates the named-knot PD in the Dunfield–Gong quick-access CSV mirror maps to the blue RBG core by `diag(−1,+1)` in the ordered meridian–longitude bases. This reverses ambient orientation. Thus the displayed positive trace comparisons use the RBG choice of mirror. To write these same comparisons starting with the literal quick-access PD, mirror both sides. Smooth sliceness is invariant under that change. The authors count knots up to homeomorphism of the ambient three-sphere. The two extracted rows are in [dg_named_pds.json](dg_named_pds.json). The pinned mirror CSV has SHA-256 `a5b12d5f13f381f458c69e5f64a6e5484f717275e4456f38a899221869fc1586`. Direct access to the Dataverse archive returned HTTP 403 and the Illinois ZIP URL returned HTTP 404, so the byte comparison applies to the pinned mirror. [Dunfield–Gong, §1](https://arxiv.org/pdf/2512.21825v1#page=3) · [Pinned CSV](https://github.com/EugeneFrancisco/plausibly_slice_v1/blob/fd0fa81c003fb73f0fc776141eb2f225364acb56/Data/knots_mentioned_PD_codes.csv) · [Author deposit](https://doi.org/10.7910/DVN/YBDTBT)

**Evidence.** Length matching and the construction of the retriangulations used floating-point hyperbolic geometry. The subsequent comparisons used actual combinatorial isomorphisms with integral cusp matrices. Group presentations, abelian exponents, surgery coordinates and input PD relabellings are discrete checks. The preserved signatures allow independent topological verification of the fillings. This packet records neither an interval-certified length or drill nor a complete move certificate for SnapPy's simplifications.

Run the main replay from this directory with Python and SnapPy 3.1.1 installed. By default it writes its JSON to stdout. Triangulation choices can vary across builds.

```sh
python -B replay.py
```

**Alternate trace diagrams.** Each trace had six additional randomized triangulations, with one `exterior_to_link` call per seed and up to four simplify/backtrack rounds. Each tested crossing order gives an upper bound on scan girth. For #20 the best pair (girth, crossings) per seed was (16,72) five times and (16,74) once. For #11 it was (16,87) five times and (16,92) once. The supplied diagrams therefore remain the best here. The complete seed results are [17 #20](alternate/17nh10647_attempts.json) and [18 #11](alternate/18nh98198_attempts.json). To repeat the experiment, run the following once per tag, replacing `17nh10647` by `18nh98198` for the second target.

```sh
python -B alternate/search.py 17nh10647 --output /tmp/17nh10647_attempts.json
```
