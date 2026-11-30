import SmoothPoincare.MasterTwo.WeightedComplexTestClosure
import SmoothPoincare.MasterTwo.WeightedCylinderAdjoint

/-! # The dual of the actual complex radius-multiplied map
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602. The test is in the linear slot of the Hermitian pairing.
A dual null distribution annihilates all global tests in the image of rD. -/
noncomputable section
open MeasureTheory DifferentialGeometry Filter
open scoped Manifold Topology ContDiff RealInnerProductSpace
namespace SmoothPoincare.MasterTwo

section Riesz
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]

/-- A complex-linear functional represented by the Hermitian dual vector u+iv. -/
def hilbertComplexHermitianDual (u v : E) : (E →L[ℝ] ℂ) →L[ℂ] ℂ where
  toFun z := z u - Complex.I * z v
  map_add' z w := by simp [mul_add]; ring
  map_smul' c z := by simp [smul_eq_mul]; ring
  cont := (continuous_id.clm_apply continuous_const).sub
    (continuous_const.mul (continuous_id.clm_apply continuous_const))

/-- All continuous complex-linear functionals have this form, including in
the operator-norm Riesz model used for the atlas completion. -/
theorem hilbertComplexHermitianDual_surjective (L : (E →L[ℝ] ℂ) →L[ℂ] ℂ) :
    ∃ u v, L = hilbertComplexHermitianDual u v := by
  let l := (L.restrictScalars ℝ).comp hilbertComplexReal
  obtain ⟨u,w,h⟩ := hilbertComplexPair_surjective l
  refine ⟨u,-w,?_⟩
  have he (x : E) : L (hilbertComplexReal x) =
      hilbertComplexHermitianDual u (-w) (hilbertComplexReal x) := by
    have hx := DFunLike.congr_fun h x
    change hilbertComplexPair u w x = L (hilbertComplexReal x) at hx
    rw [← hx, hilbertComplexPair_apply]
    change _ = (inner ℝ x u : ℂ) - Complex.I * (inner ℝ x (-w) : ℂ)
    rw [real_inner_comm x u, inner_neg_right, real_inner_comm x w]
    push_cast
    ring
  ext1 z
  obtain ⟨a,b,rfl⟩ := hilbertComplexPair_surjective z
  simp only [hilbertComplexPair_split, map_add, map_smul, he]

