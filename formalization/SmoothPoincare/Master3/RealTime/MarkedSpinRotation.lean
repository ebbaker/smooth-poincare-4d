import SmoothPoincare.Master3.AttachingSpinFrames
import SmoothPoincare.Master3.RealTime.MetricSpinFrames

/-! # Based quaternion rotations in the specified frame cover

For Edward B. Baker III, 4 December 2026 (America/New_York). OpenAI Codex,
gpt-6.2-astra / ultra. F3-RTS-B02 at 4181028aab6d with the set 03 M1 modules.
The starting spin frame fixes the lift of the whole simply connected rotation
parameter space. The full normal-frame turn detects the other sheet.
-/

set_option autoImplicit false
noncomputable section

open DifferentialGeometry.Topology Set Topology
open scoped ContinuousMap Manifold Quaternion

namespace SmoothPoincare.Master3.RealTime

open SpinFour

variable {V : ConnectedClosedOrientedManifold.{0} 4}

private def rotate (a : PositiveFrame V) (p : SpinPair) : PositiveFrame V :=
  Cap.changeFrame a (inCoordinates (rotationProjection p))

private theorem continuous_rotate : Continuous (fun z : PositiveFrame V × SpinPair =>
    rotate z.1 z.2) :=
  Cap.continuous_changeFrame.comp (continuous_fst.prodMk
    (inCoordinates.continuous.comp (continuous_rotationProjection.comp continuous_snd)))

private theorem rotate_one (a : PositiveFrame V) : rotate a 1 = a := by
  change Cap.changeFrame a (inCoordinates (rotationProjection 1)) = a
  rw [inCoordinates_identity, Cap.changeFrame_identity]

private theorem coordinates_mul_apply (p q : SpinPair) (v : EuclideanSpace ℝ (Fin 4)) :
    (inCoordinates (rotationProjection (p * q))).1 v =
      (inCoordinates (rotationProjection p)).1 ((inCoordinates (rotationProjection q)).1 v) := by
  simp only [inCoordinates_apply, rotationProjection, LinearIsometryEquiv.symm_apply_apply,
    spinAction_mul]

private theorem frame_ext_reference {a b : PositiveFrame V} (h : a.point = b.point)
    (he : ∀ v, frameReference a v = frameReference b v) : a = b := by
  obtain ⟨x,ax,hx⟩ := a
  obtain ⟨y,by',hy⟩ := b
  change x = y at h
  subst y
  have hb : ax = by' := DFunLike.ext _ _ fun i =>
    ((frameReference_basis _ i).symm.trans (he _)).trans (frameReference_basis _ i)
  subst by'
  rfl

private theorem rotate_point (a : PositiveFrame V) (p : SpinPair) : (rotate a p).point = a.point :=
  Cap.changeFrame_point _ _

private theorem rotate_reference (a : PositiveFrame V) (p : SpinPair) (v : EuclideanSpace ℝ (Fin 4)) :
    frameReference (rotate a p) v = frameReference a ((inCoordinates (rotationProjection p)).1 v) :=
  Cap.frameReference_changeFrame _ _ _

private theorem rotate_mul (a : PositiveFrame V) (p q : SpinPair) :
    rotate (rotate a p) q = rotate a (p * q) := by
  apply frame_ext_reference (((rotate_point _ _).trans (rotate_point _ _)).trans (rotate_point _ _).symm)
  intro v
  rw [rotate_reference, rotate_reference, rotate_reference, coordinates_mul_apply]

private theorem spinPair_lpc : LocallyPathConnectedSpace SpinPair := by
  let : LocallyPathConnectedSpace SphereThree :=
    ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 3)) SphereThree
  let : LocallyPathConnectedSpace UnitQuaternion :=
    unitQuaternionHomeomorphSphereThree.isOpenEmbedding.locallyPathConnectedSpace
  infer_instance

variable (s : SpinLift V)

