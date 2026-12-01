import SmoothPoincare.MasterTwo.MarkedSingleWeight
import SmoothPoincare.MasterTwo.WeightedComplexTestClosure
import Mathlib.Analysis.Normed.Lp.lpSpace
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-! # Compact local models for the marked operator
Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input 726be8d. The Fourier multiplier lemmas work in normalized coefficient
coordinates. The local gluing lemmas use two separately bounded cutoff maps. -/

noncomputable section

open ContinuousLinearMap Set DifferentialGeometry MeasureTheory
open scoped ENNReal Topology Manifold ContDiff

namespace SmoothPoincare.MasterTwo

section FourierCoordinates

variable {ι E F : Type*}
  [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

local notation "ℓ₂(" E ")" => lp (fun _ : ι => E) (2 : ℝ≥0∞)

local instance : Fact ((1 : ℝ≥0∞) ≤ 2) := ⟨by norm_num⟩

omit [NormedSpace ℂ F] in
private theorem coefficientNorm_bound (u : ℓ₂(E)) (v : ℓ₂(F)) {C : ℝ}
    (hC : 0 ≤ C) (h : ∀ i, ‖v i‖ ≤ C * ‖u i‖) : ‖v‖ ≤ C * ‖u‖ := by
  have h' (i : ι) : ‖v i‖ ≤ ‖((C : ℂ) • u) i‖ := by
    simpa only [lp.coeFn_smul, Pi.smul_apply, norm_smul, Complex.norm_real,
      Real.norm_eq_abs, abs_of_nonneg hC] using h i
  have hv := lp.norm_mono (by norm_num : (2 : ℝ≥0∞) ≠ 0) h'
  simpa only [norm_smul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hC] using hv

/-- A uniformly bounded family of fibre maps acts on the squared-summable
Fourier coefficients by applying the map at each frequency. -/
def compactCoreFourierMultiplier (m : ι → E →L[ℂ] F) (C : ℝ) (hC : 0 ≤ C)
    (hm : ∀ i, ‖m i‖ ≤ C) : ℓ₂(E) →L[ℂ] ℓ₂(F) := by
  let A : ℓ₂(E) →ₗ[ℂ] ℓ₂(F) := {
    toFun := fun x => ⟨fun i => m i (x i),
      (lp.memℓp ((C : ℂ) • x)).mono' fun i => by
        simpa only [lp.coeFn_smul, Pi.smul_apply, norm_smul, Complex.norm_real,
          Real.norm_eq_abs, abs_of_nonneg hC] using (m i).le_of_opNorm_le (hm i) (x i)⟩
    map_add' := by intro x y; apply lp.ext; funext i; exact (m i).map_add (x i) (y i)
    map_smul' := by intro c x; apply lp.ext; funext i; exact (m i).map_smul c (x i)
  }
  exact A.mkContinuous C fun x => coefficientNorm_bound x (A x) hC
    (fun i => (m i).le_of_opNorm_le (hm i) (x i))

@[simp]
theorem compactCoreFourierMultiplier_apply
    (m : ι → E →L[ℂ] F) (C : ℝ) (hC : 0 ≤ C) (hm : ∀ i, ‖m i‖ ≤ C)
    (x : ℓ₂(E)) (i : ι) :
    compactCoreFourierMultiplier m C hC hm x i = m i (x i) := rfl

/-- Uniform bounds for the normalized symbol and its fibrewise inverse give
a two-sided Fourier solution on the order-one and order-zero coefficients. -/
def compactCoreFrozenFourierEquiv (m : ι → E ≃L[ℂ] F)
    (C K : ℝ) (hC : 0 ≤ C) (hK : 0 ≤ K)
    (hm : ∀ i, ‖(m i).toContinuousLinearMap‖ ≤ C)
    (hn : ∀ i, ‖(m i).symm.toContinuousLinearMap‖ ≤ K) : ℓ₂(E) ≃L[ℂ] ℓ₂(F) where
  toLinearEquiv := {
    (compactCoreFourierMultiplier (fun i => (m i).toContinuousLinearMap) C hC hm).toLinearMap with
    invFun := compactCoreFourierMultiplier (fun i => (m i).symm.toContinuousLinearMap) K hK hn
    left_inv := by intro x; apply lp.ext; funext i; simp
    right_inv := by intro x; apply lp.ext; funext i; simp
  }
  continuous_toFun := (compactCoreFourierMultiplier _ C hC hm).continuous
  continuous_invFun := (compactCoreFourierMultiplier _ K hK hn).continuous

private def compactCoreFourierTruncation [DecidableEq ι] (m : ι → E →L[ℂ] F) (s : Finset ι) :
    ℓ₂(E) →L[ℂ] ℓ₂(F) :=
  ∑ i ∈ s, (lp.singleContinuousLinearMap ℂ (fun _ : ι => F) 2 i).comp
    ((m i).comp (lp.evalCLM ℂ (fun _ : ι => E) 2 i))

private theorem compactCoreFourierTruncation_apply [DecidableEq ι] (m : ι → E →L[ℂ] F) (s : Finset ι)
    (x : ℓ₂(E)) (i : ι) :
    compactCoreFourierTruncation m s x i = if i ∈ s then m i (x i) else 0 := by
  rw [compactCoreFourierTruncation, sum_apply, lp.coeFn_sum, Finset.sum_apply]
  change (∑ j ∈ s, lp.single (2 : ℝ≥0∞) j (m j (x j)) i) = _
  by_cases hi : i ∈ s
  · rw [ite_eq_left hi, Finset.sum_eq_single_of_mem i hi]
    · exact lp.single_apply_self _ _ _
    · intro j _ hj
      exact lp.single_apply_ne _ _ _ (Ne.symm hj)
  · rw [ite_eq_right hi]
    apply Finset.sum_eq_zero
    intro j hj
    exact lp.single_apply_ne _ _ _ (fun h => hi (by simpa [h] using hj))

/-- A diagonal family tending to zero outside finite frequency sets is compact.
For the torus Sobolev inclusion its scalar multiplier is
`(1 + 4 * π^2 * |k|^2)⁻¹ᐟ²`. -/
theorem isCompactOperator_compactCoreFourierMultiplier
    [FiniteDimensional ℂ F] [CompleteSpace F]
    (m : ι → E →L[ℂ] F) (C : ℝ) (hC : 0 ≤ C) (hm : ∀ i, ‖m i‖ ≤ C)
    (hdecay : ∀ ε > 0, ∃ s : Finset ι, ∀ i ∉ s, ‖m i‖ ≤ ε) :
    IsCompactOperator (compactCoreFourierMultiplier m C hC hm) := by
  classical
  apply isClosed_setOfPred_isCompactOperator.closure_subset
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨s, hs⟩ := hdecay (ε/2) (by positivity)
  let T := compactCoreFourierTruncation m s
  refine ⟨T, ?_, ?_⟩
  · change IsCompactOperator (compactCoreFourierTruncation m s)
    unfold compactCoreFourierTruncation
    clear hs
    induction s using Finset.induction_on with
    | empty => simpa using (isCompactOperator_zero : IsCompactOperator (0 : ℓ₂(E) →L[ℂ] ℓ₂(F)))
    | insert i s hi hs =>
      rw [Finset.sum_insert hi]
      exact (isCompactOperator_of_locallyCompactSpace_rng
        (lp.singleContinuousLinearMap ℂ (fun _ : ι => F) 2 i)).comp_clm
        ((m i).comp (lp.evalCLM ℂ (fun _ : ι => E) 2 i))
        |>.add hs
  · rw [dist_eq_norm]
    suffices hb : ‖compactCoreFourierMultiplier m C hC hm - T‖ ≤ ε/2 by linarith
    apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
    intro x
    apply coefficientNorm_bound x _ (by positivity)
    intro i
    simp only [sub_apply, lp.coeFn_sub, Pi.sub_apply,
      compactCoreFourierMultiplier_apply, T, compactCoreFourierTruncation_apply]
    split_ifs with hi
    · rw [sub_self, norm_zero]; positivity
    · rw [sub_zero]; exact (m i).le_of_opNorm_le (hs i hi) (x i)

end FourierCoordinates

section TorusFrequency

private abbrev TorusFrequency := Fin 4 → ℤ
private abbrev CoreColumn := EuclideanSpace ℂ (Fin 4)
private abbrev CoreCoefficients := lp (fun _ : TorusFrequency => CoreColumn) (2 : ℝ≥0∞)

/-- The order-one Fourier weight for the flat unit four-torus. -/
def compactCoreTorusWeight (k : TorusFrequency) : ℝ :=
  Real.sqrt (1 + (2 * Real.pi)^2 * ∑ j, (k j : ℝ)^2)

private theorem one_le_compactCoreTorusWeight (k : TorusFrequency) :
    1 ≤ compactCoreTorusWeight k := by
  calc
    1 = Real.sqrt 1 := Real.sqrt_one.symm
    _ ≤ compactCoreTorusWeight k := Real.sqrt_le_sqrt (le_add_of_nonneg_right (by positivity))

private theorem compactCoreTorusWeight_pos (k : TorusFrequency) : 0 < compactCoreTorusWeight k :=
  zero_lt_one.trans_le (one_le_compactCoreTorusWeight k)

private theorem compactCoreTorusWeight_coordinate (k : TorusFrequency) (j : Fin 4) :
    |(k j : ℝ)| ≤ compactCoreTorusWeight k := by
  let S : ℝ := ∑ l, (k l : ℝ)^2
  have hS : 0 ≤ S := by dsimp [S]; positivity
  have hsum : (k j : ℝ)^2 ≤ S :=
    Finset.single_le_sum (fun l _ => sq_nonneg (k l : ℝ)) (Finset.mem_univ j)
  have hconst : 1 ≤ (2 * Real.pi)^2 := by nlinarith [Real.pi_gt_three]
  have hmul := le_mul_of_one_le_left hS hconst
  rw [compactCoreTorusWeight]
  refine abs_le_of_sq_le_sq ?_ (Real.sqrt_nonneg _)
  rw [Real.sq_sqrt (by positivity)]
  exact (hsum.trans hmul).trans (le_add_of_nonneg_left zero_le_one)

private def coreTorusInclusionMultiplier (k : TorusFrequency) : CoreColumn →L[ℂ] CoreColumn :=
  ((compactCoreTorusWeight k)⁻¹ : ℝ) • ContinuousLinearMap.id ℂ CoreColumn

private theorem norm_coreTorusInclusionMultiplier (k : TorusFrequency) :
    ‖coreTorusInclusionMultiplier k‖ = (compactCoreTorusWeight k)⁻¹ := by
  rw [coreTorusInclusionMultiplier, norm_smul, ContinuousLinearMap.norm_id, mul_one,
    Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr (compactCoreTorusWeight_pos k).le)]

