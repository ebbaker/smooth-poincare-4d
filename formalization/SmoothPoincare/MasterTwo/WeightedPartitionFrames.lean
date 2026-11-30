import SmoothPoincare.MasterTwo.WeightedPartitionTarget
import SmoothPoincare.MasterTwo.WeightedPartitionCover
import SmoothPoincare.MasterTwo.WeightedMarkedCylinderIntegral
import SmoothPoincare.MasterTwo.WeightedSmoothNegativeFrame
import DifferentialGeometry.Analysis.Integration.Measure.ChartIntegral

/-! # Order-zero coordinates on the finite marked atlas

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Frozen input `5d8c849`; actual serving settings unavailable. The target uses
the original orientation and the physical negative two-form component. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Analysis DifferentialGeometry.Integral.Measure
  DifferentialGeometry.Tensor.Coordinates Filter Manifold MeasureTheory Set
open scoped ContDiff ENNReal Manifold Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale}

local notation "X" => poleOpen p
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "Three" => (Fin 3 → ℝ)
local notation "Six" => (Fin 6 → ℝ)
local notation "Tests(" d ")" => poleGaugeTargetTests I d
local notation "Physical(" d "," e "," δ ")" => poleGaugeTargetPairing I d e δ

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
private local instance : MeasurableSpace X := borel _
private local instance : BorelSpace X := ⟨rfl⟩

private def targetValue (d : RiemannianHodgeContract I g ν p s) (q : X) :
    Tests(d) →ₗ[ℝ] ℝ × PoleTwoForm where
  toFun u := (u.val.1 q, u.val.2 q)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- The scalar and three coefficients of a physical test in the signed marked frame.
At target index `δ+1` these are the coefficients of the test for the operator `rD`. -/
def markedPartitionTargetRead (d : RiemannianHodgeContract I g ν p s)
    (A : MarkedCartesianAtlas C e g) (x : PoleModel) : Tests(d) →ₗ[ℝ] ℝ × Three :=
  (LinearMap.fst ℝ ℝ PoleTwoForm).prod
    ((cartesianNegativeFrameRead (invertedCartesianGram g C x)).comp
      (flatCoordinateFormEquiv.toLinearMap.comp
        (ContinuousAlternatingMap.compContinuousLinearMapCLM
          (mfderiv 𝓘₄ I A.param x)).toLinearMap) |>.comp (LinearMap.snd ℝ ℝ PoleTwoForm)) |>.comp
      (targetValue d (A.param x))

omit [I.Boundaryless] in
theorem markedPartitionTargetRead_apply (d : RiemannianHodgeContract I g ν p s)
    (A : MarkedCartesianAtlas C e g) (x : PoleModel) (u : Tests(d)) :
    markedPartitionTargetRead d A x u =
      (u.val.1 (A.param x), cartesianNegativeFrameRead (invertedCartesianGram g C x)
        (A.twoFormCoordinates x (u.val.2 (A.param x)))) := rfl

private def targetCoefficientDot : (ℝ × Three) →ₗ[ℝ] (ℝ × Three) →ₗ[ℝ] ℝ :=
  (LinearMap.mul ℝ ℝ).compl₁₂ (LinearMap.fst ℝ ℝ Three) (LinearMap.fst ℝ ℝ Three) +
    ∑ i : Fin 3, (LinearMap.mul ℝ ℝ).compl₁₂
      ((LinearMap.proj i).comp (LinearMap.snd ℝ ℝ Three))
      ((LinearMap.proj i).comp (LinearMap.snd ℝ ℝ Three))

