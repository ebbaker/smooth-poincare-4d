import SmoothPoincare.MasterTwo.WeightedRescaledInteriorEstimate

/-! # Ordered coordinate derivatives for fixed-annulus coefficient products

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
M2F-01-COEFF, working input `fa997b9bb68cafb27f677c09934a5c328163dd79`.
Selected lead GPT-6.2 Astra/ultra. Bounded helper configured GPT-6.2 Sol/ultra.
Actual serving settings unavailable.
-/

noncomputable section

open Filter
open scoped ContDiff Topology

namespace SmoothPoincare.MasterTwo

abbrev annularDirection (i : Fin 4) : PoleModel := EuclideanSpace.single i 1

/-- The same ordered partials as in the annular norm, indexed by lists. -/
def annularWordDerivative (ds : List (Fin 4)) (f : PoleModel → ℝ) : PoleModel → ℝ :=
  coefficientDerivatives f (ds.map annularDirection)

theorem annularWordDerivative_append (as bs : List (Fin 4)) (f : PoleModel → ℝ) :
    annularWordDerivative (as ++ bs) f = annularWordDerivative as (annularWordDerivative bs f) := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    funext x
    change fderiv ℝ (annularWordDerivative (as ++ bs) f) x (annularDirection a) =
      fderiv ℝ (annularWordDerivative as (annularWordDerivative bs f)) x (annularDirection a)
    rw [ih]

theorem annularWordDerivative_eventuallyEq {x : PoleModel} {f g : PoleModel → ℝ}
    (h : f =ᶠ[𝓝 x] g) (ds : List (Fin 4)) :
    annularWordDerivative ds f =ᶠ[𝓝 x] annularWordDerivative ds g := by
  induction ds with
  | nil => exact h
  | cons a ds ih =>
    exact (ih.fderiv (𝕜 := ℝ)).mono fun _ hz => DFunLike.congr_fun hz (annularDirection a)

@[simp] theorem annularWordDerivative_const (ds : List (Fin 4)) (c : ℝ) (x : PoleModel) :
    annularWordDerivative ds (fun _ => c) x = if ds.isEmpty then c else 0 := by
  induction ds generalizing x with
  | nil => rfl
  | cons a ds ih =>
    change fderiv ℝ (annularWordDerivative ds (fun _ : PoleModel => c)) x _ = 0
    rw [funext ih]
    simp

