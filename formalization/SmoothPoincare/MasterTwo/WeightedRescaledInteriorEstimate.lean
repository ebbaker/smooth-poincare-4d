import SmoothPoincare.MasterTwo.WeightedAnnularDecay
import SmoothPoincare.MasterTwo.WeightedAnnularPerturbation
import SmoothPoincare.MasterTwo.WeightedMarkedPencil
import SmoothPoincare.MasterTwo.WeightedPhysicalTailMeasure
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace

/-! # Uniform rescaled annular estimates for the physical Coulomb–chiral operator

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input c74de3a1b7e40846bdc36cdfca3a49886a755389 and E03-P. Actual serving model
and effort unavailable.
-/
noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
  DifferentialGeometry.Geometry.Operator
  Filter MeasureTheory Set
open scoped Manifold ContDiff Topology ENNReal

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

abbrev AnnularColumn := PoleModel → Fin 4 → ℝ

/-- Open annulus supporting the nested cutoff tests. -/
def rescaledAnnulus : Set PoleModel := {y | 1/2 < ‖y‖ ∧ ‖y‖ < 4}

/-- The compact coefficient-control region. -/
def rescaledClosedAnnulus : Set PoleModel := {y | 1/2 ≤ ‖y‖ ∧ ‖y‖ ≤ 4}

/-- The closed inner observation region of the fixed annulus. -/
def rescaledInnerAnnulus : Set PoleModel := {y | 1 ≤ ‖y‖ ∧ ‖y‖ ≤ 2}

private theorem isCompact_rescaledClosedAnnulus : IsCompact rescaledClosedAnnulus := by
  apply (isCompact_closedBall (0 : PoleModel) 4).of_isClosed_subset
  · exact (isClosed_le continuous_const continuous_norm).inter
      (isClosed_le continuous_norm continuous_const)
  · intro y hy
    exact Metric.mem_closedBall.mpr (by simpa using hy.2)

private theorem rescaledClosedAnnulus_ne_zero (y : PoleModel) (hy : y ∈ rescaledClosedAnnulus) :
    y ≠ 0 := by
  rintro rfl
  have h := hy.1
  norm_num at h

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

/-- Integer order Euclidean column norm using all ordered Cartesian partials.
For cut-off tests use `univ`, and for uncut order-zero mass use the open annulus. -/
def annularSobolevNorm (n : ℕ) (U : Set PoleModel) (u : AnnularColumn) : ℝ :=
  Real.sqrt ((∫ y in U, cartesianEnergy (u y)) +
    ∑ k ∈ Finset.range n, ∑ ds : Fin (k+1) → Fin 4,
      ∫ y in U, cartesianEnergy (fun i =>
        coefficientDerivatives (fun z => u z i)
          (List.ofFn fun j => EuclideanSpace.single (ds j) 1) y))

@[simp] theorem annularSobolevNorm_zero (U : Set PoleModel) (u : AnnularColumn) :
    annularSobolevNorm 0 U u = Real.sqrt (∫ y in U, cartesianEnergy (u y)) := by
  simp [annularSobolevNorm]

def annularCut (χ : PoleModel → ℝ) (u : AnnularColumn) : AnnularColumn :=
  fun y i => χ y * u y i

def rescaledOrdinaryJet (u : AnnularColumn) (y : PoleModel) (ij : Fin 4 × Fin 4) : ℝ :=
  fderiv ℝ (fun z => u z ij.2) y (EuclideanSpace.single ij.1 1)

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)

/-- The scalar and signed three-frame rows in the dilated coordinates.
The drift scales by `‖y‖⁻¹` because the previous formula is for `rD`. -/
def rescaledAnnularOperator (R : ℝ) (u : AnnularColumn) : AnnularColumn := fun y =>
  markedFourRows (invertedCartesianGram g C (R • y))
    (fun j => ‖y‖⁻¹ * cylindricalGaugeDrift (invertedCartesianGram g C) j (R • y))
    (u y) (rescaledOrdinaryJet u y)

/-- The frozen flat expression in the same signed rows and the same norms. -/
def rescaledAnnularFlatOperator (u : AnnularColumn) : AnnularColumn := fun y =>
  markedFourRows flatCartesianGram 0 (u y) (rescaledOrdinaryJet u y)

/-- All coefficient slots and all ordinary partials through order two. -/
def MarkedAnnularCoefficientClose (R ε : ℝ) : Prop :=
  ∀ (k : MarkedCoefficientSlot) (n : Fin 3) (ds : Fin n.val → Fin 4),
    ∀ y ∈ rescaledClosedAnnulus,
      let dirs := List.ofFn fun j => EuclideanSpace.single (ds j) (1 : ℝ)
      ‖coefficientDerivatives (fun u => annularRowFactor k u * markedEndCoefficient g C k (R • u)) dirs y -
       coefficientDerivatives (fun u => annularRowFactor k u * frozenMarkedCoefficient k) dirs y‖ < ε

private theorem coefficientSlot_finite : Finite MarkedCoefficientSlot := by
  apply Finite.of_surjective (fun k : (Fin 4 × Fin 4) ⊕ (Fin 3 × Fin 6) ⊕ Fin 4 =>
    match k with
    | .inl (i,j) => .inverseMetric i j
    | .inr (.inl (i,j)) => .chiral i j
    | .inr (.inr j) => .drift j)
  rintro (⟨i,j⟩ | ⟨i,j⟩ | j)
  · exact ⟨.inl (i,j),rfl⟩
  · exact ⟨.inr (.inl (i,j)),rfl⟩
  · exact ⟨.inr (.inr j),rfl⟩

