import SmoothPoincare.QAF.MarkedFilling
import SmoothPoincare.QAF.DyadicGauge
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension

/-! # Gauge normalization at the second puncture

For Edward B. Baker III, 2 December 2026, with OpenAI Codex assistance.
QAF-F-B04/E05, Master-2 Theorems 1.5 and 1.6, checkout 273b3271.
The coefficient rows are given in the positive reflected chart. The gauge
is constructed on the original puncture and works for any replacement
matching the normalized primitive on the specified closed ball's exterior.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

namespace SecondPuncture

/-- Coefficients of Q*β in the raw pair order 01,02,03,12,13,23.
The row a gives β in the unit left-Kähler basis of the positive chart Qx. -/
def reflectedEndForm (a : Fin 3 → ℝ) : PoleTwoForm :=
  let k := (Real.sqrt 2)⁻¹
  covariantExteriorBridge PoleModel 2 (flatCoordinateExteriorTensor
    ![a 0 * k, a 1 * k, -(a 2 * k), a 2 * k, a 1 * k, -(a 0 * k)])

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

def radial (T : MarkedEnd I p) (a : Fin 3 → ℝ) : DifferentialForm I T.neighborhood 1 :=
  (constantEulerPrimitive (reflectedEndForm a)).pullback T.invertedCoord T.invertedCoord_smooth

def exterior (p : M) (D : Set M) (hD : IsClosed D) : Opens M :=
  poleOpen p ⊓ ⟨Dᶜ, hD.isOpen_compl⟩

theorem exterior_le_twice {D : Set M} (hD : IsClosed D) (hq : q ∈ interior D) :
    exterior p D hD ≤ twicePunctured p q :=
  fun _ hx => ⟨hx.1, fun he => hx.2 (he ▸ interior_subset hq)⟩

abbrev dGauge {U : Opens M} (g : C^∞⟮I, U; ℝ⟯) : DifferentialForm I U 1 :=
  (DifferentialForm.ofFunctionMap g).exteriorDerivative

/-- Subtract on V the restriction of the differential of the very same function on X. -/
def normalized (A : DifferentialForm I (twicePunctured p q) 1)
    (g : C^∞⟮I, poleOpen p; ℝ⟯) : DifferentialForm I (twicePunctured p q) 1 :=
  A - restrictSmoothFormOfLE inf_le_left (dGauge g)

/-- One physical tail, one cutoff and the original component labels.
The replacement is universally quantified after the gauge is constructed. -/
def EndGaugeConclusion {n : ℕ} (T : MarkedEnd I p)
    (D : Set M) (hD : IsClosed D) (hq : q ∈ interior D)
    (hclear : T.neighborhood ≤ exterior p D hD)
    (a : Fin n → Fin 3 → ℝ) (A : Fin n → DifferentialForm I (twicePunctured p q) 1) : Prop :=
  let hWV := exterior_le_twice (p := p) hD hq
  let hNV := hclear.trans hWV
  let hNX : T.neighborhood ≤ poleOpen p := hclear.trans inf_le_left
  ∃ (G : Opens M) (hG : G ≤ T.neighborhood) (χ : C^∞⟮I, poleOpen p; ℝ⟯)
    (f : Fin n → C^∞⟮I, T.neighborhood; ℝ⟯) (g : Fin n → C^∞⟮I, poleOpen p; ℝ⟯),
    T.heldTail ⊆ (G : Set M) ∧
    tsupport (χ : poleOpen p → ℝ) ⊆ {x | x.val ∈ T.neighborhood} ∧
    (∀ x : G, χ (Opens.inclusion (hG.trans hNX) x) = 1) ∧
    (∀ i, dGauge (f i) = restrictSmoothFormOfLE hNV (A i) - radial T (a i)) ∧
    (∀ i (x : T.neighborhood), g i (Opens.inclusion hNX x) =
      χ (Opens.inclusion hNX x) * f i x) ∧
    (∀ i (x : poleOpen p), x.val ∉ T.neighborhood → g i x = 0) ∧
    (∀ i, (normalized (A i) (g i)).exteriorDerivative = (A i).exteriorDerivative) ∧
    (∀ i, restrictSmoothFormOfLE (hG.trans hNV) (normalized (A i) (g i)) =
      restrictSmoothFormOfLE hG (radial T (a i))) ∧
    (∀ B : Fin n → DifferentialForm I (poleOpen p) 1,
      (∀ i, restrictSmoothFormOfLE (show exterior p D hD ≤ poleOpen p from inf_le_left) (B i) =
        restrictSmoothFormOfLE hWV (normalized (A i) (g i))) →
      ∀ i, (B i + dGauge (g i)).exteriorDerivative = (B i).exteriorDerivative ∧
        restrictSmoothFormOfLE (show exterior p D hD ≤ poleOpen p from inf_le_left)
          (B i + dGauge (g i)) = restrictSmoothFormOfLE hWV (A i))

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)

