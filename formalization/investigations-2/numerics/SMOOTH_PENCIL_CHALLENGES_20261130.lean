import SmoothPoincare

/-! Independent E03-R challenges for the smooth marked pencil, its end coefficients
and its weak target. Prepared for Edward B. Baker III with OpenAI Codex assistance,
30 November 2026. Input bcacf7a and the E03 working package. The review request
selected Astra/ultra. Actual serving model and effort are unavailable. -/


noncomputable section
open Bundle DifferentialGeometry Set MeasureTheory Matrix
open scoped Matrix Manifold ContDiff Topology
open SmoothPoincare.MasterTwo
namespace SmoothPencilReview

private abbrev single (j : Fin 4) : PoleModel := EuclideanSpace.single j 1
private def radial : PoleModel →L[ℝ] (Fin 4 → ℂ) :=
  ContinuousLinearMap.pi (fun j => Complex.ofRealCLM.comp (EuclideanSpace.proj j))

private theorem radial_at (x : PoleModel) (j : Fin 4) : radial x j = (x j : ℂ) := rfl

private theorem radial_rows (q : ℂ) (θ : PoleModel) (hθ : ‖θ‖ = 1) :
    flatAngularPencil q radial θ = ![-3 - q, 0, 0, 0] := by
  have hreal : ∑ j, θ j ^ 2 = 1 := by rw [← EuclideanSpace.real_norm_sq_eq, hθ, one_pow]
  have hcomplex : ∑ j, (θ j : ℂ) ^ 2 = 1 := by exact_mod_cast hreal
  simp only [Fin.sum_univ_four] at hcomplex
  rw [flatAngularPencil_apply, radial.hasFDerivAt.fderiv]
  funext i
  fin_cases i <;>
    norm_num [flatComplexSymbol, flatWeightedSymbol, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four, Pi.single_apply, radial_at, Matrix.map_apply] <;>
    first | linear_combination (1 - q) * hcomplex | ring

-- The tangential derivative contributes −3 and the radial frequency contributes −iλ.
example (freq : ℂ) (θ : PoleModel) (hθ : ‖θ‖ = 1) :
    flatAngularPencil (Complex.I * freq) radial θ = ![-3 - Complex.I * freq, 0, 0, 0] :=
  radial_rows _ _ hθ

-- A nonconstant smooth angular eigenvector really occurs at weight −3;
-- the frequency λ=3i has a positive imaginary part in the journal convention.
example : (-3 : ℝ) ∈ flatAngularExceptionalWeights := by
  refine ⟨3 * Complex.I, by norm_num, radial, fun _ _ => radial.contDiff.contDiffAt, ?_,
    single 0, by simp [single], ?_⟩
  · intro θ hθ
    have hfreq : Complex.I * (3 * Complex.I) = -3 := by
      calc
        _ = 3 * (Complex.I * Complex.I) := by ring
        _ = _ := by rw [Complex.I_mul_I]; ring
    rw [hfreq, radial_rows _ _ hθ]
    ext j
    fin_cases j <;> norm_num
  · intro h
    have he := congrFun h 0
    simp [radial_at, single] at he

-- In the middle signed pair the two wedge entries have opposite signs.
-- Reading this physical negative vector returns √2 in its middle coefficient.
example : cartesianNegativeFrameRead flatCartesianGram (![0,1,0,0,-1,0] : Fin 6 → ℝ) =
    ![0, Real.sqrt 2, 0] := by
  change Real.sqrt 2 • (cartesianProjectedFrame flatCartesianGram)⁻¹.mulVec _ = _
  rw [cartesianProjectedFrame_flat, inv_one, Matrix.one_mulVec]
  funext j
  fin_cases j <;> simp [Pi.smul_apply] <;> rfl

-- Synthesizing a coordinate unit recovers the normalized signed column.
example : cartesianNegativeFrameSynthesis flatCartesianGram (Pi.single 1 (1:ℝ)) =
    (Real.sqrt 2)⁻¹ • (![0,1,0,0,-1,0] : Fin 6 → ℝ) := by
  funext j
  change (∑ i, (Pi.single 1 (1 : ℝ) : Fin 3 → ℝ) i *
    cartesianEndNegativePart flatCartesianGram (flatCoordinatePositiveBasis i) j) = _
  simp only [Pi.single_apply, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq',
    Finset.mem_univ, ite_true, cartesianEndNegativePart_flat, flatCoordinatePositiveProjection,
    flatCoordinatePositiveBasis_positive, ← two_smul ℝ, smul_smul]
  norm_num
  rfl

private def scaled : PoleCartesianGram := (4 : ℝ) • flatCartesianGram

private theorem scaled_inv : (Matrix.of scaled)⁻¹ = (1 / 4 : ℝ) • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
  change ((4 : ℝ) • (1 : Matrix (Fin 4) (Fin 4) ℝ))⁻¹ = _
  let _ : Invertible (4 : ℝ) := invertibleOfNonzero (by norm_num)
  rw [Matrix.inv_smul _ _ (by simp), inv_one, invOf_eq_inv]
  norm_num

