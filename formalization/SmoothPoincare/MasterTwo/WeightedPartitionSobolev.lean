import SmoothPoincare.MasterTwo.WeightedMarkedRealization
import SmoothPoincare.MasterTwo.WeightedSmoothNegativeFrame

/-! # Finite partition norms for the original marked gauge tests

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input checkout `bcacf7aa9e3b53827c6f4cd542049ed4cb6f4113` and the reviewed
marked realization and smooth-frame modules. Actual serving settings unavailable.

The patch norms use the value and product derivative of each localized test.
The local readout can absorb square-root measure and weight factors after
pullback to the common integration measure.
-/

noncomputable section
open MeasureTheory Filter
open scoped BigOperators InnerProductSpace

namespace SmoothPoincare.MasterTwo

section Partition

variable {X V ι E U F : Type*} [TopologicalSpace X] [AddCommGroup V] [Module ℝ V]
  [Fintype ι] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup U] [NormedSpace ℝ U]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F]

/-- Geometric data for finite localization on the original global tests.
`jet` denotes the uncut value and first derivative at order one, or the value
at order zero. `cutoffTerm i x` sends the uncut value to the extra product-rule
term; at order zero this is zero. Cancellation expresses the product rule for
the sum of the cutoffs. `read` and `reconstruct` compare the common fibre with
the patch fibre on the localized test jets. They may be extended by zero away
from the patch. Only the scalar pairings require continuity and compact support. -/
structure PartitionSobolevData (P : IntegratedTestPairing X V) (ι E U F : Type*)
    [Fintype ι] [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup U] [NormedSpace ℝ U]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] where
  patch : ι → Set X
  patch_open : ∀ i, IsOpen (patch i)
  cutoff : ι → X → ℝ
  cutoff_support : ∀ i, tsupport (cutoff i) ⊆ patch i
  cutoff_nonneg : ∀ i x, 0 ≤ cutoff i x
  cutoff_le_one : ∀ i x, cutoff i x ≤ 1
  cutoff_sum : ∀ x, ∑ i, cutoff i x = 1
  jet : X → V →ₗ[ℝ] E
  value : X → V →ₗ[ℝ] U
  jet_energy : ∀ x a, ‖jet x a‖ ^ 2 = P.pairing x a a
  value_le_jet : ∀ x a, ‖value x a‖ ≤ ‖jet x a‖
  cutoffTerm : ι → X → U →ₗ[ℝ] E
  cutoffTerm_zero_off : ∀ i x, x ∉ tsupport (cutoff i) → cutoffTerm i x = 0
  cutoffTerm_sum : ∀ x u, ∑ i, cutoffTerm i x u = 0
  cutoffConstant : ℝ
  cutoffConstant_nonneg : 0 ≤ cutoffConstant
  cutoffTerm_bound : ∀ i x u, ‖cutoffTerm i x u‖ ≤ cutoffConstant * ‖u‖
  read : ι → X → E →ₗ[ℝ] F
  reconstruct : ι → X → F →ₗ[ℝ] E
  readConstant : ℝ
  readConstant_nonneg : 0 ≤ readConstant
  reconstructConstant : ℝ
  reconstructConstant_nonneg : 0 ≤ reconstructConstant
  read_bound : ∀ i x v, ‖read i x v‖ ≤ readConstant * ‖v‖
  reconstruct_bound : ∀ i x w, ‖reconstruct i x w‖ ≤ reconstructConstant * ‖w‖
  reconstruct_read : ∀ i x a, let v := cutoff i x • jet x a + cutoffTerm i x (value x a)
    reconstruct i x (read i x v) = v
  local_continuous : ∀ i a b, Continuous (fun x =>
    ⟪read i x (cutoff i x • jet x a + cutoffTerm i x (value x a)),
      read i x (cutoff i x • jet x b + cutoffTerm i x (value x b))⟫_ℝ)
  local_compact : ∀ i a b, HasCompactSupport (fun x =>
    ⟪read i x (cutoff i x • jet x a + cutoffTerm i x (value x a)),
      read i x (cutoff i x • jet x b + cutoffTerm i x (value x b))⟫_ℝ)

namespace PartitionSobolevData

variable {P : IntegratedTestPairing X V} (L : PartitionSobolevData P ι E U F)

