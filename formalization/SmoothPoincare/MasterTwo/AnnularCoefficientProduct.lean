import SmoothPoincare.MasterTwo.AnnularCoefficientRows
import SmoothPoincare.MasterTwo.AnnularCoefficientLeibniz
import SmoothPoincare.MasterTwo.AnnularProductNorm

/-! # Actual coefficient products on the fixed marked annulus

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
M2F-01-COEFF, working input `fa997b9bb68cafb27f677c09934a5c328163dd79`.
Selected lead GPT-6.2 Astra/ultra. Bounded helper configured GPT-6.2 Sol/ultra.
Actual serving settings unavailable.
-/

noncomputable section

open DifferentialGeometry Filter Set
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

private theorem word_ofFn (ds : List (Fin 4)) :
    ds.map annularDirection = List.ofFn (fun j => annularDirection (ds.get j)) := by
  change ds.map annularDirection = List.ofFn (annularDirection ∘ ds.get)
  rw [← List.map_ofFn, List.ofFn_get]

private theorem partial_eq_word {k : ℕ} (ds : Fin k → Fin 4) (f : PoleModel → ℝ) :
    annularPartial ds f = annularWordDerivative (List.ofFn ds) f := by
  unfold annularPartial annularWordDerivative
  rw [List.map_ofFn]
  rfl

