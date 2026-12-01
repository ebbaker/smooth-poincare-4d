import Mathlib.Geometry.Manifold.SmoothApprox
import SmoothPoincare.QAF.ClutchCollar
import SmoothPoincare.QAF.ClutchDegrees

/-! # Relative smoothing of a quaternionic clutch factor

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
QAF-F09-E02 component A uses checkout `c6c8e6e9` and framing section blob
`181c2647`. Independent serving metadata are unavailable.
-/

noncomputable section

open Manifold Metric Set SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Quaternion Topology

namespace SmoothPoincare.QAF

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘ℍ" => 𝓘(ℝ, ℍ)
local notation "𝓘cyl" => ModelWithCorners.prod 𝓘(ℝ, ℝ) 𝓘₃
local notation "S³" => Metric.sphere (0 : PoleModel) 1
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

/-- Smoothly realize the given continuous homotopy of unit quaternion factors,
fixing the prescribed smooth endpoints on the two closed time plateaus and staying
within distance one of the stationary reparametrization. -/
theorem exists_smoothClutchFactor_close {f g : C(S³, ClutchSphere)}
    (hf : ContMDiff 𝓘₃ 𝓘ℍ ∞ (fun u => (f u : ℍ)))
    (hg : ContMDiff 𝓘₃ 𝓘ℍ ∞ (fun u => (g u : ℍ)))
    (hom : f.Homotopy g) :
    ∃ H : ℝ × S³ → ℍ, ContMDiff 𝓘cyl 𝓘ℍ ∞ H ∧ (∀ p, ‖H p‖ = 1) ∧
      (∀ t ≤ (1 : ℝ) / 4, ∀ u, H (t, u) = (f u : ℍ)) ∧
      (∀ t : ℝ, 3 / 4 ≤ t → ∀ u, H (t, u) = (g u : ℍ)) ∧
      (∀ p, dist (H p) (hom
        (⟨clutchCollarTime (1 / 3) (2 / 3) p.1, clutchCollarTime_mem_Icc _ _ _⟩, p.2) : ℍ)
          < 1) := by
  let time (t : ℝ) : Set.Icc (0 : ℝ) 1 :=
    ⟨clutchCollarTime (1 / 3) (2 / 3) t, clutchCollarTime_mem_Icc _ _ _⟩
  have htime : Continuous time :=
    (clutchCollarTime_contDiff (1 / 3) (2 / 3)).continuous.subtype_mk _
  let F (p : ℝ × S³) : ℍ := hom (time p.1, p.2)
  have hF : Continuous F := continuous_subtype_val.comp
    ((map_continuous hom).comp ((htime.comp continuous_fst).prodMk continuous_snd))
  have hFnorm (p : ℝ × S³) : ‖F p‖ = 1 :=
    mem_sphere_zero_iff_norm.mp (hom (time p.1, p.2)).property
  have hleft (p : ℝ × S³) (hp : p.1 ≤ 1 / 3) : F p = (f p.2 : ℍ) := by
    have ht : time p.1 = 0 :=
      Subtype.ext (clutchCollarTime_eq_zero (by norm_num) hp)
    simp [F, ht]
  have hright (p : ℝ × S³) (hp : 2 / 3 ≤ p.1) : F p = (g p.2 : ℍ) := by
    have ht : time p.1 = 1 :=
      Subtype.ext (clutchCollarTime_eq_one (by norm_num) hp)
    simp [F, ht]
  let fixed : Set (ℝ × S³) := Prod.fst ⁻¹' (Iic (1 / 4 : ℝ) ∪ Ici (3 / 4 : ℝ))
  let left : Set (ℝ × S³) := Prod.fst ⁻¹' Iio (1 / 3 : ℝ)
  let right : Set (ℝ × S³) := Prod.fst ⁻¹' Ioi (2 / 3 : ℝ)
  have hfixed : IsClosed fixed := (isClosed_Iic.union isClosed_Ici).preimage continuous_fst
  have hleftOpen : IsOpen left := isOpen_Iio.preimage continuous_fst
  have hrightOpen : IsOpen right := isOpen_Ioi.preimage continuous_fst
  have hnear : left ∪ right ∈ 𝓝ˢ fixed := by
    apply (hleftOpen.union hrightOpen).mem_nhdsSet.mpr
    intro p hp
    change p.1 ≤ 1 / 4 ∨ 3 / 4 ≤ p.1 at hp
    change p.1 < 1 / 3 ∨ 2 / 3 < p.1
    rcases hp with hp | hp
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)
  have hFsmooth : ContMDiffOn 𝓘cyl 𝓘ℍ ∞ F (left ∪ right) := by
    apply (contMDiffOn_union_iff_of_isOpen hleftOpen hrightOpen).mpr
    exact ⟨(hf.comp contMDiff_snd).contMDiffOn.congr (fun p hp => hleft p (le_of_lt hp)),
      (hg.comp contMDiff_snd).contMDiffOn.congr (fun p hp => hright p (le_of_lt hp))⟩
  obtain ⟨a, haClose, haEq, -⟩ := hF.exists_contMDiff_approx_and_eqOn 𝓘cyl ⊤
    (ε := fun _ => (1 : ℝ) / 2) continuous_const (fun _ => by norm_num) hfixed hnear hFsmooth
  have haNonzero (p : ℝ × S³) : a p ≠ 0 := by
    intro hp
    have h := haClose p
    rw [hp, dist_zero_left, hFnorm] at h
    norm_num at h
  let normalize (q : ℍ) : ℍ := ‖q‖⁻¹ • q
  have hnormalizeSmooth {q : ℍ} (hq : q ≠ 0) :
      ContMDiffAt 𝓘ℍ 𝓘ℍ ∞ normalize q :=
    (((contDiffAt_norm ℝ hq).inv (norm_ne_zero_iff.mpr hq)).smul
      contDiffAt_id).contMDiffAt
  have hnormalizeUnit {q : ℍ} (hq : ‖q‖ = 1) : normalize q = q := by
    simp [normalize, hq]
  refine ⟨fun p => normalize (a p), ?_, ?_, ?_, ?_, ?_⟩
  · intro p
    exact (hnormalizeSmooth (haNonzero p)).comp p a.contMDiff.contMDiffAt
  · intro p
    change ‖(‖a p‖⁻¹ • a p)‖ = 1
    rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr (norm_nonneg _)),
      inv_mul_cancel₀ (norm_ne_zero_iff.mpr (haNonzero p))]
  · intro t ht u
    change normalize (a (t, u)) = (f u : ℍ)
    rw [haEq (show (t, u) ∈ fixed from Or.inl ht), hnormalizeUnit (hFnorm (t, u))]
    exact hleft (t, u) (by linarith)
  · intro t ht u
    change normalize (a (t, u)) = (g u : ℍ)
    rw [haEq (show (t, u) ∈ fixed from Or.inr ht), hnormalizeUnit (hFnorm (t, u))]
    exact hright (t, u) (by linarith)
  · intro p
    change dist (normalize (a p)) (F p) < 1
    have hmove : dist (normalize (a p)) (a p) = |1 - ‖a p‖| := by
      rw [dist_eq_norm]
      change ‖(‖a p‖⁻¹ • a p) - a p‖ = |1 - ‖a p‖|
      have hsub : (‖a p‖⁻¹ • a p) - a p = (‖a p‖⁻¹ - 1) • a p := by
        rw [sub_smul, one_smul]
      rw [hsub, norm_smul, Real.norm_eq_abs]
      calc
        |‖a p‖⁻¹ - 1| * ‖a p‖ = |(‖a p‖⁻¹ - 1) * ‖a p‖| := by
          rw [abs_mul, abs_of_nonneg (norm_nonneg (a p))]
        _ = |1 - ‖a p‖| := by
          rw [sub_mul, inv_mul_cancel₀ (norm_ne_zero_iff.mpr (haNonzero p)), one_mul]
    have hreverse : |1 - ‖a p‖| ≤ dist (a p) (F p) := by
      simpa only [hFnorm p, ← dist_eq_norm, dist_comm (F p) (a p)] using
        abs_norm_sub_norm_le (F p) (a p)
    calc
      dist (normalize (a p)) (F p) ≤
          dist (normalize (a p)) (a p) + dist (a p) (F p) := dist_triangle _ _ _
      _ ≤ dist (a p) (F p) + dist (a p) (F p) := by
        rw [hmove]
        exact add_le_add hreverse le_rfl
      _ < 1 := by linarith [haClose p]

/-- Smoothly realize homotopic unit quaternion factors, fixing the prescribed
smooth endpoints on the two closed time plateaus. -/
theorem exists_smoothClutchFactor {f g : C(S³, ClutchSphere)}
    (hf : ContMDiff 𝓘₃ 𝓘ℍ ∞ (fun u => (f u : ℍ)))
    (hg : ContMDiff 𝓘₃ 𝓘ℍ ∞ (fun u => (g u : ℍ)))
    (hfg : f.Homotopic g) :
    ∃ H : ℝ × S³ → ℍ, ContMDiff 𝓘cyl 𝓘ℍ ∞ H ∧ (∀ p, ‖H p‖ = 1) ∧
      (∀ t ≤ (1 : ℝ) / 4, ∀ u, H (t, u) = (f u : ℍ)) ∧
      (∀ t : ℝ, 3 / 4 ≤ t → ∀ u, H (t, u) = (g u : ℍ)) := by
  obtain ⟨hom⟩ := hfg
  obtain ⟨H, hSmooth, hUnit, hLeft, hRight, -⟩ := exists_smoothClutchFactor_close hf hg hom
  exact ⟨H, hSmooth, hUnit, hLeft, hRight⟩

end SmoothPoincare.QAF