/-- The jet of the localized global test before reading its patch coordinates. -/
def localizedJet (i : ι) (x : X) : V →ₗ[ℝ] E :=
  L.cutoff i x • L.jet x + (L.cutoffTerm i x).comp (L.value x)

/-- The weighted patch coefficient map on the original smooth tests. -/
def localized (i : ι) (x : X) : V →ₗ[ℝ] F :=
  (L.read i x).comp (L.localizedJet i x)

private theorem cutoff_eq_zero_off_patch (i : ι) {x : X} (hx : x ∉ L.patch i) :
    L.cutoff i x = 0 := by
  by_contra h
  exact hx (L.cutoff_support i (subset_tsupport _ h))

theorem exists_patch_mem (x : X) : ∃ i, x ∈ L.patch i := by
  by_contra h
  have hz (i : ι) : L.cutoff i x = 0 :=
    L.cutoff_eq_zero_off_patch i (fun hi => h ⟨i,hi⟩)
  simpa [hz] using L.cutoff_sum x

theorem localized_eq_zero_off_patch (i : ι) {x : X} (hx : x ∉ L.patch i) (a : V) :
    L.localized i x a = 0 := by
  have hsupport : x ∉ tsupport (L.cutoff i) := fun h => hx (L.cutoff_support i h)
  simp [localized, localizedJet, L.cutoff_eq_zero_off_patch i hx, L.cutoffTerm_zero_off i x hsupport]

theorem localizedJet_sum (x : X) (a : V) :
    ∑ i, L.localizedJet i x a = L.jet x a := by
  simp only [localizedJet, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.comp_apply,
    Finset.sum_add_distrib, ← Finset.sum_smul, L.cutoff_sum, L.cutoffTerm_sum, one_smul, add_zero]

theorem reconstruct_sum (x : X) (a : V) :
    ∑ i, L.reconstruct i x (L.localized i x a) = L.jet x a := by
  simp only [localized, LinearMap.comp_apply, show ∀ i,
    L.reconstruct i x (L.read i x (L.localizedJet i x a)) = L.localizedJet i x a from
      fun i => L.reconstruct_read i x a]
  exact L.localizedJet_sum x a

theorem localized_bound (i : ι) (x : X) (a : V) :
    ‖L.localized i x a‖ ≤ L.readConstant * (1 + L.cutoffConstant) * ‖L.jet x a‖ := by
  have hχ : ‖L.cutoff i x‖ ≤ 1 := by
    rw [Real.norm_of_nonneg (L.cutoff_nonneg i x)]
    exact L.cutoff_le_one i x
  calc
    ‖L.localized i x a‖ ≤ L.readConstant * ‖L.localizedJet i x a‖ :=
      L.read_bound i x _
    _ ≤ L.readConstant * (‖L.cutoff i x‖ * ‖L.jet x a‖ +
        L.cutoffConstant * ‖L.value x a‖) := by
      apply mul_le_mul_of_nonneg_left _ L.readConstant_nonneg
      exact (norm_add_le ..).trans (add_le_add (norm_smul_le ..) (L.cutoffTerm_bound i x _))
    _ ≤ L.readConstant * (1 * ‖L.jet x a‖ + L.cutoffConstant * ‖L.jet x a‖) :=
      mul_le_mul_of_nonneg_left (add_le_add (mul_le_mul_of_nonneg_right hχ (norm_nonneg _))
        (mul_le_mul_of_nonneg_left (L.value_le_jet x a) L.cutoffConstant_nonneg))
        L.readConstant_nonneg
    _ = _ := by ring

