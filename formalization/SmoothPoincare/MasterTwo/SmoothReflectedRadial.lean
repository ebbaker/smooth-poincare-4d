import SmoothPoincare.MasterTwo.CollaredSurfaceTransport
import DifferentialGeometry.Topology.Manifold.HalfClosedIntervalSmoothMaps
import DifferentialGeometry.Topology.Manifold.PuncturedBoundaryAtlas

/-! # Smooth reflected radial parametrization of the marked puncture

Prepared for Edward B. Baker III on 29 November 2026 with OpenAI Codex
assistance. The frozen request specifies `gpt-6.2-sol`, ultra. Exact serving
model and effort were unavailable. The proof uses the pinned ball-complement
boundary atlas on the original punctured subtype.
-/

noncomputable section

open Function Manifold Set Metric
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

open DifferentialGeometry.Topology
open DifferentialGeometry.Topology.Manifold

local notation "V" => EuclideanSpace ℝ (Fin 4)
local notation "S³" => Metric.sphere (0 : V) 1
local notation "Strip" => S³ × Ico (0 : ℝ) 1
local notation "Istrip" => ModelWithCorners.prod (𝓡 3) (𝓡∂ 1)

local instance : Fact (Module.finrank ℝ V = 3 + 1) := ⟨by simp⟩

local instance : ChartedSpace (EuclideanHalfSpace 1) (Ico (0 : ℝ) 1) :=
  halfClosedIntervalChartedSpace zero_lt_one

variable {M : Type*} [TopologicalSpace M] [ChartedSpace V M]
  (c : BallChart 4 (𝓡 4) M)

private theorem radial_mem_ball (p : Strip) :
    (1 + (p.2 : ℝ)) • punctureReflection p.1 ∈ ball (0 : V) 2 := by
  rw [mem_ball_zero_iff]
  change ‖(1 + (p.2 : ℝ)) • (reflectedPunctureDirection p.1 : V)‖ < 2
  rw [reflectedPuncture_radius p.1 p.2.property.1]
  linarith [p.2.property.2]

private theorem radial_mem_chart (p : Strip) :
    (1 + (p.2 : ℝ)) • punctureReflection p.1 ∈ c.chart.source :=
  c.closedBall_subset_source (ball_subset_closedBall (radial_mem_ball p))

private theorem radial_chart_inv (p : Strip) :
    c.chart.symm (reflectedPunctureRadialMap c p.1 p.2 : M) =
      (1 + (p.2 : ℝ)) • punctureReflection p.1 :=
  c.chart.left_inv (radial_mem_chart c p)

private theorem reflected_direction_smooth :
    ContMDiff (𝓡 3) (𝓡 3) ∞ reflectedPunctureDirection :=
  (punctureReflection.toContinuousLinearEquiv.contDiff.contMDiff.comp
    (contMDiff_coe_sphere (n := 3))).codRestrict_sphere _

private theorem radial_boundary_coordinates (z : S³) (p : Strip) :
    c.radialBoundaryChart z (reflectedPunctureRadialMap c p.1 p.2 : M) =
      signedNormalFirstEquiv 3 true (extChartAt (𝓡 3) z (reflectedPunctureDirection p.1), p.2.val) := by
  change signedNormalFirstEquiv 3 true
    (extChartAt (𝓡 3) z (sphereDirection z (c.chart.symm (reflectedPunctureRadialMap c p.1 p.2 : M))),
      ‖c.chart.symm (reflectedPunctureRadialMap c p.1 p.2 : M)‖ + -1) = _
  rw [radial_chart_inv c p]
  have ht : 0 < 1 + (p.2 : ℝ) := by linarith [p.2.property.1]
  change signedNormalFirstEquiv 3 true
    (extChartAt (𝓡 3) z
      (sphereDirection z ((1 + (p.2 : ℝ)) • (reflectedPunctureDirection p.1 : V))),
      ‖(1 + (p.2 : ℝ)) • (reflectedPunctureDirection p.1 : V)‖ + -1) = _
  rw [sphereDirection_pos_smul z _ ht, reflectedPuncture_radius p.1 p.2.property.1]
  congr 2
  ring

private theorem radial_mem_boundary_chart (p : Strip) :
    (reflectedPunctureRadialMap c p.1 p.2 : M) ∈
      (c.radialBoundaryChart (reflectedPunctureDirection p.1)).source := by
  let z := reflectedPunctureDirection p.1
  let x := (reflectedPunctureRadialMap c p.1 p.2 : M)
  change ((x ∈ c.chart.target ∧ c.chart.symm x ≠ 0) ∧
    ((sphereDirection z (c.chart.symm x) ∈ (extChartAt (𝓡 3) z).source ∧ True) ∧ True)) ∧
    x ∈ c.chart '' ball (0 : V) 2
  have ht : 0 < 1 + (p.2 : ℝ) := by linarith [p.2.property.1]
  have hinv : c.chart.symm x = (1 + (p.2 : ℝ)) • (z : V) := radial_chart_inv c p
  rw [hinv, sphereDirection_pos_smul z z ht]
  exact ⟨⟨⟨c.chart.map_source (radial_mem_chart c p),
    smul_ne_zero ht.ne' (ne_zero_of_mem_unit_sphere z)⟩,
    ⟨⟨mem_extChartAt_source z, trivial⟩, trivial⟩⟩, ⟨_, radial_mem_ball p, rfl⟩⟩