/-- The compact order-one to order-zero inclusion in the normalized
Fourier coefficients of four-component fields on the unit four-torus. -/
def compactCoreTorusInclusion : CoreCoefficients →L[ℂ] CoreCoefficients :=
  compactCoreFourierMultiplier coreTorusInclusionMultiplier 1 zero_le_one (fun k => by
    rw [norm_coreTorusInclusionMultiplier, inv_le_one₀ (compactCoreTorusWeight_pos k)]
    exact one_le_compactCoreTorusWeight k)

@[simp]
theorem compactCoreTorusInclusion_apply (x : CoreCoefficients) (k : TorusFrequency) :
    compactCoreTorusInclusion x k = (compactCoreTorusWeight k)⁻¹ • x k := rfl

theorem isCompactOperator_compactCoreTorusInclusion :
    IsCompactOperator compactCoreTorusInclusion := by
  apply isCompactOperator_compactCoreFourierMultiplier
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_gt ε⁻¹
  classical
  let S := {k : TorusFrequency | ∀ j, k j ∈ Icc (-(N : ℤ)) (N : ℤ)}
  have hS : S.Finite := Set.Finite.pi' fun _ => Set.finite_Icc _ _
  refine ⟨hS.toFinset, fun k hk => ?_⟩
  have hlarge : ∃ j : Fin 4, (N : ℝ) < |(k j : ℝ)| := by
    by_contra! h
    apply hk
    rw [Set.Finite.mem_toFinset]
    intro j
    obtain ⟨hlo, hhi⟩ := abs_le.mp (h j)
    exact ⟨by exact_mod_cast hlo, by exact_mod_cast hhi⟩
  obtain ⟨j, hj⟩ := hlarge
  have hw := hN.trans (hj.trans_le (compactCoreTorusWeight_coordinate k j))
  rw [norm_coreTorusInclusionMultiplier]
  exact ((inv_lt_inv₀ (compactCoreTorusWeight_pos k) (inv_pos.mpr hε)).2 hw).le.trans_eq
    (inv_inv ε)

