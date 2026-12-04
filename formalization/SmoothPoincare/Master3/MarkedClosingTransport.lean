import SmoothPoincare.Master3.SmoothCircleClosing
import SmoothPoincare.Master3.MarkedTurnTransport
import SmoothPoincare.Master3.AttachingSpinFrames
import DifferentialGeometry.Topology.Manifold.LocalDiffeomorph.Coordinates

/-! # Transport of a closing under a diffeomorphism of chosen tubes

Prepared for Edward B. Baker III on 4 December 2026 (America/New_York), with
OpenAI Codex. F3-E02 at `0903a26a`. The comparison requires the input
charts to agree under the ambient diffeomorphism on the open radius-two
margin around the radius-one cut. The proof uses the actual coordinate
expressions across the seam to establish smoothness on the quotient.
-/
noncomputable section
open Set DifferentialGeometry.Topology Manifold
open scoped Manifold ContDiff ContinuousMap Topology
namespace SmoothPoincare.Master3.CircleExterior.Chart
variable {A B : SpinCase} (T : Chart A) (U : Chart B)
local instance : Fact (Module.finrank ℝ Normal = 2 + 1) := ⟨by simp⟩
variable (f : A.host.Carrier ≃ₘ⟮𝓡 4, 𝓡 4⟯ B.host.Carrier)

/-- Equality on the parametrized open tube, including its radial margin. -/
def Aligned : Prop := ∀ q : Model, f (T.param q) = U.param q

/-- Equality on the open radius-two tube used by the closing atlas. -/
def AlignedOnCut : Prop := ∀ q : Model, ‖q.2‖ < 2 → f (T.param q) = U.param q

theorem Aligned.onCut (hf : T.Aligned U f) : T.AlignedOnCut U f := fun q _ => hf q

private theorem alignedOnCut_inverse (hf : T.AlignedOnCut U f) : U.AlignedOnCut T f.symm :=
  fun q hq => (congrArg f.symm (hf q hq)).symm.trans (f.symm_apply_apply _)

private theorem alignedOnCut_mem (hf : T.AlignedOnCut U f) (p : A.host.Carrier) :
    p ∈ T.exterior ↔ f p ∈ U.exterior := by
  change (¬ ∃ q : Model, _ ∧ T.param q = p) ↔ ¬ ∃ q : Model, _ ∧ U.param q = f p
  constructor
  · rintro hx ⟨q,hq,hp⟩
    exact hx ⟨q,hq,f.injective ((hf q (hq.trans (by norm_num))).trans hp)⟩
  · rintro hx ⟨q,hq,rfl⟩
    exact hx ⟨q,hq,(hf q (hq.trans (by norm_num))).symm⟩

/-- Restrict the ambient diffeomorphism of aligned tubes to their compact exteriors. -/
def alignedExteriorOnCut (hf : T.AlignedOnCut U f) : T.exterior ≃ₜ U.exterior where
  toFun x := ⟨f x,(T.alignedOnCut_mem U f hf _).mp x.2⟩
  invFun x := ⟨f.symm x,(U.alignedOnCut_mem T f.symm (T.alignedOnCut_inverse U f hf) _).mp x.2⟩
  left_inv _ :=  Subtype.ext (f.symm_apply_apply _)
  right_inv _ :=  Subtype.ext (f.apply_symm_apply _)
  continuous_toFun := (f.continuous.comp continuous_subtype_val).subtype_mk _
  continuous_invFun := (f.symm.continuous.comp continuous_subtype_val).subtype_mk _

/-- Restrict a globally aligned ambient comparison to the compact exteriors. -/
def alignedExterior (hf : T.Aligned U f) : T.exterior ≃ₜ U.exterior :=
  T.alignedExteriorOnCut U f (Aligned.onCut T U f hf)

private theorem alignedOnCut_outside (hf : T.AlignedOnCut U f) (p : T.outside) :
    f p ∈ U.outside := by
  rintro ⟨q,hq⟩
  have hr : ‖(q.2 : Normal)‖ < 2 :=
    (mem_closedBall_zero_iff.mp q.2.2).trans_lt (by norm_num)
  exact p.2 ⟨q,f.injective ((hf (q.1,(q.2 : Normal)) hr).trans hq)⟩

