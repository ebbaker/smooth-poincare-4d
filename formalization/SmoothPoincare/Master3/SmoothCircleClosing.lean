import SmoothPoincare.Master3.ClosingCapChart
import SmoothPoincare.Master3.CircleAttachingMap
import DifferentialGeometry.Topology.Manifold.SmoothOpenCover
import DifferentialGeometry.Topology.Manifold.InjectiveLocalDiffeomorph
import DifferentialGeometry.Topology.Manifold.ImmersionCriterion

/-! # The smooth atlas of the closed circle surgery

Prepared for Edward B. Baker III, 4 December 2026 (America/New_York), with OpenAI Codex.
F3-E02, manuscript §3 at `0903a26a`. The exterior and extended cap charts are
open embeddings into the same compact Hausdorff adjunction space. Their overlap
is the radial extension of the selected boundary diffeomorphism in the given tube.
-/
noncomputable section
open Set Manifold DifferentialGeometry.Topology Filter
open scoped Manifold ContDiff ContinuousMap Topology
namespace SmoothPoincare.Master3.CircleExterior.Chart
local instance : Fact (Module.finrank ℝ Normal = 2 + 1) := ⟨by simp⟩
attribute [local instance] finrank_real_complex_fact'
abbrev capModel := 𝓘(ℝ, ℂ).prod (𝓡 2)

private def undoPolar (h : Cap.Boundary ≃ₜ Cap.Boundary) (p : Model) : ℂ × SphereTwo :=
  let q := h.symm (p.1,DifferentialGeometry.Topology.Manifold.sphereDirection Cap.north p.2)
  (‖p.2‖ • (q.1 : ℂ), q.2)

private theorem undoPolar_transition (h : Cap.Boundary ≃ₜ Cap.Boundary) (b : ℂ × SphereTwo) (hb : b.1 ≠ 0) :
    undoPolar h (collarTransition h b) = b := by
  dsimp only [undoPolar,collarTransition]
  rw [DifferentialGeometry.Topology.Manifold.sphereDirection_pos_smul _ _ (norm_pos_iff.mpr hb), h.symm_apply_apply]
  simp only [norm_smul, Real.norm_eq_abs, abs_norm, norm_eq_of_mem_sphere, mul_one]
  exact Prod.ext (DifferentialGeometry.Topology.Manifold.norm_smul_sphereDirection (1 : Circle) hb) rfl

