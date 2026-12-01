import SmoothPoincare.QAF.CollarBand
import DifferentialGeometry.Topology.Diffeomorph.TimeDependentFlow
import Mathlib.Geometry.Manifold.PartitionOfUnity

/-! # The relative Moser field and its supported time-dependent flow
Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
-/

noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology
namespace SmoothPoincare.QAF

set_option backward.isDefEq.respectTransparency false

local notation "OneForm" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ

theorem contraction_isInvertible_of_positive {F : PoleTwoForm} (hF : 0 < orientedSquare F) :
    F.curryLeft.IsInvertible := by
  let L := ofSubsingletonLIE (𝕜 := ℝ) (E := PoleModel) (F := ℝ) (0 : Fin 1)
  let e : PoleModel ≃ₗ[ℝ] OneForm := (InnerProductSpace.toDual ℝ PoleModel).toLinearEquiv.trans
    L.toLinearEquiv
  let : FiniteDimensional ℝ OneForm := e.finiteDimensional
  have hinj : Function.Injective F.curryLeft := by
    intro v w h
    apply sub_eq_zero.mp
    by_contra hn
    exact contraction_ne_zero_of_orientedSquare_pos hF hn (by rw [map_sub, h, sub_self])
  let A := F.curryLeft.toLinearMap.linearEquivOfInjective hinj e.finrank_eq
  exact ⟨A.toContinuousLinearEquiv, rfl⟩

/-- Solve the contraction equation in the original positive Cartesian orientation. -/
def collarMoserVelocity (F G : PoleModel → PoleTwoForm) (Θ : PoleModel → OneForm)
    (z : ℝ × PoleModel) : PoleModel :=
  (collarInterpolation F G z).curryLeft.inverse (-Θ z.2)

theorem collarMoserVelocity_contraction {F G : PoleModel → PoleTwoForm}
    {Θ : PoleModel → OneForm} {z : ℝ × PoleModel} (h : 0 < orientedSquare (collarInterpolation F G z)) :
    (collarInterpolation F G z).curryLeft (collarMoserVelocity F G Θ z) = -Θ z.2 :=
  (contraction_isInvertible_of_positive h).self_apply_inverse _

theorem collarMoserVelocity_contDiffAt {F G : PoleModel → PoleTwoForm}
    {Θ : PoleModel → OneForm} {z : ℝ × PoleModel} (hF : ContDiffAt ℝ ∞ F z.2)
    (hG : ContDiffAt ℝ ∞ G z.2) (hΘ : ContDiffAt ℝ ∞ Θ z.2)
    (h : 0 < orientedSquare (collarInterpolation F G z)) :
    ContDiffAt ℝ ∞ (collarMoserVelocity F G Θ) z := by
  have hC := (ContinuousAlternatingMap.curryLeft_contMDiff (E := PoleModel) (m := 1)).contDiff
  have hL : ContDiffAt ℝ ∞ (fun w => (collarInterpolation F G w).curryLeft) z :=
    hC.contDiffAt.comp (f := collarInterpolation F G) z (collarInterpolation_contDiffAt hF hG)
  exact ((contraction_isInvertible_of_positive h).contDiffAt_map_inverse.comp z hL).clm_apply
    (hΘ.neg.comp z contDiffAt_snd)