omit [I.Boundaryless] in
private theorem annularCut_support {χ : PoleModel → ℝ} {u : AnnularColumn}
    (hχ : tsupport χ ⊆ rescaledAnnulus) : tsupport (annularCut χ u) ⊆ rescaledAnnulus := by
  apply (closure_mono ?_).trans hχ
  intro x hx
  by_contra h
  apply hx
  have hz : χ x = 0 := Function.notMem_support.mp h
  funext i
  simp [annularCut, hz]

/-- Euclidean analytic inputs on the one fixed annulus. The flat graph and product
bounds are on smooth tests with compact support inside the larger annulus. The
cutoff term is the order-zero commutator and lower norm on the same uncut field. -/
structure MarkedAnnularEuclideanInputs where
  cut : Fin 3 → PoleModel → ℝ
  cutSmooth : ∀ j, ContDiff ℝ ∞ (cut j)
  cutCompact : ∀ j, HasCompactSupport (cut j)
  cutSupport : ∀ j, tsupport (cut j) ⊆ rescaledAnnulus
  nested : tsupport (cut 1) ⊆ interior {y | cut 0 y = 1} ∧
    tsupport (cut 2) ⊆ interior {y | cut 1 y = 1}
  innerOne : ∀ y ∈ rescaledInnerAnnulus, cut 2 y = 1
  graphConstant : ℝ
  cutoffConstant : ℝ
  embedConstant : ℝ
  coefficientConstant : ℝ
  radiusFloor : ℝ
  tolerance : ℝ
  graphNonneg : 0 ≤ graphConstant
  cutoffNonneg : 0 ≤ cutoffConstant
  embedNonneg : 0 ≤ embedConstant
  radiusFloorPos : 0 < radiusFloor
  tolerancePos : 0 < tolerance
  coefficientNonneg : 0 ≤ coefficientConstant
  absorptionSmall : graphConstant * (coefficientConstant * tolerance) ≤ 1 / 2
  flatGraph : ∀ (n : Fin 3) (w : AnnularColumn), ContDiff ℝ ∞ w →
    HasCompactSupport w → tsupport w ⊆ rescaledAnnulus →
    annularSobolevNorm (n.val+1) univ w ≤ graphConstant *
      (annularSobolevNorm n.val univ (rescaledAnnularFlatOperator w) +
       annularSobolevNorm n.val univ w)
  coefficientProduct : ∀ R ≥ radiusFloor, MarkedAnnularCoefficientClose g C R tolerance →
    ∀ (n : Fin 3) (w : AnnularColumn), ContDiff ℝ ∞ w →
    HasCompactSupport w → tsupport w ⊆ rescaledAnnulus →
    annularSobolevNorm n.val univ (rescaledAnnularFlatOperator w) ≤
      annularSobolevNorm n.val univ (rescaledAnnularOperator g C R w) +
        (coefficientConstant * tolerance) * annularSobolevNorm (n.val+1) univ w
  commutator : ∀ R ≥ radiusFloor, MarkedAnnularCoefficientClose g C R tolerance →
    ∀ (n : Fin 3) (u : AnnularColumn), (∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ u y) →
    annularSobolevNorm n.val univ
        (rescaledAnnularOperator g C R (annularCut (cut n) u) -
          annularCut (cut n) (rescaledAnnularOperator g C R u)) +
      annularSobolevNorm n.val univ (annularCut (cut n) u) ≤
      cutoffConstant * (if h : 0 < n.val then
        annularSobolevNorm n.val univ (annularCut (cut ⟨n.val-1, by omega⟩) u)
        else annularSobolevNorm 0 rescaledAnnulus u)
  innerEmbedding : ∀ (w : AnnularColumn), ContDiff ℝ ∞ w →
    HasCompactSupport w → tsupport w ⊆ rescaledAnnulus →
    ∀ y ∈ rescaledInnerAnnulus,
      Real.sqrt (cartesianEnergy (w y)) ≤ embedConstant * annularSobolevNorm 3 univ w

omit [I.Boundaryless] in
private theorem smooth_annularCut (χ : PoleModel → ℝ) (u : AnnularColumn)
    (hχ : ContDiff ℝ ∞ χ) (hU : ContDiffOn ℝ ∞ u rescaledAnnulus)
    (hsub : tsupport χ ⊆ rescaledAnnulus) : ContDiff ℝ ∞ (annularCut χ u) := by
  apply contDiff_iff_contDiffAt.mpr
  intro y
  by_cases hy : y ∈ tsupport χ
  · have hUo : IsOpen rescaledAnnulus :=
      (isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)
    have hu := hU.contDiffAt (hUo.mem_nhds (hsub hy))
    exact hχ.contDiffAt.smul hu
  · apply (contDiffAt_const (c := (0 : Fin 4 → ℝ))).congr_of_eventuallyEq
    filter_upwards [isOpen_compl_iff.mpr (isClosed_tsupport χ) |>.mem_nhds hy] with z hz
    have he := notMem_tsupport_iff_eventuallyEq.mp hz
    have hzero := he.eq_of_nhds
    funext i
    simp [annularCut, hzero]

