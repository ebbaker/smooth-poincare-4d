import SmoothPoincare.MasterTwo.MarkedShellTransport
import DifferentialGeometry.Topology.Diffeomorph.Perturbation
import DifferentialGeometry.Topology.Manifold.ClosedBall.Diffeomorph
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Topology.MetricSpace.HausdorffDimension

/-! # Collar-relative straightening in the standard ball

Prepared for Edward B. Baker III on 29 November 2026 with OpenAI Codex
assistance. Exact serving model and effort were unavailable.
-/

noncomputable section

open Function Manifold Metric Set
open scoped ContDiff ENNReal Manifold NNReal Topology

namespace SmoothPoincare.MasterTwo

open DifferentialGeometry DifferentialGeometry.Topology
open DifferentialGeometry.Topology.Manifold

local notation "V" => EuclideanSpace ℝ (Fin 4)
local notation "B⁴" => ClosedCell 4
local notation "S³" => Metric.sphere (0 : V) 1

local instance : ChartedSpace (EuclideanHalfSpace 4) B⁴ :=
  Handle.closedCellChartedSpaceSucc 3
local instance : IsManifold (𝓡∂ 4) ∞ B⁴ :=
  Handle.closedCellIsManifold 3
local instance : ChartedSpace (EuclideanHalfSpace (3 + 1))
    {x : EuclideanSpace ℝ (Fin (3 + 1)) // ‖x‖ ≤ 1} :=
  Handle.closedCellChartedSpaceSucc 3

section MissingPoint

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  [CompactSpace M] {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

/-- In finitely many extended charts, a smooth map from a compact modeled
manifold has image of Hausdorff dimension at most the dimension of its model.
This applies to charts meeting the manifold boundary as well. -/
theorem dimH_range_contMDiff_euclidean (f : M → V) (hf : ContMDiff I (𝓡 4) ∞ f) :
    dimH (range f) ≤ Module.finrank ℝ E := by
  classical
  let U : M → Set M := fun x ↦ (extChartAt I x).source
  let A : M → Set V := fun x ↦ (f ∘ (extChartAt I x).symm) '' (extChartAt I x).target
  obtain ⟨indices, cover⟩ := isCompact_univ.elim_finite_subcover U
    (fun x ↦ isOpen_extChartAt_source (I := I) x) (fun x _ ↦ mem_iUnion.2 ⟨x, mem_extChartAt_source x⟩)
  have hchart (x : M) : dimH (A x) ≤ Module.finrank ℝ E := by
    have hf' : ContDiffOn ℝ ∞ (f ∘ (extChartAt I x).symm) (extChartAt I x).target := by
      simpa only [extChartAt_self_eq, modelWithCornersSelf_coe, id_comp, extChartAt_source,
        chartAt_self_eq, OpenPartialHomeomorph.refl_source, preimage_univ, inter_univ] using
        (contMDiff_iff.mp hf).2 x 0
    calc
      dimH (A x) ≤ dimH ((extChartAt I x).target) :=
        (hf'.differentiableOn (by simp)).dimH_image_le
      _ ≤ dimH (univ : Set E) := dimH_mono (subset_univ _)
      _ = Module.finrank ℝ E := Real.dimH_univ_eq_finrank E
  have hrange : range f ⊆ ⋃ x ∈ (indices : Set M), A x := by
    rintro y ⟨p, rfl⟩
    obtain ⟨x, hx⟩ := mem_iUnion.1 (cover (mem_univ p))
    obtain ⟨hi, hp⟩ := mem_iUnion.1 hx
    exact mem_iUnion_of_mem x (mem_iUnion_of_mem hi
      ⟨extChartAt I x p, (extChartAt I x).map_source hp,
        congrArg f ((extChartAt I x).left_inv hp)⟩)
  refine (dimH_mono hrange).trans ?_
  rw [dimH_bUnion indices.finite_toSet.countable]
  exact iSup₂_le fun x _ ↦ hchart x

/-- Every open ball about the center contains a missed point for a smooth
map of lower model dimension into the actual standard closed four-ball. -/
theorem standardBall_exists_missed_point (f : M → B⁴) (hf : ContMDiff I (𝓡∂ 4) ∞ f)
    (hdim : Module.finrank ℝ E < 4) {ε : ℝ} (hε : 0 < ε) :
    ∃ a : V, ‖a‖ < ε ∧ a ∉ range (fun x ↦ (f x).val) := by
  have hval : ContMDiff I (𝓡 4) ∞ (fun x ↦ (f x).val) :=
    (isSmoothEmbedding_closedCell_inclusion 3).contMDiff.comp hf
  have hdense : Dense (range (fun x ↦ (f x).val))ᶜ := by
    apply dense_compl_of_dimH_lt_finrank
    refine (dimH_range_contMDiff_euclidean _ hval).trans_lt ?_
    simpa using (show (Module.finrank ℝ E : ℝ≥0∞) < (4 : ℝ≥0∞) by exact_mod_cast hdim)
  obtain ⟨a, hmiss, ha⟩ := hdense.exists_mem_open isOpen_ball
    (show (ball (0 : V) ε).Nonempty from ⟨0, mem_ball_self hε⟩)
  exact ⟨a, by simpa using ha, hmiss⟩

end MissingPoint

/-- Inside every prescribed positive radius, sufficiently small points can
be moved to zero by a smooth bump translation of Euclidean four-space.
The ambient diffeomorphism fixes every point at or beyond that radius. -/
theorem exists_centeringDiffeomorph {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ ε > 0, ε < ρ ∧ ∀ a : V, ‖a‖ < ε →
      ∃ D : V ≃ₘ⟮𝓡 4, 𝓡 4⟯ V, D a = 0 ∧
        (∀ z : V, ρ ≤ ‖z‖ → D z = z) ∧ tsupport (fun z ↦ D z - z) ⊆ ball (0 : V) ρ := by
  let b : ContDiffBump (0 : V) := ⟨ρ / 4, ρ / 2, by positivity, by linarith⟩
  have hb : ContDiff ℝ ∞ b := b.contDiff
  obtain ⟨C, hC⟩ := ContDiff.lipschitzWith_of_hasCompactSupport b.hasCompactSupport hb (by simp)
  let ε := min (ρ / 4) (1 / ((C : ℝ) + 1))
  refine ⟨ε, lt_min (by positivity) (by positivity), (min_le_left _ _).trans_lt (by linarith), ?_⟩
  intro a ha
  have hone : b a = 1 := b.one_of_mem_closedBall (by
    rw [Metric.mem_closedBall, dist_zero_right]
    exact (ha.trans_le (min_le_left _ _)).le)
  have hsmall : ‖a‖₊ * C < 1 := by
    have hvalue := ha.trans_le (min_le_right (ρ / 4) (1 / ((C : ℝ) + 1)))
    have hden : 0 < (C : ℝ) + 1 := by positivity
    have hmul := (lt_div_iff₀ hden).mp hvalue
    exact_mod_cast (show ‖a‖ * (C : ℝ) < 1 by nlinarith [norm_nonneg a])
  let u : V → V := fun z ↦ b z • (-a)
  have hu : ContDiff ℝ ∞ u := b.contDiff.smul contDiff_const
  have hlip : LipschitzWith (‖a‖₊ * C) u := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    change dist (b x • (-a)) (b y • (-a)) ≤ _
    rw [dist_eq_norm, ← sub_smul, norm_smul, norm_neg, NNReal.coe_mul, coe_nnnorm]
    calc
      ‖b x - b y‖ * ‖a‖ ≤ ((C : ℝ) * dist x y) * ‖a‖ := by
        apply mul_le_mul_of_nonneg_right _ (norm_nonneg a)
        simpa only [dist_eq_norm] using hC.norm_sub_le x y
      _ = ‖a‖ * (C : ℝ) * dist x y := by ring
  refine ⟨Diffeomorph.addLipschitz hu hlip hsmall, ?_, ?_, ?_⟩
  · rw [Diffeomorph.addLipschitz_apply]
    simp [u, hone]
  · intro z hz
    have hzero : b z = 0 := b.zero_of_le_dist (by
      rw [dist_zero_right]
      exact (show ρ / 2 ≤ ρ by linarith).trans hz)
    rw [Diffeomorph.addLipschitz_apply]
    simp [u, hzero]
  · rw [tsupport, Diffeomorph.support_addLipschitz_sub_id]
    have hsupport : Function.support u ⊆ Function.support b := by
      intro z hz
      by_contra hzero
      exact hz (by simp [u, notMem_support.mp hzero])
    have ht : tsupport u ⊆ tsupport b := closure_mono hsupport
    rw [b.tsupport_eq] at ht
    exact ht.trans (closedBall_subset_ball (show ρ / 2 < ρ by linarith))

private theorem closedBall_image_eq_of_fixed_outside {ρ : ℝ} (hρ : ρ ≤ 1)
    (D : V ≃ₘ⟮𝓡 4, 𝓡 4⟯ V) (hfix : ∀ z : V, ρ ≤ ‖z‖ → D z = z) :
    D '' closedBall (0 : V) 1 = closedBall (0 : V) 1 := by
  have hfix' {z : V} (hz : z ∉ closedBall (0 : V) 1) : D z = z := by
    have h : 1 < ‖z‖ := by simpa using hz
    exact hfix z (hρ.trans h.le)
  apply Subset.antisymm
  · rintro _ ⟨z, hz, rfl⟩
    by_contra hDz
    exact hDz (D.injective (hfix' hDz).symm ▸ hz)
  · intro z hz
    refine ⟨D.symm z, ?_, D.apply_symm_apply z⟩
    by_contra hDz
    have heq : D.symm z = z := (hfix' hDz).symm.trans (D.apply_symm_apply z)
    exact hDz (by rwa [heq])


section Straightening

variable {E H Surface : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] [TopologicalSpace H] [TopologicalSpace Surface]
  [ChartedSpace H Surface] [CompactSpace Surface]
  {ISurface : ModelWithCorners ℝ E H} [IsManifold ISurface ∞ Surface]

/-- Move a missed interior point to the center, fixing the whole part of
the closed ball at radius at least `ρ`. Compactness of the original source
 gives strict centered radial clearance for the resulting embedding. -/
theorem standardBallSurface_exists_radialClearance (f : Surface → B⁴)
    (hf : IsSmoothEmbedding ISurface (𝓡∂ 4) ∞ f) (hdim : Module.finrank ℝ E < 4)
    {ρ : ℝ} (hρ : 0 < ρ) (hρle : ρ ≤ 1) :
    ∃ (D : B⁴ ≃ₘ⟮𝓡∂ 4, 𝓡∂ 4⟯ B⁴) (r : ℝ),
      0 < r ∧ r < ρ ∧ (∀ z : B⁴, ρ ≤ ‖z.val‖ → D z = z) ∧
      IsSmoothEmbedding ISurface (𝓡∂ 4) ∞ (D ∘ f) ∧
      ∀ x, r < ‖(D (f x)).val‖ := by
  obtain ⟨ε, hε, _, hcenter⟩ := exists_centeringDiffeomorph hρ
  obtain ⟨a, ha, hmiss⟩ := standardBall_exists_missed_point f hf.contMDiff hdim hε
  obtain ⟨A, hA, hfix, _⟩ := hcenter a ha
  let D : B⁴ ≃ₘ⟮𝓡∂ 4, 𝓡∂ 4⟯ B⁴ :=
    closedCellDiffeomorph (m := 3) A (closedBall_image_eq_of_fixed_outside hρle A hfix)
  have hDf : IsSmoothEmbedding ISurface (𝓡∂ 4) ∞ (D ∘ f) :=
    isSmoothEmbedding_diffeomorph_comp ISurface (𝓡∂ 4) f hf D
  have hclosed : IsClosed (range (fun x ↦ (D (f x)).val)) :=
    (isCompact_range (continuous_subtype_val.comp hDf.contMDiff.continuous)).isClosed
  have hzero : (0 : V) ∈ (range (fun x ↦ (D (f x)).val))ᶜ := by
    rintro ⟨x, hx⟩
    apply hmiss
    exact ⟨x, A.injective (hx.trans hA.symm)⟩
  obtain ⟨η, hη, hball⟩ := Metric.isOpen_iff.mp hclosed.isOpen_compl 0 hzero
  let r := min (η / 2) (ρ / 2)
  refine ⟨D, r, lt_min (by positivity) (by positivity),
    (min_le_right _ _).trans_lt (by linarith), ?_, hDf, ?_⟩
  · intro z hz
    exact Subtype.ext (hfix z.val hz)
  · intro x
    have hx : η ≤ ‖(D (f x)).val‖ := by
      by_contra! hx
      exact hball (by simpa using hx) (mem_range_self x)
    exact ((min_le_left _ _).trans_lt (by linarith : η / 2 < η)).trans_le hx

variable {M : Type*} [TopologicalSpace M] [ChartedSpace V M]
  [T2Space M] [IsManifold (𝓡 4) ∞ M] (c : BallChart 4 (𝓡 4) M)

local instance : ChartedSpace (EuclideanHalfSpace 4) c.Punctured :=
  (reflectedPunctureAtlas c).toChartedSpace
local instance : ChartedSpace (EuclideanHalfSpace 4) ↥((c.chart '' ball (0 : V) 1)ᶜ) :=
  (reflectedPunctureAtlas c).toChartedSpace

/-- Transfer any supplied compact proper collared embedded surface in the
standard ball to the reflected coordinate puncture. The given collar at
any width strictly below one retains its knot, parameter, and source. -/
theorem standardBallSurface_transport (f : Surface → B⁴)
    (hf : IsSmoothEmbedding ISurface (𝓡∂ 4) ∞ f) (hdim : Module.finrank ℝ E < 4)
    (hf_boundary : f ⁻¹' (𝓡∂ 4).boundary B⁴ = ISurface.boundary Surface)
    {K : Type*} {δ : Ioi (0 : ℝ)} (hδ : (δ : ℝ) < 1)
    (k : K → S³) (CSurface : K → Ico 0 (δ : ℝ) → Surface)
    (hf_collar : ∀ s t, (f (CSurface s t)).val = (1 - t.val) • (k s).val) :
    ∃ F : Surface → c.Punctured,
      IsSmoothEmbedding ISurface (𝓡∂ 4) ∞ F ∧
      F ⁻¹' (𝓡∂ 4).boundary c.Punctured = ISurface.boundary Surface ∧
      (∀ s t, F (CSurface s t) = reflectedPunctureRadialMap c (k s)
        ⟨t.val, t.property.1, t.property.2.trans_le hδ.le⟩) ∧
      (∀ s, F (CSurface s ⟨0, le_rfl, δ.property⟩) =
        (reflectedPunctureBoundaryDiffeomorph c (k s)).val) ∧ IsProperMap F := by
  let ρ := 1 - (δ : ℝ)
  have hρ : 0 < ρ := sub_pos.mpr hδ
  have hρle : ρ ≤ 1 := sub_le_self _ δ.property.le
  obtain ⟨D, r, hr, _, hfix, hEmb, hclear⟩ :=
    standardBallSurface_exists_radialClearance f hf hdim hρ hρle
  have hg_boundary : (D ∘ f) ⁻¹' (𝓡∂ 4).boundary B⁴ = ISurface.boundary Surface := by
    rw [preimage_comp, D.preimage_boundary (by simp), hf_boundary]
  have hg_collar (s : K) (t : Ico 0 (δ : ℝ)) :
      ((D ∘ f) (CSurface s t)).val = (1 - t.val) • (k s).val := by
    change (D (f (CSurface s t))).val = _
    rw [hfix _ ?_, hf_collar]
    rw [hf_collar, norm_smul, Real.norm_eq_abs,
      abs_of_pos (sub_pos.mpr (t.property.2.trans hδ)), norm_eq_of_mem_sphere, mul_one]
    exact sub_le_sub_left t.property.2.le 1
  obtain ⟨F, hF, hF_boundary, hF_collar, hF_mark, hF_proper, _⟩ :=
    standardBallSurface_transport_of_radialClearance c r hr.le (D ∘ f) hEmb
      hg_boundary hclear hδ.le k CSurface hg_collar
  exact ⟨F, hF, hF_boundary, hF_collar, hF_mark, hF_proper inferInstance⟩

/-- A supplied positive collar of any width can be restricted to a chosen
positive width below one, without changing its knot or depth parameter. -/
theorem standardBallSurface_transport_of_collarRestriction (f : Surface → B⁴)
    (hf : IsSmoothEmbedding ISurface (𝓡∂ 4) ∞ f) (hdim : Module.finrank ℝ E < 4)
    (hf_boundary : f ⁻¹' (𝓡∂ 4).boundary B⁴ = ISurface.boundary Surface)
    {K : Type*} {δ₀ δ : Ioi (0 : ℝ)} (hwidth : (δ : ℝ) ≤ δ₀) (hδ : (δ : ℝ) < 1)
    (k : K → S³) (CSurface : K → Ico 0 (δ₀ : ℝ) → Surface)
    (hf_collar : ∀ s t, (f (CSurface s t)).val = (1 - t.val) • (k s).val) :
    ∃ F : Surface → c.Punctured,
      IsSmoothEmbedding ISurface (𝓡∂ 4) ∞ F ∧
      F ⁻¹' (𝓡∂ 4).boundary c.Punctured = ISurface.boundary Surface ∧
      (∀ (s : K) (t : Ico 0 (δ : ℝ)),
        F (CSurface s ⟨t.val, t.property.1, t.property.2.trans_le hwidth⟩) =
          reflectedPunctureRadialMap c (k s) ⟨t.val, t.property.1, t.property.2.trans hδ⟩) ∧
      (∀ s, F (CSurface s ⟨0, le_rfl, δ₀.property⟩) =
        (reflectedPunctureBoundaryDiffeomorph c (k s)).val) ∧ IsProperMap F :=
  standardBallSurface_transport c f hf hdim hf_boundary hδ k
    (fun s t ↦ CSurface s ⟨t.val, t.property.1, t.property.2.trans_le hwidth⟩)
    (fun s t ↦ hf_collar s ⟨t.val, t.property.1, t.property.2.trans_le hwidth⟩)

end Straightening

end SmoothPoincare.MasterTwo