theorem exists_supportedCollarVelocity {s d : ℝ} (hd : 0 < d)
    {F G : PoleModel → PoleTwoForm} {Θ : PoleModel → OneForm}
    (hsmooth : ∀ x : PoleModel, |‖x‖-s| < 2*d →
      ContDiffAt ℝ ∞ F x ∧ ContDiffAt ℝ ∞ G x ∧ ContDiffAt ℝ ∞ Θ x)
    (hpos : ∀ t ∈ Icc (0 : ℝ) 1, ∀ x : PoleModel, |‖x‖-s| ≤ 2*d →
      0 < orientedSquare (collarInterpolation F G (t,x)))
    (hzero : ∀ x : PoleModel, ‖x‖ = s → Θ x = 0) :
    ∃ X : ℝ × PoleModel → PoleModel, ContDiff ℝ ∞ X ∧ HasCompactSupport X ∧
      (∀ z ∈ tsupport X, |‖z.2‖-s| < 2*d) ∧
      (∀ t x, ‖x‖ = s → X (t,x) = 0) ∧
      (∀ t ∈ Icc (0 : ℝ) 1, ∀ x : PoleModel, |‖x‖-s| ≤ d →
        (collarInterpolation F G (t,x)).curryLeft (X (t,x)) = -Θ x) := by
  let K := Icc (0 : ℝ) 1 ×ˢ {x : PoleModel | |‖x‖-s| ≤ d}
  let U := {z : ℝ × PoleModel | |‖z.2‖-s| < 2*d ∧ 0 < orientedSquare (collarInterpolation F G z)}
  have hKsp : IsCompact {x : PoleModel | |‖x‖-s| ≤ d} :=
    (isCompact_closedBall (0 : PoleModel) (s+d)).of_isClosed_subset
      (isClosed_le (continuous_norm.sub continuous_const).abs continuous_const)
      (fun x hx => mem_closedBall_zero_iff.mpr (by linarith [(abs_le.mp (show |‖x‖-s| ≤ d from hx)).2]))
  have hK : IsCompact K := isCompact_Icc.prod hKsp
  have hU : IsOpen U := by
    apply isOpen_iff_mem_nhds.mpr
    intro z hz
    rcases (show |‖z.2‖-s| < 2*d ∧ _ from hz) with ⟨hb,hp⟩
    obtain ⟨hF,hG,_⟩ := hsmooth _ hb
    exact inter_mem (((continuous_norm.comp continuous_snd).sub continuous_const).abs.continuousAt.eventually_lt
      continuousAt_const hb) ((continuous_orientedSquare.continuousAt.comp
        (collarInterpolation_contDiffAt hF hG).continuousAt).eventually_const_lt hp)
  have hKU : K ⊆ U := by
    intro z hz
    have h := hz.2
    change |‖z.2‖-s| ≤ d at h
    exact ⟨by linarith, hpos _ hz.1 _ (by linarith)⟩
  obtain ⟨L,hL,hKL,hLU⟩ := exists_compact_between hK hU hKU
  obtain ⟨η,hηone,hηzero,_⟩ := exists_contMDiffMap_one_nhds_of_subset_interior
    𝓘(ℝ, ℝ × PoleModel) hK.isClosed hKL (n := ⊤)
  let X (z : ℝ × PoleModel) := η z • collarMoserVelocity F G Θ z
  have hsub : tsupport X ⊆ L := by
    apply closure_minimal _ hL.isClosed
    intro z hz
    by_contra hout
    exact hz (by simp [X,hηzero z hout])
  refine ⟨X, contDiff_iff_contDiffAt.mpr ?_, hL.of_isClosed_subset (isClosed_tsupport _) hsub,
    fun z hz => (hLU (hsub hz)).1, ?_, ?_⟩
  · intro z
    by_cases hz : z ∈ U
    · obtain ⟨hF,hG,hΘ⟩ := hsmooth _ hz.1
      exact η.contMDiff.contDiff.contDiffAt.smul (collarMoserVelocity_contDiffAt hF hG hΘ hz.2)
    · exact contDiffAt_const.congr_of_eventuallyEq (notMem_tsupport_iff_eventuallyEq.mp
        (fun hz' => hz (hLU (hsub hz'))))
  · intro t x hx
    simp [X, collarMoserVelocity, hzero x hx]
  · intro t ht x hx
    have he : η (t,x) = 1 := hηone.self_of_nhdsSet _ ⟨ht,hx⟩
    simp only [X, he, one_smul]
    exact collarMoserVelocity_contraction (hpos t ht x (by linarith))

end SmoothPoincare.QAF