section ChosenAtlas

variable [T2Space M] [IsManifold (𝓡 4) ∞ M]

private theorem exists_reflected_puncture_atlas :
    ∃ C : SmoothBoundaryAtlas (𝓡 4) 4 (c.chart '' ball (0 : V) 1)ᶜ,
      ∀ x : c.Punctured, C.ambientChart x x.val 0 = 0 ↔ x.val ∈ c.chart '' S³ := by
  have h := BallChart.exists_smoothBoundaryAtlas_ball_complement (n := 3) (fun _ : Unit ↦ c)
    (fun a b hab ↦ (hab (Subsingleton.elim a b)).elim)
  have hball : (⋃ _ : Unit, c.chart '' ball (0 : V) 1) = c.chart '' ball (0 : V) 1 :=
    iUnion_const _
  have hsphere : (⋃ _ : Unit, c.chart '' S³) = c.chart '' S³ := iUnion_const _
  rw [hball, hsphere] at h
  exact h

/-- The pinned smooth boundary atlas for the singleton family containing `c`. -/
def reflectedPunctureAtlas : SmoothBoundaryAtlas (𝓡 4) 4 (c.chart '' ball (0 : V) 1)ᶜ :=
  (exists_reflected_puncture_atlas c).choose

/-- The boundary locus of the chosen atlas is the original chart's unit sphere. -/
theorem reflectedPuncture_isBoundaryPoint_iff (x : c.Punctured) :
    letI : ChartedSpace (EuclideanHalfSpace 4) c.Punctured := (reflectedPunctureAtlas c).toChartedSpace
    (𝓡∂ 4).IsBoundaryPoint x ↔ x.val ∈ c.chart '' S³ :=
  ((reflectedPunctureAtlas c).isBoundaryPoint_iff x).trans
    ((exists_reflected_puncture_atlas c).choose_spec x)

/-- The reflected radial map is smooth into the chosen complement half-space
atlas, including at the one-sided parameter value zero. -/
theorem contMDiff_reflectedPunctureRadialMap :
    letI : ChartedSpace (EuclideanHalfSpace 4) c.Punctured := (reflectedPunctureAtlas c).toChartedSpace
    ContMDiff Istrip (𝓡∂ 4) ∞ (fun p : Strip ↦ reflectedPunctureRadialMap c p.1 p.2) := by
  let C := reflectedPunctureAtlas c
  let : ChartedSpace (EuclideanHalfSpace 4) c.Punctured := C.toChartedSpace
  let f : Strip → c.Punctured := fun p ↦ reflectedPunctureRadialMap c p.1 p.2
  have hc : Continuous f := continuous_reflectedPunctureRadialMap c
  intro p
  change ContMDiffAt Istrip (𝓡∂ 4) ∞ f p
  rw [contMDiffAt_iff_target]
  refine ⟨hc.continuousAt, ?_⟩
  let z := reflectedPunctureDirection p.1
  let radial := c.radialBoundaryChart z
  let chosen := C.ambientChart (f p)
  have hp : (f p : M) ∈ radial.source := radial_mem_boundary_chart c p
  have htransition : ContMDiffAt (𝓡 4) (𝓡 4) ∞ (radial.symm.trans chosen)
      (radial (f p : M)) := by
    apply (radial.symm.trans chosen).contMDiffOn_toFun.contMDiffAt
    apply (radial.symm.trans chosen).open_source.mem_nhds
    refine ⟨radial.map_source hp, ?_⟩
    change radial.symm (radial (f p : M)) ∈ chosen.source
    have hi : radial.symm.toPartialEquiv (radial.toPartialEquiv (f p : M)) = (f p : M) :=
      radial.left_inv hp
    rw [hi]
    exact C.mem_source (f p)
  have hradial : ContMDiffAt Istrip (𝓡 4) ∞ (fun q : Strip ↦ radial (f q : M)) p := by
    simp only [radial, f, radial_boundary_coordinates]
    apply (signedNormalFirstDiffeomorph 3 true).contMDiff_toFun.contMDiffAt.comp p
    apply ContMDiffAt.prodMk
    · exact (contMDiffAt_extChartAt (I := 𝓡 3) (n := ∞) (x := z)).comp p
        (reflected_direction_smooth.comp contMDiff_fst).contMDiffAt
    · exact ((isSmoothEmbedding_halfClosedInterval_inclusion (a := 0) (b := 1)
        zero_lt_one).contMDiff.comp contMDiff_snd).contMDiffAt
  apply (htransition.comp p hradial).congr_of_eventuallyEq
  filter_upwards [((continuous_subtype_val.comp hc).continuousAt.eventually_mem
    (radial.open_source.mem_nhds hp)),
    (hc.continuousAt.eventually_mem ((C.chart (f p)).open_source.mem_nhds (C.mem_source (f p))))]
    with q hrad hchosen
  change (C.chart (f p) (f q)).val = chosen (radial.symm (radial (f q : M)))
  have hq : (f q : M) ∈ radial.source := hrad
  have hi : radial.symm.toPartialEquiv (radial.toPartialEquiv (f q : M)) = (f q : M) :=
    radial.left_inv hq
  rw [hi]
  exact OpenPartialHomeomorph.restrictSubtypes_apply _ _ _ _ _ _ _ hchosen

