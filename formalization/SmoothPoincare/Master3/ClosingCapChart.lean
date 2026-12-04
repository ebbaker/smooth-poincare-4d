import SmoothPoincare.Master3.CircleClosing
import DifferentialGeometry.Topology.Attachment.AdjunctionHomeomorph

/-! # A coordinate neighborhood across the actual seam

For Edward B. Baker III, 4 December 2026 (America/New_York), with OpenAI Codex.
F3-E02 at `0903a26a`. Attach the unit radial collar to the cap. The same compact
adjunction maps to the radius-two disk product and to the specified closing.
-/
noncomputable section
open Set DifferentialGeometry.Topology DifferentialGeometry.Topology.Manifold.Attachment
open scoped ContinuousMap
namespace SmoothPoincare.Master3.CircleExterior.Chart

abbrev WideBody := Metric.closedBall (0 : ℂ) 2 × SphereTwo
private abbrev Band := Cap.Boundary × unitInterval
private def edge (b : Cap.Boundary) : Band := (b,0)
private abbrev Patch := AdjunctionSpace Cap.inclusion edge
private def innerWide (p : Cap.Body) : WideBody := (⟨p.1, Metric.closedBall_subset_closedBall (by norm_num) p.1.2⟩,p.2)
private def bandWide (p : Band) : WideBody :=
  (⟨DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion (p.1.1,p.2),
     mem_closedBall_zero_iff.mpr (by rw [DifferentialGeometry.Topology.Manifold.norm_sphereCylinderInclusion]; linarith [p.2.2.2])⟩,p.1.2)

private theorem wide_seam (c : Cap.Body) (p : Band) : innerWide c = bandWide p ↔
    ∃ q, Cap.inclusion q = c ∧ edge q = p := by
  constructor
  · intro h
    have hz := congrArg (fun b : WideBody => (b.1 : ℂ)) h
    have hn := congrArg norm hz
    change ‖(c.1 : ℂ)‖ = ‖DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion _‖ at hn
    rw [DifferentialGeometry.Topology.Manifold.norm_sphereCylinderInclusion] at hn
    have ht : p.2 = 0 := Subtype.ext (by change (p.2 : ℝ) = 0; change ‖(c.1 : ℂ)‖ = 1 + (p.2 : ℝ) at hn; linarith [mem_closedBall_zero_iff.mp c.1.2, p.2.2.1])
    refine ⟨p.1, Prod.ext (Subtype.ext ?_) (congrArg (fun b : WideBody => b.2) h).symm, Prod.ext rfl ht.symm⟩
    change (p.1.1 : ℂ) = (c.1 : ℂ)
    simpa [bandWide, innerWide, DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion, ht] using hz.symm
  · rintro ⟨b, rfl, rfl⟩
    exact Prod.ext (Subtype.ext (by change (b.1 : ℂ) = (1 + (0 : ℝ)) • (b.1 : ℂ); simp)) rfl

private def wideHomeomorph : Patch ≃ₜ WideBody := by
  let f := Sum.elim innerWide bandWide
  have hc : Continuous f := by
    apply Continuous.sumElim
    · unfold innerWide; fun_prop
    · unfold bandWide DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion; fun_prop
  have hs : Function.Surjective f := by
    rintro ⟨z,y⟩
    by_cases hz : ‖(z : ℂ)‖ ≤ 1
    · exact ⟨Sum.inl (⟨z,mem_closedBall_zero_iff.mpr hz⟩,y), rfl⟩
    · let p := DifferentialGeometry.Topology.Manifold.sphereCylinderProjection (1 : Circle) (z : ℂ)
      have hp := DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion_projection (1 : Circle)
        (show ‖(z : ℂ)‖ ∈ Icc (1:ℝ) 2 from ⟨le_of_not_ge hz,mem_closedBall_zero_iff.mp z.2⟩)
      exact ⟨Sum.inr ((p.1,y),p.2), Prod.ext (Subtype.ext hp) rfl⟩
  refine adjunctionHomeomorphOfFibers _ _ f (Topology.IsQuotientMap.of_surjective_continuous hs hc) ?_ ?_ wide_seam
  · intro p q h; exact Prod.ext (Subtype.ext (congrArg (fun b : WideBody => (b.1 : ℂ)) h)) (congrArg (fun b : WideBody => b.2) h)
  · rintro ⟨⟨z,y⟩,s⟩ ⟨⟨w,v⟩,t⟩ h
    have e := congrArg (fun b : WideBody => DifferentialGeometry.Topology.Manifold.sphereCylinderProjection (1 : Circle) (b.1 : ℂ)) h
    change DifferentialGeometry.Topology.Manifold.sphereCylinderProjection (1 : Circle) (DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion (z,s)) = DifferentialGeometry.Topology.Manifold.sphereCylinderProjection (1 : Circle) (DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion (w,t)) at e
    have he : (z,s) = (w,t) := (DifferentialGeometry.Topology.Manifold.sphereCylinderProjection_inclusion (1 : Circle) (z,s)).symm.trans (e.trans (DifferentialGeometry.Topology.Manifold.sphereCylinderProjection_inclusion (1 : Circle) (w,t)))
    exact Prod.ext (Prod.ext (Prod.mk.inj he).1 (congrArg (fun b : WideBody => b.2) h)) (Prod.mk.inj he).2

