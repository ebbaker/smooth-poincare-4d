import SmoothPoincare.MasterTwo.CompactDegreeTwoPeriods

/-! # The boundary defect of the degreewise smooth projection

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9` and the current compact period chain definitions.
Actual serving model and effort unavailable.
-/

noncomputable section

open AlgebraicTopology CategoryTheory CategoryTheory.Limits
open scoped ContDiff Manifold Simplicial

namespace SmoothPoincare.MasterTwo

universe u v w

/-- The original singular chains with the same real coefficient object as the smooth chains. -/
abbrev continuousRealSingularChains (M : Type u) [TopologicalSpace M] :
    ChainComplex (ModuleCat.{u} ℤ) ℕ :=
  DifferentialGeometry.Topology.SingularPair.singularChains compactPeriodRealCoefficients
    (TopCat.of M)

variable {E : Type v} {H : Type w} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H]
  (I : ModelWithCorners ℝ E H) (M : Type u) [TopologicalSpace M] [ChartedSpace H M]
  [IsManifold I ∞ M]

local notation "X" => TopCat.toSSet.obj (TopCat.of M)
local notation "S" => (smoothSingularSubcomplex I M : SSet)
local notation "K" => smoothRealSingularChains I M
local notation "C" => continuousRealSingularChains M
local notation "J" => smoothRealSingularInclusion I M

open Classical in
/-- In each degree, keep the smoothly extendible generators and send the others to zero. -/
def smoothRealSingularProjection (n : ℕ) : (C).X n ⟶ (K).X n :=
  ((X).isColimitChainComplexXCofan compactPeriodRealCoefficients n).desc
    (Cofan.mk _ fun σ =>
      if h : σ ∈ (smoothSingularSubcomplex I M).obj (Opposite.op ⦋n⦌) then
        (S).ιChainComplex ⟨σ, h⟩
      else 0)

open Classical in
/-- The projection on each ordinary singular simplex summand. -/
theorem simplex_comp_smoothRealSingularProjection {n : ℕ} (σ : X _⦋n⦌) :
    (X).ιChainComplex σ ≫ smoothRealSingularProjection I M n =
      if h : σ ∈ (smoothSingularSubcomplex I M).obj (Opposite.op ⦋n⦌) then
        (S).ιChainComplex ⟨σ, h⟩
      else 0 := by
  unfold smoothRealSingularProjection
  exact ((X).isColimitChainComplexXCofan compactPeriodRealCoefficients n).fac _ (Discrete.mk σ)

/-- The ordinary inclusion has a retraction in every chain group. -/
theorem smoothRealSingularInclusion_comp_projection (n : ℕ) :
    (J).f n ≫ smoothRealSingularProjection I M n = 𝟙 ((K).X n) := by
  apply SSet.chainComplex_hom_ext
  intro σ
  rw [Category.comp_id, ← Category.assoc]
  rw [show (S).ιChainComplex σ ≫ (J).f n = (X).ιChainComplex σ.1 from
    SSet.ι_chainComplexMap_f S X (smoothSingularSubcomplex I M).ι compactPeriodRealCoefficients σ]
  erw [simplex_comp_smoothRealSingularProjection I M σ.1, dite_eq_left σ.2]
  rfl

/-- The projection removes the smooth part of a chain through this complementary endomorphism. -/
def nonsmoothRealSingularRemainder (n : ℕ) : (C).X n ⟶ (C).X n :=
  𝟙 _ - smoothRealSingularProjection I M n ≫ (J).f n

/-- The complementary remainder has zero smooth projection in every degree. -/
theorem nonsmoothRealSingularRemainder_comp_projection (n : ℕ) :
    nonsmoothRealSingularRemainder I M n ≫ smoothRealSingularProjection I M n = 0 := by
  unfold nonsmoothRealSingularRemainder
  rw [Preadditive.sub_comp, Category.id_comp, Category.assoc,
    smoothRealSingularInclusion_comp_projection, Category.comp_id, sub_self]

/-- Every ordinary chain is the sum of its smooth projection and its complementary remainder. -/
theorem continuousRealSingularChain_decompose (n : ℕ) (c : (C).X n) :
    c = (J).f n (smoothRealSingularProjection I M n c) + nonsmoothRealSingularRemainder I M n c := by
  change c = (J).f n (smoothRealSingularProjection I M n c) +
    (c - (J).f n (smoothRealSingularProjection I M n c))
  abel

/-- The degree-two boundary defect of projecting a continuous three-chain to its smooth part. -/
def relativeBoundaryDefect : (C).X 3 ⟶ (K).X 2 :=
  (C).d 3 2 ≫ smoothRealSingularProjection I M 2 - smoothRealSingularProjection I M 3 ≫ (K).d 3 2

private theorem smoothInclusion_boundary_projection (i j : ℕ) :
    (J).f i ≫ (C).d i j ≫ smoothRealSingularProjection I M j = (K).d i j := by
  rw [(J).comm_assoc, smoothRealSingularInclusion_comp_projection, Category.comp_id]

/-- The defect is the projection of the boundary of the complementary remainder. -/
theorem nonsmoothRealSingularRemainder_comp_boundary_comp_projection :
    nonsmoothRealSingularRemainder I M 3 ≫ (C).d 3 2 ≫ smoothRealSingularProjection I M 2 =
      relativeBoundaryDefect I M := by
  unfold nonsmoothRealSingularRemainder relativeBoundaryDefect
  rw [Preadditive.sub_comp, Category.id_comp, Category.assoc,
    smoothInclusion_boundary_projection]

/-- The degree-two boundary defect vanishes on every smoothly extendible tetrahedron summand. -/
theorem smoothRealSingularInclusion_comp_relativeBoundaryDefect :
    (J).f 3 ≫ relativeBoundaryDefect I M = 0 := by
  unfold relativeBoundaryDefect
  rw [Preadditive.comp_sub, smoothInclusion_boundary_projection,
    ← Category.assoc, smoothRealSingularInclusion_comp_projection, Category.id_comp, sub_self]

open Classical in
/-- A rejected tetrahedron contributes precisely its smoothly extendible faces with their
simplicial signs. A nonsmooth face contributes zero. -/
theorem simplex_comp_relativeBoundaryDefect_of_nonsmooth
    (σ : X _⦋3⦌) (hσ : σ ∉ (smoothSingularSubcomplex I M).obj (Opposite.op ⦋3⦌)) :
    (X).ιChainComplex σ ≫ relativeBoundaryDefect I M =
      ∑ i : Fin 4, ((-1 : ℤ) ^ i.val) •
        (if hi : (X).δ i σ ∈ (smoothSingularSubcomplex I M).obj (Opposite.op ⦋2⦌) then
          (S).ιChainComplex ⟨(X).δ i σ, hi⟩
        else 0) := by
  unfold relativeBoundaryDefect
  erw [Preadditive.comp_sub, ← Category.assoc ((X).ιChainComplex σ)
    (smoothRealSingularProjection I M 3)]
  rw [simplex_comp_smoothRealSingularProjection, dite_eq_right hσ, zero_comp, sub_zero]
  erw [SSet.ιChainComplex_d_assoc, Preadditive.sum_comp]
  apply Finset.sum_congr rfl
  intro i _
  erw [Preadditive.zsmul_comp, simplex_comp_smoothRealSingularProjection I M ((X).δ i σ)]

/-- For an ordinary filling of a smooth boundary, the defect is the portion of that boundary
still missing from the projected smooth three-chain. -/
theorem relativeBoundaryDefect_of_smooth_boundary (c : (C).X 3) (z : (K).X 2)
    (hc : (J).f 2 z = (C).d 3 2 c) :
    relativeBoundaryDefect I M c = z - (K).d 3 2 (smoothRealSingularProjection I M 3 c) := by
  change smoothRealSingularProjection I M 2 ((C).d 3 2 c) -
    (K).d 3 2 (smoothRealSingularProjection I M 3 c) = _
  rw [← hc, ← ModuleCat.comp_apply, smoothRealSingularInclusion_comp_projection, ModuleCat.id_apply]

/-- If the full boundary is smooth, the boundary of the complementary remainder is exactly the
included smooth defect. -/
theorem nonsmoothRealSingularRemainder_boundary_of_smooth_boundary
    (c : (C).X 3) (z : (K).X 2) (hc : (J).f 2 z = (C).d 3 2 c) :
    (C).d 3 2 (nonsmoothRealSingularRemainder I M 3 c) =
      (J).f 2 (relativeBoundaryDefect I M c) := by
  change (C).d 3 2 (c - (J).f 3 (smoothRealSingularProjection I M 3 c)) = _
  have hcomm : (C).d 3 2 ((J).f 3 (smoothRealSingularProjection I M 3 c)) =
      (J).f 2 ((K).d 3 2 (smoothRealSingularProjection I M 3 c)) :=
    congrArg (fun g : (K).X 3 ⟶ (C).X 2 => g (smoothRealSingularProjection I M 3 c)) ((J).comm 3 2)
  rw [map_sub, ← hc, hcomm, relativeBoundaryDefect_of_smooth_boundary I M c z hc, map_sub]

/-- For a smooth prescribed boundary, the defect is a cycle in the smooth chain complex. -/
theorem relativeBoundaryDefect_isCycle_of_smooth_boundary
    (c : (C).X 3) (z : (K).X 2) (hc : (J).f 2 z = (C).d 3 2 c) :
    (K).d 2 1 (relativeBoundaryDefect I M c) = 0 := by
  let b := relativeBoundaryDefect I M c
  have hcomm : (J).f 1 ((K).d 2 1 b) = (C).d 2 1 ((J).f 2 b) :=
    congrArg (fun g : (K).X 2 ⟶ (C).X 1 => g b) ((J).comm 2 1).symm
  have hzero : (C).d 2 1 ((C).d 3 2 (nonsmoothRealSingularRemainder I M 3 c)) = 0 :=
    congrArg (fun g : (C).X 3 ⟶ (C).X 1 => g (nonsmoothRealSingularRemainder I M 3 c))
      ((C).d_comp_d 3 2 1)
  have hboundary : (C).d 3 2 (nonsmoothRealSingularRemainder I M 3 c) = (J).f 2 b :=
    nonsmoothRealSingularRemainder_boundary_of_smooth_boundary I M c z hc
  rw [← hboundary, hzero] at hcomm
  have hret : smoothRealSingularProjection I M 1 ((J).f 1 ((K).d 2 1 b)) =
      (K).d 2 1 b :=
    congrArg (fun g : (K).X 1 ⟶ (K).X 1 => g ((K).d 2 1 b))
      (smoothRealSingularInclusion_comp_projection I M 1)
  simpa only [hcomm, map_zero] using hret.symm

/-- A smooth correction fills the defect exactly when the original smooth boundary admits a
smooth replacement of its ordinary filling. -/
theorem smooth_boundary_replacement_iff_defect_fills (c : (C).X 3) (z : (K).X 2)
    (hc : (J).f 2 z = (C).d 3 2 c) :
    (∃ b : (K).X 3, (K).d 3 2 b = z) ↔
      ∃ b : (K).X 3, (K).d 3 2 b = relativeBoundaryDefect I M c := by
  rw [relativeBoundaryDefect_of_smooth_boundary I M c z hc]
  constructor
  · rintro ⟨b, hb⟩
    exact ⟨b - smoothRealSingularProjection I M 3 c, by rw [map_sub, hb]⟩
  · rintro ⟨b, hb⟩
    refine ⟨b + smoothRealSingularProjection I M 3 c, ?_⟩
    rw [map_add, hb, sub_add_cancel]

/-- If the defect vanishes, the projected smooth three-chain has precisely the prescribed
smooth boundary. -/
theorem smooth_boundary_replacement_of_defect_zero (c : (C).X 3) (z : (K).X 2)
    (hc : (J).f 2 z = (C).d 3 2 c) (hzero : relativeBoundaryDefect I M c = 0) :
    (K).d 3 2 (smoothRealSingularProjection I M 3 c) = z := by
  rw [relativeBoundaryDefect_of_smooth_boundary I M c z hc] at hzero
  exact (sub_eq_zero.mp hzero).symm

end SmoothPoincare.MasterTwo
