import SmoothPoincare.MasterTwo.WeightedMarkedOverlap
import SmoothPoincare.MasterTwo.WeightedPhysicalCylinder

/-! # Physical cylinder integration on the selected marked atlas

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input checkout `4e46d2c`. Actual serving model and effort are unavailable. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Integral.Measure Filter MeasureTheory Metric Set
open scoped ContDiff ENNReal Manifold Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M} [T2Space M]
  [I.Boundaryless] [T2Space (TangentBundle I M)] [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C} {g : SmoothRiemannianMetric I M}

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

/-- The physical cylinder substitution uses the selected inverse chart on both
sides and holds on every exterior beyond a single threshold. -/
theorem MarkedCartesianAtlas.physicalCylinderIntegral (A : MarkedCartesianAtlas C e g)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    ∃ R ≥ A.R, ∀ L ≥ R, ∀ (γ : ℝ) (f : poleOpen p → ℝ≥0∞), Measurable f →
      (∫⁻ q in A.param '' {x | L < ‖x‖},
        ENNReal.ofReal ((e.radius q ^ 4)⁻¹) * ENNReal.ofReal (e.radius q ^ γ) * f q
        ∂riemannianVolumeMeasure I _ (poleEndMetric I g p e.logFactor e.smooth_logFactor)) =
      ∫⁻ θ : sphere (0 : PoleModel) 1, ∫⁻ z in Ioi (Real.log L),
        let x := Real.exp z • (θ : PoleModel)
        ENNReal.ofReal (Real.exp (γ*z)) * ENNReal.ofReal (cartesianVolumeRatio (invertedCartesianGram g C x)) *
          f (A.param x) ∂volume ∂(volume : Measure PoleModel).toSphere := by
  obtain ⟨r, η, hr, hη, hInt⟩ := e.physicalCylinderIntegral C g F hn ho
  refine ⟨max A.R r, le_max_left .., ?_⟩
  intro L hL γ f hf
  have hLr : r ≤ L := (le_max_right ..).trans hL
  have hLA : A.R ≤ L := (le_max_left ..).trans hL
  have hLpos : 0 < L := hr.trans_le hLr
  let U := {x : PoleModel | L < ‖x‖}
  let W := A.param '' U
  have hW : MeasurableSet W :=
    (image_opens_isOpen A.param
      (U := ⟨U, isOpen_lt continuous_const continuous_norm⟩)
      (fun x hx => A.source_mem x (hLA.trans_lt hx))).measurableSet
  have hAη (x : PoleModel) (hx : L < ‖x‖) : A.param x = η x :=
    Subtype.ext ((A.marked x (hLA.trans_lt hx)).trans (hη x (hLr.trans_lt hx)).1.symm)
  have hsub : W ⊆ η '' {x | r < ‖x‖} := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x, hLr.trans_lt hx, (hAη x hx).symm⟩
  have hmem (x : PoleModel) (hx : r < ‖x‖) : η x ∈ W ↔ L < ‖x‖ := by
    constructor
    · rintro ⟨y, hy, he⟩
      have heq : ‖y‖ = ‖x‖ :=
        (A.radius_eq y (hLA.trans_lt hy)).symm.trans ((congrArg e.radius he).trans (hη x hx).2)
      rwa [← heq]
    · intro hx'
      exact ⟨x, hx', hAη x hx'⟩
  have h := hInt γ (W.indicator f) (hf.indicator hW)
  rw [show (fun q => ENNReal.ofReal ((e.radius q ^ 4)⁻¹) * ENNReal.ofReal (e.radius q ^ γ) *
        W.indicator f q) =
      W.indicator (fun q => ENNReal.ofReal ((e.radius q ^ 4)⁻¹) * ENNReal.ofReal (e.radius q ^ γ) * f q) by
    funext q
    by_cases hq : q ∈ W <;> simp [hq]] at h
  rw [lintegral_indicator hW, Measure.restrict_restrict_of_subset hsub] at h
  rw [h]
  apply lintegral_congr
  intro θ
  rw [← lintegral_indicator measurableSet_Ioi, ← lintegral_indicator measurableSet_Ioi]
  apply lintegral_congr
  intro z
  let x : PoleModel := Real.exp z • (θ : PoleModel)
  have hx : ‖x‖ = Real.exp z := by
    simp [x, norm_smul, norm_eq_of_mem_sphere θ, abs_of_pos (Real.exp_pos _)]
  have hrx : Real.log r < z ↔ r < ‖x‖ := by rw [hx, Real.log_lt_iff_lt_exp hr]
  have hLx : Real.log L < z ↔ L < ‖x‖ := by rw [hx, Real.log_lt_iff_lt_exp hLpos]
  by_cases hzr : Real.log r < z
  · rw [indicator_of_mem (show z ∈ Ioi (Real.log r) from hzr)]
    by_cases hzL : Real.log L < z
    · rw [indicator_of_mem (show z ∈ Ioi (Real.log L) from hzL)]
      change _ * W.indicator f (η x) = _ * f (A.param x)
      rw [indicator_of_mem ((hmem x (hrx.mp hzr)).mpr (hLx.mp hzL)), hAη x (hLx.mp hzL)]
    · rw [indicator_of_notMem (show z ∉ Ioi (Real.log L) from hzL)]
      change _ * W.indicator f (η x) = 0
      rw [indicator_of_notMem (mt (hmem x (hrx.mp hzr)).mp (mt hLx.mpr hzL)), mul_zero]
  · have hzL : ¬ Real.log L < z := fun hz => hzr (hrx.mpr (hLr.trans_lt (hLx.mp hz)))
    rw [indicator_of_notMem (show z ∉ Ioi (Real.log r) from hzr),
      indicator_of_notMem (show z ∉ Ioi (Real.log L) from hzL)]