omit [I.Boundaryless] [T2Space M] in
/-- Absorption followed by the three cutoff estimates for one homogeneous column. -/
theorem MarkedAnnularEuclideanInputs.interior (data : MarkedAnnularEuclideanInputs g C)
    {R : ℝ} (hlarge : data.radiusFloor ≤ R) (hR : MarkedAnnularCoefficientClose g C R data.tolerance)
    (u : AnnularColumn) (hsmooth : ∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ u y)
    (hzero : ∀ y ∈ rescaledAnnulus, rescaledAnnularOperator g C R u y = 0) :
    ∀ y ∈ rescaledInnerAnnulus, Real.sqrt (cartesianEnergy (u y)) ≤
      (data.embedConstant * (2 * data.graphConstant * data.cutoffConstant)^3) *
        annularSobolevNorm 0 rescaledAnnulus u := by
  have hsmoothOpen : ContDiffOn ℝ ∞ u rescaledAnnulus := fun y hy =>
    (hsmooth y ⟨hy.1.le,hy.2.le⟩).contDiffWithinAt
  let w := fun j => annularCut (data.cut j) u
  let m := annularSobolevNorm 0 rescaledAnnulus u
  let c := 2 * data.graphConstant * data.cutoffConstant
  have hc : 0 ≤ c := by dsimp [c]; exact mul_nonneg (by linarith [data.graphNonneg]) data.cutoffNonneg
  have hw (j : Fin 3) : ContDiff ℝ ∞ (w j) ∧ HasCompactSupport (w j) ∧
      tsupport (w j) ⊆ rescaledAnnulus := by
    refine ⟨smooth_annularCut _ _ (data.cutSmooth j) hsmoothOpen (data.cutSupport j), ?_,
      annularCut_support (data.cutSupport j)⟩
    exact (data.cutCompact j).of_isClosed_subset (isClosed_tsupport _) (closure_mono (by
      intro x hx h
      apply hx
      funext i
      simp [w, annularCut, show data.cut j x = 0 from h]))
  have hcanc (j : Fin 3) : annularCut (data.cut j) (rescaledAnnularOperator g C R u) = 0 := by
    funext y i
    by_cases hy : y ∈ rescaledAnnulus
    · simp [annularCut, hzero y hy]
    · have h : data.cut j y = 0 := Function.notMem_support.mp (fun hh => hy (data.cutSupport j (subset_tsupport _ hh)))
      simp [annularCut, h]
  have hstep (n : Fin 3) : annularSobolevNorm (n.val+1) univ (w n) ≤ c *
      (if h : 0 < n.val then annularSobolevNorm n.val univ (w ⟨n.val-1, by omega⟩) else m) := by
    obtain ⟨hws,hwc,hwsub⟩ := hw n
    have hflat := data.flatGraph n (w n) hws hwc hwsub
    have hpert := data.coefficientProduct R hlarge hR n (w n) hws hwc hwsub
    have hbound := data.commutator R hlarge hR n u hsmooth
    rw [hcanc, sub_zero] at hbound
    have h0 : 0 ≤ annularSobolevNorm (n.val+1) univ (w n) := Real.sqrt_nonneg _
    have hsmall := mul_le_mul_of_nonneg_right data.absorptionSmall h0
    have hm := mul_le_mul_of_nonneg_left (add_le_add_right hpert
      (annularSobolevNorm n.val univ (w n))) data.graphNonneg
    have hb := mul_le_mul_of_nonneg_left hbound data.graphNonneg
    dsimp only [w, m, c] at hflat hpert hsmall hm hb ⊢
    linarith only [hflat, hsmall, hm, hb]
  have h₀ : annularSobolevNorm 1 univ (w 0) ≤ c * m := by simpa using hstep 0
  have h₁ : annularSobolevNorm 2 univ (w 1) ≤ c * annularSobolevNorm 1 univ (w 0) := by
    simpa using hstep 1
  have h₂ : annularSobolevNorm 3 univ (w 2) ≤ c * annularSobolevNorm 2 univ (w 1) := by
    simpa using hstep 2
  have hf := h₂.trans (mul_le_mul_of_nonneg_left
    (h₁.trans (mul_le_mul_of_nonneg_left h₀ hc)) hc)
  intro y hy
  obtain ⟨hws,hwc,hwsub⟩ := hw 2
  have hy' : w 2 y = u y := by funext i; simp [w, annularCut, data.innerOne y hy]
  have he := data.innerEmbedding (w 2) hws hwc hwsub y hy
  rw [hy'] at he
  exact he.trans ((mul_le_mul_of_nonneg_left hf data.embedNonneg).trans_eq (by ring))


private theorem markedFourRows_scale_jet (Q : PoleCartesianGram) (drift v : Fin 4 → ℝ)
    (w : Fin 4 × Fin 4 → ℝ) (r : ℝ) (hr : r ≠ 0) :
    markedFourRows Q drift v (r • w) =
      r • markedFourRows Q (fun j => r⁻¹ * drift j) v w := by
  have halt : MarkedCartesianAtlas.alternatingJet (r • w) =
      r • MarkedCartesianAtlas.alternatingJet w := by
    funext j
    fin_cases j <;> simp [MarkedCartesianAtlas.alternatingJet, Pi.smul_apply, smul_eq_mul,
      mul_sub]
  funext j
  induction j using Fin.cases with
  | zero =>
    simp only [markedFourRows, markedFramedJet, Pi.add_apply, Fin.cons_zero, Pi.smul_apply,
      smul_eq_mul]
    have he (i j : Fin 4) : cartesianCometric Q i j * (r * w (i,j)) =
        r * (cartesianCometric Q i j * w (i,j)) := by ring
    simp only [he, ← Finset.mul_sum, mul_add, mul_neg]
    congr 1
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [← mul_assoc, ← mul_assoc, mul_inv_cancel₀ hr, one_mul]
  | succ j =>
    simp only [markedFourRows, markedFramedJet, Pi.add_apply, Fin.cons_succ, Pi.zero_apply,
      add_zero, Pi.smul_apply, smul_eq_mul, halt]
    rw [← cartesianChiralCoefficientMatrix_mulVec, ← cartesianChiralCoefficientMatrix_mulVec,
      Matrix.mulVec_smul]
    rfl

variable {g C} {e : MarkedEndRadius I C} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale}