/-- The mean mode of the four-component model factors through its single
four-dimensional coefficient space. -/
def compactCoreTorusMean : CoreCoefficients →L[ℂ] CoreCoefficients :=
  (lp.singleContinuousLinearMap ℂ (fun _ : TorusFrequency => CoreColumn) 2 0).comp
    (lp.evalCLM ℂ (fun _ : TorusFrequency => CoreColumn) 2 0)

theorem isCompactOperator_compactCoreTorusMean : IsCompactOperator compactCoreTorusMean :=
  (isCompactOperator_of_locallyCompactSpace_rng
    (lp.singleContinuousLinearMap ℂ (fun _ : TorusFrequency => CoreColumn) 2 0)).comp_clm
    (lp.evalCLM ℂ (fun _ : TorusFrequency => CoreColumn) 2 0)

end TorusFrequency

section CompactModel

variable {E F U V : Type*}
  [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]
  [NormedAddCommGroup U] [NormedSpace ℂ U] [CompleteSpace U]
  [NormedAddCommGroup V] [NormedSpace ℂ V] [CompleteSpace V]

/-- A sufficiently small principal variation is absorbed before adding the
order-zero terms. The latter include the finite-dimensional mean correction. -/
def compactCorePerturbedEquiv (B : U ≃L[ℂ] V) (P : U →L[ℂ] V)
    (hP : ‖B.symm.toContinuousLinearMap.comp P‖ < 1) : U ≃L[ℂ] V :=
  let h := bijective_comparison_add_of_small B P hP
  ContinuousLinearEquiv.ofBijective (B.toContinuousLinearMap + P)
    (LinearMap.ker_eq_bot.mpr h.injective) (LinearMap.range_eq_top.mpr h.surjective)

