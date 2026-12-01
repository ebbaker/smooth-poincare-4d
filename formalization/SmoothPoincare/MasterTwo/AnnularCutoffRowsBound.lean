import SmoothPoincare.MasterTwo.AnnularCutoffRows
import SmoothPoincare.MasterTwo.AnnularProductNorm

/-! # Ordered bounds for the fixed annular cutoff rows

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
M2F-01-CUTOFF-ROWS, input 9e102441525e577ebf8d7b8da2fc540e599ec8eb.
Selected lead GPT-6.2 Astra/ultra. Bounded E writer configured GPT-6.2 Sol/ultra.
Actual serving model and effort unavailable.
-/

noncomputable section

open DifferentialGeometry Filter Set
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

/-- At the two positive stages the source is the preceding cut column.
The first stage uses the uncut column. -/
def annularCutoffSource (cut : Fin 3 → PoleModel → ℝ) (n : Fin 3) (u : AnnularColumn) :
    AnnularColumn :=
  if h : 0 < n.val then annularCut (cut ⟨n.val - 1, by omega⟩) u else u

/-- The data for passing from cutoff rows to the ordered annular norm. -/
structure AnnularCutoffRowBound (n : Fin 3) (v w : AnnularColumn) (B : ℝ) : Prop where
  smooth : ContDiff ℝ n w
  compact : HasCompactSupport w
  support : tsupport w ⊆ rescaledAnnulus
  partial_bound : ∀ (k : ℕ), k ≤ n.val → ∀ (ds : Fin k → Fin 4) (i : Fin 4) (y : PoleModel),
    |annularPartial ds (fun x => w x i) y| ≤ B * Real.sqrt (annularJetEnergy n.val v y)

private theorem cutoffSource_germ (cut : Fin 3 → PoleModel → ℝ)
    (nested : tsupport (cut 1) ⊆ interior {y | cut 0 y = 1} ∧
      tsupport (cut 2) ⊆ interior {y | cut 1 y = 1})
    (n : Fin 3) (u : AnnularColumn) {y : PoleModel} (hy : y ∈ tsupport (cut n)) :
    u =ᶠ[𝓝 y] annularCutoffSource cut n u := by
  have hp {j l : Fin 3} (h : tsupport (cut j) ⊆ interior {y | cut l y = 1})
      (hy : y ∈ tsupport (cut j)) : u =ᶠ[𝓝 y] annularCut (cut l) u := by
    filter_upwards [mem_interior_iff_mem_nhds.mp (h hy)] with x hx
    have h₁ : cut l x = 1 := hx
    funext i
    simp [annularCut, h₁]
  fin_cases n
  · simp [annularCutoffSource]
  · exact hp nested.1 hy
  · exact hp nested.2 hy

private theorem word_eq_partial (ds : List (Fin 4)) (f : PoleModel → ℝ) :
    annularWordDerivative ds f = annularPartial ds.get f := by
  unfold annularWordDerivative annularPartial
  change coefficientDerivatives f (ds.map annularDirection) =
    coefficientDerivatives f (List.ofFn (annularDirection ∘ ds.get))
  rw [← List.map_ofFn, List.ofFn_get]

private theorem partial_eq_word {k : ℕ} (ds : Fin k → Fin 4) (f : PoleModel → ℝ) :
    annularPartial ds f = annularWordDerivative (List.ofFn ds) f := by
  unfold annularPartial annularWordDerivative
  rw [List.map_ofFn]
  rfl

private theorem closedAnnulus_compact : IsCompact rescaledClosedAnnulus := by
  apply (isCompact_closedBall (0 : PoleModel) 4).of_isClosed_subset
  · exact (isClosed_le continuous_const continuous_norm).inter
      (isClosed_le continuous_norm continuous_const)
  · intro y hy
    exact Metric.mem_closedBall.mpr (by simpa using hy.2)

private def cutoffFactor (χ : PoleModel → ℝ) : Option (Fin 4) → PoleModel → ℝ
  | none => χ
  | some i => annularWordDerivative [i] χ

