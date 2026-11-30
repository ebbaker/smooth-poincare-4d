import SmoothPoincare.MasterTwo.CompactHodgeDirectionCutoff
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-! # Smooth inverse test amplitudes for the compact physical row

Prepared for Edward B. Baker III, 30 November 2026, with OpenAI Codex assistance.
The coefficient matrix, the frequency coordinates and both denominators are explicit.
-/

noncomputable section

open scoped BigOperators ContDiff

namespace SmoothPoincare.MasterTwo

/-- The inverse test coordinate for spatial/directional coordinates in the order `(x, θ)`. -/
def compactHodgeSymbolAmplitude (G : PoleModel → Matrix (Fin 4) (Fin 4) ℝ)
    (N : PoleModel → Fin 4 → Fin 4 → ℝ) (j : Fin 4) (z : PoleModel × PoleModel) : ℝ :=
  (G z.1)⁻¹.mulVec (fun i => (∑ n : Fin 4, z.2 n * N z.1 n i) /
    (∑ k : Fin 4, ∑ n : Fin 4, z.2 k * z.2 n * G z.1 k n)) j

private theorem contDiffAt_det_of_entries {A : PoleModel × PoleModel → Matrix (Fin 4) (Fin 4) ℝ}
    {p : PoleModel × PoleModel} (hA : ∀ i j, ContDiffAt ℝ ∞ (fun z => A z i j) p) :
    ContDiffAt ℝ ∞ (fun z => (A z).det) p := by
  classical
  simp_rw [Matrix.det_apply']
  exact ContDiffAt.sum fun σ _ => contDiffAt_const.mul
    (contDiffAt_prod fun i _ => hA (σ i) i)

private theorem contDiffAt_inv_of_entries {A : PoleModel × PoleModel → Matrix (Fin 4) (Fin 4) ℝ}
    {p : PoleModel × PoleModel} (hA : ∀ i j, ContDiffAt ℝ ∞ (fun z => A z i j) p)
    (hDet : (A p).det ≠ 0) (i j : Fin 4) :
    ContDiffAt ℝ ∞ (fun z => (A z)⁻¹ i j) p := by
  have hAdj : ContDiffAt ℝ ∞ (fun z => (A z).adjugate i j) p := by
    simp_rw [Matrix.adjugate_apply]
    apply contDiffAt_det_of_entries
    intro k n
    by_cases hk : k = j
    · subst k
      simp only [Matrix.updateRow_self]
      exact contDiffAt_const
    · simpa only [Matrix.updateRow_ne hk] using hA k n
  simp_rw [Matrix.inv_def, Matrix.smul_apply, Ring.inverse_eq_inv, smul_eq_mul]
  exact ((contDiffAt_det_of_entries hA).inv hDet).mul hAdj

/-- The given nonsingular inverse and Rayleigh quotient are jointly smooth where their two
scalar denominators are nonzero. The assumptions on smoothness are only entrywise in `x`. -/
theorem compactHodgeSymbolAmplitude_contDiffAt
    {G : PoleModel → Matrix (Fin 4) (Fin 4) ℝ} {N : PoleModel → Fin 4 → Fin 4 → ℝ}
    {x θ : PoleModel}
    (hG : ∀ k n, ContDiffAt ℝ ∞ (fun y => G y k n) x)
    (hN : ∀ n i, ContDiffAt ℝ ∞ (fun y => N y n i) x)
    (hDet : (G x).det ≠ 0)
    (hDenom : (∑ k : Fin 4, ∑ n : Fin 4, θ k * θ n * G x k n) ≠ 0)
    (j : Fin 4) : ContDiffAt ℝ ∞ (compactHodgeSymbolAmplitude G N j) (x, θ) := by
  have hGp (k n : Fin 4) : ContDiffAt ℝ ∞ (fun z : PoleModel × PoleModel => G z.1 k n) (x, θ) :=
    (hG k n).comp (x, θ) contDiffAt_fst
  have hNp (n i : Fin 4) : ContDiffAt ℝ ∞ (fun z : PoleModel × PoleModel => N z.1 n i) (x, θ) :=
    (hN n i).comp (x, θ) contDiffAt_fst
  have hθp (i : Fin 4) : ContDiffAt ℝ ∞ (fun z : PoleModel × PoleModel => z.2 i) (x, θ) :=
    (EuclideanSpace.proj (𝕜 := ℝ) i).contDiff.contDiffAt.comp (x, θ) contDiffAt_snd
  have hDen : ContDiffAt ℝ ∞
      (fun z : PoleModel × PoleModel => ∑ k : Fin 4, ∑ n : Fin 4, z.2 k * z.2 n * G z.1 k n)
      (x, θ) :=
    ContDiffAt.sum fun k _ => ContDiffAt.sum fun n _ => ((hθp k).mul (hθp n)).mul (hGp k n)
  have hNum (i : Fin 4) : ContDiffAt ℝ ∞
      (fun z : PoleModel × PoleModel => ∑ n : Fin 4, z.2 n * N z.1 n i) (x, θ) :=
    ContDiffAt.sum fun n _ => (hθp n).mul (hNp n i)
  unfold compactHodgeSymbolAmplitude Matrix.mulVec dotProduct
  exact ContDiffAt.sum fun i _ =>
    (contDiffAt_inv_of_entries hGp hDet j i).mul ((hNum i).div hDen hDenom)

/-- The four inverse test amplitudes share one bound on the spatial derivative after cutoff.
For each unit direction their supports lie in the original compact cutoff support. -/
theorem compactHodgeSymbolAmplitude_cutoff
    {G : PoleModel → Matrix (Fin 4) (Fin 4) ℝ} {N : PoleModel → Fin 4 → Fin 4 → ℝ}
    {R : ℝ} {χ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ)
    (hSupport : tsupport χ ⊆ Metric.ball (0 : PoleModel) R)
    (hG : ∀ x ∈ Metric.ball (0 : PoleModel) R, ∀ k n,
      ContDiffAt ℝ ∞ (fun y => G y k n) x)
    (hN : ∀ x ∈ Metric.ball (0 : PoleModel) R, ∀ n i,
      ContDiffAt ℝ ∞ (fun y => N y n i) x)
    (hDet : ∀ x ∈ Metric.ball (0 : PoleModel) R, (G x).det ≠ 0)
    (hDenom : ∀ x ∈ Metric.ball (0 : PoleModel) R, ∀ θ : PoleModel, ‖θ‖ = 1 →
      (∑ k : Fin 4, ∑ n : Fin 4, θ k * θ n * G x k n) ≠ 0) :
    (∀ (θ : PoleModel), ‖θ‖ = 1 → ∀ j : Fin 4,
      ContDiff ℝ ∞ (compactHodgeDirectionAmplitude χ (compactHodgeSymbolAmplitude G N j) θ) ∧
        tsupport (compactHodgeDirectionAmplitude χ (compactHodgeSymbolAmplitude G N j) θ) ⊆ tsupport χ ∧
        HasCompactSupport (compactHodgeDirectionAmplitude χ (compactHodgeSymbolAmplitude G N j) θ)) ∧
    (∃ C : ℝ, 0 ≤ C ∧ ∀ θ : PoleModel, ‖θ‖ = 1 → ∀ (x : PoleModel) (j : Fin 4),
      ‖fderiv ℝ (compactHodgeDirectionAmplitude χ (compactHodgeSymbolAmplitude G N j) θ) x‖ ≤ C) := by
  have hJoint (j : Fin 4) (x : PoleModel) (hx : x ∈ Metric.ball (0 : PoleModel) R)
      (θ : PoleModel) (hθ : ‖θ‖ = 1) :
      ContDiffAt ℝ ∞ (compactHodgeSymbolAmplitude G N j) (x, θ) :=
    compactHodgeSymbolAmplitude_contDiffAt (hG x hx) (hN x hx) (hDet x hx)
      (hDenom x hx θ hθ) j
  refine ⟨fun θ hθ j => compactHodgeDirectionAmplitude_smooth hχ hSupport (hJoint j) θ hθ, ?_⟩
  choose C hCnonneg hC using fun j =>
    compactHodgeDirectionAmplitude_fderiv_bound hχ hSupport (hJoint j)
  refine ⟨∑ j, C j, Finset.sum_nonneg (fun j _ => hCnonneg j), fun θ hθ x j => ?_⟩
  exact (hC j θ hθ x).trans (Finset.single_le_sum (fun i _ => hCnonneg i) (Finset.mem_univ j))

end SmoothPoincare.MasterTwo
