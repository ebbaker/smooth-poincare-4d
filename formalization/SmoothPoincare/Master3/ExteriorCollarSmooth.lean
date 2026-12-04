import SmoothPoincare.Master3.SmoothCircleExterior
import DifferentialGeometry.Topology.Manifold.RegularLevel.Sublevel
import DifferentialGeometry.Topology.Manifold.Homeomorph.Transport
import DifferentialGeometry.Topology.Manifold.InjectiveLocalDiffeomorph

/-!
# The intrinsic smooth collar of the compact circle exterior

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex.
F3-E02, checkout `0903a26a6b0e`, manuscript §3 SHA-256 prefix
`078c0232dd509cd5`. Independent serving telemetry is unavailable.

The actual exterior obtains its half-space charts from a regular sublevel.
The radial inverse is checked on the full closed collar annulus, including
the attaching rim.
-/

set_option autoImplicit false

noncomputable section

open Set DifferentialGeometry.Topology DifferentialGeometry.Topology.Morse Manifold
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.Master3.CircleExterior.Chart

open DifferentialGeometry.Topology.Manifold

variable {A : SpinCase} (T : Chart A)
local instance : Fact (Module.finrank ℝ Normal = 2 + 1) := ⟨by simp⟩

/-- The product half-space model of the circle, two-sphere and collar interval. -/
abbrev exteriorCollarModel := ((𝓡 1).prod (𝓡 2)).prod (𝓡∂ 1)

private def tubePartialDiffeomorph : PartialDiffeomorph model (𝓡 4) Model A.host.Carrier ∞ :=
  (DifferentialGeometry.Topology.Manifold.exists_partialDiffeomorph_of_injOn
    isOpen_univ (T.localDiffeomorph.isLocalDiffeomorphOn univ) T.openEmbedding.injective.injOn).choose

private theorem tubePartialDiffeomorph_source : T.tubePartialDiffeomorph.source = univ :=
  (DifferentialGeometry.Topology.Manifold.exists_partialDiffeomorph_of_injOn
    isOpen_univ (T.localDiffeomorph.isLocalDiffeomorphOn univ) T.openEmbedding.injective.injOn).choose_spec.1

private theorem tubePartialDiffeomorph_apply (q : Model) : T.tubePartialDiffeomorph q = T.param q :=
  congrFun (DifferentialGeometry.Topology.Manifold.exists_partialDiffeomorph_of_injOn
    isOpen_univ (T.localDiffeomorph.isLocalDiffeomorphOn univ) T.openEmbedding.injective.injOn).choose_spec.2.2 q

private theorem tubePartialDiffeomorph_inv (q : Model) :
    T.tubePartialDiffeomorph.symm (T.param q) = q := by
  rw [← T.tubePartialDiffeomorph_apply]
  exact T.tubePartialDiffeomorph.left_inv (T.tubePartialDiffeomorph_source ▸ mem_univ q)

private theorem tubePartialDiffeomorph_mem_target (q : Model) : T.param q ∈ T.tubePartialDiffeomorph.target := by
  rw [← T.tubePartialDiffeomorph_apply]
  exact T.tubePartialDiffeomorph.map_source (T.tubePartialDiffeomorph_source ▸ mem_univ q)

private def radialRead (q : Model) : Cap.Boundary × unitInterval :=
  let r := sphereCylinderProjection Cap.north q.2
  ((q.1, r.1), r.2)

private theorem radialRead_smooth : ContMDiffOn model exteriorCollarModel ∞ radialRead
    {q : Model | ‖q.2‖ ∈ Icc (1 : ℝ) 2} := by
  have hP : ContMDiffOn model ((𝓡 2).prod (𝓡∂ 1)) ∞
      (sphereCylinderProjection Cap.north ∘ Prod.snd) {q : Model | ‖q.2‖ ∈ Icc (1 : ℝ) 2} :=
    (contMDiffOn_sphereCylinderProjection Cap.north).comp contMDiff_snd.contMDiffOn (fun _ h => h)
  exact (contMDiff_fst.contMDiffOn.prodMk (contMDiff_fst.comp_contMDiffOn hP)).prodMk
    (contMDiff_snd.comp_contMDiffOn hP)