-- For a stretched conformal Gram and χ=1/3, the scalar entry at ξ=e₀
-- interpolates between −1/4 and −1. A switched cutoff gives −3/4.
example : markedComparisonSymbol scaled (1 / 3) (Pi.single 0 1) 0 0 = -1 / 2 := by
  norm_num [markedComparisonSymbol, markedFramedSymbol, markedFramedJet,
    cartesianCometric, scaled_inv, flatWeightedSymbol, Fin.sum_univ_four,
    Matrix.one_apply, Pi.single_apply]

-- A coefficient translated by z=s−log(t) has model t e^(-s) y²
-- for e^(-z)y². Its mixed z/angular derivative is −2t at (s,y)=(0,1).
private def shifted (p : ℝ × (ℝ × ℝ)) : ℝ := p.1 * Real.exp (-p.2.1) * p.2.2 ^ 2

example (t : ℝ) : annularDerivatives shifted [(1,0),(0,1)] (t,(0,1)) = -2*t := by
  let F := ContinuousLinearMap.fst ℝ ℝ ℝ
  let S := ContinuousLinearMap.snd ℝ ℝ ℝ
  have dd (u : ℝ × ℝ) :
      fderiv ℝ (fun w => shifted (t,w)) u =
        (t * Real.exp (-(F u))) • ((2 * S u) • S) +
        (S u ^ 2) • (t • (Real.exp (-(F u)) • (-F))) := by
    have h := ((Real.hasDerivAt_exp _).comp_hasFDerivAt u F.hasFDerivAt.neg).const_mul t
    convert (h.mul (S.hasFDerivAt.pow 2)).fderiv using 1 <;> simp [F,S,shifted,smul_smul]
    rfl
  have angular : (fun w : ℝ × ℝ => annularDerivatives shifted [(0,1)] (t,w)) =
      fun w => t * Real.exp (-w.1) * (2*w.2) := by
    funext w
    change (fderiv ℝ (fun y => shifted (t,y)) w) (0,1) = _
    rw [dd]
    simp [F,S]
  change fderiv ℝ (fun w : ℝ × ℝ => annularDerivatives shifted [(0,1)] (t,w)) (0,1) (1,0) = _
  rw [angular]
  have h := (((Real.hasDerivAt_exp _).comp_hasFDerivAt (0,1) F.hasFDerivAt.neg).const_mul t).mul
      (S.hasFDerivAt.const_mul 2)
  have hex : HasFDerivAt (fun w : ℝ × ℝ => t * Real.exp (-w.1) * (2*w.2)) _ (0,1) := h
  rw [hex.fderiv]
  norm_num [F,S]

section Midpoint
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} [SigmaCompactSpace (poleOpen p)]
-- At the self-dual weight the Hilbert test representing an unweighted
-- physical test is divided by r, in both its scalar and chiral slots.
example (d : RiemannianHodgeContract I g ν p s) (v : poleGaugeTargetTests I d)
    (x : poleOpen p) :
    ((poleGaugeAdjointTest d e (-(3/2)) v).val.1 x,
      ((poleGaugeAdjointTest d e (-(3/2)) v).val.2 x : PoleTwoForm)) =
      ((e.radius x)⁻¹ * v.val.1 x, (e.radius x)⁻¹ • (v.val.2 x : PoleTwoForm)) := by
  rw [poleGaugeAdjointTest_apply, show 2 * (-(3/2 : ℝ)) + 2 = -1 by norm_num, Real.rpow_neg_one]
end Midpoint

-- Scale h=ρ⁻⁴g in dimension four. The same weight times dV_h gives
-- ρ dV_g for the squared compact two-form norm, and ρ⁻⁷ dV_g for a scalar.
example (s : PoleFibreScale) (b : CovariantPoleTensor) (f : ℝ) {ρ : ℝ} (hρ : 0 < ρ) :
    let t := -2 * Real.log ρ
    (ρ * (s.conformal t).dualMetric.exteriorPower 2 b b * Real.exp (4*t),
      ρ * f^2 * Real.exp (4*t)) =
      (ρ * s.dualMetric.exteriorPower 2 b b, f^2 / ρ^7) := by
  dsimp only
  rw [s.conformal_exteriorMetric _ 2]
  simp only [LinearMap.smul_apply, smul_eq_mul]
  have hlog : 4 * (-2 * Real.log ρ) = -((8 : ℕ) * Real.log ρ) := by ring
  have hlog' : -(2 * (2 : ℕ) * (-2 * Real.log ρ)) = (8 : ℕ) * Real.log ρ := by ring
  rw [hlog, hlog', Real.exp_neg, Real.exp_nat_mul, Real.exp_log hρ]
  apply Prod.ext <;> dsimp only <;> field_simp

end SmoothPencilReview