/-- Uniform upper bound by the cutoff and forward frame estimates. The reverse
bound uses the sum of reconstructed localized jets and finite Cauchy–Schwarz. -/
theorem energy_bounds (x : X) (a : V) :
    let n : ℝ := Fintype.card ι
    let J := ∑ i, ‖L.localized i x a‖ ^ 2
    J ≤ (n * (L.readConstant * (1 + L.cutoffConstant)) ^ 2) * P.pairing x a a ∧
      P.pairing x a a ≤ (n * L.reconstructConstant ^ 2) * J := by
  dsimp only
  rw [← L.jet_energy x a]
  constructor
  · calc
      _ ≤ ∑ _i : ι, (L.readConstant * (1 + L.cutoffConstant) * ‖L.jet x a‖) ^ 2 :=
        Finset.sum_le_sum fun i _ => pow_le_pow_left₀ (norm_nonneg _) (L.localized_bound i x a) 2
      _ = _ := by simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]; ring
  · have hsum : ‖L.jet x a‖ ≤ L.reconstructConstant * ∑ i, ‖L.localized i x a‖ := by
      calc
        ‖L.jet x a‖ = ‖∑ i, L.reconstruct i x (L.localized i x a)‖ :=
          congrArg norm (L.reconstruct_sum x a).symm
        _ ≤ ∑ i, ‖L.reconstruct i x (L.localized i x a)‖ := norm_sum_le _ _
        _ ≤ ∑ i, L.reconstructConstant * ‖L.localized i x a‖ :=
          Finset.sum_le_sum fun i _ => L.reconstruct_bound i x _
        _ = _ := Eq.symm (Finset.mul_sum ..)
    have hc : (∑ i, ‖L.localized i x a‖) ^ 2 ≤
        (Fintype.card ι : ℝ) * ∑ i, ‖L.localized i x a‖ ^ 2 := by
      simpa [nsmul_eq_mul, mul_comm] using
        (Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun _ : ι => (1 : ℝ))
          (fun i => ‖L.localized i x a‖))
    calc
      ‖L.jet x a‖ ^ 2 ≤ (L.reconstructConstant * ∑ i, ‖L.localized i x a‖) ^ 2 :=
        pow_le_pow_left₀ (norm_nonneg _) hsum 2
      _ = L.reconstructConstant ^ 2 * (∑ i, ‖L.localized i x a‖) ^ 2 := mul_pow ..
      _ ≤ L.reconstructConstant ^ 2 * ((Fintype.card ι : ℝ) * ∑ i, ‖L.localized i x a‖ ^ 2) :=
        mul_le_mul_of_nonneg_left hc (sq_nonneg _)
      _ = _ := by ring

/-- The bilinear integral density of the finite sum of squared patch norms. -/
def localPairing (x : X) : V →ₗ[ℝ] V →ₗ[ℝ] ℝ :=
  ∑ i, (innerₗ F).compl₁₂ (L.localized i x) (L.localized i x)

@[simp] theorem localPairing_apply (x : X) (a b : V) :
    L.localPairing x a b = ∑ i, ⟪L.localized i x a, L.localized i x b⟫_ℝ := by
  simp [localPairing, LinearMap.sum_apply]

@[simp] theorem localPairing_diag (x : X) (a : V) :
    L.localPairing x a a = ∑ i, ‖L.localized i x a‖ ^ 2 := by
  simp

/-- Reuse the integrated comparison machinery with the computed partition
pairing in every fibre. The cutoff internal to that construction is the
constant one. The individual partition cutoffs remain inside each local jet. -/
def overlap : OverlapTestPairing P where
  cutoff := 1
  cutoff_continuous := continuous_const
  cutoff_nonneg _ := zero_le_one
  cutoff_le_one _ := le_rfl
  endPairing := L.localPairing
  end_symmetric x _ a b := by
    simp only [localPairing_apply]
    exact Finset.sum_congr rfl (fun i _ => real_inner_comm ..)
  end_continuous a b := by
    simp only [Pi.one_apply, one_mul, localPairing_apply]
    exact continuous_finsetSum _ fun i _ => L.local_continuous i a b
  constant := max 1 (max ((Fintype.card ι : ℝ) * (L.readConstant * (1 + L.cutoffConstant)) ^ 2)
    ((Fintype.card ι : ℝ) * L.reconstructConstant ^ 2))
  one_le_constant := le_max_left ..
  compare x _ a := by
    rw [localPairing_diag]
    obtain ⟨h₁,h₂⟩ := L.energy_bounds x a
    refine ⟨h₁.trans ?_, h₂.trans ?_⟩
    · exact mul_le_mul_of_nonneg_right ((le_max_left ..).trans (le_max_right ..)) (P.nonneg x a)
    · exact mul_le_mul_of_nonneg_right ((le_max_right ..).trans (le_max_right ..))
        (Finset.sum_nonneg fun _ _ => sq_nonneg _)

@[simp] theorem overlap_pairing (x : X) (a b : V) :
    L.overlap.pairing.pairing x a b = L.localPairing x a b := by
  simp [OverlapTestPairing.pairing_apply, overlap]

