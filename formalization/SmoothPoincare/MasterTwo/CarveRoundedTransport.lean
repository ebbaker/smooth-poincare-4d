import SmoothPoincare.MasterTwo.CarveProductTransport
import SmoothPoincare.MasterTwo.StandardCarveExterior
import DifferentialGeometry.Topology.Manifold.Homeomorph.Transport
import Mathlib.Geometry.Manifold.Immersion

/-! # Transport of a marked rounded carve

3 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance.
The 19-E02 input is the marked transport in master §9 and the pair of CRV E01
chart formulas checked in `StandardCarveExterior`, at the formal 03 R10 handoff.
Actual serving model and effort are unavailable. The source rounded atlas and
the ambient diffeomorphism are supplied. Signed collars use the map on their
whole auxiliary domain, including its outward half.
-/

noncomputable section

open Function Manifold Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

section RoundedImage

open DifferentialGeometry.Manifold.Homeomorph

variable {EX EY EC HX HY HC X Y : Type*}
  [NormedAddCommGroup EX] [NormedSpace ℝ EX] [TopologicalSpace HX]
  [NormedAddCommGroup EY] [NormedSpace ℝ EY] [TopologicalSpace HY]
  [NormedAddCommGroup EC] [NormedSpace ℝ EC] [TopologicalSpace HC]
  [TopologicalSpace X] [ChartedSpace HX X] [TopologicalSpace Y] [ChartedSpace HY Y]
  {IX : ModelWithCorners ℝ EX HX} {IY : ModelWithCorners ℝ EY HY}
  {IC : ModelWithCorners ℝ EC HC}
  (φ : X ≃ₘ⟮IX, IY⟯ Y) (s : Set X) [ChartedSpace HC s]

/-- The atlas on the image of the rounded exterior comes from composing each
source chart with the inverse restriction of the given ambient map. -/
@[reducible] def carveImageChartedSpace : ChartedSpace HC ↥(φ '' s) :=
  pullbackChartedSpace (φ.toHomeomorph.image s).symm

variable [IsManifold IC ∞ s]

theorem carveImage_isManifold :
    letI := carveImageChartedSpace (HC := HC) φ s
    IsManifold IC ∞ ↥(φ '' s) :=
  instIsManifoldPullback (I := IC) (n := ∞) (φ.toHomeomorph.image s).symm

/-- Smooth restriction with both source and target in the actual ambient
subspace topology, using the indicated rounded atlas on the image. -/
def carveImageDiffeomorph :
    letI := carveImageChartedSpace (HC := HC) φ s
    s ≃ₘ⟮IC, IC⟯ ↥(φ '' s) := by
  let h := (φ.toHomeomorph.image s).symm
  letI : ChartedSpace HC ↥(⇑φ.toHomeomorph '' s) := pullbackChartedSpace h
  exact (pullbackDiffeomorph (I := IC) (n := ∞) h).symm

@[simp] theorem carveImageDiffeomorph_val (p : s) :
    ((carveImageDiffeomorph (IC := IC) φ s p).val : Y) = φ p.val := rfl

@[simp] theorem carveImageDiffeomorph_symm_val (q : φ '' s) :
    let _ := carveImageChartedSpace (HC := HC) φ s
    ((carveImageDiffeomorph (IC := IC) φ s).symm q).val = φ.symm q.val := rfl

/-- An image chart reads the very same coordinates when evaluated at the
transported point, including charts meeting a rounded face. -/
theorem carveImage_chartAt_apply (p q : s) :
    let _ := carveImageChartedSpace (HC := HC) φ s
    chartAt HC (carveImageDiffeomorph (IC := IC) φ s p)
      (carveImageDiffeomorph (IC := IC) φ s q) = chartAt HC p q := by
  let _ := carveImageChartedSpace (HC := HC) φ s
  let ψ := carveImageDiffeomorph (IC := IC) φ s
  change chartAt HC (ψ.symm (ψ p)) (ψ.symm (ψ q)) = _
  simp only [ψ.symm_apply_apply]

/-- Smoothness of the inclusion uses the given atlas of `Y`, in addition to
smoothness of the restriction in the carried exterior atlas. -/
theorem carveImage_contMDiff_val
    (hs : ContMDiff IC IX ∞ (Subtype.val : s → X)) :
    let _ := carveImageChartedSpace (HC := HC) φ s
    ContMDiff IC IY ∞ (Subtype.val : ↥(φ '' s) → Y) := by
  let _ := carveImageChartedSpace (HC := HC) φ s
  let ψ := carveImageDiffeomorph (IC := IC) φ s
  convert φ.contMDiff.comp (hs.comp ψ.symm.contMDiff) using 1
  funext q
  exact (φ.apply_symm_apply q.val).symm