/-- The ambient diffeomorphism restricts to the unchanged open exterior patches. -/
def alignedOutsideOnCut (hf : T.AlignedOnCut U f) : T.outside ≃ₘ⟮𝓡 4, 𝓡 4⟯ U.outside where
  toFun x := ⟨f x,T.alignedOnCut_outside U f hf x⟩
  invFun x := ⟨f.symm x,U.alignedOnCut_outside T f.symm (T.alignedOnCut_inverse U f hf) x⟩
  left_inv _ :=  Subtype.ext (f.symm_apply_apply _)
  right_inv _ :=  Subtype.ext (f.apply_symm_apply _)
  contMDiff_toFun := (ContMDiff.subtypeVal_comp_iff U.outside _).mp (f.contMDiff.comp contMDiff_subtype_val)
  contMDiff_invFun := (ContMDiff.subtypeVal_comp_iff T.outside _).mp (f.symm.contMDiff.comp contMDiff_subtype_val)

variable (F : A.spin.Total ≃ₜ B.spin.Total)
variable (hF : ∀ u i, (B.spin.projection (F u)).columns i =
  tangentMap (𝓡 4) (𝓡 4) f ((A.spin.projection u).columns i))

private theorem derivativeFrameMap_native_of_local_alignment (q : Model)
    (h : ∀ x : ℝ × Normal, angle x = q →
      (f ∘ (T.param ∘ angle)) =ᶠ[𝓝 x] U.param ∘ angle) :
    A.spin.derivativeFrameMap B.spin f F hF (T.frame q) = U.frame q := by
  obtain ⟨θ,hθ⟩ := Circle.exp_surjective q.1
  let x : ℝ × Normal := (θ / (2 * Real.pi), q.2)
  have hx : angle x = q := Prod.ext (by
    change Circle.exp (2 * Real.pi * (θ / (2 * Real.pi))) = q.1
    convert hθ using 2
    field_simp) rfl
  have hc := h x hx
  have tangent_eq (v : ℝ × Normal) :
      tangentMap 𝓘(ℝ, ℝ × Normal) (𝓡 4) (f ∘ (T.param ∘ angle)) ⟨x,v⟩ =
        tangentMap 𝓘(ℝ, ℝ × Normal) (𝓡 4) (U.param ∘ angle) ⟨x,v⟩ := by
    refine Bundle.TotalSpace.ext (Filter.EventuallyEq.eq_of_nhds hc) ?_
    have hd := hc.mfderiv_eq (I := 𝓘(ℝ, ℝ × Normal)) (I' := 𝓡 4)
    exact heq_of_eq (DFunLike.congr_fun hd v)
  have cols (v : ℝ × Normal) := tangentMap_comp_at (I := 𝓘(ℝ, ℝ × Normal)) (I' := 𝓡 4)
    (I'' := 𝓡 4) (⟨x,v⟩ : TangentBundle 𝓘(ℝ, ℝ × Normal) (ℝ × Normal))
    (f.mdifferentiable (by simp) _) ((T.smooth.comp smooth_angle).mdifferentiable (by simp) x)
  apply PositiveFrame.columns_injective
  funext i
  rw [A.spin.derivativeFrameMap_columns]
  refine Fin.cases ?_ (fun k => ?_) i
  · have H := cols (1,0)
    rw [tangent_eq,U.frame_derivative,T.frame_derivative,hx] at H
    simpa [PositiveFrame.columns] using H.symm
  · have H := cols (0,EuclideanSpace.single k (1 : ℝ))
    rw [tangent_eq,U.frame_derivative,T.frame_derivative,hx] at H
    simpa [PositiveFrame.columns,EuclideanSpace.single,PiLp.single_apply] using H.symm

/-- Equality of the native frames follows by differentiating the alignment
on the open radius-two tube. -/
theorem derivativeFrameMap_native_onCut (hf : T.AlignedOnCut U f) (q : Model) (hq : ‖q.2‖ < 2) :
    A.spin.derivativeFrameMap B.spin f F hF (T.frame q) = U.frame q := by
  apply T.derivativeFrameMap_native_of_local_alignment U f F hF q
  intro x hx
  have hOpen : IsOpen {y : ℝ × Normal | ‖y.2‖ < 2} :=
    isOpen_lt (continuous_norm.comp continuous_snd) continuous_const
  have hmem : x ∈ {y : ℝ × Normal | ‖y.2‖ < 2} := by
    change ‖(angle x).2‖ < 2
    rwa [hx]
  filter_upwards [hOpen.mem_nhds hmem] with y hy
  exact hf (angle y) hy

/-- Globally aligned tubes give equality of the native frames at every model point. -/
theorem derivativeFrameMap_native (hf : T.Aligned U f) (q : Model) :
    A.spin.derivativeFrameMap B.spin f F hF (T.frame q) = U.frame q :=
  T.derivativeFrameMap_native_of_local_alignment U f F hF q
    (fun _ _ => Filter.Eventually.of_forall (fun y => hf (angle y)))

private theorem monodromy_congr {W : ConnectedClosedOrientedManifold 4} (s : SpinLift W)
    {a b : PositiveFrame W} (γ : Path a a) (δ : Path b b)
    (hab : a = b) (heq : ∀ t, γ t = δ t) :
    s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) =
      s.monodromyBit b (FundamentalGroup.fromPath ⟦δ⟧) := by
  subst b
  rw [show γ = δ from Path.ext (funext heq)]

include F hF in
/-- The given derivative-compatible cover isomorphism preserves the geometric
framing label in aligned tubes. -/
theorem spinFramingLabel_alignedOnCut (hf : T.AlignedOnCut U f) :
    spinFramingLabel (T.framedCore.monodromyBit A.spin) =
      spinFramingLabel (U.framedCore.monodromyBit B.spin) := by
  let d := A.spin.derivativeFrameMap B.spin f F hF
  have hn (z : Circle) : d (T.nativeRadialFrames (z,0)) = U.nativeRadialFrames (z,0) := by
    simpa using T.derivativeFrameMap_native_onCut U f F hF hf (z,0) (by simp)
  let γ := CircleTube.radialFrameLoop T.nativeRadialFrames 0
  let δ := CircleTube.radialFrameLoop U.nativeRadialFrames 0
  apply congrArg spinFramingLabel
  exact (A.spin.monodromyBit_derivativeFrameMap B.spin f F hF γ).symm.trans
    (monodromy_congr B.spin (γ.map d.continuous) δ (hn 1) (fun t => hn (normalTurnCirclePath t)))

include F hF in
/-- A globally aligned derivative-compatible cover isomorphism preserves the framing label. -/
theorem spinFramingLabel_aligned (hf : T.Aligned U f) :
    spinFramingLabel (T.framedCore.monodromyBit A.spin) =
      spinFramingLabel (U.framedCore.monodromyBit B.spin) :=
  T.spinFramingLabel_alignedOnCut U f F hF (Aligned.onCut T U f hf)

variable (j : Bool)
local notation "H" => Cap.attachingHomeomorph j

private theorem closing_smooth_of_patch_formulas {T : Chart A} {U : Chart B}
    (C : T.SmoothAtlas j) (D : U.SmoothAtlas j) (F : T.Closing H → U.Closing H)
    (g : T.outside ≃ₘ⟮𝓡 4, 𝓡 4⟯ U.outside)
    (he : ∀ x, F (T.openExterior H x) = U.openExterior H (g x))
    (hc : ∀ x, F (T.openCap H x) = U.openCap H x) :
    letI := C.charts; letI := D.charts; ContMDiff (𝓡 4) (𝓡 4) ∞ F := by
  let _ := C.charts; let _ := D.charts
  intro p
  rcases (T.open_patches_cover H).symm.subset (mem_univ p) with ⟨x,rfl⟩ | ⟨x,rfl⟩
  · apply (C.exterior_local x).contMDiffAt_of_comp
    exact ((D.exterior_local.contMDiff.comp g.contMDiff).congr he).contMDiffAt
  · apply (C.cap_local x).contMDiffAt_of_comp
    exact (D.cap_local.contMDiff.congr hc).contMDiffAt

/-- Tubes aligned on the open radius-two margin produce diffeomorphic closings for the same label.
The diffeomorphism fixes the cap coordinates and carries the full belt image. -/
theorem exists_closingDiffeomorph_onCut (hf : T.AlignedOnCut U f)
    (C : T.SmoothAtlas j) (D : U.SmoothAtlas j) :
    let _ := C.charts; let _ := D.charts
    ∃ F : T.Closing H ≃ₘ⟮𝓡 4, 𝓡 4⟯ U.Closing H,
      (∀ q, F (T.capMap H q) = U.capMap H q) ∧ F '' T.belt H = U.belt H ∧
      ∀ q, F (T.exteriorMap H q) = U.exteriorMap H (T.alignedExteriorOnCut U f hf q) := by
  let _ := C.charts; let _ := D.charts
  let X := T.alignedExteriorOnCut U f hf
  let g := T.alignedOutsideOnCut U f hf
  have he (q : Cap.Boundary) : X (T.attach H q) = U.attach H q := by
    apply Subtype.ext
    change f (T.rim (H q) : A.host.Carrier) = (U.rim (H q) : B.host.Carrier)
    rw [T.rim_apply,U.rim_apply]
    exact hf _ (by rw [norm_eq_of_mem_sphere (H q).2]; norm_num)
  obtain ⟨F,hX,hcap,hbelt⟩ := T.exists_closingHomeomorph_of_commuting H U H (Equiv.refl _) (Homeomorph.refl _) X
    (fun _ => rfl) he (by simp)
  have hFcap (q : OpenBody) : F (T.openCap H q) = U.openCap H q := by
    by_cases hr : ‖(q.1 : ℂ)‖ ≤ 1
    · rw [T.openCap_inner H q hr,U.openCap_inner H q hr]; exact hcap _
    · have ht := le_of_not_ge hr
      rw [T.openCap_outer H q ht,U.openCap_outer H q ht,hX]
      exact congrArg (U.exteriorMap H) (Subtype.ext (hf _ (by
        rw [collarTransition_norm]
        exact mem_ball_zero_iff.mp q.1.2)))
  have hFx (x : T.outside) : F (T.openExterior H x) = U.openExterior H (g x) := hX _
  have hs := closing_smooth_of_patch_formulas j C D F g hFx hFcap
  have hs' := closing_smooth_of_patch_formulas j D C F.symm g.symm
    (fun x => F.injective ((F.apply_symm_apply _).trans ((hFx _).trans (congrArg (U.openExterior H) (g.apply_symm_apply x))).symm))
    (fun x => F.injective ((F.apply_symm_apply _).trans (hFcap x).symm))
  exact ⟨{F.toEquiv with contMDiff_toFun := hs, contMDiff_invFun := hs'}, hcap, hbelt, hX⟩

/-- Globally aligned tubes produce diffeomorphic closings for the same geometric label. -/
theorem exists_closingDiffeomorph (hf : T.Aligned U f) (C : T.SmoothAtlas j) (D : U.SmoothAtlas j) :
    let _ := C.charts; let _ := D.charts
    ∃ F : T.Closing H ≃ₘ⟮𝓡 4, 𝓡 4⟯ U.Closing H,
      (∀ q, F (T.capMap H q) = U.capMap H q) ∧ F '' T.belt H = U.belt H ∧
      ∀ q, F (T.exteriorMap H q) = U.exteriorMap H (T.alignedExterior U f hf q) :=
  T.exists_closingDiffeomorph_onCut U f j (Aligned.onCut T U f hf) C D

end SmoothPoincare.Master3.CircleExterior.Chart