variable {A : SpinCase} (T : Chart A) (h : Cap.Boundary ≃ₜ Cap.Boundary)
private def bandInClosing : C(Band, T.Closing h) :=
  (T.exteriorMap h).comp (T.collar.comp ((h : C(_, _)).prodMap (.id _)))

private theorem band_cross (c : Cap.Body) (p : Band) : T.capMap h c = T.bandInClosing h p ↔
    ∃ b, Cap.inclusion b = c ∧ edge b = p := by
  have hi : Function.Injective Cap.inclusion := by
    intro a b e
    exact Prod.ext (Subtype.ext (congrArg (fun q : Cap.Body => (q.1 : ℂ)) e)) (congrArg (fun q : Cap.Body => q.2) e)
  rw [show T.capMap h c = T.bandInClosing h p ↔ _ from
    adjunctionCell_eq_lower_iff _ _ hi c (T.collar (h p.1,p.2))]
  constructor
  · rintro ⟨b,hb,he⟩
    have hc := T.collar_closedEmbedding.injective (show T.collar (h b,0) = T.collar (h p.1,p.2) from he)
    exact ⟨b,hb,Prod.ext (h.injective (Prod.mk.inj hc).1) (Prod.mk.inj hc).2⟩
  · rintro ⟨b,rfl,rfl⟩
    exact ⟨b,rfl,rfl⟩

private def patchPieces := Sum.elim (T.capMap h) (T.bandInClosing h)
private def closingPatchHomeomorph : Patch ≃ₜ range (T.patchPieces h) := by
  let f := Set.rangeFactorization (T.patchPieces h)
  have hc : Continuous f := ((T.capMap h).continuous.sumElim (T.bandInClosing h).continuous).subtype_mk _
  refine adjunctionHomeomorphOfFibers _ _ f (Topology.IsQuotientMap.of_surjective_continuous Set.rangeFactorization_surjective hc) ?_ ?_ ?_
  · intro p q e; exact (T.cap_closedEmbedding h).injective (congrArg Subtype.val e)
  · intro p q e
    have he := T.collar_closedEmbedding.injective ((T.exterior_closedEmbedding h).injective (congrArg Subtype.val e))
    change (h p.1,p.2) = (h q.1,q.2) at he
    exact Prod.ext (h.injective (Prod.mk.inj he).1) (Prod.mk.inj he).2
  · intro c p; exact Subtype.ext_iff.trans (T.band_cross h c p)

/-- On the unit disk this is the cap inclusion. The annulus uses the attaching map
and the exterior collar. It is defined across their common circle product. -/
def wideCap : C(WideBody, T.Closing h) :=
  ⟨fun b => T.closingPatchHomeomorph h (wideHomeomorph.symm b),
    continuous_subtype_val.comp ((T.closingPatchHomeomorph h).continuous.comp wideHomeomorph.symm.continuous)⟩

private theorem wide_inner (c : Cap.Body) : T.wideCap h (innerWide c) = T.capMap h c := by
  change ((T.closingPatchHomeomorph h) (wideHomeomorph.symm (wideHomeomorph (adjunctionCell Cap.inclusion edge c))) : T.Closing h) = _
  rw [wideHomeomorph.symm_apply_apply]; rfl

