import SmoothPoincare.Master3.PhysicalDiracTrace
import SmoothPoincare.Master3.RealTime.MetricCliffordIdentities

/-! # The physical positive twistor projection in dimension four

For Edward B. Baker III with OpenAI Codex, 5 December 2026. F3-MS-E01,
checkout 2e38be1099cb with M3. The Dirac symbol from the positive half
is minus quaternion conjugation, and Clifford multiplication back from the
negative half has tangent coefficient v. The correction has sign +1/4.
-/

noncomputable section
set_option autoImplicit false
open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped Manifold ContDiff Quaternion
namespace SmoothPoincare.Master3
open RealTime
-- Use the every-frame identities to compare the contractions.
attribute [local irreducible] metricClifford positiveCliffordTrace NormalizedMetricSpinorPair.covariantDerivative
variable {M : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift M}
local notation "I₄" => 𝓡 4
local notation "F" => EuclideanSpace ℂ (Fin 2)
local notation "E₄" => EuclideanSpace ℝ (Fin 4)

/-- The positive symbol with its negative codomain exposed for real-linear contraction. -/
abbrev positiveMetricClifford (s : SpinLift M) (g : SmoothRiemannianMetric I₄ M.Carrier)
    (x : M.Carrier) : TangentSpace I₄ x →ₗ[ℝ]
      MetricHalfSpinFiber s g .positive x →ₗ[ℝ] MetricHalfSpinFiber s g .negative x :=
  metricClifford s g .positive x

/-- The negative symbol with its positive codomain exposed for real-linear contraction. -/
abbrev negativeMetricClifford (s : SpinLift M) (g : SmoothRiemannianMetric I₄ M.Carrier)
    (x : M.Carrier) : TangentSpace I₄ x →ₗ[ℝ]
      MetricHalfSpinFiber s g .negative x →ₗ[ℝ] MetricHalfSpinFiber s g .positive x :=
  metricClifford s g .negative x

/-- Subtract the Clifford trace component of a positive spinor-valued one-form. -/
def positiveTwistorProjection (s : SpinLift M) (g : SmoothRiemannianMetric I₄ M.Carrier)
    (x : M.Carrier) (L : TangentSpace I₄ x →ₗ[ℝ] MetricHalfSpinFiber s g .positive x) :
    TangentSpace I₄ x →ₗ[ℝ] MetricHalfSpinFiber s g .positive x :=
  L + (1/4 : ℝ) • (negativeMetricClifford s g x).flip (positiveCliffordTrace s g x L)

theorem positiveTwistorProjection_apply (s : SpinLift M) (g : SmoothRiemannianMetric I₄ M.Carrier)
    (x : M.Carrier) (L : TangentSpace I₄ x →ₗ[ℝ] MetricHalfSpinFiber s g .positive x)
    (X : TangentSpace I₄ x) :
    positiveTwistorProjection s g x L X =
      L X + (1/4 : ℝ) • negativeMetricClifford s g x X (positiveCliffordTrace s g x L) := rfl

private theorem four_column_trace_cancel {E S T : Type*}
    [AddCommGroup E] [Module ℝ E] [AddCommGroup S] [Module ℝ S] [AddCommGroup T] [Module ℝ T]
    (A : E →ₗ[ℝ] S →ₗ[ℝ] T) (B : E →ₗ[ℝ] T →ₗ[ℝ] S) (L : E →ₗ[ℝ] S)
    (e : Fin 4 → E) (d : T) (hd : ∑ i, A (e i) (L (e i)) = d)
    (hsq : ∀ i, A (e i) (B (e i) d) = -d) :
    ∑ i, A (e i) (L (e i) + (1/4 : ℝ) • B (e i) d) = 0 := by
  simp only [map_add, map_smul, hsq, smul_neg, Finset.sum_add_distrib, hd,
    Finset.sum_const, Finset.card_univ, Fintype.card_fin]
  rw [← Nat.cast_smul_eq_nsmul ℝ, smul_smul]
  norm_num

private theorem twistor_trace_in_chart {g : SmoothRiemannianMetric I₄ M.Carrier}
    {U : Opens M.Carrier} (a : MarkedMetricSection s g U) (u : U)
    (L : TangentSpace I₄ u.val →ₗ[ℝ] MetricHalfSpinFiber s g .positive u.val) :
    positiveCliffordTrace s g u.val (positiveTwistorProjection s g u.val L) = 0 := by
  let e (i : Fin 4) := a.tangentBasis u i
  let d := positiveCliffordTrace s g u.val L
  let A := positiveMetricClifford s g u.val
  let B := negativeMetricClifford s g u.val
  let P := positiveTwistorProjection s g u.val L
  have hs (i : Fin 4) : A (e i) (B (e i) d) = -d := by
    have hn : g.inner u.val (e i) (e i) = 1 := by simpa using a.tangentBasis_orthonormal u i i
    exact (metricClifford_square_negative s g u.val (e i) d).trans (by rw [hn, neg_one_smul])
  have hP (i : Fin 4) : A (e i) (P (e i)) = A (e i) (L (e i) + (1/4 : ℝ) • B (e i) d) :=
    congrArg (A (e i)) (positiveTwistorProjection_apply s g u.val L (e i))
  have hstart := @positiveCliffordTrace_eq_frame M s g U a u P
  have hend := @positiveCliffordTrace_eq_frame M s g U a u L
  have hd : ∑ i, A (e i) (L (e i)) = d := hend.symm
  have hcancel := four_column_trace_cancel A B L e d hd hs
  have hsum : ∑ i, A (e i) (P (e i)) = ∑ i, A (e i) (L (e i) + (1/4 : ℝ) • B (e i) d) :=
    Finset.sum_congr rfl (fun i _ => hP i)
  exact hstart.trans (hsum.trans hcancel)