/-- The radial curvature equality has two actual tangent slots on the marked open. -/
theorem radial_curvature (T : MarkedEnd I p) (a : Fin 3 → ℝ)
    (x : T.neighborhood) :
    (radial T a).exteriorDerivative x =
      (reflectedEndForm a).compContinuousLinearMap (mfderiv I 𝓘₄ T.invertedCoord x) := by
  rw [radial, ← DifferentialForm.exteriorDerivative_pullback, DifferentialForm.pullback_apply,
    constantEulerPrimitive_curvature]
  rfl

private abbrev cartesian := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis

/-- The unit scalar row in QAF equation `eq:end`. -/
theorem firstRow_eq_rawBeta : reflectedEndForm ![1, 0, 0] = rawBeta := by
  let k := (Real.sqrt 2)⁻¹
  apply congrArg (fun a => covariantExteriorBridge PoleModel 2 (flatCoordinateExteriorTensor a))
  change ![![1, 0, 0] 0 * k, ![1, 0, 0] 1 * k, -(![1, 0, 0] 2 * k),
    ![1, 0, 0] 2 * k, ![1, 0, 0] 1 * k, -(![1, 0, 0] 0 * k)] =
    ![k, 0, 0, 0, 0, -k]
  funext i
  fin_cases i <;> simp

omit [I.Boundaryless] in
/-- The same radial one-form on the actual marked neighborhood. -/
theorem firstRadial_eq_endPrimitive (T : MarkedEnd I p) :
    radial T ![1, 0, 0] = T.endPrimitive := by
  rw [radial, firstRow_eq_rawBeta]
  rfl

