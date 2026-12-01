import SmoothPoincare.MasterTwo.WeightedPotentialRepresentative
import DifferentialGeometry.Geometry.Metric.VectorBundle.Evaluation

/-! # Physical covariant first jets of completed marked potentials

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 5d8c849 and the physical value representative. Actual serving model
and effort are unavailable.
-/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Integral.DivergenceTheorem
  DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates MeasureTheory Filter Set
open scoped Bundle Manifold ContDiff Topology RealInnerProductSpace ENNReal

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M]
  {p : M} (g : SmoothRiemannianMetric I M)
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]
  (e : MarkedEndRadius I C)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

local notation "μ" => poleGaugeVolume I e g
local notation "h" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "ι(" δ ")" => integratedTestInclusion (poleGaugePotentialPairing I e g δ) μ
local notation "cov" => leviCivitaConnectionOfMetric (I := I) h

private abbrev FrameIndex := Fin (Module.finrank ℝ PoleModel)
private abbrev FrameModel := EuclideanSpace ℝ FrameIndex
private abbrev JetCoordinates := PiLp 2 (fun _ : Option FrameIndex => FrameModel)

private def valueWeight (δ : ℝ) (x : poleOpen p) := e.radius x ^ (-δ - 2)
private def derivativeWeight (δ : ℝ) (x : poleOpen p) := e.radius x ^ (-δ - 1)

private def coordinates (δ : ℝ) (x : poleOpen p) (A : TangentSpace I x)
    (J : TangentSpace I x →L[ℝ] TangentSpace I x) : JetCoordinates :=
  WithLp.toLp 2 fun
    | none => valueWeight e δ x • (euclideanNormalFrame h x).symm A
    | some i => derivativeWeight e δ x • (euclideanNormalFrame h x).symm (J (normalBasis h x i))

/-- The physical, weighted pointwise distance between two value and covariant-derivative
pairs. This is the ℓ² sum of their value and Hilbert–Schmidt derivative distances. -/
def markedJetDistance (δ : ℝ) (x : poleOpen p)
    (A B : TangentSpace I x) (J K : TangentSpace I x →L[ℝ] TangentSpace I x) : ℝ :=
  dist (coordinates g e δ x A J) (coordinates g e δ x B K)

/-- The physical metric dual of an original smooth potential. -/
def markedSmoothPotentialValue (a : poleGaugeTests I (p := p)) (x : poleOpen p) : TangentSpace I x :=
  polePotentialSharp I h a.val x

/-- On the original smooth domain the tensor is the actual physical Levi-Civita
derivative of the metric dual of the potential. -/
def markedSmoothCovariantJet (a : poleGaugeTests I (p := p)) (x : poleOpen p) :
    TangentSpace I x →L[ℝ] TangentSpace I x :=
  cov (markedSmoothPotentialValue g e a) x

private def smoothCoordinates (δ : ℝ) (a : poleGaugeTests I (p := p)) (x : poleOpen p) :=
  coordinates g e δ x (markedSmoothPotentialValue g e a x) (markedSmoothCovariantJet g e a x)

omit [SigmaCompactSpace (poleOpen p)] in
private theorem value_sub (a b : poleGaugeTests I (p := p)) :
    markedSmoothPotentialValue g e (a - b) = markedSmoothPotentialValue g e a - markedSmoothPotentialValue g e b := by
  apply funext
  intro x
  let L := (ContinuousAlternatingMap.ofSubsingletonLIE
    (𝕜 := ℝ) (E := TangentSpace I x) (F := ℝ) (0 : Fin 1)).symm
  have hs : (a - b).val x = a.val x - b.val x := by
    rw [Submodule.coe_sub, DifferentialForm.sub_apply]
    let u : TangentSpace I x [⋀^Fin 1]→L[ℝ] ℝ := a.val x
    let v : TangentSpace I x [⋀^Fin 1]→L[ℝ] ℝ := b.val x
    change u + (-1 : ℝ) • v = u - v
    exact (congrArg (u + ·) (neg_one_smul ℝ v)).trans (sub_eq_add_neg u v).symm
  change (metricFlatMap h x).symm (L ((a - b).val x)).toLinearMap =
    (metricFlatMap h x).symm (L (a.val x)).toLinearMap -
    (metricFlatMap h x).symm (L (b.val x)).toLinearMap
  rw [hs, map_sub, ContinuousLinearMap.toLinearMap_sub, map_sub]

omit [SigmaCompactSpace (poleOpen p)] in
private theorem smoothJet_sub (a b : poleGaugeTests I (p := p)) (x : poleOpen p) :
    markedSmoothCovariantJet g e (a - b) x =
      markedSmoothCovariantJet g e a x - markedSmoothCovariantJet g e b x := by
  unfold markedSmoothCovariantJet
  rw [value_sub]
  have hAs : CMDiff ∞ (T% (markedSmoothPotentialValue g e a)) := contMDiff_polePotentialSharp I h a.val
  have hBs : CMDiff ∞ (T% (markedSmoothPotentialValue g e b)) := contMDiff_polePotentialSharp I h b.val
  have ha := (hAs x).mdifferentiableAt (by simp)
  have hb := (hBs x).mdifferentiableAt (by simp)
  have hnb := (hBs.const_smul_section (a := (-1 : ℝ)) x).mdifferentiableAt (by simp)
  rw [sub_eq_add_neg, ← neg_one_smul ℝ (markedSmoothPotentialValue g e b),
    (cov).isCovariantDerivativeOnUniv.add ha hnb,
    (cov).isCovariantDerivativeOnUniv.smul_const (-1 : ℝ) hb,
    neg_one_smul, sub_eq_add_neg]

omit [SigmaCompactSpace (poleOpen p)] in
private theorem smoothCoordinates_sub (δ : ℝ) (a b : poleGaugeTests I (p := p)) (x : poleOpen p) :
    smoothCoordinates g e δ (a - b) x = smoothCoordinates g e δ a x - smoothCoordinates g e δ b x := by
  apply PiLp.ext
  intro i
  cases i <;> simp [smoothCoordinates, coordinates, value_sub, smoothJet_sub, smul_sub]

omit [SigmaCompactSpace (poleOpen p)] in
private theorem frame_norm_sq (x : poleOpen p) (v : TangentSpace I x) :
    ‖(euclideanNormalFrame h x).symm v‖ ^ 2 = (h).inner x v v := by
  rw [← real_inner_self_eq_norm_sq, ← euclideanNormalFrame_inner h x,
    ContinuousLinearEquiv.apply_symm_apply]

omit [IsManifold I ∞ M] [SigmaCompactSpace (poleOpen p)] in
private theorem valueWeight_sq (δ : ℝ) (x : poleOpen p) :
    valueWeight e δ x ^ 2 = e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-δ)) ^ 2 := by
  simp only [valueWeight, pow_two, ← Real.rpow_add (e.positive x)]
  congr 1
  ring

omit [IsManifold I ∞ M] [SigmaCompactSpace (poleOpen p)] in
private theorem derivativeWeight_sq (δ : ℝ) (x : poleOpen p) :
    derivativeWeight e δ x ^ 2 =
      e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2 := by
  simp only [derivativeWeight, pow_two, ← Real.rpow_add (e.positive x)]
  congr 1
  ring

omit [SigmaCompactSpace (poleOpen p)] in
private theorem norm_coordinates_sq (δ : ℝ) (x : poleOpen p) (A : TangentSpace I x)
    (J : TangentSpace I x →L[ℝ] TangentSpace I x) :
    ‖coordinates g e δ x A J‖ ^ 2 =
      valueWeight e δ x ^ 2 * (h).inner x A A +
        derivativeWeight e δ x ^ 2 *
          ∑ i : FrameIndex, (h).inner x (J (normalBasis h x i)) (J (normalBasis h x i)) := by
  rw [PiLp.norm_sq_eq_of_L2, Fintype.sum_option]
  simp only [coordinates, PiLp.toLp_apply, norm_smul, Real.norm_eq_abs, mul_pow, sq_abs,
    frame_norm_sq, Finset.mul_sum]

