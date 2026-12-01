import SmoothPoincare.MasterTwo.WeightedRescaledInteriorEstimate
import Mathlib.MeasureTheory.Function.L2Space

/-! # Combining the ordered rows in the fixed annular norm

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `fa997b9`, Lean v4.35.0-rc3. Selected lead GPT-6.2 Astra/ultra.
Actual serving model and effort unavailable.
-/
noncomputable section
open MeasureTheory Set
open scoped ContDiff

namespace SmoothPoincare.MasterTwo

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

/-- One scalar derivative in the order used by the original annular norm. -/
def annularPartial {k : ℕ} (ds : Fin k → Fin 4) (f : PoleModel → ℝ) : PoleModel → ℝ :=
  coefficientDerivatives f (List.ofFn fun j => EuclideanSpace.single (ds j) 1)

private abbrev JetIndex (n : ℕ) := (k : Fin (n+1)) × (Fin k.val → Fin 4) × Fin 4

private def jet (n : ℕ) (w : AnnularColumn) (x : PoleModel) : EuclideanSpace ℝ (JetIndex n) :=
  WithLp.toLp 2 (fun t => annularPartial t.2.1 (fun y => w y t.2.2) x)

/-- Sum of the squares of all ordered components of orders zero through `n`. -/
def annularJetEnergy (n : ℕ) (w : AnnularColumn) (x : PoleModel) : ℝ := ‖jet n w x‖ ^ 2

theorem annularJetEnergy_zero (w : AnnularColumn) (x : PoleModel) :
    annularJetEnergy 0 w x = cartesianEnergy (w x) := by
  simp [annularJetEnergy, EuclideanSpace.real_norm_sq_eq, Fintype.sum_sigma,
    Fintype.sum_prod_type, annularPartial, coefficientDerivatives, cartesianEnergy,
    List.ofFn_zero, jet]

theorem annularPartial_sq_le_jetEnergy {k n : ℕ} (hk : k ≤ n) (ds : Fin k → Fin 4)
    (w : AnnularColumn) (i : Fin 4) (x : PoleModel) :
    annularPartial ds (fun y => w y i) x ^ 2 ≤ annularJetEnergy n w x := by
  rw [annularJetEnergy, EuclideanSpace.real_norm_sq_eq]
  exact Finset.single_le_sum (f := fun t : JetIndex n => (jet n w x t)^2)
    (fun _ _ => sq_nonneg _) (Finset.mem_univ (⟨⟨k, by omega⟩, ds, i⟩ : JetIndex n))

private theorem partial_regular {f : PoleModel → ℝ} {n : ℕ} (hf : ContDiff ℝ n f)
    (vs : List PoleModel) (m : ℕ) (hm : m + vs.length ≤ n) :
    ContDiff ℝ m (coefficientDerivatives f vs) := by
  induction vs generalizing m with
  | nil => exact hf.of_le (by exact_mod_cast (by simpa using hm : m ≤ n))
  | cons v vs ih =>
    have h := ih (m+1) (by simp only [List.length_cons] at hm; omega)
    exact (h.fderiv_right (m := (m : WithTop ℕ∞)) (by simp)).clm_apply contDiff_const

private theorem partial_compact {f : PoleModel → ℝ} (hf : HasCompactSupport f) (vs : List PoleModel) :
    HasCompactSupport (coefficientDerivatives f vs) := by
  induction vs with
  | nil => exact hf
  | cons v vs ih => exact ih.fderiv_apply ℝ v

private theorem partial_add {n : ℕ} {f h : PoleModel → ℝ} (hf : ContDiff ℝ n f)
    (hh : ContDiff ℝ n h) (vs : List PoleModel) (hlen : vs.length ≤ n) :
    coefficientDerivatives (f + h) vs =
      coefficientDerivatives f vs + coefficientDerivatives h vs := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    have h1 : 1 + vs.length ≤ n := by simp only [List.length_cons] at hlen; omega
    funext x
    simp only [coefficientDerivatives, ih (by omega), fderiv_add
      ((partial_regular hf vs 1 h1).differentiable (by norm_num) x)
      ((partial_regular hh vs 1 h1).differentiable (by norm_num) x), add_apply, Pi.add_apply]