private theorem wide_outer (p : Band) : T.wideCap h (bandWide p) = T.bandInClosing h p := by
  change ((T.closingPatchHomeomorph h) (wideHomeomorph.symm (wideHomeomorph (adjunctionLower edge p))) : T.Closing h) = _
  rw [wideHomeomorph.symm_apply_apply]; rfl

theorem wideCap_closedEmbedding : Topology.IsClosedEmbedding (T.wideCap h) :=
  (T.wideCap h).continuous.isClosedEmbedding
    (Subtype.val_injective.comp ((T.closingPatchHomeomorph h).injective.comp wideHomeomorph.symm.injective))

/-- Open cap coordinates on the disk of radius two, extended across the rim. -/
abbrev OpenDisk : TopologicalSpace.Opens ℂ := ⟨Metric.ball 0 2, Metric.isOpen_ball⟩
abbrev OpenBody := OpenDisk × SphereTwo
private def openInWide (q : OpenBody) : WideBody := (⟨q.1, Metric.ball_subset_closedBall q.1.2⟩,q.2)

def openCap : C(OpenBody, T.Closing h) := (T.wideCap h).comp ⟨openInWide, by unfold openInWide; fun_prop⟩


private theorem wide_norm_inner (c : Cap.Body) : ‖((innerWide c).1 : ℂ)‖ < 2 :=
  lt_of_le_of_lt (mem_closedBall_zero_iff.mp c.1.2) (by norm_num)
private theorem wide_norm_band (p : Band) : ‖((bandWide p).1 : ℂ)‖ = 1 + (p.2 : ℝ) :=
  DifferentialGeometry.Topology.Manifold.norm_sphereCylinderInclusion _

/-- The extended open cap consists of the entire cap and the open part of the exterior collar. -/
theorem range_openCap : range (T.openCap h) = range (T.capMap h) ∪
    T.exteriorMap h '' (T.collar '' {q | (q.2 : ℝ) < 1}) := by
  ext x
  constructor
  · rintro ⟨b,rfl⟩
    let q := wideHomeomorph.symm (openInWide b)
    have eqb : wideHomeomorph q = openInWide b := wideHomeomorph.apply_symm_apply _
    obtain ⟨a,ha⟩ := Quot.exists_rep q
    cases a with
    | inl c =>
      have hc : innerWide c = openInWide b := (congrArg wideHomeomorph ha).trans eqb
      exact Or.inl ⟨c, (T.wide_inner h c).symm.trans (congrArg (T.wideCap h) hc)⟩
    | inr p =>
      have hp : bandWide p = openInWide b := (congrArg wideHomeomorph ha).trans eqb
      have hl : ‖((bandWide p).1 : ℂ)‖ < 2 := hp ▸ mem_ball_zero_iff.mp b.1.2
      have hn : (p.2 : ℝ) < 1 := by rw [wide_norm_band] at hl; linarith
      exact Or.inr ⟨T.collar (h p.1,p.2), ⟨(h p.1,p.2), hn, rfl⟩,
        (T.wide_outer h p).symm.trans (congrArg (T.wideCap h) hp)⟩
  · rintro (⟨c,rfl⟩ | ⟨_,⟨⟨q,t⟩,ht,rfl⟩,rfl⟩)
    · exact ⟨(⟨(c.1 : ℂ),mem_ball_zero_iff.mpr (wide_norm_inner c)⟩,c.2), T.wide_inner h c⟩
    · let p : Band := (h.symm q,t)
      have hn := wide_norm_band p
      have hl : ‖((bandWide p).1 : ℂ)‖ < 2 := by change (t : ℝ) < 1 at ht; change _ = 1 + (t : ℝ) at hn; linarith
      refine ⟨(⟨(bandWide p).1, mem_ball_zero_iff.mpr hl⟩,(bandWide p).2), (T.wide_outer h p).trans ?_⟩
      change T.exteriorMap h (T.collar (h (h.symm q),t)) = _
      rw [h.apply_symm_apply]

