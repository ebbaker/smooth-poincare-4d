import SmoothPoincare.QAF.HopfFrameDensity
import SmoothPoincare.QAF.HopfContactBounds
import SmoothPoincare.QAF.PinchRadialCap
import SmoothPoincare.QAF.PinchRamp

/-! # The signed square of the logarithmically ramped cap

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
The density is measured before the relative Moser pullback.
-/
noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Manifold Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold
namespace SmoothPoincare.QAF
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩
set_option backward.isDefEq.respectTransparency false

theorem pinchEulerTrace_hopf : pinchEulerTrace hopfSigma = hopfAlpha := by
  unfold pinchEulerTrace hopfAlpha
  have he : shellSphereParameter 1 = (Subtype.val : RoundLink → PoleModel) := by
    funext n; exact one_smul ℝ n.val
  congr 1

private theorem scaled_pair (F : PoleTwoForm) (u v : PoleModel) (p q : ℝ) :
    F ![p • u,q • v] = p*q * F ![u,v] := by
  have h := F.map_smul_univ (![p,q] : Fin 2 → ℝ) ![u,v]
  have he : (fun i => (![p,q] : Fin 2 → ℝ) i • (![u,v] : Fin 2 → PoleModel) i) = ![p • u,q • v] := by
    funext i; fin_cases i <;> rfl
  rw [he] at h
  simpa only [Fin.prod_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, smul_eq_mul] using h

private theorem reverse_pair {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (F : V [⋀^Fin 2]→L[ℝ] ℝ) (u v : V) : F ![u,v] = -F ![v,u] := by
  have hs : ![v,u] ∘ Equiv.swap (0 : Fin 2) 1 = ![u,v] := by funext i; fin_cases i <;> rfl
  have h := F.toAlternatingMap.map_swap ![v,u] (show (0 : Fin 2) ≠ 1 by decide)
  rwa [hs] at h

theorem pinchRadialCap_density (η : DifferentialForm 𝓘₃ RoundLink 1) {s : ℝ}
    (hs : 0 < s) (c : ℝ) {r : ℝ} (hr : 0 < r) (n : RoundLink) :
    let l := Real.log (r/s)
    let t := pinchRamp l
    let B := hopfAlpha.exteriorDerivative + t • η.exteriorDerivative
    orientedSquare ((pinchRadialCap hopfSigma η pinchRamp pinchRamp_contDiff hs pinchRamp_inner c).exteriorDerivative
      (shellSphereParameter r n)) = 2*c^2 *
      (2*hopfContactCoefficient n (hopfAlpha+t • η) B + deriv pinchRamp l * hopfContactCoefficient n η B) := by
  let l := Real.log (r/s)
  let t := pinchRamp l
  let F : PoleTwoForm := (pinchRadialCap hopfSigma η pinchRamp pinchRamp_contDiff hs pinchRamp_inner c).exteriorDerivative
    (shellSphereParameter r n)
  let e := hopfAngular n
  let f := hopfFrame n
  let B := hopfAlpha.exteriorDerivative + t • η.exteriorDerivative
  have hj (i : Fin 3) : mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter r) n (e i) = r • f i.succ := by
    rw [mfderiv_shellSphereParameter]
    exact congrArg (fun z : PoleModel => r • z) (hopfInclusionD_angular n i)
  have hm (i : Fin 3) : F ![f 0,f i.succ] =
      c*(2*hopfAlpha n ![e i]+(2*t+deriv pinchRamp l)*η n ![e i]) := by
    have h := pinchRadialCap_curvature_mixed hopfSigma η pinchRamp pinchRamp_contDiff hs pinchRamp_inner c hr n (e i)
    change F ![f 0, mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter r) n (e i)] = _ at h
    rw [hj, pinchEulerTrace_hopf] at h
    have he : F ![f 0, r • f i.succ] = r * F ![f 0,f i.succ] := by
      simpa only [one_smul, one_mul] using scaled_pair F (f 0) (f i.succ) 1 r
    rw [he] at h
    apply (mul_left_cancel₀ hr.ne' : ∀ {b c : ℝ}, r*b=r*c → b=c)
    calc _ = _ := h
         _ = _ := by ring
  have hb (i j : Fin 3) : F ![f i.succ,f j.succ] = c * B n ![e i,e j] := by
    have h := pinchRadialCap_curvature_angular hopfSigma η pinchRamp pinchRamp_contDiff hs pinchRamp_inner c hr n (e i) (e j)
    change F ![mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter r) n (e i),mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter r) n (e j)] = _ at h
    rw [hj,hj,scaled_pair,pinchEulerTrace_hopf] at h
    change _ = c*(hopfAlpha.exteriorDerivative n ![e i,e j] + t*η.exteriorDerivative n ![e i,e j])
    apply (mul_left_cancel₀ (mul_ne_zero hr.ne' hr.ne') : ∀ {b c : ℝ}, (r*r)*b=(r*r)*c → b=c)
    calc _ = _ := h
         _ = _ := by ring
  change orientedSquare F = _
  rw [orientedSquare_hopfFrame n F]
  change 2*(F ![f 0,f (0:Fin 3).succ]*F ![f (1:Fin 3).succ,f (2:Fin 3).succ] -
    F ![f 0,f (1:Fin 3).succ]*F ![f (0:Fin 3).succ,f (2:Fin 3).succ] +
    F ![f 0,f (2:Fin 3).succ]*F ![f (0:Fin 3).succ,f (1:Fin 3).succ]) = _
  simp only [hm,hb]
  rw [reverse_pair (B n) (e 0) (e 2)]
  change _ = 2*c^2*(2*hopfContactCoefficient n (hopfAlpha + t • η) B +
    deriv pinchRamp l*hopfContactCoefficient n η B)
  simp only [hopfContactCoefficient, DifferentialForm.add_apply, DifferentialForm.smul_apply,
    ContinuousAlternatingMap.add_apply, ContinuousAlternatingMap.smul_apply, smul_eq_mul, e]
  ring

