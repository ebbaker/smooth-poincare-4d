import SmoothPoincare.MasterTwo.ReflectedBoundaryOrientation
import DifferentialGeometry.Topology.Manifold.ClosedBall
import DifferentialGeometry.Topology.Manifold.LocalDiffeomorph.Open
import DifferentialGeometry.Topology.Manifold.ModelRestriction
import DifferentialGeometry.Topology.Manifold.SmoothEmbeddingFromOpen
import DifferentialGeometry.Topology.Manifold.SmoothEmbeddingLocalDiffeomorph
import DifferentialGeometry.Topology.Manifold.SmoothEmbeddingOpenTarget
import Mathlib.Topology.Maps.Proper.Basic

/-! # Marked shell transport

Prepared for Edward B. Baker III on 29 November 2026 with OpenAI Codex
assistance. The frozen route specifies `gpt-6.2-sol`, ultra. Exact serving
settings were unavailable.
-/

noncomputable section

open Function Manifold Metric Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

open DifferentialGeometry DifferentialGeometry.Topology
open DifferentialGeometry.Topology.Manifold
open DifferentialGeometry.Integral.DivergenceTheorem.WithBoundary

local notation "V" => EuclideanSpace ℝ (Fin 4)
local notation "V₃" => EuclideanSpace ℝ (Fin 3)
local notation "S³" => Metric.sphere (0 : V) 1
local notation "Strip" => S³ × Ico (0 : ℝ) 1
local notation "Istrip" => ModelWithCorners.prod (𝓡 3) (𝓡∂ 1)

local instance : Fact (Module.finrank ℝ V = 3 + 1) := ⟨by simp⟩
local instance : ChartedSpace (EuclideanHalfSpace 1) (Ico (0 : ℝ) 1) :=
  halfClosedIntervalChartedSpace zero_lt_one
local instance : IsManifold (𝓡∂ 1) ∞ (Ico (0 : ℝ) 1) :=
  halfClosedInterval_isManifold zero_lt_one

private def normalFirstModelLinear : (V₃ × EuclideanSpace ℝ (Fin 1)) ≃L[ℝ] V :=
  ((ContinuousLinearEquiv.refl ℝ V₃).prodCongr
    (PiLp.equivOfUnique 2 ℝ (fun _ : Fin 1 ↦ ℝ))).trans (normalFirstEquiv 3)

private theorem normalFirstModelLinear_zero (v : V₃ × EuclideanSpace ℝ (Fin 1)) :
    normalFirstModelLinear v 0 = v.2 0 := rfl

private theorem exists_normalFirstModelDiffeomorph :
    ∃ B : (ModelProd V₃ (EuclideanHalfSpace 1)) ≃ₘ⟮Istrip, 𝓡∂ 4⟯ EuclideanHalfSpace 4,
      ∀ y, (𝓡∂ 4) (B y) = normalFirstModelLinear (Istrip y) := by
  let e := normalFirstModelLinear.toHomeomorph.toOpenPartialHomeomorph
  have hside : e.IsImage (range Istrip) (range (𝓡∂ 4)) := by
    intro v hv
    change normalFirstModelLinear v ∈ range (𝓡∂ 4) ↔ v ∈ range Istrip
    rw [range_modelWithCornersEuclideanHalfSpace, ModelWithCorners.range_prod]
    simp [range_modelWithCornersEuclideanHalfSpace, normalFirstModelLinear_zero]
  obtain ⟨d, hs, ht, hd, hdi, hval, _⟩ :=
    exists_modelRestriction Istrip (𝓡∂ 4) e normalFirstModelLinear.contDiff.contDiffOn
      normalFirstModelLinear.symm.contDiff.contDiffOn hside
  have hsu : d.source = univ := hs
  have htu : d.target = univ := ht
  refine ⟨⟨⟨d, d.symm, fun x ↦ d.left_inv (hsu ▸ mem_univ x),
    fun y ↦ d.right_inv (htu ▸ mem_univ y)⟩, ?_, ?_⟩, ?_⟩
  · rw [hsu] at hd
    exact contMDiffOn_univ.mp hd
  · rw [htu] at hdi
    exact contMDiffOn_univ.mp hdi
  · exact fun y ↦ hval y (hsu ▸ mem_univ y)

section Complement

variable {M : Type*} [TopologicalSpace M] [ChartedSpace V M]
  [T2Space M] [IsManifold (𝓡 4) ∞ M] (c : BallChart 4 (𝓡 4) M)

local instance : ChartedSpace (EuclideanHalfSpace 4) c.Punctured :=
  (reflectedPunctureAtlas c).toChartedSpace
