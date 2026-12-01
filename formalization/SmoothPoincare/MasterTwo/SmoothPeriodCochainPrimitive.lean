import SmoothPoincare.MasterTwo.CompactSimplexStokes

/-! # A cochain primitive of the compact degree-two period pairing

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9` and the current compact smooth simplex Stokes development.
Actual serving model and effort unavailable.
-/

noncomputable section

open AlgebraicTopology CategoryTheory CategoryTheory.Limits DifferentialGeometry
open scoped ContDiff Manifold Simplicial

namespace SmoothPoincare.MasterTwo

universe u v w

/-- A cochain which vanishes on cycles factors through the boundary and extends
to the entire lower-degree group of chains when its coefficient object is injective. -/
theorem exists_cochainPrimitive_of_comp_iCycles_eq_zero (K : ChainComplex (ModuleCat.{u} ℤ) ℕ)
    {A : ModuleCat.{u} ℤ} [Injective A] (n : ℕ) (p : K.X (n + 1) ⟶ A)
    (hp : K.iCycles (n + 1) ≫ p = 0) :
    ∃ c : K.X n ⟶ A, K.d (n + 1) n ≫ c = p := by
  let d := K.d (n + 1) n
  let i := K.iCycles (n + 1)
  let T := ShortComplex.mk i d (K.iCycles_d (n + 1) n)
  have hT : T.Exact := T.exact_of_f_is_kernel (K.cyclesIsKernel (i := n + 1) (j := n) (by simp))
  exact ⟨hT.descToInjective p hp, hT.comp_descToInjective p hp⟩

/-- Specialize cochain extension to the real coefficient group of the smooth chain complex. -/
theorem exists_realCochainPrimitive_of_comp_iCycles_eq_zero
    (K : ChainComplex (ModuleCat.{u} ℤ) ℕ) (n : ℕ) (p : K.X (n + 1) ⟶ compactPeriodRealCoefficients)
    (hp : K.iCycles (n + 1) ≫ p = 0) :
    ∃ c : K.X n ⟶ compactPeriodRealCoefficients, K.d (n + 1) n ≫ c = p := by
  have : Injective (compactPeriodRealCoefficients.{u}) :=
    Module.injective_object_of_injective_module ℤ (ULift ℝ)
      (inj := (Module.Baer.of_divisible (ULift ℝ)).injective)
  exact exists_cochainPrimitive_of_comp_iCycles_eq_zero K n p hp

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

local notation "K" => smoothRealSingularChains I M
local notation "S" => (smoothSingularSubcomplex I M : SSet)

private def coefficientMultiplication : ULift.{u} ℝ →+
    (compactPeriodRealCoefficients.{u} ⟶ compactPeriodRealCoefficients.{u}) where
  toFun r := ModuleCat.ofHom (LinearMap.mulLeft ℤ r)
  map_zero' := by
    apply ModuleCat.hom_ext
    ext x
    simp
  map_add' r s := by
    apply ModuleCat.hom_ext
    ext x
    simp [LinearMap.mulLeft_apply, add_mul]

/-- Replace a cochain by the unique cochain that agrees on unit simplices and acts by
real multiplication on the coefficient of each simplex. -/
def smoothRealCochainOfUnitValues {n : ℕ} (c : (K).X n ⟶ compactPeriodRealCoefficients) :
    (K).X n ⟶ compactPeriodRealCoefficients :=
  Sigma.desc fun σ : (S) _⦋n⦌ =>
    coefficientMultiplication (c ((S).ιChainComplex (R := compactPeriodRealCoefficients) σ 1))

/-- The values of the real-linear cochain on each simplex summand. -/
theorem simplex_comp_smoothRealCochainOfUnitValues {n : ℕ}
    (c : (K).X n ⟶ compactPeriodRealCoefficients) (σ : (S) _⦋n⦌) :
    (S).ιChainComplex σ ≫ smoothRealCochainOfUnitValues c =
      ModuleCat.ofHom (LinearMap.mulLeft ℤ (c ((S).ιChainComplex (R := compactPeriodRealCoefficients) σ 1))) :=
  Sigma.ι_comp_desc _ _

/-- An integral whose value vanishes on all smooth real two-cycles is a coboundary on
all smooth real two-chains. The cochain is defined on the entire group of one-chains. -/
theorem exists_smoothPeriodCochainPrimitive (b : DifferentialForm I M 2)
    (hperiod : (K).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0) :
    ∃ c : (K).X 1 ⟶ compactPeriodRealCoefficients,
      (K).d 2 1 ≫ c = integrateSmoothRealSingularChains b :=
  exists_realCochainPrimitive_of_comp_iCycles_eq_zero (K) 1 _ hperiod

/-- Given any cochain primitive, its real-linear extension from unit simplices
has the same prescribed coboundary. -/
theorem boundary_comp_smoothRealCochainOfUnitValues {n : ℕ}
    (a : DifferentialForm I M (n + 1)) (c : (K).X n ⟶ compactPeriodRealCoefficients)
    (hc : (K).d (n + 1) n ≫ c = integrateSmoothRealSingularChains a) :
    (K).d (n + 1) n ≫ smoothRealCochainOfUnitValues c = integrateSmoothRealSingularChains a := by
  apply SSet.chainComplex_hom_ext
  intro σ
  have h := congrArg (fun q : (K).X (n + 1) ⟶ compactPeriodRealCoefficients =>
    (S).ιChainComplex σ ≫ q) hc
  rw [SSet.ιChainComplex_d_assoc, Preadditive.sum_comp,
    simplex_comp_integrateSmoothRealSingularChains] at h
  simp only [Preadditive.zsmul_comp] at h
  rw [SSet.ιChainComplex_d_assoc, Preadditive.sum_comp,
    simplex_comp_integrateSmoothRealSingularChains]
  simp only [Preadditive.zsmul_comp, simplex_comp_smoothRealCochainOfUnitValues]
  change (∑ i : Fin (n + 2), ((-1 : ℤ) ^ i.val) •
    coefficientMultiplication (c ((S).ιChainComplex (R := compactPeriodRealCoefficients) ((S).δ i σ) 1))) =
    coefficientMultiplication (.up (smoothSingularSimplexIntegral a σ))
  simp only [← map_zsmul coefficientMultiplication, ← map_sum coefficientMultiplication]
  apply congrArg coefficientMultiplication
  simpa only [ModuleCat.hom_sum, ModuleCat.hom_zsmul, LinearMap.sum_apply,
    LinearMap.smul_apply, ModuleCat.hom_comp, LinearMap.comp_apply,
    ModuleCat.hom_ofHom, LinearMap.mulLeft_apply, mul_one] using
    DFunLike.congr_fun (congrArg ModuleCat.Hom.hom h) (1 : ULift.{u} ℝ)

/-- The primitive of the period cochain can be chosen to multiply the real
coefficient of each simplex by its value on that simplex with unit coefficient. -/
theorem exists_smoothPeriodCochainPrimitive_linear_coefficients (b : DifferentialForm I M 2)
    (hperiod : (K).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0) :
    ∃ c : (K).X 1 ⟶ compactPeriodRealCoefficients,
      (K).d 2 1 ≫ c = integrateSmoothRealSingularChains b ∧
      ∀ (σ : (S) _⦋1⦌) (r : ULift.{u} ℝ),
        c ((S).ιChainComplex (R := compactPeriodRealCoefficients) σ r) =
          c ((S).ιChainComplex (R := compactPeriodRealCoefficients) σ 1) * r := by
  obtain ⟨c, hc⟩ := exists_smoothPeriodCochainPrimitive b hperiod
  refine ⟨smoothRealCochainOfUnitValues c, boundary_comp_smoothRealCochainOfUnitValues b c hc, ?_⟩
  intro σ r
  have eval (s : ULift.{u} ℝ) :
      smoothRealCochainOfUnitValues c ((S).ιChainComplex (R := compactPeriodRealCoefficients) σ s) =
        c ((S).ιChainComplex (R := compactPeriodRealCoefficients) σ 1) * s :=
    DFunLike.congr_fun (congrArg ModuleCat.Hom.hom
      (simplex_comp_smoothRealCochainOfUnitValues c σ)) s
  rw [eval r, eval 1, mul_one]

variable [BoundarylessManifold I M]

/-- The primitive given by integration of an actual one-form has the prescribed
coboundary whenever the exterior derivative of the one-form is the given two-form. -/
theorem smoothPeriodCochainPrimitive_of_exteriorDerivative {a : DifferentialForm I M 1}
    {b : DifferentialForm I M 2} (ha : a.exteriorDerivative = b) :
    (K).d 2 1 ≫ integrateSmoothRealSingularChains a = integrateSmoothRealSingularChains b := by
  rw [← ha, integrateSmoothRealSingularChains_stokes_one]

end SmoothPoincare.MasterTwo
