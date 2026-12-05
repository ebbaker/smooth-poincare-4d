import SmoothPoincare.Master3.RealTime.LocalMetricFrame
import SmoothPoincare.Master3.RealTime.MetricSpinOverlap
import FirstOrderTwistor.GeometricChiralBlock

/-! # Local coordinates on the marked metric spin frames

For Edward B. Baker III with OpenAI Codex, gpt-6.2-astra / ultra,
4 December 2026 (America/New_York). Set 03, F3-RTS-B02, checkout
4181028aab6d with M1. The section is lifted using the actual restricted
projection. Its marked rotation coordinates use the same spin structure.
-/

noncomputable section
set_option autoImplicit false
open DifferentialGeometry DifferentialGeometry.Topology Set Topology TopologicalSpace
open scoped Manifold ContDiff ContinuousMap

namespace SmoothPoincare.Master3.RealTime

open SpinFour
local notation "I₄" => 𝓡 4
local notation "E₄" => EuclideanSpace ℝ (Fin 4)
variable {V : ConnectedClosedOrientedManifold.{0} 4} (s : SpinLift V)
variable (g : SmoothRiemannianMetric I₄ V.Carrier)

/-- The original manifold point of a marked metric frame. -/
def metricSpinBase : C(metricSpinFrames s g, V.Carrier) :=
  PositiveFrame.projection.comp ⟨fun u => s.projection u.val,
    s.covering.continuous.comp continuous_subtype_val⟩

theorem metricSpinBase_rotate (u : metricSpinFrames s g) (p : SpinPair) :
    metricSpinBase s g (metricSpinRotate s g u p) = metricSpinBase s g u :=
  (congrArg PositiveFrame.point (metricSpinRotate_projection s g u p)).trans (Cap.changeFrame_point _ _)

/-- A continuous marked section whose projected tangent columns are smooth. -/
structure MarkedMetricSection (U : Opens V.Carrier) where
  lift : C(U, metricSpinFrames s g)
  base_lift : ∀ x, metricSpinBase s g (lift x) = x.val
  columns : ∀ i : Fin 4, ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ,E₄)) ∞
    (fun x : U => (s.projection (lift x).val).columns i)

/-- A chart section through an independently specified sheet of any metric frame. -/
theorem exists_markedMetricSection_through (u : metricSpinFrames s g) :
    ∃ (W : Opens V.Carrier) (hx : metricSpinBase s g u ∈ W) (τ : MarkedMetricSection s g W),
      τ.lift ⟨metricSpinBase s g u, hx⟩ = u := by
  let π := metricSpinFrameProjection s g
  let x := metricSpinBase s g u
  obtain ⟨U,hxU,σ,hσ,hbase,hcols⟩ := exists_smoothLocalMetricFrame g (π u)
  change σ ⟨x,hxU⟩ = π u at hσ
  have hcont : Continuous σ := continuous_induced_rng.mpr (continuous_induced_rng.mpr
    (continuous_pi fun i => (hcols i).continuous))
  let h := (metricSpinFrameProjection_covering s g).isLocalHomeomorph
  let e := h.localInverseAt u
  let D := σ ⁻¹' e.source
  let W : Opens V.Carrier := ⟨Subtype.val '' D,
    U.isOpen.isOpenEmbedding_subtypeVal.isOpenMap _ (e.open_source.preimage hcont)⟩
  have hWU : W ≤ U := fun z ⟨y,_,hy⟩ => hy ▸ y.property
  let j : W → U := Set.inclusion hWU
  have hj : ContMDiff I₄ I₄ ∞ j := contMDiff_inclusion hWU
  have hD (w : W) : σ (j w) ∈ e.source := by
    obtain ⟨y,hy,hyw⟩ := w.property
    exact (show y = j w from Subtype.ext hyw) ▸ hy
  have hx : x ∈ W := by
    refine ⟨⟨x,hxU⟩, ?_, rfl⟩
    change σ ⟨x,hxU⟩ ∈ e.source
    rw [hσ]
    exact h.apply_self_mem_localInverseAt_source
  let τ : C(W, metricSpinFrames s g) :=
    ⟨fun w => e (σ (j w)), e.continuousOn.comp_continuous (hcont.comp hj.continuous) hD⟩
  have hπ (w : W) : π (τ w) = σ (j w) := h.apply_localInverseAt_of_mem (hD w)
  refine ⟨W,hx,⟨τ,fun w => (congrArg (fun a => (a : orthonormalPositiveFrames g).val.point)
      (hπ w)).trans (hbase (j w)),fun i => ?_⟩,?_⟩
  · exact ((hcols i).comp hj).congr fun w =>
      congrArg (fun a => (a : orthonormalPositiveFrames g).val.columns i) (hπ w)
  · change e (σ ⟨x,hxU⟩) = u
    rw [hσ]
    exact h.localInverseAt_apply_self

