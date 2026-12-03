# 14-E08 · Measure-preserving round coordinate split

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded work on the coordinate step of round Stokes. Actual serving variant and reasoning effort unavailable. Checkout `fbe7858f6ab0ffae56e127fa352df0d6d0fecf6b`. Request SHA-256 prefix `7a5d6a395b2d`. Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. [Frozen request](REQUEST_14_ROUND_STOKES_20261203.md) · [Lean module](../../../../SmoothPoincare/QAF/RoundCoordinateSplit.lean)

For \(i:\mathrm{Fin}\,4,\ t:\mathbb R,\ y\in\mathbb R^3\), `SmoothPoincare.QAF.roundCoordInsert i t y` is `WithLp.toLp 2 (i.insertNth t (fun j => y j))` in standard Euclidean \(\mathbb R^4\). Integration uses \((y,t)\) on the source with three-dimensional Euclidean volume first and real Lebesgue measure second.

| Public declaration in `SmoothPoincare.QAF` | Conclusion |
| --- | --- |
| `roundCoordInsert_apply_same`, `roundCoordInsert_apply_succAbove` | The inserted coordinate is \(t\). The component at \(i.\mathrm{succAbove}(j)\) is \(y_j\). |
| `roundCoordInsert_norm_sq` | \(\|\mathrm{insert}_i(t,y)\|^2=t^2+\|y\|^2\). The proof splits the sum of squares at \(i\). |
| `roundCoordInsert_eq_smul_add`, `hasDerivAt_roundCoordInsert` | The line has affine form \(t e_i+\mathrm{insert}_i(0,y)\) and derivative \(e_i\) at every real parameter. The code uses `EuclideanSpace.single i 1`, equal to `EuclideanSpace.basisFun (Fin 4) ℝ i` by `EuclideanSpace.basisFun_apply`. |
| `roundCoordSplit`, `roundCoordSplit_apply` | A measurable equivalence with forward value \(\mathrm{insert}_i(t,y)\). Its coordinate inverse deletes \(i\) in order and returns the scalar separately. |
| `roundCoordInsert_measurePreserving` | The map \((y,t)\mapsto\mathrm{insert}_i(t,y)\) sends product Lebesgue measure to standard four-dimensional Lebesgue measure with no scalar factor. |

The norm identity supplies a linear isometry from the Euclidean \(\ell^2\) product `WithLp 2 (E3 × ℝ)` onto the target. Its volume theorem composes with mathlib's `WithLp.volume_preserving_toLp` for the ordinary product measured space. The product order is shared with the ball-slicing worker. Both the exact signed basis derivative and the product measure can be used by definitional reduction and the displayed basis lemma.

`lake build +SmoothPoincare.QAF.RoundCoordinateSplit` succeeded in 2,602 jobs. A scratch `lake env lean` client checked and printed axioms for all nine listed public names and elaborated three uses of the API, namely `HasDerivAt` with `basisFun`, `MeasurePreserving (roundCoordSplit i)` with the explicit measure product, and `MeasurableEmbedding (roundCoordSplit i)`. All nine declarations use only `propext`, `Classical.choice` and `Quot.sound`. Source SHA-256 `9e7b2aae35a678ea9dea1661941072d6c204823a83012e01d4be9c424a289b00`. The checked build is for this module. The parent owns public import integration and replay. The Fubini and interval FTC step, the outward form coefficient identity and the Stokes assembly are separate suppliers.