end ChosenAtlas

/-- The complement points inside the original chart's open radius-two ball. -/
def reflectedPunctureCollarImage : TopologicalSpace.Opens c.Punctured :=
  ⟨(Subtype.val : c.Punctured → M) ⁻¹' (c.chart '' ball (0 : V) 2),
    (c.chart.toOpenPartialHomeomorph.isOpen_image_of_subset_source isOpen_ball
      (fun _ hx ↦ c.closedBall_subset_source (ball_subset_closedBall hx))).preimage
      continuous_subtype_val⟩

private theorem collar_image_mem_target (x : reflectedPunctureCollarImage c) :
    ((x : c.Punctured) : M) ∈ c.chart.target := by
  obtain ⟨y, hy, heq⟩ := x.property
  rw [← heq]
  exact c.chart.map_source (c.closedBall_subset_source (ball_subset_closedBall hy))

private theorem collar_inverse_norm (x : reflectedPunctureCollarImage c) :
    ‖c.chart.symm ((x : c.Punctured) : M)‖ ∈ Ico (1 : ℝ) 2 := by
  obtain ⟨y, hy, heq⟩ := x.property
  have hright : c.chart (c.chart.symm ((x : c.Punctured) : M)) = ((x : c.Punctured) : M) :=
    c.chart.right_inv (collar_image_mem_target c x)
  have hcoord : c.chart.symm ((x : c.Punctured) : M) = y := by
    rw [← heq]
    exact c.chart.left_inv (c.closedBall_subset_source (ball_subset_closedBall hy))
  refine ⟨?_, hcoord ▸ ?_⟩
  · by_contra! hlt
    exact x.val.property ⟨_, mem_ball_zero_iff.mpr hlt, hright⟩
  · exact mem_ball_zero_iff.mp hy

private theorem collar_inverse_nonzero (x : reflectedPunctureCollarImage c) :
    c.chart.symm ((x : c.Punctured) : M) ≠ 0 := by
  intro h
  have hnorm := (collar_inverse_norm c x).1
  rw [h, norm_zero] at hnorm
  exact (not_le.mpr zero_lt_one) hnorm

private def sphereAnchor : S³ :=
  ⟨EuclideanSpace.single 0 1, by simp⟩

private theorem reflected_direction_involutive : Function.Involutive reflectedPunctureDirection := by
  intro u
  apply Subtype.ext
  change punctureReflection (punctureReflection (u : V)) = u.val
  exact Submodule.reflection_reflection _ _

private def collarInverse (x : reflectedPunctureCollarImage c) : Strip :=
  (reflectedPunctureDirection (sphereDirection sphereAnchor (c.chart.symm ((x : c.Punctured) : M))),
    ⟨‖c.chart.symm ((x : c.Punctured) : M)‖ - 1,
      sub_nonneg.mpr (collar_inverse_norm c x).1, by linarith [(collar_inverse_norm c x).2]⟩)

private def collarToImage (p : Strip) : reflectedPunctureCollarImage c :=
  ⟨reflectedPunctureRadialMap c p.1 p.2, ⟨_, radial_mem_ball p, rfl⟩⟩

private theorem collar_inverse_left : Function.LeftInverse (collarInverse c) (collarToImage c) := by
  intro p
  have h : c.chart.symm (reflectedPunctureRadialMap c p.1 p.2 : M) =
      (1 + (p.2 : ℝ)) • (reflectedPunctureDirection p.1 : V) := radial_chart_inv c p
  have ht : 0 < 1 + (p.2 : ℝ) := by linarith [p.2.property.1]
  apply Prod.ext
  · change reflectedPunctureDirection (sphereDirection sphereAnchor
      (c.chart.symm (reflectedPunctureRadialMap c p.1 p.2 : M))) = p.1
    rw [h, sphereDirection_pos_smul sphereAnchor (reflectedPunctureDirection p.1) ht]
    exact reflected_direction_involutive p.1
  · apply Subtype.ext
    change ‖c.chart.symm (reflectedPunctureRadialMap c p.1 p.2 : M)‖ - 1 = p.2.val
    rw [h, reflectedPuncture_radius p.1 p.2.property.1]
    ring

