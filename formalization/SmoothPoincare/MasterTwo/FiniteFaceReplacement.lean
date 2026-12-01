import SmoothPoincare.MasterTwo.CompactDegreeTwoPeriods
import Mathlib.Algebra.Category.ModuleCat.Colimits

/-! # Finite face-compatible replacement of an actual continuous filling

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026, at 6945e9e.
The replacement may depend on the filling. Only the surviving smooth boundary is prescribed.
-/

noncomputable section

open AlgebraicTopology CategoryTheory CategoryTheory.Limits
open scoped ContDiff Manifold Simplicial

namespace SmoothPoincare.MasterTwo

universe u v w

/-- Every element of the pinned coproduct has a finite presentation by actual simplices
carrying their original real coefficients. -/
theorem exists_finite_simplex_presentation (X : SSet.{u}) {n : ℕ}
    (c : (X.chainComplex compactPeriodRealCoefficients.{u}).X n) :
    ∃ (T : Finset (X _⦋n⦌)) (a : X _⦋n⦌ → compactPeriodRealCoefficients.{u}),
      ∑ σ ∈ T, (X.ιChainComplex (R := compactPeriodRealCoefficients.{u}) σ) (a σ) = c := by
  classical
  let e := (ModuleCat.finsuppCoconeIsColimit ℤ (ULift.{u} ℝ) (X _⦋n⦌)).coconePointUniqueUpToIso
    (X.isColimitChainComplexXCofan compactPeriodRealCoefficients n)
  let b : X _⦋n⦌ →₀ ULift.{u} ℝ := e.inv c
  refine ⟨b.support, b, ?_⟩
  have hgen (σ : X _⦋n⦌) (r : ULift.{u} ℝ) :
      e.hom (Finsupp.single σ r) = (X.ιChainComplex (R := compactPeriodRealCoefficients.{u}) σ) r := by
    exact DFunLike.congr_fun (congrArg ModuleCat.Hom.hom
      (IsColimit.comp_coconePointUniqueUpToIso_hom
        (ModuleCat.finsuppCoconeIsColimit ℤ (ULift.{u} ℝ) (X _⦋n⦌))
        (X.isColimitChainComplexXCofan compactPeriodRealCoefficients n) ⟨σ⟩)) r
  simp_rw [← hgen]
  let L : (X _⦋n⦌ →₀ ULift.{u} ℝ) →ₗ[ℤ] (X.chainComplex compactPeriodRealCoefficients.{u}).X n :=
    e.hom.hom
  change ∑ σ ∈ b.support, L (Finsupp.single σ (b σ)) = c
  rw [← map_sum, show ∑ σ ∈ b.support, Finsupp.single σ (b σ) = b from b.sum_single]
  exact DFunLike.congr_fun (congrArg ModuleCat.Hom.hom e.inv_hom_id) c

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

set_option hygiene false in
local notation "coeff" => compactPeriodRealCoefficients.{u}

local notation "X" => (TopCat.toSSet.obj (TopCat.of M))
local notation "S" => (smoothSingularSubcomplex I M : SSet)