theorem annularWordDerivative_smooth {x : PoleModel} {f : PoleModel → ℝ}
    (ds : List (Fin 4)) (n : ℕ) (h : ContDiffAt ℝ (↑(n + ds.length) : ℕ∞ω) f x) :
    ContDiffAt ℝ n (annularWordDerivative ds f) x := by
  induction ds generalizing n with
  | nil => simpa [annularWordDerivative, coefficientDerivatives] using h
  | cons a ds ih =>
    have h' : ContDiffAt ℝ (↑((n + 1) + ds.length) : ℕ∞ω) f x := by
      simpa only [List.length_cons, Nat.add_assoc, Nat.add_comm 1 ds.length] using h
    change ContDiffAt ℝ n (fun y => fderiv ℝ (annularWordDerivative ds f) y (annularDirection a)) x
    exact ((ih (n + 1) h').fderiv_right (m := n) (by simp)).clm_apply contDiffAt_const

theorem annularWordDerivative_finsetSum {ι : Type*} (s : Finset ι) (f : ι → PoleModel → ℝ)
    (ds : List (Fin 4)) (x : PoleModel)
    (h : ∀ i ∈ s, ContDiffAt ℝ (↑ds.length : ℕ∞ω) (f i) x) :
    annularWordDerivative ds (fun y => ∑ i ∈ s, f i y) x =
      ∑ i ∈ s, annularWordDerivative ds (f i) x := by
  induction ds generalizing x with
  | nil => rfl
  | cons a ds ih =>
    have h' : ∀ᶠ y in 𝓝 x, ∀ i ∈ s, ContDiffAt ℝ (↑ds.length : ℕ∞ω) (f i) y := by
      apply s.eventually_all.mpr
      intro i hi
      apply ContDiffAt.eventually _ (by simp)
      exact (h i hi).of_le (by simp)
    change fderiv ℝ (annularWordDerivative ds (fun y => ∑ i ∈ s, f i y)) x _ = _
    have he : annularWordDerivative ds (fun y => ∑ i ∈ s, f i y) =ᶠ[𝓝 x]
        fun y => ∑ i ∈ s, annularWordDerivative ds (f i) y :=
      h'.mono fun y hy => ih y hy
    rw [he.fderiv_eq (𝕜 := ℝ), fderiv_fun_sum]
    · simp [annularWordDerivative, coefficientDerivatives]
    · intro i hi
      exact (annularWordDerivative_smooth ds 1 (by simpa only [List.length_cons, Nat.add_comm 1] using h i hi)).differentiableAt (by simp)

theorem annularWordDerivative_add {x : PoleModel} {f g : PoleModel → ℝ}
    (ds : List (Fin 4)) (hf : ContDiffAt ℝ (↑ds.length : ℕ∞ω) f x)
    (hg : ContDiffAt ℝ (↑ds.length : ℕ∞ω) g x) :
    annularWordDerivative ds (fun y => f y + g y) x =
      annularWordDerivative ds f x + annularWordDerivative ds g x := by
  let F : Bool → PoleModel → ℝ := fun b => if b then f else g
  have hF (b : Bool) : ContDiffAt ℝ (↑ds.length : ℕ∞ω) (F b) x := by
    cases b <;> simp [F, hf, hg]
  simpa [F, Fintype.sum_bool, add_comm] using
    annularWordDerivative_finsetSum Finset.univ F ds x (fun i _ => hF i)

theorem annularWordDerivative_neg (ds : List (Fin 4)) (f : PoleModel → ℝ) :
    annularWordDerivative ds (fun y => -f y) = fun y => -annularWordDerivative ds f y := by
  induction ds with
  | nil => rfl
  | cons a ds ih =>
    funext y
    change fderiv ℝ (annularWordDerivative ds (fun y => -f y)) y _ = _
    rw [ih]
    exact DFunLike.congr_fun (fderiv_neg (f := annularWordDerivative ds f)) _

theorem annularWordDerivative_sub {x : PoleModel} {f g : PoleModel → ℝ}
    (ds : List (Fin 4)) (hf : ContDiffAt ℝ (↑ds.length : ℕ∞ω) f x)
    (hg : ContDiffAt ℝ (↑ds.length : ℕ∞ω) g x) :
    annularWordDerivative ds (fun y => f y - g y) x =
      annularWordDerivative ds f x - annularWordDerivative ds g x := by
  simp_rw [sub_eq_add_neg]
  rw [annularWordDerivative_add ds hf hg.neg, annularWordDerivative_neg]

private theorem annularWordDerivative_mul_snoc {x : PoleModel} {a b : PoleModel → ℝ}
    (ds : List (Fin 4)) (j : Fin 4)
    (ha : ContDiffAt ℝ (↑(ds.length + 1) : ℕ∞ω) a x)
    (hb : ContDiffAt ℝ (↑(ds.length + 1) : ℕ∞ω) b x) :
    annularWordDerivative (ds ++ [j]) (fun y => a y * b y) x =
      annularWordDerivative ds (fun y => annularWordDerivative [j] a y * b y) x +
      annularWordDerivative ds (fun y => a y * annularWordDerivative [j] b y) x := by
  rw [annularWordDerivative_append]
  have hle : (↑ds.length : ℕ∞ω) ≤ ↑(ds.length + 1) := by exact_mod_cast Nat.le_succ _
  have he : annularWordDerivative [j] (fun y => a y * b y) =ᶠ[𝓝 x]
      fun y => annularWordDerivative [j] a y * b y + a y * annularWordDerivative [j] b y := by
    filter_upwards [ha.eventually (by simp), hb.eventually (by simp)] with y hay hby
    change fderiv ℝ (fun z => a z * b z) y (annularDirection j) = _
    have h1 : (1 : ℕ∞ω) ≤ ↑(ds.length + 1) := by exact_mod_cast Nat.succ_le_succ (Nat.zero_le ds.length)
    have hne := ((show (0 : ℕ∞ω) < 1 by norm_num).trans_le h1).ne'
    rw [fderiv_fun_mul (hay.differentiableAt hne) (hby.differentiableAt hne)]
    simp [annularWordDerivative, coefficientDerivatives, mul_comm, add_comm]
  rw [(annularWordDerivative_eventuallyEq he ds).self_of_nhds]
  exact annularWordDerivative_add ds
    ((annularWordDerivative_smooth [j] ds.length ha).mul (hb.of_le hle))
    ((ha.of_le hle).mul (annularWordDerivative_smooth [j] ds.length hb))

/-- The ordered Leibniz rule gives at most `2^k` scalar products at order `k`.
The estimate uses bounds on the individual ordered partials of both factors. -/
theorem annularWordDerivative_product_bound {x : PoleModel} {a b : PoleModel → ℝ}
    {A B : ℝ} (ds : List (Fin 4))
    (ha : ContDiffAt ℝ (↑ds.length : ℕ∞ω) a x)
    (hb : ContDiffAt ℝ (↑ds.length : ℕ∞ω) b x)
    (hA : ∀ es : List (Fin 4), es.length ≤ ds.length → |annularWordDerivative es a x| ≤ A)
    (hB : ∀ es : List (Fin 4), es.length ≤ ds.length → |annularWordDerivative es b x| ≤ B) :
    |annularWordDerivative ds (fun y => a y * b y) x| ≤ 2 ^ ds.length * (A * B) := by
  have hA0 := (abs_nonneg _).trans (hA [] (Nat.zero_le _))
  have hB0 := (abs_nonneg _).trans (hB [] (Nat.zero_le _))
  induction ds using List.reverseRecOn generalizing a b with
  | nil =>
    simpa [annularWordDerivative, coefficientDerivatives, abs_mul] using
      mul_le_mul (hA [] le_rfl) (hB [] le_rfl) (abs_nonneg _) hA0
  | append_singleton ds j ih =>
    simp only [List.length_append, List.length_singleton] at ha hb hA hB ⊢
    rw [annularWordDerivative_mul_snoc ds j ha hb]
    have hle : (↑ds.length : ℕ∞ω) ≤ ↑(ds.length + 1) := by exact_mod_cast Nat.le_succ _
    have hpart (f : PoleModel → ℝ) (S : ℝ)
        (hS : ∀ es : List (Fin 4), es.length ≤ ds.length + 1 → |annularWordDerivative es f x| ≤ S)
        (es : List (Fin 4)) (he : es.length ≤ ds.length) :
        |annularWordDerivative es (annularWordDerivative [j] f) x| ≤ S := by
      rw [← annularWordDerivative_append]
      exact hS _ (by simpa using Nat.add_le_add_right he 1)
    have h₁ := ih (a := annularWordDerivative [j] a) (b := b)
      (annularWordDerivative_smooth [j] ds.length ha) (hb.of_le hle)
      (hpart a A hA) (fun es he => hB es (Nat.le_succ_of_le he))
    have h₂ := ih (a := a) (b := annularWordDerivative [j] b)
      (ha.of_le hle) (annularWordDerivative_smooth [j] ds.length hb)
      (fun es he => hA es (Nat.le_succ_of_le he)) (hpart b B hB)
    exact (abs_add_le _ _).trans ((add_le_add h₁ h₂).trans_eq (by rw [pow_succ]; ring))

end SmoothPoincare.MasterTwo