omit [SigmaCompactSpace (poleOpen p)] in
private theorem norm_smoothCoordinates_sq (δ : ℝ) (a : poleGaugeTests I (p := p)) (x : poleOpen p) :
    ‖smoothCoordinates g e δ a x‖ ^ 2 = (poleGaugePotentialPairing I e g δ).pairing x a a := by
  rw [smoothCoordinates, norm_coordinates_sq, poleGaugePotentialPairing_eq,
    valueWeight_sq, derivativeWeight_sq]
  rfl

private theorem smoothDistance_memLp (δ : ℝ) (a b : poleGaugeTests I (p := p)) :
    MemLp (fun x => dist (smoothCoordinates g e δ a x) (smoothCoordinates g e δ b x)) 2 μ := by
  let P := poleGaugePotentialPairing I e g δ
  have he (x : poleOpen p) : dist (smoothCoordinates g e δ a x) (smoothCoordinates g e δ b x) =
      Real.sqrt (P.pairing x (a-b) (a-b)) := by
    rw [dist_eq_norm, ← smoothCoordinates_sub, ← norm_smoothCoordinates_sq, Real.sqrt_sq_eq_abs,
      abs_of_nonneg (norm_nonneg _)]
  simp_rw [he]
  exact (Real.continuous_sqrt.comp (P.continuous _ _)).memLp_of_hasCompactSupport
    ((P.compact (a-b) (a-b)).comp_left Real.sqrt_zero)

private theorem integral_smoothDistance_sq (δ : ℝ) (a b : poleGaugeTests I (p := p)) :
    ∫ x, dist (smoothCoordinates g e δ a x) (smoothCoordinates g e δ b x) ^ 2 ∂μ =
      ‖ι(δ) a - ι(δ) b‖ ^ 2 := by
  rw [← map_sub, norm_sq_integratedTestInclusion]
  apply integral_congr_ae
  exact Eventually.of_forall fun x => by
    change dist (smoothCoordinates g e δ a x) (smoothCoordinates g e δ b x) ^ 2 =
      (poleGaugePotentialPairing I e g δ).pairing x (a-b) (a-b)
    rw [dist_eq_norm, ← smoothCoordinates_sub, norm_smoothCoordinates_sq]

private theorem norm_toLp_sq {u : poleOpen p → ℝ} (hu : MemLp u 2 μ) :
    ‖hu.toLp u‖ ^ 2 = ∫ x, u x ^ 2 ∂μ := by
  rw [← real_inner_self_eq_norm_sq, MeasureTheory.L2.inner_def]
  apply integral_congr_ae
  filter_upwards [hu.coeFn_toLp] with x hx
  rw [hx, Real.inner_apply, pow_two]

private def recoveredValue (δ : ℝ) (x : poleOpen p) (u : JetCoordinates) : TangentSpace I x :=
  (valueWeight e δ x)⁻¹ • euclideanNormalFrame h x (u none)

private def recoveredJet (δ : ℝ) (x : poleOpen p) (u : JetCoordinates) :
    TangentSpace I x →L[ℝ] TangentSpace I x :=
  (normalBasis h x).constr ℝ
    (fun i => (derivativeWeight e δ x)⁻¹ • euclideanNormalFrame h x (u (some i)))
      |>.toContinuousLinearMap

omit [SigmaCompactSpace (poleOpen p)] in
private theorem coordinates_recovered (δ : ℝ) (x : poleOpen p) (u : JetCoordinates) :
    coordinates g e δ x (recoveredValue g e δ x u) (recoveredJet g e δ x u) = u := by
  have hv : valueWeight e δ x ≠ 0 := (Real.rpow_pos_of_pos (e.positive x) _).ne'
  have hj : derivativeWeight e δ x ≠ 0 := (Real.rpow_pos_of_pos (e.positive x) _).ne'
  apply PiLp.ext
  intro i
  cases i with
  | none =>
    simp [coordinates, recoveredValue, smul_smul, mul_inv_cancel₀ hv]
  | some i =>
    simp [coordinates, recoveredJet, smul_smul, mul_inv_cancel₀ hj]


private theorem exists_rapidTests (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ) :
    ∃ a : ℕ → poleGaugeTests I (p := p),
      Tendsto (fun n => ι(δ) (a n)) atTop (𝓝 z) ∧
      (∀ n, ‖ι(δ) (a n) - z‖ ≤ (1/2 : ℝ) ^ n) ∧
      Summable (fun n => ‖ι(δ) (a (n+1)) - ι(δ) (a n)‖) := by
  let r : ℝ := 1/2
  have hp : 0 < r := by norm_num [r]
  have hr : ‖r‖ < 1 := by norm_num [r]
  choose a ha using fun n : ℕ =>
    (denseRange_poleGaugeSobolevTests I e g δ).exists_dist_lt z (pow_pos hp n)
  have he (n : ℕ) : ‖ι(δ) (a n) - z‖ ≤ r ^ n := by
    rw [← dist_eq_norm, dist_comm]
    exact (ha n).le
  refine ⟨a, tendsto_iff_norm_sub_tendsto_zero.mpr
    (squeeze_zero (fun _ => norm_nonneg _) he (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hr)), he, ?_⟩
  have hs : Summable (fun n => r ^ n) := summable_geometric_of_norm_lt_one hr
  refine ((hs.comp_injective Nat.succ_injective).add hs).of_nonneg_of_le
    (fun _ => norm_nonneg _) (fun n => ?_)
  calc
    _ ≤ ‖ι(δ) (a (n+1)) - z‖ + ‖z - ι(δ) (a n)‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
    _ ≤ _ := add_le_add (he _) (by rw [norm_sub_rev]; exact he _)

private theorem coordinateSeqLimit (δ : ℝ) (a : ℕ → poleGaugeTests I (p := p))
    (ha : Summable (fun n => ‖ι(δ) (a (n+1)) - ι(δ) (a n)‖)) :
    ∃ (u : poleOpen p → JetCoordinates) (bound : poleOpen p → ℝ),
      MemLp bound 2 μ ∧ ∀ᵐ x ∂μ,
        Tendsto (fun n => smoothCoordinates g e δ (a n) x) atTop (𝓝 (u x)) ∧
        ∀ n, dist (smoothCoordinates g e δ (a n) x) (smoothCoordinates g e δ (a 0) x) ≤ bound x := by
  let c (n : ℕ) := smoothCoordinates g e δ (a n)
  let d (n : ℕ) := fun x => dist (c (n+1) x) (c n x)
  let w (n : ℕ) : Lp ℝ 2 μ := (smoothDistance_memLp g e δ _ _).toLp (d n)
  have hw (n : ℕ) : ‖w n‖ = ‖ι(δ) (a (n+1)) - ι(δ) (a n)‖ := by
    have he : ‖w n‖ ^ 2 = ‖ι(δ) (a (n+1)) - ι(δ) (a n)‖ ^ 2 :=
      (norm_toLp_sq g e (smoothDistance_memLp g e δ (a (n+1)) (a n))).trans
        (integral_smoothDistance_sq g e δ _ _)
    nlinarith [norm_nonneg (w n), norm_nonneg (ι(δ) (a (n+1)) - ι(δ) (a n))]
  have hsum : ∑' n, ‖w n‖ₑ ≠ ⊤ :=
    tsum_enorm_ne_top_iff_summable_norm.mpr (by simpa only [hw] using ha)
  let U (x : poleOpen p) := c 0 x + ∑' n, (c (n+1) x - c n x)
  let B : Lp ℝ 2 μ := ∑' n, w n
  have he : ∀ᵐ x ∂μ, ∀ n, w n x = d n x :=
    ae_all_iff.mpr fun n => (smoothDistance_memLp g e δ (a (n+1)) (a n)).coeFn_toLp
  refine ⟨U, B, Lp.memLp B, ?_⟩
  filter_upwards [he, Lp.hasSum_coeFn_tsum hsum] with x hex hBx
  have hdx : HasSum (fun n => d n x) (B x) := by simpa only [hex] using hBx
  have hcs : Summable (fun n => c (n+1) x - c n x) :=
    (show Summable (fun n => ‖c (n+1) x - c n x‖) from
      by simpa only [d, dist_eq_norm] using hdx.summable).of_norm
  have htel (n : ℕ) : c 0 x + ∑ i ∈ Finset.range n, (c (i+1) x - c i x) = c n x := by
    rw [Finset.sum_range_sub (fun i => c i x), add_comm, sub_add_cancel]
  refine ⟨?_, fun n => ?_⟩
  · simpa only [htel] using
      (tendsto_const_nhds (x := c 0 x)).add hcs.hasSum.tendsto_sum_nat
  · change dist (c n x) (c 0 x) ≤ B x
    rw [dist_eq_norm, ← Finset.sum_range_sub (fun i => c i x)]
    calc
      _ ≤ ∑ i ∈ Finset.range n, d i x := norm_sum_le _ _
      _ ≤ B x := hdx.tsum_eq ▸
        hdx.summable.sum_le_tsum _ (fun i _ => dist_nonneg)