private theorem cutoffFactor_smooth {χ : PoleModel → ℝ} (hχ : ContDiff ℝ ∞ χ)
    (i : Option (Fin 4)) (m : ℕ) (y : PoleModel) :
    ContDiffAt ℝ m (cutoffFactor χ i) y := by
  cases i with
  | none => exact contDiffAt_infty.mp hχ.contDiffAt m
  | some i =>
    exact annularWordDerivative_smooth [i] m (contDiffAt_infty.mp hχ.contDiffAt _)

private theorem exists_cutoffFactor_bound (cut : Fin 3 → PoleModel → ℝ)
    (hs : ∀ j, ContDiff ℝ ∞ (cut j)) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ j i (ds : List (Fin 4)), ds.length ≤ 2 →
      ∀ y ∈ rescaledClosedAnnulus, |annularWordDerivative ds (cutoffFactor (cut j) i) y| ≤ K := by
  let T := Fin 3 × Option (Fin 4) × (Σ k : Fin 3, Fin k.val → Fin 4)
  have h (t : T) :
      ∃ K : ℝ, ∀ y ∈ rescaledClosedAnnulus,
        |annularPartial t.2.2.2 (cutoffFactor (cut t.1) t.2.1) y| ≤ K := by
    have hcont : Continuous (annularPartial t.2.2.2 (cutoffFactor (cut t.1) t.2.1)) := by
      rw [partial_eq_word]
      apply continuous_iff_continuousAt.mpr
      intro y
      exact (annularWordDerivative_smooth _ 0
        (by simpa using cutoffFactor_smooth (hs t.1) t.2.1 t.2.2.1.val y)).continuousAt
    simpa only [Real.norm_eq_abs] using closedAnnulus_compact.exists_bound_of_continuousOn hcont.continuousOn
  choose b hb using h
  obtain ⟨K, hK⟩ := (Set.finite_range b).bddAbove
  refine ⟨max 0 K, le_max_left _ _, ?_⟩
  intro j i ds hds y hy
  let t : T := (j, i, ⟨⟨ds.length, by omega⟩, ds.get⟩)
  rw [word_eq_partial]
  exact (hb t y hy).trans ((hK (Set.mem_range_self t)).trans (le_max_right _ _))

private theorem coefficientSlotFinite : Finite MarkedCoefficientSlot := by
  apply Finite.of_surjective (fun k : (Fin 4 × Fin 4) ⊕ (Fin 3 × Fin 6) ⊕ Fin 4 =>
    match k with
    | .inl (i,j) => .inverseMetric i j
    | .inr (.inl (i,j)) => .chiral i j
    | .inr (.inr j) => .drift j)
  rintro (⟨i,j⟩ | ⟨i,j⟩ | j)
  · exact ⟨.inl (i,j), rfl⟩
  · exact ⟨.inr (.inl (i,j)), rfl⟩
  · exact ⟨.inr (.inr j), rfl⟩

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M}
  (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)

private theorem exists_cutoffRowCoefficient_bound (ε : ℝ) :
    ∃ A : ℝ, 0 ≤ A ∧ ∀ R, MarkedAnnularCoefficientClose g C R ε →
      ∀ a (ds : List (Fin 4)), ds.length ≤ 2 → ∀ y ∈ rescaledClosedAnnulus,
        |annularWordDerivative ds (rescaledAnnularRow g C R a) y| ≤ A := by
  let : Finite MarkedCoefficientSlot := coefficientSlotFinite
  obtain ⟨A, hA⟩ := (Set.finite_range (fun a => |frozenMarkedCoefficient a|)).bddAbove
  refine ⟨max 0 A + max 0 ε, add_nonneg (le_max_left _ _) (le_max_left _ _), ?_⟩
  intro R hR a ds hds y hy
  have hd : |annularWordDerivative ds (rescaledAnnularRow g C R a) y -
      annularWordDerivative ds (frozenAnnularRow a) y| < ε := by
    simp_rw [word_eq_partial]
    exact hR a ⟨ds.length, by omega⟩ ds.get y hy
  have hf : |annularWordDerivative ds (frozenAnnularRow a) y| ≤ max 0 A := by
    rw [frozenAnnularRow_eq_const, annularWordDerivative_const]
    split
    · exact (hA (Set.mem_range_self a)).trans (le_max_right _ _)
    · simp
  let a₀ := annularWordDerivative ds (rescaledAnnularRow g C R a) y
  let b₀ := annularWordDerivative ds (frozenAnnularRow a) y
  calc
    |a₀| = |(a₀ - b₀) + b₀| := by rw [sub_add_cancel]
    _ ≤ |a₀ - b₀| + |b₀| := abs_add_le _ _
    _ ≤ max 0 A + max 0 ε := by
      linarith [le_max_right 0 ε]