private def orbit (u : s.Total) : C(SpinPair, PositiveFrame V) :=
  ⟨rotate (s.projection u), continuous_rotate.comp (continuous_const.prodMk continuous_id)⟩

private theorem existsUnique_orbitLift (u : s.Total) :
    ∃! f : C(SpinPair, s.Total), f 1 = u ∧ s.projection ∘ f = orbit s u := by
  let := spinPair_simplyConnected
  let := spinPair_lpc
  exact s.covering.existsUnique_continuousMap_lifts (orbit s u) 1 u (rotate_one _).symm

/-- Right rotation in the given cover, based at the specified lift of the frame. -/
def markedSpinRotation (u : s.Total) : C(SpinPair, s.Total) :=
  (existsUnique_orbitLift s u).exists.choose

@[simp] theorem markedSpinRotation_one (u : s.Total) : markedSpinRotation s u 1 = u :=
  (existsUnique_orbitLift s u).exists.choose_spec.1

theorem markedSpinRotation_projection (u : s.Total) (p : SpinPair) :
    s.projection (markedSpinRotation s u p) =
      Cap.changeFrame (s.projection u) (inCoordinates (rotationProjection p)) :=
  congrFun (existsUnique_orbitLift s u).exists.choose_spec.2 p

/-- Two successive changes of frame multiply on the right. -/
theorem markedSpinRotation_mul (u : s.Total) (p q : SpinPair) :
    markedSpinRotation s (markedSpinRotation s u p) q = markedSpinRotation s u (p * q) := by
  let := spinPair_simplyConnected
  apply congrFun (s.covering.eq_of_comp_eq (markedSpinRotation s _).continuous
    ((markedSpinRotation s u).continuous.comp (continuous_const.mul continuous_id)) _ (1 : SpinPair) _) q
  · funext k
    simp only [Function.comp_apply, markedSpinRotation_projection]
    exact rotate_mul _ _ _
  · simp

private theorem continuous_markedSpinRotation_at_parameter (p : SpinPair) :
    Continuous (fun u => markedSpinRotation s u p) := by
  let := spinPair_simplyConnected
  let γ := PathConnectedSpace.somePath (1 : SpinPair) p
  let f : C(unitInterval × s.Total, PositiveFrame V) :=
    ⟨fun z => rotate (s.projection z.2) (γ z.1), continuous_rotate.comp
      ((s.covering.continuous.comp continuous_snd).prodMk (γ.continuous.comp continuous_fst))⟩
  let F (z : unitInterval × s.Total) := markedSpinRotation s z.2 (γ z.1)
  have hc : Continuous F := s.covering.isLocalHomeomorph.continuous_lift s.covering.isSeparatedMap f
    (funext fun z => markedSpinRotation_projection s _ _) (by
      simp only [F, Path.source, markedSpinRotation_one]
      exact continuous_id)
    (fun u => (markedSpinRotation s u).continuous.comp γ.continuous)
  simpa only [F, Function.comp_def, Path.target] using hc.comp (continuous_const.prodMk continuous_id :
    Continuous (fun u : s.Total => ((1 : unitInterval), u)))