theorem openCap_openEmbedding : Topology.IsOpenEmbedding (T.openCap h) := by
  have hi : Topology.IsEmbedding openInWide := (Topology.IsEmbedding.subtypeVal.codRestrict
    (Metric.closedBall (0 : ℂ) 2) (fun p : Metric.ball (0:ℂ) 2 => Metric.ball_subset_closedBall p.2)).prodMap (.id (X := SphereTwo))
  refine ⟨(T.wideCap_closedEmbedding h).isEmbedding.comp hi, ?_⟩
  let N := T.collar '' {q | (q.2 : ℝ) < 1}
  have he : range (T.openCap h) = (T.exteriorMap h '' Nᶜ)ᶜ := by
    rw [T.range_openCap h]
    ext x
    constructor
    · rintro (⟨c,rfl⟩ | ⟨w,hw,rfl⟩) ⟨v,hv,e⟩
      · have hi : Function.Injective Cap.inclusion := fun a b H => Prod.ext (Subtype.ext (congrArg (fun q : Cap.Body => (q.1 : ℂ)) H)) (congrArg (fun q : Cap.Body => q.2) H)
        obtain ⟨b,_,hb⟩ := (adjunctionCell_eq_lower_iff _ _ hi c v).mp e.symm
        exact hv ⟨(h b,0),by norm_num,hb⟩
      · exact hv ((T.exterior_closedEmbedding h).injective e ▸ hw)
    · intro hx
      have hx' := (T.pieces_cover h).symm.subset (mem_univ x)
      rcases hx' with hc | ⟨v,rfl⟩
      · exact Or.inl hc
      · exact Or.inr ⟨v, by by_contra hv; exact hx ⟨v,hv,rfl⟩,rfl⟩
  rw [he]
  exact ((T.exterior_closedEmbedding h).isClosedMap _ T.isOpen_collar_neighborhood.isClosed_compl).isOpen_compl

/-- The unchanged open part of the host strictly outside the removed closed tube. -/
def outside : TopologicalSpace.Opens A.host.Carrier :=
  ⟨(range T.tubeInHost)ᶜ, (isCompact_range T.tubeInHost.continuous).isClosed.isOpen_compl⟩

private theorem outside_exterior (x : T.outside) : x.1 ∈ T.exterior := by
  rintro ⟨q,hq,he⟩
  exact x.2 ⟨(q.1,⟨q.2,mem_closedBall_zero_iff.mpr (le_of_lt hq)⟩),he⟩

def openExterior : C(T.outside, T.Closing h) := (T.exteriorMap h).comp
  ⟨fun x => ⟨x.1,T.outside_exterior x⟩, continuous_subtype_val.subtype_mk _⟩

@[simp] theorem param_mem_outside (p : Model) : T.param p ∈ T.outside ↔ 1 < ‖p.2‖ := by
  change (¬ ∃ q : TubeBody, T.param (q.1,(q.2 : Normal)) = T.param p) ↔ _
  simp only [T.openEmbedding.injective.eq_iff]
  constructor
  · intro hn; by_contra! he; exact hn ⟨(p.1,⟨p.2,mem_closedBall_zero_iff.mpr he⟩),rfl⟩
  · rintro ht ⟨q,rfl⟩; exact (not_lt.mpr (mem_closedBall_zero_iff.mp q.2.2)) ht

theorem range_openExterior : range (T.openExterior h) = (range (T.capMap h))ᶜ := by
  ext x
  constructor
  · rintro ⟨v,rfl⟩ ⟨c,he⟩
    have hi : Function.Injective Cap.inclusion := fun a b H => Prod.ext (Subtype.ext (congrArg (fun q : Cap.Body => (q.1 : ℂ)) H)) (congrArg (fun q : Cap.Body => q.2) H)
    obtain ⟨b,_,hb⟩ := (adjunctionCell_eq_lower_iff Cap.inclusion (T.attach h) hi c ⟨v.1,T.outside_exterior v⟩).mp he
    exact v.2 ⟨tubeRim (h b), ((T.rim_apply (h b)).symm.trans (congrArg Subtype.val hb))⟩
  · intro hx
    rcases (T.pieces_cover h).symm.subset (mem_univ x) with hc | ⟨v,rfl⟩
    · exact (hx hc).elim
    · refine ⟨⟨v.1,?_⟩,rfl⟩
      rintro ⟨⟨z,w⟩,he⟩
      have hn := (T.param_mem_exterior (z,(w : Normal))).mp (he ▸ v.property)
      let y : SphereTwo := ⟨w,mem_sphere_zero_iff_norm.mpr (le_antisymm (mem_closedBall_zero_iff.mp w.2) hn)⟩
      let b := h.symm (z,y)
      apply hx
      refine ⟨Cap.inclusion b, (T.seam_eq h b).trans (congrArg (T.exteriorMap h) (Subtype.ext ?_))⟩
      rw [T.rim_apply, show h b = (z,y) from h.apply_symm_apply _]; exact he

