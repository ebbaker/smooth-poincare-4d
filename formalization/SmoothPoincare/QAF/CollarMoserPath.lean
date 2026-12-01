import SmoothPoincare.QAF.CollarExterior
import SmoothPoincare.QAF.CollarFlowEstimate
import SmoothPoincare.QAF.CollarMoserFlow
import SmoothPoincare.QAF.CollarRadialPrimitive

/-! # From the measured full trace to a supported relative Moser path
Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
-/

noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology
namespace SmoothPoincare.QAF

set_option backward.isDefEq.respectTransparency false
local notation "OneForm" => PoleModel [⋀^Fin 1]→L[ℝ] ℝ

/-- The widths, signed primitive and supported field used by the inverse
time-one pullback. All objects refer to the named endpoint curvatures. -/
structure CollarMoserPath (s : ℝ) (U : Set PoleModel) (F G : PoleModel → PoleTwoForm) where
  d : ℝ
  hd : 0 < d
  away : 2*d < s
  inside : ∀ x : PoleModel, |‖x‖-s| ≤ 2*d → x ∈ U
  positive : ∀ t ∈ Icc (0 : ℝ) 1, ∀ x : PoleModel, |‖x‖-s| ≤ 2*d →
    0 < orientedSquare (collarInterpolation F G (t,x))
  theta : PoleModel → OneForm
  radial : theta = collarRadialPrimitive (G-F) s
  theta_smooth : ContDiffOn ℝ ∞ theta {x | |‖x‖-s| < 2*d}
  derivative : ∀ x : PoleModel, |‖x‖-s| < 2*d → extDeriv theta x = G x - F x
  cut_zero : ∀ x : PoleModel, ‖x‖ = s → theta x = 0
  normal_zero : ∀ x : PoleModel, |‖x‖-s| < 2*d → theta x ![x] = 0
  field : ℝ × PoleModel → PoleModel
  smooth : ContDiff ℝ ∞ field
  compact : HasCompactSupport field
  support : ∀ z ∈ tsupport field, |‖z.2‖-s| < 2*d
  fixed : ∀ t x, ‖x‖ = s → field (t,x) = 0
  solves : ∀ t ∈ Icc (0 : ℝ) 1, ∀ x : PoleModel, |‖x‖-s| ≤ d →
    (collarInterpolation F G (t,x)).curryLeft (field (t,x)) = -theta x
  C : ℝ
  nonneg : 0 ≤ C
  trapped : ∀ y : PoleModel, |‖y‖-s| < d * Real.exp (-C) / 2 → ∀ t ∈ Icc (0 : ℝ) 1,
    |‖Diffeomorph.timeDependentFlow field smooth compact 1 t y‖-s| < d

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut

