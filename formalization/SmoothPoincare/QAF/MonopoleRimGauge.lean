import SmoothPoincare.QAF.MonopoleReducibleEigenline

/-! # Blown-up reducibles in a global spin frame

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
QAF-F-E06, checkout d0e3292c with the working E13 files. Serving telemetry unavailable.
In coordinates centered at the unblown reducible, a Clifford connection differs from the
reference by an imaginary one-form. Store its three real coefficients in the marked
round frame. The two spinor regularities carry their L² norm. Their pointwise values
in the spin frame determine the section. The analytic inputs below express KM's
perturbed equations, gauge covariance, and the single unblown orbit (§§10.3, 12.2,
22.7). The orbit and eigenspace comparisons are proved below. -/

noncomputable section

namespace SmoothPoincare.QAF

abbrev RimConnectionForm (Y : Type*) := Y → Fin 3 → ℝ

/-- Data of the two boundary equations in a spin frame. `logDeriv` is the real
one-form `(1/i) u⁻¹ du`. The connection is the spin connection, so its gauge
translation has coefficient one. `residual` is the unblown connection equation
at zero spinor. The Dirac domain and range can have different Sobolev regularity. -/
structure RimMonopoleEquations (Y W : Type*) [NormedAddCommGroup W] [NormedSpace ℂ W] where
  forms : AddSubgroup (RimConnectionForm Y)
  domain : Submodule ℂ W
  gauge : Subgroup (Y → Circle)
  constant_mem : ∀ z : Circle, (fun _ : Y => z) ∈ gauge
  logDeriv : gauge → forms
  logDeriv_mul : ∀ u v, logDeriv (u * v) = logDeriv u + logDeriv v
  logDeriv_zero : ∀ u, logDeriv u = 0 ↔ ∃ z : Circle, (u : Y → Circle) = fun _ => z
  value : W →ₗ[ℂ] (Y → Fin 2 → ℂ)
  value_injective : Function.Injective value
  onSpinor : gauge → W → W
  value_onSpinor : ∀ u ψ y, value (onSpinor u ψ) y = (↑(u.val y) : ℂ) • value ψ y
  norm_onSpinor : ∀ u ψ, ‖onSpinor u ψ‖ = ‖ψ‖
  domain_invariant : ∀ u (ψ : domain), onSpinor u ψ ∈ domain
  residual : forms → RimConnectionForm Y
  unblown_orbit : ∀ b, residual b = 0 ↔ ∃ u, b = - logDeriv u
  dirac : forms → domain →ₗ[ℂ] W
  covariance : ∀ u b (ψ : domain),
    dirac (b - logDeriv u) ⟨onSpinor u ψ, domain_invariant u ψ⟩ = onSpinor u (dirac b ψ)

namespace RimMonopoleEquations

variable {Y W : Type*} [NormedAddCommGroup W] [NormedSpace ℂ W]
variable (P : RimMonopoleEquations Y W)

private def constantGauge (z : Circle) : P.gauge := ⟨_, P.constant_mem z⟩

private theorem deriv_one : P.logDeriv 1 = 0 := (P.logDeriv_zero _).2 ⟨1, rfl⟩

private theorem deriv_inv (u : P.gauge) : P.logDeriv u⁻¹ = -P.logDeriv u := by
  have h := P.logDeriv_mul u⁻¹ u
  rw [inv_mul_cancel, P.deriv_one] at h
  exact eq_neg_of_add_eq_zero_left h.symm

private theorem spin_one (ψ : W) : P.onSpinor 1 ψ = ψ := by
  apply P.value_injective
  funext y
  simp [P.value_onSpinor]

private theorem spin_mul (u v : P.gauge) (ψ : W) :
    P.onSpinor (u * v) ψ = P.onSpinor u (P.onSpinor v ψ) := by
  apply P.value_injective
  funext y
  simp only [P.value_onSpinor, Subgroup.coe_mul, Pi.mul_apply, Circle.coe_mul, mul_smul]

private theorem spin_smul (u : P.gauge) (z : ℂ) (ψ : W) :
    P.onSpinor u (z • ψ) = z • P.onSpinor u ψ := by
  apply P.value_injective
  funext y
  simp only [P.value_onSpinor, map_smul, Pi.smul_apply]
  exact smul_comm _ _ _

private theorem spin_constant (z : Circle) (ψ : W) :
    P.onSpinor (P.constantGauge z) ψ = (z : ℂ) • ψ := by
  apply P.value_injective
  funext y
  simp [P.value_onSpinor, constantGauge]

/-- The scale is fixed to zero. The retained spinor has L² norm one and solves
`D_{q,B} ψ = t ψ` at its own unblown connection. -/
@[ext] structure Reducible (t : ℝ) where
  connection : P.forms
  spinor : P.domain
  critical : P.residual connection = 0
  normalized : ‖spinor‖ = 1
  eigen : P.dirac connection spinor = (t : ℂ) • (spinor : W)

variable {t : ℝ}