theorem openExterior_openEmbedding : Topology.IsOpenEmbedding (T.openExterior h) := by
  refine ⟨(T.exterior_closedEmbedding h).isEmbedding.comp (Topology.IsEmbedding.subtypeVal.codRestrict _ _),?_⟩
  rw [T.range_openExterior h]
  exact (T.cap_closedEmbedding h).isClosed_range.isOpen_compl

theorem open_patches_cover : range (T.openExterior h) ∪ range (T.openCap h) = univ := by
  rw [T.range_openExterior h,T.range_openCap h]; exact eq_univ_of_forall (fun p => by by_cases hp : p ∈ range (T.capMap h); exact Or.inr (Or.inl hp); exact Or.inl hp)


theorem openCap_inner (b : OpenBody) (hr : ‖(b.1 : ℂ)‖ ≤ 1) : T.openCap h b =
    T.capMap h (⟨b.1,mem_closedBall_zero_iff.mpr hr⟩,b.2) :=
  T.wide_inner h (⟨b.1,mem_closedBall_zero_iff.mpr hr⟩,b.2)

/-- Polar coordinates on the open overlap in the cap. -/
def collarTransition (h : Cap.Boundary ≃ₜ Cap.Boundary) (b : ℂ × SphereTwo) : Model :=
  let q := h (DifferentialGeometry.Topology.Manifold.sphereDirection (1 : Circle) b.1,b.2)
  (q.1, ‖b.1‖ • (q.2 : Normal))

@[simp] theorem collarTransition_norm (b : ℂ × SphereTwo) : ‖(collarTransition h b).2‖ = ‖b.1‖ := by
  simp [collarTransition, norm_smul, norm_eq_of_mem_sphere]

/-- The overlap in the two coordinate systems, with its actual host parametrization. -/
theorem openCap_outer (b : OpenBody) (hr : 1 ≤ ‖(b.1 : ℂ)‖) : T.openCap h b =
    T.exteriorMap h ⟨T.param (collarTransition h ((b.1 : ℂ),b.2)), (T.param_mem_exterior _).mpr (by simpa using hr)⟩ := by
  let p := DifferentialGeometry.Topology.Manifold.sphereCylinderProjection (1 : Circle) (b.1 : ℂ)
  let band : Band := ((p.1,b.2),p.2)
  have hp := DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion_projection (1 : Circle)
    (show ‖(b.1 : ℂ)‖ ∈ Icc (1:ℝ) 2 from ⟨hr,(mem_ball_zero_iff.mp b.1.2).le⟩)
  have he : bandWide band = openInWide b := Prod.ext (Subtype.ext hp) rfl
  have hn := congrArg norm hp
  rw [DifferentialGeometry.Topology.Manifold.norm_sphereCylinderInclusion] at hn
  change 1 + (p.2 : ℝ) = ‖(b.1 : ℂ)‖ at hn
  change T.wideCap h (openInWide b) = _
  rw [← he,T.wide_outer]
  apply congrArg (T.exteriorMap h)
  apply Subtype.ext
  change T.param ((h (p.1,b.2)).1, (1 + (p.2 : ℝ)) • ((h (p.1,b.2)).2 : Normal)) = _
  rw [hn]; rfl

theorem openCap_mem_exteriorPatch_iff (b : OpenBody) : T.openCap h b ∈ range (T.openExterior h) ↔ 1 < ‖(b.1 : ℂ)‖ := by
  by_cases hr : 1 < ‖(b.1 : ℂ)‖
  · refine iff_of_true ?_ hr
    have hx := (T.param_mem_outside (collarTransition h ((b.1 : ℂ),b.2))).mpr (by simpa using hr)
    exact ⟨⟨_,hx⟩,(T.openCap_outer h b hr.le).symm⟩
  · rw [T.range_openExterior h, T.openCap_inner h b (le_of_not_gt hr)]
    exact iff_of_false (fun hn => hn (mem_range_self _)) hr

end SmoothPoincare.Master3.CircleExterior.Chart