/-- The smooth structure of the rounded image carries its actual intrinsic
boundary by restriction of the same map. -/
theorem carveImage_boundary :
    let _ := carveImageChartedSpace (HC := HC) φ s
    carveImageDiffeomorph (IC := IC) φ s '' (IC.boundary s) = IC.boundary ↥(φ '' s) := by
  let _ := carveImageChartedSpace (HC := HC) φ s
  let _ : IsManifold IC ∞ ↥(φ '' s) := carveImage_isManifold (IC := IC) φ s
  exact (carveImageDiffeomorph (IC := IC) φ s).image_boundary (by simp)

/-- The intrinsic boundary also has the prescribed ambient image. -/
theorem carveImage_boundary_val :
    let _ := carveImageChartedSpace (HC := HC) φ s
    (Subtype.val : ↥(φ '' s) → Y) '' IC.boundary ↥(φ '' s) =
      φ '' ((Subtype.val : s → X) '' IC.boundary s) := by
  let _ := carveImageChartedSpace (HC := HC) φ s
  dsimp only
  rw [← carveImage_boundary (IC := IC) φ s, image_image, image_image]
  rfl

/-- When the rounded source and target are supplied with their own smooth
embedded atlases, the restriction is smooth in those atlases. The inclusion
maps compare directly to the given ambient structures. -/
def carveRoundedDiffeomorph (t : Set Y) [ChartedSpace HC t]
    (ht : ∀ x, x ∈ s ↔ φ x ∈ t)
    (hsSmooth : IsImmersion IC IX ∞ (Subtype.val : s → X))
    (htSmooth : IsImmersion IC IY ∞ (Subtype.val : t → Y)) :
    s ≃ₘ⟮IC, IC⟯ t := by
  let e : s ≃ₜ t := φ.toHomeomorph.subtype ht
  refine ⟨e.toEquiv, ?_, ?_⟩
  · exact (ContMDiff.iff_comp_isImmersion htSmooth).mpr
      ⟨e.continuous, φ.contMDiff.comp hsSmooth.contMDiff⟩
  · exact (ContMDiff.iff_comp_isImmersion hsSmooth).mpr
      ⟨e.symm.continuous, φ.symm.contMDiff.comp htSmooth.contMDiff⟩

omit [IsManifold IC ∞ s] in
theorem carveRoundedDiffeomorph_values (t : Set Y) [ChartedSpace HC t]
    (ht : ∀ x, x ∈ s ↔ φ x ∈ t)
    (hsSmooth : IsImmersion IC IX ∞ (Subtype.val : s → X))
    (htSmooth : IsImmersion IC IY ∞ (Subtype.val : t → Y)) :
    let ψ := carveRoundedDiffeomorph φ s t ht hsSmooth htSmooth
    (∀ p, (ψ p).val = φ p.val) ∧ (∀ q, (ψ.symm q).val = φ.symm q.val) :=
  ⟨fun _ ↦ rfl, fun _ ↦ rfl⟩

omit [IsManifold IC ∞ s] in
/-- Tangent vectors in the supplied rounded atlas are carried by the same
ambient differential after applying the inclusions. -/
theorem carveRoundedDiffeomorph_mfderiv (t : Set Y) [ChartedSpace HC t]
    (ht : ∀ x, x ∈ s ↔ φ x ∈ t)
    (hsSmooth : IsImmersion IC IX ∞ (Subtype.val : s → X))
    (htSmooth : IsImmersion IC IY ∞ (Subtype.val : t → Y)) (p : s) :
    let ψ := carveRoundedDiffeomorph φ s t ht hsSmooth htSmooth
    (mfderiv IC IY (Subtype.val : t → Y) (ψ p)).comp (mfderiv IC IC ψ p) =
      (mfderiv IX IY φ p.val).comp (mfderiv IC IX (Subtype.val : s → X) p) := by
  let ψ := carveRoundedDiffeomorph φ s t ht hsSmooth htSmooth
  have he : (Subtype.val : t → Y) ∘ ψ = φ ∘ (Subtype.val : s → X) := rfl
  change (mfderiv IC IY (Subtype.val : t → Y) (ψ p)).comp (mfderiv IC IC ψ p) = _
  rw [← mfderiv_comp p ((htSmooth.contMDiff.mdifferentiable (by simp)) (ψ p))
      ((ψ.mdifferentiable (by simp)) p), he,
    mfderiv_comp p ((φ.mdifferentiable (by simp)) p.val)
      ((hsSmooth.contMDiff.mdifferentiable (by simp)) p)]