/-- The reciprocal physical density in the end pairing removes the determinant
from the product-cylinder energy, for every nonnegative measurable profile. -/
theorem MarkedCartesianAtlas.physicalCylinderIntegral_invDensity
    (A : MarkedCartesianAtlas C e g)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    ∃ R ≥ A.R, ∀ L ≥ R, ∀ (γ : ℝ) (f : poleOpen p → ℝ≥0∞), Measurable f →
      (∫⁻ q in A.param '' {x | L < ‖x‖},
        ENNReal.ofReal ((e.radius q ^ 4)⁻¹) * ENNReal.ofReal (e.radius q ^ γ) *
          ((ENNReal.ofReal (cartesianVolumeRatio (invertedCartesianGram g C (A.param.symm q))))⁻¹ *
            f q)
        ∂riemannianVolumeMeasure I _ (poleEndMetric I g p e.logFactor e.smooth_logFactor)) =
      ∫⁻ θ : sphere (0 : PoleModel) 1, ∫⁻ z in Ioi (Real.log L),
        let x := Real.exp z • (θ : PoleModel)
        ENNReal.ofReal (Real.exp (γ*z)) * f (A.param x)
        ∂volume ∂(volume : Measure PoleModel).toSphere := by
  classical
  obtain ⟨r, hr, hInt⟩ := A.physicalCylinderIntegral F hn ho
  obtain ⟨_, _, hjet⟩ := invertedCartesianGram_bounds g C F hn ho
  obtain ⟨_, _, hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  obtain ⟨R₀, hreg⟩ := eventually_atTop.mp (eventually_comap.mp (hjet.and hρ))
  refine ⟨max r R₀, hr.trans (le_max_left ..), ?_⟩
  intro L hL γ f hf
  have hLr : r ≤ L := (le_max_left ..).trans hL
  have hL₀ : R₀ ≤ L := (le_max_right ..).trans hL
  have hLA := hr.trans hLr
  let U : Set PoleModel := {x | L < ‖x‖}
  let W : Set (poleOpen p) := A.param '' U
  have hsrc : U ⊆ A.param.source := fun x hx => A.source_mem x (hLA.trans_lt hx)
  have hleft (x : PoleModel) (hx : x ∈ U) :
      A.param.symm.toPartialEquiv (A.param x) = x := A.param.left_inv (hsrc hx)
  have hWt : W ⊆ A.param.target := image_subset_iff.mpr (fun _ hx => A.param.map_source (hsrc hx))
  have hWinv : MapsTo A.param.symm W U := by
    rintro _ ⟨x, hx, rfl⟩
    rwa [hleft x hx]
  have hW : MeasurableSet W :=
    (image_opens_isOpen A.param (U := ⟨U, isOpen_lt continuous_const continuous_norm⟩) hsrc).measurableSet
  let ρ := fun x => ENNReal.ofReal (cartesianVolumeRatio (invertedCartesianGram g C x))
  have hρc : ContinuousOn ρ U := by
    intro x hx
    have hG := ((hreg ‖x‖ (hL₀.trans hx.le) x rfl).1).2.2.continuousAt
    apply ContinuousAt.continuousWithinAt
    apply ENNReal.continuous_ofReal.continuousAt.comp
    apply Real.continuous_sqrt.continuousAt.comp
    exact (continuous_id.matrix_det.continuousAt.comp (continuousAt_pi.mpr fun i =>
      continuousAt_pi.mpr fun j => continuousAt_pi.mp (continuousAt_pi.mp hG i) j))
  have hρ₀ (x : PoleModel) (hx : x ∈ U) : ρ x ≠ 0 := by
    apply (ENNReal.ofReal_pos.mpr _).ne'
    exact (by norm_num : (0 : ℝ) < 1/2).trans_le (hreg ‖x‖ (hL₀.trans hx.le) x rfl).2.1
  let ρq := W.piecewise (fun q => ρ (A.param.symm q)) (fun _ => 1)
  have hρq : Measurable ρq :=
    ((hρc.comp (A.param.symm.contMDiffOn.continuousOn.mono hWt) hWinv).measurable_piecewise
      continuousOn_const hW)
  let k := fun q => (ρq q)⁻¹ * f q
  have hk : Measurable k := hρq.inv.mul hf
  calc
    _ = ∫⁻ q in W, ENNReal.ofReal ((e.radius q ^ 4)⁻¹) * ENNReal.ofReal (e.radius q ^ γ) * k q
          ∂riemannianVolumeMeasure I _ (poleEndMetric I g p e.logFactor e.smooth_logFactor) := by
      apply setLIntegral_congr_fun hW
      intro q hq
      simp only [k, ρq, piecewise_eq_of_mem _ _ _ hq]
      rfl
    _ = _ := by
      rw [hInt L hLr γ k hk]
      apply lintegral_congr
      intro θ
      apply setLIntegral_congr_fun measurableSet_Ioi
      intro z hz
      let x : PoleModel := Real.exp z • (θ : PoleModel)
      have hxnorm : ‖x‖ = Real.exp z := by
        simp [x, norm_smul, norm_eq_of_mem_sphere θ, abs_of_pos (Real.exp_pos _)]
      have hx : x ∈ U := by
        change L < ‖x‖
        rw [hxnorm, ← Real.log_lt_iff_lt_exp (A.positive.trans_le hLA)]
        exact hz
      have hw : A.param x ∈ W := mem_image_of_mem _ hx
      have hv : ρq (A.param x) = ρ x := by
        simp only [ρq, piecewise_eq_of_mem _ _ _ hw]
        rw [hleft x hx]
      change ENNReal.ofReal (Real.exp (γ*z)) * ρ x * ((ρq (A.param x))⁻¹ * f (A.param x)) =
        ENNReal.ofReal (Real.exp (γ*z)) * f (A.param x)
      rw [hv]
      calc
        _ = ENNReal.ofReal (Real.exp (γ*z)) * ((ρ x * (ρ x)⁻¹) * f (A.param x)) := by ac_rfl
        _ = _ := by rw [ENNReal.mul_inv_cancel (hρ₀ x hx) ENNReal.ofReal_ne_top, one_mul]

