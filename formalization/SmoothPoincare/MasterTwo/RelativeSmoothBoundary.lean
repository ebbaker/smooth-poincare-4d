import SmoothPoincare.MasterTwo.CompactDegreeTwoPeriods

/-! # Relative smooth fillings in degree two

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e9`. Bounded implementation for the relative smoothing packet.
Actual serving model and effort unavailable.
-/

noncomputable section

open AlgebraicTopology CategoryTheory CategoryTheory.Limits HomologicalComplex
open scoped ContDiff Manifold Simplicial

namespace SmoothPoincare.MasterTwo

universe u v w

private theorem exists_cycle_of_boundary_eq_zero (K : ChainComplex (ModuleCat.{u} ℤ) ℕ)
    (x : K.X 2) (hx : K.d 2 1 x = 0) : ∃ z : K.cycles 2, K.iCycles 2 z = x := by
  let S := ShortComplex.mk (K.iCycles 2) (K.d 2 1) (K.iCycles_d 2 1)
  have hS : S.Exact := S.exact_of_f_is_kernel (K.cyclesIsKernel (i := 2) (j := 1) (by simp))
  exact (S.moduleCat_exact_iff.mp hS) x hx

private theorem homologyπ_eq_zero_iff_boundary (K : ChainComplex (ModuleCat.{u} ℤ) ℕ)
    (z : K.cycles 2) : K.homologyπ 2 z = 0 ↔ ∃ y : K.X 3, K.d 3 2 y = K.iCycles 2 z := by
  let S := ShortComplex.mk (K.toCycles 3 2) (K.homologyπ 2) (K.toCycles_comp_homologyπ 3 2)
  have hS : S.Exact := S.exact_of_g_is_cokernel (K.homologyIsCokernel (i := 3) (j := 2) (by simp))
  rw [show K.homologyπ 2 z = 0 ↔ ∃ y : K.X 3, K.toCycles 3 2 y = z from
    ⟨(S.moduleCat_exact_iff.mp hS) z, by
      rintro ⟨y, rfl⟩
      change (K.toCycles 3 2 ≫ K.homologyπ 2) y = 0
      simp⟩]
  constructor
  · rintro ⟨y, hy⟩
    refine ⟨y, ?_⟩
    simpa only [ModuleCat.comp_apply, hy] using (ConcreteCategory.congr_hom (K.toCycles_i 3 2) y).symm
  · rintro ⟨y, hy⟩
    refine ⟨y, (ModuleCat.mono_iff_injective (K.iCycles 2)).mp inferInstance ?_⟩
    simpa only [ModuleCat.comp_apply, hy] using ConcreteCategory.congr_hom (K.toCycles_i 3 2) y

private theorem mono_homologyMap_two_iff {K L : ChainComplex (ModuleCat.{u} ℤ) ℕ} (φ : K ⟶ L)
    (hφ : Function.Injective (φ.f 1)) :
    Mono (homologyMap φ 2) ↔
      ∀ (x : K.X 2) (y : L.X 3), φ.f 2 x = L.d 3 2 y → ∃ w : K.X 3, K.d 3 2 w = x := by
  rw [ModuleCat.mono_iff_injective, injective_iff_map_eq_zero]
  constructor
  · intro hhom x y hxy
    have hx : K.d 2 1 x = 0 := hφ (by
      have hcomm : L.d 2 1 (φ.f 2 x) = φ.f 1 (K.d 2 1 x) := by
        simpa only [ModuleCat.comp_apply] using ConcreteCategory.congr_hom (φ.comm 2 1) x
      rw [← hcomm, hxy, map_zero]
      change (L.d 3 2 ≫ L.d 2 1) y = 0
      simp)
    obtain ⟨z, rfl⟩ := exists_cycle_of_boundary_eq_zero K x hx
    have hz : L.homologyπ 2 (cyclesMap φ 2 z) = 0 := by
      apply (homologyπ_eq_zero_iff_boundary L _).2
      refine ⟨y, ?_⟩
      simpa only [ModuleCat.comp_apply, hxy] using (ConcreteCategory.congr_hom (cyclesMap_i φ 2) z).symm
    have hh : homologyMap φ 2 (K.homologyπ 2 z) = 0 := by
      simpa only [ModuleCat.comp_apply, hz] using ConcreteCategory.congr_hom (homologyπ_naturality φ 2) z
    exact (homologyπ_eq_zero_iff_boundary K z).1 (hhom _ hh)
  · intro hfill a ha
    obtain ⟨z, rfl⟩ := (ModuleCat.epi_iff_surjective (K.homologyπ 2)).mp inferInstance a
    have hz : L.homologyπ 2 (cyclesMap φ 2 z) = 0 := by
      simpa only [ModuleCat.comp_apply, ha] using (ConcreteCategory.congr_hom (homologyπ_naturality φ 2) z).symm
    obtain ⟨y, hy⟩ := (homologyπ_eq_zero_iff_boundary L _).1 hz
    apply (homologyπ_eq_zero_iff_boundary K z).2
    apply hfill (K.iCycles 2 z) y
    simpa only [ModuleCat.comp_apply, ← hy] using (ConcreteCategory.congr_hom (cyclesMap_i φ 2) z).symm

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

/-- Every smooth real two-chain that bounds in the continuous singular complex bounds
in the smooth singular complex, with precisely the given two-chain as boundary. -/
def SmoothBoundaryFillingTwo (I : ModelWithCorners ℝ E H) (M : Type u)
    [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] : Prop :=
  let C := DifferentialGeometry.Topology.SingularPair.singularChains compactPeriodRealCoefficients (TopCat.of M)
  ∀ (x : (smoothRealSingularChains I M).X 2) (y : C.X 3),
    (smoothRealSingularInclusion I M).f 2 x = C.d 3 2 y →
      ∃ w : (smoothRealSingularChains I M).X 3, (smoothRealSingularChains I M).d 3 2 w = x

/-- The degree-two homology comparison is monic exactly when every continuous filling of
a smooth boundary can be replaced by a smooth chain with that boundary. -/
theorem mono_smoothRealSingularHomologyMap_two_iff :
    Mono (homologyMap (smoothRealSingularInclusion I M) 2) ↔ SmoothBoundaryFillingTwo I M := by
  apply mono_homologyMap_two_iff
  apply (ModuleCat.mono_iff_injective _).mp
  change Mono ((sigmaConst.obj compactPeriodRealCoefficients).map
    ((smoothSingularSubcomplex I M).ι.app (Opposite.op ⦋1⦌)))
  infer_instance

end SmoothPoincare.MasterTwo