instance : MulAction P.gauge (P.Reducible t) where
  smul u a := {
    connection := a.connection - P.logDeriv u
    spinor := ⟨P.onSpinor u a.spinor, P.domain_invariant u a.spinor⟩
    critical := by
      obtain ⟨v, hv⟩ := (P.unblown_orbit _).1 a.critical
      exact (P.unblown_orbit _).2 ⟨u * v, by rw [hv, P.logDeriv_mul]; abel⟩
    normalized := (P.norm_onSpinor ..).trans a.normalized
    eigen := by rw [P.covariance, a.eigen, P.spin_smul] }
  one_smul a := Reducible.ext (by
    change a.connection - P.logDeriv 1 = _
    rw [P.deriv_one, sub_zero]) (Subtype.ext (P.spin_one _))
  mul_smul u v a := Reducible.ext (by
    change a.connection - P.logDeriv (u * v) = a.connection - P.logDeriv v - P.logDeriv u
    rw [P.logDeriv_mul]
    abel) (Subtype.ext (P.spin_mul ..))

/-- Gauge classes of solutions to the two equations on `Y`, at normal eigenvalue `t`. -/
abbrev GaugeClasses (t : ℝ) := MulAction.orbitRel.Quotient P.gauge (P.Reducible t)

abbrev kernelAt (t : ℝ) := diracEigenspace (P.dirac 0) (t : ℂ)

private def slice (φ : UnitEigenspinor (P.kernelAt t)) : P.Reducible t where
  connection := 0
  spinor := φ.val.val
  critical := (P.unblown_orbit _).2 ⟨1, by rw [P.deriv_one, neg_zero]⟩
  normalized := φ.property
  eigen := (mem_diracEigenspace ..).mp φ.val.property

private theorem slice_rel (φ ψ : UnitEigenspinor (P.kernelAt t)) :
    MulAction.orbitRel P.gauge _ (P.slice φ) (P.slice ψ) ↔
      MulAction.orbitRel Circle _ φ ψ := by
  simp only [MulAction.orbitRel_apply, MulAction.mem_orbit_iff]
  constructor
  · rintro ⟨u, h⟩
    have h0 := congrArg Reducible.connection h
    change 0 - P.logDeriv u = 0 at h0
    obtain ⟨z, hz⟩ := (P.logDeriv_zero _).1 (by simpa using h0)
    have hu : u = P.constantGauge z := Subtype.ext hz
    subst u
    have hψ := congrArg Reducible.spinor h
    have hval := congrArg Subtype.val hψ
    change P.onSpinor (P.constantGauge z) ψ.val.val = (φ.val.val : W) at hval
    exact ⟨z, Subtype.ext (Subtype.ext (Subtype.ext ((P.spin_constant z _).symm.trans hval)))⟩
  · rintro ⟨z, rfl⟩
    refine ⟨P.constantGauge z, Reducible.ext ?_ (Subtype.ext (P.spin_constant z _))⟩
    change 0 - P.logDeriv (P.constantGauge z) = 0
    rw [(P.logDeriv_zero _).2 ⟨z, rfl⟩, sub_zero]

/-- Both directions are on full gauge classes. To reach the connection slice,
apply the inverse of a gauge carrying the reference connection to `b`. Two
ways to reach that slice differ by a constant phase. -/
def gaugeClassEquivPhase (t : ℝ) : P.GaugeClasses t ≃ EigenspinorPhaseQuotient (P.kernelAt t) := by
  let f : EigenspinorPhaseQuotient (P.kernelAt t) → P.GaugeClasses t :=
    Quotient.map P.slice fun φ ψ h => (P.slice_rel φ ψ).2 h
  apply Equiv.symm (Equiv.ofBijective f ⟨?_, ?_⟩)
  · intro x y
    refine Quotient.inductionOn₂ x y fun φ ψ h => ?_
    exact Quotient.sound ((P.slice_rel φ ψ).1 (Quotient.exact h))
  · intro q
    refine Quotient.inductionOn q fun a => ?_
    obtain ⟨u, hu⟩ := (P.unblown_orbit _).1 a.critical
    let b := u⁻¹ • a
    have hb : b.connection = 0 := by
      change a.connection - P.logDeriv u⁻¹ = 0
      rw [hu, P.deriv_inv, sub_self]
    have he := b.eigen
    rw [hb] at he
    let φ : UnitEigenspinor (P.kernelAt t) :=
      ⟨⟨b.spinor, (mem_diracEigenspace ..).mpr he⟩, b.normalized⟩
    refine ⟨Quotient.mk _ φ, Quotient.sound ?_⟩
    apply MulAction.mem_orbit_iff.mpr
    exact ⟨u⁻¹, Reducible.ext hb rfl⟩

/-- The forward map fixes the unblown connection by a gauge and takes the
complex span of the retained spinor. The inverse takes a unit spinor on the
line and pairs it with the reference connection, modulo the full gauge group. -/
def gaugeClassEquivEigenline (t : ℝ) : P.GaugeClasses t ≃
    {L : Submodule ℂ (P.kernelAt t) // Module.finrank ℂ L = 1} :=
  (P.gaugeClassEquivPhase t).trans (eigenspinorPhaseQuotientEquivEigenline _)

end RimMonopoleEquations
end SmoothPoincare.QAF