/-- Polarized wedge identity on the raw increasing frame. -/
theorem reflectedEndForm_wedge (a b : Fin 3 → ℝ) :
    wedgeProduct (reflectedEndForm a) (reflectedEndForm b)
      (ContinuousLinearMap.mul ℝ ℝ) cartesian =
      -(a 0 * b 0 + a 1 * b 1 + a 2 * b 2) := by
  rw [reflectedEndForm, reflectedEndForm, ← covariantExteriorBridge_wedge,
    ← flatCoordinateTopWedge_eq_exterior]
  have h : ((Real.sqrt 2)⁻¹) ^ 2 = (1 / 2 : ℝ) := by
    rw [inv_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
    norm_num
  norm_num [flatCoordinateTopWedge]
  linear_combination -(2 * a 0 * b 0 + 2 * a 1 * b 1 + 2 * a 2 * b 2) * h

/-- Evaluation on the increasing positive source frame includes the determinant
of the actual derivative of pole inversion. -/
theorem reflectedEndForm_wedge_inversion (a b : Fin 3 → ℝ) (y : PoleModel) :
    wedgeProduct (reflectedEndForm a) (reflectedEndForm b) (ContinuousLinearMap.mul ℝ ℝ)
      (fun i => fderiv ℝ poleInversion y (cartesian i)) =
      -(a 0 * b 0 + a 1 * b 1 + a 2 * b 2) *
        LinearMap.det (fderiv ℝ poleInversion y).toLinearMap := by
  let square := wedgeProduct (reflectedEndForm a) (reflectedEndForm b)
    (ContinuousLinearMap.mul ℝ ℝ)
  let B := fderiv ℝ poleInversion y
  change square.toAlternatingMap (B.toLinearMap ∘ cartesian) =
    -(a 0 * b 0 + a 1 * b 1 + a 2 * b 2) * B.toLinearMap.det
  rw [square.toAlternatingMap.eq_smul_basis_det cartesian, AlternatingMap.smul_apply,
    smul_eq_mul, Module.Basis.det_comp, Module.Basis.det_self, mul_one]
  exact congrArg (fun r => r * B.toLinearMap.det) (reflectedEndForm_wedge a b)

theorem reflectedEndForm_square_inversion_pos {a : Fin 3 → ℝ} (ha : a ≠ 0)
    {y : PoleModel} (hy : y ≠ 0) :
    0 < wedgeProduct (reflectedEndForm a) (reflectedEndForm a) (ContinuousLinearMap.mul ℝ ℝ)
      (fun i => fderiv ℝ poleInversion y (cartesian i)) := by
  have hnorm : 0 < a 0 * a 0 + a 1 * a 1 + a 2 * a 2 := by
    by_contra! h
    have h0 : a 0 = 0 := by nlinarith [sq_nonneg (a 1), sq_nonneg (a 2)]
    have h1 : a 1 = 0 := by nlinarith [sq_nonneg (a 0), sq_nonneg (a 2)]
    have h2 : a 2 = 0 := by nlinarith [sq_nonneg (a 0), sq_nonneg (a 1)]
    apply ha
    funext i
    fin_cases i <;> assumption
  rw [reflectedEndForm_wedge_inversion]
  exact mul_pos_of_neg_of_neg (neg_neg_of_pos hnorm) (det_fderiv_poleInversion_neg hy)

private def minor (v w : PoleModel) (i j : Fin 4) : ℝ :=
  cartesian.dualBasis i v * cartesian.dualBasis j w -
    cartesian.dualBasis j v * cartesian.dualBasis i w

private theorem decoded_apply (a : Fin 6 → ℝ) (v w : PoleModel) :
    covariantExteriorBridge PoleModel 2 (flatCoordinateExteriorTensor a) ![v, w] =
      a 0 * minor v w 0 1 + a 1 * minor v w 0 2 + a 2 * minor v w 0 3 +
        a 3 * minor v w 1 2 + a 4 * minor v w 1 3 + a 5 * minor v w 2 3 := by
  let pair : Fin 6 → Fin 2 → Fin 4 :=
    ![![0, 1], ![0, 2], ![0, 3], ![1, 2], ![1, 3], ![2, 3]]
  change covariantExteriorBridge PoleModel 2
    (∑ i, a i • exteriorPower.ιMulti ℝ 2 (fun j => cartesian.dualBasis (pair i j))) ![v, w] = _
  simp only [_root_.map_sum, _root_.map_smul, ContinuousAlternatingMap.sum_apply,
    ContinuousAlternatingMap.smul_apply, smul_eq_mul, covariantExteriorBridge_apply_ιMulti,
    Matrix.det_fin_two, Matrix.of_apply, Matrix.cons_val_zero]
  simp [Fin.sum_univ_succ, pair, minor]
  ring

/-- The last-coordinate reflection specified by its action on Cartesian coefficients. -/
def lastReflection (v : PoleModel) : PoleModel :=
  WithLp.toLp 2 (fun i => if i = 3 then -v.ofLp i else v.ofLp i)

/-- The reflected end form is the pullback of the normalized left-Kähler row, evaluated
on every pair of vectors. The sign of the 03 coefficient is visible in this identity. -/
theorem reflectedEndForm_apply (a : Fin 3 → ℝ) (v w : PoleModel) :
    reflectedEndForm a ![v, w] =
      covariantExteriorBridge PoleModel 2 (flatCoordinateExteriorTensor
        ![a 0 * (Real.sqrt 2)⁻¹, a 1 * (Real.sqrt 2)⁻¹, a 2 * (Real.sqrt 2)⁻¹,
          a 2 * (Real.sqrt 2)⁻¹, -(a 1 * (Real.sqrt 2)⁻¹), a 0 * (Real.sqrt 2)⁻¹])
        ![lastReflection v, lastReflection w] := by
  rw [reflectedEndForm, decoded_apply, decoded_apply]
  norm_num [minor, lastReflection, WithLp.ofLp_toLp]
  ring

set_option backward.isDefEq.respectTransparency false

omit [T2Space M] in
private theorem d_sub_exact {U : Opens M} (A : DifferentialForm I U 1) (g : C^∞⟮I, U; ℝ⟯) :
    (A - dGauge g).exteriorDerivative = A.exteriorDerivative := by
  change DifferentialForm.exteriorDerivativeLinearMap 1 (A - dGauge g) = _
  rw [map_sub]
  change A.exteriorDerivative - (DifferentialForm.ofFunctionMap g).exteriorDerivative.exteriorDerivative = _
  rw [DifferentialForm.exteriorDerivative_sq, sub_zero]

omit [T2Space M] in
private theorem d_add_exact {U : Opens M} (A : DifferentialForm I U 1) (g : C^∞⟮I, U; ℝ⟯) :
    (A + dGauge g).exteriorDerivative = A.exteriorDerivative := by
  rw [dGauge, DifferentialForm.exteriorDerivative_add, DifferentialForm.exteriorDerivative_sq, add_zero]

private def restrictFun {U V : Opens M} (h : V ≤ U) (g : C^∞⟮I, U; ℝ⟯) : C^∞⟮I, V; ℝ⟯ :=
  ⟨g ∘ Opens.inclusion h, g.contMDiff.comp (contMDiff_inclusion h)⟩

omit [T2Space M] in
private theorem restrictExact {U V : Opens M} (h : V ≤ U) (g : C^∞⟮I, U; ℝ⟯) :
    restrictSmoothFormOfLE h (dGauge g) = dGauge (restrictFun h g) := by
  rw [restrictSmoothFormOfLE, dGauge, dGauge,
    DifferentialForm.exteriorDerivative_pullback]
  congr 1

omit [T2Space M] [I.Boundaryless] in
private theorem restrictAdd {U V : Opens M} (h : V ≤ U) (A B : DifferentialForm I U 1) :
    restrictSmoothFormOfLE h (A + B) = restrictSmoothFormOfLE h A + restrictSmoothFormOfLE h B :=
  map_add (DifferentialForm.pullbackLinearMap (Opens.inclusion h) (contMDiff_inclusion h) 1) A B

omit [T2Space M] [I.Boundaryless] in
private theorem restrictComposition {U V W : Opens M} (hv : V ≤ U) (hw : W ≤ V)
    (A : DifferentialForm I U 1) :
    restrictSmoothFormOfLE (hw.trans hv) A =
      restrictSmoothFormOfLE hw (restrictSmoothFormOfLE hv A) := by
  apply ContMDiffSection.ext
  intro x
  simp only [restrictSmoothFormOfLE_apply]

omit [T2Space M] in
private theorem restore {U V W : Opens M} (hv : V ≤ U) (hw : W ≤ V)
    (A : DifferentialForm I V 1) (B : DifferentialForm I U 1) (g : C^∞⟮I, U; ℝ⟯)
    (h : restrictSmoothFormOfLE (hw.trans hv) B =
      restrictSmoothFormOfLE hw (A - dGauge (restrictFun hv g))) :
    restrictSmoothFormOfLE (hw.trans hv) (B + dGauge g) = restrictSmoothFormOfLE hw A := by
  rw [restrictAdd, h, restrictComposition hv hw, restrictExact,
    ← restrictAdd, sub_add_cancel]
private def chartTailHomeomorph (T : MarkedEnd I p) :
    T.neighborhood ≃ₜ {y : PoleModel // 0 < ‖y‖ ∧ ‖y‖ < T.outer} where
  toFun x := ⟨T.poleChart.chart x.val, ⟨norm_pos_iff.mpr (fun hz =>
      x.property.1 (T.poleChart.chart.injOn x.property.2.1 T.poleChart.pole_mem
        (hz.trans T.poleChart.pole_eq_zero.symm))),
    mem_ball_zero_iff.mp x.property.2.2⟩⟩
  invFun y := by
    have htarget : y.val ∈ T.poleChart.chart.target :=
      T.ball_in_chart (mem_closedBall_zero_iff.mpr y.property.2.le)
    refine ⟨T.poleChart.chart.symm y.val, ⟨?_, T.poleChart.chart.map_target htarget, ?_⟩⟩
    · intro hp
      exact (norm_pos_iff.mp y.property.1)
        ((T.poleChart.chart.right_inv htarget).symm.trans
          ((congrArg T.poleChart.chart hp).trans T.poleChart.pole_eq_zero))
    · change T.poleChart.chart (T.poleChart.chart.symm y.val) ∈ ball 0 T.outer
      exact (congrArg (fun z : PoleModel => z ∈ ball 0 T.outer)
        (T.poleChart.chart.right_inv htarget)).mpr (mem_ball_zero_iff.mpr y.property.2)
  left_inv x := Subtype.ext (T.poleChart.chart.left_inv x.property.2.1)
  right_inv y := Subtype.ext (T.poleChart.chart.right_inv
    (T.ball_in_chart (mem_closedBall_zero_iff.mpr y.property.2.le)))
  continuous_toFun :=
    (T.poleChart.chart.contMDiffOn.continuousOn.comp_continuous continuous_subtype_val
      fun x => x.property.2.1).subtype_mk _
  continuous_invFun :=
    (T.poleChart.chart.symm.contMDiffOn.continuousOn.comp_continuous continuous_subtype_val
      fun (y : {y : PoleModel // 0 < ‖y‖ ∧ ‖y‖ < T.outer}) =>
        T.ball_in_chart (mem_closedBall_zero_iff.mpr y.property.2.le)).subtype_mk _

private def tailRescale {r : ℝ} (hr : 0 < r) :
    {y : PoleModel // 0 < ‖y‖ ∧ ‖y‖ < r} ≃ₜ {y : PoleModel // 0 < ‖y‖ ∧ ‖y‖ < 1} where
  toFun y := ⟨r⁻¹ • y.val, by
    rw [norm_smul, Real.norm_of_nonneg (by positivity), ← div_eq_inv_mul]
    exact ⟨div_pos y.property.1 hr, (div_lt_one hr).mpr y.property.2⟩⟩
  invFun y := ⟨r • y.val, by
    rw [norm_smul, Real.norm_of_nonneg hr.le]
    exact ⟨mul_pos hr y.property.1, by nlinarith [mul_pos hr (sub_pos.mpr y.property.2)]⟩⟩
  left_inv y := Subtype.ext (smul_inv_smul₀ hr.ne' y.val)
  right_inv y := Subtype.ext (inv_smul_smul₀ hr.ne' y.val)
  continuous_toFun := (continuous_subtype_val.const_smul r⁻¹).subtype_mk _
  continuous_invFun := (continuous_subtype_val.const_smul r).subtype_mk _

omit [I.Boundaryless] in
private theorem tailSimplyConnected (T : MarkedEnd I p) : SimplyConnectedSpace T.neighborhood := by
  let : SimplyConnectedSpace RoundLink :=
    DifferentialGeometry.Topology.simplyConnectedSpace_sphere_of_two_le (by decide : 2 ≤ 3)
  let := DifferentialGeometry.Topology.simplyConnectedSpace_annulus (E := PoleModel)
    (show 0 ≤ (0 : ℝ) from le_rfl) zero_lt_one
  exact ((chartTailHomeomorph T).trans
    (tailRescale (T.held_pos.trans T.margin))).toHomotopyEquiv.simplyConnectedSpace

/-- The scalar primitive uses simple connectivity of the tail alone. -/
private theorem normalizingPotential (T : MarkedEnd I p)
    (hNV : T.neighborhood ≤ twicePunctured p q)
    (A : DifferentialForm I (twicePunctured p q) 1) (L : DifferentialForm I T.neighborhood 1)
    (h : restrictSmoothFormOfLE hNV A.exteriorDerivative = L.exteriorDerivative) :
    ∃ f : C^∞⟮I, T.neighborhood; ℝ⟯,
      dGauge f = restrictSmoothFormOfLE hNV A - L := by
  let := tailSimplyConnected T
  apply exists_function_primitive_of_simplyConnected
  change DifferentialForm.exteriorDerivativeLinearMap 1 (_ - _) = 0
  rw [map_sub]
  change (restrictSmoothFormOfLE hNV A).exteriorDerivative - L.exteriorDerivative = 0
  rw [curvature_restrict, h, sub_self]

omit [T2Space M] [IsManifold I ∞ M] [I.Boundaryless] in
/-- Extend by zero on the puncture. The ambient closed set may contain the deleted pole. -/
private theorem extendSupported {X G : Opens M} (hGX : G ≤ X)
    (K : Set M) (hK : IsClosed K) (hKX : (X : Set M) ∩ K ⊆ G)
    (f : C^∞⟮I, G; ℝ⟯) (hf₀ : ∀ x : G, x.val ∉ K → f x = 0) :
    ∃ g : C^∞⟮I, X; ℝ⟯, (∀ x : G, g (Opens.inclusion hGX x) = f x) ∧
      tsupport (g : X → ℝ) ⊆ Subtype.val ⁻¹' K := by
  let F : M → ℝ := Function.extend (Subtype.val : G → M) f 0
  have hF : ∀ x : G, F x.val = f x := fun x => Subtype.val_injective.extend_apply f 0 x
  have hzero : EqOn F 0 Kᶜ := by
    intro y hy
    by_cases hyG : y ∈ G
    · exact (hF ⟨y, hyG⟩).trans (hf₀ ⟨y, hyG⟩ hy)
    · apply Function.extend_apply' _ _ _
      rintro ⟨⟨x, hx⟩, rfl⟩
      exact hyG hx
  have hF_smooth : ContMDiff I 𝓘(ℝ, ℝ) ∞ (fun x : X => F x.val) := by
    intro x
    apply contMDiffAt_subtype_iff.mpr
    by_cases hg : x.val ∈ G
    · apply (contMDiffAt_subtype_iff (x := (⟨x.val, hg⟩ : G))).mp
      simpa only [hF] using f.contMDiff.contMDiffAt (x := (⟨x.val, hg⟩ : G))
    · have hk : x.val ∉ K := fun h => hg (hKX ⟨x.property, h⟩)
      exact contMDiffAt_const.congr_of_eventuallyEq
        (hzero.eventuallyEq_of_mem (hK.isOpen_compl.mem_nhds hk))
  refine ⟨⟨_, hF_smooth⟩, hF, ?_⟩
  apply closure_minimal _ (hK.preimage continuous_subtype_val)
  intro x hx
  by_contra hn
  exact hx (hzero hn)


private def closedCore (T : MarkedEnd I p) (r : ℝ) : Set M :=
  T.poleChart.chart.symm '' closedBall 0 r

private def openCore (T : MarkedEnd I p) (r : ℝ) : Opens M :=
  ⟨T.poleChart.chart.source ∩ T.poleChart.chart ⁻¹' ball 0 r,
    T.poleChart.chart.contMDiffOn.continuousOn.isOpen_inter_preimage
      T.poleChart.chart.open_source isOpen_ball⟩

omit [T2Space M] [I.Boundaryless] in
private theorem mem_closedCore (T : MarkedEnd I p) {r : ℝ} (hr : r ≤ T.outer) {x : M} :
    x ∈ closedCore T r ↔ x ∈ T.poleChart.chart.source ∧ T.poleChart.chart x ∈ closedBall 0 r := by
  constructor
  · rintro ⟨y, hy, rfl⟩
    have ht := T.ball_in_chart (closedBall_subset_closedBall hr hy)
    exact ⟨T.poleChart.chart.map_target ht,
      (congrArg (fun z : PoleModel => z ∈ closedBall 0 r)
        (T.poleChart.chart.right_inv ht)).mpr hy⟩
  · rintro ⟨hx, hm⟩
    exact ⟨_, hm, T.poleChart.chart.left_inv hx⟩

omit [I.Boundaryless] in
private theorem isClosed_closedCore (T : MarkedEnd I p) {r : ℝ} (hr : r ≤ T.outer) :
    IsClosed (closedCore T r) :=
  ((isCompact_closedBall 0 r).image_of_continuousOn
    (T.poleChart.chart.symm.contMDiffOn.continuousOn.mono
      ((closedBall_subset_closedBall hr).trans T.ball_in_chart))).isClosed

omit [T2Space M] [I.Boundaryless] in
private theorem closedCore_subset_openCore (T : MarkedEnd I p) {r s : ℝ} (hr : r ≤ T.outer)
    (hrs : r < s) : closedCore T r ⊆ (openCore T s : Set M) := by
  intro x hx
  obtain ⟨hs, hb⟩ := (mem_closedCore T hr).mp hx
  exact ⟨hs, closedBall_subset_ball hrs hb⟩

omit [I.Boundaryless] in
/-- The plateau and cutoff depend only on the chart radii. -/
private theorem exists_sharedTailCutoff (T : MarkedEnd I p) :
    ∃ G₀ : Opens M, ∃ hG₀ : G₀ ≤ T.neighborhood,
    ∃ χ : C^∞⟮I, poleOpen p; ℝ⟯,
      T.heldTail ⊆ (G₀ : Set M) ∧
      tsupport (χ : poleOpen p → ℝ) ⊆ Subtype.val ⁻¹' (T.neighborhood : Set M) ∧
      (∀ x : G₀, χ (Opens.inclusion (hG₀.trans inf_le_left) x) = 1) ∧
      (∀ f : C^∞⟮I, T.neighborhood; ℝ⟯, ∃ g : C^∞⟮I, poleOpen p; ℝ⟯,
        (∀ x : T.neighborhood, g (Opens.inclusion inf_le_left x) =
          χ (Opens.inclusion inf_le_left x) * f x) ∧
        (∀ x : poleOpen p, x.val ∉ T.neighborhood → g x = 0)) := by
  obtain ⟨r₁, h₁, hr₁⟩ := exists_between T.margin
  obtain ⟨r₂, h₂, hr₂⟩ := exists_between hr₁
  let b : ContDiffBump (0 : PoleModel) := ⟨r₁, r₂, T.held_pos.trans h₁, h₂⟩
  have hSmoothChart : ContMDiff I 𝓘₄ ∞
      (fun x : T.neighborhood => T.poleChart.chart x.val) := by
    intro x
    exact (T.poleChart.chart.contMDiffOn.contMDiffAt
      (T.poleChart.chart.open_source.mem_nhds x.property.2.1)).comp x
        contMDiff_subtype_val.contMDiffAt
  let localCutoff : C^∞⟮I, T.neighborhood; ℝ⟯ :=
    ⟨fun x => b (T.poleChart.chart x.val), b.contDiff.contMDiff.comp hSmoothChart⟩
  have hzero (x : T.neighborhood) (hx : x.val ∉ closedCore T r₂) : localCutoff x = 0 := by
    apply b.zero_of_le_dist
    have hnot : T.poleChart.chart x.val ∉ closedBall (0 : PoleModel) r₂ :=
      fun h => hx ((mem_closedCore T hr₂.le).mpr ⟨x.property.2.1, h⟩)
    exact (lt_of_not_ge hnot).le
  have hKX : (poleOpen p : Set M) ∩ closedCore T r₂ ⊆ T.neighborhood :=
    fun _ hx => ⟨hx.1, closedCore_subset_openCore T hr₂.le hr₂ hx.2⟩
  obtain ⟨χ, hχ, hsupp⟩ := extendSupported (show T.neighborhood ≤ poleOpen p from inf_le_left)
    (closedCore T r₂) (isClosed_closedCore T hr₂.le) hKX localCutoff hzero
  let G₀ := poleOpen p ⊓ openCore T r₁
  have hG₀ : G₀ ≤ T.neighborhood :=
    fun _ hx => ⟨hx.1, hx.2.1, ball_subset_ball hr₁.le hx.2.2⟩
  refine ⟨G₀, hG₀, χ, ?_, ?_, ?_, ?_⟩
  · rintro x ⟨⟨hp, hs⟩, hb⟩
    exact ⟨hp, hs, closedBall_subset_ball h₁ hb⟩
  · exact hsupp.trans fun x hx => hKX ⟨x.property, hx⟩
  · intro x
    have hx : Opens.inclusion (hG₀.trans inf_le_left) x =
        Opens.inclusion (show T.neighborhood ≤ poleOpen p from inf_le_left)
          (Opens.inclusion hG₀ x) := Subtype.ext rfl
    rw [hx, hχ]
    exact b.one_of_mem_closedBall (ball_subset_closedBall x.property.2.2)
  · intro f
    let fn : C^∞⟮I, T.neighborhood; ℝ⟯ :=
      ⟨fun x => localCutoff x * f x, localCutoff.contMDiff.mul f.contMDiff⟩
    have hf₀ (x : T.neighborhood) (hx : x.val ∉ closedCore T r₂) : fn x = 0 := by
      change localCutoff x * f x = 0
      rw [hzero x hx, zero_mul]
    obtain ⟨g, hg, hgs⟩ := extendSupported (show T.neighborhood ≤ poleOpen p from inf_le_left)
      (closedCore T r₂) (isClosed_closedCore T hr₂.le) hKX fn hf₀
    refine ⟨g, fun x => (hg x).trans ?_, ?_⟩
    · exact congrArg (fun z : ℝ => z * f x) (hχ x).symm
    · intro x hx
      by_contra hne
      exact hx (hKX ⟨x.property, hgs (subset_tsupport _ hne)⟩)


omit [T2Space M] [I.Boundaryless] in
private theorem restrictSub {U V : Opens M} (h : V ≤ U) (A B : DifferentialForm I U 1) :
    restrictSmoothFormOfLE h (A - B) = restrictSmoothFormOfLE h A - restrictSmoothFormOfLE h B :=
  map_sub (DifferentialForm.pullbackLinearMap (Opens.inclusion h) (contMDiff_inclusion h) 1) A B


end SecondPuncture

open SecondPuncture

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

/-- Normalize the prescribed end by a supported exact gauge on the original puncture.
Adding the same differential to any relative replacement recovers each original
one-form on the entire exterior. -/
theorem normalizeEndGauge_restoreExterior {n : ℕ} (T : MarkedEnd I p) (D : Set M) (hD : IsClosed D)
    (_hDX : D ⊆ (poleOpen p : Set M)) (hq : q ∈ interior D)
    (hclear : T.neighborhood ≤ exterior p D hD)
    (a : Fin n → Fin 3 → ℝ) (A : Fin n → DifferentialForm I (twicePunctured p q) 1)
    (hcurv : ∀ i, restrictSmoothFormOfLE (hclear.trans (exterior_le_twice hD hq))
      (A i).exteriorDerivative = (radial T (a i)).exteriorDerivative) :
    EndGaugeConclusion T D hD hq hclear a A := by
  let hWV := exterior_le_twice (p := p) hD hq
  let hNV := hclear.trans hWV
  let hVX : twicePunctured p q ≤ poleOpen p := inf_le_left
  let hNX : T.neighborhood ≤ poleOpen p := inf_le_left
  obtain ⟨G, hG, χ, hheld, hχ, hplateau, hg⟩ := exists_sharedTailCutoff T
  choose f hf using fun i => normalizingPotential T hNV (A i) (radial T (a i)) (hcurv i)
  choose g hgprod hgzero using fun i => hg (f i)
  refine ⟨G, hG, χ, f, g, hheld, hχ, hplateau, hf, hgprod, hgzero, ?_, ?_, ?_⟩
  · intro i
    change (A i - restrictSmoothFormOfLE hVX (dGauge (g i))).exteriorDerivative = _
    rw [restrictExact]
    exact d_sub_exact (A i) (restrictFun hVX (g i))
  · intro i
    have heq : restrictFun (hG.trans hNX) (g i) = restrictFun hG (f i) := by
      apply ContMDiffMap.ext
      intro x
      have hx : Opens.inclusion (hG.trans hNX) x =
          Opens.inclusion hNX (Opens.inclusion hG x) := Subtype.ext rfl
      change g i (Opens.inclusion (hG.trans hNX) x) = f i (Opens.inclusion hG x)
      rw [hx, hgprod i]
      have hχx : χ (Opens.inclusion hNX (Opens.inclusion hG x)) = 1 := by
        rw [← hx]
        exact hplateau x
      rw [hχx, one_mul]
    have hd : restrictSmoothFormOfLE (hG.trans hNX) (dGauge (g i)) =
        restrictSmoothFormOfLE hG (dGauge (f i)) := by
      rw [restrictExact, restrictExact, heq]
    unfold normalized
    rw [restrictSub, ← restrictComposition hVX (hG.trans hNV), hd, hf, restrictSub,
      restrictComposition hNV hG, sub_sub_cancel]
  · intro B hB i
    constructor
    · exact d_add_exact (B i) (g i)
    · apply restore hVX hWV (A i) (B i) (g i)
      rw [← restrictExact]
      exact hB i

end SmoothPoincare.QAF
