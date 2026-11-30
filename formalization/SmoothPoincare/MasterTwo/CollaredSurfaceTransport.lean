import DifferentialGeometry.Topology.Manifold.BallChart.Defs
import DifferentialGeometry.Topology.Manifold.SmoothEmbeddingDiffeomorph
import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary

/-! # Marked postcomposition and reflected puncture coordinates

Prepared for Edward B. Baker III on 29 November 2026 with OpenAI Codex
assistance (`gpt-6.2-sol`, ultra as configured). The postcomposition theorem
uses prescribed collar formulas. The coordinate calculation gives a map into
the actual ball complement; smooth collar and induced orientation are separate
geometric obligations.
-/

noncomputable section

open Function Manifold Set
open scoped ContDiff Manifold

namespace SmoothPoincare.MasterTwo

section Transport

variable {E F G H J L Surface W W' S B B' : Type*}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]
  [NormedAddCommGroup G] [NormedSpace ℝ G]
  [TopologicalSpace H] [TopologicalSpace J] [TopologicalSpace L]
variable {ISurface : ModelWithCorners ℝ E H} {IW : ModelWithCorners ℝ F J}
  {IB : ModelWithCorners ℝ G L}
variable [TopologicalSpace Surface] [ChartedSpace H Surface]
  [TopologicalSpace W] [ChartedSpace J W]
  [TopologicalSpace W'] [ChartedSpace J W'] [IsManifold IW ∞ W']
  [TopologicalSpace B] [ChartedSpace L B]
  [TopologicalSpace B'] [ChartedSpace L B']

/-- Postcompose the surface with a diffeomorphism that preserves the specified
product collar coordinate. The source and the collar parameter are fixed. -/
theorem collaredSurface_postcomp {δ : Ioi (0 : ℝ)} (f : Surface → W)
    (hf : IsSmoothEmbedding ISurface IW ∞ f)
    (hf_boundary : f ⁻¹' IW.boundary W = ISurface.boundary Surface)
    (D : W ≃ₘ⟮IW, IW⟯ W') (k : S → B) (q : B ≃ₘ⟮IB, IB⟯ B')
    (CSurface : S → Ico 0 (δ : ℝ) → Surface) (CW : B → Ico 0 (δ : ℝ) → W)
    (CW' : B' → Ico 0 (δ : ℝ) → W')
    (hf_collar : ∀ s t, f (CSurface s t) = CW (k s) t)
    (hD_collar : ∀ u t, D (CW u t) = CW' (q u) t) :
    IsSmoothEmbedding ISurface IW ∞ (D ∘ f) ∧
      (D ∘ f) ⁻¹' IW.boundary W' = ISurface.boundary Surface ∧
      ∀ s t, (D ∘ f) (CSurface s t) = CW' ((q ∘ k) s) t := by
  refine ⟨DifferentialGeometry.Topology.Manifold.isSmoothEmbedding_diffeomorph_comp
    ISurface IW f hf D, ?_, ?_⟩
  · rw [preimage_comp, D.preimage_boundary (by simp), hf_boundary]
  · intro s t
    change D (f (CSurface s t)) = CW' (q (k s)) t
    rw [hf_collar, hD_collar]

end Transport

section ReflectedPuncture

open DifferentialGeometry.Topology

local notation "V" => EuclideanSpace ℝ (Fin 4)
local notation "S³" => Metric.sphere (0 : V) 1

/-- Orthogonal reflection in the hyperplane whose first coordinate vanishes. -/
def punctureReflection : V ≃ₗᵢ[ℝ] V :=
  (ℝ ∙ (EuclideanSpace.single (0 : Fin 4) (1 : ℝ)))ᗮ.reflection

theorem punctureReflection_apply (x : V) (i : Fin 4) :
    punctureReflection x i = if i = 0 then -x i else x i := by
  rw [punctureReflection, Submodule.reflection_orthogonal_apply,
    Submodule.reflection_singleton_apply, EuclideanSpace.inner_single_left]
  by_cases hi : i = 0
  · subst i
    simp
    ring
  · simp [hi]

theorem punctureReflection_det : LinearMap.det punctureReflection.toLinearMap = -1 := by
  have he : EuclideanSpace.single (0 : Fin 4) (1 : ℝ) ≠ 0 := by simp
  rw [punctureReflection, Submodule.det_reflection, Submodule.orthogonal_orthogonal,
    finrank_span_singleton he]
  norm_num

/-- Restrict the reflection to the unit sphere. -/
def reflectedPunctureDirection (u : S³) : S³ :=
  ⟨punctureReflection u, by
    rw [mem_sphere_zero_iff_norm, LinearIsometryEquiv.norm_map]
    exact mem_sphere_zero_iff_norm.mp u.property⟩

theorem reflectedPuncture_radius (u : S³) {t : ℝ} (ht : 0 ≤ t) :
    ‖(1 + t) • (reflectedPunctureDirection u : V)‖ = 1 + t := by
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (by positivity),
    mem_sphere_zero_iff_norm.mp (reflectedPunctureDirection u).property, mul_one]

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} (c : BallChart 4 I M)

private theorem reflectedPuncture_in_chart (u : S³) (t : Ico (0 : ℝ) 1) :
    (1 + (t : ℝ)) • (reflectedPunctureDirection u : V) ∈ c.chart.source := by
  apply c.closedBall_subset_source
  rw [mem_closedBall_zero_iff, reflectedPuncture_radius u t.property.1]
  linarith [t.property.2]

/-- The reflected radial parametrization with values in the actual complement
of the open coordinate ball. -/
def reflectedPunctureRadialMap (u : S³) (t : Ico (0 : ℝ) 1) : c.Punctured :=
  ⟨c.chart ((1 + (t : ℝ)) • (reflectedPunctureDirection u : V)), by
    rintro ⟨x, hx, heq⟩
    have h := c.chart.toPartialEquiv.injOn (c.ball_subset_source hx)
      (reflectedPuncture_in_chart c u t) heq
    rw [h, mem_ball_zero_iff, reflectedPuncture_radius u t.property.1] at hx
    linarith [t.property.1]⟩

@[simp] theorem reflectedPunctureRadialMap_val (u : S³) (t : Ico (0 : ℝ) 1) :
    (reflectedPunctureRadialMap c u t : M) = c.chart ((1 + (t : ℝ)) • punctureReflection u) :=
  rfl

theorem continuous_reflectedPunctureRadialMap :
    Continuous (fun p : S³ × Ico (0 : ℝ) 1 ↦ reflectedPunctureRadialMap c p.1 p.2) := by
  apply Continuous.subtype_mk
  have hRadial : Continuous (fun p : S³ × Ico (0 : ℝ) 1 ↦
      (1 + (p.2 : ℝ)) • punctureReflection p.1) :=
    (continuous_const.add (continuous_subtype_val.comp continuous_snd)).smul
      (punctureReflection.continuous.comp (continuous_subtype_val.comp continuous_fst))
  exact c.chart.contMDiffOn_toFun.continuousOn.comp_continuous hRadial
    (fun p ↦ reflectedPuncture_in_chart c p.1 p.2)

@[simp] theorem reflectedPunctureRadialMap_zero (u : S³) :
    reflectedPunctureRadialMap c u ⟨0, by simp⟩ =
      c.boundaryMap (reflectedPunctureDirection u) := by
  apply Subtype.ext
  change c.chart ((1 + (0 : ℝ)) • (reflectedPunctureDirection u : V)) =
    c.chart (reflectedPunctureDirection u)
  rw [add_zero, one_smul]

end ReflectedPuncture

end SmoothPoincare.MasterTwo