/-- On the collar image, recover its point of the rim and its radial interval
parameter using the inverse of the given tube chart. -/
def exteriorCollarInverse (x : T.exterior) : Cap.Boundary × unitInterval :=
  radialRead (T.tubePartialDiffeomorph.symm x.1)

theorem exteriorCollarInverse_left (p : Cap.Boundary × unitInterval) : T.exteriorCollarInverse (T.collar p) = p := by
  obtain ⟨⟨z,y⟩,r⟩ := p
  change radialRead (T.tubePartialDiffeomorph.symm (T.param (z, sphereCylinderInclusion (y,r)))) = _
  rw [T.tubePartialDiffeomorph_inv]
  unfold radialRead
  rw [show (z, sphereCylinderInclusion (y,r)).2 = sphereCylinderInclusion (y,r) from rfl,
    sphereCylinderProjection_inclusion]

theorem exteriorCollarInverse_right {x : T.exterior} (hx : x ∈ range T.collar) :
    T.collar (T.exteriorCollarInverse x) = x := by
  obtain ⟨p,rfl⟩ := hx
  rw [T.exteriorCollarInverse_left]

private theorem exteriorCollarInverse_smooth_of_inclusion
    [ChartedSpace (EuclideanHalfSpace 4) T.exterior]
    (hInclusion : ContMDiff (𝓡∂ 4) (𝓡 4) ∞ (Subtype.val : T.exterior → A.host.Carrier)) :
    ContMDiffOn (𝓡∂ 4) exteriorCollarModel ∞ T.exteriorCollarInverse (range T.collar) := by
  let inverseTube : T.exterior → Model := T.tubePartialDiffeomorph.symm ∘ Subtype.val
  have hMem (p : Cap.Boundary × unitInterval) : (T.collar p : A.host.Carrier) ∈ T.tubePartialDiffeomorph.target :=
    T.tubePartialDiffeomorph_mem_target (p.1.1, sphereCylinderInclusion (p.1.2, p.2))
  have hCoord : ContMDiffOn (𝓡∂ 4) model ∞ inverseTube (range T.collar) :=
    T.tubePartialDiffeomorph.symm.contMDiffOn.comp hInclusion.contMDiffOn (by
      rintro _ ⟨p,rfl⟩
      exact hMem p)
  have hAnnulus : MapsTo inverseTube (range T.collar) {q : Model | ‖q.2‖ ∈ Icc (1 : ℝ) 2} := by
    rintro _ ⟨p,rfl⟩
    change ‖(T.tubePartialDiffeomorph.symm
      (T.param (p.1.1, sphereCylinderInclusion (p.1.2,p.2)))).2‖ ∈ Icc (1 : ℝ) 2
    rw [T.tubePartialDiffeomorph_inv]
    change ‖sphereCylinderInclusion (p.1.2,p.2)‖ ∈ Icc (1 : ℝ) 2
    rw [norm_sphereCylinderInclusion]
    exact ⟨by linarith [p.2.2.1], by linarith [p.2.2.2]⟩
  exact radialRead_smooth.comp hCoord hAnnulus

open DifferentialGeometry.Manifold.RegularLevel

private abbrev hostMorseModel :=
  (𝓡 4).transContinuousLinearEquiv (morseModelEuclideanEquiv 3).symm