private theorem abs_sum_le_card {ι : Type*} [Fintype ι] (f : ι → ℝ) (B : ℝ)
    (hf : ∀ i, |f i| ≤ B) :
    |∑ i, f i| ≤ (Fintype.card ι : ℝ) * B :=
  (Finset.abs_sum_le_sum_abs _ _).trans
    ((Finset.sum_le_sum (fun i _ => hf i)).trans_eq (by simp))

private theorem cutoffFactor_component_bound {χ : PoleModel → ℝ} {u v : AnnularColumn}
    {y : PoleModel} {n : ℕ} {K : ℝ} (hK : 0 ≤ K) (hχ : ContDiff ℝ ∞ χ)
    (hu : ContDiffAt ℝ ∞ u y) (huv : u =ᶠ[𝓝 y] v)
    (hb : ∀ i (es : List (Fin 4)), es.length ≤ 2 →
      |annularWordDerivative es (cutoffFactor χ i) y| ≤ K)
    (ds : List (Fin 4)) (hds : ds.length ≤ n) (hn : n ≤ 2)
    (i : Option (Fin 4)) (j : Fin 4) :
    |annularWordDerivative ds (fun x => cutoffFactor χ i x * u x j) y| ≤
      4 * (K * Real.sqrt (annularJetEnergy n v y)) := by
  have hcomp : ContDiffAt ℝ (↑ds.length : ℕ∞ω) (fun x => u x j) y :=
    (contDiff_apply ℝ ℝ j).contDiffAt.comp y (contDiffAt_infty.mp hu ds.length)
  have hjet (es : List (Fin 4)) (he : es.length ≤ ds.length) :
      |annularWordDerivative es (fun x => u x j) y| ≤ Real.sqrt (annularJetEnergy n v y) := by
    have hh := annularWordDerivative_eventuallyEq (huv.mono fun x hx => congrFun hx j) es
    rw [hh.self_of_nhds, word_eq_partial]
    have hs := Real.sqrt_le_sqrt (annularPartial_sq_le_jetEnergy (he.trans hds) es.get v j y)
    rwa [Real.sqrt_sq_eq_abs] at hs
  have hp := annularWordDerivative_product_bound ds (cutoffFactor_smooth hχ i ds.length y)
    hcomp (fun es he => hb i es (he.trans (hds.trans hn))) hjet
  have hpow : (2 : ℝ)^ds.length ≤ 4 := by
    calc
      _ ≤ (2 : ℝ)^2 := pow_le_pow_right₀ (by norm_num) (hds.trans hn)
      _ = _ := by norm_num
  exact hp.trans (mul_le_mul_of_nonneg_right hpow (mul_nonneg hK (Real.sqrt_nonneg _)))

private theorem cutoffJet_smooth (χ : PoleModel → ℝ) (u : AnnularColumn)
    (y : PoleModel) (m : ℕ) (hχ : ContDiff ℝ ∞ χ) (hu : ContDiffAt ℝ ∞ u y)
    (ij : Fin 4 × Fin 4) :
    ContDiffAt ℝ m (fun x => annularCutoffJet χ u x ij) y :=
  (cutoffFactor_smooth hχ (some ij.1) m y).mul
    ((contDiff_apply ℝ ℝ ij.2).contDiffAt.comp y (contDiffAt_infty.mp hu m))

