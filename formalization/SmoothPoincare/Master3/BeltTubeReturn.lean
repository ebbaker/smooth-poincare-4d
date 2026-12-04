import SmoothPoincare.Master3.MarkedSurgery
import SmoothPoincare.Master3.CircleClosing
import SmoothPoincare.Master3.CircleAttachingMap
import DifferentialGeometry.Topology.Manifold.Homeomorph.Transport
import DifferentialGeometry.Topology.Manifold.OrientationDiffeomorphTransport
import DifferentialGeometry.Topology.Manifold.LocalDiffeomorph.Embedding
import DifferentialGeometry.Topology.Manifold.SmoothEmbeddingComposition
import Mathlib.Geometry.Manifold.Instances.Sphere
import DifferentialGeometry.Topology.Manifold.Attachment.AdjunctionSeparation

/-! # Reassembly of a parametrized tubular neighborhood of a marked sphere

For Edward B. Baker III, 4 December 2026 (America/New_York), with OpenAI Codex.
F3-E02, third master §3 at `0903a26a`. Start on the sphere-pair side with a
chosen smooth normal disk chart. Its centre is specified solely by its image.
The complement and its rim are read from that chart.
-/
noncomputable section
open Set Manifold DifferentialGeometry.Topology
open scoped ContinuousMap Manifold ContDiff
namespace SmoothPoincare.Master3.BeltPair

local instance : Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin 3)) = 2 + 1) := ⟨by simp⟩

/-- An open tubular chart for the given sphere image, in disk-first order. -/
structure Tube (K : BeltPair) where
  param : C(ℂ × SphereTwo, K.sphere.Carrier)
  openEmbedding : Topology.IsOpenEmbedding param
  smooth : IsLocalDiffeomorph (𝓘(ℝ, ℂ).prod (𝓡 2)) (𝓡 4) ∞ param
  centre_image : range (fun y : SphereTwo => param (0,y)) = K.belt

namespace Tube
variable {K : BeltPair} (N : K.Tube)

/-- Complement of the actual open normal disk tube. -/
def exterior : Set K.sphere.Carrier := (N.param '' {q | ‖q.1‖ < 1})ᶜ

theorem exterior_closed : IsClosed N.exterior :=
  (N.openEmbedding.isOpenMap _ (isOpen_lt continuous_fst.norm continuous_const)).isClosed_compl

instance : CompactSpace N.exterior := isCompact_iff_compactSpace.mp N.exterior_closed.isCompact

theorem param_mem_exterior (q : ℂ × SphereTwo) : N.param q ∈ N.exterior ↔ 1 ≤ ‖q.1‖ := by
  simp [exterior, N.openEmbedding.injective.mem_set_image]

def rim : C(Cap.Boundary, N.exterior) where
  toFun q := ⟨N.param (q.1,q.2),(N.param_mem_exterior _).mpr (Circle.norm_coe q.1).ge⟩
  continuous_toFun := by apply Continuous.subtype_mk; exact N.param.continuous.comp ((continuous_subtype_val.comp continuous_fst).prodMk continuous_snd)

def diskMap : C(Cap.Body, K.sphere.Carrier) :=
  N.param.comp ((⟨Subtype.val,continuous_subtype_val⟩ : C(Cap.Disk,ℂ)).prodMap (.id _))