local instance : IsManifold (𝓡∂ 4) ∞ c.Punctured :=
  (reflectedPunctureAtlas c).isManifold
local instance : ChartedSpace (EuclideanHalfSpace 4) ↥((c.chart '' ball (0 : V) 1)ᶜ) :=
  (reflectedPunctureAtlas c).toChartedSpace
local instance : IsManifold (𝓡∂ 4) ∞ ↥((c.chart '' ball (0 : V) 1)ᶜ) :=
  (reflectedPunctureAtlas c).isManifold

private theorem reflectedStrip_boundary (p : Strip) :
    (𝓡∂ 4).IsBoundaryPoint (reflectedPunctureRadialMap c p.1 p.2) ↔ p.2.val = 0 := by
  change (reflectedPunctureRadialMap c p.1 p.2) ∈ (𝓡∂ 4).boundary c.Punctured ↔ _
  let D := reflectedPunctureRadialDiffeomorph c
  change (D p).val ∈ (𝓡∂ 4).boundary c.Punctured ↔ _
  change D p ∈ (Subtype.val : reflectedPunctureCollarImage c → c.Punctured) ⁻¹'
    (𝓡∂ 4).boundary c.Punctured ↔ _
  rw [← ModelWithCorners.boundary_open]
  change p ∈ D ⁻¹' (𝓡∂ 4).boundary (reflectedPunctureCollarImage c) ↔ _
  rw [D.preimage_boundary (by simp), ModelWithCorners.boundary_of_boundaryless_left,
    halfClosedInterval_boundary_eq zero_lt_one]
  change (p.1 ∈ (univ : Set S³) ∧ p.2.val = 0) ↔ _
  simp

variable {E H Surface K : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace Surface] [ChartedSpace H Surface]
  {ISurface : ModelWithCorners ℝ E H}
  {δ : Ioi (0 : ℝ)}

/-- Transport a supplied embedded surface from the product coordinates of a
straightened shell. The target is the actual complement in the reviewed atlas.
The same marked knot and source collar parameter enter the target radial map. -/
theorem markedShellSurface_transport (f : Surface → Strip)
    (hf : IsSmoothEmbedding ISurface Istrip ∞ f)
    (hf_boundary : {x | (f x).2.val = 0} = ISurface.boundary Surface)
    (hδ : (δ : ℝ) ≤ 1) (k : K → S³) (CSurface : K → Ico 0 (δ : ℝ) → Surface)
    (hf_collar : ∀ s t, f (CSurface s t) = (k s, ⟨t.val, t.property.1, t.property.2.trans_le hδ⟩)) :
    let F := fun x ↦ reflectedPunctureRadialMap c (f x).1 (f x).2
    IsSmoothEmbedding ISurface (𝓡∂ 4) ∞ F ∧
      F ⁻¹' (𝓡∂ 4).boundary c.Punctured = ISurface.boundary Surface ∧
      ∀ s t, F (CSurface s t) = reflectedPunctureRadialMap c (k s)
        ⟨t.val, t.property.1, t.property.2.trans_le hδ⟩ := by
  dsimp only
  refine ⟨?_, ?_, ?_⟩
  · let D := reflectedPunctureRadialDiffeomorph c
    let i : reflectedPunctureCollarImage c → c.Punctured := Subtype.val
    have hi : _root_.Topology.IsOpenEmbedding i :=
      (reflectedPunctureCollarImage c).isOpen.isOpenEmbedding_subtypeVal
    have hlocal := isLocalDiffeomorph_comp
      (isLocalDiffeomorph_subtype_val (I := 𝓡∂ 4) (reflectedPunctureCollarImage c))
      D.isLocalDiffeomorph
    obtain ⟨B, hB⟩ := exists_normalFirstModelDiffeomorph
    exact isSmoothEmbedding_openLocalDiffeomorph_comp ISurface Istrip (𝓡∂ 4)
      f hf (i ∘ D) (hi.comp D.toHomeomorph.isOpenEmbedding) hlocal B normalFirstModelLinear hB
  · rw [← hf_boundary]
    ext x
    exact reflectedStrip_boundary c (f x)
  · intro s t
    rw [hf_collar s t]

omit [TopologicalSpace Surface] in
/-- At the collar endpoint the transported surface takes the prescribed knot
through the intrinsic reflected boundary marking. -/
theorem markedShellSurface_boundary_value (f : Surface → Strip)
    (k : K → S³) (b : K → Surface)
    (hf : ∀ s, f (b s) = (k s, ⟨0, by simp⟩)) (s : K) :
    reflectedPunctureRadialMap c (f (b s)).1 (f (b s)).2 =
      (reflectedPunctureBoundaryDiffeomorph c (k s)).val := by
  rw [hf, reflectedPunctureBoundaryDiffeomorph_val]

