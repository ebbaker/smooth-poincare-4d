import SmoothPoincare.MasterTwo.WeightedEndEllipticity
import SmoothPoincare.MasterTwo.WeightedCoefficientLimit
import SmoothPoincare.MasterTwo.WeightedSmoothNegativeFrame
import SmoothPoincare.MasterTwo.WeightedAngularPencil
import SmoothPoincare.MasterTwo.WeightedMarkedRealization
import SmoothPoincare.MasterTwo.WeightedMarkedWeakDomain

/-! # The pencil of the transported geometric differential
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026. -/
noncomputable section
open Bundle DifferentialGeometry Filter Set MeasureTheory Matrix
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo

/-- Read the full first-order expression after rescaling its output by r. -/
def markedFourRows (Q : PoleCartesianGram) (drift v : Fin 4 → ℝ) (w : Fin 4 × Fin 4 → ℝ) : Fin 4 → ℝ :=
  markedFramedJet Q w + Fin.cons (∑ j, drift j * v j) (0 : Fin 3 → ℝ)

/-- Frozen coefficients on arbitrary ordinary scaled jets, in the same four output slots. -/
theorem markedFourRows_flat (v : Fin 4 → ℝ) (w : Fin 4 × Fin 4 → ℝ) :
    markedFourRows flatCartesianGram 0 v w = ∑ j, (flatWeightedSymbol (Pi.single j 1)).mulVec (fun k => w (j,k)) := by
  have hM : Matrix.of flatCartesianGram = 1 := by ext i j; rfl
  have hz : Fin.cons (0:ℝ) (0 : Fin 3 → ℝ) = (0 : Fin 4 → ℝ) := by
    funext i; induction i using Fin.cases <;> rfl
  funext i
  fin_cases i <;> simp [markedFourRows,markedFramedJet,cartesianChiralOutput_flat,MarkedCartesianAtlas.alternatingJet,
    cartesianCometric,hM,hz,Matrix.one_apply,flatWeightedSymbol_mulVec,Fin.sum_univ_four,Pi.single_apply] <;> ring

/-- The frozen four rows evaluate to rD₀ on every Cartesian coefficient field. -/
theorem markedFourRows_flat_field (a : PoleModel → Fin 4 → ℝ) (x : PoleModel) :
    markedFourRows flatCartesianGram 0 (a x)
      (fun ij => ‖x‖ * fderiv ℝ a x (EuclideanSpace.single ij.1 1) ij.2) =
      ‖x‖ • flatWeightedD0 a x := by
  rw [markedFourRows_flat,flatWeightedD0,Finset.smul_sum]
  apply Finset.sum_congr rfl; intro j _
  rw [← Matrix.mulVec_smul]
  rfl

/-- Real and imaginary projections of a separated complex mode take the
displayed angular pencil value in the actual frozen scalar/three-frame rows. -/
theorem markedFourRows_separated (τ : ℂ →L[ℝ] ℝ) (q : ℂ) (ψ : PoleModel → Fin 4 → ℂ)
    {x : PoleModel} (hx : x ≠ 0) (hψ : ∀ θ, ‖θ‖ = 1 → ContDiffAt ℝ ∞ ψ θ) :
    let a := flatAngularLift q ψ
    let b := fun y j => τ (a y j)
    markedFourRows flatCartesianGram 0 (b x) (fun ij => ‖x‖ *
      fderiv ℝ b x (EuclideanSpace.single ij.1 1) ij.2) =
      fun j => τ (Complex.exp (q * (Real.log ‖x‖ : ℂ)) * flatAngularPencil q ψ (‖x‖⁻¹ • x) j) := by
  dsimp only
  rw [markedFourRows_flat_field (fun y j => τ (flatAngularLift q ψ y j)) x, ← flatComplexD0_realComponent τ _ ((contDiffAt_flatAngularLift q ψ hψ hx).differentiableAt (by simp))]
  have hdir : ‖‖x‖⁻¹ • x‖ = 1 := by simp [norm_smul,norm_ne_zero_iff.mpr hx]
  have hh := flatComplexD0_flatAngularLift q ψ hx ((hψ _ hdir).differentiableAt (by simp))
  funext j
  have hj := congrArg τ (congrFun hh j)
  simpa only [Pi.smul_apply, map_smul, smul_eq_mul] using hj