private abbrev exteriorSublevel := {x : A.host.Carrier // T.definingFunction x ≤ 0}

private theorem smoothDefiningMorse : ContMDiff hostMorseModel 𝓘(ℝ, ℝ) ∞ T.definingFunction :=
  ((morseModelEuclideanEquiv 3).symm.contMDiff_transContinuousLinearEquiv_left).mpr T.definingFunction_smooth

private theorem definingMorseDeriv_ne_zero (x : A.host.Carrier) (hx : T.definingFunction x = 0) :
    mfderiv hostMorseModel 𝓘(ℝ, ℝ) T.definingFunction x ≠ 0 := by
  intro hc
  exact T.definingFunction_regular x hx ((isCriticalPointAt_transContinuousLinearEquiv_iff
    (𝓡 4) (morseModelEuclideanEquiv 3).symm T.definingFunction x).mp hc)

@[instance_reducible] private def sublevelMorseCharts : ChartedSpace (MorseHalfSpace 3) T.exteriorSublevel :=
  sublevelChartedSpace hostMorseModel T.smoothDefiningMorse T.definingMorseDeriv_ne_zero

private theorem sublevelMorseManifold : letI := T.sublevelMorseCharts
    IsManifold (morseModelWithCornersHalfSpace 3) ∞ T.exteriorSublevel :=
  sublevelIsManifold hostMorseModel T.smoothDefiningMorse T.definingMorseDeriv_ne_zero

@[instance_reducible] private def sublevelEuclideanCharts : ChartedSpace (EuclideanHalfSpace 4) T.exteriorSublevel :=
  letI := T.sublevelMorseCharts
  ChartedSpace.transHomeomorph (morseHalfSpaceEuclideanHomeomorph 3)

private theorem sublevelEuclideanManifold : letI := T.sublevelEuclideanCharts
    IsManifold (𝓡∂ 4) ∞ T.exteriorSublevel := by
  let := T.sublevelMorseCharts
  let := T.sublevelMorseManifold
  exact morseHalfSpaceEuclideanHomeomorph_isManifold

private def sublevelEuclideanChange :
    letI := T.sublevelMorseCharts
    letI := T.sublevelEuclideanCharts
    T.exteriorSublevel ≃ₘ⟮morseModelWithCornersHalfSpace 3, 𝓡∂ 4⟯ T.exteriorSublevel := by
  letI := T.sublevelMorseCharts
  letI := T.sublevelEuclideanCharts
  exact (ContinuousLinearEquiv.toTransContinuousLinearEquiv
    (morseModelWithCornersHalfSpace 3) T.exteriorSublevel (morseModelEuclideanEquiv 3)).trans
    (ChartedSpace.transHomeomorphDiffeomorph
      ((morseModelWithCornersHalfSpace 3).transContinuousLinearEquiv (morseModelEuclideanEquiv 3))
      (𝓡∂ 4) (morseHalfSpaceEuclideanHomeomorph 3) (fun _ => rfl) ∞)

private def exteriorToSublevel : T.exterior ≃ₜ T.exteriorSublevel :=
  Homeomorph.setCongr T.sublevel_eq_exterior.symm

/-- A fixed regular-sublevel half-space atlas on the actual compact exterior. -/
@[instance_reducible] def intrinsicExteriorCharts : ChartedSpace (EuclideanHalfSpace 4) T.exterior :=
  letI := T.sublevelEuclideanCharts
  DifferentialGeometry.Manifold.Homeomorph.pullbackChartedSpace T.exteriorToSublevel

theorem intrinsicExterior_isManifold : letI := T.intrinsicExteriorCharts
    IsManifold (𝓡∂ 4) ∞ T.exterior := by
  let := T.sublevelEuclideanCharts
  let := T.sublevelEuclideanManifold
  exact DifferentialGeometry.Manifold.Homeomorph.instIsManifoldPullback T.exteriorToSublevel

private def toMorseSublevel : letI := T.intrinsicExteriorCharts
    letI := T.sublevelMorseCharts
    T.exterior ≃ₘ⟮𝓡∂ 4, morseModelWithCornersHalfSpace 3⟯ T.exteriorSublevel := by
  letI := T.intrinsicExteriorCharts
  letI := T.sublevelMorseCharts
  letI := T.sublevelEuclideanCharts
  letI := T.sublevelEuclideanManifold
  exact (DifferentialGeometry.Manifold.Homeomorph.pullbackDiffeomorph (I := 𝓡∂ 4) (n := ∞)
    T.exteriorToSublevel).trans T.sublevelEuclideanChange.symm

private theorem toMorseSublevel_val (x : T.exterior) : letI := T.intrinsicExteriorCharts
    letI := T.sublevelMorseCharts
    (T.toMorseSublevel x).val = x.val := rfl

/-- The inclusion of the intrinsic exterior into the original smooth host. -/
theorem intrinsicExterior_inclusion_smooth : letI := T.intrinsicExteriorCharts
    ContMDiff (𝓡∂ 4) (𝓡 4) ∞ (Subtype.val : T.exterior → A.host.Carrier) := by
  let := T.intrinsicExteriorCharts
  let := T.sublevelMorseCharts
  have h := (contMDiff_sublevel_inclusion hostMorseModel T.smoothDefiningMorse
    T.definingMorseDeriv_ne_zero).comp T.toMorseSublevel.contMDiff
  exact (((morseModelEuclideanEquiv 3).symm.contMDiff_transContinuousLinearEquiv_right).mp h).congr
    T.toMorseSublevel_val

/-- The parametrized collar itself is smooth into the intrinsic exterior. -/
theorem intrinsicExterior_collar_smooth : letI := T.intrinsicExteriorCharts
    ContMDiff exteriorCollarModel (𝓡∂ 4) ∞ T.collar := by
  let := T.intrinsicExteriorCharts
  let := T.sublevelMorseCharts
  let g : Cap.Boundary × unitInterval → T.exteriorSublevel := T.toMorseSublevel ∘ T.collar
  have hg : ContMDiff exteriorCollarModel (morseModelWithCornersHalfSpace 3) ∞ g := by
    apply (contMDiff_sublevel_iff hostMorseModel exteriorCollarModel T.smoothDefiningMorse
      T.definingMorseDeriv_ne_zero (n := ∞) le_rfl).mpr
    apply ((morseModelEuclideanEquiv 3).symm.contMDiff_transContinuousLinearEquiv_right).mpr
    exact T.collar_smooth.congr fun p => (T.toMorseSublevel_val (T.collar p)).symm
  simpa only [g, Function.comp_def, Diffeomorph.symm_apply_apply] using T.toMorseSublevel.symm.contMDiff.comp hg

/-- The radial inverse is smooth throughout the closed annulus in the same
intrinsic half-space atlas. -/
theorem intrinsicExterior_collarInverse_smooth : letI := T.intrinsicExteriorCharts
    ContMDiffOn (𝓡∂ 4) exteriorCollarModel ∞ T.exteriorCollarInverse (range T.collar) := by
  let := T.intrinsicExteriorCharts
  exact T.exteriorCollarInverse_smooth_of_inclusion T.intrinsicExterior_inclusion_smooth

/-- The boundary in the atlas used for collar smoothness is exactly the rim. -/
theorem intrinsicExterior_boundary_iff (x : T.exterior) : letI := T.intrinsicExteriorCharts
    (𝓡∂ 4).IsBoundaryPoint x ↔ x.1 ∈ range (fun q => (T.rim q : A.host.Carrier)) := by
  let := T.intrinsicExteriorCharts
  let := T.sublevelMorseCharts
  let := T.sublevelMorseManifold
  have h := (T.toMorseSublevel.isLocalDiffeomorph x).isBoundaryPoint_iff (by simp : (∞ : ℕ∞ω) ≠ 0)
  have hh := sublevelBoundary_iff hostMorseModel T.smoothDefiningMorse T.definingMorseDeriv_ne_zero
    (T.toMorseSublevel x)
  rw [T.toMorseSublevel_val x] at hh
  exact h.trans (hh.trans (show T.definingFunction x.1 = 0 ↔
    x.1 ∈ range (fun q => (T.rim q : A.host.Carrier)) from Iff.of_eq (congrArg (fun s : Set A.host.Carrier => x.1 ∈ s)
    T.zeroLevel_eq_rim)))

/-- In the parametrized collar the exterior boundary is precisely the
initial interval end. -/
theorem intrinsicExterior_collar_boundary_iff (p : Cap.Boundary) (t : unitInterval) :
    letI := T.intrinsicExteriorCharts
    (𝓡∂ 4).IsBoundaryPoint (T.collar (p, t)) ↔ t = 0 := by
  let := T.intrinsicExteriorCharts
  rw [T.intrinsicExterior_boundary_iff]
  constructor
  · rintro ⟨q, h⟩
    have he : T.collar (q, 0) = T.collar (p, t) := Subtype.ext h
    exact (congrArg Prod.snd (T.collar_closedEmbedding.injective he)).symm
  · rintro rfl
    exact ⟨p, rfl⟩

/-- The half-open collar interval, with the attaching end included. -/
def exteriorCollarDomain : TopologicalSpace.Opens (Cap.Boundary × unitInterval) :=
  ⟨{q | (q.2 : ℝ) < 1}, isOpen_lt (continuous_subtype_val.comp continuous_snd) continuous_const⟩

/-- The relative open neighborhood of the rim swept out by the given collar. -/
def exteriorCollarNeighborhood : TopologicalSpace.Opens T.exterior :=
  ⟨T.collar '' (exteriorCollarDomain : Set (Cap.Boundary × unitInterval)), T.isOpen_collar_neighborhood⟩

/-- The given collar, restricted to the half-open interval, is a smooth
diffeomorphism onto its open neighborhood of the rim. -/
def intrinsicExterior_collarDiffeomorph : letI := T.intrinsicExteriorCharts
    exteriorCollarDomain ≃ₘ⟮exteriorCollarModel, 𝓡∂ 4⟯ T.exteriorCollarNeighborhood := by
  letI := T.intrinsicExteriorCharts
  letI := T.intrinsicExterior_isManifold
  let collarMap : exteriorCollarDomain → T.exteriorCollarNeighborhood :=
    fun p => ⟨T.collar p.1, ⟨p.1, p.2, rfl⟩⟩
  have hInverse (x : T.exteriorCollarNeighborhood) : T.exteriorCollarInverse x.1 ∈ exteriorCollarDomain := by
    obtain ⟨p, hp, h⟩ := x.2
    rw [← h, T.exteriorCollarInverse_left]
    exact hp
  have hRange (x : T.exteriorCollarNeighborhood) : x.1 ∈ range T.collar := by
    obtain ⟨p, _, h⟩ := x.2
    exact ⟨p, h⟩
  let inverseMap : T.exteriorCollarNeighborhood → exteriorCollarDomain :=
    fun x => ⟨T.exteriorCollarInverse x.1, hInverse x⟩
  exact {
    toFun := collarMap
    invFun := inverseMap
    left_inv := fun p => Subtype.ext (T.exteriorCollarInverse_left p.1)
    right_inv := fun x => Subtype.ext (T.exteriorCollarInverse_right (hRange x))
    contMDiff_toFun := (ContMDiff.subtypeVal_comp_iff T.exteriorCollarNeighborhood collarMap).mp
      (T.intrinsicExterior_collar_smooth.comp contMDiff_subtype_val)
    contMDiff_invFun := (ContMDiff.subtypeVal_comp_iff exteriorCollarDomain inverseMap).mp
      (T.intrinsicExterior_collarInverse_smooth.comp_contMDiff contMDiff_subtype_val hRange) }

@[simp] theorem intrinsicExterior_collarDiffeomorph_apply (p : exteriorCollarDomain) :
    letI := T.intrinsicExteriorCharts
    (T.intrinsicExterior_collarDiffeomorph p).val = T.collar p.val := rfl

@[simp] theorem intrinsicExterior_collarDiffeomorph_symm_apply (x : T.exteriorCollarNeighborhood) :
    letI := T.intrinsicExteriorCharts
    (T.intrinsicExterior_collarDiffeomorph.symm x).val = T.exteriorCollarInverse x.val := rfl

end SmoothPoincare.Master3.CircleExterior.Chart