end Complement

section EuclideanShell

local notation "B⁴" => ClosedCell 4

local instance : ChartedSpace (EuclideanHalfSpace 4) B⁴ :=
  Handle.closedCellChartedSpaceSucc 3
local instance : IsManifold (𝓡∂ 4) ∞ B⁴ :=
  Handle.closedCellIsManifold 3
local instance : ChartedSpace (EuclideanHalfSpace (3 + 1))
    {x : EuclideanSpace ℝ (Fin (3 + 1)) // ‖x‖ ≤ 1} :=
  Handle.closedCellChartedSpaceSucc 3

/-- The part of the standard closed ball outside the centered closed ball of
radius `r`, with its induced smooth structure as an open subset. -/
def standardBallRadialShell (r : ℝ) : TopologicalSpace.Opens B⁴ :=
  ⟨{x | r < ‖x.val‖}, isOpen_lt continuous_const continuous_subtype_val.norm⟩

/-- The same shell in product coordinates, with inward distance measured
from the outer sphere. -/
def standardBallShellParameters (r : ℝ) : TopologicalSpace.Opens Strip :=
  ⟨{p | p.2.val < 1 - r},
    isOpen_lt (continuous_subtype_val.comp continuous_snd) continuous_const⟩

private def shellSphereAnchor : S³ :=
  ⟨EuclideanSpace.single 0 1, by simp⟩

private theorem norm_one_sub_smul (p : Strip) :
    ‖(1 - p.2.val) • p.1.val‖ = 1 - p.2.val := by
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos (sub_pos.mpr p.2.property.2),
    norm_eq_of_mem_sphere, mul_one]

private def shellPolar (r : ℝ) (p : standardBallShellParameters r) : standardBallRadialShell r :=
  ⟨⟨(1 - p.val.2.val) • p.val.1.val, by
    rw [norm_one_sub_smul]
    linarith [p.val.2.property.1]⟩, by
    change r < ‖(1 - p.val.2.val) • p.val.1.val‖
    rw [norm_one_sub_smul]
    have hp : p.val.2.val < 1 - r := p.property
    linarith⟩

private theorem shell_ne_center {r : ℝ} (hr : 0 ≤ r) (x : standardBallRadialShell r) :
    x.val.val ≠ 0 :=
  norm_pos_iff.mp (hr.trans_lt x.property)

private def shellPolarInverse (r : ℝ) (hr : 0 ≤ r) (x : standardBallRadialShell r) :
    standardBallShellParameters r :=
  ⟨(sphereDirection shellSphereAnchor x.val.val,
    ⟨1 - ‖x.val.val‖, sub_nonneg.mpr x.val.property, by
      linarith [norm_pos_iff.mpr (shell_ne_center hr x)]⟩), by
    change 1 - ‖x.val.val‖ < 1 - r
    exact sub_lt_sub_left x.property 1⟩