omit [CompleteSpace E] in
/-- Transport of the two annihilator equations under real changes of norm. -/
theorem hilbertComplexHermitianDual_annihilator_iff {F G K' : Type*}
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
    [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G]
    [NormedAddCommGroup K'] [InnerProductSpace ℝ K'] [CompleteSpace K']
    (D : E →L[ℝ] F) (T : G →L[ℝ] K') (S : E ≃L[ℝ] G) (K : F ≃L[ℝ] K')
    (commute : ∀ v, T (S v) = K (D v)) (L : (K' →L[ℝ] ℂ) →L[ℂ] ℂ) (y₁ y₂ : F)
    (hv : ∀ z, L (hilbertComplexEquiv K z) = z y₁ - Complex.I * z y₂) :
    (∀ a, L (hilbertComplexOperator T a) = 0) ↔ y₁ ∈ D.rangeᗮ ∧ y₂ ∈ D.rangeᗮ := by
  have eval (u v) :
      L (hilbertComplexOperator T (hilbertComplexPair (S u) (S v))) =
        hilbertComplexPair (D u) (D v) y₁ - Complex.I * hilbertComplexPair (D u) (D v) y₂ := by
    rw [hilbertComplexOperator_pair,commute,commute,← hv (hilbertComplexPair (D u) (D v))]
    exact congrArg L (hilbertComplexOperator_pair K.toContinuousLinearMap (D u) (D v)).symm
  constructor
  · intro hall
    have hr (v) : inner ℝ (D v) y₁ = 0 ∧ inner ℝ (D v) y₂ = 0 := by
      have hh := hall (hilbertComplexPair (S v) (S 0))
      rw [eval] at hh
      constructor
      · simpa [hilbertComplexPair_apply] using congrArg Complex.re hh
      · simpa [hilbertComplexPair_apply] using congrArg Complex.im hh
    constructor
    · apply (Submodule.mem_orthogonal D.range y₁).mpr
      rintro _ ⟨v,rfl⟩
      exact (hr v).1
    · apply (Submodule.mem_orthogonal D.range y₂).mpr
      rintro _ ⟨v,rfl⟩
      exact (hr v).2
  · rintro ⟨h₁,h₂⟩ z
    obtain ⟨u,v,rfl⟩ := hilbertComplexPair_surjective z
    obtain ⟨u,rfl⟩ := S.surjective u
    obtain ⟨v,rfl⟩ := S.surjective v
    rw [eval,hilbertComplexPair_apply,hilbertComplexPair_apply]
    have a (x : E) := (Submodule.mem_orthogonal D.range y₁).mp h₁ (D x) ⟨x,rfl⟩
    have b (x : E) := (Submodule.mem_orthogonal D.range y₂).mp h₂ (D x) ⟨x,rfl⟩
    simp only [a,b,Complex.ofReal_zero,mul_zero,add_zero,sub_zero]

end Riesz

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [SigmaCompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {d : RiemannianHodgeContract I g ν p s} {A : MarkedCartesianAtlas C e g}
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g
local notation "X" => poleOpen p

namespace MarkedFiniteAtlasNorms
variable (N : MarkedFiniteAtlasNorms d A) (δ : ℝ)

/-- Multiplication by r followed by identity on the overlapping global tests. -/
def radiusTargetEquiv : PoleGaugeL2Completion I d e δ ≃L[ℝ]
    IntegratedTestCompletion (N.target (δ+1)).pairing μ :=
  (markedTargetWeightIsometry d e δ (δ+1)).toContinuousLinearEquiv.trans
    (integratedOverlapEquiv (N.target (δ+1)) μ)

omit [I.Boundaryless] in
set_option backward.isDefEq.respectTransparency false in
private theorem pullback_test (u : poleGaugeTargetTests I d) :
    (N.radiusTargetEquiv δ).symm (integratedTestInclusion (N.target (δ+1)).pairing μ u) =
      integratedTestInclusion (poleGaugeTargetPairing I d e δ) μ (markedTargetShiftTest d e (δ+1) δ u) := by
  apply (N.radiusTargetEquiv δ).injective
  rw [ContinuousLinearEquiv.apply_symm_apply]
  change _ = integratedOverlapEquiv _ μ (markedTargetWeightIsometry d e δ (δ+1) _)
  let v := markedTargetShiftTest d e (δ+1) δ u
  have h := markedTargetWeightIsometry_test d e δ (δ+1) v
  refine Eq.trans ?_ (congrArg (integratedOverlapEquiv (N.target (δ+1)) μ) h.symm)
  refine Eq.trans ?_ (integratedOverlapEquiv_apply_test (N.target (δ+1)) μ _).symm
  exact congrArg (integratedTestInclusion (N.target (δ+1)).pairing μ)
    (markedTargetShiftTest_inverse d e (δ+1) δ u).symm

/-- The global density-current of a physical field on a target test of rD.
It makes sense before a Hilbert weight or a paper chart has been selected. -/
def _root_.SmoothPoincare.MasterTwo.markedAdjointCurrent (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (u : poleGaugeTargetTests I d) (f : X → ℝ) (β : X → PoleTwoForm) (x : X) : ℝ :=
  (e.radius x)⁻¹ * poleGaugeUnweightedPairing d e u f β x

omit [I.Boundaryless] [SigmaCompactSpace (poleOpen p)] in
private theorem shift_pair (u : poleGaugeTargetTests I d) (f : X → ℝ) (β : X → PoleTwoForm) (x : X) :
    poleGaugeUnweightedPairing d e (markedTargetShiftTest d e (δ+1) δ u) f β x =
      markedAdjointCurrent d e u f β x := by
  have hh := markedTargetShiftTest_apply d e (δ+1) δ u x
  rw [show δ - (δ+1) = -1 by ring, Real.rpow_neg_one] at hh
  have hs := congrArg Prod.fst hh
  have hb := congrArg Prod.snd hh
  dsimp only at hs hb
  unfold markedAdjointCurrent poleGaugeUnweightedPairing
  rw [hs,hb]
  let B : PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ := ((d.scale x.val).conformal (e.logFactor x)).formMetric.toContinuousLinearMap
  change _ + B ((e.radius x)⁻¹ • (u.val.2 x : PoleTwoForm)) _ = _ * (_ + B _ _)
  have hh' (c : ℝ) (u v : PoleTwoForm) : B (c • u) v = c * B u v := DFunLike.congr_fun (B.map_smul c u) v
  exact (congrArg (fun t : ℝ => (e.radius x)⁻¹ * u.val.1 x * f x + t)
    (hh' (e.radius x)⁻¹ (u.val.2 x) (β x))).trans (by ring)

omit [I.Boundaryless] in
/-- Real coordinates of the pullback of any represented physical dual to
the paper target. In particular the same density-current works at all weights. -/
theorem dual_test_integral {y : PoleGaugeL2Completion I d e δ} {f : X → ℝ} {β : X → PoleTwoForm}
    (rep : PoleGaugeWeakRepresentative d e δ y f β) (u : poleGaugeTargetTests I d) :
    Integrable (markedAdjointCurrent d e u f β) μ ∧
    inner ℝ ((N.radiusTargetEquiv δ).symm (integratedTestInclusion (N.target (δ+1)).pairing μ u)) y =
      ∫ x, markedAdjointCurrent d e u f β x ∂μ := by
  have he := funext (shift_pair (e := e) δ u f β)
  rw [pullback_test, ← he]
  exact ⟨rep.pairing_integrable _,rep.pairing_agrees _⟩

omit [I.Boundaryless] in
set_option maxHeartbeats 1400000 in
set_option backward.isDefEq.respectTransparency false in
/-- The Hermitian pairing of every complex test with one represented dual,
including the sign of the imaginary coefficient. The two integrals used
here are fixed functionals on global tests, independent of δ. -/
theorem hermitian_test_formula
    {L : (IntegratedTestCompletion (N.target (δ+1)).pairing μ →L[ℝ] ℂ) →L[ℂ] ℂ}
    {y₁ y₂ : PoleGaugeL2Completion I d e δ} {f₁ f₂ : X → ℝ} {β₁ β₂ : X → PoleTwoForm}
    (hr : PoleGaugeWeakRepresentative d e δ y₁ f₁ β₁) (hi : PoleGaugeWeakRepresentative d e δ y₂ f₂ β₂)
    (hL : ∀ z, L (hilbertComplexEquiv (N.radiusTargetEquiv δ) z) = z y₁ - Complex.I * z y₂)
    (u v : poleGaugeTargetTests I d) :
    let re := fun b => ∫ x, markedAdjointCurrent d e b f₁ β₁ x ∂μ
    let im := fun b => ∫ x, markedAdjointCurrent d e b f₂ β₂ x ∂μ
    L (complexSobolevTest (N.target (δ+1)).pairing μ (u,v)) =
      ((re u + im v : ℝ) : ℂ) + Complex.I * ((re v - im u : ℝ) : ℂ) := by
  let K := N.radiusTargetEquiv δ
  let i := integratedTestInclusion (N.target (δ+1)).pairing μ
  let z := hilbertComplexPair (K.symm (i u)) (K.symm (i v))
  have hz : hilbertComplexEquiv K z = complexSobolevTest (N.target (δ+1)).pairing μ (u,v) := by
    change hilbertComplexOperator K.toContinuousLinearMap (hilbertComplexPair _ _) = hilbertComplexPair _ _
    rw [hilbertComplexOperator_pair]
    simp only [ContinuousLinearEquiv.coe_coe,K.apply_symm_apply]
    rfl
  calc
    _ = L (hilbertComplexEquiv K z) := congrArg L hz.symm
    _ = _ := ?_
  rw [hL z]
  dsimp only [z]
  rw [hilbertComplexPair_apply,hilbertComplexPair_apply,
    (N.dual_test_integral δ hr u).2,(N.dual_test_integral δ hr v).2,
    (N.dual_test_integral δ hi u).2,(N.dual_test_integral δ hi v).2]
  push_cast
  linear_combination -(∫ x, markedAdjointCurrent d e v f₂ β₂ x ∂μ : ℝ) * Complex.I_sq

/-- Pulling the atlas operator back at source and target gives D itself,
including the cancellation of its radius multiplier. -/
theorem radiusTargetEquiv_operator (v : PoleGaugeSobolevCompletion I e g δ) :
    (N.radiusTargetEquiv δ).symm (N.realOperator δ (integratedOverlapEquiv (N.source δ) μ v)) =
      markedGaugeRealization d e δ v := by
  apply (N.radiusTargetEquiv δ).injective
  rw [ContinuousLinearEquiv.apply_symm_apply]
  exact DFunLike.congr_fun (integratedOverlapOperator_comp _ _ _ _) v

set_option maxHeartbeats 3500000 in
set_option backward.isDefEq.respectTransparency false in
/-- The formal-adjoint kernel uses the continuous complex dual and the
unweighted pairing. Its two real physical null equations are exact. -/
theorem formalAdjoint_representation
    (L : (IntegratedTestCompletion (N.target (δ+1)).pairing μ →L[ℝ] ℂ) →L[ℂ] ℂ) :
    ∃ (y₁ y₂ : PoleGaugeL2Completion I d e δ) (f₁ f₂ : X → ℝ) (β₁ β₂ : X → PoleTwoForm),
      PoleGaugeWeakRepresentative d e δ y₁ f₁ β₁ ∧ PoleGaugeWeakRepresentative d e δ y₂ f₂ β₂ ∧
      (∀ z, L (hilbertComplexEquiv (N.radiusTargetEquiv δ) z) = z y₁ - Complex.I * z y₂) ∧
      ((∀ a, L (N.complexOperator δ a) = 0) ↔
        IsPoleGaugeWeakAdjointNull I d e δ f₁ β₁ ∧ IsPoleGaugeWeakAdjointNull I d e δ f₂ β₂) := by
  let K := N.radiusTargetEquiv δ
  obtain ⟨y₁,y₂,h⟩ := hilbertComplexHermitianDual_surjective (E := PoleGaugeL2Completion I d e δ) (L.comp (hilbertComplexEquiv K).toContinuousLinearMap)
  have hv (z) := DFunLike.congr_fun h z
  change ∀ z, L (hilbertComplexEquiv K z) = z y₁ - Complex.I * z y₂ at hv
  obtain ⟨f₁,β₁,h₁⟩ := exists_poleGaugeWeakRepresentative d e δ y₁
  obtain ⟨f₂,β₂,h₂⟩ := exists_poleGaugeWeakRepresentative d e δ y₂
  refine ⟨y₁,y₂,f₁,f₂,β₁,β₂,h₁,h₂,hv,?_⟩
  rw [h₁.weakAdjointNull_iff d e δ,h₂.weakAdjointNull_iff d e δ]
  exact hilbertComplexHermitianDual_annihilator_iff (markedGaugeRealization d e δ) (N.realOperator δ)
    (integratedOverlapEquiv (N.source δ) μ) K (fun v =>
      K.symm_apply_eq.mp (N.radiusTargetEquiv_operator δ v)) L y₁ y₂ hv

/-- The continuous transpose lands in the dual of the first-order source.
On compact complex source tests it acts by the two physical distributional
pairings with D, including both off-diagonal imaginary terms. -/
theorem formalTranspose_test
    {L : (IntegratedTestCompletion (N.target (δ+1)).pairing μ →L[ℝ] ℂ) →L[ℂ] ℂ}
    {y₁ y₂ : PoleGaugeL2Completion I d e δ} {f₁ f₂ : X → ℝ} {β₁ β₂ : X → PoleTwoForm}
    (hr : PoleGaugeWeakRepresentative d e δ y₁ f₁ β₁) (hi : PoleGaugeWeakRepresentative d e δ y₂ f₂ β₂)
    (hL : ∀ z, L (hilbertComplexEquiv (N.radiusTargetEquiv δ) z) = z y₁ - Complex.I * z y₂)
    (a b : poleGaugeTests I (p := p)) :
    let pair := fun (t : poleGaugeTests I (p := p)) f β =>
      ∫ q, poleGaugeUnweightedPairing d e (poleGaugeDifferential I d e t) f β q ∂μ
    (L.comp (N.complexOperator δ)) (complexSobolevTest (N.source δ).pairing μ (a,b)) =
      ((pair a f₁ β₁ + pair b f₂ β₂ : ℝ) : ℂ) +
        Complex.I * ((pair b f₁ β₁ - pair a f₂ β₂ : ℝ) : ℂ) := by
  let T := fun t => markedTargetShiftTest d e δ (δ+1) (poleGaugeDifferential I d e t)
  have h (t : poleGaugeTests I (p := p)) (f : X → ℝ) (β : X → PoleTwoForm) (q : X) :
      markedAdjointCurrent d e (T t) f β q = poleGaugeUnweightedPairing d e (poleGaugeDifferential I d e t) f β q := by
    rw [←shift_pair (e:=e) δ]
    dsimp only [T]
    rw [markedTargetShiftTest_inverse]
  have he : N.complexOperator δ (complexSobolevTest (N.source δ).pairing μ (a,b)) =
      complexSobolevTest (N.target (δ+1)).pairing μ (T a,T b) := N.complexOperator_test δ a b
  rw [ContinuousLinearMap.comp_apply,he]
  simpa only [h] using N.hermitian_test_formula δ hr hi hL (T a) (T b)

end MarkedFiniteAtlasNorms
end SmoothPoincare.MasterTwo
