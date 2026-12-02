import SmoothPoincare.QAF.MonopoleRimGauge
import SmoothPoincare.QAF.MonopoleNegativeRimMarking

/-! # Carrying the round monopole equations to the marked outer rim

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026
(America/New_York). M2F-02-E13-RP, checkout `d0e3292c` with the working E13
modules, Lean `v4.35.0-rc3`, mathlib `c55e6e78`, DifferentialGeometry
`788efe97`. Actual serving model and effort are unavailable.

Use the unit round metric, frame, and spinor coordinates carried along the
marking of the negative outer rim. The spinor type and Sobolev domain stay in
these coordinates. Forms, gauge transformations, and evaluated spinors are
functions on the physical rim. Kronheimer–Mrowka §22.7 supplies the analytic
round model; the transport here preserves the full orbit quotient at every
real normal eigenvalue.
-/

noncomputable section

namespace SmoothPoincare.QAF
namespace RimMonopoleEquations

variable {Y Z W : Type*} [NormedAddCommGroup W] [NormedSpace ℂ W]
variable (P : RimMonopoleEquations Y W) (e : Y ≃ Z)

private def formCoordinates (e : Y ≃ Z) : RimConnectionForm Y ≃+ RimConnectionForm Z :=
  AddEquiv.arrowCongr e (AddEquiv.refl _)

private def gaugeCoordinates (e : Y ≃ Z) : (Y → Circle) ≃* (Z → Circle) :=
  MulEquiv.arrowCongr e (MulEquiv.refl _)

private def valueCoordinates (e : Y ≃ Z) : (Y → Fin 2 → ℂ) ≃ₗ[ℂ] (Z → Fin 2 → ℂ) :=
  LinearEquiv.piCongrLeft' ℂ (fun _ : Y => Fin 2 → ℂ) e

private def formTransport : P.forms ≃+ P.forms.map (formCoordinates e).toAddMonoidHom :=
  (formCoordinates e).addSubgroupMap P.forms

private def gaugeTransport : P.gauge ≃* P.gauge.map (gaugeCoordinates e).toMonoidHom :=
  (gaugeCoordinates e).subgroupMap P.gauge

/-- Express the same equations on `Z` using the frame and norm transported
along `e`. Dirac acts in the original Sobolev coordinates. -/
def reindex : RimMonopoleEquations Z W := by
  let F := P.formTransport e
  let G := P.gaugeTransport e
  let V := valueCoordinates e
  exact {
    forms := P.forms.map (formCoordinates e).toAddMonoidHom
    domain := P.domain
    gauge := P.gauge.map (gaugeCoordinates e).toMonoidHom
    constant_mem := fun z => ⟨fun _ => z, P.constant_mem z, rfl⟩
    logDeriv := fun u => F (P.logDeriv (G.symm u))
    logDeriv_mul := by
      intro u v
      rw [map_mul, P.logDeriv_mul, map_add]
    logDeriv_zero := by
      intro u
      rw [← F.map_zero, F.injective.eq_iff, P.logDeriv_zero]
      constructor
      · rintro ⟨z, hz⟩
        refine ⟨z, funext fun x => ?_⟩
        have h := congrFun hz (e.symm x)
        change u.val (e (e.symm x)) = z at h
        simpa only [e.apply_symm_apply] using h
      · rintro ⟨z, hz⟩
        exact ⟨z, funext fun y => congrFun hz (e y)⟩
    value := V.toLinearMap.comp P.value
    value_injective := V.injective.comp P.value_injective
    onSpinor := fun u => P.onSpinor (G.symm u)
    value_onSpinor := by
      intro u ψ x
      change P.value (P.onSpinor (G.symm u) ψ) (e.symm x) =
        (↑(u.val x) : ℂ) • P.value ψ (e.symm x)
      rw [P.value_onSpinor]
      have hu : (G.symm u).val (e.symm x) = u.val x := congrArg u.val (e.apply_symm_apply x)
      rw [hu]
    norm_onSpinor := fun u => P.norm_onSpinor (G.symm u)
    domain_invariant := fun u => P.domain_invariant (G.symm u)
    residual := fun b => formCoordinates e (P.residual (F.symm b))
    unblown_orbit := by
      intro b
      rw [← (formCoordinates e).map_zero, (formCoordinates e).injective.eq_iff, P.unblown_orbit]
      constructor
      · rintro ⟨u, hu⟩
        refine ⟨G u, ?_⟩
        rw [G.symm_apply_apply, ← F.map_neg, ← hu, F.apply_symm_apply]
      · rintro ⟨u, hu⟩
        exact ⟨G.symm u, F.injective (by rw [F.apply_symm_apply, F.map_neg, hu])⟩
    dirac := fun b => P.dirac (F.symm b)
    covariance := by
      intro u b ψ
      rw [map_sub, F.symm_apply_apply]
      exact P.covariance (G.symm u) (F.symm b) ψ }

