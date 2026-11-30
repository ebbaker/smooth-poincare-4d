import SmoothPoincare.MasterTwo.PrimalChartSystem
import SmoothPoincare.MasterTwo.PrimalTransposeCoefficients
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-! # Differentiated compact columns for the chart square

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2fe7e3148bd4. Actual serving settings unavailable.
-/

noncomputable section
open DifferentialGeometry DifferentialGeometry.Analysis DifferentialGeometry.Integral.Measure
  Set Filter DeGiorgi
open DifferentialGeometry.Analysis.Laplacian.ChartLocalLaplacian
  DifferentialGeometry.Analysis.Laplacian.TensorRegularity
  DifferentialGeometry.Analysis.Laplacian.MetricExtension
  DifferentialGeometry.Analysis.Sobolev.NirenbergEuclidean
open scoped Manifold ContDiff Topology Distributions
namespace SmoothPoincare.MasterTwo
set_option backward.isDefEq.respectTransparency false
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
local notation "X" => poleOpen p
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "N" => Module.finrank ℝ PoleModel
local notation "Idx" => Fin N
local notation "E₄" => EuclideanSpace ℝ Idx
local notation "κ" => toEuclidean (E := PoleModel)
local notation "ε" => fun l : Idx => EuclideanSpace.single l (1 : ℝ)
private local instance : NeZero N := ⟨by simp [PoleModel]⟩