/-- These chart domains cover every point of the original carrier. -/
theorem exists_markedMetricSection (x : V.Carrier) :
    ∃ (U : Opens V.Carrier), x ∈ U ∧ Nonempty (MarkedMetricSection s g U) := by
  let a := FirstOrderTwistor.orientedOrthonormalFrameAt g V.orientation x
  let b : orthonormalPositiveFrames g := ⟨⟨x,a.basis,a.oriented⟩,a.orthonormal⟩
  obtain ⟨u,-⟩ := Nat.card_eq_two_iff.mp (metricSpinFrameProjection_twoSheets s g b)
  obtain ⟨U,hx,τ,-⟩ := exists_markedMetricSection_through s g u.val
  have he : metricSpinBase s g u.val = x :=
    congrArg (fun f : orthonormalPositiveFrames g => f.val.point) (show _ = b from u.property)
  exact ⟨U,he ▸ hx,⟨τ⟩⟩

variable {s g} {U : Opens V.Carrier}

/-- Relative to a marked section the preimage of its domain has product coordinates. -/
def MarkedMetricSection.chart (a : MarkedMetricSection s g U) :
    ((metricSpinBase s g) ⁻¹' (U : Set V.Carrier)) ≃ₜ U × SpinPair := by
  let Q := (metricSpinBase s g) ⁻¹' (U : Set V.Carrier)
  let base : C(Q,U) := ⟨fun u => ⟨metricSpinBase s g u.val,u.property⟩,
    ((metricSpinBase s g).continuous.comp continuous_subtype_val).subtype_mk _⟩
  let here := ContinuousMap.subtypeVal Q
  have h (u : Q) : (s.projection (here u).val).point =
      (s.projection ((a.lift.comp base) u).val).point := (a.base_lift (base u)).symm
  let k := markedSpinTransition s g (a.lift.comp base) here h
  let back (z : U × SpinPair) : Q := ⟨metricSpinRotate s g (a.lift z.1) z.2, by
    change metricSpinBase s g _ ∈ U
    rw [metricSpinBase_rotate, a.base_lift]
    exact z.1.property⟩
  have hb (z : U × SpinPair) : base (back z) = z.1 :=
    Subtype.ext ((metricSpinBase_rotate s g _ _).trans (a.base_lift z.1))
  exact {
    toFun u := (base u, k u)
    invFun := back
    continuous_toFun := base.continuous.prodMk k.continuous
    continuous_invFun := ((continuous_metricSpinRotate s g).comp
      ((a.lift.continuous.comp continuous_fst).prodMk continuous_snd)).subtype_mk _
    left_inv u := Subtype.ext (markedSpinTransition_spec s g (a.lift.comp base) here h u)
    right_inv z := Prod.ext (hb z) (by
      apply metricSpinRotate_injective s g (a.lift z.1)
      have hh := markedSpinTransition_spec s g (a.lift.comp base) here h (back z)
      change metricSpinRotate s g (a.lift (base (back z))) (k (back z)) =
        metricSpinRotate s g (a.lift z.1) z.2 at hh
      rw [hb] at hh
      exact hh) }

theorem MarkedMetricSection.chart_symm_val (a : MarkedMetricSection s g U) (x : U) (p : SpinPair) :
    (a.chart.symm (x,p)).val = metricSpinRotate s g (a.lift x) p := rfl

end SmoothPoincare.Master3.RealTime