/-- Both slots are limits of the same original tests. The distance formula
records exact weighted L² convergence and the norm distance to every smooth input. -/
def RepresentsMarkedCovariantJet (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ)
    (A : (x : poleOpen p) → TangentSpace I x)
    (J : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x) : Prop :=
  (∃ a : ℕ → poleGaugeTests I (p := p), Tendsto (fun n => ι(δ) (a n)) atTop (𝓝 z) ∧
    ∀ᵐ x ∂μ, Tendsto (fun n => coordinates g e δ x (markedSmoothPotentialValue g e (a n) x)
      (markedSmoothCovariantJet g e (a n) x)) atTop (𝓝 (coordinates g e δ x (A x) (J x)))) ∧
  ∀ b : poleGaugeTests I (p := p),
    MemLp (fun x => markedJetDistance g e δ x (markedSmoothPotentialValue g e b x) (A x)
      (markedSmoothCovariantJet g e b x) (J x)) 2 μ ∧
    ∫ x, markedJetDistance g e δ x (markedSmoothPotentialValue g e b x) (A x)
      (markedSmoothCovariantJet g e b x) (J x) ^ 2 ∂μ = ‖ι(δ) b - z‖ ^ 2

set_option maxHeartbeats 600000 in
/-- Every real potential in the original Sobolev completion has an actual
physical value and covariant first-jet tensor with the exact L² error identity. -/
theorem exists_representsMarkedCovariantJet (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ) :
    ∃ (A : (x : poleOpen p) → TangentSpace I x)
      (J : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x),
      RepresentsMarkedCovariantJet g e δ z A J := by
  obtain ⟨a, ha, _, hs⟩ := exists_rapidTests g e δ z
  obtain ⟨U, B, hB, hU⟩ := coordinateSeqLimit g e δ a hs
  let A x := recoveredValue g e δ x (U x)
  let J x := recoveredJet g e δ x (U x)
  have hAJ (x : poleOpen p) : coordinates g e δ x (A x) (J x) = U x :=
    coordinates_recovered g e δ x (U x)
  refine ⟨A, J, ⟨a, ha, ?_⟩, fun b => ?_⟩
  · simpa only [hAJ, smoothCoordinates] using hU.mono fun _ hx => hx.1
  simp only [markedJetDistance, hAJ]
  let F (n : ℕ) (x : poleOpen p) := dist (smoothCoordinates g e δ b x) (smoothCoordinates g e δ (a n) x)
  let G (x : poleOpen p) := dist (smoothCoordinates g e δ b x) (U x)
  let D (x : poleOpen p) := F 0 x + B x
  have hF (n : ℕ) : MemLp (F n) 2 μ := smoothDistance_memLp g e δ b (a n)
  have hD : MemLp D 2 μ := (hF 0).add hB
  have hlim : ∀ᵐ x ∂μ, Tendsto (fun n => F n x) atTop (𝓝 (G x)) :=
    hU.mono fun x hx => tendsto_const_nhds.dist hx.1
  have hbd : ∀ᵐ x ∂μ, ∀ n, F n x ≤ D x := hU.mono fun x hx n => by
    change dist (smoothCoordinates g e δ b x) (smoothCoordinates g e δ (a n) x) ≤ F 0 x + B x
    have ht := hx.2 n
    rw [dist_comm] at ht
    exact (dist_triangle _ (smoothCoordinates g e δ (a 0) x) _).trans
      (add_le_add (le_refl (F 0 x)) ht)
  refine ⟨hD.of_le (aestronglyMeasurable_of_tendsto_ae atTop
    (fun n => (hF n).aestronglyMeasurable) hlim) ?_, ?_⟩
  · filter_upwards [hlim, hbd] with x hl hd
    rw [Real.norm_eq_abs, abs_of_nonneg dist_nonneg]
    exact (le_of_tendsto hl (Eventually.of_forall hd)).trans (le_abs_self _)
  · have hI := tendsto_integral_of_dominated_convergence (fun x => D x ^ 2)
      (fun n => (hF n).aestronglyMeasurable.pow 2) hD.integrable_sq
      (fun n => hbd.mono fun x hd => by
        rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
        exact pow_le_pow_left₀ dist_nonneg (hd n) 2)
      (hlim.mono fun _ hx => hx.pow 2)
    have hH : Tendsto (fun n => ‖ι(δ) b - ι(δ) (a n)‖ ^ 2) atTop (𝓝 (‖ι(δ) b - z‖ ^ 2)) :=
      ((tendsto_const_nhds.sub ha).norm).pow 2
    exact tendsto_nhds_unique
      (hI.congr fun n => integral_smoothDistance_sq g e δ b (a n)) hH


omit [SigmaCompactSpace (poleOpen p)] in
private theorem coordinates_injective (δ : ℝ) (x : poleOpen p) {A B : TangentSpace I x}
    {J K : TangentSpace I x →L[ℝ] TangentSpace I x}
    (he : coordinates g e δ x A J = coordinates g e δ x B K) : A = B ∧ J = K := by
  have hv : valueWeight e δ x ≠ 0 := (Real.rpow_pos_of_pos (e.positive x) _).ne'
  have hj : derivativeWeight e δ x ≠ 0 := (Real.rpow_pos_of_pos (e.positive x) _).ne'
  constructor
  · have hc := congrArg (fun u : JetCoordinates => u none) he
    change valueWeight e δ x • (euclideanNormalFrame h x).symm A =
      valueWeight e δ x • (euclideanNormalFrame h x).symm B at hc
    exact (euclideanNormalFrame h x).symm.injective ((smul_right_injective _ hv) hc)
  · apply ContinuousLinearMap.coe_injective
    apply (normalBasis h x).ext
    intro i
    have hc := congrArg (fun u : JetCoordinates => u (some i)) he
    change derivativeWeight e δ x • (euclideanNormalFrame h x).symm (J (normalBasis h x i)) =
      derivativeWeight e δ x • (euclideanNormalFrame h x).symm (K (normalBasis h x i)) at hc
    exact (euclideanNormalFrame h x).symm.injective ((smul_right_injective _ hj) hc)

variable {g e}

/-- Any smooth sequence converging to the completed potential converges to both
fields in weighted L². The pointwise convergence used to construct the pair
only concerns one chosen sequence. -/
theorem RepresentsMarkedCovariantJet.tendsto_error_sq (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ} {A : (x : poleOpen p) → TangentSpace I x}
    {J : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z A J) {a : ℕ → poleGaugeTests I (p := p)}
    (ha : Tendsto (fun n => ι(δ) (a n)) atTop (𝓝 z)) :
    Tendsto (fun n => ∫ x, markedJetDistance g e δ x (markedSmoothPotentialValue g e (a n) x) (A x)
      (markedSmoothCovariantJet g e (a n) x) (J x) ^ 2 ∂μ) atTop (𝓝 0) := by
  have ht := ((tendsto_iff_norm_sub_tendsto_zero.mp ha).pow 2)
  rw [zero_pow (by decide : 2 ≠ 0)] at ht
  exact ht.congr fun n => (rep.2 (a n)).2.symm

