import SmoothPoincare.Master3.ClosingCapChart
import SmoothPoincare.Master3.CircleClosingCover
import SmoothPoincare.Master3.CapBoundary
import DifferentialGeometry.Topology.Homology.SphereEuler
import DifferentialGeometry.Topology.Homology.ClosedManifold

/-!
# Invariants of the marked circle closing

Prepared for Edward B. Baker III, 4 December 2026 (America/New_York), with
OpenAI Codex. Serving model and reasoning effort are unavailable. Inputs are
§3 of the third master at `0903a26a`, the concrete `CircleClosing` quotient,
Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49` and DifferentialGeometry
`788efe978944`.
-/

set_option autoImplicit false

noncomputable section

open CategoryTheory CategoryTheory.Limits AlgebraicTopology
open DifferentialGeometry.Topology DifferentialGeometry.Topology.Manifold DifferentialGeometry.Homology Set
open scoped ContinuousMap Manifold ContDiff

namespace SmoothPoincare.Master3.CircleExterior.Chart

variable {A : SpinCase} (T : Chart A)

/-- The circle on the actual exterior rim at a chosen unit normal. -/
def rimCircle (p : SphereTwo) : C(Circle, T.exterior) :=
  T.rim.comp ((ContinuousMap.id Circle).prodMk (.const _ p))

/-- A radial push-off in the host tube, using the original marked parameter. -/
def pushOffCircle (r : ℝ) (p : SphereTwo) : C(Circle, A.host.Carrier) :=
  T.param.comp ((ContinuousMap.id Circle).prodMk (.const _ (r • (p : Normal))))

/-- The radial push-off and the original marked core are freely homotopic. -/
def corePushOffHomotopy (r : ℝ) (p : SphereTwo) :
    ContinuousMap.Homotopy T.coreCircle (T.pushOffCircle r p) where
  toFun q := T.param (q.2, ((q.1 : ℝ) * r) • (p : Normal))
  continuous_toFun := by
    apply T.param.continuous.comp
    fun_prop
  map_zero_left z := by
    change T.param (z, (0 * r) • (p : Normal)) = T.param (z, 0)
    rw [zero_mul, zero_smul]
  map_one_left z := by
    change T.param (z, (1 * r) • (p : Normal)) = T.param (z, r • (p : Normal))
    rw [one_mul]

/-- At radius one the push-off is the actual exterior rim circle. -/
theorem pushOffCircle_one (p : SphereTwo) : T.pushOffCircle 1 p =
    (⟨Subtype.val, continuous_subtype_val⟩ : C(T.exterior, A.host.Carrier)).comp (T.rimCircle p) := by
  ext z
  change T.param (z, (1 : ℝ) • (p : Normal)) = (T.rim (z, p) : A.host.Carrier)
  rw [one_smul, rim_apply]

/-- The specified host marking is carried by the core endpoint of the radial homotopy. -/
theorem marks_coreCircle : A.marksCircle T.coreCircle := T.marked

/-- The radial path at the basepoint gives the based change of the marked
circle. This identity holds for every class of the parameter circle. -/
theorem corePushOff_transport (r : ℝ) (p : SphereTwo) (g : FundamentalGroup Circle (1 : Circle)) :
    FundamentalGroup.fundamentalGroupMulEquivOfPath ((T.corePushOffHomotopy r p).evalAt 1)
      (FundamentalGroup.map T.coreCircle 1 g) = FundamentalGroup.map (T.pushOffCircle r p) 1 g := by
  let H := T.corePushOffHomotopy r p
  let e : FundamentalGroupoid.mk (T.coreCircle 1) ≅ FundamentalGroupoid.mk (T.pushOffCircle r p 1) :=
    (Groupoid.isoEquivHom _ _).symm (Path.Homotopic.Quotient.mk (H.evalAt 1))
  have h := (FundamentalGroupoidFunctor.homotopicMapsNatIso H).naturality (FundamentalGroup.toArrow g)
  change FundamentalGroup.toArrow (FundamentalGroup.map T.coreCircle 1 g) ≫ e.hom =
    e.hom ≫ FundamentalGroup.toArrow (FundamentalGroup.map (T.pushOffCircle r p) 1 g) at h
  change e.conj (FundamentalGroup.map T.coreCircle 1 g) = _
  rw [Iso.conj_apply, h, ← Category.assoc, Iso.inv_hom_id, Category.id_comp]

/-- The pushed-off circle class in the actual host, based at its marked parameter. -/
def pushOffClass (r : ℝ) (p : SphereTwo) :
    FundamentalGroup A.host.Carrier (T.pushOffCircle r p 1) :=
  FundamentalGroup.map (T.pushOffCircle r p) 1
    (fundamentalGroupCircleEquivInt.symm (Multiplicative.ofAdd (1 : ℤ)))

private theorem normalClosure_eq_top_of_mulEquiv {G H : Type} [Group G] [Group H]
    (e : G ≃* H) {g : G} (h : Subgroup.normalClosure {g} = ⊤) : Subgroup.normalClosure {e g} = ⊤ := by
  have he := Subgroup.map_normalClosure {g} e.toMonoidHom e.surjective
  rw [h, Subgroup.map_top_of_surjective _ e.surjective, Set.image_singleton] at he
  exact he.symm

/-- Every chosen radial push-off normally generates in the host because the
specified core represents the marked weight orbit. -/
theorem pushOffClass_normallyGenerates (r : ℝ) (p : SphereTwo) :
    Subgroup.normalClosure {T.pushOffClass r p} = ⊤ := by
  let g := FundamentalGroup.map T.coreCircle 1
    (fundamentalGroupCircleEquivInt.symm (Multiplicative.ofAdd (1 : ℤ)))
  obtain ⟨basePath, hWeight⟩ := T.marks_coreCircle
  let e := FundamentalGroup.fundamentalGroupMulEquivOfPath basePath
  have hBase : Subgroup.normalClosure {e g} = ⊤ := A.normalClosure_eq_top_of_mem_weight hWeight
  have hCore : Subgroup.normalClosure {g} = ⊤ := by
    simpa only [MulEquiv.symm_apply_apply] using normalClosure_eq_top_of_mulEquiv e.symm hBase
  rw [pushOffClass, ← T.corePushOff_transport]
  exact normalClosure_eq_top_of_mulEquiv _ hCore

/-- The cap and its centre sphere have the same homotopy type. -/
def capHomotopyEquivSphere : Cap.Body ≃ₕ SphereTwo := by
  let : ContractibleSpace Cap.Disk := Metric.contractibleSpace_closedBall (by norm_num)
  exact ((ContractibleSpace.hequiv_unit Cap.Disk).some.prodCongr
    (ContinuousMap.HomotopyEquiv.refl SphereTwo)).trans
    (Homeomorph.uniqueProd Unit SphereTwo).toHomotopyEquiv

/-- The removed tube has the homotopy type of its circle factor. -/
def tubeHomotopyEquivCircle : TubeBody ≃ₕ Circle := by
  let : ContractibleSpace (Metric.closedBall (0 : Normal) 1) :=
    Metric.contractibleSpace_closedBall (by norm_num)
  exact ((ContinuousMap.HomotopyEquiv.refl Circle).prodCongr
    (ContractibleSpace.hequiv_unit (Metric.closedBall (0 : Normal) 1)).some).trans
    (Homeomorph.prodUnique Circle Unit).toHomotopyEquiv

theorem simplyConnectedSpace_cap : SimplyConnectedSpace Cap.Body :=
  capHomotopyEquivSphere.simplyConnectedSpace

theorem finiteHomologyType_cap : finiteHomologyType ℚ (TopCat.of Cap.Body) :=
  (finiteHomologyType_iff_of_homotopyEquiv ℚ capHomotopyEquivSphere).mpr
    (finiteHomologyType_euclideanSphere ℚ 2)

theorem finiteHomologyType_tube : finiteHomologyType ℚ (TopCat.of TubeBody) :=
  (finiteHomologyType_iff_of_homotopyEquiv ℚ
    (tubeHomotopyEquivCircle.trans circleSphereOneHomeomorph.toHomotopyEquiv)).mpr
    (finiteHomologyType_euclideanSphere ℚ 1)

theorem eulerChar_cap : eulerChar ℚ (TopCat.of Cap.Body) = 2 := by
  rw [eulerChar_eq_of_homotopyEquiv ℚ (X := TopCat.of Cap.Body) (Y := TopCat.of SphereTwo)
    capHomotopyEquivSphere]
  exact eulerChar_euclideanSphere ℚ 2

theorem eulerChar_tube : eulerChar ℚ (TopCat.of TubeBody) = 0 := by
  rw [eulerChar_eq_of_homotopyEquiv ℚ (X := TopCat.of TubeBody)
    (Y := TopCat.of (Metric.sphere (0 : EuclideanSpace ℝ (Fin 2)) 1))
    (tubeHomotopyEquivCircle.trans circleSphereOneHomeomorph.toHomotopyEquiv)]
  exact eulerChar_euclideanSphere ℚ 1

private local instance sphereTwoDimension :
    Fact (Module.finrank ℝ Normal = 2 + 1) := ⟨by simp⟩

theorem finiteHomologyType_rim : finiteHomologyType ℚ (TopCat.of Cap.Boundary) :=
  finiteHomologyType_of_compact_boundaryless_manifold ((𝓡 1).prod (𝓡 2)) ℚ

/-- An open cover equipped with the three homotopy identifications needed for
Mayer–Vietoris on a filling. -/
structure FillingCover (X E B : Type) [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace B] where
  exteriorSide : Set X
  fillingSide : Set X
  exterior_open : IsOpen exteriorSide
  filling_open : IsOpen fillingSide
  cover : exteriorSide ∪ fillingSide = univ
  exterior_equiv : exteriorSide ≃ₕ E
  filling_equiv : fillingSide ≃ₕ B
  rim_equiv : (↑(exteriorSide ∩ fillingSide)) ≃ₕ Cap.Boundary

/-- Mayer–Vietoris computes the Euler characteristic from the two identified
pieces and their common rim. -/
theorem FillingCover.eulerChar {X E B : Type} [TopologicalSpace X] [TopologicalSpace E]
    [TopologicalSpace B] (C : FillingCover X E B)
    (hE : finiteHomologyType ℚ (TopCat.of E)) (hB : finiteHomologyType ℚ (TopCat.of B)) :
    eulerChar ℚ (TopCat.of X) =
      eulerChar ℚ (TopCat.of E) + eulerChar ℚ (TopCat.of B) - eulerChar ℚ (TopCat.of Cap.Boundary) := by
  have h := eulerChar_openCover (TopCat.of X) C.exteriorSide C.fillingSide ℚ
    C.exterior_open C.filling_open C.cover
    ((finiteHomologyType_iff_of_homotopyEquiv ℚ C.exterior_equiv).mpr hE)
    ((finiteHomologyType_iff_of_homotopyEquiv ℚ C.filling_equiv).mpr hB)
    ((finiteHomologyType_iff_of_homotopyEquiv ℚ C.rim_equiv).mpr finiteHomologyType_rim)
  rw [eulerChar_eq_of_homotopyEquiv ℚ (X := TopCat.of C.exteriorSide) (Y := TopCat.of E)
    C.exterior_equiv, eulerChar_eq_of_homotopyEquiv ℚ (X := TopCat.of C.fillingSide) (Y := TopCat.of B)
    C.filling_equiv, eulerChar_eq_of_homotopyEquiv ℚ (X := TopCat.of (↑(C.exteriorSide ∩ C.fillingSide) : Type))
    (Y := TopCat.of Cap.Boundary) C.rim_equiv] at h
  exact h

private theorem FillingCover.finiteHomologyType_exterior {X E B : Type}
    [TopologicalSpace X] [TopologicalSpace E] [TopologicalSpace B] (C : FillingCover X E B)
    (hX : finiteHomologyType ℚ (TopCat.of X)) (hB : finiteHomologyType ℚ (TopCat.of B)) :
    finiteHomologyType ℚ (TopCat.of E) := by
  let Y := TopCat.of X
  let U : Set Y := C.exteriorSide
  let V : Set Y := C.fillingSide
  let R := ModuleCat.of ℚ ℚ
  let q := smallChainMap Y (twoSetFamily Y U V) R
  let : QuasiIso q := quasiIso_smallChainMap Y _ _ (fun b => by
    cases b
    · exact C.filling_open
    · exact C.exterior_open) (fun x => by
    have hx : x ∈ U ∪ V := C.cover.symm ▸ mem_univ x
    rcases hx with hx | hx
    · exact ⟨true, hx⟩
    · exact ⟨false, hx⟩)
  let S := subspaceSmallShortComplex Y U V R
  have hSmall : DifferentialGeometry.HomologicalComplex.finiteHomologyType S.X₃ :=
    (DifferentialGeometry.HomologicalComplex.finiteHomologyType_iff_of_quasiIso q).mpr hX
  have hRim : DifferentialGeometry.HomologicalComplex.finiteHomologyType S.X₁ :=
    (finiteHomologyType_iff_of_homotopyEquiv ℚ C.rim_equiv).mpr finiteHomologyType_rim
  have hPair := DifferentialGeometry.HomologicalComplex.finiteHomologyType_middle S
    (subspaceSmallShortExact Y U V R) hRim hSmall
  let K := (TopCat.toSSet.obj (TopCat.of U)).chainComplex R
  let L := (TopCat.toSSet.obj (TopCat.of V)).chainComplex R
  let split := ShortComplex.mk (biprod.inl : K ⟶ K ⊞ L) biprod.snd (by simp)
  have hRight : DifferentialGeometry.HomologicalComplex.finiteHomologyType split.X₃ :=
    (finiteHomologyType_iff_of_homotopyEquiv ℚ C.filling_equiv).mpr hB
  have hLeft : finiteHomologyType ℚ (TopCat.of U) :=
    DifferentialGeometry.HomologicalComplex.finiteHomologyType_first split
      (ShortComplex.Splitting.ofHasBinaryBiproduct K L).shortExact hPair hRight
  exact (finiteHomologyType_iff_of_homotopyEquiv ℚ C.exterior_equiv).mp hLeft

/-- The cap closing increases rational Euler characteristic by two once the
closing and the original host have their collared open-cover identifications. -/
theorem eulerChar_closing_of_fillingCovers (h : Cap.Boundary ≃ₜ Cap.Boundary)
    {E : Type} [TopologicalSpace E]
    (closingCover : FillingCover (T.Closing h) E Cap.Body)
    (hostCover : FillingCover A.host.Carrier E TubeBody) :
    eulerChar ℚ (TopCat.of (T.Closing h)) = eulerChar ℚ (TopCat.of A.host.Carrier) + 2 := by
  have hHost : finiteHomologyType ℚ (TopCat.of A.host.Carrier) :=
    finiteHomologyType_of_compact_boundaryless_manifold (𝓡 4) ℚ
  have hExterior := hostCover.finiteHomologyType_exterior hHost finiteHomologyType_tube
  rw [closingCover.eulerChar hExterior finiteHomologyType_cap,
    hostCover.eulerChar hExterior finiteHomologyType_tube, eulerChar_cap, eulerChar_tube]
  omega

/-- The host-side open tube, taken to the same outer radius as the extended cap. -/
abbrev OpenTube := Circle × Metric.ball (0 : Normal) 2

def openTube : C(OpenTube, A.host.Carrier) :=
  T.param.comp ((ContinuousMap.id Circle).prodMap ⟨Subtype.val, continuous_subtype_val⟩)

theorem openTube_openEmbedding : Topology.IsOpenEmbedding T.openTube :=
  T.openEmbedding.comp (.prodMap .id Metric.isOpen_ball.isOpenEmbedding_subtypeVal)

theorem range_openTube : range T.openTube = T.param '' {q : Model | ‖q.2‖ < 2} := by
  ext x
  constructor
  · rintro ⟨⟨z,v⟩,rfl⟩
    exact ⟨(z,v), mem_ball_zero_iff.mp v.2, rfl⟩
  · rintro ⟨⟨z,v⟩,hv,rfl⟩
    exact ⟨(z,⟨v,mem_ball_zero_iff.mpr hv⟩),rfl⟩

private theorem outside_union_openTube : (T.outside : Set A.host.Carrier) ∪ range T.openTube = univ := by
  apply eq_univ_of_forall
  intro x
  by_cases hx : x ∈ T.outside
  · exact Or.inl hx
  · right
    change ¬ x ∉ range T.tubeInHost at hx
    obtain ⟨⟨z,v⟩,rfl⟩ := not_not.mp hx
    exact ⟨(z,⟨v,mem_ball_zero_iff.mpr ((mem_closedBall_zero_iff.mp v.2).trans_lt (by norm_num))⟩),rfl⟩

/-- The common overlap parameter is the original rim product times the
strictly interior radial interval. -/
abbrev OpenBand := Cap.Boundary × Ioo (0 : ℝ) 1

private def bandTime : C(Ioo (0 : ℝ) 1, unitInterval) :=
  ⟨fun t => ⟨t, t.2.1.le, t.2.2.le⟩, continuous_subtype_val.subtype_mk _⟩

def openBand : C(OpenBand, T.exterior) :=
  T.collar.comp ((ContinuousMap.id Cap.Boundary).prodMap bandTime)

private theorem openBand_isEmbedding : Topology.IsEmbedding T.openBand := by
  have ht : Topology.IsEmbedding bandTime :=
    (Topology.IsEmbedding.subtypeVal (p := fun t : ℝ => t ∈ Ioo (0 : ℝ) 1)).codRestrict unitInterval
      (fun t => ⟨t.2.1.le, t.2.2.le⟩)
  exact T.collar_closedEmbedding.isEmbedding.comp (.prodMap .id ht)

private theorem collar_mem_outside (q : Cap.Boundary) (t : unitInterval) :
    (T.collar (q,t) : A.host.Carrier) ∈ T.outside ↔ 0 < (t : ℝ) := by
  rw [T.collar_apply, T.param_mem_outside]
  change 1 < ‖sphereCylinderInclusion (q.2,t)‖ ↔ _
  rw [norm_sphereCylinderInclusion]
  constructor <;> intro ht <;> linarith

private def hostBand : C(OpenBand, A.host.Carrier) :=
  (⟨Subtype.val, continuous_subtype_val⟩ : C(T.exterior, A.host.Carrier)).comp T.openBand

private theorem range_hostBand : range T.hostBand = (T.outside : Set A.host.Carrier) ∩ range T.openTube := by
  ext x
  constructor
  · rintro ⟨⟨q,t⟩,rfl⟩
    refine ⟨(T.collar_mem_outside q (bandTime t)).mpr t.2.1, ?_⟩
    rw [T.range_openTube]
    exact (T.collar_neighborhood.subset ⟨(q,bandTime t),t.2.2,rfl⟩ :
      T.collar (q,bandTime t) ∈ Subtype.val ⁻¹' (T.param '' {q : Model | ‖q.2‖ < 2}))
  · intro hx
    have hExterior : x ∈ T.exterior := by
      obtain ⟨⟨z,v⟩,rfl⟩ := hx.2
      exact (T.param_mem_exterior _).mpr (le_of_lt ((T.param_mem_outside _).mp hx.1))
    have hCollar : (⟨x,hExterior⟩ : T.exterior) ∈ T.collar '' {q | (q.2 : ℝ) < 1} := by
      rw [T.collar_neighborhood]
      exact T.range_openTube.subset hx.2
    obtain ⟨⟨q,t⟩,ht,e⟩ := hCollar
    have ht0 := (T.collar_mem_outside q t).mp (congrArg Subtype.val e ▸ hx.1)
    exact ⟨(q,⟨t,ht0,ht⟩),congrArg Subtype.val e⟩

private theorem range_closingBand (h : Cap.Boundary ≃ₜ Cap.Boundary) :
    range ((T.exteriorMap h).comp T.openBand) = range (T.openExterior h) ∩ range (T.openCap h) := by
  ext x
  constructor
  · rintro ⟨⟨q,t⟩,rfl⟩
    constructor
    · exact ⟨⟨(T.collar (q,bandTime t) : A.host.Carrier), (T.collar_mem_outside q (bandTime t)).mpr t.2.1⟩,rfl⟩
    · rw [T.range_openCap h]
      exact Or.inr ⟨T.collar (q,bandTime t),⟨(q,bandTime t),t.2.2,rfl⟩,rfl⟩
  · intro hx
    have hCap : x ∉ range (T.capMap h) := (T.range_openExterior h).subset hx.1
    rcases (T.range_openCap h).subset hx.2 with hc | ⟨_,⟨⟨q,t⟩,ht,rfl⟩,e⟩
    · exact (hCap hc).elim
    · obtain ⟨u,hu⟩ := hx.1
      have hu' : T.exteriorMap h (⟨u.1,_⟩ : T.exterior) = x := hu
      have he : (T.collar (q,t) : A.host.Carrier) = u.1 :=
        congrArg Subtype.val ((T.exterior_closedEmbedding h).injective (e.trans hu'.symm))
      have ht0 := (T.collar_mem_outside q t).mp (he ▸ u.2)
      exact ⟨(q,⟨t,ht0,ht⟩),e⟩

private def hostBandHomeomorph : OpenBand ≃ₜ (↑((T.outside : Set A.host.Carrier) ∩ range T.openTube) : Type) :=
  (Topology.IsEmbedding.subtypeVal.comp T.openBand_isEmbedding).toHomeomorph.trans
    (Homeomorph.setCongr T.range_hostBand)

private def closingBandHomeomorph (h : Cap.Boundary ≃ₜ Cap.Boundary) :
    OpenBand ≃ₜ (↑(range (T.openExterior h) ∩ range (T.openCap h)) : Type) :=
  ((T.exterior_closedEmbedding h).isEmbedding.comp T.openBand_isEmbedding).toHomeomorph.trans
    (Homeomorph.setCongr (T.range_closingBand h))

private def openBand_equiv_rim : OpenBand ≃ₕ Cap.Boundary := by
  let : ContractibleSpace (Ioo (0 : ℝ) 1) :=
    (convex_Ioo (0:ℝ) 1).contractibleSpace ⟨1/2, by norm_num, by norm_num⟩
  exact ((ContinuousMap.HomotopyEquiv.refl Cap.Boundary).prodCongr
    (ContractibleSpace.hequiv_unit _).some).trans (Homeomorph.prodUnique _ Unit).toHomotopyEquiv

private def openCap_equiv_cap : OpenBody ≃ₕ Cap.Body := by
  let : ContractibleSpace (Metric.ball (0 : ℂ) 2) := Metric.contractibleSpace_ball (by norm_num)
  exact (((ContractibleSpace.hequiv_unit _).some.prodCongr (ContinuousMap.HomotopyEquiv.refl SphereTwo)).trans
    (Homeomorph.uniqueProd Unit SphereTwo).toHomotopyEquiv).trans capHomotopyEquivSphere.symm

private def openTube_equiv_tube : OpenTube ≃ₕ TubeBody := by
  let : ContractibleSpace (Metric.ball (0 : Normal) 2) := Metric.contractibleSpace_ball (by norm_num)
  exact (((ContinuousMap.HomotopyEquiv.refl Circle).prodCongr (ContractibleSpace.hequiv_unit _).some).trans
    (Homeomorph.prodUnique Circle Unit).toHomotopyEquiv).trans tubeHomotopyEquivCircle.symm

private def hostFillingCover : FillingCover A.host.Carrier T.outside TubeBody where
  exteriorSide := T.outside
  fillingSide := range T.openTube
  exterior_open := T.outside.isOpen
  filling_open := T.openTube_openEmbedding.isOpen_range
  cover := T.outside_union_openTube
  exterior_equiv := ContinuousMap.HomotopyEquiv.refl _
  filling_equiv := T.openTube_openEmbedding.isEmbedding.toHomeomorph.symm.toHomotopyEquiv.trans openTube_equiv_tube
  rim_equiv := T.hostBandHomeomorph.symm.toHomotopyEquiv.trans openBand_equiv_rim

private def closingFillingCover (h : Cap.Boundary ≃ₜ Cap.Boundary) : FillingCover (T.Closing h) T.outside Cap.Body where
  exteriorSide := range (T.openExterior h)
  fillingSide := range (T.openCap h)
  exterior_open := (T.openExterior_openEmbedding h).isOpen_range
  filling_open := (T.openCap_openEmbedding h).isOpen_range
  cover := T.open_patches_cover h
  exterior_equiv := (T.openExterior_openEmbedding h).isEmbedding.toHomeomorph.symm.toHomotopyEquiv
  filling_equiv := (T.openCap_openEmbedding h).isEmbedding.toHomeomorph.symm.toHomotopyEquiv.trans openCap_equiv_cap
  rim_equiv := (T.closingBandHomeomorph h).symm.toHomotopyEquiv.trans openBand_equiv_rim

/-- The particular closing of the chosen exterior has Euler characteristic
two more than its original host. -/
theorem eulerChar_closing (h : Cap.Boundary ≃ₜ Cap.Boundary) :
    eulerChar ℚ (TopCat.of (T.Closing h)) = eulerChar ℚ (TopCat.of A.host.Carrier) + 2 :=
  T.eulerChar_closing_of_fillingCovers h (T.closingFillingCover h) T.hostFillingCover

private theorem isConnected_left_of_openCover {X : Type} [TopologicalSpace X] [ConnectedSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) (hcover : U ∪ V = univ)
    (hUV : IsConnected (U ∩ V)) : IsConnected U := by
  refine ⟨hUV.1.mono inter_subset_left, isPreconnected_iff_subset_of_disjoint.mpr ?_⟩
  intro a b ha hb hBoth hDisjoint
  have subsetOne (a b : Set X) (ha : IsOpen a) (hb : IsOpen b) (hab : U ⊆ a ∪ b)
      (hd : U ∩ (a ∩ b) = ∅) (habU : U ∩ V ⊆ a) : U ⊆ a := by
    have hAll : (univ : Set X) ⊆ ((U ∩ a) ∪ V) ∪ (U ∩ b) := by
      intro x hx
      rcases hcover.symm.subset hx with hxu | hxv
      · rcases hab hxu with hxa | hxb
        · exact Or.inl (Or.inl ⟨hxu,hxa⟩)
        · exact Or.inr ⟨hxu,hxb⟩
      · exact Or.inl (Or.inr hxv)
    have hSep : (univ : Set X) ∩ (((U ∩ a) ∪ V) ∩ (U ∩ b)) = ∅ := by
      apply eq_empty_of_forall_notMem
      rintro x ⟨_, hl, hxU, hxb⟩
      rcases hl with ⟨_, hxa⟩ | hxV
      · exact hd.subset ⟨hxU,hxa,hxb⟩
      · exact hd.subset ⟨hxU,habU ⟨hxU,hxV⟩,hxb⟩
    rcases isPreconnected_iff_subset_of_disjoint.mp isPreconnected_univ _ _
      ((hU.inter ha).union hV) (hU.inter hb) hAll hSep with h | h
    · intro x hxU
      rcases h (mem_univ x) with ⟨_,hxa⟩ | hxV
      · exact hxa
      · exact habU ⟨hxU,hxV⟩
    · obtain ⟨x,hxU,hxV⟩ := hUV.1
      exact False.elim (hd.subset ⟨hxU, habU ⟨hxU,hxV⟩, (h (mem_univ x)).2⟩)
  rcases isPreconnected_iff_subset_of_disjoint.mp hUV.2 a b ha hb
      (inter_subset_left.trans hBoth) (by
        apply eq_empty_of_forall_notMem
        rintro x ⟨⟨hxU,_⟩,hxa,hxb⟩
        exact hDisjoint.subset ⟨hxU,hxa,hxb⟩) with h | h
  · exact Or.inl (subsetOne a b ha hb hBoth hDisjoint h)
  · exact Or.inr (subsetOne b a hb ha ((union_comm a b) ▸ hBoth)
      ((inter_comm a b) ▸ hDisjoint) h)

private theorem openBand_pathConnectedSpace : PathConnectedSpace OpenBand := by
  let : ContractibleSpace (Ioo (0 : ℝ) 1) :=
    (convex_Ioo (0:ℝ) 1).contractibleSpace ⟨1/2, by norm_num, by norm_num⟩
  infer_instance

/-- The common exterior open set is path connected. Its overlap with the
host tube is the connected rim product times an open interval. -/
theorem outside_pathConnectedSpace : PathConnectedSpace T.outside := by
  let : LocallyPathConnectedSpace A.host.Carrier :=
    ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 4)) A.host.Carrier
  let : PathConnectedSpace OpenBand := openBand_pathConnectedSpace
  let : PathConnectedSpace (↑((T.outside : Set A.host.Carrier) ∩ range T.openTube) : Type) :=
    T.hostBandHomeomorph.surjective.pathConnectedSpace T.hostBandHomeomorph.continuous
  have hOverlap := (isConnected_iff_connectedSpace).mpr
    (inferInstance : ConnectedSpace (↑((T.outside : Set A.host.Carrier) ∩ range T.openTube) : Type))
  exact isPathConnected_iff_pathConnectedSpace.mp (T.outside.isOpen.isConnected_iff_isPathConnected.mp
    (isConnected_left_of_openCover T.outside.isOpen T.openTube_openEmbedding.isOpen_range
      T.outside_union_openTube hOverlap))

open CircleClosingCover VanKampen

private theorem mapOfEq_comp_apply {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] (f : C(X,Y)) (g : C(Y,Z)) {x : X} {y : Y} {z : Z}
    (hf : f x = y) (hg : g y = z) (a : FundamentalGroup X x) :
    FundamentalGroup.mapOfEq g hg (FundamentalGroup.mapOfEq f hf a) =
      FundamentalGroup.mapOfEq (g.comp f) ((congrArg g hf).trans hg) a := by
  subst y
  subst z
  simp only [FundamentalGroup.mapOfEq_apply, Path.Homotopic.Quotient.cast_rfl_rfl,
    Path.Homotopic.Quotient.map_comp]

private theorem mapOfEq_rfl_apply {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : C(X,Y)) (x : X) (a : FundamentalGroup X x) :
    FundamentalGroup.mapOfEq f (show f x = f x from rfl) a = FundamentalGroup.map f x a := by
  rw [FundamentalGroup.mapOfEq_apply, Path.Homotopic.Quotient.cast_rfl_rfl]
  rfl

private theorem mapOfEq_congr_apply {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f g : C(X,Y)} (he : f = g) {x : X} {y : Y} (hf : f x = y) (hg : g x = y)
    (a : FundamentalGroup X x) : FundamentalGroup.mapOfEq f hf a = FundamentalGroup.mapOfEq g hg a := by
  subst g
  rfl

private theorem map_comp_apply {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] (f : C(X,Y)) (g : C(Y,Z)) (x : X) (a : FundamentalGroup X x) :
    FundamentalGroup.map g (f x) (FundamentalGroup.map f x a) =
      FundamentalGroup.map (g.comp f) x a :=
  (Path.Homotopic.Quotient.map_comp (p := a)).symm

private theorem mapFst_bijective {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [SimplyConnectedSpace Y] (x : X) (y : Y) :
    Function.Bijective (FundamentalGroup.map (ContinuousMap.fst : C(X × Y, X)) (x,y)) := by
  let e := fundamentalGroupProdEquiv x y
  constructor
  · intro a b hab
    exact e.injective (Prod.ext hab (Subsingleton.elim _ _))
  · intro a
    exact ⟨e.symm (a,1), congrArg Prod.fst (e.apply_symm_apply (a,1))⟩

private def bandCircle (t : Ioo (0 : ℝ) 1) (p : SphereTwo) : C(Circle, OpenBand) :=
  ((ContinuousMap.id Circle).prodMk (.const _ p)).prodMk (.const _ t)

private def bandGenerator (t : Ioo (0 : ℝ) 1) (p : SphereTwo) :
    FundamentalGroup OpenBand ((1,p),t) :=
  FundamentalGroup.fromPath ⟦(Cap.coreMeridian p).prod (Path.refl t)⟧

private theorem bandGenerator_eq_map (t : Ioo (0 : ℝ) 1) (p : SphereTwo) :
    bandGenerator t p = FundamentalGroup.map (bandCircle t p) 1
      (fundamentalGroupCircleEquivInt.symm (Multiplicative.ofAdd (1 : ℤ))) := by
  rw [← show FundamentalGroup.fromPath ⟦normalTurnCirclePath⟧ =
      fundamentalGroupCircleEquivInt.symm (Multiplicative.ofAdd (1 : ℤ)) from
    fundamentalGroupCircleEquivInt.eq_symm_apply.mpr Cap.winding_normalTurn]
  rfl

private theorem bandGenerator_normallyGenerates (t : Ioo (0 : ℝ) 1) (p : SphereTwo) :
    Subgroup.normalClosure {bandGenerator t p} = ⊤ := by
  let : ContractibleSpace (Ioo (0 : ℝ) 1) :=
    (convex_Ioo (0:ℝ) 1).contractibleSpace ⟨1/2, by norm_num, by norm_num⟩
  let e := MulEquiv.ofBijective (FundamentalGroup.map ContinuousMap.fst (((1 : Circle),p),t))
    (mapFst_bijective (1,p) t)
  have hEg : e (bandGenerator t p) = circleFactorClass p := by
    exact (Path.Homotopic.projLeft_prod (.mk (Cap.coreMeridian p)) (.mk (Path.refl t))).trans
      (Cap.coreMeridian_class p)
  have h := normalClosure_eq_top_of_mulEquiv e.symm ((circleFactor_normallyGenerates_iff p).mpr
    (inferInstance : Subsingleton (FundamentalGroup SphereTwo p)))
  rwa [← hEg, MulEquiv.symm_apply_apply] at h

private def bandToOpenTube : C(OpenBand, OpenTube) where
  toFun b := (b.1.1, ⟨sphereCylinderInclusion (b.1.2,bandTime b.2),
    mem_ball_zero_iff.mpr (by
      rw [norm_sphereCylinderInclusion]
      change 1 + (b.2 : ℝ) < 2
      linarith [b.2.2.2])⟩)
  continuous_toFun := by
    refine (continuous_fst.comp continuous_fst).prodMk (Continuous.subtype_mk ?_ _)
    change Continuous (fun b : OpenBand => (1 + (b.2 : ℝ)) • (b.1.2 : Normal))
    fun_prop

private theorem bandToOpenTube_piOne_bijective (b : OpenBand) :
    Function.Bijective (FundamentalGroup.map bandToOpenTube b) := by
  let : ContractibleSpace (Ioo (0 : ℝ) 1) :=
    (convex_Ioo (0:ℝ) 1).contractibleSpace ⟨1/2, by norm_num, by norm_num⟩
  let : ContractibleSpace (Metric.ball (0 : Normal) 2) := Metric.contractibleSpace_ball (by norm_num)
  let fBand : C(OpenBand, Circle) := ContinuousMap.fst.comp ContinuousMap.fst
  have hBand : Function.Bijective (FundamentalGroup.map fBand b) := by
    have h₁ := mapFst_bijective b.1 b.2
    have h₂ := mapFst_bijective b.1.1 b.1.2
    have hMaps : (FundamentalGroup.map fBand b : FundamentalGroup OpenBand b → _) =
        (FundamentalGroup.map (ContinuousMap.fst : C(Cap.Boundary, Circle)) b.1) ∘
          (FundamentalGroup.map (ContinuousMap.fst : C(OpenBand, Cap.Boundary)) b) := by
      funext a
      exact (map_comp_apply (ContinuousMap.fst : C(OpenBand, Cap.Boundary))
        (ContinuousMap.fst : C(Cap.Boundary, Circle)) b a).symm
    rw [hMaps]
    exact h₂.comp h₁
  have hTube := mapFst_bijective (bandToOpenTube b).1 (bandToOpenTube b).2
  have hComp : ((FundamentalGroup.map ContinuousMap.fst (bandToOpenTube b)) : _ →* _) ∘
      (FundamentalGroup.map bandToOpenTube b) = FundamentalGroup.map fBand b := by
    funext a
    refine (map_comp_apply bandToOpenTube (ContinuousMap.fst : C(OpenTube, Circle)) b a).trans ?_
    refine Quotient.inductionOn a fun γ => ?_
    apply congrArg Path.Homotopic.Quotient.mk
    exact Path.ext (funext fun _ => rfl)
  exact (Function.Bijective.of_comp_iff' hTube _).mp (hComp.symm ▸ hBand)

/-- Based van Kampen on compatible filling covers. The shared left comparison
must take the overlap's normal generator to the radial push-off in the host,
allowing conjugacy and inversion of its marked class. -/
def fundamentalGroup_closing_of_fillingCovers (h : Cap.Boundary ≃ₜ Cap.Boundary)
    {E : Type} [TopologicalSpace E]
    (close : FillingCover (T.Closing h) E Cap.Body) (host : FillingCover A.host.Carrier E TubeBody)
    {x : T.Closing h} (hx : x ∈ close.exteriorSide ∩ close.fillingSide) (r : ℝ) (p : SphereTwo)
    (hy : T.pushOffCircle r p 1 ∈ host.exteriorSide ∩ host.fillingSide)
    [PathConnectedSpace close.exteriorSide]
    [PathConnectedSpace (↑(close.exteriorSide ∩ close.fillingSide) : Type)]
    [PathConnectedSpace host.exteriorSide] [PathConnectedSpace host.fillingSide]
    [PathConnectedSpace (↑(host.exteriorSide ∩ host.fillingSide) : Type)]
    (g : FundamentalGroup (↑(close.exteriorSide ∩ close.fillingSide) : Type)
      (overlapBasepoint _ _ x hx)) (hg : Subgroup.normalClosure {g} = ⊤)
    (eLeft : FundamentalGroup close.exteriorSide (leftBasepoint close.exteriorSide x hx.1) ≃*
      FundamentalGroup host.exteriorSide (leftBasepoint host.exteriorSide (T.pushOffCircle r p 1) hy.1))
    (hRight : Function.Bijective (fundamentalGroupInterToRight _ _ _ hy).hom)
    (hMark : (fundamentalGroupLeftToAmbient _ _ hy.1).hom
        (eLeft ((fundamentalGroupInterToLeft _ _ _ hx).hom g)) ∈
      conjugateOrInverseOrbit (T.pushOffClass r p)) :
    FundamentalGroup (T.Closing h) x ≃* FundamentalGroup A.host.Carrier (T.pushOffCircle r p 1) ⧸
      Subgroup.normalClosure {T.pushOffClass r p} := by
  let : SimplyConnectedSpace Cap.Body := simplyConnectedSpace_cap
  let : SimplyConnectedSpace close.fillingSide := close.filling_equiv.simplyConnectedSpace
  let eClose := fundamentalGroupMulEquivQuotientOfSimplyConnectedRight
    close.exterior_open close.filling_open close.cover hx g hg
  let eHost := fundamentalGroupMulEquivOfRightBijective host.exterior_open host.filling_open host.cover hy hRight
  let e := eLeft.trans eHost
  let a := (fundamentalGroupInterToLeft _ _ _ hx).hom g
  have hOrbit : e a ∈ conjugateOrInverseOrbit (T.pushOffClass r p) := hMark
  have hMap := Subgroup.map_normalClosure {a} e.toMonoidHom e.surjective
  rw [Set.image_singleton] at hMap
  exact eClose.trans (QuotientGroup.congr _ _ e
    (hMap.trans (normalClosure_singleton_eq_of_mem_orbit hOrbit)))

/-- A basepoint of the concrete closing on the overlap, at an interior
radial parameter. -/
def closingPushOffPoint (h : Cap.Boundary ≃ₜ Cap.Boundary) (t : Ioo (0 : ℝ) 1) (p : SphereTwo) :
    T.Closing h := T.exteriorMap h (T.openBand ((1,p),t))

set_option backward.isDefEq.respectTransparency false in
set_option maxHeartbeats 1200000 in
/-- The concrete closing kills precisely the normal closure of the class of
the marked circle. The overlap and left patch use the same radial circle in
the actual exterior on both sides of the comparison. -/
def fundamentalGroup_closing (h : Cap.Boundary ≃ₜ Cap.Boundary) (t : Ioo (0 : ℝ) 1) (p : SphereTwo) :
    FundamentalGroup (T.Closing h) (T.closingPushOffPoint h t p) ≃*
      FundamentalGroup A.host.Carrier (T.pushOffCircle (1 + (t : ℝ)) p 1) ⧸
        Subgroup.normalClosure {T.pushOffClass (1 + (t : ℝ)) p} := by
  let close := T.closingFillingCover h
  let host := T.hostFillingCover
  let x := T.closingPushOffPoint h t p
  let y := T.pushOffCircle (1 + (t : ℝ)) p 1
  let b : OpenBand := ((1,p),t)
  have hx : x ∈ close.exteriorSide ∩ close.fillingSide := (T.range_closingBand h).subset ⟨b,rfl⟩
  have hy : y ∈ host.exteriorSide ∩ host.fillingSide := T.range_hostBand.subset ⟨b,rfl⟩
  let : PathConnectedSpace OpenBand := openBand_pathConnectedSpace
  let : PathConnectedSpace T.outside := T.outside_pathConnectedSpace
  let : PathConnectedSpace host.exteriorSide := this
  let closeLeft := (T.openExterior_openEmbedding h).isEmbedding.toHomeomorph
  let closeOverlap := T.closingBandHomeomorph h
  let hostOverlap := T.hostBandHomeomorph
  let hostRight := T.openTube_openEmbedding.isEmbedding.toHomeomorph
  let : PathConnectedSpace close.exteriorSide :=
    closeLeft.surjective.pathConnectedSpace closeLeft.continuous
  let : PathConnectedSpace (↑(close.exteriorSide ∩ close.fillingSide) : Type) :=
    closeOverlap.surjective.pathConnectedSpace closeOverlap.continuous
  let : PathConnectedSpace (↑(host.exteriorSide ∩ host.fillingSide) : Type) :=
    hostOverlap.surjective.pathConnectedSpace hostOverlap.continuous
  let : ContractibleSpace (Metric.ball (0 : Normal) 2) := Metric.contractibleSpace_ball (by norm_num)
  let : PathConnectedSpace host.fillingSide := hostRight.surjective.pathConnectedSpace hostRight.continuous
  let eClose := fundamentalGroupMulEquivOfHomotopyEquiv closeOverlap.toHomotopyEquiv b
    (overlapBasepoint close.exteriorSide close.fillingSide x hx) rfl
  let eHost := fundamentalGroupMulEquivOfHomotopyEquiv hostOverlap.toHomotopyEquiv b
    (overlapBasepoint host.exteriorSide host.fillingSide y hy) rfl
  let eTube := fundamentalGroupMulEquivOfHomotopyEquiv hostRight.toHomotopyEquiv (bandToOpenTube b)
    (rightBasepoint host.fillingSide y hy.2) rfl
  let g := eClose (bandGenerator t p)
  have hg : Subgroup.normalClosure {g} = ⊤ :=
    normalClosure_eq_top_of_mulEquiv eClose (bandGenerator_normallyGenerates t p)
  have hLeftBase : closeLeft.symm (leftBasepoint close.exteriorSide x hx.1) =
      leftBasepoint host.exteriorSide y hy.1 := by
    exact closeLeft.injective ((closeLeft.apply_symm_apply _).trans rfl)
  let eLeft := fundamentalGroupMulEquivOfHomotopyEquiv closeLeft.symm.toHomotopyEquiv
    (leftBasepoint close.exteriorSide x hx.1) (leftBasepoint host.exteriorSide y hy.1) hLeftBase
  have hRight : Function.Bijective (fundamentalGroupInterToRight _ _ _ hy).hom := by
    let overlapMap : C(OpenBand, ↑(host.exteriorSide ∩ host.fillingSide)) := hostOverlap.toHomotopyEquiv.toFun
    let rightMap : C(OpenTube, host.fillingSide) := hostRight.toHomotopyEquiv.toFun
    have hCommuting : (interToRight host.exteriorSide host.fillingSide).comp overlapMap =
        rightMap.comp bandToOpenTube := by
      ext a
      rfl
    have hMaps (a : FundamentalGroup OpenBand b) :
        (fundamentalGroupInterToRight _ _ _ hy).hom (eHost a) =
          eTube (FundamentalGroup.map bandToOpenTube b a) := by
      change FundamentalGroup.mapOfEq (interToRight _ _)
          (interToRight_overlapBasepoint _ _ y hy)
          (FundamentalGroup.mapOfEq overlapMap (show overlapMap b = overlapBasepoint _ _ y hy from rfl) a) =
        FundamentalGroup.mapOfEq rightMap (show rightMap (bandToOpenTube b) = rightBasepoint _ y hy.2 from rfl)
          (FundamentalGroup.map bandToOpenTube b a)
      rw [← mapOfEq_rfl_apply bandToOpenTube]
      rw [mapOfEq_comp_apply, mapOfEq_comp_apply]
      exact mapOfEq_congr_apply hCommuting _ _ a
    have hComp : (⇑(fundamentalGroupInterToRight _ _ _ hy).hom) ∘ eHost =
        (⇑eTube) ∘ (FundamentalGroup.map bandToOpenTube b) := funext hMaps
    have hBij : Function.Bijective ((⇑(fundamentalGroupInterToRight _ _ _ hy).hom) ∘ eHost) := by
      rw [hComp]
      exact eTube.bijective.comp (bandToOpenTube_piOne_bijective b)
    exact (Function.Bijective.of_comp_iff _ eHost.bijective).mp hBij
  have hMarkEq : (fundamentalGroupLeftToAmbient _ _ hy.1).hom
      (eLeft ((fundamentalGroupInterToLeft _ _ _ hx).hom g)) = T.pushOffClass (1 + (t : ℝ)) p := by
    let a := fundamentalGroupCircleEquivInt.symm (Multiplicative.ofAdd (1 : ℤ))
    let leftMap : C(close.exteriorSide, host.exteriorSide) := closeLeft.symm.toHomotopyEquiv.toFun
    let overlapMap : C(OpenBand, ↑(close.exteriorSide ∩ close.fillingSide)) := closeOverlap.toHomotopyEquiv.toFun
    change FundamentalGroup.mapOfEq (subsetToAmbient host.exteriorSide) (leftBasepoint_toAmbient _ y hy.1)
        (FundamentalGroup.mapOfEq leftMap hLeftBase
          (FundamentalGroup.mapOfEq (interToLeft _ _) (interToLeft_overlapBasepoint _ _ x hx)
            (FundamentalGroup.mapOfEq overlapMap (show overlapMap b = overlapBasepoint _ _ x hx from rfl)
              (bandGenerator t p)))) =
        FundamentalGroup.map (T.pushOffCircle (1 + (t : ℝ)) p) 1 a
    rw [bandGenerator_eq_map, ← mapOfEq_rfl_apply (bandCircle t p),
      ← mapOfEq_rfl_apply (T.pushOffCircle (1 + (t : ℝ)) p)]
    rw [mapOfEq_comp_apply, mapOfEq_comp_apply, mapOfEq_comp_apply]
    erw [mapOfEq_comp_apply]
    apply mapOfEq_congr_apply _ _ _ a
    ext z
    let w := T.openBand ((z,p),t)
    have hw : (w : A.host.Carrier) ∈ T.outside := (T.collar_mem_outside (z,p) (bandTime t)).mpr t.2.1
    let w' : T.outside := ⟨w,hw⟩
    have hLeft : closeLeft.symm
        ((interToLeft close.exteriorSide close.fillingSide) (closeOverlap (bandCircle t p z))) = w' := by
      exact closeLeft.injective ((closeLeft.apply_symm_apply _).trans rfl)
    exact congrArg Subtype.val hLeft
  apply T.fundamentalGroup_closing_of_fillingCovers h close host hx (1 + (t : ℝ)) p hy g hg eLeft hRight
  exact hMarkEq.symm ▸ (Or.inl (IsConj.refl _) : T.pushOffClass (1 + (t : ℝ)) p ∈
    conjugateOrInverseOrbit (T.pushOffClass (1 + (t : ℝ)) p))

/-- The resulting concrete closing is simply connected, since the chart
core represents the host's weight orbit. -/
theorem simplyConnectedSpace_closing (h : Cap.Boundary ≃ₜ Cap.Boundary) : SimplyConnectedSpace (T.Closing h) := by
  let close := T.closingFillingCover h
  let : PathConnectedSpace T.outside := T.outside_pathConnectedSpace
  let : PathConnectedSpace close.exteriorSide :=
    (T.openExterior_openEmbedding h).isEmbedding.toHomeomorph.surjective.pathConnectedSpace
      (T.openExterior_openEmbedding h).isEmbedding.toHomeomorph.continuous
  let : ContractibleSpace (Metric.ball (0:ℂ) 2) := Metric.contractibleSpace_ball (by norm_num)
  let : PathConnectedSpace close.fillingSide :=
    (T.openCap_openEmbedding h).isEmbedding.toHomeomorph.surjective.pathConnectedSpace
      (T.openCap_openEmbedding h).isEmbedding.toHomeomorph.continuous
  let t : Ioo (0 : ℝ) 1 := ⟨1/2,by norm_num,by norm_num⟩
  let x := T.closingPushOffPoint h t Cap.north
  have hx : x ∈ close.exteriorSide ∩ close.fillingSide := (T.range_closingBand h).subset ⟨((1,Cap.north),t),rfl⟩
  let : PathConnectedSpace (T.Closing h) := pathConnectedSpace_iff_univ.mpr (by
    rw [← close.cover]
    exact (isPathConnected_iff_pathConnectedSpace.mpr (inferInstance : PathConnectedSpace close.exteriorSide)).union
      (isPathConnected_iff_pathConnectedSpace.mpr (inferInstance : PathConnectedSpace close.fillingSide)) ⟨x,hx⟩)
  have hQuotient := QuotientGroup.subsingleton_iff.mpr (T.pushOffClass_normallyGenerates (1 + (t : ℝ)) Cap.north)
  have hPiOne := (T.fundamentalGroup_closing h t Cap.north).toEquiv.subsingleton_congr.mpr hQuotient
  exact (simply_connected_iff_loops_nullhomotopic).mpr ⟨inferInstance, fun y γ => by
    let e := FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x y
    let : Subsingleton (FundamentalGroup (T.Closing h) y) := e.toEquiv.subsingleton_congr.mp hPiOne
    exact Quotient.exact (Subsingleton.elim (FundamentalGroup.fromPath ⟦γ⟧) 1)⟩

end SmoothPoincare.Master3.CircleExterior.Chart
