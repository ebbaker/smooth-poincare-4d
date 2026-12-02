import Mathlib.Analysis.Complex.Circle
import Mathlib.LinearAlgebra.Projectivization.Basic

/-! # Residual phase quotient at a reducible connection

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
E13-RQ, checkout `d0e3292c` with the pinned Lean libraries. Actual serving
model and effort unavailable. Kronheimer–Mrowka, *Monopoles and Three-Manifolds*
(2007), Proposition 10.3.1, Proposition 12.2.5 and §22.7, give the geometric
application to the perturbed Dirac operator at a reducible connection.

The calculation here uses a complex normed space, an operator on a specified
linear domain and the residual group of constant phases. In the geometric
application the norm is the ambient `L²` norm on that domain. Identification of
the connection slice and the perturbed operator, reality and simplicity of the
spectrum, and the grading of its critical points are geometric inputs.
-/

noncomputable section

open Metric Module

namespace SmoothPoincare.QAF

variable {H : Type*} [NormedAddCommGroup H] [NormedSpace ℂ H]

/-- The eigenspace of a complex-linear operator with domain `V`, equipped with
the norm inherited from `H`. The map is allowed an unbounded realization in `H`. -/
def diracEigenspace {V : Submodule ℂ H} (D : V →ₗ[ℂ] H) (eigenvalue : ℂ) : Submodule ℂ V :=
  LinearMap.ker (D - eigenvalue • V.subtype)

@[simp]
theorem mem_diracEigenspace {V : Submodule ℂ H} (D : V →ₗ[ℂ] H) (eigenvalue : ℂ) (v : V) :
    v ∈ diracEigenspace D eigenvalue ↔ D v = eigenvalue • (v : H) := by
  simp [diracEigenspace, sub_eq_zero]

