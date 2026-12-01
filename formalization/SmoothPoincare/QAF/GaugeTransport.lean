import SmoothPoincare.MasterTwo.PuncturedDegreeOnePrimitive
import DifferentialGeometry.Tensor.Exterior.Leibniz
import DifferentialGeometry.Tensor.Exterior.Pullback

/-! # Real gauge transport and cutoff curvature

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
-/

open DifferentialGeometry
open scoped Manifold ContDiff

namespace SmoothPoincare.QAF

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

/-- Equality of pulled-back curvatures on a simply connected overlap is
equivalent to an exact change of the pulled-back primitive. -/
theorem curvature_pullback_gauge [I.Boundaryless] [SimplyConnectedSpace M]
    {E' H' N : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E']
    [TopologicalSpace H'] [TopologicalSpace N] [ChartedSpace H' N]
    {J : ModelWithCorners ℝ E' H'} [IsManifold J ∞ N] [BoundarylessManifold J N]
    (T : M → N) (hT : ContMDiff I J ∞ T) (Ai : DifferentialForm I M 1)
    (Aj : DifferentialForm J N 1) :
    Ai.exteriorDerivative = DifferentialForm.pullback T hT Aj.exteriorDerivative ↔
      ∃ f : C^∞⟮I, M; ℝ⟯,
        DifferentialForm.pullback T hT Aj = Ai + (DifferentialForm.ofFunctionMap f).exteriorDerivative := by
  rw [DifferentialForm.exteriorDerivative_pullback]
  let pulled : DifferentialForm I M 1 := DifferentialForm.pullback T hT Aj
  change Ai.exteriorDerivative = pulled.exteriorDerivative ↔
    ∃ f : C^∞⟮I, M; ℝ⟯, pulled = Ai + (DifferentialForm.ofFunctionMap f).exteriorDerivative
  constructor
  · intro h
    have hclosed : (pulled - Ai).exteriorDerivative = 0 := by
      change DifferentialForm.exteriorDerivativeLinearMap 1 (pulled - Ai) = 0
      rw [map_sub]
      change pulled.exteriorDerivative - Ai.exteriorDerivative = 0
      rw [h, sub_self]
    obtain ⟨f, hf⟩ := SmoothPoincare.MasterTwo.exists_function_primitive_of_simplyConnected
      (pulled - Ai) hclosed
    exact ⟨f, by rw [hf]; abel⟩
  · rintro ⟨f, hf⟩
    rw [hf, DifferentialForm.exteriorDerivative_add, DifferentialForm.exteriorDerivative_sq, add_zero]

variable [BoundarylessManifold I M]

/-- The primitive cut off between the original one-form and the
gauge-adjusted replacement one-form. -/
noncomputable def cutoffPrimitive (A₀ A₁ : DifferentialForm I M 1)
    (χ : DifferentialForm I M 0) (f : C^∞⟮I, M; ℝ⟯) : DifferentialForm I M 1 :=
  A₀ + χ.wedge (A₁ + (DifferentialForm.ofFunctionMap f).exteriorDerivative - A₀)

/-- The curvature of the cut-off primitive includes the change of the cutoff itself. -/
theorem cutoffCurvature (A₀ A₁ : DifferentialForm I M 1)
    (χ : DifferentialForm I M 0) (f : C^∞⟮I, M; ℝ⟯) :
    (cutoffPrimitive A₀ A₁ χ f).exteriorDerivative =
      A₀.exteriorDerivative +
        χ.exteriorDerivative.wedge (A₁ + (DifferentialForm.ofFunctionMap f).exteriorDerivative - A₀) +
        χ.wedge (A₁.exteriorDerivative - A₀.exteriorDerivative) := by
  let A := A₁ + (DifferentialForm.ofFunctionMap f).exteriorDerivative - A₀
  have hA : A.exteriorDerivative = A₁.exteriorDerivative - A₀.exteriorDerivative := by
    change DifferentialForm.exteriorDerivativeLinearMap 1
      (A₁ + (DifferentialForm.ofFunctionMap f).exteriorDerivative - A₀) = _
    rw [map_sub, map_add]
    change A₁.exteriorDerivative +
      (DifferentialForm.ofFunctionMap f).exteriorDerivative.exteriorDerivative - A₀.exteriorDerivative = _
    rw [DifferentialForm.exteriorDerivative_sq, add_zero]
  have h := DifferentialForm.exteriorDerivative_wedge χ A
  have hflip : Fin.finAddFlipAssoc (m := 0) (p := 1) (n := 1) = Equiv.refl (Fin 2) := by
    ext i
    rfl
  rw [hflip, DifferentialForm.reindex_refl] at h
  change DifferentialForm.reindex (Equiv.refl (Fin 2)) _ = _ at h
  rw [DifferentialForm.reindex_refl, pow_zero, one_smul, hA] at h
  change (A₀ + χ.wedge A).exteriorDerivative =
    A₀.exteriorDerivative + χ.exteriorDerivative.wedge A +
      χ.wedge (A₁.exteriorDerivative - A₀.exteriorDerivative)
  rw [DifferentialForm.exteriorDerivative_add, h, add_assoc]

omit [BoundarylessManifold I M] in
private theorem zeroForm_wedge_oneForm_apply (χ : DifferentialForm I M 0)
    (a : DifferentialForm I M 1) (x : M) :
    χ.wedge a x = χ.toFunction x • a x := by
  apply ContinuousAlternatingMap.ext
  intro v
  change ContinuousAlternatingMap.wedgeProduct (χ x) (a x) (ContinuousLinearMap.mul ℝ ℝ) v =
    (χ.toFunction x • a x) v
  rw [ContinuousAlternatingMap.wedge_product_eq_alternatization,
    MultilinearMap.alternatization_apply, Finset.sum_eq_single (1 : Equiv.Perm (Fin 1))]
  · simp only [Nat.factorial_zero, Nat.factorial_one, Nat.mul_one, Nat.cast_one, inv_one, one_smul,
      map_one, MultilinearMap.domDomCongr_apply, Equiv.Perm.coe_one]
    change ((χ x).tensorProductMap (a x) (ContinuousLinearMap.mul ℝ ℝ)) v =
      (χ.toFunction x • a x) v
    rw [ContinuousAlternatingMap.tensorProductMap_apply]
    change χ x (v ∘ Fin.castAdd 1) * a x (v ∘ Fin.natAdd 0) = χ.toFunction x * a x v
    have hv₀ : v ∘ Fin.castAdd 1 = (0 : Fin 0 → TangentSpace I x) := Subsingleton.elim _ _
    have hv₁ : v ∘ Fin.natAdd 0 = v := by
      funext j
      have hj : (Fin.natAdd 0 j : Fin 1) = j :=
        (Fin.eq_zero _).trans (Fin.eq_zero _).symm
      exact congrArg v hj
    rw [hv₀, hv₁]
    rfl
  · intro σ _ hσ
    exact (hσ (Subsingleton.elim _ _)).elim
  · simp

/-- On the zero plateau, the cut-off primitive equals the original one-form. -/
theorem cutoffPrimitive_apply_of_zero (A₀ A₁ : DifferentialForm I M 1)
    (χ : DifferentialForm I M 0) (f : C^∞⟮I, M; ℝ⟯) {x : M}
    (hχ : χ.toFunction x = 0) :
    cutoffPrimitive A₀ A₁ χ f x = A₀ x := by
  simp [cutoffPrimitive, zeroForm_wedge_oneForm_apply, hχ]

/-- On the one plateau, the cut-off primitive equals the gauge-adjusted replacement. -/
theorem cutoffPrimitive_apply_of_one (A₀ A₁ : DifferentialForm I M 1)
    (χ : DifferentialForm I M 0) (f : C^∞⟮I, M; ℝ⟯) {x : M}
    (hχ : χ.toFunction x = 1) :
    cutoffPrimitive A₀ A₁ χ f x = (A₁ + (DifferentialForm.ofFunctionMap f).exteriorDerivative) x := by
  change A₀ x + χ.wedge (A₁ + (DifferentialForm.ofFunctionMap f).exteriorDerivative - A₀) x = _
  rw [zeroForm_wedge_oneForm_apply, hχ, one_smul]
  have h : A₀ + (A₁ + (DifferentialForm.ofFunctionMap f).exteriorDerivative - A₀) =
      A₁ + (DifferentialForm.ofFunctionMap f).exteriorDerivative := by abel
  exact congrArg (fun a : DifferentialForm I M 1 => a x) h

end SmoothPoincare.QAF