/-- The genuine completed jet on an original test is represented by its
original physical value and its Levi-Civita derivative. -/
theorem representsMarkedCovariantJet_smooth (δ : ℝ) (a : poleGaugeTests I (p := p)) :
    RepresentsMarkedCovariantJet g e δ (ι(δ) a) (markedSmoothPotentialValue g e a) (markedSmoothCovariantJet g e a) := by
  exact ⟨⟨fun _ => a, tendsto_const_nhds, Eventually.of_forall fun _ => tendsto_const_nhds⟩,
    fun b => ⟨smoothDistance_memLp g e δ b a, integral_smoothDistance_sq g e δ b a⟩⟩

private theorem ae_error_tendsto (δ : ℝ) {z : PoleGaugeSobolevCompletion I e g δ}
    {A : (x : poleOpen p) → TangentSpace I x}
    {J : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z A J)
    (a : ℕ → poleGaugeTests I (p := p))
    (ha : ∀ n, ‖ι(δ) (a n) - z‖ ≤ (1/2 : ℝ) ^ n) :
    ∀ᵐ x ∂μ, Tendsto (fun n => markedJetDistance g e δ x (markedSmoothPotentialValue g e (a n) x) (A x)
      (markedSmoothCovariantJet g e (a n) x) (J x)) atTop (𝓝 0) := by
  let E (n : ℕ) := fun x => markedJetDistance g e δ x (markedSmoothPotentialValue g e (a n) x) (A x)
    (markedSmoothCovariantJet g e (a n) x) (J x)
  let w (n : ℕ) : Lp ℝ 2 μ := (rep.2 (a n)).1.toLp (E n)
  have hw (n : ℕ) : ‖w n‖ = ‖ι(δ) (a n) - z‖ := by
    have he := (norm_toLp_sq g e (rep.2 (a n)).1).trans (rep.2 (a n)).2
    change ‖w n‖ ^ 2 = _ at he
    nlinarith [norm_nonneg (w n), norm_nonneg (ι(δ) (a n) - z)]
  have hsum : ∑' n, ‖w n‖ₑ ≠ ⊤ := tsum_enorm_ne_top_iff_summable_norm.mpr
    ((summable_geometric_of_norm_lt_one (by norm_num : ‖(1/2 : ℝ)‖ < 1)).of_nonneg_of_le
      (fun _ => norm_nonneg _) (fun n => (hw n).trans_le (ha n)))
  have he : ∀ᵐ x ∂μ, ∀ n, w n x = E n x := ae_all_iff.mpr fun n => (rep.2 (a n)).1.coeFn_toLp
  filter_upwards [he, Lp.hasSum_coeFn_tsum hsum] with x hx hsumx
  simpa only [hx] using hsumx.summable.tendsto_atTop_zero

