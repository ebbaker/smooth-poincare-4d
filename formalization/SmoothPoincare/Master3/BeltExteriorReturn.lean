import SmoothPoincare.Master3.CircleClosing

/-! # Cutting out the chosen belt tube and replacing either filling

Prepared for Edward B. Baker III, 4 December 2026 (America/New_York), with OpenAI Codex.
F3-E02, third master §3 at `0903a26a`. These homeomorphisms compare the actual
pieces and their boundary maps. They are relative to the chosen tube data.
-/
noncomputable section
open Set DifferentialGeometry.Topology DifferentialGeometry.Topology.Manifold.Attachment
open scoped ContinuousMap
namespace SmoothPoincare.Master3.CircleExterior.Chart
variable {A : SpinCase} (T : Chart A) (h : Cap.Boundary ≃ₜ Cap.Boundary)

/-- Remove the open disk normal bundle of the chosen belt. -/
def beltExterior : Set (T.Closing h) := (T.capMap h '' {b | ‖(b.1 : ℂ)‖ < 1})ᶜ

theorem beltExterior_eq_range : T.beltExterior h = range (T.exteriorMap h) := by
  ext x
  have hi : Function.Injective Cap.inclusion := fun a b H => Prod.ext (Subtype.ext (congrArg (fun q : Cap.Body => (q.1 : ℂ)) H)) (congrArg (fun q : Cap.Body => q.2) H)
  constructor
  · intro hx
    rcases (T.pieces_cover h).symm.subset (mem_univ x) with ⟨b,rfl⟩ | he
    · have hn : ¬ ‖(b.1 : ℂ)‖ < 1 := fun hn => hx ⟨b,hn,rfl⟩
      let z : Circle := ⟨b.1,mem_sphere_zero_iff_norm.mpr (le_antisymm (mem_closedBall_zero_iff.mp b.1.2) (le_of_not_gt hn))⟩
      exact ⟨T.attach h (z,b.2),(T.seam_eq h (z,b.2)).symm⟩
    · exact he
  · rintro ⟨p,rfl⟩ ⟨b,hb,he⟩
    obtain ⟨q,rfl,_⟩ := (adjunctionCell_eq_lower_iff _ (T.attach h) hi b p).mp he
    change ‖(q.1 : ℂ)‖ < 1 at hb; simp at hb

/-- The identification with the original exterior is its actual inclusion into the quotient. -/
def beltExteriorHomeomorph : T.exterior ≃ₜ T.beltExterior h :=
  (T.exterior_closedEmbedding h).isEmbedding.toHomeomorph.trans (Homeomorph.setCongr (T.beltExterior_eq_range h).symm)

@[simp] theorem beltExteriorHomeomorph_apply (x : T.exterior) :
    (T.beltExteriorHomeomorph h x : T.Closing h) = T.exteriorMap h x := rfl

/-- On the cap rim this is the boundary inclusion into the recovered exterior. -/
def beltRim : C(Cap.Boundary,T.beltExterior h) := (T.beltExteriorHomeomorph h : C(_,_)).comp (T.attach h)

@[simp] theorem beltRim_apply (q : Cap.Boundary) : (T.beltRim h q : T.Closing h) = T.capMap h (Cap.inclusion q) := (T.seam_eq h q).symm

/-- Refilling the recovered exterior with the original cap identifies the entire
centre image. The identification is the inclusion on the recovered exterior. -/
theorem returnCap : ∃ F : AdjunctionSpace Cap.inclusion (T.beltRim h) ≃ₜ T.Closing h,
    (∀ x, F (adjunctionLower (T.beltRim h) x) = (x : T.Closing h)) ∧
    (∀ c, F (adjunctionCell Cap.inclusion (T.beltRim h) c) = T.capMap h c) ∧
    F '' (adjunctionCell Cap.inclusion (T.beltRim h) '' Cap.beltImage) = T.belt h := by
  let e := T.beltExteriorHomeomorph h
  let F := adjunctionHomeomorph Cap.inclusion (T.beltRim h) Cap.inclusion (T.attach h)
    (Equiv.refl _) (Homeomorph.refl _) e.symm (fun _ => rfl) (fun q => e.symm_apply_apply (T.attach h q))
  refine ⟨F, ?_, fun _ => rfl, ?_⟩
  · intro x; exact congrArg Subtype.val (e.apply_symm_apply x)
  · rw [Set.image_image]; rfl

/-- For tube reattachment, undo the chosen boundary label on the recovered rim. -/
def reverseTubeRim : C(Cap.Boundary,T.beltExterior h) := (T.beltRim h).comp h.symm

/-- The chosen inverse recovers the actual original host as a topological space. Its
map agrees with the original inclusion on the exterior and the original tube chart
on every point of the tube, in particular on the entire marked core circle. -/
theorem returnHost : ∃ F : AdjunctionSpace tubeRim (T.reverseTubeRim h) ≃ₜ A.host.Carrier,
    (∀ x, F (adjunctionLower (T.reverseTubeRim h) x) = ((T.beltExteriorHomeomorph h).symm x : A.host.Carrier)) ∧
    (∀ c, F (adjunctionCell tubeRim (T.reverseTubeRim h) c) = T.tubeInHost c) := by
  let e := T.beltExteriorHomeomorph h
  have hr (q : Cap.Boundary) : e.symm (T.reverseTubeRim h q) = T.rim q := by
    change e.symm (e (T.rim (h (h.symm q)))) = _
    rw [h.apply_symm_apply,e.symm_apply_apply]
  let G := adjunctionHomeomorph tubeRim (T.reverseTubeRim h) tubeRim T.rim
    (Equiv.refl _) (Homeomorph.refl _) e.symm (fun _ => rfl) hr
  obtain ⟨F,hX,hN⟩ := T.refillTube
  exact ⟨G.trans F, fun x => hX (e.symm x),hN⟩

end SmoothPoincare.Master3.CircleExterior.Chart