private theorem component_smooth {n : ℕ} {w : AnnularColumn} (hw : ContDiff ℝ n w) (i : Fin 4) :
    ContDiff ℝ n (fun x => w x i) := (contDiff_apply ℝ ℝ i).comp hw

set_option backward.isDefEq.respectTransparency false in
private theorem partial_integrable {n k : ℕ} {w : AnnularColumn} (hw : ContDiff ℝ n w)
    (hc : HasCompactSupport w) (hk : k ≤ n) (ds : Fin k → Fin 4) (i : Fin 4) :
    Integrable (fun x => annularPartial ds (fun y => w y i) x ^ 2) (volume : Measure PoleModel) := by
  let vs := List.ofFn fun j => EuclideanSpace.single (ds j) (1 : ℝ)
  have hs := partial_regular (component_smooth hw i) vs 0 (by simpa [vs] using hk)
  have hc' : HasCompactSupport (fun x => w x i) :=
    hc.comp_left (g := fun v : Fin 4 → ℝ => v i) rfl
  have hc'' := partial_compact hc' vs
  change Integrable (fun x => coefficientDerivatives (fun y => w y i) vs x ^ 2) _
  have hcmp : HasCompactSupport (fun x => coefficientDerivatives (fun y => w y i) vs x ^ 2) :=
    hc''.comp_left (g := fun z : ℝ => z^2) (by norm_num)
  exact (hs.continuous.pow 2).integrable_of_hasCompactSupport hcmp

private theorem jet_continuous (n : ℕ) {w : AnnularColumn} (hw : ContDiff ℝ n w) :
    Continuous (jet n w) := by
  apply (PiLp.continuous_toLp 2 _).comp
  apply continuous_pi
  intro t
  exact (partial_regular (component_smooth hw t.2.2) _ 0
    (by simpa using Nat.le_of_lt_succ t.1.isLt)).continuous

private theorem jet_energy_integrable (n : ℕ) {w : AnnularColumn} (hw : ContDiff ℝ n w)
    (hc : HasCompactSupport w) : Integrable (annularJetEnergy n w) (volume : Measure PoleModel) := by
  change Integrable (fun x => ‖jet n w x‖ ^ 2) _
  simp only [EuclideanSpace.real_norm_sq_eq]
  exact integrable_finsetSum _ fun t _ => partial_integrable hw hc
    (Nat.le_of_lt_succ t.1.isLt) t.2.1 t.2.2