/-- The value and tensor of a completed jet are unique up to physical-volume
almost-everywhere equality. -/
theorem RepresentsMarkedCovariantJet.ae_unique (δ : ℝ) {z : PoleGaugeSobolevCompletion I e g δ}
    {A B : (x : poleOpen p) → TangentSpace I x}
    {J K : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (ra : RepresentsMarkedCovariantJet g e δ z A J)
    (rb : RepresentsMarkedCovariantJet g e δ z B K) :
    ∀ᵐ x ∂μ, A x = B x ∧ J x = K x := by
  obtain ⟨a, _, ha, _⟩ := exists_rapidTests g e δ z
  filter_upwards [ae_error_tendsto δ ra a ha, ae_error_tendsto δ rb a ha] with x hx hy
  apply coordinates_injective g e δ x
  have hsum := hx.add hy
  rw [zero_add] at hsum
  apply dist_eq_zero.mp
  apply le_antisymm ?_ dist_nonneg
  refine ge_of_tendsto hsum (Eventually.of_forall fun n => ?_)
  change dist (coordinates g e δ x (A x) (J x)) (coordinates g e δ x (B x) (K x)) ≤
    dist (smoothCoordinates g e δ (a n) x) (coordinates g e δ x (A x) (J x)) +
    dist (smoothCoordinates g e δ (a n) x) (coordinates g e δ x (B x) (K x))
  exact dist_triangle_left _ _ (smoothCoordinates g e δ (a n) x)


private theorem integral_mul_le_L2 {U V : poleOpen p → ℝ}
    (hU : MemLp U 2 μ) (hV : MemLp V 2 μ) :
    (∫ x, U x * V x ∂μ) ≤ ‖hU.toLp U‖ * ‖hV.toLp V‖ := by
  calc
    _ = inner ℝ (hU.toLp U) (hV.toLp V) := by
      rw [MeasureTheory.L2.inner_def]
      apply integral_congr_ae
      filter_upwards [hU.coeFn_toLp, hV.coeFn_toLp] with x hx hy
      simp [hx, hy, mul_comm]
    _ ≤ _ := real_inner_le_norm _ _

private theorem pairing_limit (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ} {A : (x : poleOpen p) → TangentSpace I x}
    {J : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z A J) (a : ℕ → poleGaugeTests I (p := p))
    (ha : Tendsto (fun n => ι(δ) (a n)) atTop (𝓝 z))
    (hae : ∀ᵐ x ∂μ, Tendsto (fun n => smoothCoordinates g e δ (a n) x) atTop
      (𝓝 (coordinates g e δ x (A x) (J x))))
    (T : poleOpen p → JetCoordinates →L[ℝ] ℝ) {W : poleOpen p → ℝ}
    (hW : MemLp W 2 μ)
    (hle : ∀ x u, ‖T x u‖ ≤ W x * ‖u‖)
    (hT : ∀ b, Integrable (fun x => T x (smoothCoordinates g e δ b x)) μ) :
    Integrable (fun x => T x (coordinates g e δ x (A x) (J x))) μ ∧
    Tendsto (fun n => ∫ x, T x (smoothCoordinates g e δ (a n) x) ∂μ) atTop
      (𝓝 (∫ x, T x (coordinates g e δ x (A x) (J x)) ∂μ)) := by
  let U x := coordinates g e δ x (A x) (J x)
  let F b x := T x (smoothCoordinates g e δ b x)
  let G x := T x (U x)
  let E b x := markedJetDistance g e δ x (markedSmoothPotentialValue g e b x) (A x)
    (markedSmoothCovariantJet g e b x) (J x)
  have hGm : AEStronglyMeasurable G μ := aestronglyMeasurable_of_tendsto_ae atTop
    (fun n => (hT (a n)).aestronglyMeasurable)
    (hae.mono fun x hx => (T x).continuous.continuousAt.tendsto.comp hx)
  have hdom (b : poleGaugeTests I (p := p)) (x : poleOpen p) :
      ‖F b x - G x‖ ≤ W x * E b x := by
    change ‖T x (smoothCoordinates g e δ b x) - T x (U x)‖ ≤ W x * _
    rw [← map_sub]
    exact hle x _
  have hsub b : Integrable (fun x => F b x - G x) μ :=
    (hW.integrable_mul (rep.2 b).1).mono'
      ((hT b).aestronglyMeasurable.sub hGm) (Eventually.of_forall (hdom b))
  have hGi : Integrable G μ := by
    convert (hT (a 0)).sub (hsub (a 0)) using 1
    ext x
    simp [G, F]
  refine ⟨hGi, tendsto_iff_norm_sub_tendsto_zero.mpr ?_⟩
  have ht : Tendsto (fun n => ‖hW.toLp W‖ * ‖ι(δ) (a n) - z‖) atTop (𝓝 0) := by
    simpa only [mul_zero] using (tendsto_iff_norm_sub_tendsto_zero.mp ha).const_mul ‖hW.toLp W‖
  apply squeeze_zero (fun _ => norm_nonneg _) _ ht
  intro n
  have hEn : MemLp (E (a n)) 2 μ := (rep.2 (a n)).1
  have hen : ‖hEn.toLp _‖ = ‖ι(δ) (a n) - z‖ := by
    have he := (norm_toLp_sq g e hEn).trans (rep.2 (a n)).2
    nlinarith [norm_nonneg (hEn.toLp _), norm_nonneg (ι(δ) (a n) - z)]
  change ‖(∫ x, F (a n) x ∂μ) - (∫ x, G x ∂μ)‖ ≤ _
  rw [← integral_sub (hT _) hGi]
  calc
    _ ≤ ∫ x, ‖F (a n) x - G x‖ ∂μ := norm_integral_le_integral_norm _
    _ ≤ ∫ x, W x * E (a n) x ∂μ :=
      integral_mono (hsub _).norm (hW.integrable_mul hEn) (hdom _)
    _ ≤ _ := hen ▸ integral_mul_le_L2 hW hEn

variable (g e)

/-- A smooth tangent field on the original punctured manifold. -/
abbrev MarkedSmoothTangentField :=
  Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯

private def valueField (a : poleGaugeTests I (p := p)) : MarkedSmoothTangentField (I := I) (p := p) :=
  ⟨markedSmoothPotentialValue g e a, contMDiff_polePotentialSharp I h a.val⟩

omit [SigmaCompactSpace (poleOpen p)] in
private theorem valueField_compact (a : poleGaugeTests I (p := p)) :
    HasCompactSupport (valueField g e a) := by
  refine HasCompactSupport.of_support_subset_isCompact
    ((mem_poleGaugeTests I a.val).mp a.property) ?_
  intro x hx
  by_contra hnot
  have hz : a.val x = 0 := by
    by_contra hne
    exact hnot (subset_closure hne)
  apply hx
  change markedSmoothPotentialValue g e a x = 0
  unfold markedSmoothPotentialValue polePotentialSharp metricSharp
  rw [hz, map_zero, ContinuousLinearMap.toLinearMap_zero, map_zero]

private def lengthAt (x : poleOpen p) (v : TangentSpace I x) : ℝ :=
  Real.sqrt ((h).inner x v v)

omit [SigmaCompactSpace (poleOpen p)] in
private theorem lengthAt_eq (x : poleOpen p) (v : TangentSpace I x) :
    lengthAt g e x v = ‖(euclideanNormalFrame h x).symm v‖ := by
  rw [lengthAt, ← frame_norm_sq, Real.sqrt_sq (norm_nonneg _)]

omit [SigmaCompactSpace (poleOpen p)] in
private theorem continuous_length (B : MarkedSmoothTangentField (I := I) (p := p)) : Continuous (fun x => lengthAt g e x (B x)) :=
  Real.continuous_sqrt.comp (TangentBundle.continuous_g_inner_of_smooth_sections h B B)

omit [IsManifold I ∞ M] [SigmaCompactSpace (poleOpen p)] in
private theorem valueWeight_pos (δ : ℝ) (x : poleOpen p) : 0 < valueWeight e δ x :=
  Real.rpow_pos_of_pos (e.positive x) _

omit [IsManifold I ∞ M] [SigmaCompactSpace (poleOpen p)] in
private theorem derivativeWeight_pos (δ : ℝ) (x : poleOpen p) : 0 < derivativeWeight e δ x :=
  Real.rpow_pos_of_pos (e.positive x) _

omit [IsManifold I ∞ M] [SigmaCompactSpace (poleOpen p)] in
private theorem valueWeight_continuous (δ : ℝ) : Continuous (valueWeight e δ) :=
  e.smooth.continuous.rpow continuous_const (fun x => Or.inl (e.positive x).ne')

omit [IsManifold I ∞ M] [SigmaCompactSpace (poleOpen p)] in
private theorem derivativeWeight_continuous (δ : ℝ) : Continuous (derivativeWeight e δ) :=
  e.smooth.continuous.rpow continuous_const (fun x => Or.inl (e.positive x).ne')

omit [SigmaCompactSpace (poleOpen p)] in
private theorem recoveredValue_coordinates (δ : ℝ) (x : poleOpen p)
    (A : TangentSpace I x) (J : TangentSpace I x →L[ℝ] TangentSpace I x) :
    recoveredValue g e δ x (coordinates g e δ x A J) = A := by
  simp only [recoveredValue, coordinates, PiLp.toLp_apply, map_smul,
    ContinuousLinearEquiv.apply_symm_apply, smul_smul]
  rw [inv_mul_cancel₀ (valueWeight_pos e δ x).ne', one_smul]

omit [SigmaCompactSpace (poleOpen p)] in
private theorem recoveredJet_coordinates (δ : ℝ) (x : poleOpen p)
    (A : TangentSpace I x) (J : TangentSpace I x →L[ℝ] TangentSpace I x) :
    recoveredJet g e δ x (coordinates g e δ x A J) = J := by
  apply ContinuousLinearMap.coe_injective
  apply (normalBasis h x).ext
  intro i
  simp only [recoveredJet, LinearMap.coe_toContinuousLinearMap, Module.Basis.constr_basis,
    coordinates, PiLp.toLp_apply, map_smul, ContinuousLinearEquiv.apply_symm_apply, smul_smul]
  rw [inv_mul_cancel₀ (derivativeWeight_pos e δ x).ne', one_smul]
  rfl

private def readValue (δ : ℝ) (x : poleOpen p) : JetCoordinates →L[ℝ] TangentSpace I x :=
  (valueWeight e δ x)⁻¹ •
    (euclideanNormalFrame h x).toContinuousLinearMap.comp (PiLp.proj 2 (fun _ : Option FrameIndex => FrameModel) none)

private def valueTest (δ : ℝ) (B : MarkedSmoothTangentField (I := I) (p := p)) (x : poleOpen p) : JetCoordinates →L[ℝ] ℝ :=
  ((h).inner x (B x)).comp (readValue g e δ x)

omit [SigmaCompactSpace (poleOpen p)] in
private theorem valueTest_eq (δ : ℝ) (B : MarkedSmoothTangentField (I := I) (p := p)) (x : poleOpen p) (u : JetCoordinates) :
    valueTest g e δ B x u = (h).inner x (recoveredValue g e δ x u) (B x) := by
  change (h).inner x (B x) (recoveredValue g e δ x u) = _
  exact (h).symm x _ _

omit [SigmaCompactSpace (poleOpen p)] in
private theorem valueTest_bound (δ : ℝ) (B : MarkedSmoothTangentField (I := I) (p := p)) (x : poleOpen p) (u : JetCoordinates) :
    ‖valueTest g e δ B x u‖ ≤ ((valueWeight e δ x)⁻¹ * lengthAt g e x (B x)) * ‖u‖ := by
  have hp := (valueWeight_pos e δ x).le
  calc
    _ ≤ lengthAt g e x (recoveredValue g e δ x u) * lengthAt g e x (B x) := by
      rw [valueTest_eq]
      exact SmoothRiemannianMetric.abs_metric_inner_le_sqrt_metric_quadratic h x _ _
    _ = ((valueWeight e δ x)⁻¹ * lengthAt g e x (B x)) * ‖u none‖ := by
      rw [lengthAt_eq, recoveredValue, map_smul, ContinuousLinearEquiv.symm_apply_apply,
        norm_smul, Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr hp)]
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (PiLp.norm_apply_le _ _)
      (mul_nonneg (inv_nonneg.mpr hp) (Real.sqrt_nonneg _))

private theorem value_pairing_limit (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ} {A : (x : poleOpen p) → TangentSpace I x}
    {J : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z A J) (a : ℕ → poleGaugeTests I (p := p))
    (ha : Tendsto (fun n => ι(δ) (a n)) atTop (𝓝 z))
    (hae : ∀ᵐ x ∂μ, Tendsto (fun n => smoothCoordinates g e δ (a n) x) atTop
      (𝓝 (coordinates g e δ x (A x) (J x))))
    (B : MarkedSmoothTangentField (I := I) (p := p)) (hB : HasCompactSupport B) :
    Integrable (fun x => (h).inner x (A x) (B x)) μ ∧
    Tendsto (fun n => ∫ x, (h).inner x (markedSmoothPotentialValue g e (a n) x) (B x) ∂μ) atTop
      (𝓝 (∫ x, (h).inner x (A x) (B x) ∂μ)) := by
  have hcomp : HasCompactSupport (fun x => lengthAt g e x (B x)) := by
    refine HasCompactSupport.of_support_subset_isCompact hB ?_
    intro x hx
    by_contra hnot
    have hzero : B x = 0 := by
      by_contra hn
      exact hnot (subset_tsupport _ hn)
    exact hx (by simp [lengthAt, hzero])
  have hw : MemLp (fun x => (valueWeight e δ x)⁻¹ * lengthAt g e x (B x)) 2 μ :=
    (((valueWeight_continuous e δ).inv₀ (fun x => (valueWeight_pos e δ x).ne')).mul
      (continuous_length g e B)).memLp_of_hasCompactSupport hcomp.mul_left
  have hj := pairing_limit δ rep a ha hae (valueTest g e δ B) hw (valueTest_bound g e δ B)
    (fun b => by
      simp only [valueTest_eq, smoothCoordinates, recoveredValue_coordinates]
      apply (TangentBundle.continuous_g_inner_of_smooth_sections h
        (valueField g e b) B).integrable_of_hasCompactSupport
      ·
          refine HasCompactSupport.of_support_subset_isCompact hB ?_
          intro x hx
          by_contra hnot
          have hz : B x = 0 := by
            by_contra hn
            exact hnot (subset_tsupport _ hn)
          exact hx (by simp [hz]))
  simpa only [valueTest_eq, smoothCoordinates, recoveredValue_coordinates] using hj

variable {g e}

/-- The value slot realizes the existing physical transposition representation,
using the same smooth approximations as the covariant derivative slot. -/
theorem RepresentsMarkedCovariantJet.representsMarkedValue (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ} {A : (x : poleOpen p) → TangentSpace I x}
    {J : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z A J) : RepresentsMarkedValue e δ z A := by
  obtain ⟨a, ha, hae⟩ := rep.1
  exact ⟨a, ha, fun b => value_pairing_limit g e δ rep a ha hae
    (valueField g e b) (valueField_compact g e b)⟩


variable (g e)

private def covariantAlong (X B : MarkedSmoothTangentField (I := I) (p := p)) : MarkedSmoothTangentField (I := I) (p := p) where
  toFun := fun x => cov B x (X x)
  contMDiff_toFun := by
    have hc := leviCivitaConnectionOfMetric_contMDiffCovariantDerivative (I := I) h
    have hb := contMDiffOn_univ.mp (hc.contMDiff.contMDiff B.contMDiff.contMDiffOn)
    exact ContMDiff.clm_bundle_apply (F₁ := PoleModel) (F₂ := PoleModel)
      (E₁ := TangentSpace I) (E₂ := TangentSpace I) (b := id) hb X.contMDiff

omit [SigmaCompactSpace (poleOpen p)] in
private theorem coord_basis_repr (x : poleOpen p) (v : TangentSpace I x) (i : FrameIndex) :
    (normalBasis h x).equivFun v i = ((euclideanNormalFrame h x).symm v) i := by
  let L := (euclideanNormalFrame h x).symm.toLinearEquiv
  let E (i : FrameIndex) : FrameModel →ₗ[ℝ] ℝ :=
    PiLp.projₗ 2 (fun _ : FrameIndex => ℝ) i
  have he : (LinearMap.proj i).comp (normalBasis h x).equivFun.toLinearMap =
      (E i).comp L.toLinearMap := by
    apply (normalBasis h x).ext
    intro j
    simp only [LinearMap.comp_apply, LinearMap.proj_apply, LinearEquiv.coe_coe,
      Module.Basis.equivFun_self]
    change (if j = i then 1 else 0 : ℝ) =
      (E i) ((euclideanNormalFrame h x).symm (normalBasis h x j))
    rw [← euclideanNormalFrame_single h x j, ContinuousLinearEquiv.symm_apply_apply]
    simp [E, eq_comm]
  exact congrArg (fun f : TangentSpace I x →ₗ[ℝ] ℝ => f v) he

private def readDerivative (δ : ℝ) (x : poleOpen p) (V : TangentSpace I x) :
    JetCoordinates →L[ℝ] TangentSpace I x :=
  ∑ i : FrameIndex, ((normalBasis h x).equivFun V i * (derivativeWeight e δ x)⁻¹) •
    (euclideanNormalFrame h x).toContinuousLinearMap.comp (PiLp.proj 2 (fun _ : Option FrameIndex => FrameModel) (some i))

omit [SigmaCompactSpace (poleOpen p)] in
private theorem readDerivative_eq (δ : ℝ) (x : poleOpen p) (V : TangentSpace I x)
    (u : JetCoordinates) : readDerivative g e δ x V u = recoveredJet g e δ x u V := by
  unfold recoveredJet
  change _ = ((normalBasis h x).constr ℝ
    (fun i => (derivativeWeight e δ x)⁻¹ • euclideanNormalFrame h x (u (some i)))) V
  rw [Module.Basis.constr_apply_fintype]
  simp only [readDerivative, sum_apply, smul_apply, ContinuousLinearMap.comp_apply,
    PiLp.proj_apply, ContinuousLinearEquiv.coe_coe, smul_smul]

private def derivativeTest (δ : ℝ) (X B : MarkedSmoothTangentField (I := I) (p := p)) (x : poleOpen p) :
    JetCoordinates →L[ℝ] ℝ :=
  ((h).inner x (B x)).comp (readDerivative g e δ x (X x))

omit [SigmaCompactSpace (poleOpen p)] in
private theorem derivativeTest_eq (δ : ℝ) (X B : MarkedSmoothTangentField (I := I) (p := p)) (x : poleOpen p)
    (u : JetCoordinates) :
    derivativeTest g e δ X B x u = (h).inner x (recoveredJet g e δ x u (X x)) (B x) := by
  change (h).inner x (B x) (readDerivative g e δ x (X x) u) = _
  rw [readDerivative_eq, (h).symm x]

private def derivativeBound (δ : ℝ) (X B : MarkedSmoothTangentField (I := I) (p := p)) (x : poleOpen p) :=
  (Fintype.card FrameIndex : ℝ) * (derivativeWeight e δ x)⁻¹ *
    (lengthAt g e x (X x) * lengthAt g e x (B x))

omit [SigmaCompactSpace (poleOpen p)] in
private theorem derivativeTest_bound (δ : ℝ) (X B : MarkedSmoothTangentField (I := I) (p := p)) (x : poleOpen p)
    (u : JetCoordinates) : ‖derivativeTest g e δ X B x u‖ ≤ derivativeBound g e δ X B x * ‖u‖ := by
  let R := (derivativeWeight e δ x)⁻¹
  let L := euclideanNormalFrame h x
  let q := (normalBasis h x).equivFun (X x)
  let F (i : FrameIndex) := (q i * R) * (h).inner x (B x) (L (u (some i)))
  have hR : 0 ≤ R := inv_nonneg.mpr (derivativeWeight_pos e δ x).le
  have he : derivativeTest g e δ X B x u = ∑ i, F i := by
    simp only [derivativeTest, readDerivative, ContinuousLinearMap.comp_apply,
      sum_apply, smul_apply, PiLp.proj_apply,
      ContinuousLinearEquiv.coe_coe, map_sum, map_smul, smul_eq_mul, F, R, L, q]
  rw [he]
  calc
    _ ≤ ∑ i, ‖F i‖ := norm_sum_le _ _
    _ ≤ ∑ _ : FrameIndex, R * (lengthAt g e x (X x) * lengthAt g e x (B x)) * ‖u‖ := by
      apply Finset.sum_le_sum
      intro i _
      have hq : |q i| ≤ lengthAt g e x (X x) := by
        rw [show q i = _ from coord_basis_repr g e x (X x) i, lengthAt_eq,
          ← Real.norm_eq_abs]
        exact PiLp.norm_apply_le _ _
      have hL : |(h).inner x (B x) (L (u (some i)))| ≤ lengthAt g e x (B x) * ‖u‖ := by
        calc
          _ ≤ lengthAt g e x (B x) * lengthAt g e x (L (u (some i))) :=
            SmoothRiemannianMetric.abs_metric_inner_le_sqrt_metric_quadratic h x _ _
          _ ≤ _ := by
            have hL' : lengthAt g e x (L (u (some i))) = ‖u (some i)‖ := by
              rw [lengthAt_eq]
              exact congrArg norm (L.symm_apply_apply _)
            rw [hL']
            exact mul_le_mul_of_nonneg_left (PiLp.norm_apply_le _ _) (Real.sqrt_nonneg _)
      change ‖q i * R * (h).inner x (B x) (L (u (some i)))‖ ≤ _
      rw [Real.norm_eq_abs, abs_mul, abs_mul, abs_of_nonneg hR]
      calc
        _ ≤ (lengthAt g e x (X x) * R) * (lengthAt g e x (B x) * ‖u‖) :=
          mul_le_mul (mul_le_mul_of_nonneg_right hq hR) hL (abs_nonneg _)
            (mul_nonneg (Real.sqrt_nonneg _) hR)
        _ = _ := by ring
    _ = _ := by simp [derivativeBound, R, mul_assoc]

private theorem derivative_pairing_limit (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ} {A : (x : poleOpen p) → TangentSpace I x}
    {J : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z A J) (a : ℕ → poleGaugeTests I (p := p))
    (ha : Tendsto (fun n => ι(δ) (a n)) atTop (𝓝 z))
    (hae : ∀ᵐ x ∂μ, Tendsto (fun n => smoothCoordinates g e δ (a n) x) atTop
      (𝓝 (coordinates g e δ x (A x) (J x))))
    (X B : MarkedSmoothTangentField (I := I) (p := p)) (hX : HasCompactSupport X) :
    Integrable (fun x => (h).inner x (J x (X x)) (B x)) μ ∧
    Tendsto (fun n => ∫ x, (h).inner x (markedSmoothCovariantJet g e (a n) x (X x)) (B x) ∂μ)
      atTop (𝓝 (∫ x, (h).inner x (J x (X x)) (B x) ∂μ)) := by
  have hW : MemLp (derivativeBound g e δ X B) 2 μ := by
    apply Continuous.memLp_of_hasCompactSupport
    · exact (continuous_const.mul ((derivativeWeight_continuous e δ).inv₀
        (fun x => (derivativeWeight_pos e δ x).ne'))).mul
          ((continuous_length g e X).mul (continuous_length g e B))
    · refine HasCompactSupport.of_support_subset_isCompact hX ?_
      intro x hx
      by_contra hnot
      have hz : X x = 0 := by
        by_contra hn
        exact hnot (subset_tsupport _ hn)
      exact hx (by simp [derivativeBound, lengthAt, hz])
  have ht := pairing_limit δ rep a ha hae (derivativeTest g e δ X B) hW
    (derivativeTest_bound g e δ X B) (fun b => by
      simp only [derivativeTest_eq, smoothCoordinates, recoveredJet_coordinates]
      exact (TangentBundle.continuous_g_inner_of_smooth_sections h
        (covariantAlong g e X (valueField g e b)) B).integrable_of_hasCompactSupport (by
          refine HasCompactSupport.of_support_subset_isCompact hX ?_
          intro x hx
          by_contra hnot
          have hz : X x = 0 := by
            by_contra hn
            exact hnot (subset_tsupport _ hn)
          exact hx (by simp [covariantAlong, hz])))
  simpa only [derivativeTest_eq, smoothCoordinates, recoveredJet_coordinates] using ht


variable [I.Boundaryless]

/-- The compact test that occurs in the negative transpose of differentiation
in direction `X` against `B` with physical volume. -/
def markedCovariantTransposeTest
    (X B : MarkedSmoothTangentField (I := I) (p := p)) :
    MarkedSmoothTangentField (I := I) (p := p) :=
  covariantAlong g e X B +
    smoothSmul (I := I) (divergenceG (I := I) h X) (divergence_g_contMDiff (I := I) h X) B

omit [SigmaCompactSpace (poleOpen p)] in
private theorem markedCovariantTransposeTest_compact
    (X B : MarkedSmoothTangentField (I := I) (p := p)) (hX : HasCompactSupport X) :
    HasCompactSupport (markedCovariantTransposeTest g e X B) := by
  have hdiv := hasCompactSupport_divergence_g (I := I) h hX
  refine HasCompactSupport.of_support_subset_isCompact (hX.union hdiv) ?_
  intro x hx
  by_contra hnot
  have hzero : X x = 0 := by
    by_contra hn
    exact hnot (Or.inl (subset_tsupport _ hn))
  have hzero' : divergenceG (I := I) h X x = 0 := by
    by_contra hn
    exact hnot (Or.inr (subset_tsupport _ hn))
  exact hx (by
    change cov B x (X x) + divergenceG (I := I) h X x • B x = 0
    rw [hzero, hzero', map_zero, zero_smul, add_zero])

private theorem smooth_covariant_green (a : poleGaugeTests I (p := p))
    (X B : MarkedSmoothTangentField (I := I) (p := p)) (hX : HasCompactSupport X) :
    ∫ x, (h).inner x (markedSmoothCovariantJet g e a x (X x)) (B x) ∂μ =
      -(∫ x, (h).inner x (markedSmoothPotentialValue g e a x) (markedCovariantTransposeTest g e X B x) ∂μ) := by
  let A := valueField g e a
  let F x := (h).inner x (A x) (B x)
  let P x := (h).inner x (markedSmoothCovariantJet g e a x (X x)) (B x)
  let Q x := (h).inner x (A x) ((covariantAlong g e X B) x)
  let R x := F x * divergenceG (I := I) h X x
  have hF := DifferentialGeometry.Geometry.Metric.contMDiff_metric_inner h A B
  have hDQ (x : poleOpen p) : tangentSectionAction (I := I) X F x = P x + Q x := by
    have hA := (A.contMDiff x).mdifferentiableAt (by simp)
    have hB := (B.contMDiff x).mdifferentiableAt (by simp)
    exact (leviCivitaConnectionOfMetric_isMetricCompatible (I := I) h).apply hA hB (X x)
  have hdiv := integral_tangentSectionAction_eq_neg_integral_smul_divergence (I := I) h hF X hX
  have hP : Integrable P μ :=
    (TangentBundle.continuous_g_inner_of_smooth_sections h
      (covariantAlong g e X A) B).integrable_of_hasCompactSupport (by
        refine HasCompactSupport.of_support_subset_isCompact hX ?_
        intro x hx
        by_contra hnot
        have hz : X x = 0 := by
          by_contra hn
          exact hnot (subset_tsupport _ hn)
        exact hx (by simp [covariantAlong, hz]))
  have hQ : Integrable Q μ :=
    (TangentBundle.continuous_g_inner_of_smooth_sections h A
      (covariantAlong g e X B)).integrable_of_hasCompactSupport (by
        refine HasCompactSupport.of_support_subset_isCompact hX ?_
        intro x hx
        by_contra hnot
        have hz : X x = 0 := by
          by_contra hn
          exact hnot (subset_tsupport _ hn)
        exact hx (by simp [covariantAlong, hz]))
  have hR : Integrable R μ :=
    (hF.continuous.mul (divergence_g_contMDiff (I := I) h X).continuous).integrable_of_hasCompactSupport
      (hasCompactSupport_divergence_g (I := I) h hX).mul_left
  have hsum : (∫ x, P x ∂μ) + (∫ x, Q x ∂μ) = -(∫ x, R x ∂μ) := by
    rw [← integral_add hP hQ]
    change _ = -(∫ x, R x ∂μ) at hdiv
    rw [← hdiv]
    exact integral_congr_ae (Eventually.of_forall fun x => (hDQ x).symm)
  have hE : ∫ x, (h).inner x (markedSmoothPotentialValue g e a x) (markedCovariantTransposeTest g e X B x) ∂μ =
      (∫ x, Q x ∂μ) + (∫ x, R x ∂μ) := by
    rw [← integral_add hQ hR]
    apply integral_congr_ae
    exact Eventually.of_forall fun x => by
      change (h).inner x (A x) (covariantAlong g e X B x +
        divergenceG (I := I) h X x • B x) = Q x + R x
      rw [map_add, map_smul, smul_eq_mul]
      simp only [Q, R, F, mul_comm]
  change (∫ x, P x ∂μ) = _
  rw [hE]
  linarith

variable {g e}

/-- The completed tensor is the weak Levi-Civita derivative of its represented
value. A compactly supported smooth direction localizes the test. Both integrands
are integrable for the original physical Riemannian volume. -/
theorem RepresentsMarkedCovariantJet.integral_covariantAlong_eq_neg (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ} {A : (x : poleOpen p) → TangentSpace I x}
    {J : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z A J)
    (X B : MarkedSmoothTangentField (I := I) (p := p)) (hX : HasCompactSupport X) :
    Integrable (fun x => (h).inner x (J x (X x)) (B x)) μ ∧
    Integrable (fun x => (h).inner x (A x) (markedCovariantTransposeTest g e X B x)) μ ∧
    ∫ x, (h).inner x (J x (X x)) (B x) ∂μ =
      -(∫ x, (h).inner x (A x) (markedCovariantTransposeTest g e X B x) ∂μ) := by
  obtain ⟨a, ha, hae⟩ := rep.1
  obtain ⟨hleft, htleft⟩ := derivative_pairing_limit g e δ rep a ha hae X B hX
  obtain ⟨hright, htright⟩ := value_pairing_limit g e δ rep a ha hae
    (markedCovariantTransposeTest g e X B) (markedCovariantTransposeTest_compact g e X B hX)
  exact ⟨hleft, hright, tendsto_nhds_unique htleft
    (htright.neg.congr fun n => (smooth_covariant_green g e (a n) X B hX).symm)⟩


section
omit [I.Boundaryless]

omit [SigmaCompactSpace (poleOpen p)] in
/-- The square of the original distance is the sum of the physical value
and Hilbert–Schmidt derivative energies against the original volume density. -/
theorem markedJetDistance_sq (δ : ℝ) (x : poleOpen p)
    (A B : TangentSpace I x) (J K : TangentSpace I x →L[ℝ] TangentSpace I x) :
    markedJetDistance g e δ x A B J K ^ 2 =
      e.radius x ^ (-2 * δ - 4) * (h).inner x (A - B) (A - B) +
        e.radius x ^ (-2 * δ - 2) *
          ∑ i : FrameIndex,
            (h).inner x ((J - K) (normalBasis h x i)) ((J - K) (normalBasis h x i)) := by
  have hC : coordinates g e δ x A J - coordinates g e δ x B K =
      coordinates g e δ x (A - B) (J - K) := by
    apply PiLp.ext
    intro i
    cases i <;> simp [coordinates, smul_sub]
  have hv : valueWeight e δ x ^ 2 = e.radius x ^ (-2 * δ - 4) := by
    rw [valueWeight, pow_two, ← Real.rpow_add (e.positive x)]
    congr 1
    ring
  have hj : derivativeWeight e δ x ^ 2 = e.radius x ^ (-2 * δ - 2) := by
    rw [derivativeWeight, pow_two, ← Real.rpow_add (e.positive x)]
    congr 1
    ring
  rw [markedJetDistance, dist_eq_norm, hC, norm_coordinates_sq, hv, hj]

/-- A single approximating sequence converges in the tested pointwise slots
almost everywhere as well as in the original Sobolev completion. -/
theorem RepresentsMarkedCovariantJet.exists_pointwise (δ : ℝ)
    {z : PoleGaugeSobolevCompletion I e g δ} {A : (x : poleOpen p) → TangentSpace I x}
    {J : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (rep : RepresentsMarkedCovariantJet g e δ z A J) :
    ∃ a : ℕ → poleGaugeTests I (p := p), Tendsto (fun n => ι(δ) (a n)) atTop (𝓝 z) ∧
      ∀ᵐ x ∂μ, Tendsto (fun n => markedSmoothPotentialValue g e (a n) x) atTop (𝓝 (A x)) ∧
        ∀ V : TangentSpace I x,
          Tendsto (fun n => markedSmoothCovariantJet g e (a n) x V) atTop (𝓝 (J x V)) := by
  obtain ⟨a, ha, hae⟩ := rep.1
  refine ⟨a, ha, hae.mono fun x hx => ?_⟩
  constructor
  · have ht := (readValue g e δ x).continuous.continuousAt.tendsto.comp hx
    change Tendsto (fun n => recoveredValue g e δ x
      (coordinates g e δ x (markedSmoothPotentialValue g e (a n) x)
        (markedSmoothCovariantJet g e (a n) x))) atTop
        (𝓝 (recoveredValue g e δ x (coordinates g e δ x (A x) (J x)))) at ht
    simpa only [recoveredValue_coordinates] using ht
  · intro V
    have ht := (readDerivative g e δ x V).continuous.continuousAt.tendsto.comp hx
    simpa only [Function.comp_def, readDerivative_eq, recoveredJet_coordinates] using ht

/-- A bounded change of weight that fixes each original test preserves the
same physical value and full weak jet, including their almost-everywhere markings. -/
theorem RepresentsMarkedCovariantJet.changeWeight {a b : ℝ}
    (T : PoleGaugeSobolevCompletion I e g a →L[ℝ] PoleGaugeSobolevCompletion I e g b)
    (ht : ∀ u : poleGaugeTests I (p := p), T (ι(a) u) = ι(b) u)
    {z : PoleGaugeSobolevCompletion I e g a} {V : (x : poleOpen p) → TangentSpace I x}
    {J : (x : poleOpen p) → TangentSpace I x →L[ℝ] TangentSpace I x}
    (old : RepresentsMarkedCovariantJet g e a z V J) :
    RepresentsMarkedCovariantJet g e b (T z) V J := by
  obtain ⟨u, hu, hupt⟩ := old.1
  have hut : Tendsto (fun n => ι(b) (u n)) atTop (𝓝 (T z)) := by
    simpa only [Function.comp_def, ht] using (T.continuous.tendsto z).comp hu
  obtain ⟨V', J', rep⟩ := exists_representsMarkedCovariantJet g e b (T z)
  have chooseIndex (n : ℕ) : ∃ k : ℕ, n ≤ k ∧ ‖ι(b) (u k) - T z‖ ≤ (1/2 : ℝ)^n := by
    have hn := (tendsto_iff_norm_sub_tendsto_zero.mp hut).eventually_lt_const
      (show (0 : ℝ) < (1/2 : ℝ)^n by positivity)
    exact ((eventually_ge_atTop n).and hn).exists.imp fun k hk => ⟨hk.1, hk.2.le⟩
  choose k hnk hk using chooseIndex
  have klim : Tendsto k atTop atTop := tendsto_atTop_mono hnk tendsto_id
  have rescale (x : poleOpen p) (v : TangentSpace I x) (j : TangentSpace I x →L[ℝ] TangentSpace I x) :
      coordinates g e b x v j = e.radius x ^ (a-b) • coordinates g e a x v j := by
    apply PiLp.ext
    intro i
    cases i <;> simp only [coordinates, PiLp.toLp_apply, PiLp.smul_apply,
      valueWeight, derivativeWeight, smul_smul, ← Real.rpow_add (e.positive x)] <;>
      congr 2 <;> ring
  have heq : ∀ᵐ x ∂μ, V x = V' x ∧ J x = J' x := by
    filter_upwards [hupt, ae_error_tendsto b rep (fun n => u (k n)) hk] with x h₁ h₂
    apply coordinates_injective g e b x
    have h₃ := ((h₁.comp klim).const_smul (e.radius x ^ (a-b)))
    simp only [Function.comp_def] at h₃
    simp_rw [← rescale] at h₃
    exact tendsto_nhds_unique h₃ (tendsto_iff_dist_tendsto_zero.mpr h₂)
  obtain ⟨v, hv, hvpt⟩ := rep.1
  refine ⟨⟨v, hv, ?_⟩, fun u => ?_⟩
  · filter_upwards [heq,hvpt] with x hx hlim
    rwa [hx.1, hx.2]
  · have he : (fun x => markedJetDistance g e b x (markedSmoothPotentialValue g e u x)
        (V x) (markedSmoothCovariantJet g e u x) (J x)) =ᵐ[μ]
        (fun x => markedJetDistance g e b x (markedSmoothPotentialValue g e u x)
        (V' x) (markedSmoothCovariantJet g e u x) (J' x)) :=
      heq.mono fun x hx => by dsimp only; rw [hx.1, hx.2]
    exact ⟨(memLp_congr_ae he).2 (rep.2 u).1,
      (integral_congr_ae (he.mono fun _ hx => congrArg (·^2) hx)).trans (rep.2 u).2⟩

end

end SmoothPoincare.MasterTwo
