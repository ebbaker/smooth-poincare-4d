import SmoothPoincare.MasterTwo.WeightedFlatSymbol
import Mathlib.Analysis.Calculus.ContDiff.Comp
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.InnerProductSpace.Harmonic.Basic
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Tactic.Abel

/-! # Flat adjoint compositions on Cartesian coefficient fields

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
Both compositions use the same real matrices as the weighted flat symbol.
They equal the positive componentwise Euclidean Laplacian on `C²` germs.
-/

noncomputable section

open Filter Laplacian Matrix
open scoped BigOperators Topology

namespace SmoothPoincare.MasterTwo

private abbrev Coefficients := Fin 4 → ℝ
private abbrev CoefficientMatrix := Matrix (Fin 4) (Fin 4) ℝ
private abbrev coordinateCovector (j : Fin 4) : Coefficients := Pi.single j 1
private abbrev coordinateVector (j : Fin 4) : PoleModel := EuclideanSpace.single j 1

/-- The flat formal-adjoint differential expression, with negative transposed matrices. -/
def flatWeightedD0Adjoint (a : PoleModel → (Fin 4 → ℝ)) (x : PoleModel) : Fin 4 → ℝ :=
  -(∑ j : Fin 4, (flatWeightedSymbol (Pi.single j 1)).transpose.mulVec
    (fderiv ℝ a x (EuclideanSpace.single j 1)))

/-- The positive Euclidean Laplacian, acting componentwise on coefficient fields. -/
def flatWeightedLaplacian (a : PoleModel → (Fin 4 → ℝ)) (x : PoleModel) : Fin 4 → ℝ :=
  -(∑ j : Fin 4, fderiv ℝ (fderiv ℝ a) x
    (EuclideanSpace.single j 1) (EuclideanSpace.single j 1))

/-- The sign of the operator relative to mathlib's sum-of-second-derivatives convention. -/
theorem flatWeightedLaplacian_eq_neg_laplacian (a : PoleModel → (Fin 4 → ℝ)) (x : PoleModel) :
    flatWeightedLaplacian a x = -(Δ a) x := by
  rw [InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis a
    (EuclideanSpace.basisFun (Fin 4) ℝ)]
  simp [flatWeightedLaplacian, iteratedFDeriv_two_apply, EuclideanSpace.basisFun_apply]

private def derivativeMatrixSum (M : Fin 4 → CoefficientMatrix)
    (a : PoleModel → Coefficients) (x : PoleModel) : Coefficients :=
  ∑ j : Fin 4, (M j).mulVec (fderiv ℝ a x (coordinateVector j))

private theorem derivativeMatrixSum_neg (M : Fin 4 → CoefficientMatrix)
    (a : PoleModel → Coefficients) (x : PoleModel) :
    derivativeMatrixSum M (fun y => -a y) x = -derivativeMatrixSum M a x := by
  simp [derivativeMatrixSum, fderiv_fun_neg, Matrix.mulVec_neg, Finset.sum_neg_distrib]

private theorem fderiv_derivativeMatrixSum_apply (M : Fin 4 → CoefficientMatrix)
    {a : PoleModel → Coefficients} {x : PoleModel} (ha : ContDiffAt ℝ 2 a x)
    (v : PoleModel) :
    fderiv ℝ (derivativeMatrixSum M a) x v =
      ∑ j : Fin 4, (M j).mulVec (fderiv ℝ (fderiv ℝ a) x v (coordinateVector j)) := by
  let C (j : Fin 4) : (PoleModel →L[ℝ] Coefficients) →L[ℝ] Coefficients :=
    (M j).mulVecLin.toContinuousLinearMap.comp
      (ContinuousLinearMap.apply ℝ Coefficients (coordinateVector j))
  have hd : DifferentiableAt ℝ (fderiv ℝ a) x :=
    (ha.fderiv_right (m := 1) (by norm_num)).differentiableAt (by norm_num)
  have h (j : Fin 4) :
      HasFDerivAt (fun y => (M j).mulVec (fderiv ℝ a y (coordinateVector j)))
        ((C j).comp (fderiv ℝ (fderiv ℝ a) x)) x :=
    (C j).hasFDerivAt.comp x hd.hasFDerivAt
  have hsum := HasFDerivAt.fun_sum (u := Finset.univ) (fun j _ => h j)
  change fderiv ℝ (fun y => ∑ j, (M j).mulVec (fderiv ℝ a y (coordinateVector j))) x v = _
  rw [hsum.fderiv, _root_.sum_apply]
  rfl