/-- Taking the symbol of the curved rows on a rank-one jet recovers the
matrix used for ellipticity, including its action on arbitrary covectors a. -/
theorem markedFramedSymbol_mulVec (Q : PoleCartesianGram) (ξ a : Fin 4 → ℝ) :
    (markedFramedSymbol Q ξ).mulVec a = markedFramedJet Q (fun ij => ξ ij.1 * a ij.2) := by
  funext i
  induction i using Fin.cases with
  | zero =>
    simp only [markedFramedSymbol,Matrix.mulVec,dotProduct,Matrix.of_apply,markedFramedJet,Fin.cons_zero]
    simp only [Pi.single_apply,mul_ite,mul_zero,mul_one,Finset.sum_ite_eq',Finset.mem_univ,ite_true,
      neg_mul,Finset.sum_neg_distrib]
    rw [← Finset.sum_comm]
    simp only [Finset.sum_mul,mul_assoc]
  | succ i =>
    change (∑ k, cartesianChiralOutput Q (flatCoordinateWedgeCoefficients ξ (Pi.single k 1)) i * a k) =
      cartesianChiralOutput Q (flatCoordinateWedgeCoefficients ξ a) i
    simp only [← cartesianChiralCoefficientMatrix_mulVec,Matrix.mulVec,dotProduct,Finset.sum_mul]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro j _
    simp only [mul_assoc, ← Finset.mul_sum]
    congr 1
    fin_cases j <;> simp [Fin.sum_univ_four,flatCoordinateWedgeCoefficients,Pi.single_apply] <;> ring

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}

/-- The operator on the original global tests has precisely these four rows on one
full exterior of its actual signed chart. The first three-frame coordinates are
read from the physical two-form after the scalar slot. -/
theorem MarkedCartesianAtlas.eventually_fourRows [T2Space (TangentBundle I M)]
    (A : MarkedCartesianAtlas C e g) (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (hpos : 0 < poleTopFrameValue ν F) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ a : DifferentialForm I (poleOpen p) 1,
      let out := poleGaugeOperator I d e.logFactor e.smooth_logFactor a (A.param x)
      let Q := invertedCartesianGram g C x
      Fin.cons (‖x‖ * out.1) (cartesianNegativeFrameRead Q (‖x‖ • A.twoFormCoordinates x out.2)) =
        markedFourRows Q (fun j => cylindricalGaugeDrift (invertedCartesianGram g C) j x)
          (A.potentialValue a x) (A.potentialJet a x) := by
  filter_upwards [A.scaledGaugeRows d F hn ho hpos,A.eventually_scaledChiralFrameOutput d F hn ho hpos] with x hs hc
  intro a
  funext i
  induction i using Fin.cases with
  | zero => exact (hs a).1
  | succ i => simpa only [markedFourRows,markedFramedJet,Pi.add_apply,Fin.cons_succ,Pi.zero_apply,add_zero] using congrFun (hc a) i

/-- A genuine closed interval and the exceptional set of the smooth intrinsic
sphere pencil enter this statement. Fredholmness, stability and the two
geometric midpoint arguments are separate inputs. -/
theorem markedGaugeInverse_of_angularFredholm [SigmaCompactSpace (poleOpen p)]
    (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
    (δ : ℝ) (hlo : -3 < δ) (hhi : δ < 0)
    (fredholm : ∀ t, t ∉ flatAngularExceptionalWeights → (markedGaugeRealization d e t).IsFredholm)
    (stability : (∀ t ∈ uIcc (-(3/2) : ℝ) δ, t ∉ flatAngularExceptionalWeights) →
      ((markedGaugeRealization d e (-(3/2))).ker = ⊥ → (markedGaugeRealization d e δ).ker = ⊥) ∧
      ((markedGaugeRealization d e (-(3/2))).rangeᗮ = ⊥ → (markedGaugeRealization d e δ).rangeᗮ = ⊥))
    (primalMid : (markedGaugeRealization d e (-(3/2))).ker = ⊥)
    (adjointMid : (markedGaugeRealization d e (-(3/2))).rangeᗮ = ⊥) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ :=
  markedGaugeInverse_of_pencil_stability_midpoint d e δ hlo hhi flatAngularExceptionalWeights
    (fun _ h => flatAngularExceptionalWeights_mode h) fredholm stability primalMid adjointMid

end SmoothPoincare.MasterTwo
