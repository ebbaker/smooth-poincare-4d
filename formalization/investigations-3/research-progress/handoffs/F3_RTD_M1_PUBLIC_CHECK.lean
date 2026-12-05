import SmoothPoincare

/-! Public type, axiom and nonzero-kernel checks for F3-RTD-M1.
Run from formalization with lake env lean on this file. -/

open Filter Topology
open SmoothPoincare.Master3.RealTime

#check TransverseUnit
#print TransverseUnit
#check transverseInf_eq_zero_of_sequence
#check mem_ker_closure_iff_exists_sequence
#check weylShearCoefficient
#print weylShearCoefficient
#check weylShearCoefficient_spec

#print axioms TransverseUnit
#print axioms transverseInf_eq_zero_of_sequence
#print axioms mem_ker_closure_iff_exists_sequence
#print axioms weylShearCoefficient
#print axioms weylShearCoefficient_spec

section
variable {H Y : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y]

#check (transverseInf_eq_zero_of_sequence :
  ∀ (T : H →ₗ.[ℝ] Y) (u : ℕ → TransverseUnit T),
    Tendsto (fun n => ‖T (u n).val‖ ^ 2) atTop (𝓝 0) →
    sInf (Set.range (fun v : TransverseUnit T => ‖T v.val‖ ^ 2)) = 0)

example (T : H →ₗ.[ℝ] Y) (u : T.domain) :
    (u : H) ∈ T.kerᗮ ↔
      ∀ k : T.domain, T k = 0 → inner ℝ (u : H) (k : H) = 0 := by
  rw [Submodule.mem_orthogonal']
  constructor
  · intro h k hk
    exact h k (LinearPMap.coe_mem_ker_iff.mpr hk)
  · intro h x hx
    obtain ⟨k, rfl, hk⟩ := LinearPMap.mem_ker_iff.mp hx
    exact h k hk
end

section
variable {H Y : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y]

#check (mem_ker_closure_iff_exists_sequence :
  ∀ (T : H →ₗ.[ℝ] Y), T.IsClosable → ∀ k : H,
    k ∈ T.closure.ker ↔ ∃ v : ℕ → T.domain,
      Tendsto (fun n => (v n : H)) atTop (𝓝 k) ∧
      Tendsto (fun n => T (v n)) atTop (𝓝 0))
end

example (t : ℝ) :
    weylShearCoefficient t = Real.sqrt (1 - t ^ 2) / (8 * (1 + t) ^ 2) := rfl

example :
    weylShearCoefficient 0 = 1 / 8 ∧
      HasDerivAt weylShearCoefficient (-(1 / 4 : ℝ)) 0 ∧
      0 < weylShearCoefficient (1 / 1000) ∧
      weylShearCoefficient (1 / 1000) < weylShearCoefficient 0 :=
  weylShearCoefficient_spec

namespace RealTimeGapControl

theorem zero_domain :
    (0 : ℝ →ₗ.[ℝ] ℝ).domain = ⊤ :=
  LinearPMap.zero_domain

theorem one_mem_zero_kernel :
    (1 : ℝ) ∈ (0 : ℝ →ₗ.[ℝ] ℝ).ker := by
  simp

theorem zero_transverse_empty :
    IsEmpty (TransverseUnit (0 : ℝ →ₗ.[ℝ] ℝ)) := by
  constructor
  intro u
  have hzero : (u.val : ℝ) = 0 := by
    simpa only [LinearPMap.ker_zero, Submodule.top_orthogonal_eq_bot, Submodule.mem_bot]
      using u.property.2
  simpa [hzero] using u.property.1

abbrev Plane := EuclideanSpace ℝ (Fin 2)

noncomputable def firstCoordinate : Plane →ₗ.[ℝ] ℝ :=
  (EuclideanSpace.projₗ 0).toPMap ⊤

noncomputable def nullVector : Plane := EuclideanSpace.single 1 1

theorem nullVector_norm : ‖nullVector‖ = 1 := by
  simp [nullVector]

theorem nullVector_mem_kernel : nullVector ∈ firstCoordinate.ker := by
  rw [LinearPMap.mem_ker_iff]
  refine ⟨⟨nullVector, Submodule.mem_top⟩, rfl, ?_⟩
  change nullVector (0 : Fin 2) = 0
  simp [nullVector, show (0 : Fin 2) ≠ 1 by decide]

theorem nullVector_inadmissible :
    ¬∃ u : TransverseUnit firstCoordinate, ((u.val : firstCoordinate.domain) : Plane) =
      nullVector := by
  rintro ⟨u, hu⟩
  have horth : nullVector ∈ firstCoordinate.kerᗮ := hu ▸ u.property.2
  have hzero : nullVector = 0 := inner_self_eq_zero.mp
    (Submodule.inner_right_of_mem_orthogonal nullVector_mem_kernel horth)
  simpa [hzero] using nullVector_norm

noncomputable def firstBasis : TransverseUnit firstCoordinate := by
  refine ⟨⟨EuclideanSpace.single 0 1, Submodule.mem_top⟩, ?_, ?_⟩
  · change ‖(EuclideanSpace.single 0 1 : Plane)‖ = 1
    simp
  · change (EuclideanSpace.single 0 1 : Plane) ∈ firstCoordinate.kerᗮ
    rw [Submodule.mem_orthogonal]
    intro k hk
    rw [LinearPMap.mem_ker_iff] at hk
    obtain ⟨y, rfl, hy⟩ := hk
    change (y : Plane) (0 : Fin 2) = 0 at hy
    simp [EuclideanSpace.inner_single_right, hy]

theorem firstBasis_residual_sq :
    ‖firstCoordinate firstBasis.val‖ ^ 2 = (1 : ℝ) := by
  change ‖(EuclideanSpace.single 0 1 : Plane) (0 : Fin 2)‖ ^ 2 = 1
  simp

end RealTimeGapControl