@[simp]
theorem compactCorePerturbedEquiv_toContinuousLinearMap (B : U ≃L[ℂ] V)
    (P : U →L[ℂ] V) (hP : ‖B.symm.toContinuousLinearMap.comp P‖ < 1) :
    (compactCorePerturbedEquiv B P hP).toContinuousLinearMap = B.toContinuousLinearMap + P :=
  rfl

/-- Build a localized chart parametrix from the invertible principal model.
The lower-order model term and the two cutoff defects factor through the
same compact order-one to order-zero inclusion. -/
def MarkedLocalParametrix.ofCompactModel (T : E →L[ℂ] F) (B : U ≃L[ℂ] V)
    (J : U →L[ℂ] V) (hJ : IsCompactOperator J)
    (Z : V →L[ℂ] V) (mean : U →L[ℂ] V) (hmean : IsCompactOperator mean)
    (sourceCut : E →L[ℂ] U) (targetCut : F →L[ℂ] V)
    (sourceExtend : U →L[ℂ] E) (targetExtend : V →L[ℂ] F)
    (auxRead : E →L[ℂ] U) (cutMultiply : V →L[ℂ] V)
    (extendMultiply : V →L[ℂ] F)
    (hcut : targetCut.comp T - (B.toContinuousLinearMap + (Z.comp J - mean)).comp sourceCut =
      cutMultiply.comp (J.comp auxRead))
    (hextend : T.comp sourceExtend - targetExtend.comp
      (B.toContinuousLinearMap + (Z.comp J - mean)) = extendMultiply.comp J) :
    MarkedLocalParametrix T U V where
  sourceCut := sourceCut
  targetCut := targetCut
  sourceExtend := sourceExtend
  targetExtend := targetExtend
  model := B.toContinuousLinearMap + (Z.comp J - mean)
  solve := B.symm.toContinuousLinearMap
  leftModelError := by
    rw [comp_add]
    have h : B.symm.toContinuousLinearMap.comp B.toContinuousLinearMap = 1 := by ext; simp
    rw [h, add_sub_cancel_left]
    exact ((hJ.clm_comp Z).sub hmean).clm_comp B.symm.toContinuousLinearMap
  rightModelError := by
    rw [add_comp]
    have h : B.toContinuousLinearMap.comp B.symm.toContinuousLinearMap = 1 := by ext; simp
    rw [h, add_sub_cancel_left]
    exact ((hJ.clm_comp Z).sub hmean).comp_clm B.symm.toContinuousLinearMap
  cutCommutator := by
    rw [hcut]
    exact (hJ.comp_clm auxRead).clm_comp cutMultiply
  extendCommutator := by
    rw [hextend]
    exact hJ.clm_comp extendMultiply