variable [MeasurableSpace X] [BorelSpace X] (μ : Measure X)
  [IsFiniteMeasureOnCompacts μ] [μ.IsOpenPosMeasure]

/-- The completion of the image of the global tests with the summed patch norm. -/
abbrev Completion := IntegratedTestCompletion L.overlap.pairing μ

/-- The finite partition norm squares the local values and differentiated
localized coefficients before integrating and summing over the patches. -/
theorem norm_sq_test (a : V) :
    ‖integratedTestInclusion L.overlap.pairing μ a‖ ^ 2 =
      ∑ i, ∫ x, ‖L.localized i x a‖ ^ 2 ∂μ := by
  calc
    _ = ∫ x, L.overlap.pairing.pairing x a a ∂μ :=
      norm_sq_integratedTestInclusion L.overlap.pairing μ a
    _ = _ := by
      simp only [overlap_pairing, localPairing_diag]
      apply integral_finsetSum
      intro i _
      have hcont := L.local_continuous i a a
      have hcompact := L.local_compact i a a
      simp only [real_inner_self_eq_norm_sq] at hcont hcompact
      exact hcont.integrable_of_hasCompactSupport hcompact

/-- The squared norm inequalities on the dense test image retain the separate
upper and lower constants. -/
theorem norm_sq_bounds (a : V) :
    let n : ℝ := Fintype.card ι
    let u := ‖integratedTestInclusion P μ a‖ ^ 2
    let v := ‖integratedTestInclusion L.overlap.pairing μ a‖ ^ 2
    v ≤ (n * (L.readConstant * (1 + L.cutoffConstant)) ^ 2) * u ∧
      u ≤ (n * L.reconstructConstant ^ 2) * v := by
  dsimp only
  have hp := (P.continuous a a).integrable_of_hasCompactSupport (μ := μ) (P.compact a a)
  have hq := (L.overlap.pairing.continuous a a).integrable_of_hasCompactSupport (μ := μ)
    (L.overlap.pairing.compact a a)
  have hu := norm_sq_integratedTestInclusion P μ a
  have hv := norm_sq_integratedTestInclusion L.overlap.pairing μ a
  constructor
  · calc
      _ = _ := hv
      _ ≤ ∫ x, ((Fintype.card ι : ℝ) * (L.readConstant * (1 + L.cutoffConstant)) ^ 2) *
          P.pairing x a a ∂μ := integral_mono hq (hp.const_mul _) fun x => by
        simpa only [overlap_pairing, localPairing_diag] using (L.energy_bounds x a).1
      _ = _ := (integral_const_mul _ _).trans (congrArg (_ * ·) hu.symm)
  · calc
      _ = _ := hu
      _ ≤ ∫ x, ((Fintype.card ι : ℝ) * L.reconstructConstant ^ 2) *
          L.overlap.pairing.pairing x a a ∂μ := integral_mono hp (hq.const_mul _) fun x => by
        simpa only [overlap_pairing, localPairing_diag] using (L.energy_bounds x a).2
      _ = _ := (integral_const_mul _ _).trans (congrArg (_ * ·) hv.symm)

/-- Identity on the original tests, extended continuously in both directions. -/
abbrev completionEquiv : IntegratedTestCompletion P μ ≃L[ℝ] L.Completion μ :=
  integratedOverlapEquiv L.overlap μ

@[simp] theorem completionEquiv_test (a : V) :
    L.completionEquiv μ (integratedTestInclusion P μ a) =
      integratedTestInclusion L.overlap.pairing μ a :=
  integratedOverlapEquiv_apply_test L.overlap μ a

@[simp] theorem completionEquiv_symm_test (a : V) :
    (L.completionEquiv μ).symm (integratedTestInclusion L.overlap.pairing μ a) =
      integratedTestInclusion P μ a :=
  integratedOverlapEquiv_symm_apply_test L.overlap μ a

variable {W ι' E' U' F' : Type*} [AddCommGroup W] [Module ℝ W] [Fintype ι']
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup U'] [NormedSpace ℝ U']
  [NormedAddCommGroup F'] [InnerProductSpace ℝ F']
  {Q : IntegratedTestPairing X W} (N : PartitionSobolevData Q ι' E' U' F')

/-- Transport any bounded realization to the source and target partition norms. -/
abbrev completedOperator
    (T : IntegratedTestCompletion P μ →L[ℝ] IntegratedTestCompletion Q μ) :
    L.Completion μ →L[ℝ] N.Completion μ :=
  integratedOverlapOperator L.overlap μ N.overlap T