private theorem smooth_direction {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {n : ℕ} [Fact (Module.finrank ℝ E = n+1)] (v : Metric.sphere (0:E) 1) {x : E} (hx : x ≠ 0) :
    ContMDiffAt 𝓘(ℝ,E) (𝓡 n) ∞ (DifferentialGeometry.Topology.Manifold.sphereDirection v) x :=
  (DifferentialGeometry.Topology.Manifold.contMDiffOn_sphereDirection v).contMDiffAt (isOpen_compl_singleton.mem_nhds hx)

theorem collarTransition_smoothAt (j : Bool) (b : ℂ × SphereTwo) (hb : b.1 ≠ 0) :
    ContMDiffAt capModel model ∞ (collarTransition (Cap.attachingHomeomorph j)) b := by
  let u := fun b : ℂ × SphereTwo => (DifferentialGeometry.Topology.Manifold.sphereDirection (1 : Circle) b.1,b.2)
  have hu : ContMDiffAt capModel Cap.boundaryModel ∞ u b :=
    ((smooth_direction (1:Circle) hb).comp b contMDiffAt_fst).prodMk contMDiffAt_snd
  have hv := (Cap.attachingDiffeomorph j).contMDiff.contMDiffAt.comp b hu
  exact hv.fst.prodMk (((contDiffAt_norm ℝ hb).contMDiffAt.comp b contMDiffAt_fst).smul (contMDiff_coe_sphere.contMDiffAt.comp b hv.snd))

private theorem undoPolar_smoothAt (j : Bool) (p : Model) (hp : p.2 ≠ 0) :
    ContMDiffAt model capModel ∞ (undoPolar (Cap.attachingHomeomorph j)) p := by
  let u := fun p : Model => (p.1,DifferentialGeometry.Topology.Manifold.sphereDirection Cap.north p.2)
  have hu : ContMDiffAt model Cap.boundaryModel ∞ u p :=
    contMDiffAt_fst.prodMk ((smooth_direction Cap.north hp).comp p contMDiffAt_snd)
  have hv := (Cap.attachingDiffeomorph j).symm.contMDiff.contMDiffAt.comp p hu
  exact (((contDiffAt_norm ℝ hp).contMDiffAt.comp p contMDiffAt_snd).smul (contMDiff_coe_sphere.contMDiffAt.comp p hv.fst)).prodMk hv.snd

variable {A : SpinCase} (T : Chart A) (j : Bool)
local notation "H" => Cap.attachingHomeomorph j
local instance outside_nonempty : Nonempty T.outside :=
  ⟨⟨T.param (1,(2:ℝ) • (Cap.north : Normal)), (T.param_mem_outside _).mpr (by simp [norm_smul,norm_eq_of_mem_sphere])⟩⟩
local instance body_nonempty : Nonempty OpenBody := ⟨(⟨0,by simp [OpenDisk, Metric.mem_ball]⟩,Cap.north)⟩

private def cPatch := (T.openCap_openEmbedding H).toOpenPartialHomeomorph (T.openCap H)
private def xPatch := (T.openExterior_openEmbedding H).toOpenPartialHomeomorph (T.openExterior H)

private def capToExt := (T.cPatch j).trans (T.xPatch j).symm
private def extToCap := (T.xPatch j).trans (T.cPatch j).symm

private theorem forward_formula {b : OpenBody} (hb : b ∈ (T.capToExt j).source) :
    1 < ‖(b.1 : ℂ)‖ ∧ ((T.capToExt j b : T.outside) : A.host.Carrier) =
      T.param (collarTransition H ((b.1 : ℂ),b.2)) := by
  have htgt : (T.xPatch j).target = range (T.openExterior H) := Topology.IsOpenEmbedding.toOpenPartialHomeomorph_target _ _
  have hmem0 : T.cPatch j b ∈ (T.xPatch j).target := hb.2
  have hmem : T.openCap H b ∈ range (T.openExterior H) := htgt ▸ hmem0
  have hr := (T.openCap_mem_exteriorPatch_iff H b).mp hmem
  refine ⟨hr,?_⟩
  have hi := (T.xPatch j).right_inv hmem0
  have hh := T.openCap_outer H b hr.le
  have eqv := (T.exterior_closedEmbedding H).injective (hi.trans hh)
  exact congrArg Subtype.val eqv

private theorem smooth_forward : ContMDiffOn capModel (𝓡 4) ∞ (T.capToExt j) (T.capToExt j).source := by
  intro b hb
  apply (ContMDiffWithinAt.subtypeVal_comp_iff T.outside _ _ _).mp
  let c := fun b : OpenBody => ((b.1 : ℂ),b.2)
  have hc : ContMDiff capModel capModel ∞ c := (contMDiff_subtype_val.comp contMDiff_fst).prodMk contMDiff_snd
  have hr := (T.forward_formula j hb).1
  have hn : (b.1 : ℂ) ≠ 0 := norm_ne_zero_iff.mp (by linarith)
  have hd := T.smooth.contMDiffAt.comp b ((collarTransition_smoothAt j (c b) hn).comp b hc.contMDiffAt)
  exact hd.contMDiffWithinAt.congr (fun z hz => (T.forward_formula j hz).2) (T.forward_formula j hb).2

private theorem smooth_inverse : ContMDiffOn (𝓡 4) capModel ∞ (T.extToCap j) (T.extToCap j).source := by
  obtain ⟨d,hdS,_,hdF⟩ := DifferentialGeometry.Topology.Manifold.exists_partialDiffeomorph_of_injOn
    isOpen_univ (T.localDiffeomorph.isLocalDiffeomorphOn univ) T.openEmbedding.injective.injOn
  have inv (p : Model) : d.symm (T.param p) = p := by rw [← hdF]; exact d.left_inv (hdS ▸ mem_univ _)
  let c := fun b : OpenBody => ((b.1 : ℂ),b.2)
  let v := fun x : T.outside => d.symm (x : A.host.Carrier)
  have coords (x : T.outside) (hx : x ∈ (T.extToCap j).source) :
      v x = collarTransition H (c (T.extToCap j x)) ∧ 1 < ‖((T.extToCap j x).1 : ℂ)‖ := by
    have hy : T.extToCap j x ∈ (T.capToExt j).source := (T.extToCap j).map_source hx
    have he : T.capToExt j (T.extToCap j x) = x := (T.extToCap j).left_inv hx
    obtain ⟨hr,hp⟩ := T.forward_formula j hy
    rw [he] at hp
    exact ⟨(congrArg (fun a : A.host.Carrier => d.symm a) hp).trans (inv _),hr⟩
  intro x hx
  have hdata := coords x hx
  have hc (a : T.outside) (ha : a ∈ (T.extToCap j).source) : c (T.extToCap j a) = undoPolar H (v a) := by
    obtain ⟨hp,hr⟩ := coords a ha
    rw [hp, undoPolar_transition _ _ (norm_ne_zero_iff.mp (by change ‖((T.extToCap j a).1 : ℂ)‖ ≠ 0; linarith))]
  have hdT : (x : A.host.Carrier) ∈ d.target := by
    have hsrc := (T.extToCap j).map_source hx
    have he : T.capToExt j (T.extToCap j x) = x := (T.extToCap j).left_inv hx
    have hp := (T.forward_formula j hsrc).2
    rw [he, ← hdF] at hp
    exact hp ▸ d.map_source (hdS ▸ mem_univ _)
  have hv : ContMDiffAt (𝓡 4) model ∞ v x :=
    (d.symm.contMDiffOn.contMDiffAt (d.open_target.mem_nhds hdT)).comp x contMDiff_subtype_val.contMDiffAt
  have hn : (v x).2 ≠ 0 := by
    apply norm_ne_zero_iff.mp; rw [hdata.1,collarTransition_norm]; change ‖((T.extToCap j x).1 : ℂ)‖ ≠ 0; linarith [hdata.2]
  have he := ((undoPolar_smoothAt j (v x) hn).comp x hv).contMDiffWithinAt.congr (fun a ha => hc a ha) (hc x hx)
  exact ((ContMDiffWithinAt.subtypeVal_comp_iff OpenDisk _ _ _).mp he.fst).prodMk he.snd


/-- A boundaryless four-dimensional smooth atlas compatible with both specified
open coordinate maps on the compact adjunction space. -/
structure SmoothAtlas where
  charts : ChartedSpace (EuclideanSpace ℝ (Fin 4)) (T.Closing H)
  manifold : letI := charts; IsManifold (𝓡 4) ∞ (T.Closing H)
  cap_local : letI := charts; IsLocalDiffeomorph capModel (𝓡 4) ∞ (T.openCap H)
  exterior_local : letI := charts; IsLocalDiffeomorph (𝓡 4) (𝓡 4) ∞ (T.openExterior H)

set_option backward.isDefEq.respectTransparency false in
/-- Construct the smooth atlas using the computed transition in the open annulus. -/
def smoothAtlas : SmoothAtlas T j := by
  let E := EuclideanSpace ℝ (Fin 4)
  let F := ℂ × EuclideanSpace ℝ (Fin 2)
  let V : Bool → Type := fun b => match b with | false => F | true => E
  let W : Bool → Type := fun b => match b with | false => ModelProd ℂ (EuclideanSpace ℝ (Fin 2)) | true => E
  let P : Bool → Type := fun b => match b with | false => OpenBody | true => T.outside
  let vn (i) : NormedAddCommGroup (V i) := by cases i <;> dsimp [V,E,F] <;> infer_instance
  let vs (i) : NormedSpace ℝ (V i) := by cases i <;> dsimp [V,vn,E,F] <;> infer_instance
  let wt (i) : TopologicalSpace (W i) := by cases i <;> dsimp [W,E] <;> infer_instance
  let pt (i) : TopologicalSpace (P i) := by cases i <;> dsimp [P] <;> infer_instance
  let pc (i) : ChartedSpace (W i) (P i) := by cases i <;> dsimp [W,P,wt,pt,E,F] <;> infer_instance
  let K : ∀ i, ModelWithCorners ℝ (V i) (W i) := fun i => match i with
    | false => capModel
    | true => 𝓡 4
  let pm (i) : IsManifold (K i) ∞ (P i) := by cases i <;> dsimp [K,P,pc] <;> infer_instance
  let L0 : F ≃L[ℝ] E := ContinuousLinearEquiv.ofFinrankEq (by simp [E,F,Module.finrank_prod])
  let L : ∀ i, V i ≃L[ℝ] E := fun i => match i with
    | false => L0
    | true => ContinuousLinearEquiv.refl ℝ _
  let f : ∀ i, OpenPartialHomeomorph (P i) (T.Closing H) := fun i => match i with
    | false => T.cPatch j
    | true => T.xPatch j
  have cover (q : T.Closing H) : ∃ i, q ∈ (f i).target := by
    rcases (T.open_patches_cover H).symm.subset (mem_univ q) with hx | hc
    · exact ⟨true, by change q ∈ (T.xPatch j).target; rwa [xPatch, Topology.IsOpenEmbedding.toOpenPartialHomeomorph_target]⟩
    · exact ⟨false, by change q ∈ (T.cPatch j).target; rwa [cPatch, Topology.IsOpenEmbedding.toOpenPartialHomeomorph_target]⟩
  have int (i) : (f i).source ⊆ (K i).interior (P i) := by
    intro x hx; cases i
    · exact (BoundarylessManifold.isInteriorPoint (I := capModel) (x := (x : OpenBody)))
    · exact (BoundarylessManifold.isInteriorPoint (I := 𝓡 4) (x := (x : T.outside)))
  have compat (i k) : ContMDiffOn (K i) (K k) ∞ ((f i).trans (f k).symm) ((f i).trans (f k).symm).source := by
    cases i <;> cases k
    · exact contMDiffOn_id.congr (fun _ hx => (T.cPatch j).left_inv hx.1)
    · exact T.smooth_forward j
    · exact T.smooth_inverse j
    · exact contMDiffOn_id.congr (fun _ hx => (T.xPatch j).left_inv hx.1)
  let R := DifferentialGeometry.Topology.Manifold.exists_smoothAtlas_of_openCover f cover int L compat
  letI C := R.choose
  have hm := R.choose_spec
  refine ⟨C, hm.1, ?_, ?_⟩
  · let d : PartialDiffeomorph capModel (𝓡 4) OpenBody (T.Closing H) ∞ :=
      { (T.cPatch j).toPartialEquiv with open_source := (T.cPatch j).open_source
                                         open_target := (T.cPatch j).open_target
                                         contMDiffOn_toFun := (hm.2 false).1
                                         contMDiffOn_invFun := (hm.2 false).2 }
    intro x; exact ⟨d, mem_univ _, fun _ _ => rfl⟩
  · let d : PartialDiffeomorph (𝓡 4) (𝓡 4) T.outside (T.Closing H) ∞ :=
      { (T.xPatch j).toPartialEquiv with open_source := (T.xPatch j).open_source
                                         open_target := (T.xPatch j).open_target
                                         contMDiffOn_toFun := (hm.2 true).1
                                         contMDiffOn_invFun := (hm.2 true).2 }
    intro x; exact ⟨d, mem_univ _, fun _ _ => rfl⟩


/-- In the constructed smooth atlas the centre sphere is a smooth embedded
sphere with precisely the unparametrized image marked in the closed quotient. -/
theorem belt_smoothEmbedding (C : T.SmoothAtlas j) : letI := C.charts
    Manifold.IsSmoothEmbedding (𝓡 2) (𝓡 4) ∞ (T.beltMap H) ∧ Set.range (T.beltMap H) = T.belt H := by
  let _ := C.charts
  let _ := C.manifold
  let zeroDisk : OpenDisk := ⟨0,by simp [OpenDisk,Metric.mem_ball]⟩
  let k := fun y : SphereTwo => (zeroDisk,y)
  have hk : ContMDiff (𝓡 2) capModel ∞ k := contMDiff_const.prodMk contMDiff_id
  have hmap : (T.beltMap H : SphereTwo → _) = T.openCap H ∘ k := by
    funext y; exact (T.openCap_inner H (k y) (by change ‖(0:ℂ)‖ ≤ 1; norm_num)).symm
  refine ⟨⟨?_,(T.belt_closedEmbedding H).isEmbedding⟩,T.belt_reparametrization H (Equiv.refl _)⟩
  rw [hmap]
  apply DifferentialGeometry.Topology.Manifold.isImmersion_of_injective_mfderiv (by simp) (C.cap_local.contMDiff.comp hk)
  intro y
  rw [mfderiv_comp y (C.cap_local.mdifferentiable (by simp) _) (hk.mdifferentiable (by simp) _)]
  have hLeft : Function.LeftInverse (mfderiv capModel (𝓡 2) Prod.snd (k y)) (mfderiv (𝓡 2) capModel k y) := by
    intro v
    rw [← mfderiv_comp_apply y (mdifferentiableAt_snd (I := 𝓘(ℝ,ℂ)) (I' := 𝓡 2)) (hk.mdifferentiable (by simp) _) v]
    exact DFunLike.congr_fun (mfderiv_id (I := 𝓡 2) (x := y)) v
  let hInv := (C.cap_local (k y)).mfderivToContinuousLinearEquiv (by simp : (∞ : ℕ∞ω) ≠ 0)
  intro v w he
  apply hLeft.injective
  apply hInv.injective
  exact he

end SmoothPoincare.Master3.CircleExterior.Chart