private theorem targetCoefficientDot_apply (a b : ℝ × Three) :
    targetCoefficientDot a b = a.1 * b.1 + ∑ i, a.2 i * b.2 i := by
  simp only [targetCoefficientDot, LinearMap.add_apply, LinearMap.compl₁₂_apply,
    LinearMap.fst_apply, LinearMap.sum_apply, LinearMap.comp_apply, LinearMap.snd_apply,
    LinearMap.proj_apply, LinearMap.mul_apply']

/-- Product-cylinder pairing written against the physical measure, before
multiplication by the square of the actual partition cutoff. -/
def markedPartitionTargetEndPairing (d : RiemannianHodgeContract I g ν p s)
    (A : MarkedCartesianAtlas C e g) (δ : ℝ) (x : PoleModel) :
    Tests(d) →ₗ[ℝ] Tests(d) →ₗ[ℝ] ℝ :=
  (‖x‖ ^ (-4 : ℝ) * (‖x‖ ^ (-(δ - 1))) ^ 2 /
    cartesianVolumeRatio (invertedCartesianGram g C x)) •
      targetCoefficientDot.compl₁₂ (markedPartitionTargetRead d A x) (markedPartitionTargetRead d A x)

omit [I.Boundaryless] in
theorem markedPartitionTargetEndPairing_apply (d : RiemannianHodgeContract I g ν p s)
    (A : MarkedCartesianAtlas C e g) (δ : ℝ) (x : PoleModel) (u v : Tests(d)) :
    markedPartitionTargetEndPairing d A δ x u v =
      (‖x‖ ^ (-4 : ℝ) * (‖x‖ ^ (-(δ - 1))) ^ 2 /
        cartesianVolumeRatio (invertedCartesianGram g C x)) *
        ((markedPartitionTargetRead d A x u).1 * (markedPartitionTargetRead d A x v).1 +
          ∑ i, (markedPartitionTargetRead d A x u).2 i * (markedPartitionTargetRead d A x v).2 i) := by
  rw [markedPartitionTargetEndPairing, LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.compl₁₂_apply, smul_eq_mul,
    targetCoefficientDot_apply]

omit [I.Boundaryless] in
private theorem markedPartitionTargetEndPairing_comm (d : RiemannianHodgeContract I g ν p s)
    (A : MarkedCartesianAtlas C e g) (δ : ℝ) (x : PoleModel) (u v : Tests(d)) :
    markedPartitionTargetEndPairing d A δ x u v = markedPartitionTargetEndPairing d A δ x v u := by
  simp only [markedPartitionTargetEndPairing_apply]
  congr 2
  · exact mul_comm _ _
  · exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

private theorem contraction_synthesis (Q : PoleCartesianGram) (c : Three) :
    cartesianContraction (cartesianExteriorCometric Q) (cartesianNegativeFrameSynthesis Q c) =
      cartesianContraction (cartesianNegativeTargetGram Q) c := by
  let B (i : Fin 3) := cartesianEndNegativePart Q (flatCoordinatePositiveBasis i)
  change (∑ a : Fin 6, ∑ b : Fin 6, cartesianExteriorCometric Q a b *
    (∑ i, c i * B i a) * (∑ j, c j * B j b)) =
      ∑ i : Fin 3, ∑ j : Fin 3, (∑ a : Fin 6, ∑ b : Fin 6,
        cartesianExteriorCometric Q a b * B i a * B j b) * c i * c j
  let k (a b : Fin 6) (i j : Fin 3) :=
    cartesianExteriorCometric Q a b * (c i * B i a) * (c j * B j b)
  simp only [Finset.mul_sum, Finset.sum_mul]
  calc
    (∑ a, ∑ b, ∑ j, ∑ i, k a b i j) =
        ∑ a, ∑ b, ∑ i, ∑ j, k a b i j := by
      exact Finset.sum_congr rfl fun a _ =>
        Finset.sum_congr rfl fun b _ => Finset.sum_comm
    _ = ∑ a, ∑ i, ∑ b, ∑ j, k a b i j :=
      Finset.sum_congr rfl fun a _ => Finset.sum_comm
    _ = ∑ i, ∑ a, ∑ b, ∑ j, k a b i j := Finset.sum_comm
    _ = ∑ i, ∑ a, ∑ j, ∑ b, k a b i j :=
      Finset.sum_congr rfl fun i _ =>
        Finset.sum_congr rfl fun a _ => Finset.sum_comm
    _ = ∑ i, ∑ j, ∑ a, ∑ b, k a b i j :=
      Finset.sum_congr rfl fun i _ => Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro j _
      apply Finset.sum_congr rfl
      intro a _
      apply Finset.sum_congr rfl
      intro b _
      dsimp [k]
      ring

section Marked
variable [T2Space (TangentBundle I M)]

/-- The physical scalar/negative metric is controlled by, and controls, the
four coefficients in the original signed frame. The factor four includes both
the projected-frame Gram and the reciprocal physical density. -/
theorem markedPartitionTargetEndPairing_eventually_compare
    (d : RiemannianHodgeContract I g ν p s) (A : MarkedCartesianAtlas C e g)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ (δ : ℝ) (u : Tests(d)),
      markedPartitionTargetEndPairing d A δ x u u ≤ 4 * Physical(d, e, δ).pairing (A.param x) u u ∧
      Physical(d, e, δ).pairing (A.param x) u u ≤ 4 * markedPartitionTargetEndPairing d A δ x u u := by
  obtain ⟨_, _, hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  filter_upwards [hρ, markedNegativeTargetContraction_bounds g C F hn ho,
    A.eventually_negativeFrame_reconstructs d F hn ho hpos,
    Filter.Eventually.comap (eventually_gt_atTop A.R) (fun x : PoleModel => ‖x‖)] with x hd hE hrec hx
  intro δ u
  let q := A.param x
  let r := ‖x‖
  let Q := invertedCartesianGram g C x
  let ρ := cartesianVolumeRatio Q
  let w := r ^ (-4 : ℝ) * (r ^ (-(δ - 1))) ^ 2
  let z := u.val.1 q
  let b := A.twoFormCoordinates x (u.val.2 q)
  let c := cartesianNegativeFrameRead Q b
  have hneg : (u.val.2 q : PoleTwoForm) ∈ (d.scale q.val).negativeForms :=
    ((d.scale q.val).mem_negativeForms _).mpr
      (((mem_poleGaugeTargetTests I d _).mp u.property).2 q)
  have hb : cartesianNegativeFrameSynthesis Q c = b := (hrec ⟨u.val.2 q, hneg⟩).1
  have hphysical := markedTargetForm_pairing d A hx u.val.2 u.val.2
  change _ = cartesianContraction (cartesianExteriorCometric Q) b at hphysical
  rw [← hb, contraction_synthesis] at hphysical
  have hw : 0 ≤ w := by dsimp [w]; positivity
  have hρlo : (1/2 : ℝ) ≤ ρ := hd.1
  have hρhi : ρ ≤ 2 := hd.2.1
  have hρp : 0 < ρ := (by norm_num : (0 : ℝ) < 1/2).trans_le hρlo
  let E := z ^ 2 + cartesianEnergy c
  let P := z ^ 2 + cartesianContraction (cartesianNegativeTargetGram Q) c
  have hE' : 0 ≤ E := add_nonneg (sq_nonneg _) (Finset.sum_nonneg fun _ _ => sq_nonneg _)
  have hP : E / 2 ≤ P ∧ P ≤ 2 * E := by
    dsimp [E, P]
    constructor <;> linarith [(hE c).1, (hE c).2, sq_nonneg z]
  have hphys : Physical(d, e, δ).pairing q u u = w * P := by
    rw [poleGaugeTargetPairing_eq, poleGaugeTargetIntegrand, show e.radius q = r from A.radius_eq x hx,
      hphysical]
    simp [w, P, z, pow_two]
  have hcart : markedPartitionTargetEndPairing d A δ x u u = w * (E / ρ) := by
    rw [markedPartitionTargetEndPairing_apply, markedPartitionTargetRead_apply]
    change (w / ρ) * (z * z + ∑ i, c i * c i) = _
    simp only [E, cartesianEnergy, pow_two]
    ring
  change markedPartitionTargetEndPairing d A δ x u u ≤ 4 * Physical(d, e, δ).pairing q u u ∧
    Physical(d, e, δ).pairing q u u ≤ 4 * markedPartitionTargetEndPairing d A δ x u u
  rw [hphys, hcart]
  have hleft : E / ρ ≤ 4 * P := by
    rw [div_le_iff₀ hρp]
    have h₁ := mul_le_mul_of_nonneg_left hρlo (show 0 ≤ 4 * P by linarith only [hP.1, hE'])
    linarith only [h₁, hP.1]
  have hright : P ≤ 4 * (E / ρ) := by
    rw [← mul_div_assoc, le_div_iff₀ hρp]
    have h₁ := mul_le_mul_of_nonneg_left hρhi (show 0 ≤ P by linarith only [hP.1, hE'])
    linarith only [h₁, hP.2]
  constructor
  · nlinarith only [mul_le_mul_of_nonneg_left hleft hw]
  · nlinarith only [mul_le_mul_of_nonneg_left hright hw]


theorem markedPartitionTargetEndPairing_exterior
    (d : RiemannianHodgeContract I g ν p s) (A : MarkedCartesianAtlas C e g)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F) :
    ∃ L ≥ A.R, ∀ δ : ℝ,
      (∀ u v : Tests(d), ContinuousOn (fun x => markedPartitionTargetEndPairing d A δ x u v)
        {x | L < ‖x‖}) ∧
      (∀ x, L < ‖x‖ → ∀ u : Tests(d),
        markedPartitionTargetEndPairing d A δ x u u ≤ 4 * Physical(d, e, δ).pairing (A.param x) u u ∧
        Physical(d, e, δ).pairing (A.param x) u u ≤ 4 * markedPartitionTargetEndPairing d A δ x u u) := by
  obtain ⟨S, hS, _, hread, _⟩ := A.exists_smoothNegativeFrame d F hn ho hpos
  obtain ⟨_, _, hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  obtain ⟨_, _, hG⟩ := invertedCartesianGram_bounds g C F hn ho
  obtain ⟨R, hR⟩ := eventually_atTop.mp (eventually_comap.mp
    (hρ.and (hG.and (markedPartitionTargetEndPairing_eventually_compare d A F hn ho hpos))))
  let L := max S R
  have hL : A.R ≤ L := hS.trans (le_max_left ..)
  refine ⟨L, hL, fun δ => ⟨?_, ?_⟩⟩
  · intro u v x hx
    have htail : L < ‖x‖ := hx
    have hxA : A.R < ‖x‖ := hL.trans_lt htail
    have hxS : S < ‖x‖ := (le_max_left S R).trans_lt htail
    obtain ⟨hρ', hG', _⟩ := hR ‖x‖ ((le_max_right S R).trans htail.le) x rfl
    have hr : 0 < ‖x‖ := A.positive.trans hxA
    have hρp : 0 < cartesianVolumeRatio (invertedCartesianGram g C x) :=
      (by norm_num : (0 : ℝ) < 1/2).trans_le hρ'.1
    have hρc : ContinuousAt (fun y => cartesianVolumeRatio (invertedCartesianGram g C y)) x := by
      apply Real.continuous_sqrt.continuousAt.comp
      have hg := hG'.2.2.continuousAt
      exact continuous_id.matrix_det.continuousAt.comp (continuousAt_pi.mpr fun i =>
        continuousAt_pi.mpr fun j => continuousAt_pi.mp (continuousAt_pi.mp hg i) j)
    have hw : ContinuousAt (fun y : PoleModel => ‖y‖ ^ (-4 : ℝ) * (‖y‖ ^ (-(δ-1))) ^ 2 /
        cartesianVolumeRatio (invertedCartesianGram g C y)) x :=
      ((continuous_norm.continuousAt.rpow_const (Or.inl hr.ne')).mul
        ((continuous_norm.continuousAt.rpow_const (Or.inl hr.ne')).pow 2)).div hρc hρp.ne'
    have ha : ContinuousAt (A.param : PoleModel → X) x :=
      (A.param.contMDiffOn.contMDiffAt (A.param.open_source.mem_nhds (A.source_mem x hxA))).continuousAt
    have hs (a : Tests(d)) : ContinuousAt (fun y => a.val.1 (A.param y)) x :=
      a.val.1.contMDiff.continuous.continuousAt.comp ha
    have hf (a : Tests(d)) (i : Fin 3) : ContinuousAt
        (fun y => (markedPartitionTargetRead d A y a).2 i) x := by
      let f : PoleModel → Six := fun y => flatCoordinateFormEquiv (markedTargetForm A a.val.2 y)
      have hfa : ContinuousAt f x := flatCoordinateFormEquiv.continuous.continuousAt.comp
        ((markedTargetForm_continuousOn A a.val.2).continuousAt
          ((isOpen_lt continuous_const continuous_norm).mem_nhds hxA))
      have hU : IsOpen {z : PoleModel × Six | S < ‖z.1‖} :=
        isOpen_lt continuous_const (continuous_norm.comp continuous_fst)
      have hc : ContinuousAt
          (fun v : PoleModel × Six => cartesianNegativeFrameRead (invertedCartesianGram g C v.1) v.2)
          (x, f x) :=
        hread.continuousOn.continuousAt (hU.mem_nhds (show S < ‖(x, f x).1‖ from hxS))
      have hpair : ContinuousAt (fun y => (y, f y)) x := continuousAt_id.prodMk hfa
      have hv : ContinuousAt (fun y => cartesianNegativeFrameRead (invertedCartesianGram g C y) (f y)) x :=
        (hc.comp (f := fun y : PoleModel => (y, f y)) hpair)
      exact (continuous_apply i).continuousAt.comp hv
    apply ContinuousAt.continuousWithinAt
    simp_rw [markedPartitionTargetEndPairing_apply]
    exact hw.mul (((hs u).mul (hs v)).add
      (tendsto_finsetSum Finset.univ fun i _ => (hf u i).mul (hf v i)))
  · intro x hx
    exact (hR ‖x‖ ((le_max_right S R).trans hx.le) x rfl).2.2 δ

end Marked

section FinitePairing

variable {Y V J : Type*} [TopologicalSpace Y] [AddCommGroup V] [Module ℝ V] [Fintype J]
  (P : IntegratedTestPairing Y V) (χ : J → Y → ℝ) (B : J → Y → V →ₗ[ℝ] V →ₗ[ℝ] ℝ)

/-- A finite sum of energies of localized coefficients gives another norm on the
same tests. Each coordinate pairing needs estimates only where its cutoff is nonzero. -/
def finiteOrderZeroCoordinatePairing
    (hχ : ∀ i x, 0 ≤ χ i x) (hχ' : ∀ i x, χ i x ≤ 1) (hsum : ∀ x, ∑ i, χ i x = 1)
    (hSymm : ∀ i x, χ i x ≠ 0 → ∀ u v, B i x u v = B i x v u)
    (hCont : ∀ i u v, Continuous fun x => (χ i x)^2 * B i x u v)
    (K : ℝ) (hK : 1 ≤ K)
    (hBound : ∀ i x, χ i x ≠ 0 → ∀ u, B i x u u ≤ K * P.pairing x u u ∧
      P.pairing x u u ≤ K * B i x u u) : OverlapTestPairing P where
  cutoff := fun _ => 1
  cutoff_continuous := continuous_const
  cutoff_nonneg _ := zero_le_one
  cutoff_le_one _ := le_rfl
  endPairing x := ∑ i, (χ i x)^2 • B i x
  end_symmetric x _ u v := by
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
    apply Finset.sum_congr rfl
    intro i _
    by_cases hz : χ i x = 0
    · simp [hz]
    · rw [hSymm i x hz u v]
  end_continuous u v := by
    simp only [one_mul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
    exact continuous_finsetSum _ fun i _ => hCont i u v
  constant := max 1 (Fintype.card J : ℝ) * K
  one_le_constant := one_le_mul_of_one_le_of_one_le (le_max_left ..) hK
  compare x _ u := by
    simp only [LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
    let f := P.pairing x u u
    let h := fun i => (χ i x)^2
    have hupper : ∑ i, h i ≤ 1 := by
      refine (Finset.sum_le_sum (g := fun i => χ i x) fun i _ => ?_).trans_eq (hsum x)
      simpa [h, pow_two] using mul_le_mul_of_nonneg_left (hχ' i x) (hχ i x)
    have hlower : 1 ≤ (Fintype.card J : ℝ) * ∑ i, h i := by
      simpa [h, nsmul_eq_mul, hsum x, mul_comm] using
        Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun _ : J => (1 : ℝ)) (fun i => χ i x)
    have hf : 0 ≤ f := P.nonneg x u
    have hK' : 0 ≤ K := zero_le_one.trans hK
    have hi (i : J) :
        h i * B i x u u ≤ h i * (K * f) ∧ h i * f ≤ K * (h i * B i x u u) := by
      by_cases hz : χ i x = 0
      · simp [h, hz]
      · obtain ⟨h1, h2⟩ := hBound i x hz u
        exact ⟨mul_le_mul_of_nonneg_left h1 (sq_nonneg _),
          calc
            h i * f ≤ h i * (K * B i x u u) :=
              mul_le_mul_of_nonneg_left h2 (sq_nonneg (χ i x))
            _ = K * (h i * B i x u u) := mul_left_comm ..⟩
    change (∑ i, h i * B i x u u) ≤ max 1 (Fintype.card J : ℝ) * K * f ∧
      f ≤ max 1 (Fintype.card J : ℝ) * K * (∑ i, h i * B i x u u)
    constructor
    · calc
        _ ≤ ∑ i, h i * (K * f) := Finset.sum_le_sum fun i _ => (hi i).1
        _ ≤ K * f := by
          rw [← Finset.sum_mul]
          exact mul_le_of_le_one_left (mul_nonneg hK' hf) hupper
        _ ≤ _ := by
          rw [mul_assoc]
          exact le_mul_of_one_le_left (mul_nonneg hK' hf) (le_max_left ..)
    · have h1 : (∑ i, h i) * f ≤ K * (∑ i, h i * B i x u u) := by
        rw [Finset.sum_mul, Finset.mul_sum]
        exact Finset.sum_le_sum fun i _ => (hi i).2
      have hh : 1 ≤ max 1 (Fintype.card J : ℝ) * (∑ i, h i) := hlower.trans
        (mul_le_mul_of_nonneg_right (le_max_right ..) (Finset.sum_nonneg fun _ _ => sq_nonneg _))
      calc
        f ≤ (max 1 (Fintype.card J : ℝ) * (∑ i, h i)) * f := le_mul_of_one_le_left hf hh
        _ ≤ _ := by rw [mul_assoc, mul_assoc]; exact mul_le_mul_of_nonneg_left h1 (by positivity)

end FinitePairing

section Core

variable (e : MarkedEndRadius I C)
local notation "hmetric" => poleEndMetric I g p e.logFactor e.smooth_logFactor

private def targetWeight (δ : ℝ) (x : X) : ℝ :=
  e.radius x ^ (-4 : ℝ) * (e.radius x ^ (-(δ - 1))) ^ 2

omit [IsManifold I ∞ M] [I.Boundaryless] in
private theorem targetWeight_pos (δ : ℝ) (x : X) : 0 < targetWeight e δ x :=
  mul_pos (Real.rpow_pos_of_pos (e.positive x) _) (pow_pos (Real.rpow_pos_of_pos (e.positive x) _) _)

omit [IsManifold I ∞ M] [I.Boundaryless] in
private theorem targetWeight_continuous (δ : ℝ) : Continuous (targetWeight e δ) := by
  have hr (a : ℝ) : Continuous (fun x : X => e.radius x ^ a) :=
    continuous_iff_continuousAt.mpr fun x =>
      e.smooth.continuous.continuousAt.rpow_const (Or.inl (e.positive x).ne')
  exact (hr (-4)).mul ((hr (-(δ - 1))).pow 2)

/-- Reciprocal conversion from the physical weighted measure to chart Haar
measure on a compact core patch. The core integrand is unweighted. -/
def markedCorePartitionTargetPairing (d : RiemannianHodgeContract I g ν p s) (δ : ℝ)
    (q x : X) : Tests(d) →ₗ[ℝ] Tests(d) →ₗ[ℝ] ℝ :=
  (targetWeight e δ x * chartDensity hmetric q x)⁻¹ • Physical(d, e, δ).pairing x

omit [I.Boundaryless] in
private theorem coreDensity_pos (q x : X) (hx : x ∈ (chartAt H q).source) :
    0 < chartDensity hmetric q x := by
  apply chartDensity_pos
  exact hx

omit [I.Boundaryless] in
private theorem corePairing_formula (d : RiemannianHodgeContract I g ν p s)
    (δ : ℝ) (q x : X) (hx : x ∈ (chartAt H q).source) (u v : Tests(d)) :
    chartDensity hmetric q x * markedCorePartitionTargetPairing e d δ q x u v =
      u.val.1 x * v.val.1 x + ((d.scale x.val).conformal (e.logFactor x)).formMetric
        (u.val.2 x) (v.val.2 x) := by
  rw [markedCorePartitionTargetPairing, LinearMap.smul_apply, LinearMap.smul_apply, smul_eq_mul,
    poleGaugeTargetPairing_eq, poleGaugeTargetIntegrand]
  change chartDensity hmetric q x * ((targetWeight e δ x * chartDensity hmetric q x)⁻¹ *
    (targetWeight e δ x * _)) = _
  let b := u.val.1 x * v.val.1 x + ((d.scale x.val).conformal (e.logFactor x)).formMetric
    (u.val.2 x) (v.val.2 x)
  change chartDensity hmetric q x * ((targetWeight e δ x * chartDensity hmetric q x)⁻¹ *
    (targetWeight e δ x * b)) = b
  field_simp [(coreDensity_pos e q x hx).ne', (targetWeight_pos e δ x).ne']

omit [I.Boundaryless] in
private theorem corePairing_continuousOn (d : RiemannianHodgeContract I g ν p s)
    (δ : ℝ) (q : X) (u v : Tests(d)) :
    ContinuousOn (fun x => markedCorePartitionTargetPairing e d δ q x u v) (chartAt H q).source := by
  have hρ : ContinuousOn (chartDensity hmetric q) (chartAt H q).source :=
    (chartDensity_contMDiffOn hmetric q).continuousOn
  have hw : ContinuousOn (fun x => (targetWeight e δ x * chartDensity hmetric q x)⁻¹)
      (chartAt H q).source :=
    ((targetWeight_continuous e δ).continuousOn.mul hρ).inv₀
      (fun x hx => (mul_pos (targetWeight_pos e δ x) (coreDensity_pos e q x hx)).ne')
  exact hw.mul (Physical(d, e, δ).continuous u v).continuousOn

omit [I.Boundaryless] in
private theorem corePairing_bounds (d : RiemannianHodgeContract I g ν p s) (δ : ℝ)
    (q : X) {S : Set X} (hS : IsCompact S) (hU : S ⊆ (chartAt H q).source) :
    ∃ K : ℝ, 1 ≤ K ∧ ∀ x ∈ S, ∀ u : Tests(d),
      markedCorePartitionTargetPairing e d δ q x u u ≤ K * Physical(d, e, δ).pairing x u u ∧
      Physical(d, e, δ).pairing x u u ≤ K * markedCorePartitionTargetPairing e d δ q x u u := by
  let m : X → ℝ := fun x => targetWeight e δ x * chartDensity hmetric q x
  have hm (x : X) (hx : x ∈ S) : 0 < m x :=
    mul_pos (targetWeight_pos e δ x) (coreDensity_pos e q x (hU hx))
  have hc : ContinuousOn m S := (targetWeight_continuous e δ).continuousOn.mul
    ((chartDensity_contMDiffOn hmetric q).continuousOn.mono hU)
  obtain ⟨K₁, h₁⟩ := hS.bddAbove_image hc
  obtain ⟨K₂, h₂⟩ := hS.bddAbove_image (hc.inv₀ fun x hx => (hm x hx).ne')
  let K := max 1 (max K₁ K₂)
  refine ⟨K, le_max_left .., ?_⟩
  intro x hx u
  have h1 : m x ≤ K := (h₁ (mem_image_of_mem m hx)).trans
    ((le_max_left K₁ K₂).trans (le_max_right ..))
  have h2 : (m x)⁻¹ ≤ K := (h₂ (mem_image_of_mem (fun x => (m x)⁻¹) hx)).trans
    ((le_max_right K₁ K₂).trans (le_max_right ..))
  let f := Physical(d, e, δ).pairing x u u
  have hf : 0 ≤ f := Physical(d, e, δ).nonneg x u
  change (m x)⁻¹ * f ≤ K * f ∧ f ≤ K * ((m x)⁻¹ * f)
  refine ⟨mul_le_mul_of_nonneg_right h2 hf, ?_⟩
  calc
    f = m x * ((m x)⁻¹ * f) := by rw [← mul_assoc, mul_inv_cancel₀ (hm x hx).ne', one_mul]
    _ ≤ K * ((m x)⁻¹ * f) := mul_le_mul_of_nonneg_right h1 (mul_nonneg (inv_nonneg.mpr (hm x hx).le) hf)


set_option backward.isDefEq.respectTransparency false in
/-- Every physical negative fibre admits three pointwise orthonormal coordinates.
They recover the exact bilinear form and span the full negative eigenspace. -/
theorem PoleFibreScale.exists_negativeOrthonormalCoordinates (t : PoleFibreScale) :
    ∃ E : t.negativeForms ≃ₗ[ℝ] Three, ∀ u v : t.negativeForms,
      (∑ i, E u i * E v i) = t.formMetric (u : PoleTwoForm) (v : PoleTwoForm) := by
  let core : InnerProductSpace.Core ℝ t.negativeForms :=
    { inner := fun u v => t.formMetric (u : PoleTwoForm) (v : PoleTwoForm)
      conj_inner_symm := fun u v => t.formMetric_symm (v : PoleTwoForm) (u : PoleTwoForm)
      re_inner_nonneg := fun u => t.formMetric_nonneg (u : PoleTwoForm)
      add_left := fun u v w => by simp [Submodule.coe_add, map_add, add_apply]
      smul_left := fun u v a => by simp [map_smul, smul_apply]
      definite := fun u hu => by
        by_contra! hn
        exact (t.formMetric_pos _ (fun h => hn (Subtype.ext h))).ne' hu }
  let : NormedAddCommGroup t.negativeForms := @InnerProductSpace.Core.toNormedAddCommGroup ℝ _ _ _ _ core
  let : SeminormedAddCommGroup t.negativeForms :=
    @InnerProductSpace.Core.toSeminormedAddCommGroup ℝ _ _ _ _ core.toCore
  let : InnerProductSpace ℝ t.negativeForms := InnerProductSpace.ofCore core.toCore
  let b := (stdOrthonormalBasis ℝ t.negativeForms).reindex (finCongr t.finrank_negativeForms)
  refine ⟨b.toBasis.equivFun, fun u v => ?_⟩
  rw [OrthonormalBasis.coe_toBasis_repr]
  change (∑ i, b.repr u i * b.repr v i) = inner ℝ u v
  simp only [OrthonormalBasis.repr_apply_apply]
  rw [← b.sum_inner_mul_inner u v]
  exact Finset.sum_congr rfl fun i _ => by rw [real_inner_comm u (b i)]


/-- Pointwise scalar/negative coordinates for the compact chart integral.
The bilinear dot product is independent of the choice of orthonormal basis. -/
def markedCoreTargetRead (d : RiemannianHodgeContract I g ν p s)
    (x : X) (u : Tests(d)) : ℝ × Three :=
  let t := (d.scale x.val).conformal (e.logFactor x)
  let b : t.negativeForms := ⟨u.val.2 x, (t.mem_negativeForms _).2 (by
    rw [PoleFibreScale.conformal_formStar]
    exact ((mem_poleGaugeTargetTests I d u.val).mp u.property).2 x)⟩
  (u.val.1 x, t.exists_negativeOrthonormalCoordinates.choose b)

omit [I.Boundaryless] in
theorem markedCorePartitionTargetPairing_apply (d : RiemannianHodgeContract I g ν p s)
    (δ : ℝ) (q x : X) (hx : x ∈ (chartAt H q).source) (u v : Tests(d)) :
    chartDensity hmetric q x * markedCorePartitionTargetPairing e d δ q x u v =
      (markedCoreTargetRead e d x u).1 * (markedCoreTargetRead e d x v).1 +
        ∑ i, (markedCoreTargetRead e d x u).2 i * (markedCoreTargetRead e d x v).2 i := by
  rw [corePairing_formula e d δ q x hx]
  unfold markedCoreTargetRead
  rw [((d.scale x.val).conformal (e.logFactor x)).exists_negativeOrthonormalCoordinates.choose_spec]

/-- The compact localized energy is an actual extended-chart integral in chart
Haar measure. Both the physical target weight and the metric's density cancel. -/
theorem markedCorePartitionTarget_integral [SigmaCompactSpace (poleOpen p)]
    (d : RiemannianHodgeContract I g ν p s) (δ : ℝ) (q : X)
    (χ : C^∞⟮I, X; 𝓘(ℝ), ℝ⟯) (hχ : HasCompactSupport χ)
    (hs : tsupport χ ⊆ (chartAt H q).source) (u v : Tests(d)) :
    (∫ x, (χ x)^2 * markedCorePartitionTargetPairing e d δ q x u v ∂poleGaugeVolume I e g) =
      ∫ y in (extChartAt I q).target,
        let x := (extChartAt I q).symm y
        (χ x)^2 * ((markedCoreTargetRead e d x u).1 * (markedCoreTargetRead e d x v).1 +
          ∑ i, (markedCoreTargetRead e d x u).2 i * (markedCoreTargetRead e d x v).2 i) ∂modelHaar := by
  let A := (extChartAt I q)
  let f : X → ℝ := fun x => (χ x)^2 * markedCorePartitionTargetPairing e d δ q x u v
  have hf : Continuous f := by
    have hc := χ.contMDiff.continuous
    have hm := continuous_cutoff_mul_of_tsupport_subset hc (chartAt H q).open_source hs
      (corePairing_continuousOn e d δ q u v)
    have h : Continuous fun x => χ x * (χ x * markedCorePartitionTargetPairing e d δ q x u v) :=
      hc.mul hm
    simpa only [f, pow_two, mul_assoc] using h
  have hfs : tsupport f ⊆ tsupport χ := by
    apply closure_mono
    intro x hx
    exact fun hz => hx (by simp [f, hz])
  have hfc : HasCompactSupport f := hχ.of_isClosed_subset isClosed_closure hfs
  change (∫ x, f x ∂riemannianVolumeMeasure I _ hmetric) = _
  rw [integral_riemannianVolumeMeasure_eq_chartDensity_of_tsupport_subset hmetric q hfc
    (hfs.trans hs) hf.aestronglyMeasurable]
  apply setIntegral_congr_fun (isOpen_extChartAt_target q).measurableSet
  intro y hy
  have hy' : A.symm y ∈ (chartAt H q).source := by
    simpa only [A, extChartAt_source] using A.map_target hy
  change chartDensity hmetric q (A.symm y) * f (A.symm y) = _
  simp only [f]
  rw [mul_left_comm, markedCorePartitionTargetPairing_apply e d δ q _ hy' u v]


end Core

section Atlas

variable [CompactSpace M] [SigmaCompactSpace (poleOpen p)] [T2Space (TangentBundle I M)]
  (d : RiemannianHodgeContract I g ν p s) (A : MarkedCartesianAtlas C e g)

def markedCoordinateTargetPatch {J K : Type*} (center : J → X) (δ : ℝ) :
    J ⊕ K → X → Tests(d) →ₗ[ℝ] Tests(d) →ₗ[ℝ] ℝ :=
  Sum.elim (fun i => markedCorePartitionTargetPairing e d δ (center i))
    (fun _ q => markedPartitionTargetEndPairing d A δ (A.param.symm q))

private theorem continuous_cutoff_sq_mul {Y : Type*} [TopologicalSpace Y]
    {χ f : Y → ℝ} {U : Set Y}
    (hχ : Continuous χ) (hU : IsOpen U) (hs : tsupport χ ⊆ U) (hf : ContinuousOn f U) :
    Continuous fun x => (χ x)^2 * f x := by
  have h : Continuous (χ * fun x => χ x * f x) :=
    hχ.mul (continuous_cutoff_mul_of_tsupport_subset hχ hU hs hf)
  simpa only [Pi.mul_def, pow_two, mul_assoc] using h

omit [CompactSpace M] [SigmaCompactSpace (poleOpen p)] [T2Space (TangentBundle I M)] [I.Boundaryless] in
theorem exists_markedCoordinateTargetPairing {J K : Type*} [Fintype J] [Fintype K]
    (center : J → X) (χ : SmoothPartitionOfUnity (J ⊕ K) I X univ)
    {L : ℝ} (hL : A.R ≤ L)
    (hcore : ∀ i : J, HasCompactSupport (χ (Sum.inl i)) ∧
      tsupport (χ (Sum.inl i)) ⊆ (chartAt H (center i)).source)
    (hend : ∀ i : K, tsupport (χ (Sum.inr i)) ⊆ A.param '' {x | L < ‖x‖})
    (δ : ℝ)
    (hcont : ∀ u v : Tests(d), ContinuousOn (fun x => markedPartitionTargetEndPairing d A δ x u v)
      {x | L < ‖x‖})
    (hbound : ∀ x, L < ‖x‖ → ∀ u : Tests(d),
      markedPartitionTargetEndPairing d A δ x u u ≤ 4 * Physical(d, e, δ).pairing (A.param x) u u ∧
      Physical(d, e, δ).pairing (A.param x) u u ≤ 4 * markedPartitionTargetEndPairing d A δ x u u) :
    ∃ B : OverlapTestPairing Physical(d, e, δ), ∀ q u v,
      B.pairing.pairing q u v =
        ∑ i, (χ i q)^2 * markedCoordinateTargetPatch d A center δ i q u v := by
  classical
  let U : Set PoleModel := {x | L < ‖x‖}
  let W : Set X := A.param '' U
  have hsrc : U ⊆ A.param.source := fun x hx => A.source_mem x (hL.trans_lt hx)
  have hW : IsOpen W :=
    image_opens_isOpen A.param (U := ⟨U, isOpen_lt continuous_const continuous_norm⟩) hsrc
  have ht : W ⊆ A.param.target := by
    rintro _ ⟨x, hx, rfl⟩
    exact A.param.map_source (hsrc hx)
  have hinv : MapsTo A.param.symm W U := by
    rintro _ ⟨x, hx, rfl⟩
    exact (A.param.left_inv (hsrc hx)).symm ▸ hx
  have hcoreB (i : J) := corePairing_bounds e d δ (center i) (hcore i).1 (hcore i).2
  choose Bcore hBcore hcoreBound using hcoreB
  let B := markedCoordinateTargetPatch d A center δ (K := K)
  let c : J ⊕ K → X → ℝ := fun i q => χ i q
  let N := 4 + ∑ i, Bcore i
  have hBcore' (i : J) : 0 ≤ Bcore i := zero_le_one.trans (hBcore i)
  have hN : 4 ≤ N := le_add_of_nonneg_right (Finset.sum_nonneg fun i _ => hBcore' i)
  have hN' (i : J) : Bcore i ≤ N :=
    (Finset.single_le_sum (fun j _ => hBcore' j) (Finset.mem_univ i)).trans (by dsimp [N]; linarith)
  have hSymm (i : J ⊕ K) (x : X) (_ : c i x ≠ 0) (u v : Tests(d)) : B i x u v = B i x v u := by
    cases i with
    | inl j =>
      change markedCorePartitionTargetPairing e d δ (center j) x u v =
        markedCorePartitionTargetPairing e d δ (center j) x v u
      simp only [markedCorePartitionTargetPairing, LinearMap.smul_apply, smul_eq_mul,
        Physical(d, e, δ).symm x v u]
    | inr j => exact markedPartitionTargetEndPairing_comm d A δ _ u v
  have hCont (i : J ⊕ K) (u v : Tests(d)) :
      Continuous fun q => (c i q)^2 * B i q u v := by
    cases i with
    | inl j =>
      exact continuous_cutoff_sq_mul (χ (Sum.inl j)).contMDiff.continuous
        (chartAt H (center j)).open_source (hcore j).2
        (corePairing_continuousOn e d δ (center j) u v)
    | inr j =>
      exact continuous_cutoff_sq_mul (χ (Sum.inr j)).contMDiff.continuous hW (hend j)
        ((hcont u v).comp (A.param.symm.contMDiffOn.continuousOn.mono ht) hinv)
  have hBound (i : J ⊕ K) (q : X) (hq : c i q ≠ 0) (u : Tests(d)) :
      B i q u u ≤ N * Physical(d, e, δ).pairing q u u ∧
      Physical(d, e, δ).pairing q u u ≤ N * B i q u u := by
    have hp := Physical(d, e, δ).nonneg q u
    have h (k : ℝ) (hK : k ≤ N) (hk : 0 < k)
        (hs : B i q u u ≤ k * Physical(d, e, δ).pairing q u u ∧
          Physical(d, e, δ).pairing q u u ≤ k * B i q u u) :
        B i q u u ≤ N * Physical(d, e, δ).pairing q u u ∧
        Physical(d, e, δ).pairing q u u ≤ N * B i q u u := by
      have hb : 0 ≤ B i q u u := nonneg_of_mul_nonneg_right (hp.trans hs.2) hk
      exact ⟨hs.1.trans (mul_le_mul_of_nonneg_right hK hp),
        hs.2.trans (mul_le_mul_of_nonneg_right hK hb)⟩
    cases i with
    | inl j =>
      exact h (Bcore j) (hN' j) (zero_lt_one.trans_le (hBcore j))
        (hcoreBound j q (subset_tsupport _ hq) u)
    | inr j =>
      obtain ⟨x, hx, rfl⟩ := hend j (subset_tsupport _ hq)
      apply h 4 hN (by norm_num)
      dsimp only [B, markedCoordinateTargetPatch, Sum.elim_inr]
      have heq : A.param.symm.toPartialEquiv (A.param.toPartialEquiv x) = x :=
        A.param.left_inv (hsrc hx)
      rw [heq]
      exact hbound x hx u
  let O := finiteOrderZeroCoordinatePairing Physical(d, e, δ) c B χ.nonneg χ.le_one
    (fun q => by simpa only [finsum_eq_sum_of_fintype] using χ.sum_eq_one (mem_univ q))
    hSymm hCont N ((by norm_num : (1 : ℝ) ≤ 4).trans hN) hBound
  refine ⟨O, fun q u v => ?_⟩
  rw [OverlapTestPairing.pairing_apply]
  change (1 - 1) * _ + 1 * ((∑ i, (c i q)^2 • B i q) u v) = _
  simp only [sub_self, zero_mul, zero_add, one_mul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
  rfl

omit [CompactSpace M] in
/-- One finite marked cover works for every weight. The order-zero coordinate
target combines unweighted compact-coordinate energies and weighted cylinder
energies in the original signed scalar/three-component frames. -/
theorem exists_markedPartitionTargetFrames
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F) :
    ∃ (L t : ℝ) (_ : A.R ≤ L) (_ : L < t)
      (P : FiniteChartPartition I ((A.param '' {x | t + 1 < ‖x‖})ᶜ))
      (Q : FiniteChartPartition (𝓡 3) (univ : Set MarkedCrossSection))
      (χ : SmoothPartitionOfUnity (P.centers ⊕ Q.centers) I X univ),
      (∀ i : P.centers, HasCompactSupport (χ (Sum.inl i)) ∧
        tsupport (χ (Sum.inl i)) ⊆ (chartAt H (i : X)).source) ∧
      (∀ i : Q.centers, tsupport (χ (Sum.inr i)) ⊆
        (A.param '' {x | L < ‖x‖}) ∩
        A.angularProjection ⁻¹' (chartAt (EuclideanSpace ℝ (Fin 3)) (i : MarkedCrossSection)).source) ∧
      (∀ (z : ℝ) (θ : MarkedCrossSection), L < Real.exp z → ∀ i : Q.centers,
        χ (Sum.inr i) (A.param (Real.exp z • (θ : PoleModel))) =
          Real.smoothTransition (Real.exp z - t) * Q.partition i θ) ∧
      ∀ δ : ℝ, ∃ B : OverlapTestPairing Physical(d, e, δ), ∀ q u v,
        B.pairing.pairing q u v =
          (∑ i : P.centers, (χ (Sum.inl i) q)^2 * markedCorePartitionTargetPairing e d δ i q u v) +
          ∑ i : Q.centers, (χ (Sum.inr i) q)^2 *
            markedPartitionTargetEndPairing d A δ (A.param.symm q) u v := by
  obtain ⟨L, hL, htail⟩ := markedPartitionTargetEndPairing_exterior d A F hn ho hpos
  obtain ⟨t, ht, P, Q, χ, hp, hq, hz, _⟩ := A.exists_finiteSmoothCover hL
  refine ⟨L, t, hL, ht, P, Q, χ, hp, hq, hz, ?_⟩
  intro δ
  obtain ⟨B, hB⟩ := exists_markedCoordinateTargetPairing d A
    (fun i : P.centers => (i : X)) χ hL hp (fun i => (hq i).trans inter_subset_left)
    δ (htail δ).1 (htail δ).2
  refine ⟨B, fun q u v => ?_⟩
  rw [hB, Fintype.sum_sum_type]
  rfl

local notation "μ" => poleGaugeVolume I e g

/-- The actual localized order-zero energy on an angular patch uses the
product reference measure. The projected-frame coefficients are evaluated at
the original marked point and the physical determinant cancels. -/
theorem exists_markedPartitionTargetCylinderIntegral
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F) :
    ∃ R ≥ A.R, ∀ L ≥ R, ∀ (δ : ℝ) (u : Tests(d))
      (χ : C^∞⟮I, X; 𝓘(ℝ), ℝ⟯), tsupport χ ⊆ A.param '' {x | L < ‖x‖} →
      (∫⁻ q in A.param '' {x | L < ‖x‖}, ENNReal.ofReal
        ((χ q)^2 * markedPartitionTargetEndPairing d A δ (A.param.symm q) u u) ∂μ) =
      ∫⁻ θ : MarkedCrossSection, ∫⁻ z in Ioi (Real.log L),
        let x := Real.exp z • (θ : PoleModel)
        let c := markedPartitionTargetRead d A x u
        ENNReal.ofReal (Real.exp (-(2*(δ-1))*z)) *
          ENNReal.ofReal ((χ (A.param x))^2 * (c.1 ^ 2 + cartesianEnergy c.2))
        ∂volume ∂(volume : Measure PoleModel).toSphere := by
  obtain ⟨r, hr, hInt⟩ := A.physicalCylinderIntegral_invDensity F hn ho
  obtain ⟨S, hS, _, hread, _⟩ := A.exists_smoothNegativeFrame d F hn ho hpos
  obtain ⟨_, _, hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  obtain ⟨T, hT⟩ := eventually_atTop.mp (eventually_comap.mp hρ)
  refine ⟨max r (max S T), hr.trans (le_max_left ..), ?_⟩
  intro L hL δ u χ hχ
  have hLr : r ≤ L := (le_max_left ..).trans hL
  have hLS : S ≤ L := (le_max_left S T).trans ((le_max_right r _).trans hL)
  have hLT : T ≤ L := (le_max_right S T).trans ((le_max_right r _).trans hL)
  have hLA : A.R ≤ L := hr.trans hLr
  let U : Set PoleModel := {x | L < ‖x‖}
  let W : Set X := A.param '' U
  have hsrc : U ⊆ A.param.source := fun x hx => A.source_mem x (hLA.trans_lt hx)
  have hU : IsOpen U := isOpen_lt continuous_const continuous_norm
  have hW : IsOpen W := image_opens_isOpen A.param (U := ⟨U, hU⟩) hsrc
  have ht : W ⊆ A.param.target := by
    rintro _ ⟨x, hx, rfl⟩
    exact A.param.map_source (hsrc hx)
  have hinv : MapsTo A.param.symm W U := by
    rintro _ ⟨x, hx, rfl⟩
    exact (A.param.left_inv (hsrc hx)).symm ▸ hx
  let E : PoleModel → ℝ := fun x =>
    let c := markedPartitionTargetRead d A x u
    c.1 ^ 2 + cartesianEnergy c.2
  have hE : ContinuousOn E U := by
    intro x hx
    have hxr : A.R < ‖x‖ := hLA.trans_lt hx
    let f : PoleModel → Six := fun y => flatCoordinateFormEquiv (markedTargetForm A u.val.2 y)
    have hfa : ContinuousAt f x := flatCoordinateFormEquiv.continuous.continuousAt.comp
      ((markedTargetForm_continuousOn A u.val.2).continuousAt
        ((isOpen_lt continuous_const continuous_norm).mem_nhds hxr))
    have hread' : ContinuousAt
        (fun v : PoleModel × Six => cartesianNegativeFrameRead (invertedCartesianGram g C v.1) v.2)
        (x, f x) :=
      hread.continuousOn.continuousAt ((isOpen_lt continuous_const
        (continuous_norm.comp continuous_fst)).mem_nhds (hLS.trans_lt hx))
    have hpair : ContinuousAt (fun y => (y, f y)) x := continuousAt_id.prodMk hfa
    have hvec : ContinuousAt (fun y => cartesianNegativeFrameRead (invertedCartesianGram g C y) (f y)) x :=
      hread'.comp (f := fun y : PoleModel => (y, f y)) hpair
    have hs : ContinuousAt (fun y => u.val.1 (A.param y)) x :=
      u.val.1.contMDiff.continuous.continuousAt.comp
        ((A.param.contMDiffOn.contMDiffAt (A.param.open_source.mem_nhds (hsrc hx))).continuousAt)
    apply ContinuousAt.continuousWithinAt
    exact (hs.pow 2).add (tendsto_finsetSum Finset.univ
      fun i _ => ((continuous_apply i).continuousAt.comp hvec).pow 2)
  let f : X → ℝ≥0∞ := fun q => ENNReal.ofReal ((χ q)^2 * E (A.param.symm q))
  have hf : Measurable f := ENNReal.continuous_ofReal.measurable.comp
    (continuous_cutoff_sq_mul χ.contMDiff.continuous hW hχ
      (hE.comp (A.param.symm.contMDiffOn.continuousOn.mono ht) hinv)).measurable
  let μh := riemannianVolumeMeasure I X (poleEndMetric I g p e.logFactor e.smooth_logFactor)
  let ρ := fun q => cartesianVolumeRatio (invertedCartesianGram g C (A.param.symm q))
  let γ := -(2*(δ - 1))
  have hg₀ (q : X) (hq : q ∈ W) : 0 < ρ q := by
    have hx : A.param.symm q ∈ U := hinv hq
    exact (by norm_num : (0 : ℝ) < 1/2).trans_le
      (hT ‖A.param.symm q‖ (hLT.trans hx.le) (A.param.symm q) rfl).1
  have heq (q : X) (hq : q ∈ W) :
      ENNReal.ofReal ((χ q)^2 * markedPartitionTargetEndPairing d A δ (A.param.symm q) u u) =
        ENNReal.ofReal ((e.radius q ^ 4)⁻¹) * ENNReal.ofReal (e.radius q ^ γ) *
          ((ENNReal.ofReal (ρ q))⁻¹ * f q) := by
    have hx : A.param.symm q ∈ U := hinv hq
    have hrq : e.radius q = ‖A.param.symm q‖ := by
      have he := A.param.right_inv (ht hq)
      exact (congrArg e.radius he).symm.trans (A.radius_eq _ (hLA.trans_lt hx))
    rw [markedPartitionTargetEndPairing_apply, ← hrq]
    simp only [← pow_two]
    change ENNReal.ofReal ((χ q)^2 * (e.radius q ^ (-4 : ℝ) *
      (e.radius q ^ (-(δ - 1))) ^ 2 / ρ q * E (A.param.symm q))) = _
    rw [← ENNReal.ofReal_inv_of_pos (hg₀ q hq)]
    unfold f
    have h4 : 0 ≤ (e.radius q ^ (4 : ℕ))⁻¹ := inv_nonneg.mpr (pow_nonneg (e.positive q).le 4)
    rw [← ENNReal.ofReal_mul (inv_nonneg.mpr (hg₀ q hq).le), ← ENNReal.ofReal_mul h4,
      ← ENNReal.ofReal_mul (mul_nonneg h4 (Real.rpow_nonneg (e.positive q).le γ))]
    have hpow : e.radius q ^ (-4 : ℝ) = (e.radius q ^ (4 : ℕ))⁻¹ := by
      rw [Real.rpow_neg (e.positive q).le]
      congr 1
      exact Real.rpow_natCast _ 4
    have hweight : e.radius q ^ γ = (e.radius q ^ (-(δ - 1))) ^ 2 := by
      rw [show γ = (-(δ - 1)) * (2 : ℝ) by dsimp [γ]; ring, Real.rpow_mul (e.positive q).le]
      exact Real.rpow_natCast _ 2
    congr 1
    rw [hpow, hweight]
    ring
  change (∫⁻ q in W, ENNReal.ofReal
    ((χ q)^2 * markedPartitionTargetEndPairing d A δ (A.param.symm q) u u) ∂μh) = _
  calc
    _ = ∫⁻ q in W, ENNReal.ofReal ((e.radius q ^ 4)⁻¹) *
        ENNReal.ofReal (e.radius q ^ γ) * ((ENNReal.ofReal (ρ q))⁻¹ * f q) ∂μh :=
      setLIntegral_congr_fun hW.measurableSet heq
    _ = _ := by
      rw [hInt L hLr γ f hf]
      apply lintegral_congr
      intro θ
      apply setLIntegral_congr_fun measurableSet_Ioi
      intro z hz
      let x : PoleModel := Real.exp z • (θ : PoleModel)
      have hn' : ‖x‖ = Real.exp z := by
        simp [x, norm_smul, norm_eq_of_mem_sphere θ, abs_of_pos (Real.exp_pos _)]
      have hx : x ∈ U := by
        change L < ‖x‖
        rw [hn', ← Real.log_lt_iff_lt_exp (A.positive.trans_le hLA)]
        exact hz
      have he : A.param.symm.toPartialEquiv (A.param.toPartialEquiv x) = x :=
        A.param.left_inv (hsrc hx)
      change ENNReal.ofReal (Real.exp (γ*z)) *
        ENNReal.ofReal ((χ (A.param x))^2 * E (A.param.symm.toPartialEquiv (A.param x))) = _
      rw [he]

/-- Identity on the original smooth compact tests extends to equivalent Hilbert
completions for the physical and coordinate order-zero norms. -/
def markedPartitionTargetFramesEquiv (δ : ℝ) (B : OverlapTestPairing Physical(d, e, δ)) :
    PoleGaugeL2Completion I d e δ ≃L[ℝ] IntegratedTestCompletion B.pairing μ :=
  integratedOverlapEquiv B μ

omit [I.Boundaryless] [CompactSpace M] [T2Space (TangentBundle I M)] in
@[simp] theorem markedPartitionTargetFramesEquiv_apply_test (δ : ℝ)
    (B : OverlapTestPairing Physical(d, e, δ))
    (u : IntegratedTestSpace Physical(d, e, δ) μ) :
    markedPartitionTargetFramesEquiv d δ B
      (integratedTestInclusion Physical(d, e, δ) μ u) =
        integratedTestInclusion B.pairing μ u :=
  integratedOverlapEquiv_apply_test B μ u

end Atlas

end SmoothPoincare.MasterTwo