/-- Rotation is continuous jointly in the initial spin frame and the quaternion pair. -/
theorem continuous_markedSpinRotation :
    Continuous (fun z : s.Total × SpinPair => markedSpinRotation s z.1 z.2) := by
  let := spinPair_lpc
  let B (z : s.Total × SpinPair) := rotate (s.projection z.1) z.2
  have hB : Continuous B := continuous_rotate.comp ((s.covering.continuous.comp continuous_fst).prodMk
    continuous_snd)
  rw [continuous_iff_continuousAt]
  intro ⟨u,p⟩
  let h := s.covering.isLocalHomeomorph
  let e := h.localInverseAt (markedSpinRotation s u p)
  have hs : B (u,p) ∈ e.source := by
    change rotate (s.projection u) p ∈ e.source
    rw [show rotate (s.projection u) p = s.projection (markedSpinRotation s u p) from
      (markedSpinRotation_projection s u p).symm]
    exact h.apply_self_mem_localInverseAt_source
  obtain ⟨U,hU,W,hW,hUW⟩ := mem_nhds_prod_iff.mp (hB.continuousAt (e.open_source.mem_nhds hs))
  obtain ⟨D,⟨hDo,hp,hDc⟩,hDW⟩ := (isOpen_isPathConnected_basis p).mem_iff.mp hW
  have hT : ∀ᶠ u' in 𝓝 u, markedSpinRotation s u' p ∈ e.target :=
    (continuous_markedSpinRotation_at_parameter s p).continuousAt
      (e.open_target.mem_nhds h.self_mem_localInverseAt_target)
  have hlocal : (fun z : s.Total × SpinPair => markedSpinRotation s z.1 z.2) =ᶠ[𝓝 (u,p)]
      (fun z => e (B z)) := by
    filter_upwards [prod_mem_nhds (Filter.inter_mem hU hT) (hDo.mem_nhds hp)] with z hz
    obtain ⟨⟨hu,ht⟩,hd⟩ := hz
    have hmaps : MapsTo (fun k => B (z.1,k)) D e.source :=
      fun k hk => hUW (show (z.1,k) ∈ U ×ˢ W from ⟨hu,hDW hk⟩)
    apply s.covering.eqOn_of_comp_eqOn hDc.isConnected.isPreconnected
      (markedSpinRotation s z.1).continuous.continuousOn
      (e.continuousOn.comp (hB.comp (continuous_const.prodMk continuous_id)).continuousOn hmaps)
      _ hp _ hd
    · intro k hk
      exact (markedSpinRotation_projection s _ _).trans (h.apply_localInverseAt_of_mem (hmaps hk)).symm
    · apply h.injOn_localInverseAt_target ht (e.map_source (hmaps hp))
      exact (markedSpinRotation_projection s _ _).trans (h.apply_localInverseAt_of_mem (hmaps hp)).symm
  exact ((e.continuousAt hs).comp hB.continuousAt).congr_of_eventuallyEq hlocal

/-- The central element changes the actual sheet above any positive frame. -/
theorem markedSpinRotation_central_ne (u : s.Total) :
    markedSpinRotation s u (-(1 : UnitQuaternion), -(1 : UnitQuaternion)) ≠ u := by
  let a := s.projection u
  let γ := normalFrameTurn a
  let z : SpinPair := (-1, -1)
  let e : s.projection ⁻¹' {a} := ⟨u, rfl⟩
  have hz : s.projection (markedSpinRotation s u z) = a := by
    rw [markedSpinRotation_projection]
    have h : rotationProjection z = rotationProjection 1 :=
      Subtype.ext (funext (spinAction_neg_pair 1))
    rw [h, inCoordinates_identity, Cap.changeFrame_identity]
  let e' : s.projection ⁻¹' {a} := ⟨markedSpinRotation s u z, hz⟩
  let Γ : Path u (markedSpinRotation s u z) :=
    (fullTurnLift.map (markedSpinRotation s u).continuous).cast (markedSpinRotation_one s u).symm rfl
  have hm : s.covering.monodromy ⟦γ⟧ e = e' := by
    apply s.covering.monodromy_eq_of_map_eq (Path.Homotopic.Quotient.mk Γ)
    rw [← Path.Homotopic.Quotient.mk_map]
    apply congrArg Path.Homotopic.Quotient.mk
    apply Path.ext
    funext t
    change s.projection (markedSpinRotation s u (fullTurnLift t)) = normalFrameTurn a t
    rw [markedSpinRotation_projection]
    exact Cap.changeFrame_fullTurn a t
  have hmove := (s.monodromyBit_eq_one_iff a _).mp (s.normalFrameTurn_monodromyBit_eq_one a) e
  intro he
  exact hmove (hm.trans (Subtype.ext he))

end SmoothPoincare.Master3.RealTime