/-- Strict pre-transport bound, valid also at the center and at the inclusive pinch endpoint. -/
theorem pinchRadialCap_density_gt (η : DifferentialForm 𝓘₃ RoundLink 1)
    (hη : Real.pi/10 ∈ roundBounds 1 η) (hD : (1/10 : ℝ) ∈ roundBounds 1 η.exteriorDerivative)
    {s c : ℝ} (hs : 0 < s) (hc : 0 < c) (x : PoleModel) :
    c^2/14 < orientedSquare ((pinchRadialCap hopfSigma η pinchRamp pinchRamp_contDiff hs pinchRamp_inner c).exteriorDerivative x) := by
  by_cases hx : x = 0
  · subst x
    rw [pinchRadialCap_curvature_center _ _ _ _ _ _ _ (by simpa using mul_pos hs (Real.exp_pos (-5)))]
    have he : orientedSquare (c • hopfSigma) = c^2 * orientedSquare hopfSigma := by
      simp only [orientedSquare, smul_wedge, wedge_smul, ContinuousAlternatingMap.smul_apply, smul_eq_mul]
      ring
    rw [he, orientedSquare_hopfSigma]
    nlinarith [sq_pos_of_pos hc]
  · let r := ‖x‖
    let n := cartesianDirection x
    have hr : 0 < r := norm_pos_iff.mpr hx
    have he : shellSphereParameter r n = x := polarCartesian_radialSection hx
    rw [← he,pinchRadialCap_density η hs c hr n]
    let l := Real.log (r/s)
    let t := pinchRamp l
    let B := hopfAlpha.exteriorDerivative + t • η.exteriorDerivative
    let U := hopfContactCoefficient n (hopfAlpha+t • η) B
    let V := hopfContactCoefficient n η B
    obtain ⟨h₁,h₂⟩ := hopfContactBounds η η.exteriorDerivative hη hD (pinchRamp_range l) n
    change 73/700 < U at h₁
    change |V| < 121/350 at h₂
    have hd := pinchRamp_deriv l
    have hlow : -(121/350 : ℝ) < V := (abs_lt.mp h₂).1
    have hprod := mul_le_mul_of_nonneg_left hlow.le hd.1
    have hcoef : (1:ℝ)/28 < 2*U + deriv pinchRamp l*V := by linarith [hd.2]
    change c^2/14 < 2*c^2*(2*U+deriv pinchRamp l*V)
    nlinarith only [mul_pos (sq_pos_of_pos hc) (sub_pos.mpr hcoef)]

end SmoothPoincare.QAF
