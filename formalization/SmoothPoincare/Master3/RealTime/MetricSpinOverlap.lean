import SmoothPoincare.Master3.RealTime.MarkedSpinRotation
import SmoothPoincare.Master3.RealTime.MetricFrameOrbit
import SmoothPoincare.Master3.MarkedTurnTransport

/-! # Transition functions in the actual metric spin cover

For Edward B. Baker III, OpenAI Codex gpt-6.2-astra / ultra, 4 December 2026
(America/New_York), at 4181028aab6d with the M1 working tree. F3-RTS-B02.
All coordinates below retain the supplied spin marking and the original base
point. Transition functions multiply in the order of a right frame action.
-/

set_option autoImplicit false
noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology Set Topology
open scoped ContinuousMap Manifold Quaternion

namespace SmoothPoincare.Master3.RealTime

open SpinFour
variable {V : ConnectedClosedOrientedManifold.{0} 4} (s : SpinLift V)
variable (g : SmoothRiemannianMetric (𝓡 4) V.Carrier)

/-- Rotate an actual positive metric spin frame within the given cover. -/
def metricSpinRotate (u : metricSpinFrames s g) (p : SpinPair) : metricSpinFrames s g :=
  ⟨markedSpinRotation s u.val p, by
    change s.projection (markedSpinRotation s u.val p) ∈ orthonormalPositiveFrames g
    rw [markedSpinRotation_projection]
    exact changeFrame_spin_mem u.property p⟩

theorem metricSpinRotate_projection (u : metricSpinFrames s g) (p : SpinPair) :
    (metricSpinFrameProjection s g (metricSpinRotate s g u p)).val =
      Cap.changeFrame (metricSpinFrameProjection s g u).val (inCoordinates (rotationProjection p)) :=
  markedSpinRotation_projection s _ _

@[simp] theorem metricSpinRotate_one (u : metricSpinFrames s g) :
    metricSpinRotate s g u 1 = u := Subtype.ext (markedSpinRotation_one s _)

theorem metricSpinRotate_mul (u : metricSpinFrames s g) (p q : SpinPair) :
    metricSpinRotate s g (metricSpinRotate s g u p) q = metricSpinRotate s g u (p * q) :=
  Subtype.ext (markedSpinRotation_mul s _ _ _)

theorem continuous_metricSpinRotate :
    Continuous (fun z : metricSpinFrames s g × SpinPair => metricSpinRotate s g z.1 z.2) :=
  ((continuous_markedSpinRotation s).comp
    ((continuous_subtype_val.comp continuous_fst).prodMk continuous_snd)).subtype_mk _

private theorem rotate_fixes_only_one (u : metricSpinFrames s g) (p : SpinPair)
    (h : metricSpinRotate s g u p = u) : p = 1 := by
  let a := (metricSpinFrameProjection s g u).val
  have heq : Cap.changeFrame a (inCoordinates (rotationProjection p)) = a :=
    (metricSpinRotate_projection s g u p).symm.trans
      (congrArg (fun w => (metricSpinFrameProjection s g w).val) h)
  have hc : inCoordinates (rotationProjection p) = inCoordinates (rotationProjection 1) := by
    rw [inCoordinates_identity, ← frameFiberCoordinates_self a]
    apply (frameFiberCoordinates a).symm.injective
    rw [Homeomorph.symm_apply_apply]
    exact Subtype.ext heq
  have hid := inCoordinates_isEmbedding.injective hc
  have hk : p ∈ spinPerm.ker := Equiv.ext (fun x =>
    (congrFun (congrArg Subtype.val hid) x).trans (spinAction_one x))
  rw [← SetLike.mem_coe, spinPerm_ker_eq] at hk
  rcases hk with h1 | hz
  · exact h1
  · change p = (-(1 : UnitQuaternion), -(1 : UnitQuaternion)) at hz
    subst p
    exact (markedSpinRotation_central_ne s u.val (congrArg Subtype.val h)).elim

theorem metricSpinRotate_injective (u : metricSpinFrames s g) :
    Function.Injective (metricSpinRotate s g u) := by
  intro p q hpq
  have h : metricSpinRotate s g u (p * q⁻¹) = u := by
    rw [← metricSpinRotate_mul, hpq, metricSpinRotate_mul, mul_inv_cancel, metricSpinRotate_one]
  exact mul_inv_eq_one.mp (rotate_fixes_only_one s g u _ h)