theorem completedOperator_commutes
    (T : IntegratedTestCompletion P μ →L[ℝ] IntegratedTestCompletion Q μ) :
    (L.completedOperator μ N T).comp (L.completionEquiv μ).toContinuousLinearMap =
      (N.completionEquiv μ).toContinuousLinearMap.comp T :=
  integratedOverlapOperator_comp L.overlap μ N.overlap T

theorem completedOperator_test (D : V →ₗ[ℝ] W)
    (T : IntegratedTestCompletion P μ →L[ℝ] IntegratedTestCompletion Q μ)
    (hT : ∀ a : V, T (integratedTestInclusion P μ a) = integratedTestInclusion Q μ (D a))
    (a : V) :
    L.completedOperator μ N T (integratedTestInclusion L.overlap.pairing μ a) =
      integratedTestInclusion N.overlap.pairing μ (D a) :=
  integratedOverlapOperator_apply_test L.overlap μ N.overlap D T hT a

end PartitionSobolevData
end Partition
section LocalDerivatives

variable {ι Y : Type*} [Fintype ι] [NormedAddCommGroup Y] [NormedSpace ℝ Y]

/-- On a patch where the finite partition sum is locally one, the derivative
terms of the cutoffs cancel in each direction. -/
theorem sum_fderiv_partition_zero (χ : ι → Y → ℝ) (x : Y)
    (hχ : ∀ i, DifferentiableAt ℝ (χ i) x)
    (hsum : (fun y => ∑ i, χ i y) =ᶠ[nhds x] fun _ => 1) :
    ∑ i, fderiv ℝ (χ i) x = 0 := by
  rw [← fderiv_fun_sum (fun i _ => hχ i), hsum.fderiv_eq]
  exact fderiv_const_apply _

/-- The local scalar coefficient of a product carries both Leibniz terms. -/
theorem localizedCoefficient_fderiv {χ u : Y → ℝ} {x : Y}
    (hχ : DifferentiableAt ℝ χ x) (hu : DifferentiableAt ℝ u x) (w : Y) :
    fderiv ℝ (fun y => χ y * u y) x w =
      χ x * fderiv ℝ u x w + fderiv ℝ χ x w * u x := by
  rw [fderiv_fun_mul hχ hu]
  simp only [_root_.add_apply, _root_.smul_apply, smul_eq_mul]
  ring

end LocalDerivatives

section Marked

open Bundle DifferentialGeometry
open scoped Manifold ContDiff Topology

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M] {p : M} {g : SmoothRiemannianMetric I M}
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

/-- Product differentiation of the actual scaled Cartesian first jet on the
marked tail, in its original potential frame. -/
theorem MarkedCartesianAtlas.localizedPotentialJet (A : MarkedCartesianAtlas C e g)
    (a : DifferentialForm I (poleOpen p) 1) {χ : PoleModel → ℝ} {x : PoleModel}
    (hx : A.R < ‖x‖) (hχ : DifferentiableAt ℝ χ x) (ij : Fin 4 × Fin 4) :
    ‖x‖ * fderiv ℝ (fun y => χ y * A.potentialValue a y ij.2) x (EuclideanSpace.single ij.1 1) =
      χ x * A.potentialJet a x ij +
        (‖x‖ * fderiv ℝ χ x (EuclideanSpace.single ij.1 1)) * A.potentialValue a x ij.2 := by
  rw [localizedCoefficient_fderiv hχ ((A.potentialValue_smooth a (A.source_mem x hx) ij.2).differentiableAt
    (by simp)), MarkedCartesianAtlas.potentialJet]
  ring

variable [I.Boundaryless]