/-- In product cylinder measure, the squared target weight at `δ - 1`
equals the weight at `δ` with the squared radius in the energy. -/
theorem markedCylinderTargetWeight_shift (δ z : ℝ) (E : ℝ≥0∞) :
    ENNReal.ofReal (Real.exp (-(2 * (δ - 1)) * z)) * E =
      ENNReal.ofReal (Real.exp (-(2 * δ) * z)) * (ENNReal.ofReal (Real.exp (2 * z)) * E) := by
  rw [← mul_assoc, ← ENNReal.ofReal_mul (Real.exp_nonneg _), ← Real.exp_add]
  congr 3
  ring

/-- A single geometric radius realizes the exterior integral of every continuous
global test pairing in polar measure. It is fixed before choosing the pairing. -/
theorem MarkedCartesianAtlas.exists_exteriorPairingIntegral
    {V : Type*} [AddCommGroup V] [Module ℝ V]
    (A : MarkedCartesianAtlas C e g)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    ∃ R ≥ A.R, ∀ L ≥ R, ∀ (P : IntegratedTestPairing (poleOpen p) V) (δ : ℝ) (a : IntegratedTestSpace P (poleGaugeVolume I e g))
      (J : PoleModel → ℝ),
      (∀ x, L < ‖x‖ → 0 ≤ J x) →
      (∀ x, L < ‖x‖ → P.pairing (A.param x) a a =
        ‖x‖ ^ (-4 : ℝ) * (‖x‖ ^ (-δ)) ^ 2 /
          cartesianVolumeRatio (invertedCartesianGram g C x) * J x) →
      (∫⁻ q in A.param '' {x | L < ‖x‖}, ENNReal.ofReal (P.pairing q a a) ∂poleGaugeVolume I e g) =
        ∫⁻ θ : sphere (0 : PoleModel) 1, ∫⁻ z in Ioi (Real.log L),
          let x := Real.exp z • (θ : PoleModel)
          ENNReal.ofReal (Real.exp (-(2*δ)*z)) * ENNReal.ofReal (J x)
          ∂volume ∂(volume : Measure PoleModel).toSphere := by
  obtain ⟨r, hr, hInt⟩ := A.physicalCylinderIntegral F hn ho
  obtain ⟨_, _, hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  obtain ⟨R₀, hreg⟩ := eventually_atTop.mp (eventually_comap.mp hρ)
  refine ⟨max r R₀, hr.trans (le_max_left ..), ?_⟩
  intro L hL P δ a J hJ hPa
  have hLr : r ≤ L := (le_max_left ..).trans hL
  have hL₀ : R₀ ≤ L := (le_max_right ..).trans hL
  have hLA := hr.trans hLr
  let U : Set PoleModel := {x | L < ‖x‖}
  let W : Set (poleOpen p) := A.param '' U
  have hW : MeasurableSet W :=
    (image_opens_isOpen A.param
      (U := ⟨U, isOpen_lt continuous_const continuous_norm⟩)
      (fun x hx => A.source_mem x (hLA.trans_lt hx))).measurableSet
  let Q : poleOpen p → ℝ := fun q => P.pairing q a a
  let μ := poleGaugeVolume I e g
  have hQc : Continuous Q := P.continuous a a
  let f := fun q => ENNReal.ofReal (e.radius q ^ 4 * Q q)
  have hf : Measurable f := ENNReal.continuous_ofReal.measurable.comp
    ((e.smooth.continuous.pow 4).mul hQc).measurable
  calc
    _ = ∫⁻ q in W, ENNReal.ofReal ((e.radius q ^ 4)⁻¹) * ENNReal.ofReal (e.radius q ^ (0 : ℝ)) *
          f q ∂μ := by
      apply setLIntegral_congr_fun hW
      intro q _
      change ENNReal.ofReal (Q q) =
        ENNReal.ofReal ((e.radius q ^ 4)⁻¹) * ENNReal.ofReal (e.radius q ^ (0 : ℝ)) *
          ENNReal.ofReal (e.radius q ^ 4 * Q q)
      rw [Real.rpow_zero, ENNReal.ofReal_one, mul_one,
        ← ENNReal.ofReal_mul (by positivity), ← mul_assoc,
        inv_mul_cancel₀ (pow_ne_zero _ (e.positive q).ne'), one_mul]
    _ = _ := by
      change (∫⁻ q in W, ENNReal.ofReal ((e.radius q ^ 4)⁻¹) * ENNReal.ofReal (e.radius q ^ (0 : ℝ)) *
        f q ∂riemannianVolumeMeasure I _ (poleEndMetric I g p e.logFactor e.smooth_logFactor)) = _
      rw [hInt L hLr 0 f hf]
      apply lintegral_congr
      intro θ
      apply setLIntegral_congr_fun measurableSet_Ioi
      intro z hz
      let x : PoleModel := Real.exp z • (θ : PoleModel)
      let ρ := cartesianVolumeRatio (invertedCartesianGram g C x)
      have hxnorm : ‖x‖ = Real.exp z := by
        simp [x, norm_smul, norm_eq_of_mem_sphere θ, abs_of_pos (Real.exp_pos _)]
      have hx : L < ‖x‖ := by
        rw [hxnorm, ← Real.log_lt_iff_lt_exp (A.positive.trans_le hLA)]
        exact hz
      have hx₀ : 0 < ‖x‖ := (A.positive.trans_le hLA).trans hx
      have hρ₀ : 0 < ρ :=
        (by norm_num : (0 : ℝ) < 1/2).trans_le (hreg ‖x‖ (hL₀.trans hx.le) x rfl).1
      have hpow : ‖x‖ ^ (-4 : ℝ) = (‖x‖ ^ (4 : ℕ))⁻¹ := by
        rw [Real.rpow_neg hx₀.le]
        congr 1
        exact Real.rpow_natCast ‖x‖ 4
      have hweight : (‖x‖ ^ (-δ)) ^ 2 = Real.exp (-(2 * δ) * z) := by
        rw [hxnorm, Real.rpow_def_of_pos (Real.exp_pos _), Real.log_exp, pow_two, ← Real.exp_add]
        congr 1
        ring
      change ENNReal.ofReal (Real.exp (0*z)) * ENNReal.ofReal ρ *
        ENNReal.ofReal (e.radius (A.param x) ^ 4 * Q (A.param x)) =
          ENNReal.ofReal (Real.exp (-(2*δ)*z)) * ENNReal.ofReal (J x)
      simp only [zero_mul, Real.exp_zero, ENNReal.ofReal_one, one_mul]
      rw [← ENNReal.ofReal_mul hρ₀.le, ← ENNReal.ofReal_mul (Real.exp_nonneg _),
        A.radius_eq x (hLA.trans_lt hx)]
      congr 1
      change ρ * (‖x‖ ^ 4 * P.pairing (A.param x) a a) = _
      rw [hPa x hx, hpow, hweight]
      field_simp [ρ, hρ₀.ne', hx₀.ne']
      rfl

/-- Beyond the end comparison radius, the integrated norm of a test is the
physical core energy plus its Jacobian-free product-cylinder energy. The
Cartesian diagonal is determined by the physical pairing on that tail. -/
theorem MarkedCartesianAtlas.integratedTestNormSq_cylinder
    {V : Type*} [AddCommGroup V] [Module ℝ V]
    (A : MarkedCartesianAtlas C e g)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (P : IntegratedTestPairing (poleOpen p) V) :
    ∃ R ≥ A.R, ∀ L ≥ R, ∀ (δ : ℝ) (a : IntegratedTestSpace P (poleGaugeVolume I e g))
      (J : PoleModel → ℝ),
      (∀ x, L < ‖x‖ → 0 ≤ J x) →
      (∀ x, L < ‖x‖ → P.pairing (A.param x) a a =
        ‖x‖ ^ (-4 : ℝ) * (‖x‖ ^ (-δ)) ^ 2 /
          cartesianVolumeRatio (invertedCartesianGram g C x) * J x) →
      ENNReal.ofReal (‖integratedTestInclusion P (poleGaugeVolume I e g) a‖ ^ 2) =
        (∫⁻ q in (A.param '' {x | L < ‖x‖})ᶜ, ENNReal.ofReal (P.pairing q a a)
          ∂poleGaugeVolume I e g) +
        ∫⁻ θ : sphere (0 : PoleModel) 1, ∫⁻ z in Ioi (Real.log L),
          let x := Real.exp z • (θ : PoleModel)
          ENNReal.ofReal (Real.exp (-(2*δ)*z)) * ENNReal.ofReal (J x)
          ∂volume ∂(volume : Measure PoleModel).toSphere := by
  obtain ⟨R,hR,h⟩ := A.exists_exteriorPairingIntegral (V := V) F hn ho
  refine ⟨R,hR,fun L hL δ a J hJ hPa => ?_⟩
  rw [← h L hL P δ a J hJ hPa, norm_sq_integratedTestInclusion]
  let W := A.param '' {x | L < ‖x‖}
  have hW : MeasurableSet W := (image_opens_isOpen A.param
    (U := ⟨{x | L < ‖x‖}, isOpen_lt continuous_const continuous_norm⟩)
    (fun x hx => A.source_mem x ((hR.trans hL).trans_lt hx))).measurableSet
  let Q := fun q => P.pairing q a a
  have hQi : Integrable Q (poleGaugeVolume I e g) :=
    (P.continuous a a).integrable_of_hasCompactSupport (P.compact a a)
  rw [ofReal_integral_eq_lintegral_ofReal hQi (Eventually.of_forall fun q => P.nonneg q a)]
  exact (lintegral_add_compl (μ := poleGaugeVolume I e g) (fun q => ENNReal.ofReal (Q q)) hW.compl).symm.trans
    (congrArg₂ (· + ·) rfl (by rw [compl_compl]))

end SmoothPoincare.MasterTwo