/-- Polar coordinates on the actual Euclidean shell in the pinned closed-ball
and product atlases. For nonnegative `r`, the inverse uses the unreflected
unit direction and inward distance `1 - ‖x‖`. -/
def standardBallShellPolarDiffeomorph (r : ℝ) (hr : 0 ≤ r) :
    standardBallShellParameters r ≃ₘ⟮Istrip, 𝓡∂ 4⟯ standardBallRadialShell r := by
  refine ⟨⟨shellPolar r, shellPolarInverse r hr, ?_, ?_⟩, ?_, ?_⟩
  · intro p
    apply Subtype.ext
    apply Prod.ext
    · exact sphereDirection_pos_smul shellSphereAnchor p.val.1 (sub_pos.mpr p.val.2.property.2)
    · apply Subtype.ext
      change 1 - ‖(1 - p.val.2.val) • p.val.1.val‖ = p.val.2.val
      rw [norm_one_sub_smul]
      ring
  · intro x
    apply Subtype.ext
    apply Subtype.ext
    change (1 - (1 - ‖x.val.val‖)) • (sphereDirection shellSphereAnchor x.val.val : V) = x.val.val
    rw [sub_sub_cancel]
    exact norm_smul_sphereDirection shellSphereAnchor (shell_ne_center hr x)
  · change ContMDiff Istrip (𝓡∂ 4) ∞ (shellPolar r)
    apply (ContMDiff.subtypeVal_comp_iff _ _).mp
    apply (ContMDiff.iff_comp_isImmersion (isSmoothEmbedding_closedCell_inclusion 3).isImmersion).mpr
    have ht : ContMDiff Istrip 𝓘(ℝ) ∞ (fun p : standardBallShellParameters r ↦ p.val.2.val) :=
      (isSmoothEmbedding_halfClosedInterval_inclusion zero_lt_one).contMDiff.comp
        (contMDiff_snd.comp contMDiff_subtype_val)
    have hu : ContMDiff Istrip (𝓡 4) ∞ (fun p : standardBallShellParameters r ↦ p.val.1.val) :=
      contMDiff_coe_sphere.comp (contMDiff_fst.comp contMDiff_subtype_val)
    have h : ContMDiff Istrip (𝓡 4) ∞
        (fun p : standardBallShellParameters r ↦ (1 - p.val.2.val) • p.val.1.val) :=
      (contMDiff_const.sub ht).smul hu
    exact ⟨h.continuous.subtype_mk _, h⟩
  · change ContMDiff (𝓡∂ 4) Istrip ∞ (shellPolarInverse r hr)
    apply (ContMDiff.subtypeVal_comp_iff _ _).mp
    have hx : ContMDiff (𝓡∂ 4) (𝓡 4) ∞ (fun x : standardBallRadialShell r ↦ x.val.val) :=
      (isSmoothEmbedding_closedCell_inclusion 3).contMDiff.comp contMDiff_subtype_val
    apply ContMDiff.prodMk
    · intro x
      exact ((contMDiffOn_sphereDirection (n := 3) shellSphereAnchor).contMDiffAt
        (isOpen_compl_singleton.mem_nhds (shell_ne_center hr x))).comp x (hx x)
    · apply contMDiff_halfClosedInterval_of_val (𝓡∂ 4) zero_lt_one
      refine contMDiff_const.sub fun x ↦ ?_
      exact (contDiffAt_norm ℝ (shell_ne_center hr x)).contMDiffAt.comp x (hx x)

@[simp] theorem standardBallShellPolarDiffeomorph_val (r : ℝ) (hr : 0 ≤ r)
    (p : standardBallShellParameters r) :
    ((standardBallShellPolarDiffeomorph r hr p).val : V) =
      (1 - p.val.2.val) • p.val.1.val := rfl

@[simp] theorem standardBallShellPolarDiffeomorph_symm_parameter (r : ℝ) (hr : 0 ≤ r)
    (x : standardBallRadialShell r) :
    ((standardBallShellPolarDiffeomorph r hr).symm x).val.2.val = 1 - ‖x.val.val‖ := rfl

theorem standardBallShellPolarDiffeomorph_symm_direction (r : ℝ) (hr : 0 ≤ r)
    (x : standardBallRadialShell r) :
    (((standardBallShellPolarDiffeomorph r hr).symm x).val.1 : V) =
      ‖x.val.val‖⁻¹ • x.val.val :=
  coe_sphereDirection shellSphereAnchor (shell_ne_center hr x)

variable {M : Type*} [TopologicalSpace M] [ChartedSpace V M]
  [T2Space M] [IsManifold (𝓡 4) ∞ M] (c : BallChart 4 (𝓡 4) M)

local instance : ChartedSpace (EuclideanHalfSpace 4) c.Punctured :=
  (reflectedPunctureAtlas c).toChartedSpace
local instance : ChartedSpace (EuclideanHalfSpace 4) ↥((c.chart '' ball (0 : V) 1)ᶜ) :=
  (reflectedPunctureAtlas c).toChartedSpace

variable {E H Surface K : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace Surface] [ChartedSpace H Surface]
  {ISurface : ModelWithCorners ℝ E H} {δ : Ioi (0 : ℝ)}