/-- All connection forms are carried by precomposition with the inverse marking. -/
def reindexFormEquiv : P.forms ≃+ (P.reindex e).forms := P.formTransport e

/-- The transported gauge subgroup is the image of the whole round gauge group. -/
def reindexGaugeEquiv : P.gauge ≃* (P.reindex e).gauge := P.gaugeTransport e

@[simp] theorem reindexFormEquiv_apply (b : P.forms) (x : Z) :
    (P.reindexFormEquiv e b).val x = b.val (e.symm x) := rfl

@[simp] theorem reindexGaugeEquiv_apply (u : P.gauge) (x : Z) :
    (P.reindexGaugeEquiv e u).val x = u.val (e.symm x) := rfl

theorem reindexForm_mem_iff (b : RimConnectionForm Z) :
    b ∈ (P.reindex e).forms ↔ b ∘ e ∈ P.forms :=
  AddSubgroup.mem_map_equiv (f := formCoordinates e)

theorem reindexGauge_mem_iff (u : Z → Circle) :
    u ∈ (P.reindex e).gauge ↔ u ∘ e ∈ P.gauge :=
  Subgroup.mem_map_equiv (f := gaugeCoordinates e)

@[simp] theorem reindex_value (ψ : W) (x : Z) :
    (P.reindex e).value ψ x = P.value ψ (e.symm x) := rfl

@[simp] theorem reindex_logDeriv (u : P.gauge) :
    (P.reindex e).logDeriv (P.reindexGaugeEquiv e u) = P.reindexFormEquiv e (P.logDeriv u) := by
  change P.formTransport e (P.logDeriv ((P.gaugeTransport e).symm (P.gaugeTransport e u))) = _
  rw [MulEquiv.symm_apply_apply]
  rfl

@[simp] theorem reindex_dirac (b : P.forms) :
    (P.reindex e).dirac (P.reindexFormEquiv e b) = P.dirac b := by
  change P.dirac ((P.formTransport e).symm (P.formTransport e b)) = _
  rw [AddEquiv.symm_apply_apply]

@[simp] theorem reindex_dirac_zero :
    (P.reindex e).dirac 0 = P.dirac 0 := by
  rw [← (P.reindexFormEquiv e).map_zero, P.reindex_dirac]

/-- The very same subspace of the retained Sobolev domain, with its given norm. -/
@[simp] theorem kernelAt_reindex (t : ℝ) : (P.reindex e).kernelAt t = P.kernelAt t := by
  unfold kernelAt
  rw [P.reindex_dirac_zero]
  rfl

/-- Reindex the actual solution pair before taking any quotient. -/
def reindexReducible (t : ℝ) : P.Reducible t ≃ (P.reindex e).Reducible t where
  toFun b := {
    connection := P.reindexFormEquiv e b.connection
    spinor := b.spinor
    critical := by
      change formCoordinates e (P.residual ((P.formTransport e).symm
        (P.formTransport e b.connection))) = 0
      rw [AddEquiv.symm_apply_apply, b.critical, map_zero]
    normalized := b.normalized
    eigen := by rw [P.reindex_dirac]; exact b.eigen }
  invFun b := {
    connection := (P.reindexFormEquiv e).symm b.connection
    spinor := b.spinor
    critical := by
      have h := b.critical
      change formCoordinates e (P.residual ((P.formTransport e).symm b.connection)) = 0 at h
      exact (formCoordinates e).injective (h.trans (map_zero (formCoordinates e)).symm)
    normalized := b.normalized
    eigen := b.eigen }
  left_inv b := Reducible.ext ((P.reindexFormEquiv e).symm_apply_apply b.connection) rfl
  right_inv b := Reducible.ext ((P.reindexFormEquiv e).apply_symm_apply b.connection) rfl