private theorem jet_smooth {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (n : ℕ) (i j : Fin 4) (y : PoleModel) :
    ContDiffAt ℝ n (fun x => rescaledOrdinaryJet w x (i,j)) y :=
  annularWordDerivative_smooth [i] n
    (contDiffAt_infty.mp ((contDiff_apply ℝ ℝ j).contDiffAt.comp y hw.contDiffAt) _)

private theorem test_component_smooth {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (n : ℕ) (i : Fin 4) (y : PoleModel) : ContDiffAt ℝ n (fun x => w x i) y :=
  contDiffAt_infty.mp ((contDiff_apply ℝ ℝ i).contDiffAt.comp y hw.contDiffAt) n

private theorem alternating_jet_smooth {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (n : ℕ) (j : Fin 6) (y : PoleModel) :
    ContDiffAt ℝ n (fun x => MarkedCartesianAtlas.alternatingJet (rescaledOrdinaryJet w x) j) y := by
  simp_rw [annularAlternatingJet]
  exact (jet_smooth hw n _ _ y).sub (jet_smooth hw n _ _ y)

private theorem annularOperatorFromRows_eventually_zero
    (a : MarkedCoefficientSlot → PoleModel → ℝ) (w : AnnularColumn)
    {y : PoleModel} (hy : y ∉ tsupport w) :
    annularOperatorFromRows a w =ᶠ[𝓝 y] (0 : AnnularColumn) := by
  have ho : IsOpen (tsupport w)ᶜ := (isClosed_closure : IsClosed (tsupport w)).isOpen_compl
  filter_upwards [ho.eventually_mem
      (show y ∈ (tsupport w)ᶜ from hy)] with x hx
  have hw : w x = 0 := Function.notMem_support.mp fun h => hx (subset_tsupport w h)
  have hjet (i j : Fin 4) : rescaledOrdinaryJet w x (i,j) = 0 := by
    have h0 : (fun z => w z j) =ᶠ[𝓝 x] fun _ => 0 :=
      (ho.eventually_mem hx).mono fun z hz => by
        exact congrFun (Function.notMem_support.mp (fun h => hz (subset_tsupport w h))) j
    simp [rescaledOrdinaryJet, h0.fderiv_eq (𝕜 := ℝ)]
  have halty (j : Fin 6) :
      MarkedCartesianAtlas.alternatingJet (rescaledOrdinaryJet w x) j = 0 := by
    simp [annularAlternatingJet, hjet]
  funext i
  induction i using Fin.cases with
  | zero => simp [annularOperatorFromRows, hw, hjet]
  | succ i => simp [annularOperatorFromRows, halty]

theorem annularOperatorFromRows_compact (a : MarkedCoefficientSlot → PoleModel → ℝ)
    {w : AnnularColumn} (hw : HasCompactSupport w) :
    HasCompactSupport (annularOperatorFromRows a w) := by
  apply hw.mono'
  intro y hy
  by_contra h
  exact hy ((annularOperatorFromRows_eventually_zero a w h).self_of_nhds)

theorem annularOperatorFromRows_smooth (a : MarkedCoefficientSlot → PoleModel → ℝ)
    {w : AnnularColumn} (hw : ContDiff ℝ ∞ w) (n : ℕ)
    (ha : ∀ k y, y ∈ tsupport w → ContDiffAt ℝ n (a k) y) :
    ContDiff ℝ n (annularOperatorFromRows a w) := by
  apply contDiff_iff_contDiffAt.mpr
  intro y
  by_cases hy : y ∈ tsupport w
  · apply contDiffAt_pi.mpr
    intro i
    induction i using Fin.cases with
    | zero =>
      simp only [annularOperatorFromRows, Fin.cons_zero]
      exact (ContDiffAt.sum (fun i _ => ContDiffAt.sum (fun j _ =>
        (ha _ y hy).mul (jet_smooth hw n i j y)))).neg.add
        (ContDiffAt.sum (fun j _ => (ha _ y hy).mul (test_component_smooth hw n j y)))
    | succ i =>
      simp only [annularOperatorFromRows, Fin.cons_succ]
      exact ContDiffAt.sum (fun j _ => (ha _ y hy).mul (alternating_jet_smooth hw n j y))
  · exact contDiffAt_const.congr_of_eventuallyEq (annularOperatorFromRows_eventually_zero a w hy)

private theorem abs_sum_le_card {ι : Type*} [Fintype ι] (f : ι → ℝ) (B : ℝ)
    (hf : ∀ i, |f i| ≤ B) :
    |∑ i, f i| ≤ (Fintype.card ι : ℝ) * B := by
  exact (Finset.abs_sum_le_sum_abs _ _).trans
    ((Finset.sum_le_sum (fun i _ => hf i)).trans_eq (by simp))

private theorem rescaledAnnularRowDifference_bound
    {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
    {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M}
    (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    {R ε : ℝ} (hclose : MarkedAnnularCoefficientClose g C R ε)
    {y : PoleModel} (hy : y ∈ rescaledClosedAnnulus)
    (a : MarkedCoefficientSlot) (ha : ContDiffAt ℝ 2 (rescaledAnnularRow g C R a) y)
    (ds : List (Fin 4)) (hds : ds.length ≤ 2) :
    |annularWordDerivative ds (rescaledAnnularRowDifference g C R a) y| ≤ ε := by
  have hf := frozenAnnularRow_eq_const a
  have ha' := ha.of_le (show (↑ds.length : ℕ∞ω) ≤ 2 from by exact_mod_cast hds)
  unfold rescaledAnnularRowDifference
  rw [annularWordDerivative_sub ds (f := rescaledAnnularRow g C R a)
    (g := frozenAnnularRow a) ha' (hf.symm ▸ contDiffAt_const)]
  have h := hclose a ⟨ds.length, by omega⟩ ds.get y hy
  unfold annularWordDerivative
  rw [word_ofFn]
  apply le_of_lt
  change ‖coefficientDerivatives (rescaledAnnularRow g C R a) _ y -
    coefficientDerivatives (frozenAnnularRow a) _ y‖ < ε at h
  rwa [Real.norm_eq_abs] at h

private theorem test_partial_abs_le {n : ℕ} (w : AnnularColumn) (i : Fin 4)
    (y : PoleModel) (ds : List (Fin 4)) (hds : ds.length ≤ n) :
    |annularWordDerivative ds (fun x => w x i) y| ≤ Real.sqrt (annularJetEnergy n w y) := by
  have h := Real.sqrt_le_sqrt (annularPartial_sq_le_jetEnergy hds ds.get w i y)
  rw [Real.sqrt_sq_eq_abs] at h
  simpa only [annularWordDerivative, word_ofFn, annularPartial] using h

private theorem jet_partial_abs_le {n : ℕ} (w : AnnularColumn) (ij : Fin 4 × Fin 4)
    (y : PoleModel) (ds : List (Fin 4)) (hds : ds.length + 1 ≤ n) :
    |annularWordDerivative ds (fun x => rescaledOrdinaryJet w x ij) y| ≤
      Real.sqrt (annularJetEnergy n w y) := by
  change |annularWordDerivative ds (annularWordDerivative [ij.1] (fun x => w x ij.2)) y| ≤ _
  rw [← annularWordDerivative_append]
  exact test_partial_abs_le w ij.2 y _ (by simpa using hds)

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p : M} (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)

/-- The actual curved and difference columns are valid compactly supported
(H^2) test columns once the slot functions are twice differentiable on the
closed annulus. -/
theorem rescaledAnnularOperator_smooth_compact {R : ℝ} {w : AnnularColumn}
    (hw : ContDiff ℝ ∞ w) (hc : HasCompactSupport w) (hs : tsupport w ⊆ rescaledAnnulus)
    (hreg : ∀ a y, y ∈ rescaledClosedAnnulus → ContDiffAt ℝ 2 (rescaledAnnularRow g C R a) y) :
    ContDiff ℝ 2 (rescaledAnnularOperator g C R w) ∧ HasCompactSupport (rescaledAnnularOperator g C R w) ∧
    ContDiff ℝ 2 (rescaledAnnularOperator g C R w - rescaledAnnularFlatOperator w) ∧
    HasCompactSupport (rescaledAnnularOperator g C R w - rescaledAnnularFlatOperator w) := by
  have hregion {y : PoleModel} (hy : y ∈ tsupport w) : y ∈ rescaledClosedAnnulus :=
    ⟨(hs hy).1.le, (hs hy).2.le⟩
  rw [rescaledAnnularOperator_sub_flat, rescaledAnnularOperator_eq_fromRows]
  refine ⟨annularOperatorFromRows_smooth _ hw 2 (fun a _ hy => hreg a _ (hregion hy)),
    annularOperatorFromRows_compact _ hc, annularOperatorFromRows_smooth _ hw 2 ?_,
    annularOperatorFromRows_compact _ hc⟩
  intro a y hy
  exact (hreg a y (hregion hy)).sub ((frozenAnnularRow_eq_const a).symm ▸ contDiffAt_const)

private theorem operatorDifference_word_bound {R ε : ℝ} {w : AnnularColumn}
    (hw : ContDiff ℝ ∞ w) (hn : ℕ) (ds : List (Fin 4)) (hds : ds.length ≤ hn) (hn' : hn ≤ 2)
    (hε : 0 ≤ ε) (hclose : MarkedAnnularCoefficientClose g C R ε)
    (y : PoleModel) (hy : y ∈ rescaledClosedAnnulus)
    (hreg : ∀ a, ContDiffAt ℝ 2 (rescaledAnnularRow g C R a) y) (i : Fin 4) :
    |annularWordDerivative ds (fun x => (rescaledAnnularOperator g C R w -
      rescaledAnnularFlatOperator w) x i) y| ≤ 80 * ε * Real.sqrt (annularJetEnergy (hn+1) w y) := by
  let B := Real.sqrt (annularJetEnergy (hn+1) w y)
  have hB : 0 ≤ B := Real.sqrt_nonneg _
  let D := rescaledAnnularRowDifference g C R
  have hab (k : MarkedCoefficientSlot) (es : List (Fin 4)) (hes : es.length ≤ ds.length) :
      |annularWordDerivative es (D k) y| ≤ ε :=
    rescaledAnnularRowDifference_bound g C hclose hy k (hreg k) es (by omega)
  have had (k : MarkedCoefficientSlot) : ContDiffAt ℝ (↑ds.length : ℕ∞ω) (D k) y :=
    ((hreg k).sub ((frozenAnnularRow_eq_const k).symm ▸ contDiffAt_const)).of_le
      (by exact_mod_cast (show ds.length ≤ 2 by omega))
  have hpow : (2 : ℝ) ^ ds.length ≤ 4 := by
    calc
      _ ≤ (2 : ℝ) ^ 2 := pow_le_pow_right₀ (by norm_num) (by omega)
      _ = _ := by norm_num
  have hprod (k : MarkedCoefficientSlot) (f : PoleModel → ℝ) (S : ℝ) (hS : 0 ≤ S)
      (hf : ContDiffAt ℝ (↑ds.length : ℕ∞ω) f y)
      (hb : ∀ es : List (Fin 4), es.length ≤ ds.length → |annularWordDerivative es f y| ≤ S) :
      |annularWordDerivative ds (fun x => D k x * f x) y| ≤ 4 * (ε * S) :=
    (annularWordDerivative_product_bound ds (had k) hf (hab k) hb).trans
      (mul_le_mul_of_nonneg_right hpow (mul_nonneg hε hS))
  induction i using Fin.cases with
  | zero =>
    let A (i j : Fin 4) (x : PoleModel) := D (.inverseMetric i j) x * rescaledOrdinaryJet w x (i,j)
    let b (j : Fin 4) (x : PoleModel) := D (.drift j) x * w x j
    have hA (i j : Fin 4) : ContDiffAt ℝ (↑ds.length : ℕ∞ω) (A i j) y :=
      (had _).mul (jet_smooth hw ds.length _ _ y)
    have hb (j : Fin 4) : ContDiffAt ℝ (↑ds.length : ℕ∞ω) (b j) y :=
      (had _).mul (test_component_smooth hw ds.length j y)
    have hsumA (i : Fin 4) :
        |∑ j, annularWordDerivative ds (A i j) y| ≤ 4 * (4 * (ε * B)) := by
      simpa only [Fintype.card_fin, Nat.cast_ofNat] using
        abs_sum_le_card (fun j => annularWordDerivative ds (A i j) y) (4 * (ε * B))
          (fun j => hprod _ _ B hB (jet_smooth hw _ i j y)
            (fun es hes => jet_partial_abs_le w (i,j) y es (by omega)))
    have hsumB : |∑ j, annularWordDerivative ds (b j) y| ≤ 4 * (4 * (ε * B)) := by
      simpa only [Fintype.card_fin, Nat.cast_ofNat] using
        abs_sum_le_card (fun j => annularWordDerivative ds (b j) y) (4 * (ε * B))
          (fun j => hprod _ _ B hB (test_component_smooth hw _ j y)
            (fun es hes => test_partial_abs_le w j y es (by omega)))
    change |annularWordDerivative ds (fun x => (rescaledAnnularOperator g C R w x -
      rescaledAnnularFlatOperator w x) 0) y| ≤ _
    rw [rescaledAnnularOperator_sub_flat_scalar g C R w]
    change |annularWordDerivative ds (fun x => -(∑ i, ∑ j, A i j x) + ∑ j, b j x) y| ≤ 80 * ε * B
    rw [annularWordDerivative_add ds
      (ContDiffAt.sum (fun i _ => ContDiffAt.sum fun j _ => hA i j)).neg
      (ContDiffAt.sum (fun j _ => hb j)), annularWordDerivative_neg,
      annularWordDerivative_finsetSum _ b ds y (fun j _ => hb j)]
    change |-(annularWordDerivative ds (fun x => ∑ i, ∑ j, A i j x) y) +
      ∑ j, annularWordDerivative ds (b j) y| ≤ 80 * ε * B
    rw [annularWordDerivative_finsetSum _ (fun i x => ∑ j, A i j x) ds y
      (fun i _ => ContDiffAt.sum fun j _ => hA i j)]
    simp_rw [annularWordDerivative_finsetSum _ (A _) ds y (fun j _ => hA _ j)]
    have htotal := abs_sum_le_card (fun i => ∑ j, annularWordDerivative ds (A i j) y) _ hsumA
    simp only [Fintype.card_fin, Nat.cast_ofNat] at htotal
    exact (abs_add_le _ _).trans (by rw [abs_neg]; linarith only [htotal, hsumB])
  | succ i =>
    let b (j : Fin 6) (x : PoleModel) :=
      MarkedCartesianAtlas.alternatingJet (rescaledOrdinaryJet w x) j
    have hb (j : Fin 6) (es : List (Fin 4)) (hes : es.length ≤ ds.length) :
        |annularWordDerivative es (b j) y| ≤ 2 * B := by
      simp only [b, annularAlternatingJet]
      rw [annularWordDerivative_sub es (jet_smooth hw _ _ _ y) (jet_smooth hw _ _ _ y)]
      exact (abs_sub _ _).trans ((add_le_add (jet_partial_abs_le (n := hn+1) w (annularJetPairs j) y es (by omega))
        (jet_partial_abs_le (n := hn+1) w (annularJetPairs j).swap y es (by omega))).trans_eq (by ring))
    change |annularWordDerivative ds (fun x => (rescaledAnnularOperator g C R w x -
      rescaledAnnularFlatOperator w x) i.succ) y| ≤ _
    rw [rescaledAnnularOperator_sub_flat_chiral g C R w i]
    change |annularWordDerivative ds (fun x => ∑ j, D (.chiral i j) x * b j x) y| ≤ 80 * ε * B
    rw [annularWordDerivative_finsetSum _ _ ds y (fun j _ =>
      (had _).mul (alternating_jet_smooth hw ds.length j y))]
    have htotal := abs_sum_le_card (fun j : Fin 6 =>
      annularWordDerivative ds (fun x => D (.chiral i j) x * b j x) y) _
        (fun j => hprod _ _ (2 * B) (by positivity) (alternating_jet_smooth hw _ j y) (hb j))
    simp only [Fintype.card_fin, Nat.cast_ofNat] at htotal
    exact htotal.trans (by nlinarith only [mul_nonneg hε hB])

/-- For every ordered derivative of order at most two, the square of each
defect component is bounded by the original test jet energy. The factor
80 is uniform in the radius, coefficients and derivative order. -/
theorem annularOperatorDifference_partial_sq_le {R ε : ℝ} {w : AnnularColumn}
    (hw : ContDiff ℝ ∞ w) (hs : tsupport w ⊆ rescaledAnnulus) (hε : 0 ≤ ε)
    (hclose : MarkedAnnularCoefficientClose g C R ε)
    (hreg : ∀ a y, y ∈ rescaledClosedAnnulus → ContDiffAt ℝ 2 (rescaledAnnularRow g C R a) y)
    (n : Fin 3) (k : ℕ) (hk : k ≤ n.val) (ds : Fin k → Fin 4) (i : Fin 4) (y : PoleModel) :
    annularPartial ds (fun x => (rescaledAnnularOperator g C R w -
      rescaledAnnularFlatOperator w) x i) y ^ 2 ≤ (80 * ε)^2 * annularJetEnergy (n.val+1) w y := by
  rw [partial_eq_word]
  have he : 0 ≤ annularJetEnergy (n.val+1) w y := by
    exact (sq_nonneg _).trans (annularPartial_sq_le_jetEnergy (Nat.zero_le _) Fin.elim0 w 0 y)
  have h : |annularWordDerivative (List.ofFn ds) (fun x => (rescaledAnnularOperator g C R w -
      rescaledAnnularFlatOperator w) x i) y| ≤ 80 * ε * Real.sqrt (annularJetEnergy (n.val+1) w y) := by
    by_cases hy : y ∈ rescaledClosedAnnulus
    · exact operatorDifference_word_bound g C hw n.val (List.ofFn ds)
        (by simpa using hk) (Nat.le_of_lt_succ n.isLt) hε hclose y hy (fun a => hreg a y hy) i
    · have hys : y ∉ tsupport w := fun h => hy ⟨(hs h).1.le, (hs h).2.le⟩
      rw [rescaledAnnularOperator_sub_flat]
      have hz := (annularOperatorFromRows_eventually_zero (rescaledAnnularRowDifference g C R) w hys).mono
        fun x hx => congrFun hx i
      rw [(annularWordDerivative_eventuallyEq hz (List.ofFn ds)).self_of_nhds]
      simp only [Pi.zero_apply, annularWordDerivative_const, ite_self, abs_zero]
      positivity
  calc
    _ = |annularWordDerivative (List.ofFn ds) (fun x => (rescaledAnnularOperator g C R w -
        rescaledAnnularFlatOperator w) x i) y| ^ 2 := (sq_abs _).symm
    _ ≤ (80 * ε * Real.sqrt (annularJetEnergy (n.val+1) w y)) ^ 2 :=
      pow_le_pow_left₀ (abs_nonneg _) h 2
    _ = _ := by rw [mul_pow, Real.sq_sqrt he]

end SmoothPoincare.MasterTwo