private theorem derivativeMatrixSum_comp (M N : Fin 4 → CoefficientMatrix)
    {a : PoleModel → Coefficients} {x : PoleModel} (ha : ContDiffAt ℝ 2 a x) :
    derivativeMatrixSum M (derivativeMatrixSum N a) x =
      ∑ i : Fin 4, ∑ j : Fin 4, (M i * N j).mulVec
        (fderiv ℝ (fderiv ℝ a) x (coordinateVector i) (coordinateVector j)) := by
  change (∑ i, (M i).mulVec (fderiv ℝ (derivativeMatrixSum N a) x (coordinateVector i))) = _
  simp_rw [fderiv_derivativeMatrixSum_apply N ha, ← Matrix.mulVecLin_apply, map_sum,
    Matrix.mulVecLin_apply, Matrix.mulVec_mulVec]

private theorem normSq_polar (ξ η : Coefficients) :
    flatWeightedNormSq (ξ + η) - flatWeightedNormSq ξ - flatWeightedNormSq η =
      2 * ∑ j, ξ j * η j := by
  simp only [flatWeightedNormSq, Pi.add_apply]
  rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

private theorem basis_pairing (i j : Fin 4) :
    (∑ k, coordinateCovector i k * coordinateCovector j k) = if i = j then 1 else 0 := by
  rw [Finset.sum_eq_single i]
  · simp [coordinateCovector, Pi.single_apply]
  · intro k _ hk
    simp [coordinateCovector, Pi.single_eq_of_ne hk]
  · simp

private theorem symbolProduct_polar
    (L R : Coefficients →ₗ[ℝ] CoefficientMatrix)
    (h : ∀ ξ, L ξ * R ξ = flatWeightedNormSq ξ • 1) (i j : Fin 4) :
    L (coordinateCovector i) * R (coordinateCovector j) +
      L (coordinateCovector j) * R (coordinateCovector i) =
      (if i = j then (2 : ℝ) else 0) • 1 := by
  let ξ := coordinateCovector i
  let η := coordinateCovector j
  have hp := h (ξ + η)
  rw [map_add, map_add, add_mul, mul_add, mul_add] at hp
  change L ξ * R η + L η * R ξ = _
  calc
    _ = L ξ * R ξ + L ξ * R η + (L η * R ξ + L η * R η) -
        L ξ * R ξ - L η * R η := by abel
    _ = (flatWeightedNormSq (ξ + η) - flatWeightedNormSq ξ -
        flatWeightedNormSq η) • 1 := by rw [hp, h ξ, h η, sub_smul, sub_smul]
    _ = _ := by
      rw [normSq_polar, show (∑ k, ξ k * η k) = if i = j then 1 else 0 from basis_pairing i j]
      split_ifs <;> simp

private theorem trace_of_symmetric_composition
    (L R : Coefficients →ₗ[ℝ] CoefficientMatrix)
    (h : ∀ ξ, L ξ * R ξ = flatWeightedNormSq ξ • 1)
    (H : Fin 4 → Fin 4 → Coefficients) (hH : ∀ i j, H i j = H j i) :
    (∑ i, ∑ j, (L (coordinateCovector i) * R (coordinateCovector j)).mulVec (H i j)) =
      ∑ i, H i i := by
  let M (i j : Fin 4) := L (coordinateCovector i) * R (coordinateCovector j)
  have hswap : (∑ i, ∑ j, (M i j).mulVec (H i j)) =
      ∑ i, ∑ j, (M j i).mulVec (H i j) := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by rw [hH j i]
  change (∑ i, ∑ j, (M i j).mulVec (H i j)) = ∑ i, H i i
  apply smul_right_injective Coefficients (show (2 : ℝ) ≠ 0 by norm_num)
  calc
    (2 : ℝ) • (∑ i, ∑ j, (M i j).mulVec (H i j)) =
        ∑ i, ∑ j, (M i j + M j i).mulVec (H i j) := by
      simp only [two_smul, Matrix.add_mulVec, Finset.sum_add_distrib, ← hswap]
    _ = (2 : ℝ) • ∑ i, H i i := by
      simp_rw [show ∀ i j, M i j + M j i = (if i = j then (2 : ℝ) else 0) • 1 from
        symbolProduct_polar L R h, Matrix.smul_mulVec, Matrix.one_mulVec]
      rw [Finset.smul_sum]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.sum_eq_single i]
      · simp
      · intro j _ hj
        simp [Ne.symm hj]
      · simp