/-- A surface already disjoint from a centered closed inner ball in the
standard ball transfers to the marked puncture. The source, knot, and inward
collar parameter are identical, and the ambient formula applies one reflection. -/
theorem standardBallSurface_transport_of_radialClearance (r : ℝ) (hr : 0 ≤ r)
    (f : Surface → B⁴) (hf : IsSmoothEmbedding ISurface (𝓡∂ 4) ∞ f)
    (hf_boundary : f ⁻¹' (𝓡∂ 4).boundary B⁴ = ISurface.boundary Surface)
    (hclear : ∀ x, r < ‖(f x).val‖)
    (hδ : (δ : ℝ) ≤ 1) (k : K → S³) (CSurface : K → Ico 0 (δ : ℝ) → Surface)
    (hf_collar : ∀ s t, (f (CSurface s t)).val = (1 - t.val) • (k s).val) :
    ∃ F : Surface → c.Punctured,
      IsSmoothEmbedding ISurface (𝓡∂ 4) ∞ F ∧
      F ⁻¹' (𝓡∂ 4).boundary c.Punctured = ISurface.boundary Surface ∧
      (∀ s t, F (CSurface s t) = reflectedPunctureRadialMap c (k s)
        ⟨t.val, t.property.1, t.property.2.trans_le hδ⟩) ∧
      (∀ s, F (CSurface s ⟨0, le_rfl, δ.property⟩) =
        (reflectedPunctureBoundaryDiffeomorph c (k s)).val) ∧
      (CompactSpace Surface → IsProperMap F) ∧
      ∀ x, (F x : M) = c.chart
        ((1 + (1 - ‖(f x).val‖)) • punctureReflection (‖(f x).val‖⁻¹ • (f x).val)) := by
  let fShell : Surface → standardBallRadialShell r := fun x ↦ ⟨f x, hclear x⟩
  have hfShell : IsSmoothEmbedding ISurface (𝓡∂ 4) ∞ fShell :=
    isSmoothEmbedding_intoOpen ISurface (𝓡∂ 4) (standardBallRadialShell r) fShell hf
  let D := standardBallShellPolarDiffeomorph r hr
  let gShell := D.symm ∘ fShell
  let g : Surface → Strip := Subtype.val ∘ gShell
  have hgShell : IsSmoothEmbedding ISurface Istrip ∞ gShell := by
    obtain ⟨B, hB⟩ := exists_normalFirstModelDiffeomorph
    have hB' (y : EuclideanHalfSpace 4) :
        Istrip (B.symm y) = normalFirstModelLinear.symm ((𝓡∂ 4) y) := by
      apply normalFirstModelLinear.injective
      rw [← hB, B.apply_symm_apply, normalFirstModelLinear.apply_symm_apply]
    exact isSmoothEmbedding_openLocalDiffeomorph_comp ISurface (𝓡∂ 4) Istrip fShell hfShell
      D.symm D.symm.toHomeomorph.isOpenEmbedding D.symm.isLocalDiffeomorph
      B.symm normalFirstModelLinear.symm hB'
  have hg : IsSmoothEmbedding ISurface Istrip ∞ g :=
    isSmoothEmbedding_fromOpen ISurface Istrip (standardBallShellParameters r) gShell hgShell
  have hg_boundary : {x | (g x).2.val = 0} = ISurface.boundary Surface := by
    rw [← hf_boundary, closedCell_boundary_eq_sphere 3]
    ext x
    change 1 - ‖(f x).val‖ = 0 ↔ ‖(f x).val‖ = 1
    constructor <;> intro h <;> linarith
  have hg_collar (s : K) (t : Ico 0 (δ : ℝ)) :
      g (CSurface s t) = (k s, ⟨t.val, t.property.1, t.property.2.trans_le hδ⟩) := by
    let p : Strip := (k s, ⟨t.val, t.property.1, t.property.2.trans_le hδ⟩)
    have hp : (f (CSurface s t)).val = (1 - p.2.val) • p.1.val := hf_collar s t
    have ht : 0 < 1 - p.2.val := sub_pos.mpr p.2.property.2
    apply Prod.ext
    · change sphereDirection shellSphereAnchor (f (CSurface s t)).val = k s
      rw [hp]
      exact sphereDirection_pos_smul shellSphereAnchor (k s) ht
    · apply Subtype.ext
      change 1 - ‖(f (CSurface s t)).val‖ = t.val
      rw [hp, norm_one_sub_smul]
      change 1 - (1 - t.val) = t.val
      ring
  obtain ⟨hF, hF_boundary, hF_collar⟩ :=
    markedShellSurface_transport c g hg hg_boundary hδ k CSurface hg_collar
  let F := fun x ↦ reflectedPunctureRadialMap c (g x).1 (g x).2
  refine ⟨F, hF, hF_boundary, hF_collar, ?_, ?_, ?_⟩
  · intro s
    exact (hF_collar s ⟨0, le_rfl, δ.property⟩).trans
      (reflectedPunctureBoundaryDiffeomorph_val c (k s)).symm
  · intro hCompact
    let := hCompact
    exact hF.contMDiff.continuous.isProperMap
  · intro x
    rw [show (F x : M) = c.chart ((1 + (g x).2.val) • punctureReflection (g x).1) from rfl]
    rw [show (g x).2.val = 1 - ‖(f x).val‖ from rfl,
      show ((g x).1 : V) = ‖(f x).val‖⁻¹ • (f x).val from
        standardBallShellPolarDiffeomorph_symm_direction r hr (fShell x)]

end EuclideanShell

end SmoothPoincare.MasterTwo