/-- Each tetrahedron in this finite presentation gets a smooth replacement. Equal face
maps must get the same smooth face. Only faces in the prescribed boundary have fixed values. -/
structure FiniteSmoothTetrahedra (I : ModelWithCorners ℝ E H) (M : Type u)
    [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
    (T : Finset (X _⦋3⦌)) (B : Finset (S _⦋2⦌)) where
  tetra : T → S _⦋3⦌
  commonFace : ∀ (σ τ : T) (i j : Fin 4), (X).δ i σ.val = (X).δ j τ.val →
    (S).δ i (tetra σ) = (S).δ j (tetra τ)
  boundaryFace : ∀ (σ : T) (i : Fin 4) (b : B), (X).δ i σ.val = b.val.val →
    (S).δ i (tetra σ) = b.val

/-- For a finite real three-chain whose boundary is the given smooth two-chain,
replace its tetrahedra with the original coefficients. Internal faces cancel with
their full signed multiplicities, including repeated faces in a single tetrahedron. -/
theorem FiniteSmoothTetrahedra.boundary_sum
    {T : Finset (X _⦋3⦌)} {B : Finset (S _⦋2⦌)} (F : FiniteSmoothTetrahedra I M T B)
    (a : X _⦋3⦌ → coeff) (z : S _⦋2⦌ → coeff)
    (hboundary : ((X).chainComplex coeff).d 3 2 (∑ σ ∈ T, ((X).ιChainComplex (R := coeff) σ) (a σ)) =
      (smoothRealSingularInclusion I M).f 2 (∑ b ∈ B, ((S).ιChainComplex (R := coeff) b) (z b))) :
    ((S).chainComplex coeff).d 3 2 (∑ σ : T, ((S).ιChainComplex (R := coeff) (F.tetra σ)) (a σ.val)) =
      ∑ b ∈ B, ((S).ιChainComplex (R := coeff) b) (z b) := by
  classical
  let represents (τ : X _⦋2⦌) (j : T × Fin 4) := (X).δ j.2 j.1.val = τ
  let row (τ : X _⦋2⦌) : coeff ⟶ ((S).chainComplex coeff).X 2 :=
    if h : ∃ j, represents τ j then
      (S).ιChainComplex ((S).δ h.choose.2 (F.tetra h.choose.1))
    else if h : τ ∈ (smoothSingularSubcomplex I M).obj _ then
      (S).ιChainComplex ⟨τ, h⟩ else 0
  let L : ((X).chainComplex coeff).X 2 ⟶ ((S).chainComplex coeff).X 2 := Sigma.desc row
  have evalRow (τ : X _⦋2⦌) : (X).ιChainComplex τ ≫ L = row τ := Sigma.ι_comp_desc _ _
  have onFace (σ : T) (i : Fin 4) :
      row ((X).δ i σ.val) = (S).ιChainComplex ((S).δ i (F.tetra σ)) := by
    have h : ∃ j, represents ((X).δ i σ.val) j := ⟨(σ,i), rfl⟩
    simp only [row, dite_eq_left h]
    rw [F.commonFace _ _ _ _ h.choose_spec]
  have onBoundary (b : B) : row b.val.val = (S).ιChainComplex b.val := by
    by_cases h : ∃ j, represents b.val.val j
    · simp only [row, dite_eq_left h]
      rw [F.boundaryFace _ _ b h.choose_spec]
    · simp only [row, dite_eq_right h, dite_eq_left b.val.property]
      rfl
  have tetraIdentity (σ : T) :
      (S).ιChainComplex (F.tetra σ) ≫ ((S).chainComplex coeff).d 3 2 =
      (X).ιChainComplex σ.val ≫ ((X).chainComplex coeff).d 3 2 ≫ L := by
    rw [SSet.ιChainComplex_d, SSet.ιChainComplex_d_assoc, Preadditive.sum_comp]
    simp only [Preadditive.zsmul_comp, evalRow, onFace]
  have boundaryIdentity (b : B) : (S).ιChainComplex b.val ≫
      (smoothRealSingularInclusion I M).f 2 ≫ L = (S).ιChainComplex b.val := by
    exact (SSet.ι_chainComplexMap_f_assoc S X (smoothSingularSubcomplex I M).ι
      compactPeriodRealCoefficients b.val L).trans ((evalRow b.val.val).trans (onBoundary b))
  have h := congrArg (fun y => L y) hboundary
  change (((X).chainComplex coeff).d 3 2 ≫ L)
      (∑ σ ∈ T, ((X).ιChainComplex (R := coeff) σ) (a σ)) =
    ((smoothRealSingularInclusion I M).f 2 ≫ L)
      (∑ b ∈ B, ((S).ιChainComplex (R := coeff) b) (z b)) at h
  rw [← Finset.sum_coe_sort T, ← Finset.sum_coe_sort B] at h
  rw [← Finset.sum_coe_sort B]
  simp only [map_sum] at h ⊢
  calc
    _ = ∑ σ : T, L (((X).chainComplex coeff).d 3 2 (((X).ιChainComplex (R := coeff) σ.val) (a σ.val))) :=
      Finset.sum_congr rfl fun σ _ => DFunLike.congr_fun (congrArg ModuleCat.Hom.hom
        (tetraIdentity σ)) (a σ.val)
    _ = _ := h.trans (Finset.sum_congr rfl fun b _ =>
      DFunLike.congr_fun (congrArg ModuleCat.Hom.hom (boundaryIdentity b)) (z b.val))

end SmoothPoincare.MasterTwo