/-- Replacing the removed disk cap along its original rim reconstructs the
sphere pair. On each piece the comparison is its original inclusion. -/
theorem refill : ∃ G : AdjunctionSpace Cap.inclusion N.rim ≃ₜ K.sphere.Carrier,
    (∀ x, G (adjunctionLower N.rim x) = (x : K.sphere.Carrier)) ∧
    (∀ d, G (adjunctionCell Cap.inclusion N.rim d) = N.diskMap d) ∧
    G '' (adjunctionCell Cap.inclusion N.rim '' Cap.beltImage) = K.belt := by
  have hi : Function.Injective N.diskMap := by
    intro a b he
    have h : ((a.1 : ℂ),a.2) = ((b.1 : ℂ),b.2) := N.openEmbedding.injective he
    exact Prod.ext (Subtype.ext (congrArg Prod.fst h)) (Prod.mk.inj h).2
  have hb (d : Cap.Body) (hd : N.diskMap d ∈ N.exterior) : d ∈ range Cap.inclusion := by
    obtain ⟨w,y⟩ := d
    have hl := (N.param_mem_exterior ((w : ℂ),y)).mp hd
    exact ⟨(⟨w,mem_sphere_zero_iff_norm.mpr (le_antisymm (mem_closedBall_zero_iff.mp w.2) hl)⟩,y),rfl⟩
  have hu : N.exterior ∪ range N.diskMap = univ := by
    apply eq_univ_of_forall
    intro p
    by_cases he : p ∈ N.exterior
    · exact Or.inl he
    · obtain ⟨⟨w,y⟩,hw,rfl⟩ := not_not.mp (show ¬ p ∉ N.param '' {q | ‖q.1‖ < 1} from he)
      exact Or.inr ⟨(⟨w,mem_closedBall_zero_iff.mpr (le_of_lt hw)⟩,y),rfl⟩
  let G := (adjunctionHomeomorphUnionImage Cap.inclusion N.rim N.diskMap (fun _ => rfl)
    hi N.diskMap.continuous hb N.exterior_closed).trans ((Homeomorph.setCongr hu).trans (Homeomorph.Set.univ _))
  refine ⟨G,fun _ => rfl,fun _ => rfl,?_⟩
  rw [← N.centre_image,← Cap.beltImage_of_reparametrization (Equiv.refl _), ← Set.range_comp, ← Set.range_comp]
  rfl

/-- The reversed topological filling of a chosen sphere exterior by a circle tube. -/
def reverseRim (j : Bool) : C(Cap.Boundary,N.exterior) := N.rim.comp (Cap.attachingHomeomorph j).symm

open CircleExterior.Chart DifferentialGeometry.Topology.Manifold.Attachment

/-- The host space obtained by reverse surgery with the chosen boundary label. -/
abbrev Reverse (j : Bool) := AdjunctionSpace tubeRim (N.reverseRim j)

private theorem tubeRim_injective : Function.Injective tubeRim := by
  intro a b h
  exact Prod.ext (congrArg (fun d : TubeBody => d.1) h) (Subtype.ext (congrArg (fun d : TubeBody => (d.2 : CircleExterior.Normal)) h))

private theorem reverseRim_injective (j : Bool) : Function.Injective (N.reverseRim j) := by
  apply Function.Injective.comp (g := (N.rim : Cap.Boundary → N.exterior)) _ (Cap.attachingHomeomorph j).symm.injective
  intro a b he
  have h : ((a.1 : ℂ),a.2) = ((b.1 : ℂ),b.2) := N.openEmbedding.injective (congrArg Subtype.val he)
  exact Prod.ext (Subtype.ext (congrArg Prod.fst h)) (Prod.mk.inj h).2

private theorem continuous_tubeRim : Continuous tubeRim :=
  continuous_fst.prodMk ((continuous_subtype_val.comp continuous_snd).subtype_mk _)

/-- Remove the open circle tube from the reverse filling. -/
def recut (j : Bool) : Set (N.Reverse j) :=
  (adjunctionCell tubeRim (N.reverseRim j) '' {d | ‖(d.2 : CircleExterior.Normal)‖ < 1})ᶜ