set_option backward.isDefEq.respectTransparency false in
/-- The local order-zero target of the original marked differential reads
the cutoff times the negative coefficient of `rD` in the signed frame. -/
theorem MarkedCartesianAtlas.eventually_localizedNegativeOutput [T2Space (TangentBundle I M)]
    (A : MarkedCartesianAtlas C e g) (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[nhds p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (hpos : 0 < poleTopFrameValue ν F) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ (a : poleGaugeTests I (p := p)) (c : ℝ),
      cartesianNegativeFrameRead (invertedCartesianGram g C x)
        (c • (‖x‖ • A.twoFormCoordinates x ((poleGaugeDifferential I d e a).val.2 (A.param x)))) =
      c • cartesianChiralOutput (invertedCartesianGram g C x)
        (alternatingJet (A.potentialJet a.val x)) := by
  filter_upwards [A.eventually_scaledChiralFrameOutput d F hn ho hpos] with x hx
  intro a c
  have hv : ((poleGaugeDifferential I d e a).val.2 (A.param x) : PoleTwoForm) =
      (poleGaugeOperator I d e.logFactor e.smooth_logFactor a.val (A.param x)).2 :=
    congrArg Prod.snd (poleGaugeDifferential_eq I d e a (A.param x))
  rw [hv, map_smul, hx a.val]

variable [SigmaCompactSpace (poleOpen p)]

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

variable {ι E U F ι' E' U' F' : Type*} [Fintype ι] [Fintype ι']
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup U] [NormedSpace ℝ U]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup U'] [NormedSpace ℝ U']
  [NormedAddCommGroup F'] [InnerProductSpace ℝ F']

/-- Specialization to the actual marked whole-puncture Sobolev and negative
target completions at weight δ. The only new inputs are the local patch data.
The target test is the geometric differential on the same global test.
Its local frame and density are supplied by the partition data. -/
abbrev markedPartitionGaugeRealization (d : RiemannianHodgeContract I g ν p s) (δ : ℝ)
    (L : PartitionSobolevData (poleGaugePotentialPairing I e g δ) ι E U F)
    (N : PartitionSobolevData (poleGaugeTargetPairing I d e δ) ι' E' U' F') :
    L.Completion (poleGaugeVolume I e g) →L[ℝ] N.Completion (poleGaugeVolume I e g) :=
  L.completedOperator (poleGaugeVolume I e g) N (markedGaugeRealization d e δ)

theorem markedPartitionGaugeRealization_commutes
    (d : RiemannianHodgeContract I g ν p s) (δ : ℝ)
    (L : PartitionSobolevData (poleGaugePotentialPairing I e g δ) ι E U F)
    (N : PartitionSobolevData (poleGaugeTargetPairing I d e δ) ι' E' U' F') :
    let μ := poleGaugeVolume I e g
    (markedPartitionGaugeRealization d δ L N).comp (L.completionEquiv μ).toContinuousLinearMap =
      (N.completionEquiv μ).toContinuousLinearMap.comp (markedGaugeRealization d e δ) :=
  L.completedOperator_commutes (poleGaugeVolume I e g) N (markedGaugeRealization d e δ)

@[simp] theorem markedPartitionGaugeRealization_test
    (d : RiemannianHodgeContract I g ν p s) (δ : ℝ)
    (L : PartitionSobolevData (poleGaugePotentialPairing I e g δ) ι E U F)
    (N : PartitionSobolevData (poleGaugeTargetPairing I d e δ) ι' E' U' F')
    (a : poleGaugeTests I (p := p)) :
    let μ := poleGaugeVolume I e g
    markedPartitionGaugeRealization d δ L N (integratedTestInclusion L.overlap.pairing μ a) =
      integratedTestInclusion N.overlap.pairing μ (poleGaugeDifferential I d e a) :=
  L.completedOperator_test (poleGaugeVolume I e g) N (poleGaugeDifferential I d e)
    (markedGaugeRealization d e δ) (markedGaugeRealization_test d e δ) a

theorem existsUnique_markedPartitionGaugeRealization
    (d : RiemannianHodgeContract I g ν p s) (δ : ℝ)
    (L : PartitionSobolevData (poleGaugePotentialPairing I e g δ) ι E U F)
    (N : PartitionSobolevData (poleGaugeTargetPairing I d e δ) ι' E' U' F') :
    let μ := poleGaugeVolume I e g
    ∃! S : L.Completion μ →L[ℝ] N.Completion μ,
      ∀ a : poleGaugeTests I (p := p),
        S (integratedTestInclusion L.overlap.pairing μ a) =
          integratedTestInclusion N.overlap.pairing μ (poleGaugeDifferential I d e a) :=
  integratedOverlapOperator_unique L.overlap (poleGaugeVolume I e g) N.overlap
    (poleGaugeDifferential I d e) (markedGaugeRealization d e δ) (markedGaugeRealization_test d e δ)

end Marked
end SmoothPoincare.MasterTwo