@[simp] theorem reindexReducible_smul (t : ℝ) (u : P.gauge) (b : P.Reducible t) :
    P.reindexReducible e t (u • b) = P.reindexGaugeEquiv e u • P.reindexReducible e t b := by
  apply Reducible.ext
  · change P.reindexFormEquiv e (b.connection - P.logDeriv u) =
      P.reindexFormEquiv e b.connection - (P.reindex e).logDeriv (P.reindexGaugeEquiv e u)
    rw [P.reindex_logDeriv, map_sub]
  · apply Subtype.ext
    change P.onSpinor u b.spinor = P.onSpinor ((P.gaugeTransport e).symm (P.gaugeTransport e u)) b.spinor
    rw [MulEquiv.symm_apply_apply]

/-- Full gauge classes agree at each normal eigenvalue through the marked
transport of the solutions and all gauge transformations. -/
def reindexGaugeClassesEquiv (t : ℝ) : P.GaugeClasses t ≃ (P.reindex e).GaugeClasses t :=
  Quotient.congr (P.reindexReducible e t) fun b c => by
    simp only [MulAction.orbitRel_apply, MulAction.mem_orbit_iff]
    constructor
    · rintro ⟨u, hu⟩
      exact ⟨P.reindexGaugeEquiv e u, (P.reindexReducible_smul e t u c).symm.trans
        (congrArg (P.reindexReducible e t) hu)⟩
    · rintro ⟨u, hu⟩
      obtain ⟨v, rfl⟩ := (P.reindexGaugeEquiv e).surjective u
      exact ⟨v, (P.reindexReducible e t).injective ((P.reindexReducible_smul e t v c).trans hu)⟩

end RimMonopoleEquations

open DifferentialGeometry Manifold SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

variable {H M W : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [NormedAddCommGroup W] [NormedSpace ℂ W] {p : M}

/-- The round analytic datum induces equations on the actual contact sphere
endowed with the unit round geometry of its negative marking. -/
abbrev MarkedEnd.outerSphereRimEquations (T : MarkedEnd I p) (a : Fin 3 → ℝ)
    (P : RimMonopoleEquations RoundLink W) : RimMonopoleEquations (contactOuterGerm T a).sphere W :=
  P.reindex (T.outerSphereHomeomorph a).toEquiv

/-- The spectrum's classes on the standard round sphere and the genuine
marked rim are compared at the same real eigenvalue. -/
def MarkedEnd.outerSphereGaugeClassesEquiv (T : MarkedEnd I p) (a : Fin 3 → ℝ)
    (P : RimMonopoleEquations RoundLink W) (t : ℝ) :
    P.GaugeClasses t ≃ (T.outerSphereRimEquations a P).GaugeClasses t :=
  P.reindexGaugeClassesEquiv (T.outerSphereHomeomorph a).toEquiv t

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

/-- When the round gauge regularity is smooth, it is exactly smoothness of
the gauge on the physical rim for the restricted atlas. -/
theorem MarkedEnd.outerSphereGauge_smooth_iff (T : MarkedEnd I p) (a : Fin 3 → ℝ)
    (u : (contactOuterGerm T a).sphere → Circle) :
    letI := T.outerSphereChartedSpace a
    ContMDiff 𝓘₃ (𝓡 1) ∞ (u ∘ T.outerSphereHomeomorph a) ↔ ContMDiff 𝓘₃ (𝓡 1) ∞ u := by
  let := T.outerSphereChartedSpace a
  let e := T.outerSphereDiffeomorph a
  constructor
  · intro h
    refine (h.comp e.symm.contMDiff).congr fun x => ?_
    exact (congrArg u ((T.outerSphereHomeomorph a).apply_symm_apply x)).symm
  · intro h
    exact h.comp e.contMDiff

end SmoothPoincare.QAF
