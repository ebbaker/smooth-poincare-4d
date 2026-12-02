# References for relative framing and the twice-punctured exterior

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December
2026 (America/New_York). Actual serving model and effort are unavailable.
The passages below were checked online on that date. The linked canonical
records identify the editions and one-based PDF page numbers.
[Canonical records](../../../../references/README.md#sources-for-the-quaternionic-annular-fillings-manuscript)
· [Shared bibliography](../../../../references/references.bib)

## Compact-frame suppliers

- `Milnor1959CWType`, Corollary 1, supplies a countable CW model of the actual
  open puncture \(X\) as a separable metrizable manifold. The smooth puncture
  is Hausdorff and second-countable.
- `Hatcher2002AlgebraicTopology`, Corollary 4.33, applies to the map from the
  simply connected, integrally acyclic CW model to a point. Transport the
  resulting contractibility to \(X\), then use the homotopy equivalence of
  the actual compact-side inclusion \(K \hookrightarrow X\).
- `Hatcher2017VectorBundles`, Theorem 1.6 and Corollary 1.8, give a continuous
  fiberwise linear trivialization of the underlying real tangent bundle over
  the contractible paracompact \(X\). Positivity with respect to the pulled-back
  marked volume and smoothness are supplied by the separate Lean constructions.

[Consuming compact-frame review](../../brainstorm/notes/02_COMPACT_FRAME_SUPPLIERS_20261201.md)
· [Formalization scope](../research-progress/02_REGISTER.md)

## Euclidean neighborhood and finite domination

On 1 December 2026 we checked Milnor, Theorem 1, p. 272, including his separable metric convention in footnote 2. Condition (d) holds for the actual puncture by taking its identity equivalence with the ANR established in Lean. The implication to (a) is the classical supplier for the ANR route. Hatcher, Proposition A.11, pp. 528–529, only needs a homotopy of the composite on the dominated space to its identity. Its mapping telescope supplies the additional equivalence on the cubical route. Both works already have canonical records and bibliography entries. [Milnor's theorem](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/milnorcw.pdf#page=2) · [Hatcher's proposition](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=537) · [Canonical records](../../../../references/README.md#sources-for-the-quaternionic-annular-fillings-manuscript)

The checked Euclidean embedding is mathlib's compact Whitney embedding at the original model with corners. DifferentialGeometry supplies a smooth retraction of a neighborhood of this embedding when the manifold is boundaryless. Mathlib's Tietze extension theorem for a closed embedding into a normal space, applied in Euclidean coordinates, gives an extension over a neighborhood after composition with the restricted retraction. [Pinned embedding](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Geometry/Manifold/WhitneyEmbedding.lean) · [Euclidean retraction application](../../../SmoothPoincare/QAF/PunctureNeighborhoodRetract.lean) · [Pinned Tietze theorem](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Topology/TietzeExtension.lean)

Hatcher, Proposition A.11, uses the telescope of a cellular representative. Here the quotient, shift and split-idempotent comparison are formalized directly. For the piecewise-affine approximation, the pinned DifferentialGeometry theorem applies to two geometric simplicial complexes with finitely many faces, a continuous map of their carriers and a positive tolerance. Its homotopy takes values in the designated target carrier. The pinned triangulation theorem takes a finite family of compact finite halfspace intersections. We verify those hypotheses for the selected Euclidean cubes. [Triangulation source](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/PiecewiseLinear/Triangulation.lean) · [Simplicial approximation source](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/PiecewiseLinear/SimplicialApproximation.lean) · [Application](../../../SmoothPoincare/QAF/CubicalApproximation.lean)

## Characteristic-number inputs

- `MilnorStasheff1974CharacteristicClasses`, Corollary 11.12, identifies the
  tangent Euler number on the closed oriented smooth homotopy four-sphere
  with its Euler characteristic, \(2\). Corollary 15.5 gives the Pontryagin
  class of the underlying real bundle of a complex bundle, used to evaluate
  the left clutch generator in the signed calculation.
- `Hirzebruch1953Signature`, Theorem 3.1, gives the tangent first Pontryagin
  number as three times the signature, which is zero on the homotopy sphere.
  These evaluations enter the supplier for the characteristic equations
  of the ordered clutch lift.

[Signed framing calculation](../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/research-progress/handoffs/RETURN_E12_FORMAL_EXTERIOR_20261201.md)
· [Scientific references for the relative framing and jets](../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/references/README.md#relative-extension-away-from-a-second-ordinary-point)

## Homotopic attaching maps

On 1 December 2026 we rechecked Hatcher, Proposition A.11, fact (1), printed p. 528, on the author's single-page edition (PDF p. 537). Each successive pair of attaching maps is homotopic between the same two spaces. Hatcher varies the attachments of both rims to the separate level spaces. In the repeated-map case our proof uses paths in the compact-open mapping space of a locally compact stage and cancels the two rim paths relative to their endpoints. The later use of a cellular approximation in A.11 is a separate step. [Primary passage](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=537) · [Canonical record and edition](../../../../references/README.md#sources-for-the-quaternionic-annular-fillings-manuscript) · [Consuming B note](../../brainstorm/notes/02_TELESCOPE_COMPARISON_20261201.md)

## One triangulation and its classical skeleta

For the [filtration decision](../../brainstorm/notes/02_COMMON_SKELETA_20261201.md) on 1 December 2026 we checked Hatcher, §2.C, Theorem 2C.1, p. 177. A continuous map from a finite simplicial complex to a simplicial complex admits a homotopic simplicial approximation on a subdivision of the source. In §4.1, pp. 348–349, cellularity uses the chosen skeleton in every degree. In §3.F, p. 312, cellular maps supply the mapping cylinders and their increasing union for the telescope. The finite-stage Lean argument uses the following pinned sources. [Canonical edition and bibliography](../../../../references/README.md#sources-for-the-quaternionic-annular-fillings-manuscript)

- For every nonempty face of an affine geometric complex, the barycentric simplex maps homeomorphically onto the hull. The boundary maps onto the part in the costar. After reindexing its vertices, the standard simplex is a closed sup-norm ball with the boundary identified with the sphere, including dimension zero. [Geometric face and boundary](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/SimplicialComplex/GeometricFaceHomeomorphism.lean) · [Simplex and ball](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Simplex/BallHomeomorphism.lean) · [Vertex reindexing](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Simplex/Reindex.lean)
- The geometric k-skeleton keeps faces with at most k+1 vertices. For two finite complexes with finite-dimensional real normed source, the subdivision approximation exposes the vertex assignment and keeps the image at each point inside its target carrier face. Facewise coverage by a subdivision permits the dimension bound on each old face. [Geometric skeleton](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/SimplicialComplex/Weights/DualSkeleton.lean) · [Approximation](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/PiecewiseLinear/SimplicialApproximation.lean) · [Facewise subdivision](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/PiecewiseLinear/Subdivision.lean)
- Mathlib's finite classical CW constructor on a Hausdorff carrier takes per-dimension finiteness, eventual emptiness, disjoint interiors, lower-dimensional boundary images and a closed-cell cover. Its skeleton uses this particular CW instance. [Finite constructor](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Topology/CWComplex/Classical/Finite.lean) · [Classical skeleta](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Topology/CWComplex/Classical/Basic.lean)

## Countable telescope cells

On 1 December 2026 we checked Hatcher §3.F, printed p. 312, for the mapping telescope of cellular maps between CW complexes. The underlying space identifies the two successive cylinder rims using the bonding map, which may collapse points. Appendix Proposition A.2, pp. 520–521, gives the disk recognition criterion in a Hausdorff space, including finite lower-dimensional attachments and closedness tested on all closed cells. Theorem A.6, p. 524, describes product characteristic maps and the topology of the product; the compact interval gives the ordinary product in each cylinder. The Lean proof verifies these conditions directly for the quotient with countably many stages. The stage's own finite family of closed cells suffices for the closedness test on each cylinder. [Canonical edition](../../../../references/README.md#sources-for-the-quaternionic-annular-fillings-manuscript) · [§3.F](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=321) · [Proposition A.2](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=530) · [Theorem A.6](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=533) · [Consuming B note](../../brainstorm/notes/02_COUNTABLE_TELESCOPE_CELLS_20261201.md)

## Point-map Whitehead and the first two Hurewicz steps

On 1 December 2026 we inspected Allen Hatcher, *Algebraic Topology* (2002), in the author-hosted single-page electronic edition. Theorem 4.5, printed p. 346 (PDF p. 355), turns a weak homotopy equivalence between connected CW complexes into a homotopy equivalence. Theorem 4.32, printed pp. 366–367 (PDF pp. 375–376), identifies the first possible nonzero homotopy group with integral homology for an $(n-1)$-connected space, $n\ge2$. Corollary 4.33, printed pp. 367–368 (PDF pp. 376–377), assumes the given map between simply connected CW complexes induces homology isomorphisms in every degree. Its proof uses the relative version of 4.32 on a mapping cylinder. For the point target the absolute version gives an alternative degree-by-degree route. These are checked passages of the existing `Hatcher2002AlgebraicTopology` record. [Canonical edition](../../../../references/README.md#sources-for-the-quaternionic-annular-fillings-manuscript) · [4.5](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=355) · [4.32](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=375) · [4.33](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf#page=376)

At DifferentialGeometry `788efe97`, `SingularPair` takes coefficients in the lifted integers, as does the integral chain complex used for the sphere Hurewicz map. Augmentation naturality tests the actual constant map in degree zero. The proved degree-two and degree-three Hurewicz isomorphisms take the generator of the corresponding lifted sphere. Degree three additionally requires a trivial second homotopy group at the chosen basepoint. The implementation and pin were inspected for this application. [Singular-pair homology](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Homology/SingularPair.lean) · [Augmentation and induced maps](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Homology/Naturality.lean) · [Integral homology](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/External/CanonicalTopology/Topology/Homology/Integral.lean) · [Low-degree Hurewicz](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Topology/Homology/HurewiczLowDegrees.lean) · [Consuming decision](../../brainstorm/notes/02_POINT_MAP_WHITEHEAD_20261201.md)