/-- Construct all path data on this very exterior, from tangential equality
alone and positive smooth endpoint primitives on their original domains. -/
theorem nonempty_collarMoserPath (C : OrdinaryCut T q) (E : MarkedPrimitive T (twicePunctured p q))
    {s : ℝ} (hs : 0 < s) {U : Set PoleModel} (hU : IsOpen U)
    (hball : closedBall 0 s ⊆ U ∩ C.freeChart) (A : PoleModel → OneForm)
    (hA : ContDiffOn ℝ ∞ A U) (hpos : ∀ x ∈ U, 0 < orientedSquare (extDeriv A x))
    (htrace : EqualCollarTrace s (extDeriv A) (C.exteriorCoordinateCurvature E)) :
    Nonempty (CollarMoserPath s ((U ∩ C.freeChart) ∩ ({0} : Set PoleModel)ᶜ)
      (extDeriv A) (C.exteriorCoordinateCurvature E)) := by
  let F := extDeriv A
  let G := C.exteriorCoordinateCurvature E
  obtain ⟨d,hd,hds,hall⟩ := C.exists_positiveCollar_of_tangential_eq E hs hU hball A hA hpos htrace
  let W := {x : PoleModel | |‖x‖-s| < 2*d}
  have hW : IsOpen W := isOpen_lt (continuous_norm.sub continuous_const).abs continuous_const
  have haW : cartesianAnnulus (s-2*d) (s+2*d) = W := by
    ext x
    change (s-2*d < ‖x‖ ∧ ‖x‖ < s+2*d) ↔ |‖x‖-s| < 2*d
    rw [abs_lt]
    constructor <;> rintro ⟨h₁,h₂⟩ <;> constructor <;> linarith
  have hinside (x : PoleModel) (hx : |‖x‖-s| ≤ 2*d) := hall 0 ⟨le_rfl,zero_le_one⟩ x hx
  have hF : ContDiffOn ℝ ∞ F W := (DifferentialForm.contDiffOn_extDeriv_infty A hA hU).mono
    (fun x hx => (hinside x (le_of_lt hx)).1.1)
  have hGerm (x : PoleModel) (hx : x ∈ W) := C.exteriorCoordinateCurvature_germ E
    (hinside x (le_of_lt hx)).1.2.1 (hinside x (le_of_lt hx)).2.1
  have hG : ContDiffOn ℝ ∞ G W := fun x hx => (hGerm x hx).1.contDiffWithinAt
  have hB : ContDiffOn ℝ ∞ (G-F) (cartesianAnnulus (s-2*d) (s+2*d)) := haW ▸ hG.sub hF
  have hcl : ∀ x ∈ cartesianAnnulus (s-2*d) (s+2*d), extDeriv (G-F) x = 0 := by
    rw [haW]
    intro x hx
    have hclF : extDeriv F x = 0 := extDeriv_extDeriv_apply
      (hA.contDiffAt (hU.mem_nhds (hinside x (le_of_lt hx)).1.1)) (by simp [minSmoothness_of_isRCLikeNormedField])
    change alternatizeUncurryFin (fderiv ℝ (G-F) x) = 0
    rw [fderiv_sub ((hGerm x hx).1.differentiableAt (by simp))
      ((hF.contDiffAt (hW.mem_nhds hx)).differentiableAt (by simp)), ← alternatizeUncurryFinCLM_apply, map_sub]
    change extDeriv G x - extDeriv F x = 0
    rw [(hGerm x hx).2, hclF, sub_zero]
  obtain ⟨θ,hr,hθ,hD,h₀,hN⟩ := exists_collarRadialPrimitive (s := s) (sub_pos.mpr hds)
    (by linarith) (by linarith) hB hcl (fun n => by
      let L := mfderiv 𝓘(ℝ, EuclideanSpace ℝ (Fin 3)) 𝓘(ℝ, PoleModel) (shellSphereParameter s) n
      change (compContinuousLinearMapₗ L) (G (shellSphereParameter s n) - F (shellSphereParameter s n)) = 0
      rw [map_sub, sub_eq_zero]
      exact (htrace n).symm)
  rw [haW] at hθ hD hN
  have hp := fun t ht x hx => (hall t ht x hx).2.2
  obtain ⟨X,hX,hK,hS,hfix,hsolve⟩ := exists_supportedCollarVelocity (F := F) (G := G) (Θ := θ) hd
    (fun x hx => ⟨hF.contDiffAt (hW.mem_nhds hx),(hGerm x hx).1,hθ.contDiffAt (hW.mem_nhds hx)⟩)
    hp h₀
  obtain ⟨c,hc,_,_,ht⟩ := exists_trappedTerminalCollar hs hd X hX hK hfix
  exact ⟨⟨d,hd,hds,fun x hx => ⟨(hinside x hx).1,(hinside x hx).2.1⟩,hp,
    θ,hr,hθ,hD,h₀,hN,X,hX,hK,hS,hfix,hsolve,c,hc,ht⟩⟩

end OrdinaryCut
end SmoothPoincare.QAF