namespace MarkedCartesianAtlas
variable (A : MarkedCartesianAtlas C e g)

/-- Use the values of the Cartesian coefficients at the dilated point. -/
def rescaledPotential (a : DifferentialForm I (poleOpen p) 1) (R : ℝ) : AnnularColumn :=
  fun y => A.potentialValue a (R • y)

private theorem norm_dilated {R : ℝ} (hR : 0 ≤ R) (y : PoleModel) : ‖R • y‖ = R * ‖y‖ := by
  rw [norm_smul, Real.norm_of_nonneg hR]

omit [I.Boundaryless] in
private theorem rescaledPotential_smooth (a : DifferentialForm I (poleOpen p) 1) {R : ℝ}
    (hR : 2 * A.R < R) : ∀ y ∈ rescaledClosedAnnulus, ContDiffAt ℝ ∞ (A.rescaledPotential a R) y := by
  intro y hy
  have hR0 : 0 < R := by linarith [A.positive]
  have hx : A.R < ‖R • y‖ := by
    rw [norm_dilated hR0.le]
    exact (show A.R < R * (1/2) by linarith).trans_le (mul_le_mul_of_nonneg_left hy.1 hR0.le)
  have hs : ContDiffAt ℝ ∞ (fun z : PoleModel => R • z) y := by fun_prop
  exact contDiffAt_pi.mpr fun j =>
    (A.potentialValue_smooth a (A.source_mem _ hx) j).comp y hs

omit [I.Boundaryless] in
private theorem rescaledPotential_jet (a : DifferentialForm I (poleOpen p) 1) {R : ℝ}
    (hR : 0 ≤ R) {y : PoleModel} (hy : A.R < ‖R • y‖) :
    A.potentialJet a (R • y) = ‖y‖ • rescaledOrdinaryJet (A.rescaledPotential a R) y := by
  funext ij
  let L : PoleModel →L[ℝ] PoleModel := R • ContinuousLinearMap.id ℝ PoleModel
  have hd := ((A.potentialValue_smooth a (A.source_mem _ hy) ij.2).differentiableAt (by simp)).hasFDerivAt
  have hc := (hd.comp y L.hasFDerivAt).fderiv
  have hcomp : fderiv ℝ (fun z => A.potentialValue a (R • z) ij.2) y
        (EuclideanSpace.single ij.1 1) =
      R * fderiv ℝ (fun x => A.potentialValue a x ij.2) (R • y) (EuclideanSpace.single ij.1 1) := by
    change fderiv ℝ ((fun x => A.potentialValue a x ij.2) ∘ (fun z : PoleModel => R • z)) y
      (EuclideanSpace.single ij.1 1) = _
    rw [hc]
    simp [L]
  simp only [potentialJet, rescaledOrdinaryJet, rescaledPotential, Pi.smul_apply, smul_eq_mul]
  rw [hcomp, norm_dilated hR]
  ring

