# M2F-01-E01 wedge supplier return

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Requested helper configuration `gpt-6.2-sol`, ultra.
Actual serving model and effort unavailable. Baseline
`e6c4d628cb148247432b0b9ee0932d7398b1365f`.
[Request](REQUEST_M2F_01_WEDGE_SUPPLIER_20261129.md) ·
[B01 conventions](../../brainstorm/notes/B01_GEOMETRIC_PAIRING_SUPPLIERS_20261129.md) ·
[Implementation](../../../../SmoothPoincare/MasterTwo/GeometricWedgePairing.lean)

## Normalization

For every finite-dimensional real normed space and degrees `k, l`, the
canonical covariant bridge takes the algebraic wedge to the pinned continuous
shuffle wedge with scalar multiplication. The algebraic product of two
decomposable tensors concatenates the covectors in their given order. The
bridge on each exterior-power basis vector is the elementary continuous
determinant form, using determinant transpose to reconcile the two matrix
index conventions. The pinned theorem `elementaryCovector_wedge` takes two
such forms to the elementary determinant of the concatenation. Bilinearity
extends the equality to all tensors. Its coefficient is exactly one.
[Pinned algebraic wedge](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/LinearAlgebra/ExteriorPower/WedgePairing.lean#L32-L45) ·
[Pinned decomposable product](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/LinearAlgebra/ExteriorAlgebra/Basic.lean#L295-L302) ·
[Pinned determinant wedge](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Tensor/Alternating/Wedge.lean#L101-L124)

In the four-dimensional pole fibre, applying the top functional and
multiplying by its inverse image of one recovers the algebraic top tensor.
Transporting this equation through the bridge gives the continuous wedge as
the scalar `formWedge` times that same top representative. The index
transport `Fin (2 + 2) ≃ Fin (Module.finrank ℝ PoleCovector)` uses the equality
of those degrees.

## Actual chart smoothness

Fix any chart centre in the real smooth manifold with corners modeled on
`PoleModel`. Use the standard Euclidean model basis, indexed in the top
degree, to evaluate the specified top form in the actual alternating-bundle
chart. Its coefficient is smooth because it is a fixed continuous linear
evaluation of the top-form coordinates. The matching premise makes that
form nonzero. The chart's fibre equivalence preserves nonzero forms, and
a nonzero top form has nonzero evaluation on the ordered model basis.
The coefficient therefore has a smooth reciprocal at the centre.

On the chart base set, applying the tangent chart pullback to the inverse
two-form chart sends each slot back to the original model form. Continuous
wedge commutes with that pullback. Evaluating the transported wedge identity
on the ordered model basis gives the fixed continuous model wedge evaluation
times the reciprocal top coefficient. This proves smoothness with the
operator norm of the curried continuous bilinear pairing. The signed
coefficient uses the specified top form throughout. The theorem uses only the
smooth top form and its pointwise match with the scale, for every chart
centre. Its scope is the geometric wedge supplier for E01.
[Pinned alternating chart formula](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Tensor/Alternating/Bundle/Defs.lean#L188-L197) ·
[Pinned wedge pullback](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Tensor/Exterior/Model.lean#L96-L119) ·
[Pinned continuous bilinear wedge](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Tensor/Alternating/Wedge.lean#L321-L338)

## Verification

Lean `4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and
DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.
Module SHA-256 `240cf7d52546b6a68262eda5b4ec65adcaa6668dc36ebf33525e10e0df31f868`.

```text
$ lake build SmoothPoincare.MasterTwo.GeometricWedgePairing
✔ [3385/3385] Built SmoothPoincare.MasterTwo.GeometricWedgePairing (10s)
Build completed successfully (3385 jobs).
```

The exact public `#check` and `#print axioms` output from a fresh import is below.

```text
SmoothPoincare.MasterTwo.covariantExteriorBridge_wedge.{u_1} (E : Type u_1) [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] {k l : ℕ} (η : ↥(⋀[ℝ]^k (Module.Dual ℝ E))) (ζ : ↥(⋀[ℝ]^l (Module.Dual ℝ E))) :
  (covariantExteriorBridge E (k + l)) (((exteriorPower.wedge ℝ (Module.Dual ℝ E) k l) η) ζ) =
    (covariantExteriorBridge E k) η∧[ContinuousLinearMap.mul ℝ ℝ](covariantExteriorBridge E l) ζ
SmoothPoincare.MasterTwo.PoleFibreScale.wedgeProduct_eq_smul_volume (g : PoleFibreScale) (α β : PoleTwoForm) :
  ContinuousAlternatingMap.domDomCongr (finCongr SmoothPoincare.MasterTwo.poleWedgeDegree✝)
      (α∧[ContinuousLinearMap.mul ℝ ℝ]β) =
    (g.formWedge α) β • (covariantExteriorBridge PoleModel (Module.finrank ℝ PoleCovector)) (g.volume.symm 1)
SmoothPoincare.MasterTwo.contMDiffAt_localFormWedge.{u_1, u_2} {H : Type u_1} {M : Type u_2} [TopologicalSpace H]
  [TopologicalSpace M] [ChartedSpace H M] (I : ModelWithCorners ℝ PoleModel H) [IsManifold I (↑⊤) M]
  (ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)) (scale : M → PoleFibreScale)
  (hν : ∀ (x : M), (covariantExteriorBridge PoleModel (Module.finrank ℝ PoleCovector)) ((scale x).volume.symm 1) = ν x)
  (x₀ : M) :
  ContMDiffAt I (modelWithCornersSelf ℝ (PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ)) (↑⊤) (localFormWedge I scale x₀) x₀
'SmoothPoincare.MasterTwo.covariantExteriorBridge_wedge' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmoothPoincare.MasterTwo.PoleFibreScale.wedgeProduct_eq_smul_volume' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'SmoothPoincare.MasterTwo.contMDiffAt_localFormWedge' depends on axioms: [propext, Classical.choice, Quot.sound]
```