/-- The correction kills the actual positive Clifford trace. -/
theorem positiveCliffordTrace_twistorProjection (s : SpinLift M)
    (g : SmoothRiemannianMetric I₄ M.Carrier) (x : M.Carrier)
    (L : TangentSpace I₄ x →ₗ[ℝ] MetricHalfSpinFiber s g .positive x) :
    positiveCliffordTrace s g x (positiveTwistorProjection s g x L) = 0 := by
  obtain ⟨U, hx, ⟨a⟩⟩ := exists_markedMetricSection s g x
  exact @twistor_trace_in_chart M s g U a ⟨x, hx⟩ L

theorem positiveTwistorProjection_idempotent (s : SpinLift M)
    (g : SmoothRiemannianMetric I₄ M.Carrier) (x : M.Carrier)
    (L : TangentSpace I₄ x →ₗ[ℝ] MetricHalfSpinFiber s g .positive x) :
    positiveTwistorProjection s g x (positiveTwistorProjection s g x L) =
      positiveTwistorProjection s g x L := by
  apply LinearMap.ext
  intro X
  rw [positiveTwistorProjection_apply, positiveCliffordTrace_twistorProjection, map_zero, smul_zero, add_zero]

/-- The physical projection of the smooth M3 covariant derivative of the given unit section. -/
def NormalizedMetricSpinorPair.twistorForm (p : NormalizedMetricSpinorPair s) (x : M.Carrier) :
    TangentSpace I₄ x →L[ℝ] PositiveMetricHalfSpinFiber s p.1 x :=
  (positiveTwistorProjection s p.1.val x (p.covariantDerivative x).toLinearMap).toContinuousLinearMap

theorem NormalizedMetricSpinorPair.twistorForm_apply (p : NormalizedMetricSpinorPair s)
    (x : M.Carrier) (X : TangentSpace I₄ x) :
    p.twistorForm x X = p.covariantDerivative x X +
      (1/4 : ℝ) • (show PositiveMetricHalfSpinFiber s p.1 x from negativeMetricClifford s p.1.val x X (p.positiveDirac x)) := rfl

/-- In every marked chart the covariant term is dψ+Aψ and the correction
is one quarter of tangent quaternion times the actual negative Dirac value. -/
theorem NormalizedMetricSpinorPair.twistorForm_eval (p : NormalizedMetricSpinorPair s)
    {U : Opens M.Carrier} (a : MarkedMetricSection s p.1.val U) (x : U) (X : TangentSpace I₄ x.val) :
    a.spinorEvaluation x.val (p.twistorForm x.val X) =
      (mvfderiv I₄ (a.spinorValue p.2.val) x.val X +
       a.halfSpinForm .positive x X * a.spinorValue p.2.val x.val) +
      (1/4 : ℝ) • (a.tangentQuaternion x X * a.spinorEvaluation x.val (p.positiveDirac x.val)) := by
  rw [p.twistorForm_apply, ContinuousLinearEquiv.map_add, ContinuousLinearEquiv.map_smul,
    p.covariantDerivative_eval a x X]
  exact congrArg (fun z : ℍ =>
    (mvfderiv I₄ (a.spinorValue p.2.val) x.val X +
      a.halfSpinForm .positive x X * a.spinorValue p.2.val x.val) + (1/4 : ℝ) • z)
    (metricClifford_eval .negative a x X (p.positiveDirac x.val))

theorem NormalizedMetricSpinorPair.contMDiffAt_twistorForm_apply (p : NormalizedMetricSpinorPair s)
    {x : M.Carrier} {Y : ∀ y : M.Carrier, TangentSpace I₄ y}
    (hY : ContMDiffAt I₄ ((𝓡 4).prod 𝓘(ℝ,E₄)) ∞
      (fun y => (⟨y,Y y⟩ : TangentBundle I₄ M.Carrier)) x) :
    ContMDiffAt I₄ ((𝓡 4).prod 𝓘(ℝ,F)) ∞ (fun y =>
      (⟨y,p.twistorForm y (Y y)⟩ : TotalSpace F (PositiveMetricHalfSpinFiber s p.1))) x := by
  let k (y : M.Carrier) : PositiveMetricHalfSpinFiber s p.1 y :=
    negativeMetricClifford s p.1.val y (Y y) (p.positiveDirac y)
  have hk : ContMDiffAt I₄ ((𝓡 4).prod 𝓘(ℝ,F)) ∞ (fun y =>
      (⟨y,k y⟩ : TotalSpace F (PositiveMetricHalfSpinFiber s p.1))) x :=
    contMDiffAt_metricClifford (s := s) (g := p.1.val) .negative (X := Y) (ψ := p.positiveDirac) hY (p.contMDiff_positiveDirac x)
  have hd := (p.contMDiff_covariantDerivative x).clm_bundle_apply hY
  exact hd.add_section (hk.const_smul_section (a := (1/4 : ℝ)))

/-- Smooth as a positive spinor-valued one-form on the actual carrier. -/
theorem NormalizedMetricSpinorPair.contMDiff_twistorForm (p : NormalizedMetricSpinorPair s) :
    ContMDiff I₄ ((𝓡 4).prod 𝓘(ℝ,E₄ →L[ℝ] F)) ∞
      (fun x => (⟨x,p.twistorForm x⟩ : TotalSpace (E₄ →L[ℝ] F)
        (fun y : M.Carrier => TangentSpace I₄ y →L[ℝ] PositiveMetricHalfSpinFiber s p.1 y))) := by
  apply contMDiff_continuousLinearMap_section_of_apply (φ := p.twistorForm)
  intro Y x
  exact p.contMDiffAt_twistorForm_apply (Y.contMDiff x)

end SmoothPoincare.Master3