/-- Unit vectors in a complex eigenspace or a submodule of homogeneous solutions. -/
abbrev UnitEigenspinor (E : Submodule ℂ H) := {v : E // ‖v‖ = 1}

variable {E : Submodule ℂ H}

theorem UnitEigenspinor.ne_zero (u : UnitEigenspinor E) : (u : E) ≠ 0 := by
  intro h
  simpa [h] using u.property

instance : MulAction Circle (UnitEigenspinor E) where
  smul z u := ⟨z • (u : E), (z.norm_smul (u : E)).trans u.property⟩
  one_smul u := Subtype.ext (one_smul Circle (u : E))
  mul_smul z w u := Subtype.ext (mul_smul z w (u : E))

/-- The constant phase action multiplies the spinor by the corresponding unit
complex number. -/
@[simp]
theorem UnitEigenspinor.coe_circle_smul (z : Circle) (u : UnitEigenspinor E) :
    (↑(z • u) : E) = (z : ℂ) • (u : E) := rfl

@[simp]
theorem UnitEigenspinor.ambient_circle_smul (z : Circle) (u : UnitEigenspinor E) :
    (z • u).val.val = (z : ℂ) • u.val.val := rfl

/-- Normalized spinors are in the same circle orbit exactly when they span
the same complex line. -/
theorem unitEigenspinor_orbitRel_iff_span_eq (u v : UnitEigenspinor E) :
    MulAction.orbitRel Circle (UnitEigenspinor E) u v ↔
      Submodule.span ℂ {(u : E)} = Submodule.span ℂ {(v : E)} := by
  rw [MulAction.orbitRel_apply, MulAction.mem_orbit_iff]
  constructor
  · rintro ⟨z, rfl⟩
    rw [UnitEigenspinor.coe_circle_smul]
    exact Submodule.span_singleton_smul_eq (isUnit_iff_ne_zero.mpr z.coe_ne_zero) _
  · intro h
    have hu : (u : E) ∈ Submodule.span ℂ {(v : E)} :=
      h ▸ Submodule.mem_span_singleton_self (u : E)
    obtain ⟨z, hz⟩ := Submodule.mem_span_singleton.mp hu
    have hz_norm : ‖z‖ = 1 := by
      calc
        ‖z‖ = ‖z • (v : E)‖ := by rw [norm_smul, v.property, mul_one]
        _ = 1 := by rw [hz, u.property]
    exact ⟨⟨z, mem_sphere_zero_iff_norm.mpr hz_norm⟩, Subtype.ext hz⟩

/-- Gauge classes for the residual group after fixing the reducible connection. -/
abbrev EigenspinorPhaseQuotient (E : Submodule ℂ H) :=
  MulAction.orbitRel.Quotient Circle (UnitEigenspinor E)

/-- Normalize a nonzero eigenspinor by its ambient norm. -/
def unitEigenspinorOfNonzero (v : E) (hv : v ≠ 0) : UnitEigenspinor E :=
  ⟨(↑‖v‖⁻¹ : ℂ) • v, by
    rw [norm_smul, Complex.norm_of_nonneg (inv_nonneg.mpr (norm_nonneg v)),
      inv_mul_cancel₀ (norm_ne_zero_iff.mpr hv)]⟩

@[simp]
theorem span_unitEigenspinorOfNonzero (v : E) (hv : v ≠ 0) :
    Submodule.span ℂ {(unitEigenspinorOfNonzero v hv : E)} = Submodule.span ℂ {v} := by
  apply Submodule.span_singleton_smul_eq
  exact isUnit_iff_ne_zero.mpr (Complex.ofReal_ne_zero.mpr (inv_ne_zero (norm_ne_zero_iff.mpr hv)))

private def unitEigenspinorOfEigenline (L : {L : Submodule ℂ E // finrank ℂ L = 1}) :
    UnitEigenspinor E :=
  let p := Projectivization.mk'' L.1 L.2
  unitEigenspinorOfNonzero p.rep p.rep_nonzero

private theorem span_unitEigenspinorOfEigenline (L : {L : Submodule ℂ E // finrank ℂ L = 1}) :
    Submodule.span ℂ {(unitEigenspinorOfEigenline L : E)} = L.1 := by
  rw [unitEigenspinorOfEigenline, span_unitEigenspinorOfNonzero,
    ← Projectivization.submodule_eq, Projectivization.submodule_mk'']

/-- A residual phase orbit goes to the complex span of its spinor. The inverse
normalizes a representative of the line and takes its phase orbit. -/
def eigenspinorPhaseQuotientEquivEigenline (E : Submodule ℂ H) :
    EigenspinorPhaseQuotient E ≃ {L : Submodule ℂ E // finrank ℂ L = 1} where
  toFun := Quotient.lift
    (fun u => ⟨Submodule.span ℂ {(u : E)}, finrank_span_singleton u.ne_zero⟩)
    (fun u v h => Subtype.ext ((unitEigenspinor_orbitRel_iff_span_eq u v).mp h))
  invFun L := Quotient.mk _ (unitEigenspinorOfEigenline L)
  left_inv q := by
    refine Quotient.inductionOn q fun u => ?_
    apply Quotient.sound
    exact (unitEigenspinor_orbitRel_iff_span_eq _ _).mpr (span_unitEigenspinorOfEigenline _)
  right_inv L := Subtype.ext (span_unitEigenspinorOfEigenline L)

@[simp]
theorem eigenspinorPhaseQuotientEquivEigenline_apply_mk (u : UnitEigenspinor E) :
    (eigenspinorPhaseQuotientEquivEigenline E (Quotient.mk _ u)).1 =
      Submodule.span ℂ {(u : E)} := rfl

/-- The inverse of the line map can use any chosen nonzero generator. -/
@[simp]
theorem eigenspinorPhaseQuotientEquivEigenline_symm_apply_span (v : E) (hv : v ≠ 0) :
    (eigenspinorPhaseQuotientEquivEigenline E).symm
        ⟨Submodule.span ℂ {v}, finrank_span_singleton hv⟩ =
      Quotient.mk _ (unitEigenspinorOfNonzero v hv) := by
  apply (eigenspinorPhaseQuotientEquivEigenline E).injective
  rw [Equiv.apply_symm_apply]
  exact Subtype.ext (span_unitEigenspinorOfNonzero v hv).symm

/-- An eigenspace of complex dimension one gives exactly one residual gauge
class. For a restricted operator use `E := diracEigenspace D eigenvalue`. -/
def simpleEigenvaluePhaseQuotientEquiv (E : Submodule ℂ H) (h : finrank ℂ E = 1) :
    EigenspinorPhaseQuotient E ≃ PUnit.{1} := by
  letI : FiniteDimensional ℂ E := Module.finite_of_finrank_pos (by rw [h]; exact Nat.one_pos)
  letI : Unique {L : Submodule ℂ E // finrank ℂ L = 1} :=
    { default := ⟨⊤, (finrank_top ℂ E).trans h⟩
      uniq := fun L => Subtype.ext (Submodule.eq_top_of_finrank_eq (L.property.trans h.symm)) }
  exact (eigenspinorPhaseQuotientEquivEigenline E).trans (Equiv.equivPUnit _)

end SmoothPoincare.QAF