/-- Homogeneity of the original physical operator gives homogeneity in the
dilated signed rows, on one full exterior chosen before the field. -/
theorem eventually_rescaledPotential_null [T2Space (TangentBundle I M)]
    (d : RiemannianHodgeContract I g ν p s)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (hpos : 0 < poleTopFrameValue ν F₀) :
    ∀ᶠ R : ℝ in atTop, ∀ a : DifferentialForm I (poleOpen p) 1,
      (∀ q ∈ A.midpointOuterAnnulus R,
        poleGaugeOperator I d e.logFactor e.smooth_logFactor a q = 0) →
      ∀ y ∈ rescaledAnnulus, rescaledAnnularOperator g C R (A.rescaledPotential a R) y = 0 := by
  obtain ⟨L,hL⟩ := eventually_atTop.mp
    (eventually_comap.mp (A.eventually_fourRows d F₀ hn ho hpos))
  filter_upwards [eventually_gt_atTop (2 * max A.R L)] with R hR
  have hR0 : 0 < R := by linarith [A.positive, le_max_left A.R L]
  intro a hzero y hy
  have hx : max A.R L < ‖R • y‖ := by
    rw [norm_dilated hR0.le]
    exact (show max A.R L < R * (1/2) by linarith).trans
      (mul_lt_mul_of_pos_left hy.1 hR0)
  have hnpos : 0 < ‖y‖ := (by norm_num : (0 : ℝ) < 1/2).trans hy.1
  have hrows := hL ‖R • y‖ ((le_max_right ..).trans hx.le) _ rfl a
  dsimp only at hrows
  have hxmem : A.param (R • y) ∈ A.midpointOuterAnnulus R := by
    refine ⟨R • y, ?_, rfl⟩
    change R / 2 < ‖R • y‖ ∧ ‖R • y‖ < 4 * R
    rw [norm_dilated hR0.le]
    refine ⟨?_, ?_⟩
    · simpa [div_eq_mul_inv] using mul_lt_mul_of_pos_left hy.1 hR0
    · simpa [mul_comm] using mul_lt_mul_of_pos_left hy.2 hR0
  rw [hzero _ hxmem] at hrows
  have hrows0 : markedFourRows (invertedCartesianGram g C (R • y))
      (fun j => cylindricalGaugeDrift (invertedCartesianGram g C) j (R • y))
      (A.potentialValue a (R • y)) (A.potentialJet a (R • y)) = 0 := by
    rw [← hrows]
    funext j
    induction j using Fin.cases with
    | zero => simp
    | succ j =>
      have hz : A.twoFormCoordinates (R • y) (0 : PoleTwoForm) = 0 := by
        funext i
        rfl
      simp [hz]
  rw [A.rescaledPotential_jet a hR0.le ((le_max_left ..).trans_lt hx),
    markedFourRows_scale_jet _ _ _ _ _ hnpos.ne'] at hrows0
  exact (smul_eq_zero.mp hrows0).resolve_left hnpos.ne'


private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "μ" => poleGaugeVolume I e g

omit [I.Boundaryless] in
private theorem midpointOneFormSquare_eq_cartesian (a : DifferentialForm I (poleOpen p) 1)
    {x : PoleModel} (hx : A.R < ‖x‖) :
    midpointOneFormSquare (e := e) (g := g) a (A.param x) =
      cartesianContraction (cartesianCometric (invertedCartesianGram g C x)) (A.potentialValue a x) := by
  let q := A.param x
  let v := polePotentialSharp I hₑ a q
  let b := parametricCartesianBasis A.param (A.source_mem x hx)
  have hQ (i j : Fin 4) : invertedCartesianGram g C x i j = (hₑ).inner q (b i) (b j) := by
    simpa only [b, parametricCartesianBasis_apply] using (A.gram x hx i j).symm
  have hslot (i : Fin 4) : (hₑ).inner q v (b i) = A.potentialValue a x i := by
    change (hₑ).inner q (metricSharp hₑ q _) (b i) = _
    rw [inner_metricSharp]
    rw [show b i = parametricCartesianVector A.param x i from parametricCartesianBasis_apply _ _ _]
    rfl
  change (hₑ).inner q v v = _
  rw [physicalFrameContraction hₑ q b _ hQ]
  unfold cartesianContraction
  congr 1
  funext i
  congr 1
  funext j
  rw [hslot i, hslot j]

omit [I.Boundaryless] in
private theorem midpointOneFormSquare_continuous (a : DifferentialForm I (poleOpen p) 1) :
    Continuous (midpointOneFormSquare (e := e) (g := g) a) := by
  let v : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type _)⟯ :=
    ⟨polePotentialSharp I hₑ a, contMDiff_polePotentialSharp I hₑ a⟩
  exact TangentBundle.continuous_g_inner_of_smooth_sections hₑ v v

omit [I.Boundaryless] in
private theorem continuousAt_annular_density {x : PoleModel} (hx : A.R < ‖x‖) :
    ContinuousAt (fun z => cartesianVolumeRatio (invertedCartesianGram g C z)) x := by
  have hG : ContinuousAt (invertedCartesianGram g C) x :=
    ((contDiffAt_parametricCartesianGram A.param hₑ (A.source_mem x hx)).congr_of_eventuallyEq
      (A.gram_germ hx).symm).continuousAt
  have hρ : Continuous cartesianVolumeRatio := by
    unfold cartesianVolumeRatio
    fun_prop
  exact hρ.continuousAt.comp hG

variable [SigmaCompactSpace (poleOpen p)]