end CompactModel

section Partition

variable {ι : Type*} [Fintype ι]

/-- At each point a nonvanishing finite family of bumps can be normalized
using the same multiplier for cutting and for extending. -/
theorem compactCore_normalized_cutoff_sq_sum (b : ι → ℝ) (hb : ∃ i, b i ≠ 0) :
    ∑ i, (b i / Real.sqrt (∑ j, (b j)^2))^2 = 1 := by
  classical
  obtain ⟨i, hi⟩ := hb
  have hpos : 0 < ∑ j, (b j)^2 :=
    (sq_pos_of_ne_zero hi).trans_le (Finset.single_le_sum (fun j _ => sq_nonneg (b j))
      (Finset.mem_univ i))
  simp_rw [div_pow]
  rw [← Finset.sum_div, Real.sq_sqrt hpos.le, div_self hpos.ne']

/-- The finite sum of localized reconstruction maps is the identity on the
completion once the reconstructed dense tests agree there. -/
theorem compactCore_partition_of_dense_tests {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℂ E] {D : Type*} (test : D → E) (hd : DenseRange test)
    (R : ι → E →L[ℂ] E) (hR : ∀ x, ∑ i, R i (test x) = test x) :
    ∑ i, R i = 1 := by
  apply DFunLike.coe_injective
  apply hd.equalizer (∑ i, R i).continuous (1 : E →L[ℂ] E).continuous
  funext x
  simpa only [Function.comp_apply, sum_apply, one_apply_eq_self] using hR x

end Partition

section SmoothCutoffs

variable {E H M ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [Fintype ι]

/-- A finite smooth cover can be normalized to a smooth square partition
without changing any topological support. -/
theorem exists_compactCore_normalized_cutoffs
    (b : ι → C^∞⟮I, M; 𝓘(ℝ), ℝ⟯) (hb : ∀ x, ∃ i, b i x ≠ 0) :
    ∃ χ : ι → C^∞⟮I, M; 𝓘(ℝ), ℝ⟯, (∀ x, ∑ i, (χ i x)^2 = 1) ∧
      ∀ i, tsupport (χ i) = tsupport (b i) := by
  classical
  let S : M → ℝ := fun x => ∑ i, (b i x)^2
  have hS (x : M) : 0 < S x := by
    obtain ⟨i, hi⟩ := hb x
    exact (sq_pos_of_ne_zero hi).trans_le
      (Finset.single_le_sum (fun j _ => sq_nonneg (b j x)) (Finset.mem_univ i))
  have hSsm : ContMDiff I 𝓘(ℝ) ∞ S :=
    ContMDiff.sum fun i _ => (b i).contMDiff.pow 2
  have hrootsm : ContMDiff I 𝓘(ℝ) ∞ (fun x => Real.sqrt (S x)) := fun x =>
    (Real.contDiffAt_sqrt (hS x).ne').comp_contMDiffAt hSsm.contMDiffAt
  have hroot (x : M) : Real.sqrt (S x) ≠ 0 := (Real.sqrt_pos.2 (hS x)).ne'
  let χ (i : ι) : C^∞⟮I, M; 𝓘(ℝ), ℝ⟯ :=
    ⟨fun x => b i x / Real.sqrt (S x), (b i).contMDiff.div₀ hrootsm hroot⟩
  refine ⟨χ, fun x => compactCore_normalized_cutoff_sq_sum (fun i => b i x) (hb x), ?_⟩
  intro i
  change closure (Function.support (χ i)) = closure (Function.support (b i))
  congr 1
  ext x
  change (b i x / Real.sqrt (S x) ≠ 0) ↔ b i x ≠ 0
  simp [div_eq_zero_iff, hroot x]

end SmoothCutoffs

section MarkedPartitions

variable {H M ι : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  [Fintype ι] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] [T2Space M] {p : M} [SigmaCompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
/-- Apply the same square partition on the genuine compact smooth potential
tests. The identity is of sections and thus also holds on their jets. -/
theorem compactCore_potential_partition_test
    (χ : ι → C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯)
    (hχ : ∀ x, ∑ i, (χ i x)^2 = 1) (a : poleGaugeTests I (p := p)) :
    ∑ i, markedLocalizedPotential (χ i) (markedLocalizedPotential (χ i) a) = a := by
  classical
  let eval (x : poleOpen p) : poleGaugeTests I (p := p) →ₗ[ℝ]
      (TangentSpace I x [⋀^Fin 1]→L[ℝ] ℝ) :=
    { toFun := fun t => t.val x, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
  apply Subtype.ext
  apply ContMDiffSection.ext
  intro x
  change eval x (∑ i, markedLocalizedPotential (χ i) (markedLocalizedPotential (χ i) a)) = eval x a
  rw [map_sum]
  change ∑ i, χ i x • (χ i x • a.val x) = a.val x
  simp_rw [smul_smul, ← pow_two, ← Finset.sum_smul, hχ, one_smul]

set_option backward.isDefEq.respectTransparency false in
/-- Multiplication by a smooth scalar keeps the original compact target
test and its physical negative chirality. -/
def compactCore_localizedTarget (d : RiemannianHodgeContract I g ν p s)
    (χ : C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯) (u : poleGaugeTargetTests I d) :
    poleGaugeTargetTests I d := by
  let f : C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯ :=
    ⟨fun x => χ x * u.val.1 x, χ.contMDiff.mul u.val.1.contMDiff⟩
  let β : DifferentialForm I (poleOpen p) 2 :=
    ⟨fun x => χ x • u.val.2 x, χ.contMDiff.smul_section u.val.2.contMDiff_toFun⟩
  have hu := (mem_poleGaugeTargetTests I d _).1 u.property
  refine ⟨(f, β), (mem_poleGaugeTargetTests I d _).2 ⟨?_, ?_⟩⟩
  · refine hu.1.of_isClosed_subset isClosed_closure (closure_mono ?_)
    intro x hx h
    have h₁ : u.val.1 x = 0 := congrArg Prod.fst h
    have h₂ : (u.val.2 x : PoleTwoForm) = 0 := congrArg Prod.snd h
    apply hx
    change (χ x * u.val.1 x, (χ x • u.val.2 x : PoleTwoForm)) = (0 : ℝ × PoleTwoForm)
    rw [h₁, h₂, mul_zero, smul_zero]
    rfl
  · intro x
    change (d.scale x.val).formStar (χ x • (u.val.2 x : PoleTwoForm)) =
      -(χ x • (u.val.2 x : PoleTwoForm))
    rw [map_smul, hu.2 x, smul_neg]

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
/-- The target identity holds on the actual compact scalar and negative
two-form test pair. -/
theorem compactCore_target_partition_test
    (χ : ι → C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯)
    (hχ : ∀ x, ∑ i, (χ i x)^2 = 1) (u : poleGaugeTargetTests I d) :
    ∑ i, compactCore_localizedTarget d (χ i) (compactCore_localizedTarget d (χ i) u) = u := by
  classical
  let eval (x : poleOpen p) : poleGaugeTargetTests I d →ₗ[ℝ] ℝ × PoleTwoForm :=
    { toFun := fun v => (v.val.1 x, v.val.2 x)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hx (x : poleOpen p) :
      eval x (∑ i, compactCore_localizedTarget d (χ i) (compactCore_localizedTarget d (χ i) u)) =
      eval x u := by
    rw [map_sum]
    change ∑ i, χ i x • (χ i x • eval x u) = eval x u
    simp_rw [smul_smul, ← pow_two, ← Finset.sum_smul, hχ, one_smul]
  apply Subtype.ext
  apply Prod.ext
  · apply ContMDiffMap.ext
    intro x
    exact congrArg Prod.fst (hx x)
  · apply ContMDiffSection.ext
    intro x
    exact congrArg Prod.snd (hx x)

omit [I.Boundaryless] in
set_option maxHeartbeats 700000 in
/-- Extend both partition identities from the actual compact test pairs to
the original source and shifted target complex Sobolev completions. -/
theorem MarkedFiniteAtlasNorms.complexPartitions_of_tests (N : MarkedFiniteAtlasNorms d A)
    (δ : ℝ)
    (S : ι → (IntegratedTestCompletion (N.source δ).pairing μ →L[ℝ] ℂ) →L[ℂ]
      (IntegratedTestCompletion (N.source δ).pairing μ →L[ℝ] ℂ))
    (T : ι → (IntegratedTestCompletion (N.target (δ+1)).pairing μ →L[ℝ] ℂ) →L[ℂ]
      (IntegratedTestCompletion (N.target (δ+1)).pairing μ →L[ℝ] ℂ))
    (hS : ∀ ab : poleGaugeTests I (p := p) × poleGaugeTests I (p := p),
      let v := complexSobolevTest (N.source δ).pairing μ ab
      ∑ i, S i v = v)
    (hT : ∀ ab : poleGaugeTargetTests I d × poleGaugeTargetTests I d,
      let v := complexSobolevTest (N.target (δ+1)).pairing μ ab
      ∑ i, T i v = v) :
    (∑ i, S i) = 1 ∧ (∑ i, T i) = 1 := by
  constructor
  · exact compactCore_partition_of_dense_tests (complexSobolevTest (N.source δ).pairing μ)
      (denseRange_complexSobolevTest (N.source δ).pairing μ) S hS
  · exact compactCore_partition_of_dense_tests (complexSobolevTest (N.target (δ+1)).pairing μ)
      (denseRange_complexSobolevTest (N.target (δ+1)).pairing μ) T hT

end MarkedPartitions

end SmoothPoincare.MasterTwo