theorem recut_eq_range (j : Bool) :
    N.recut j = range (adjunctionLower (i := tubeRim) (N.reverseRim j)) := by
  ext x
  constructor
  · intro hx
    rcases (adjunction_inclusions_cover tubeRim (N.reverseRim j)).symm.subset (mem_univ x) with ⟨⟨z,v⟩,rfl⟩ | he
    · have hn : ¬ ‖(v : CircleExterior.Normal)‖ < 1 := fun hl => hx ⟨(z,v),hl,rfl⟩
      let y : SphereTwo := ⟨v,mem_sphere_zero_iff_norm.mpr (le_antisymm (mem_closedBall_zero_iff.mp v.2) (le_of_not_gt hn))⟩
      exact ⟨N.reverseRim j (z,y),(adjunction_coherence tubeRim (N.reverseRim j) (z,y)).symm⟩
    · exact he
  · rintro ⟨p,rfl⟩ ⟨d,hd,he⟩
    obtain ⟨q,rfl,_⟩ := (adjunctionCell_eq_lower_iff tubeRim (N.reverseRim j) tubeRim_injective d p).mp he
    change ‖(q.2 : CircleExterior.Normal)‖ < 1 at hd
    simp [mem_sphere_zero_iff_norm.mp q.2.2] at hd

def recutExterior (j : Bool) : N.exterior ≃ₜ N.recut j :=
  (isClosedEmbedding_adjunctionLower tubeRim (N.reverseRim j) tubeRim_injective (N.reverseRim_injective j)
    continuous_tubeRim (N.reverseRim j).continuous).isEmbedding.toHomeomorph.trans
      (Homeomorph.setCongr (N.recut_eq_range j).symm)

/-- Forward cap rim on the actual recut, undoing the reverse boundary label. -/
def recutRim (j : Bool) : C(Cap.Boundary,N.recut j) :=
  ((N.recutExterior j : C(_,_)).comp (N.reverseRim j)).comp (Cap.attachingHomeomorph j)

/-- On the independent sphere-pair side, reverse surgery followed by the
chosen cap replacement reconstructs the original exterior, cap, and belt image. -/
theorem reverseThenClose (j : Bool) :
    ∃ G : AdjunctionSpace Cap.inclusion (N.recutRim j) ≃ₜ K.sphere.Carrier,
      (∀ x, G (adjunctionLower (N.recutRim j) x) = ((N.recutExterior j).symm x : K.sphere.Carrier)) ∧
      (∀ d, G (adjunctionCell Cap.inclusion (N.recutRim j) d) = N.diskMap d) ∧
      G '' (adjunctionCell Cap.inclusion (N.recutRim j) '' Cap.beltImage) = K.belt := by
  let e := N.recutExterior j
  have he (q : Cap.Boundary) : e.symm (N.recutRim j q) = N.rim q := by
    change e.symm (e (N.rim ((Cap.attachingHomeomorph j).symm (Cap.attachingHomeomorph j q)))) = _
    simp only [Homeomorph.symm_apply_apply]
  let F := adjunctionHomeomorph Cap.inclusion (N.recutRim j) Cap.inclusion N.rim
    (Equiv.refl _) (Homeomorph.refl _) e.symm (fun _ => rfl) he
  obtain ⟨G,hX,hD,hK⟩ := N.refill
  refine ⟨F.trans G,fun x => hX (e.symm x),hD,?_⟩
  simp only [image_image] at hK ⊢
  exact hK

/-- The chosen cap reassembly, determined on both closed pieces. -/
def reassembly (j : Bool) := (N.reverseThenClose j).choose

variable (j : Bool)

private theorem reassembly_belt :
    (N.reassembly j) '' (adjunctionCell Cap.inclusion (N.recutRim j) '' Cap.beltImage) = K.belt :=
  (N.reverseThenClose j).choose_spec.2.2

local notation "R" => AdjunctionSpace Cap.inclusion (N.recutRim j)
local notation "I₄" => (𝓡 4)
local notation "E₄" => EuclideanSpace ℝ (Fin 4)

open DifferentialGeometry.Topology.Handle