private theorem jet_integral (n : ℕ) {w : AnnularColumn} (hw : ContDiff ℝ n w)
    (hc : HasCompactSupport w) :
    annularSobolevNorm n univ w = Real.sqrt (∫ x, annularJetEnergy n w x ∂(volume : Measure PoleModel)) := by
  simp only [annularJetEnergy, EuclideanSpace.real_norm_sq_eq, jet]
  rw [integral_finsetSum _ (fun t _ => partial_integrable hw hc (Nat.le_of_lt_succ t.1.isLt) t.2.1 t.2.2), Fintype.sum_sigma]
  simp_rw [Fintype.sum_prod_type]
  rw [Fin.sum_univ_eq_sum_range (fun k => ∑ ds : Fin k → Fin 4, ∑ i : Fin 4,
    ∫ x, annularPartial ds (fun y => w y i) x ^ 2 ∂(volume : Measure PoleModel)) _,
    Finset.sum_range_succ']
  simp only [annularSobolevNorm, Measure.restrict_univ, cartesianEnergy]
  congr 1
  rw [add_comm]
  congr 1
  · apply Finset.sum_congr rfl
    intro k hk
    apply Finset.sum_congr rfl
    intro ds _
    exact integral_finsetSum _ fun i _ => partial_integrable hw hc (Finset.mem_range.mp hk) ds i
  · simp only [annularPartial, List.ofFn_zero, coefficientDerivatives, Finset.sum_const,
      Finset.card_univ, Fintype.card_fun, Fintype.card_fin, pow_zero, one_smul]
    exact integral_finsetSum _ fun i _ => partial_integrable (k := 0) hw hc (Nat.zero_le _) Fin.elim0 i

private theorem jet_memLp (n : ℕ) {w : AnnularColumn} (hw : ContDiff ℝ n w)
    (hc : HasCompactSupport w) : MemLp (jet n w) 2 (volume : Measure PoleModel) :=
  (memLp_two_iff_integrable_sq_norm (jet_continuous n hw).aestronglyMeasurable).mpr
    (jet_energy_integrable n hw hc)

private theorem norm_jetLp (n : ℕ) {w : AnnularColumn} (hw : ContDiff ℝ n w)
    (hc : HasCompactSupport w) : annularSobolevNorm n univ w =
      ‖(jet_memLp n hw hc).toLp (jet n w)‖ := by
  rw [jet_integral n hw hc, ← Real.sqrt_sq (norm_nonneg _), ← real_inner_self_eq_norm_sq,
    MeasureTheory.L2.inner_def]
  apply congrArg Real.sqrt
  apply integral_congr_ae
  filter_upwards [(jet_memLp n hw hc).coeFn_toLp] with x hx
  rw [hx, real_inner_self_eq_norm_sq]
  rfl

/-- Minkowski's inequality with the same ordered derivatives and volume as the original norm. -/
theorem annularSobolevNorm_add_le (n : ℕ) {u v : AnnularColumn}
    (hu : ContDiff ℝ n u) (huc : HasCompactSupport u)
    (hv : ContDiff ℝ n v) (hvc : HasCompactSupport v) :
    annularSobolevNorm n univ (u+v) ≤ annularSobolevNorm n univ u + annularSobolevNorm n univ v := by
  rw [norm_jetLp (w := u+v) n (hu.add hv) (huc.add hvc), norm_jetLp n hu huc, norm_jetLp n hv hvc]
  have hadd : jet n (u+v) = jet n u + jet n v := by
    funext x
    ext t
    exact congrFun (partial_add (component_smooth hu t.2.2) (component_smooth hv t.2.2) _ (by simpa using Nat.le_of_lt_succ t.1.isLt)) x
  rw [show (jet_memLp n (w := u+v) (hu.add hv) (huc.add hvc)).toLp (jet n (u+v)) =
      (jet_memLp n hu huc).toLp _ + (jet_memLp n hv hvc).toLp _ by
    rw [← MemLp.toLp_add]; congr 1]
  exact norm_add_le _ _

private theorem partial_neg (f : PoleModel → ℝ) (vs : List PoleModel) :
    coefficientDerivatives (-f) vs = -(coefficientDerivatives f vs) := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    funext x
    simp only [coefficientDerivatives, ih, fderiv_neg, neg_apply, Pi.neg_apply]

private theorem norm_neg (n : ℕ) (u : AnnularColumn) :
    annularSobolevNorm n univ (-u) = annularSobolevNorm n univ u := by
  have h (i : Fin 4) (vs : List PoleModel) (x : PoleModel) :
      coefficientDerivatives (fun z => -u z i) vs x = -coefficientDerivatives (fun z => u z i) vs x :=
    congrFun (partial_neg (fun y => u y i) vs) x
  simp only [annularSobolevNorm, cartesianEnergy, Pi.neg_apply, h, neg_sq]

/-- Comparison with the curved column using the defect in curved-minus-flat order. -/
theorem annularSobolevNorm_le_add_defect (n : ℕ) (flat curved : AnnularColumn)
    (hc : ContDiff ℝ n curved) (hcc : HasCompactSupport curved)
    (hd : ContDiff ℝ n (curved-flat)) (hdc : HasCompactSupport (curved-flat)) :
    annularSobolevNorm n univ flat ≤ annularSobolevNorm n univ curved +
      annularSobolevNorm n univ (curved-flat) := by
  have h := annularSobolevNorm_add_le (u := curved) (v := -(curved-flat)) n hc hcc hd.neg hdc.neg
  rwa [norm_neg, neg_sub, add_sub_cancel] at h

/-- At orders zero, one and two there are at most 84 scalar output entries.
The factor ten uniformly bounds their square-root count. -/
theorem annularSobolevNorm_le_of_partial_bound_order (n : Fin 3) (m : ℕ) {w v : AnnularColumn} {B : ℝ}
    (hB : 0 ≤ B) (hw : ContDiff ℝ m w) (hc : HasCompactSupport w)
    (hv : ContDiff ℝ n v) (hvc : HasCompactSupport v)
    (h : ∀ (k : ℕ), k ≤ n.val → ∀ (ds : Fin k → Fin 4) (i : Fin 4) (x : PoleModel),
      annularPartial ds (fun y => v y i) x ^ 2 ≤ B^2 * annularJetEnergy m w x) :
    annularSobolevNorm n.val univ v ≤ (10 * B) * annularSobolevNorm m univ w := by
  have hcard : Fintype.card (JetIndex n.val) ≤ 100 := by
    fin_cases n <;> decide
  have he (x : PoleModel) : annularJetEnergy n.val v x ≤
      (10 * B)^2 * annularJetEnergy m w x := by
    calc
      _ = ∑ t : JetIndex n.val, jet n.val v x t ^ 2 := EuclideanSpace.real_norm_sq_eq _
      _ ≤ ∑ _t : JetIndex n.val, B^2 * annularJetEnergy m w x :=
        Finset.sum_le_sum fun t _ => h t.1.val (by have := t.1.isLt; omega) t.2.1 t.2.2 x
      _ = (Fintype.card (JetIndex n.val) : ℝ) * (B^2 * annularJetEnergy m w x) := by simp
      _ ≤ 100 * (B^2 * annularJetEnergy m w x) := by
        apply mul_le_mul_of_nonneg_right (by exact_mod_cast hcard)
        exact mul_nonneg (sq_nonneg _) (sq_nonneg _)
      _ = _ := by ring
  rw [jet_integral _ hv hvc, jet_integral _ hw hc]
  have hi := integral_mono (jet_energy_integrable _ hv hvc)
    ((jet_energy_integrable m hw hc).const_mul ((10 * B)^2)) he
  rw [integral_const_mul] at hi
  simpa [Real.sqrt_mul (sq_nonneg (10 * B)), Real.sqrt_sq (mul_nonneg (by norm_num : (0:ℝ) ≤ 10) hB)] using Real.sqrt_le_sqrt hi

/-- Specialization to a first-order operator with one additional input derivative. -/
theorem annularSobolevNorm_le_of_partial_bound (n : Fin 3) {w v : AnnularColumn} {B : ℝ}
    (hB : 0 ≤ B) (hw : ContDiff ℝ (n.val+1 : ℕ) w) (hc : HasCompactSupport w)
    (hv : ContDiff ℝ n v) (hvc : HasCompactSupport v)
    (h : ∀ (k : ℕ), k ≤ n.val → ∀ (ds : Fin k → Fin 4) (i : Fin 4) (x : PoleModel),
      annularPartial ds (fun y => v y i) x ^ 2 ≤ B^2 * annularJetEnergy (n.val+1) w x) :
    annularSobolevNorm n.val univ v ≤ (10 * B) * annularSobolevNorm (n.val+1) univ w :=
  annularSobolevNorm_le_of_partial_bound_order n (n.val+1) hB hw hc hv hvc h

end SmoothPoincare.MasterTwo