/-- A scalar test differentiated in the k-th direction multiplies the k-th
physical target column. Only the symmetric part of the highest derivative
coefficients survives the sum. The derivatives of the frame and of B give the
smooth first-order terms, extended with a cutoff outside the ball. -/
theorem primalSquareTests_of_principal_contraction (q : X) {Ω : Set E₄}
    (hK : IsCompact (closure Ω)) (hsub : closure Ω ⊆ chartTargetEuclid (I := I) q)
    (B : SmoothEllipticBilinearForm N univ)
    (a : Idx → Idx → ℝ) (t : Idx → Idx → DifferentialForm I X 2)
    (hn : ∀ i k x, (d.scale x.val).formStar (t i k x) = -t i k x)
    (top : ∀ y ∈ Ω, ∀ i j (S : Idx → Idx → ℝ), (∀ k l, S k l = S l k) →
      (∑ k, ∑ l, S k l * markedTransposeEuclideanPrincipalCoeff d e q (a i k) (t i k) j l y) =
      if j = i then -(∑ l, ∑ k, B.a y l k * S k l) else 0) :
    ∃ b : Idx → Idx → Idx → E₄ → ℝ, (∀ i j l, ContDiff ℝ ∞ (b i j l)) ∧
      PrimalChartSquareTests d e q Ω B b := by
  classical
  let T := chartTargetEuclid (I := I) q
  have hT : IsOpen T := chartTargetEuclid_isOpen q
  obtain ⟨χ, hχ, _, hone, hχs, _⟩ := exists_bump_compact hK hT hsub
  let drift l (y : E₄) := ∑ k, fderiv ℝ (fun x => B.a x k l) y (ε k)
  have hd l : ContDiff ℝ ∞ (drift l) := ContDiff.sum fun k _ =>
    ((B.smooth_a k l).fderiv_right (by simp)).clm_apply contDiff_const
  let Y i j k := markedTransposeEuclideanLowerCoeff d e q (t i k) j
  let b i j k (y : E₄) := χ y * Y i j k y + if j = i then drift k y else 0
  refine ⟨b, ?_, ?_⟩
  · intro i j k
    have hcut : ContDiff ℝ ∞ (fun y => χ y * Y i j k y) :=
      contDiff_cutoff_smul hT hχ hχs (markedTransposeEuclideanLowerCoeff_contDiffOn d e q (t i k) j)
    by_cases he : j = i
    · simpa only [b, ite_eq_left he] using hcut.add (hd k)
    · simpa only [b, ite_eq_right he, add_zero] using hcut
  intro i ψ hψ
  let D (k : Idx) (y : E₄) := fderiv ℝ ψ y (ε k)
  have hD k : ContDiff ℝ ∞ (D k) := (hψ.1.fderiv_right (by simp)).clm_apply contDiff_const
  let ψk (k : Idx) : 𝓓(⟨T,hT⟩,ℝ) :=
    ⟨D k, hD k, hψ.2.1.fderiv_apply ℝ (ε k),
      (tsupport_fderiv_apply_subset ℝ (ε k)).trans (hψ.2.2.trans (subset_closure.trans hsub))⟩
  let φ (k : Idx) : C^∞⟮I, X; ℝ⟯ :=
    ⟨chartTestPullback (I := I) q (D k), chartTestPullback_contMDiff q (hD k)
      (ψk k).hasCompactSupport (ψk k).tsupport_subset⟩
  choose v hv hs using fun k => exists_markedPrimal_targetColumn d q (a i k) (t i k) (hn i k) (ψk k)
  refine ⟨v, hs, ?_⟩
  intro y hy j
  let S (k l : Idx) := fderiv ℝ (fderiv ℝ ψ) y (ε l) (ε k)
  have hf := hψ.1.contDiffAt (x := y)
  have symm k l : S k l = S l k := hf.isSymmSndFDerivAt (by rw [minSmoothness_of_isRCLikeNormedField]; decide) (ε l) (ε k)
  have dd k l : fderiv ℝ (D k) y (EuclideanSpace.basisFun Idx ℝ l) = S k l := by
    dsimp only [D, S]
    rw [EuclideanSpace.basisFun_apply, fderiv_clm_apply
      (hψ.1.contDiffAt.fderiv_right (m := 1) (by simp) |>.differentiableAt (by norm_num))
      (differentiableAt_const _)]
    simp
  have col k := markedTransposeEuclidean_testColumn d e (φ k) (a i k) (t i k) (v k)
    (hv k) q (D k) rfl ((hD k).differentiable (by simp)) hy j
  simp_rw [col, dd, Finset.sum_add_distrib]
  have out (hy' : y ∉ Ω) : y ∉ tsupport ψ := fun h => hy' (hψ.2.2 h)
  by_cases hΩ : y ∈ Ω
  · rw [top y hΩ i j S symm]
    have hone' := hone.self_of_nhdsSet (subset_closure hΩ)
    change χ y = 1 at hone'
    have div : scalarDivergence B.a ψ y =
        (∑ l, ∑ k, B.a y l k * S k l) + ∑ k, drift k y * D k y :=
      divergence_matMulE_smoothGradField_eq_scalarEllipticOperator _
        (fun l k => (B.smooth_a l k).differentiable (by simp) y)
        (hψ.1.contDiffAt.of_le (by simp))
    change (∑ k, D k y * Y i j k y) +
      (if j = i then -(∑ l, ∑ k, B.a y l k * S k l) else 0) =
      (if j = i then -scalarDivergence B.a ψ y else 0) +
        ∑ k, (χ y * Y i j k y + if j = i then drift k y else 0) * D k y
    rw [hone', div]
    by_cases h : j = i <;> simp only [h, ite_true, ite_false, one_mul, add_zero,
      zero_add, add_mul, Finset.sum_add_distrib] <;>
      simp_rw [mul_comm (D _ y)]; all_goals ring
  · have d0 k : D k y = 0 := by simp [D, fderiv_of_notMem_tsupport ℝ (out hΩ)]
    have s0 k l : S k l = 0 := by
      rw [← dd, fderiv_of_notMem_tsupport ℝ
        (fun h => out hΩ ((tsupport_fderiv_apply_subset ℝ (ε k)) h)), zero_apply]
    simp [s0, d0, scalarDivergence_eq_zero_of_notMem_tsupport _ (out hΩ),
      smoothGradField, fderiv_of_notMem_tsupport ℝ (out hΩ)]

end SmoothPoincare.MasterTwo
