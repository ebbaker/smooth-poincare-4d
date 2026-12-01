import SmoothPoincare.QAF.ShellSphereTrace

/-! # Oriented squares along a fixed angular trace

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF-F10-E03a, the pointwise cut identity in `lem:ball-match`.
-/

noncomputable section

open ContinuousAlternatingMap Manifold SmoothPoincare.MasterTwo
open scoped Manifold

namespace SmoothPoincare.QAF

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "S³" => Metric.sphere (0 : PoleModel) 1
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

private theorem orientedSquare_sub_eq_zero_of_trace_eq {s : ℝ} (hs : 0 < s)
    (n : S³) (F G : PoleTwoForm)
    (h : F.compContinuousLinearMap (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n) =
      G.compContinuousLinearMap (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n)) :
    orientedSquare (G - F) = 0 := by
  classical
  let J : TangentSpace 𝓘₃ n →L[ℝ] PoleModel :=
    mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n
  let D := G - F
  have hD : D.compContinuousLinearMap J = 0 := by
    change compContinuousLinearMapₗ J (G - F) = 0
    rw [map_sub]
    change G.compContinuousLinearMap J - F.compContinuousLinearMap J = 0
    rw [h, sub_self]
  let e := (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis
  let tangent : Fin 3 → PoleModel := J ∘ e
  let normalLine : Submodule ℝ PoleModel := ℝ ∙ n.val
  have hscale : J = s • mvfderiv 𝓘₃ (Subtype.val : S³ → PoleModel) n :=
    mfderiv_shellSphereParameter s n
  have hJ : Function.Injective J := by
    rw [hscale]
    intro x y hxy
    apply injective_mvfderiv_subtypeVal_sphere n
    exact smul_right_injective PoleModel hs.ne' hxy
  have htangent (i : Fin 3) : tangent i ∈ normalLineᗮ := by
    have hr : (mvfderiv 𝓘₃ (Subtype.val : S³ → PoleModel) n).range = normalLineᗮ :=
      range_mvfderiv_subtypeVal n
    let u : TangentSpace 𝓘₃ n := e i
    change J u ∈ normalLineᗮ
    rw [hscale]
    change s • mvfderiv 𝓘₃ (Subtype.val : S³ → PoleModel) n u ∈ normalLineᗮ
    apply Submodule.smul_mem _ s
    rw [← hr]
    exact ⟨u, rfl⟩
  have hn : n.val ∉ Submodule.span ℝ (Set.range tangent) := by
    intro hin
    have ht : n.val ∈ normalLineᗮ :=
      (Submodule.span_le.mpr (by rintro _ ⟨i, rfl⟩; exact htangent i)) hin
    have hline : n.val ∈ normalLine := Submodule.mem_span_singleton_self _
    exact (ne_zero_of_mem_unit_sphere n) (Submodule.disjoint_def.mp
      normalLine.orthogonal_disjoint n.val hline ht)
  let frame : Fin 4 → PoleModel := Fin.cons n.val tangent
  have hind : LinearIndependent ℝ frame :=
    (e.linearIndependent.map' J.toLinearMap (LinearMap.ker_eq_bot.mpr hJ)).finCons hn
  let b := basisOfLinearIndependentOfCardEqFinrank hind (by simp [PoleModel])
  have hb : (⇑b : Fin 4 → PoleModel) = frame :=
    coe_basisOfLinearIndependentOfCardEqFinrank hind _
  have hv : ∀ (w : Fin 2 → Fin 4), (∀ i, w i ≠ 0) → D (b ∘ w) = 0 := by
    intro w hw
    let u : Fin 2 → TangentSpace 𝓘₃ n := fun i => e ((w i).pred (hw i))
    have hu : J ∘ u = b ∘ w := by
      funext i
      rw [Function.comp_apply, hb, Function.comp_apply]
      change tangent ((w i).pred (hw i)) = frame (w i)
      calc
        _ = frame ((w i).pred (hw i)).succ := rfl
        _ = _ := congrArg frame (Fin.succ_pred (w i) (hw i))
    have hEval := DFunLike.congr_fun hD u
    change D (J ∘ u) = 0 at hEval
    rwa [hu] at hEval
  let Q := wedgeProduct D D (ContinuousLinearMap.mul ℝ ℝ)
  have hQ : Q b = 0 := by
    change wedgeProduct D D (ContinuousLinearMap.mul ℝ ℝ) b = 0
    rw [wedge_product_eq_alternatization, MultilinearMap.alternatization_apply]
    apply smul_eq_zero_of_right
    apply Finset.sum_eq_zero
    intro σ _
    rw [MultilinearMap.domDomCongr_apply]
    change Equiv.Perm.sign σ • (D.tensorProductMap D (ContinuousLinearMap.mul ℝ ℝ))
      (b ∘ σ) = 0
    rw [tensorProductMap_apply]
    change Equiv.Perm.sign σ •
      (D (b ∘ (σ ∘ Fin.castAdd 2)) * D (b ∘ (σ ∘ Fin.natAdd 2))) = 0
    by_cases hleft : ∀ i : Fin 2, σ (Fin.castAdd 2 i) ≠ 0
    · rw [hv (σ ∘ Fin.castAdd 2) hleft, zero_mul, smul_zero]
    · push Not at hleft
      obtain ⟨i, hi⟩ := hleft
      have hright (j : Fin 2) : σ (Fin.natAdd 2 j) ≠ 0 := by
        intro hj
        have hk := Fin.val_eq_of_eq (σ.injective (hi.trans hj.symm))
        simp only [Fin.val_castAdd, Fin.val_natAdd] at hk
        omega
      rw [hv (σ ∘ Fin.natAdd 2) hright, mul_zero, smul_zero]
  have hz := (Q.toAlternatingMap.map_basis_eq_zero_iff b).mp hQ
  change Q (EuclideanSpace.basisFun (Fin 4) ℝ) = 0
  exact DFunLike.congr_fun hz _

/-- At a positive-radius cut the oriented square varies affinely along the
line through two Cartesian two-forms with the same full tangential trace. -/
theorem orientedSquare_interpolation_of_trace_eq {s : ℝ} (hs : 0 < s)
    (n : S³) (F G : PoleTwoForm)
    (h : F.compContinuousLinearMap (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n) =
      G.compContinuousLinearMap (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n))
    (t : ℝ) :
    orientedSquare ((1 - t) • F + t • G) =
      (1 - t) * orientedSquare F + t * orientedSquare G := by
  let D := G - F
  have hD : orientedSquare D = 0 := orientedSquare_sub_eq_zero_of_trace_eq hs n F G h
  have hG : F + D = G := by simp [D]
  have hpath : F + t • D = (1 - t) • F + t • G := by
    dsimp [D]
    rw [smul_sub, sub_smul (1 : ℝ) t F, one_smul]
    abel
  have hquad (u : ℝ) :
      orientedSquare (F + u • D) = orientedSquare F + u *
        (wedgeProduct F D (ContinuousLinearMap.mul ℝ ℝ) (EuclideanSpace.basisFun (Fin 4) ℝ) +
          wedgeProduct D F (ContinuousLinearMap.mul ℝ ℝ) (EuclideanSpace.basisFun (Fin 4) ℝ)) := by
    simp only [orientedSquare, add_wedge, wedge_add, smul_wedge, wedge_smul,
      ContinuousAlternatingMap.add_apply, ContinuousAlternatingMap.smul_apply, smul_eq_mul] at hD ⊢
    rw [hD]
    ring
  have hend := hquad 1
  rw [one_smul, hG, one_mul] at hend
  rw [← hpath, hquad, hend]
  ring

end SmoothPoincare.QAF