private abbrev transposeSymbol : Coefficients →ₗ[ℝ] CoefficientMatrix :=
  (Matrix.transposeLinearEquiv (Fin 4) (Fin 4) ℝ ℝ).toLinearMap.comp flatWeightedSymbol

private theorem derivativeMatrixSum_comp_trace
    (L R : Coefficients →ₗ[ℝ] CoefficientMatrix)
    (h : ∀ ξ, L ξ * R ξ = flatWeightedNormSq ξ • 1)
    {a : PoleModel → Coefficients} {x : PoleModel} (ha : ContDiffAt ℝ 2 a x) :
    derivativeMatrixSum (fun j => L (coordinateCovector j))
        (derivativeMatrixSum (fun j => R (coordinateCovector j)) a) x =
      ∑ j, fderiv ℝ (fderiv ℝ a) x (coordinateVector j) (coordinateVector j) := by
  rw [derivativeMatrixSum_comp _ _ ha]
  exact trace_of_symmetric_composition L R h _ fun i j =>
    (ha.isSymmSndFDerivAt (by norm_num)).eq (coordinateVector i) (coordinateVector j)

/-- The adjoint followed after the flat operator is the positive Laplacian. -/
theorem flatWeightedD0Adjoint_D0 {a : PoleModel → (Fin 4 → ℝ)} {x : PoleModel}
    (ha : ContDiffAt ℝ 2 a x) :
    flatWeightedD0Adjoint (flatWeightedD0 a) x = flatWeightedLaplacian a x := by
  exact congrArg Neg.neg (derivativeMatrixSum_comp_trace transposeSymbol flatWeightedSymbol
    flatWeightedSymbol_transpose_mul ha)

/-- The reverse composition is the same positive Laplacian on the target coefficients. -/
theorem flatWeightedD0_D0Adjoint {a : PoleModel → (Fin 4 → ℝ)} {x : PoleModel}
    (ha : ContDiffAt ℝ 2 a x) :
    flatWeightedD0 (flatWeightedD0Adjoint a) x = flatWeightedLaplacian a x := by
  change derivativeMatrixSum (fun j => flatWeightedSymbol (coordinateCovector j))
    (fun y => -derivativeMatrixSum (fun j => transposeSymbol (coordinateCovector j)) a y) x = _
  rw [derivativeMatrixSum_neg]
  exact congrArg Neg.neg (derivativeMatrixSum_comp_trace flatWeightedSymbol transposeSymbol
    flatWeightedSymbol_mul_transpose ha)

/-- The flat kernel equation on a `C²` germ forces Laplacian vanishing at its base point. -/
theorem flatWeightedLaplacian_eq_zero_of_D0_eventuallyEq_zero
    {a : PoleModel → (Fin 4 → ℝ)} {x : PoleModel} (ha : ContDiffAt ℝ 2 a x)
    (hker : flatWeightedD0 a =ᶠ[𝓝 x] fun _ => 0) : flatWeightedLaplacian a x = 0 := by
  rw [← flatWeightedD0Adjoint_D0 ha, flatWeightedD0Adjoint, hker.fderiv_eq]
  simp

/-- The flat kernel equation on a `C²` germ makes the field harmonic on that germ. -/
theorem flatWeightedHarmonicAt_of_D0_eventuallyEq_zero
    {a : PoleModel → (Fin 4 → ℝ)} {x : PoleModel} (ha : ContDiffAt ℝ 2 a x)
    (hker : flatWeightedD0 a =ᶠ[𝓝 x] fun _ => 0) : InnerProductSpace.HarmonicAt a x := by
  refine ⟨ha, ?_⟩
  filter_upwards [ha.eventually (by norm_num), eventually_eventually_nhds.mpr hker] with y hay hky
  have hz := flatWeightedLaplacian_eq_zero_of_D0_eventuallyEq_zero hay hky
  simpa [flatWeightedLaplacian_eq_neg_laplacian] using hz

/-- In particular, every scalar Cartesian coefficient of a flat kernel germ is harmonic. -/
theorem flatWeightedComponent_harmonicAt_of_D0_eventuallyEq_zero
    {a : PoleModel → (Fin 4 → ℝ)} {x : PoleModel} (ha : ContDiffAt ℝ 2 a x)
    (hker : flatWeightedD0 a =ᶠ[𝓝 x] fun _ => 0) (j : Fin 4) :
    InnerProductSpace.HarmonicAt (fun y => a y j) x :=
  (flatWeightedHarmonicAt_of_D0_eventuallyEq_zero ha hker).comp_CLM
    (ContinuousLinearMap.proj (R := ℝ) j)

end SmoothPoincare.MasterTwo