/-- The four-dimensional volume factor is exact for the marked chart,
with no geometric pullback factor on the Cartesian coefficient values. -/
theorem eventually_rescaled_physical_mass [CompactSpace M] :
    ∀ᶠ R : ℝ in atTop, ∀ a : DifferentialForm I (poleOpen p) 1,
      A.midpointRescaledMass a R =
        ∫ y in rescaledAnnulus, cartesianVolumeRatio (invertedCartesianGram g C (R • y)) *
          midpointOneFormSquare (e := e) (g := g) a (A.param (R • y)) := by
  obtain ⟨L,η,_,hη,_,hmark,hmap⟩ := e.physicalTailVolume C g
  filter_upwards [eventually_gt_atTop (2 * max A.R L)] with R hR
  have hR0 : 0 < R := by linarith [A.positive, le_max_left A.R L]
  let K := {x : PoleModel | R/2 < ‖x‖ ∧ ‖x‖ < 4*R}
  have hK : MeasurableSet K :=
    ((isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)).measurableSet
  have hKL : K ⊆ {x : PoleModel | L < ‖x‖} := fun x hx =>
    ((le_max_right A.R L).trans_lt (show max A.R L < R/2 by linarith)).trans hx.1
  have hKA : K ⊆ {x : PoleModel | A.R < ‖x‖} := fun x hx =>
    ((le_max_left A.R L).trans_lt (show max A.R L < R/2 by linarith)).trans hx.1
  have he (x : PoleModel) (hx : x ∈ K) : η x = A.param x :=
    Subtype.ext ((hmark x (hKL hx)).1.trans (A.marked x (hKA hx)).symm)
  have hset : η '' K = A.midpointOuterAnnulus R :=
    Set.image_congr (fun x hx => he x hx)
  let ρ := fun x => cartesianVolumeRatio (invertedCartesianGram g C x)
  let ηρ := fun x => ENNReal.ofReal (ρ x)
  let μK := (volume : Measure PoleModel).restrict K
  have hρ : ContinuousOn ρ K := fun x hx =>
    (A.continuousAt_annular_density (hKA hx)).continuousWithinAt
  have hηρ : AEMeasurable ηρ μK := (hρ.aemeasurable hK).ennreal_ofReal
  have haη : AEMeasurable η (μK.withDensity ηρ) :=
    ((hη.continuousOn.mono hKL).aemeasurable hK).mono_ac (withDensity_absolutelyContinuous _ _)
  intro a
  let E := midpointOneFormSquare (e := e) (g := g) a
  have hI : (∫ q in A.midpointOuterAnnulus R, E q ∂μ) =
      ∫ x in K, ρ x * E (A.param x) := by
    have hm := hmap K hK hKL
    rw [hset] at hm
    change Measure.map η (μK.withDensity ηρ) = (μ).restrict (A.midpointOuterAnnulus R) at hm
    rw [← hm, integral_map haη (midpointOneFormSquare_continuous a).aestronglyMeasurable,
      integral_withDensity_eq_integral_toReal_smul₀ hηρ (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
    apply integral_congr_ae
    filter_upwards [ae_restrict_mem hK] with x hx
    rw [he x hx]
    exact congrArg (fun z : ℝ => z * E (A.param x))
      (ENNReal.toReal_ofReal (Real.sqrt_nonneg _))
  have hdilate (y : PoleModel) : R • y ∈ K ↔ y ∈ rescaledAnnulus := by
    change (R/2 < ‖R • y‖ ∧ ‖R • y‖ < 4*R) ↔ (1/2 < ‖y‖ ∧ ‖y‖ < 4)
    rw [norm_dilated hR0.le, show R/2 = R*(1/2) by ring, mul_comm 4 R]
    exact and_congr
      ⟨fun h => lt_of_mul_lt_mul_left h hR0.le, fun h => mul_lt_mul_of_pos_left h hR0⟩
      ⟨fun h => lt_of_mul_lt_mul_left h hR0.le, fun h => mul_lt_mul_of_pos_left h hR0⟩
  have hindicator : (fun y : PoleModel => K.indicator (fun x => ρ x * E (A.param x)) (R • y)) =
      rescaledAnnulus.indicator (fun y => ρ (R • y) * E (A.param (R • y))) := by
    funext y
    by_cases hy : y ∈ rescaledAnnulus
    · rw [indicator_of_mem hy, indicator_of_mem ((hdilate y).mpr hy)]
    · rw [indicator_of_notMem hy, indicator_of_notMem (fun h => hy ((hdilate y).mp h))]
  have hU : MeasurableSet rescaledAnnulus := ((isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const) : IsOpen rescaledAnnulus).measurableSet
  have hd := Measure.integral_comp_smul_of_nonneg (volume : Measure PoleModel)
    (K.indicator (fun x => ρ x * E (A.param x))) R (hR := hR0.le)
  rw [hindicator, integral_indicator hU, integral_indicator hK] at hd
  unfold midpointRescaledMass
  rw [hI, hd]
  simp only [finrank_euclideanSpace_fin, smul_eq_mul, div_eq_mul_inv]
  ring


private theorem continuous_cartesianEnergy : Continuous (cartesianEnergy (ι := Fin 4)) := by
  unfold cartesianEnergy
  fun_prop

omit [SigmaCompactSpace (poleOpen p)] [I.Boundaryless] in
/-- The ordinary uncut coefficient square is genuinely integrable on the
fixed open annulus, since the physical coefficient values are smooth on its closure. -/
theorem rescaledPotential_mass_integrable (a : DifferentialForm I (poleOpen p) 1)
    {R : ℝ} (hR : 2 * A.R < R) :
    IntegrableOn (fun y => cartesianEnergy (A.rescaledPotential a R y)) rescaledAnnulus volume := by
  have hc : ContinuousOn (fun y => cartesianEnergy (A.rescaledPotential a R y)) rescaledClosedAnnulus :=
    continuous_cartesianEnergy.comp_continuousOn (fun y hy =>
      (A.rescaledPotential_smooth a hR y hy).continuousAt.continuousWithinAt)
  exact (hc.integrableOn_compact isCompact_rescaledClosedAnnulus).mono_set fun _ hy => ⟨hy.1.le, hy.2.le⟩

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem rescaledPhysicalIntegrand_integrable (a : DifferentialForm I (poleOpen p) 1)
    {R : ℝ} (hR : 2 * A.R < R) :
    IntegrableOn (fun y => cartesianVolumeRatio (invertedCartesianGram g C (R • y)) *
      midpointOneFormSquare (e := e) (g := g) a (A.param (R • y))) rescaledAnnulus volume := by
  have hR0 : 0 < R := by linarith [A.positive]
  have hc : ContinuousOn (fun y => cartesianVolumeRatio (invertedCartesianGram g C (R • y)) *
      midpointOneFormSquare (e := e) (g := g) a (A.param (R • y))) rescaledClosedAnnulus := by
    intro y hy
    have hx : A.R < ‖R • y‖ := by
      rw [norm_dilated hR0.le]
      exact (show A.R < R * (1/2) by linarith).trans_le
        (mul_le_mul_of_nonneg_left hy.1 hR0.le)
    have hρ := A.continuousAt_annular_density hx
    have hA := A.param.contMDiffOn.contMDiffAt (A.param.open_source.mem_nhds (A.source_mem _ hx))
    have hscale : ContinuousAt (fun z : PoleModel => R • z) y := by fun_prop
    exact ((hρ.mul ((midpointOneFormSquare_continuous a).continuousAt.comp hA.continuousAt)).comp
      hscale).continuousWithinAt
  exact (hc.integrableOn_compact isCompact_rescaledClosedAnnulus).mono_set fun _ hy => ⟨hy.1.le, hy.2.le⟩

/-- One threshold and one constant work for every smooth homogeneous solution
of the original physical Coulomb–chiral system, on the marked annular family. -/
theorem uniform_midpoint_annularEstimate_of_euclidean [CompactSpace M]
    [T2Space (TangentBundle I M)] (d : RiemannianHodgeContract I g ν p s)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (hpos : 0 < poleTopFrameValue ν F₀) (data : MarkedAnnularEuclideanInputs g C) :
    ∃ L K : ℝ, 2 * A.R < L ∧ 0 ≤ K ∧
      ∀ R ≥ L, ∀ a : DifferentialForm I (poleOpen p) 1,
        (∀ q ∈ A.midpointOuterAnnulus R,
          poleGaugeOperator I d e.logFactor e.smooth_logFactor a q = 0) →
        ∀ x : PoleModel, R < ‖x‖ → ‖x‖ < 2 * R →
          Real.sqrt (midpointOneFormSquare (e := e) (g := g) a (A.param x)) ≤
            K * Real.sqrt (A.midpointRescaledMass a R) := by
  let J := fun x v => cartesianContraction (cartesianCometric (invertedCartesianGram g C x)) v
  have hgeom : ∀ᶠ x in poleCoordinateInfinity, 1/2 ≤ cartesianVolumeRatio (invertedCartesianGram g C x) ∧
      ∀ v, cartesianEnergy v / 2 ≤ J x v ∧ J x v ≤ 2 * cartesianEnergy v := by
    obtain ⟨_,_,hρ⟩ := markedGaugeCoefficient_bounds g C F₀ hn ho 0 0
    filter_upwards [hρ, markedFibreEnergy_bounds g C F₀ hn ho] with x hx hf
    refine ⟨hx.1, ?_⟩
    intro v
    simpa [J, cartesianEnergy, cartesianContraction] using hf v (fun _ : Fin 4 × Fin 4 => 0)
  obtain ⟨G,hG⟩ := eventually_atTop.mp (eventually_comap.mp hgeom)
  let : Finite MarkedCoefficientSlot := coefficientSlot_finite
  have htable : ∀ᶠ R : ℝ in atTop, MarkedAnnularCoefficientClose g C R data.tolerance := by
    let T := MarkedCoefficientSlot × (Σ n : Fin 3, Fin n.val → Fin 4)
    have h := marked_annular_coefficients_uniform g C F₀ hn ho
      (K := rescaledClosedAnnulus) isCompact_rescaledClosedAnnulus rescaledClosedAnnulus_ne_zero
      (fun i : T => i.1) (fun i : T => List.ofFn fun j => EuclideanSpace.single (i.2.2 j) 1)
      data.tolerancePos
    exact h.mono fun R hR k n ds y hy => hR (k,⟨n,ds⟩) y hy
  have hreg := A.eventually_rescaledPotential_null d F₀ hn ho hpos
  have hmass := A.eventually_rescaled_physical_mass
  obtain ⟨L,hL⟩ := eventually_atTop.mp
    (htable.and (hreg.and (hmass.and (eventually_gt_atTop (2 * max A.R G)))))
  let B := data.embedConstant * (2 * data.graphConstant * data.cutoffConstant)^3
  have hB : 0 ≤ B := by
    dsimp [B]
    exact mul_nonneg data.embedNonneg
      (pow_nonneg (mul_nonneg (mul_nonneg (by norm_num) data.graphNonneg) data.cutoffNonneg) _)
  refine ⟨max L data.radiusFloor, Real.sqrt 2 * B * 2, ?_,
    mul_nonneg (mul_nonneg (Real.sqrt_nonneg _) hB) (by norm_num), ?_⟩
  · have h := (hL L le_rfl).2.2.2
    exact (mul_le_mul_of_nonneg_left (le_max_left A.R G) (by norm_num)).trans_lt
      (h.trans_le (le_max_left ..))
  intro R hR a ha x hx₁ hx₂
  obtain ⟨hclose,hnull,hm,hfar⟩ := hL R ((le_max_left ..).trans hR)
  have hRA : 2 * A.R < R := (mul_le_mul_of_nonneg_left (le_max_left A.R G) (by norm_num)).trans_lt hfar
  have hR0 : 0 < R := by linarith [A.positive]
  have hfar' (y : PoleModel) (hy : y ∈ rescaledClosedAnnulus) : max A.R G < ‖R • y‖ := by
    rw [norm_dilated hR0.le]
    exact (show max A.R G < R * (1/2) by linarith).trans_le
      (mul_le_mul_of_nonneg_left hy.1 hR0.le)
  let u := A.rescaledPotential a R
  let eₐ := midpointOneFormSquare (e := e) (g := g) a
  let W := fun y => cartesianVolumeRatio (invertedCartesianGram g C (R • y)) * eₐ (A.param (R • y))
  have hc (y : PoleModel) (hy : y ∈ rescaledClosedAnnulus) :
      cartesianEnergy (u y) ≤ 4 * W y ∧ eₐ (A.param (R • y)) ≤ 2 * cartesianEnergy (u y) := by
    have hx := hfar' y hy
    obtain ⟨hρ,hv⟩ := hG ‖R • y‖ ((le_max_right ..).trans hx.le) _ rfl
    have hE := A.midpointOneFormSquare_eq_cartesian a ((le_max_left ..).trans_lt hx)
    obtain ⟨hl,hu⟩ := hv (u y)
    change cartesianEnergy (u y) / 2 ≤ J (R • y) (u y) at hl
    change J (R • y) (u y) ≤ 2 * cartesianEnergy (u y) at hu
    change eₐ (A.param (R • y)) = J (R • y) (u y) at hE
    rw [← hE] at hl hu
    refine ⟨?_,hu⟩
    have hprod := mul_le_mul_of_nonneg_right hρ (midpointOneFormSquare_nonneg (e := e) (g := g) a (A.param (R • y)))
    dsimp only [W] at *
    linarith only [hl, hprod]
  have hU : MeasurableSet rescaledAnnulus :=
    ((isOpen_lt continuous_const continuous_norm).inter (isOpen_lt continuous_norm continuous_const)
      : IsOpen rescaledAnnulus).measurableSet
  have hcomp : annularSobolevNorm 0 rescaledAnnulus u ≤ 2 * Real.sqrt (A.midpointRescaledMass a R) := by
    rw [annularSobolevNorm_zero, hm a, ← show Real.sqrt (4 : ℝ) = 2 by norm_num,
      ← Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 4)]
    apply Real.sqrt_le_sqrt
    rw [← integral_const_mul]
    apply integral_mono_ae (A.rescaledPotential_mass_integrable a hRA)
      ((A.rescaledPhysicalIntegrand_integrable a hRA).const_mul 4)
    exact (ae_restrict_mem hU).mono fun y hy => (hc y ⟨hy.1.le,hy.2.le⟩).1
  let y := R⁻¹ • x
  have hxy : R • y = x := by
    simp [y, smul_smul, hR0.ne']
  have hynorm : ‖y‖ = ‖x‖ / R := by
    rw [norm_dilated (inv_nonneg.mpr hR0.le), div_eq_mul_inv, mul_comm]
  have hy : y ∈ rescaledInnerAnnulus := by
    change 1 ≤ ‖y‖ ∧ ‖y‖ ≤ 2
    rw [hynorm, le_div_iff₀ hR0, div_le_iff₀ hR0]
    simpa using And.intro hx₁.le hx₂.le
  have hy' : y ∈ rescaledClosedAnnulus := ⟨(by norm_num : (1/2 : ℝ) ≤ 1).trans hy.1,
    hy.2.trans (by norm_num)⟩
  have he := MarkedAnnularEuclideanInputs.interior g C data ((le_max_right ..).trans hR) hclose u (A.rescaledPotential_smooth a hRA)
    (hnull a ha) y hy
  have hphysical := Real.sqrt_le_sqrt (hc y hy').2
  rw [hxy, Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 2)] at hphysical
  refine hphysical.trans ?_
  have hp := mul_le_mul_of_nonneg_left (he.trans (mul_le_mul_of_nonneg_left hcomp hB))
    (Real.sqrt_nonneg (2 : ℝ))
  exact hp.trans_eq (by ring)

/-- Supply the annular hypothesis used by the midpoint primitive proof. -/
theorem midpoint_annularEstimate_of_euclidean [CompactSpace M]
    [T2Space (TangentBundle I M)] (d : RiemannianHodgeContract I g ν p s)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ u v, g.inner p (F₀ u) (F₀ v) = inner ℝ u v)
    (hpos : 0 < poleTopFrameValue ν F₀) (data : MarkedAnnularEuclideanInputs g C)
    (a : DifferentialForm I (poleOpen p) 1)
    (ha : ∀ q, poleGaugeOperator I d e.logFactor e.smooth_logFactor a q = 0) :
    A.HasMidpointAnnularEstimate a := by
  obtain ⟨L,K,hL,hK,h⟩ := A.uniform_midpoint_annularEstimate_of_euclidean d F₀ hn ho hpos data
  exact ⟨L,K,hL,hK,fun R hR => h R hR a (fun q _ => ha q)⟩

end MarkedCartesianAtlas
end SmoothPoincare.MasterTwo
