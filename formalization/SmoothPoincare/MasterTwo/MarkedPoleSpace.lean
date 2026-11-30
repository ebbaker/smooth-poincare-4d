import SmoothPoincare.MasterTwo.GeometricHodgeContract
import DifferentialGeometry.Tensor.Exterior.Basic
import DifferentialGeometry.Geometry.Metric.Distance.Basic

/-! # All smooth closed self-dual forms of quartic growth at the original puncture

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The six increasing components in an orthonormal frame give the exterior-metric norm.
Growth is tested uniformly over such frames using the ambient Riemannian distance.
-/

noncomputable section
open Bundle DifferentialGeometry Filter Topology
open scoped Manifold ContDiff

namespace SmoothPoincare.MasterTwo

/-- The original marked complement with its induced open-submanifold atlas. -/
abbrev poleOpen {M : Type*} [TopologicalSpace M] [T1Space M] (p : M) : TopologicalSpace.Opens M :=
  ⟨{p}ᶜ, isOpen_compl_singleton⟩

/-- The six increasing evaluations in one tangent frame, with the Euclidean two-form norm. -/
def poleFormComponents (e : Fin 4 → PoleModel) :
    PoleTwoForm →ₗ[ℝ] EuclideanSpace ℝ {ij : Fin 4 × Fin 4 // ij.1 < ij.2} where
  toFun α := WithLp.toLp 2 (fun ij => α ![e ij.val.1, e ij.val.2])
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T1Space M]
  [ChartedSpace H M] (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M]

/-- One constant works on a deleted neighborhood for all orthonormal frames there. -/
def HasQuarticPoleGrowth (g : SmoothRiemannianMetric I M) (p : M)
    (α : DifferentialForm I (poleOpen p) 2) : Prop :=
  ∃ C : ℝ, 0 ≤ C ∧ ∀ᶠ x in comap (fun x : poleOpen p => (x : M)) (𝓝 p),
    ∀ (e : Fin 4 → PoleModel),
      (∀ i j, g.inner x.val (e i) (e j) = if i = j then 1 else 0) →
      ‖poleFormComponents e (α x)‖ ≤ C * (((riemannianEDistOf g p x.val).toReal) ^ 4)⁻¹

variable [I.Boundaryless] {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {p : M} {s : PoleFibreScale}

/-- The entire solution subspace. The closedness equation lives on the open puncture. -/
def poleSpace (d : RiemannianHodgeContract I g ν p s) :
    Submodule ℝ (DifferentialForm I (poleOpen p) 2) where
  carrier := {α | DifferentialForm.exteriorDerivative α = 0 ∧
    (∀ x : poleOpen p, (d.scale x.val).formStar (α x) = α x) ∧ HasQuarticPoleGrowth I g p α}
  zero_mem' := by
    refine ⟨(DifferentialForm.exteriorDerivativeLinearMap (IM := I) (M := poleOpen p) 2).map_zero,
      fun x => (d.scale x.val).formStar.map_zero, 0, le_rfl, ?_⟩
    exact Eventually.of_forall fun x e _ => by
      change ‖poleFormComponents e (0 : PoleTwoForm)‖ ≤ 0 * _
      rw [map_zero, norm_zero, zero_mul]
  add_mem' := by
    rintro α β ⟨hα, sα, C, hC, bα⟩ ⟨hβ, sβ, D, hD, bβ⟩
    refine ⟨by rw [DifferentialForm.exteriorDerivative_add, hα, hβ, add_zero],
      fun x => ((d.scale x.val).formStar.map_add _ _).trans (congrArg₂ (· + ·) (sα x) (sβ x)),
      C + D, add_nonneg hC hD, ?_⟩
    filter_upwards [bα, bβ] with x ha hb
    intro e he
    change ‖poleFormComponents e (α x) + poleFormComponents e (β x)‖ ≤ _
    rw [add_mul]
    exact (norm_add_le _ _).trans (add_le_add (ha e he) (hb e he))
  smul_mem' := by
    rintro c α ⟨hα, sα, C, hC, bα⟩
    refine ⟨by rw [DifferentialForm.exteriorDerivative_smul, hα, smul_zero],
      fun x => ((d.scale x.val).formStar.map_smul c _).trans (congrArg (c • ·) (sα x)),
      ‖c‖ * C, mul_nonneg (norm_nonneg _) hC, ?_⟩
    filter_upwards [bα] with x ha
    intro e he
    change ‖c • poleFormComponents e (α x)‖ ≤ _
    rw [norm_smul, mul_assoc]
    exact mul_le_mul_of_nonneg_left (ha e he) (norm_nonneg c)

theorem mem_poleSpace (d : RiemannianHodgeContract I g ν p s)
    (α : DifferentialForm I (poleOpen p) 2) :
    α ∈ poleSpace I d ↔ DifferentialForm.exteriorDerivative α = 0 ∧
      (∀ x : poleOpen p, (d.scale x.val).formStar (α x) = α x) ∧
      HasQuarticPoleGrowth I g p α := Iff.rfl

end SmoothPoincare.MasterTwo