end RoundedImage

section MarkedProducts

open DifferentialGeometry.Topology

variable {σ X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Transport both ordered slots (or any labelled family) with their original
normal parameter and closed cocore parameter. The assertion tests arbitrary
parameter subsets and so also closed products and the two distinct rims. -/
theorem carveOrderedProductTransport (φ : X ≃ₜ Y)
    (e : σ → Handle.StandardHandle 2 2 → X)
    (he : Injective fun p : σ × Handle.StandardHandle 2 2 ↦ e p.1 p.2)
    (i j : σ) (p : Handle.StandardHandle 2 2) (A : Set (Handle.StandardHandle 2 2)) :
    (φ (e i p) ∈ (φ ∘ e j) '' A ↔ i = j ∧ p ∈ A) ∧
    φ.symm (φ (e i p)) = e i p ∧ φ '' (e j '' A) = (φ ∘ e j) '' A := by
  refine ⟨?_, φ.symm_apply_apply _, image_image ..⟩
  constructor
  · rintro ⟨q, hq, h⟩
    have hpair : (j, q) = (i, p) := he (φ.injective h)
    cases hpair
    exact ⟨rfl, hq⟩
  · rintro ⟨rfl, hp⟩
    exact ⟨p, hp, rfl⟩

/-- In carried coordinates the old cocore rim keeps its closed cocore
coordinate. The separate normal rim uses its original carve radius. -/
theorem carveOrderedProductRims (φ : X ≃ₜ Y)
    (e : σ → Handle.StandardHandle 2 2 → X)
    (he : Injective fun p : σ × Handle.StandardHandle 2 2 ↦ e p.1 p.2)
    (i j : σ) (p : Handle.StandardHandle 2 2) (r : ℝ) :
    (φ (e i p) ∈ (φ ∘ e j) '' {q | ‖q.1.val‖ ≤ r} ↔ i = j ∧ ‖p.1.val‖ ≤ r) ∧
    (φ (e i p) ∈ (φ ∘ e j) '' {q | q.1.val = 0} ↔ i = j ∧ p.1.val = 0) ∧
    (φ (e i p) ∈ (φ ∘ e j) '' {q | q.1.val = 0 ∧ ‖q.2.val‖ = 1} ↔
      i = j ∧ p.1.val = 0 ∧ ‖p.2.val‖ = 1) ∧
    (φ (e i p) ∈ (φ ∘ e j) '' {q | ‖q.1.val‖ = r} ↔ i = j ∧ ‖p.1.val‖ = r) :=
  ⟨(carveOrderedProductTransport φ e he i j p _).1,
    (carveOrderedProductTransport φ e he i j p _).1,
    (carveOrderedProductTransport φ e he i j p _).1,
    (carveOrderedProductTransport φ e he i j p _).1⟩

end MarkedProducts

section CanonicalCollar

variable {EX EY HX HY X Y : Type*}
  [NormedAddCommGroup EX] [NormedSpace ℝ EX] [TopologicalSpace HX]
  [NormedAddCommGroup EY] [NormedSpace ℝ EY] [TopologicalSpace HY]
  [TopologicalSpace X] [ChartedSpace HX X] [TopologicalSpace Y] [ChartedSpace HY Y]
  {IX : ModelWithCorners ℝ EX HX} {IY : ModelWithCorners ℝ EY HY}
  (φ : X ≃ₘ⟮IX, IY⟯ Y) (place : ℂ × ℂ → X)

/-- The signed collar uses the two original canonical chart formulas, then
the supplied placement of their physical points and one ambient map. -/
def standardTwoCarveTransportedCollar (p : (ℂ × ℂ) × ℝ) : Y :=
  let q := standardCarveSphereCollarValue p
  φ (place ((1 + q.2) • q.1))

theorem standardTwoCarveTransportedCollar_eq_lift (p : StandardCarveDirectionLevel)
    (hs : |p.2| < 1 / 64) :
    standardTwoCarveTransportedCollar φ place (p.1.val, p.2) =
      φ (place (standardCarveDirectionLevelPhysical (standardCarveSphereCollarLift p hs))) := rfl

/-- Joint smoothness includes both signs, both enlarged chart fringes and the
stationary patch. The placement need only be smooth on the physical points used. -/
theorem standardTwoCarveTransportedCollar_contMDiffOn {U : Set (ℂ × ℂ)}
    (hp : ContMDiffOn 𝓘(ℝ, ℂ × ℂ) IX ∞ place U)
    (hU : MapsTo (fun p ↦ let q := standardCarveSphereCollarValue p; (1 + q.2) • q.1)
      standardCarveSphereCollarDomain U) :
    ContMDiffOn 𝓘(ℝ, (ℂ × ℂ) × ℝ) IY ∞ (standardTwoCarveTransportedCollar φ place)
      standardCarveSphereCollarDomain := by
  have hrad : ContDiff ℝ ∞ (fun q : (ℂ × ℂ) × ℝ ↦ (1 + q.2) • q.1) :=
    (contDiff_const.add contDiff_snd).smul contDiff_fst
  have h := hrad.comp_contDiffOn contDiffOn_standardCarveSphereCollarValue
  exact φ.contMDiff.comp_contMDiffOn (hp.comp h.contMDiffOn hU)

/-- Restricting the inverse to the signed collar recovers the same physical
source mark for every permitted direction and parameter. -/
theorem standardTwoCarveTransportedCollar_inverse (p : StandardCarveDirectionLevel)
    (hs : |p.2| < 1 / 64) :
    φ.symm (standardTwoCarveTransportedCollar φ place (p.1.val, p.2)) =
      place (standardCarveDirectionLevelPhysical (standardCarveSphereCollarLift p hs)) := by
  rw [standardTwoCarveTransportedCollar_eq_lift φ place p hs, φ.symm_apply_apply]

/-- The first rounded face is the zero slice of this formula with the original
first attaching phase and normal parameter. The same formula uses both signs. -/
theorem standardTwoCarveTransportedCollar_first {θ w : ℂ} (hθ : ‖θ‖ = 1)
    (hw : ‖w‖ < 4) (s : ℝ) :
    let q := standardRoundedCarve.shellExpand (w, -s)
    standardTwoCarveTransportedCollar φ place (roundedCarveFirstAttachment θ w, s) =
      φ (place ((1 + q.2) • roundedCarveFirstAttachment θ q.1)) := by
  unfold standardTwoCarveTransportedCollar
  rw [standardCarveSphereCollarValue_first hθ hw s]

/-- The second face keeps its own ordered attaching chart and its parameters. -/
theorem standardTwoCarveTransportedCollar_second {θ w : ℂ} (hθ : ‖θ‖ = 1)
    (hw : ‖w‖ < 4) (s : ℝ) :
    let q := standardRoundedCarve.shellExpand (w, -s)
    standardTwoCarveTransportedCollar φ place (roundedCarveSecondAttachment θ w, s) =
      φ (place ((1 + q.2) • roundedCarveSecondAttachment θ q.1)) := by
  unfold standardTwoCarveTransportedCollar
  rw [standardCarveSphereCollarValue_second hθ hw s]

/-- On the common complement the original radial coordinates work on both
sides of the rounded boundary. Only the ambient placement is carried. -/
theorem standardTwoCarveTransportedCollar_off_charts (p : (ℂ × ℂ) × ℝ)
    (h₁ : 1 / 2 ≤ ‖p.1.2‖) (h₂ : 1 / 2 ≤ ‖p.1.1‖) :
    standardTwoCarveTransportedCollar φ place p = φ (place ((1 - p.2) • p.1)) := by
  unfold standardTwoCarveTransportedCollar
  rw [standardCarveSphereCollarValue_eq_self_off_charts p h₁ h₂]
  rfl

/-- The two canonical flattening orders recover exactly the given physical
collar value, in the original direction and parameter, after transport. -/
theorem standardTwoCarveTransportedCollar_flatten (p : StandardCarveDirectionLevel)
    (hs : |p.2| < 1 / 64) :
    let q := standardCarveSphereCollarLift p hs
    φ (place (standardCarveDirectionLevelPhysical (standardCarveFlattenBothOnDirectionLevel q))) =
      φ (place ((1 - p.2) • p.1.val)) ∧
    φ (place (standardCarveDirectionLevelPhysical
      (standardCarveFlattenOnDirectionLevel (standardCarveFlattenSecondOnDirectionLevel q)))) =
      φ (place ((1 - p.2) • p.1.val)) :=
  let h := standardCarveSphereCollarLift_physical p hs
  ⟨congrArg (φ ∘ place) h.1, congrArg (φ ∘ place) h.2⟩

/-- The flattening is stationary on the deep piece and on the common
complement of the enlarged charts. The ambient restriction transports that
very point there and the inverse recovers it. -/
theorem standardTwoCarveTransportedFlatten_unchanged (p : StandardCarveDirectionLevel)
    (hp : p.2 ≤ -(1 / 16 : ℝ) ∨
      1 / 2 ≤ ‖p.1.val.2‖ ∧ 1 / 2 ≤ ‖p.1.val.1‖) :
    let q := standardCarveFlattenBothOnDirectionLevel p
    φ (place (standardCarveDirectionLevelPhysical q)) =
      φ (place (standardCarveDirectionLevelPhysical p)) ∧
    φ.symm (φ (place (standardCarveDirectionLevelPhysical q))) =
      place (standardCarveDirectionLevelPhysical p) := by
  have hq : standardCarveFlattenBothOnDirectionLevel p = p := hp.elim
    standardTwoCarve_deep (fun ⟨h₁, h₂⟩ ↦
      standardCarveFlattenBothOnDirectionLevel_eq_self (not_lt_of_ge h₁) (not_lt_of_ge h₂))
  dsimp only
  rw [hq, φ.symm_apply_apply]
  exact ⟨rfl, rfl⟩

/-- The boundary of the canonical two-carve, described by its entire upper
graph, is carried onto exactly the zero slice in the same unit directions. -/
theorem standardTwoCarveTransportedCollar_faces :
    ((φ ∘ place) ∘ standardCarveDirectionLevelPhysical) ''
        {p : StandardCarveDirectionLevel | p.2 = standardTwoCarveHeight p} =
      range (fun x : {x : ℂ × ℂ // ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1} ↦
        standardTwoCarveTransportedCollar φ place (x.val, 0)) := by
  ext y
  constructor
  · rintro ⟨p, hp, rfl⟩
    refine ⟨(standardCarveFlattenBothOnDirectionLevel p).1, ?_⟩
    refine (standardTwoCarveTransportedCollar_eq_lift φ place
      ((standardCarveFlattenBothOnDirectionLevel p).1, 0) (by norm_num)).trans ?_
    exact congrArg ((φ ∘ place) ∘ standardCarveDirectionLevelPhysical)
      ((standardTwoCarve_boundary_lift_iff p).mp hp).symm
  · rintro ⟨x, rfl⟩
    let q := standardCarveSphereCollarLift (x, 0) (by norm_num)
    refine ⟨q, ?_, rfl⟩
    exact (standardTwoCarve_boundary_iff q).mp (by
      simp [q, standardCarveSphereCollarLift_flatten])

private theorem standardCarveSphereCollarLift_lower (p : StandardCarveDirectionLevel)
    (hs : |p.2| < 1 / 64) : -1 < (standardCarveSphereCollarLift p hs).2 := by
  rcases p with ⟨⟨x, hx⟩, s⟩
  by_cases h₁ : ‖x.2‖ < 1 / 2
  · obtain ⟨θ, w, hθ, hw, rfl⟩ := standardCarveFirstChart_coverage hx h₁
    change -1 < (standardCarveSphereCollarLift (standardCarveFirstChartPoint θ w hθ hw s) hs).2
    rw [standardCarveSphereCollarLift_first hθ hw hs]
    exact (by norm_num : (-1 : ℝ) < -(1 / 8)).trans
      (standardRoundedCarve_collar_bounds_enlarged w hw hs).1
  · by_cases h₂ : ‖x.1‖ < 1 / 2
    · obtain ⟨θ, w, hθ, hw, rfl⟩ := standardCarveSecondChart_coverage hx h₂
      change -1 < (standardCarveSphereCollarLift (standardCarveSecondChartPoint θ w hθ hw s) hs).2
      rw [standardCarveSphereCollarLift_second hθ hw hs]
      exact (by norm_num : (-1 : ℝ) < -(1 / 8)).trans
        (standardRoundedCarve_collar_bounds_enlarged w hw hs).1
    · rw [standardCarveSphereCollarLift_eq_self_off_charts _ hs (le_of_not_gt h₁) (le_of_not_gt h₂)]
      change -1 < -s
      linarith [(abs_lt.mp hs).2]

/-- Membership in the actual compact physical image is equivalent to the
inward sign. Polar representatives of the center cannot affect this test. -/
theorem standardTwoCarveTransportedCollar_mem_exterior_iff (hplace : Injective place)
    (p : StandardCarveDirectionLevel) (hs : |p.2| < 1 / 64) :
    standardTwoCarveTransportedCollar φ place (p.1.val, p.2) ∈
      ((φ ∘ place) ∘ standardCarveDirectionLevelPhysical) '' standardTwoCarveExterior ↔
      0 ≤ p.2 := by
  let q := standardCarveSphereCollarLift p hs
  rw [← standardTwoCarveExterior_collar_iff p hs]
  change ((φ ∘ place) ∘ standardCarveDirectionLevelPhysical) q ∈ _ ↔ q ∈ _
  refine ⟨?_, fun hq ↦ ⟨q, hq, rfl⟩⟩
  rintro ⟨r, hr, he⟩
  have hq : -1 < q.2 := standardCarveSphereCollarLift_lower p hs
  have he' := hplace (φ.injective he)
  rcases (standardCarve_polar_eq_iff hr.1 hq.le).mp he' with rfl | ⟨_, hbot⟩
  · exact hr
  · exact (hq.ne' hbot).elim

variable {EC HC : Type*} [NormedAddCommGroup EC] [NormedSpace ℝ EC] [TopologicalSpace HC]
  {IC : ModelWithCorners ℝ EC HC}

/-- If the supplied source atlas realizes the two canonical rounded faces
and their common complement as its boundary, the marked zero slice gives
the entire ambient image of the transported intrinsic boundary. -/
theorem standardTwoCarveTransportedCollar_boundary (C : Set X)
    [ChartedSpace HC C] [IsManifold IC ∞ C]
    (hBoundary : (Subtype.val : C → X) '' IC.boundary C =
      (place ∘ standardCarveDirectionLevelPhysical) ''
        {p : StandardCarveDirectionLevel | p.2 = standardTwoCarveHeight p}) :
    let _ := carveImageChartedSpace (HC := HC) φ C
    (Subtype.val : ↥(φ '' C) → Y) '' IC.boundary ↥(φ '' C) =
      range (fun x : {x : ℂ × ℂ // ‖x.1‖ ^ 2 + ‖x.2‖ ^ 2 = 1} ↦
        standardTwoCarveTransportedCollar φ place (x.val, 0)) := by
  let _ := carveImageChartedSpace (HC := HC) φ C
  dsimp only
  rw [carveImage_boundary_val (IC := IC) φ C, hBoundary, image_image]
  exact standardTwoCarveTransportedCollar_faces φ place

/-- The inward half of the canonical collar is a marked point of the given
rounded exterior. The actual smooth restriction and its inverse have the
canonical ambient values there, including at the endpoint. -/
theorem standardTwoCarveTransportedCollar_restrict (C : Set X)
    [ChartedSpace HC C] [IsManifold IC ∞ C]
    (hC : C = (place ∘ standardCarveDirectionLevelPhysical) '' standardTwoCarveExterior)
    (p : StandardCarveDirectionLevel) (hs : |p.2| < 1 / 64) (hIn : 0 ≤ p.2) :
    let _ := carveImageChartedSpace (HC := HC) φ C
    let ψ := carveImageDiffeomorph (IC := IC) φ C
    let q := standardCarveSphereCollarLift p hs
    ∃ x : C, (ψ x).val = standardTwoCarveTransportedCollar φ place (p.1.val, p.2) ∧
      (ψ.symm (ψ x)).val = place (standardCarveDirectionLevelPhysical q) := by
  let _ := carveImageChartedSpace (HC := HC) φ C
  let q := standardCarveSphereCollarLift p hs
  have hq : q ∈ standardTwoCarveExterior := (standardTwoCarveExterior_collar_iff p hs).mpr hIn
  let x : C := ⟨place (standardCarveDirectionLevelPhysical q), hC.symm ▸ ⟨q, hq, rfl⟩⟩
  exact ⟨x, rfl, congrArg Subtype.val ((carveImageDiffeomorph (IC := IC) φ C).symm_apply_apply x)⟩

end CanonicalCollar

end SmoothPoincare.MasterTwo