private theorem collar_inverse_right : Function.RightInverse (collarInverse c) (collarToImage c) := by
  intro x
  let y := c.chart.symm ((x : c.Punctured) : M)
  have hr : (1 : ℝ) + (‖y‖ - 1) = ‖y‖ := by ring
  apply Subtype.ext
  apply Subtype.ext
  change c.chart ((1 + (‖y‖ - 1)) •
    (reflectedPunctureDirection (reflectedPunctureDirection (sphereDirection sphereAnchor y)) : V)) =
      ((x : c.Punctured) : M)
  rw [hr, reflected_direction_involutive, norm_smul_sphereDirection sphereAnchor (collar_inverse_nonzero c x)]
  exact c.chart.right_inv (collar_image_mem_target c x)

/-- The range of the original map is the open radius-two strip in the puncture. -/
theorem range_reflectedPunctureRadialMap :
    Set.range (fun p : Strip ↦ reflectedPunctureRadialMap c p.1 p.2) =
      (reflectedPunctureCollarImage c : Set c.Punctured) := by
  ext x
  constructor
  · rintro ⟨p, rfl⟩
    exact (collarToImage c p).property
  · intro hx
    let y : reflectedPunctureCollarImage c := ⟨x, hx⟩
    exact ⟨collarInverse c y, congrArg Subtype.val (collar_inverse_right c y)⟩

variable [T2Space M] [IsManifold (𝓡 4) ∞ M]

/-- The reflected strip is diffeomorphic to its open image in the same
chosen atlas. The inverse uses the chart coordinate norm minus one and the
reflected unit direction. -/
def reflectedPunctureRadialDiffeomorph :
    letI : ChartedSpace (EuclideanHalfSpace 4) c.Punctured := (reflectedPunctureAtlas c).toChartedSpace
    Strip ≃ₘ⟮Istrip, 𝓡∂ 4⟯ reflectedPunctureCollarImage c := by
  let C := reflectedPunctureAtlas c
  let : ChartedSpace (EuclideanHalfSpace 4) c.Punctured := C.toChartedSpace
  refine ⟨⟨collarToImage c, collarInverse c, collar_inverse_left c, collar_inverse_right c⟩, ?_, ?_⟩
  · exact (ContMDiff.subtypeVal_comp_iff _ _).mp (contMDiff_reflectedPunctureRadialMap c)
  · change ContMDiff (𝓡∂ 4) Istrip ∞ (collarInverse c)
    have hC : ContMDiff (𝓡∂ 4) (𝓡 4) ∞ (Subtype.val : c.Punctured → M) :=
      C.contMDiff_subtype_val
    have hM : ContMDiff (𝓡∂ 4) (𝓡 4) ∞ (fun x : reflectedPunctureCollarImage c ↦ ((x : c.Punctured) : M)) :=
      hC.comp contMDiff_subtype_val
    have hy : ContMDiff (𝓡∂ 4) (𝓡 4) ∞
        (fun x : reflectedPunctureCollarImage c ↦ c.chart.symm ((x : c.Punctured) : M)) := by
      intro x
      exact (c.chart.contMDiffOn_invFun.contMDiffAt
        (c.chart.open_target.mem_nhds (collar_image_mem_target c x))).comp x (hM x)
    apply ContMDiff.prodMk
    · intro x
      have hd := (contMDiffOn_sphereDirection (n := 3) sphereAnchor).contMDiffAt
        (isOpen_compl_singleton.mem_nhds (collar_inverse_nonzero c x))
      exact reflected_direction_smooth.contMDiffAt.comp x (hd.comp x (hy x))
    · apply contMDiff_halfClosedInterval_of_val (𝓡∂ 4) zero_lt_one
      apply ContMDiff.sub _ contMDiff_const
      intro x
      exact (contDiffAt_norm ℝ (collar_inverse_nonzero c x)).contMDiffAt.comp x (hy x)

@[simp] theorem reflectedPunctureRadialDiffeomorph_val (p : Strip) :
    letI : ChartedSpace (EuclideanHalfSpace 4) c.Punctured := (reflectedPunctureAtlas c).toChartedSpace
    (reflectedPunctureRadialDiffeomorph c p : c.Punctured) =
      reflectedPunctureRadialMap c p.1 p.2 := rfl

end SmoothPoincare.MasterTwo