private theorem cutoffFromRows_smooth (a : MarkedCoefficientSlot → PoleModel → ℝ)
    (χ : PoleModel → ℝ) (u : AnnularColumn) (y : PoleModel) (m : ℕ)
    (hχ : ContDiff ℝ ∞ χ) (hu : ContDiffAt ℝ ∞ u y)
    (ha : ∀ k, ContDiffAt ℝ m (a k) y) :
    ContDiffAt ℝ m (annularCutoffFromRows a χ u) y := by
  have h := cutoffJet_smooth χ u y m hχ hu
  apply contDiffAt_pi.mpr
  intro i
  induction i using Fin.cases with
  | zero =>
    simp only [annularCutoffFromRows, Fin.cons_zero]
    exact (ContDiffAt.sum fun j _ => ContDiffAt.sum fun k _ => (ha _).mul (h (j,k))).neg
  | succ i =>
    simp only [annularCutoffFromRows, Fin.cons_succ]
    exact ContDiffAt.sum fun j _ => (ha _).mul ((h _).sub (h _))

private theorem cutoffFromRows_bound (a : MarkedCoefficientSlot → PoleModel → ℝ)
    (χ : PoleModel → ℝ) (u v : AnnularColumn) (y : PoleModel) {A K : ℝ}
    (hA : 0 ≤ A) (hK : 0 ≤ K) (hχ : ContDiff ℝ ∞ χ) (hu : ContDiffAt ℝ ∞ u y)
    (huv : u =ᶠ[𝓝 y] v) (ha : ∀ k, ContDiffAt ℝ 2 (a k) y)
    (hcoef : ∀ k (es : List (Fin 4)), es.length ≤ 2 → |annularWordDerivative es (a k) y| ≤ A)
    (hcut : ∀ i (es : List (Fin 4)), es.length ≤ 2 →
      |annularWordDerivative es (cutoffFactor χ i) y| ≤ K)
    (n : Fin 3) (ds : List (Fin 4)) (hds : ds.length ≤ n.val) (i : Fin 4) :
    |annularWordDerivative ds (fun x => annularCutoffFromRows a χ u x i) y| ≤
      (256 * (A + 1) * K) * Real.sqrt (annularJetEnergy n.val v y) := by
  let E := Real.sqrt (annularJetEnergy n.val v y)
  have hE : 0 ≤ E := Real.sqrt_nonneg _
  have hn : n.val ≤ 2 := by omega
  have hsmall : (↑ds.length : ℕ∞ω) ≤ 2 := by exact_mod_cast hds.trans hn
  have ha' (j) := (ha j).of_le hsmall
  have hjet := cutoffJet_smooth χ u y ds.length hχ hu
  have hbound (ij : Fin 4 × Fin 4) (es : List (Fin 4)) (he : es.length ≤ ds.length) :
      |annularWordDerivative es (fun x => annularCutoffJet χ u x ij) y| ≤ 4 * (K * E) :=
    cutoffFactor_component_bound hK hχ hu huv hcut es (he.trans hds) hn (some ij.1) ij.2
  have hpow : (2 : ℝ)^ds.length ≤ 4 := by
    calc
      _ ≤ (2 : ℝ)^2 := pow_le_pow_right₀ (by norm_num) (hds.trans hn)
      _ = _ := by norm_num
  have hprod (j : MarkedCoefficientSlot) (f : PoleModel → ℝ) (S : ℝ) (hS : 0 ≤ S)
      (hf : ContDiffAt ℝ (↑ds.length : ℕ∞ω) f y)
      (hb : ∀ es : List (Fin 4), es.length ≤ ds.length → |annularWordDerivative es f y| ≤ S) :
      |annularWordDerivative ds (fun x => a j x * f x) y| ≤ 4 * (A * S) :=
    (annularWordDerivative_product_bound ds (ha' j) hf
      (fun es he => hcoef j es (he.trans (hds.trans hn))) hb).trans
      (mul_le_mul_of_nonneg_right hpow (mul_nonneg hA hS))
  induction i using Fin.cases with
  | zero =>
    simp only [annularCutoffFromRows, Fin.cons_zero, annularWordDerivative_neg, abs_neg]
    rw [annularWordDerivative_finsetSum _ _ _ _ (fun i _ =>
      ContDiffAt.sum fun j _ => (ha' _).mul (hjet (i,j)))]
    have hinner (i : Fin 4) :
        |annularWordDerivative ds (fun x => ∑ j : Fin 4,
            a (.inverseMetric i j) x * annularCutoffJet χ u x (i,j)) y| ≤
          4 * (4 * (A * (4 * (K * E)))) := by
      rw [annularWordDerivative_finsetSum _ _ _ _ (fun j _ => (ha' _).mul (hjet (i,j)))]
      simpa using abs_sum_le_card _ _ (fun j =>
        hprod (.inverseMetric i j) (fun x => annularCutoffJet χ u x (i,j))
          (4 * (K * E)) (by positivity) (hjet (i,j)) (hbound (i,j)))
    have hs := abs_sum_le_card _ _ hinner
    simp only [Fintype.card_fin, Nat.cast_ofNat] at hs
    exact hs.trans (by nlinarith [mul_nonneg hK hE])
  | succ i =>
    simp only [annularCutoffFromRows, Fin.cons_succ]
    rw [annularWordDerivative_finsetSum _ _ _ _ (fun j _ =>
      (ha' _).mul ((hjet (annularJetPairs j)).sub (hjet (annularJetPairs j).swap)))]
    have hterm (j : Fin 6) :
        |annularWordDerivative ds (fun x => a (.chiral i j) x *
          (annularCutoffJet χ u x (annularJetPairs j) -
            annularCutoffJet χ u x (annularJetPairs j).swap)) y| ≤
          4 * (A * (8 * (K * E))) := by
      apply hprod _ _ _ (by positivity)
        ((hjet (annularJetPairs j)).sub (hjet (annularJetPairs j).swap))
      intro es he
      have hle : (↑es.length : ℕ∞ω) ≤ ↑ds.length := by exact_mod_cast he
      rw [annularWordDerivative_sub es ((hjet _).of_le hle) ((hjet _).of_le hle)]
      exact (abs_sub _ _).trans ((add_le_add (hbound _ _ he) (hbound _ _ he)).trans_eq (by ring))
    have hs := abs_sum_le_card _ _ hterm
    simp only [Fintype.card_fin, Nat.cast_ofNat] at hs
    exact hs.trans (by nlinarith [mul_nonneg hK hE, mul_nonneg hA (mul_nonneg hK hE)])

/-- One constant bounds the ordered derivatives through each stage order for
both the original commutator and the lower column, for the same coefficient
closeness and twice-regular original rows. The field only needs to be smooth
at points of the fixed closed annulus. -/
theorem exists_annularCutoffRows_bound (cut : Fin 3 → PoleModel → ℝ)
    (cutSmooth : ∀ j, ContDiff ℝ ∞ (cut j))
    (cutCompact : ∀ j, HasCompactSupport (cut j))
    (cutSupport : ∀ j, tsupport (cut j) ⊆ rescaledAnnulus)
    (nested : tsupport (cut 1) ⊆ interior {y | cut 0 y = 1} ∧
      tsupport (cut 2) ⊆ interior {y | cut 1 y = 1})
    (ε : ℝ) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ R, MarkedAnnularCoefficientClose g C R ε →
      (∀ a y, y ∈ rescaledClosedAnnulus → ContDiffAt ℝ 2 (rescaledAnnularRow g C R a) y) →
      ∀ n (u : AnnularColumn), (∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ u y) →
        AnnularCutoffRowBound n (annularCutoffSource cut n u)
          (annularCutoffCommutator g C R (cut n) u) B ∧
        AnnularCutoffRowBound n (annularCutoffSource cut n u) (annularCut (cut n) u) B := by
  obtain ⟨K, hK, hcut⟩ := exists_cutoffFactor_bound cut cutSmooth
  obtain ⟨A, hA, hcoef⟩ := exists_cutoffRowCoefficient_bound g C ε
  let B := 256 * (A + 1) * K
  have hB : 0 ≤ B := by dsimp [B]; positivity
  refine ⟨B, hB, ?_⟩
  intro R hR hreg n u hu
  let χ := cut n
  let a := rescaledAnnularRow g C R
  let v := annularCutoffSource cut n u
  have hclosed {y : PoleModel} (hy : y ∈ tsupport χ) : y ∈ rescaledClosedAnnulus :=
    ⟨(cutSupport n hy).1.le, (cutSupport n hy).2.le⟩
  have hn : n.val ≤ 2 := by omega
  have heq := annularCutoffCommutator_eq_fromRows g C R χ u
    ((cutSmooth n).differentiable (by simp))
    (fun y hy => (hu y (hclosed hy)).differentiableAt (by simp))
  rw [heq]
  have pack (w : AnnularColumn)
      (hz : ∀ y, y ∉ tsupport χ → w =ᶠ[𝓝 y] (0 : AnnularColumn))
      (hs : ∀ y ∈ tsupport χ, ContDiffAt ℝ n w y)
      (hb : ∀ (k : ℕ), k ≤ n.val → ∀ (ds : Fin k → Fin 4) (i : Fin 4) (y : PoleModel),
        y ∈ tsupport χ →
        |annularPartial ds (fun x => w x i) y| ≤ B * Real.sqrt (annularJetEnergy n.val v y)) :
      AnnularCutoffRowBound n v w B := by
    have hsub : tsupport w ⊆ tsupport χ := closure_minimal
      (fun y hy => by_contra fun h => hy ((hz y h).self_of_nhds)) (isClosed_tsupport χ)
    refine ⟨contDiff_iff_contDiffAt.mpr ?_, (cutCompact n).of_isClosed_subset (isClosed_tsupport w) hsub,
      hsub.trans (cutSupport n), ?_⟩
    · intro y
      by_cases hy : y ∈ tsupport χ
      · exact hs y hy
      · exact contDiffAt_const.congr_of_eventuallyEq (hz y hy)
    · intro k hk ds i y
      by_cases hy : y ∈ tsupport χ
      · exact hb k hk ds i y hy
      · have hz' : (fun x => w x i) =ᶠ[𝓝 y] fun _ => 0 :=
          (hz y hy).mono fun _ hx => congrFun hx i
        rw [partial_eq_word, (annularWordDerivative_eventuallyEq hz' _).self_of_nhds]
        simpa using mul_nonneg hB (Real.sqrt_nonneg (annularJetEnergy n.val v y))
  refine ⟨pack _ (fun y hy => annularCutoffFromRows_eventually_zero a χ u hy) ?_ ?_,
    pack _ (fun y hy => annularCut_eventually_zero χ u hy) ?_ ?_⟩
  · intro y hy
    exact cutoffFromRows_smooth a χ u y n.val (cutSmooth n) (hu y (hclosed hy))
      (fun j => (hreg j y (hclosed hy)).of_le (by exact_mod_cast hn))
  · intro k hk ds i y hy
    rw [partial_eq_word]
    exact cutoffFromRows_bound a χ u v y hA hK (cutSmooth n) (hu y (hclosed hy))
      (cutoffSource_germ cut nested n u hy) (fun j => hreg j y (hclosed hy))
      (fun j es he => hcoef R hR j es he y (hclosed hy))
      (fun j es he => hcut n j es he y (hclosed hy))
      n (List.ofFn ds) (by simpa using hk) i
  · intro y hy
    exact (contDiffAt_infty.mp (cutSmooth n).contDiffAt n.val).smul
      (contDiffAt_infty.mp (hu y (hclosed hy)) n.val)
  · intro k hk ds i y hy
    rw [partial_eq_word]
    have hb := cutoffFactor_component_bound (χ := χ) (v := v) hK (cutSmooth n)
      (hu y (hclosed hy)) (cutoffSource_germ cut nested n u hy)
      (fun j es he => hcut n j es he y (hclosed hy)) (List.ofFn ds) (by simpa using hk) hn none i
    apply hb.trans
    dsimp [B]
    nlinarith [mul_nonneg hK (Real.sqrt_nonneg (annularJetEnergy n.val v y)),
      mul_nonneg hA (mul_nonneg hK (Real.sqrt_nonneg (annularJetEnergy n.val v y)))]

end SmoothPoincare.MasterTwo