/-- The spin coordinate from one marked frame to another exists uniquely
over every point of the metric frame bundle's base manifold. -/
theorem existsUnique_metricSpinRotate (u v : metricSpinFrames s g)
    (hpoint : (s.projection v.val).point = (s.projection u.val).point) :
    ∃! p : SpinPair, metricSpinRotate s g u p = v := by
  obtain ⟨p,hp⟩ := exists_changeFrame_spin_eq u.property v.property hpoint
  let w := metricSpinRotate s g u p
  have hproj : metricSpinFrameProjection s g w = metricSpinFrameProjection s g v :=
    Subtype.ext ((metricSpinRotate_projection s g u p).trans hp)
  let z : SpinPair := (-1,-1)
  have hz : rotationProjection z = rotationProjection 1 := Subtype.ext (funext (spinAction_neg_pair 1))
  have hother : metricSpinFrameProjection s g (metricSpinRotate s g w z) =
      metricSpinFrameProjection s g v := by
    apply Subtype.ext
    rw [metricSpinRotate_projection, hz, inCoordinates_identity, Cap.changeFrame_identity, hproj]
  let fiber := metricSpinFrameProjection s g ⁻¹' {metricSpinFrameProjection s g v}
  let w₀ : fiber := ⟨w,hproj⟩
  let w₁ : fiber := ⟨metricSpinRotate s g w z,hother⟩
  have hdiff : w₁ ≠ w₀ := fun eq => markedSpinRotation_central_ne s w.val
    (congrArg (fun f : fiber => f.val.val) eq)
  have hex : ∃ k, metricSpinRotate s g u k = v := by
    by_cases hw : w = v
    · exact ⟨p, hw⟩
    · let v₀ : fiber := ⟨v,rfl⟩
      have hunique := (Nat.card_eq_two_iff' w₀).mp (metricSpinFrameProjection_twoSheets s g _)
      have hsame : w₁ = v₀ := hunique.unique hdiff (fun e => hw (congrArg Subtype.val e).symm)
      exact ⟨p * z, (metricSpinRotate_mul s g u p z).symm.trans (congrArg Subtype.val hsame)⟩
  obtain ⟨k,hk⟩ := hex
  exact ⟨k,hk,fun _ h' => metricSpinRotate_injective s g u (h'.trans hk.symm)⟩

variable {X : Type*} [TopologicalSpace X]
variable (a b : C(X, metricSpinFrames s g))
variable (hab : ∀ x, (s.projection (b x).val).point = (s.projection (a x).val).point)

private theorem spinTotal_t2 : T2Space s.Total := by
  let E := EuclideanSpace ℝ (Fin 4)
  let I := 𝓡 4
  have : T2Space (TangentBundle I V.Carrier) := by
    apply t2Space_iff_disjoint_nhds.mpr
    intro v w hvw
    by_cases hx : v.proj = w.proj
    · let e := trivializationAt E (TangentSpace I) v.proj
      have hv : v ∈ e.source := e.mem_source.mpr (mem_baseSet_trivializationAt _ _ _)
      have hw : w ∈ e.source := e.mem_source.mpr (hx ▸ mem_baseSet_trivializationAt _ _ _)
      have hne : e v ≠ e w := fun h => hvw (e.injOn hv hw h)
      exact (Filter.disjoint_comap (m := ⇑e) (disjoint_nhds_nhds.mpr hne)).mono
        (Filter.tendsto_iff_comap.mp (e.continuousAt hv)) (Filter.tendsto_iff_comap.mp (e.continuousAt hw))
    · have hc := FiberBundle.continuous_proj E (TangentSpace I : V.Carrier → Type)
      exact (Filter.disjoint_comap (m := Bundle.TotalSpace.proj) (disjoint_nhds_nhds.mpr hx)).mono
        (Filter.tendsto_iff_comap.mp hc.continuousAt) (Filter.tendsto_iff_comap.mp hc.continuousAt)
  have : T2Space (PositiveFrame V) :=
    (show IsEmbedding (PositiveFrame.columns (V := V)) from
      ⟨⟨rfl⟩,PositiveFrame.columns_injective⟩).t2Space
  constructor
  intro u v huv
  by_cases hp : s.projection u = s.projection v
  · exact s.covering.isSeparatedMap u v hp huv
  · obtain ⟨U,W,hU,hW,hu,hv,hd⟩ := t2_separation hp
    exact ⟨_,_, hU.preimage s.covering.continuous, hW.preimage s.covering.continuous,
      hu,hv,hd.preimage _⟩

/-- The transition is fixed by these two supplied sections, including its sign. -/
def markedSpinTransition : C(X, SpinPair) := by
  let k (x : X) := (existsUnique_metricSpinRotate s g (a x) (b x) (hab x)).exists.choose
  have hk (x : X) : metricSpinRotate s g (a x) (k x) = b x :=
    (existsUnique_metricSpinRotate s g (a x) (b x) (hab x)).exists.choose_spec
  refine ⟨k, continuous_of_isClosed_graph ?_⟩
  let := spinTotal_t2 s
  have hG : Function.graph k = {z : X × SpinPair | metricSpinRotate s g (a z.1) z.2 = b z.1} := by
    ext ⟨x,p⟩
    change k x = p ↔ metricSpinRotate s g (a x) p = b x
    rw [← hk x, (metricSpinRotate_injective s g (a x)).eq_iff, eq_comm]
  rw [hG]
  exact isClosed_eq ((continuous_metricSpinRotate s g).comp
    ((a.continuous.comp continuous_fst).prodMk continuous_snd)) (b.continuous.comp continuous_fst)

theorem markedSpinTransition_spec (x : X) :
    metricSpinRotate s g (a x) (markedSpinTransition s g a b hab x) = b x :=
  (existsUnique_metricSpinRotate s g (a x) (b x) (hab x)).exists.choose_spec

theorem markedSpinTransition_cocycle (c : C(X, metricSpinFrames s g))
    (hbc : ∀ x, (s.projection (c x).val).point = (s.projection (b x).val).point) (x : X) :
    markedSpinTransition s g a b hab x * markedSpinTransition s g b c hbc x =
      markedSpinTransition s g a c (fun y => (hbc y).trans (hab y)) x := by
  apply metricSpinRotate_injective s g (a x)
  rw [← metricSpinRotate_mul, markedSpinTransition_spec, markedSpinTransition_spec,
    markedSpinTransition_spec]

end SmoothPoincare.Master3.RealTime