/-- On the refilled space the charts agree with the original sphere charts
via the piecewise inclusion on its exterior and disk tube. -/
def reassemblyDiffeomorph :
    let _ := chartedSpaceOfHomeomorph (H := E₄) (N.reassembly j)
    R ≃ₘ⟮I₄,I₄⟯ K.sphere.Carrier := by
  let _ := chartedSpaceOfHomeomorph (H := E₄) (N.reassembly j)
  exact { (N.reassembly j).toEquiv with
    contMDiff_toFun := contMDiff_homeomorph_of_chartedSpaceOfHomeomorph (N.reassembly j) I₄ ∞
    contMDiff_invFun := contMDiff_homeomorph_symm_of_chartedSpaceOfHomeomorph (N.reassembly j) I₄ ∞ }

private theorem reassembly_orientation :
    let _ := chartedSpaceOfHomeomorph (H := E₄) (N.reassembly j)
    let _ := isManifoldOfHomeomorph (n := ∞) I₄ (N.reassembly j)
    ∃ o : DifferentialGeometry.ManifoldOrientation I₄ R 4,
      (N.reassemblyDiffeomorph j).preservesOrientation o K.sphere.orientation := by
  let _ := chartedSpaceOfHomeomorph (H := E₄) (N.reassembly j)
  let _ := isManifoldOfHomeomorph (n := ∞) I₄ (N.reassembly j)
  let f := (N.reassemblyDiffeomorph j)
  obtain ⟨o,ho⟩ := DifferentialGeometry.Topology.Manifold.exists_manifoldOrientation_diffeomorph_map
    f.symm K.sphere.orientation
  refine ⟨o,Diffeomorph.preservesOrientation_symm (f := f.symm) ?_⟩
  intro x
  rw [ho]
  let sign : K.sphere.Carrier → Orientation ℝ E₄ (Fin 4) := fun y =>
    (Orientation.map (Fin 4) (f.symm.mfderivToContinuousLinearEquiv (by simp) y).toLinearEquiv
      (K.sphere.orientation.orientation y) : Orientation ℝ E₄ (Fin 4))
  exact congrArg sign (f.symm.symm_apply_apply x).symm

def returnedSphere : SmoothPoincare.OrientedHomotopyFourSphere where
  Carrier := R
  atlas := chartedSpaceOfHomeomorph (H := E₄) (N.reassembly j)
  smooth := isManifoldOfHomeomorph I₄ (N.reassembly j)
  hausdorff := (N.reassembly j).symm.t2Space
  compact := (N.reassembly j).symm.compactSpace
  connected := (N.reassembly j).symm.surjective.connectedSpace (N.reassembly j).symm.continuous
  orientation := (N.reassembly_orientation j).choose
  homotopySphere := K.sphere.homotopySphere.map (N.reassembly j).toHomotopyEquiv.trans

/-- The returned marked set is literally the image of the new cap centre. -/
def returnedPair : BeltPair where
  sphere := (N.returnedSphere j)
  belt := adjunctionCell Cap.inclusion (N.recutRim j) '' Cap.beltImage
  embedded := by
    obtain ⟨k,hk,hr⟩ := K.embedded
    let f : (N.returnedSphere j).Carrier ≃ₘ⟮I₄,I₄⟯ K.sphere.Carrier := (N.reassemblyDiffeomorph j)
    refine ⟨f.symm ∘ k,?_,?_⟩
    · exact (DifferentialGeometry.PDE.RicciFlow.Perelman.KappaSolutions.diffeomorph_isSmoothEmbedding f.symm).comp hk (by decide)
    · rw [range_comp,hr,← (N.reassembly_belt j)]
      exact f.toEquiv.symm_image_image _

/-- Refilling in the original disk coordinates recovers the given marked
sphere up to an oriented ambient diffeomorphism carrying the whole belt. -/
theorem returnedPair_equivalent : (N.returnedPair j).Equivalent K :=
  ⟨(N.reassemblyDiffeomorph j),(N.reassembly_orientation j).choose_spec,(N.reassembly_belt j)⟩

end Tube
end SmoothPoincare.Master3.BeltPair
