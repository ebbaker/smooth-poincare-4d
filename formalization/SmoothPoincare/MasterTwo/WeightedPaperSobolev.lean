import SmoothPoincare.MasterTwo.WeightedComplexTestClosure

/-! # Ordinary first-order Sobolev tests on the selected chart supports
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602. Real and imaginary global tests are localized by the same
partition. The exponential weight is outside all derivatives in (1.3). -/
noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Set Filter
open scoped Manifold Topology ContDiff RealInnerProductSpace
namespace SmoothPoincare.MasterTwo

/-- The paper sums the finitely many component L² norms in (1.3)--(1.4).
The quadratic atlas sums their squared norms. This also covers empty lists. -/
theorem finiteSobolevSum_bounds {ι : Type*} [Fintype ι] (a : ι → ℝ) (ha : ∀ i, 0 ≤ a i) :
    (∑ i, (a i)^2) ≤ (∑ i, a i)^2 ∧ (∑ i, a i)^2 ≤ (Fintype.card ι : ℝ) * ∑ i, (a i)^2 := by
  constructor
  · simp only [sq, Finset.sum_mul]
    exact Finset.sum_le_sum fun i _ =>
      mul_le_mul_of_nonneg_left (Finset.single_le_sum (fun j _ => ha j) (Finset.mem_univ i)) (ha i)
  · simpa [nsmul_eq_mul, mul_comm] using
      Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun _ : ι => (1 : ℝ)) a

private theorem covectorComponents_sq (l : PoleModel →L[ℝ] ℝ) :
    ∑ j, (l (EuclideanSpace.single j 1))^2 = ‖l‖^2 := by
  let u := (InnerProductSpace.toDual ℝ PoleModel).symm l
  have h := (EuclideanSpace.basisFun (Fin 4) ℝ).sum_sq_inner_left u
  simpa only [EuclideanSpace.basisFun_apply, u, InnerProductSpace.toDual_symm_apply,
    LinearIsometryEquiv.norm_map] using h

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [SigmaCompactSpace (poleOpen p)] {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C} {d : RiemannianHodgeContract I g ν p s}
  {A : MarkedCartesianAtlas C e g}
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
local notation "X" => poleOpen p
local notation "μ" => poleGaugeVolume I e g
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor

/-- The ordinary compact chart integral is compared in both directions to the
physical source integral, including its Jacobian. The constants work on
every measurable subset of the selected support and every global potential. -/
theorem MarkedFiniteAtlasNorms.coreSobolevIntegral (N : MarkedFiniteAtlasNorms d A)
    (i : N.core.centers) (δ : ℝ) :
    let c := extChartAt I (i : X)
    let K := tsupport (N.cutoff (.inl i))
    ∃ m > 0, ∃ b > 0, ∀ S : Set PoleModel, MeasurableSet S → S ⊆ c '' K →
      ∀ a : DifferentialForm I X 1,
      let chart := ∫⁻ y in S, ENNReal.ofReal (‖coreOrdinaryJet e g i a y‖^2) ∂modelHaar
      let phys := ∫⁻ x in c.symm '' S, ENNReal.ofReal (poleGaugeSobolevIntegrand I e g δ a a x) ∂μ
      ENNReal.ofReal m * chart ≤ phys ∧ phys ≤ ENNReal.ofReal b * chart := by
  let c := extChartAt I (i : X)
  let K := tsupport (N.cutoff (.inl i))
  have hK : IsCompact K := (N.coreSupport i).1
  have hsrc : K ⊆ c.source := by simpa [c] using (N.coreSupport i).2
  let J := chartDensity hₑ (i : X)
  have hJ := (chartDensity_contMDiffOn hₑ (i : X)).continuousOn.mono (N.coreSupport i).2
  obtain ⟨j,hj,hlo⟩ := hK.exists_forall_le' hJ fun x hx => chartDensity_pos hₑ (i : X) ((N.coreSupport i).2 hx)
  obtain ⟨k,hk⟩ := hK.bddAbove_image hJ
  obtain ⟨m,hm,b,hb,hcomp⟩ := N.coreSourceCoordinates (d := d) i δ
  refine ⟨j*m,by positivity,(max 1 k)*b,by positivity,?_⟩
  intro S hS hSK a
  have ht : S ⊆ c.target := fun y hy => by
    obtain ⟨q,hq,rfl⟩ := hSK hy
    exact c.map_source (hsrc hq)
  dsimp only
  rw [coreCoordinateSourceEnergy_lintegral e g δ a i hS ht]
  let A₀ := fun y => ‖coreOrdinaryJet e g i a y‖^2
  have he (y : PoleModel) (hy : y ∈ S) :
      (j*m)*A₀ y ≤ J (c.symm y) * coreCoordinateSourceEnergy e g δ a i y ∧
      J (c.symm y) * coreCoordinateSourceEnergy e g δ a i y ≤ (max 1 k*b)*A₀ y := by
    obtain ⟨q,hq,rfl⟩ := hSK hy
    have hc := hcomp q hq (coreOrdinaryJet e g i a (c q))
    have eqn := (coreOrdinaryJet_energy e g i δ a (c.map_source (hsrc hq))).trans
      (coreCoordinateSourceEnergy_eq e g δ a i (c.map_source (hsrc hq))).symm
    rw [← eqn,c.left_inv (hsrc hq)]
    have hp := (hlo q hq).trans' hj.le
    have hn := (mul_nonneg hm.le (sq_nonneg _)).trans hc.1
    constructor
    · rw [mul_assoc]
      exact mul_le_mul (hlo q hq) hc.1 (mul_nonneg hm.le (sq_nonneg _)) hp
    · rw [mul_assoc]
      exact mul_le_mul ((hk (mem_image_of_mem _ hq)).trans (le_max_right ..)) hc.2 hn (le_trans zero_le_one (le_max_left ..))
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  constructor <;> apply setLIntegral_mono' hS <;> intro y hy
  · rw [← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_mul (chartDensity_pos hₑ (i : X) (by
      change c.symm y ∈ (chartAt H (i : X)).source
      simpa only [c,extChartAt_source] using c.map_target (ht hy))).le]
    exact ENNReal.ofReal_le_ofReal (he y hy).1
  · rw [← ENNReal.ofReal_mul (chartDensity_pos hₑ (i : X) (by
      change c.symm y ∈ (chartAt H (i : X)).source
      simpa only [c,extChartAt_source] using c.map_target (ht hy))).le, ← ENNReal.ofReal_mul (by positivity)]
    exact ENNReal.ofReal_le_ofReal (he y hy).2

omit [I.Boundaryless] in
/-- A whole first jet on an angular patch, with constants independent of log
radius. Both energies are computed after multiplying the actual global test
by its cutoff. The product chart uses its ordinary Fréchet derivative. -/
theorem MarkedFiniteAtlasNorms.linkSobolevEnergy (N : MarkedFiniteAtlasNorms d A) (i : N.link.centers) :
    let c := extChartAt (𝓡 3) (i : MarkedCrossSection)
    ∃ m > 0, ∃ b > 0, ∀ θ ∈ tsupport (N.link.partition i), ∀ z : ℝ, N.L < Real.exp z →
      ∀ (a : poleGaugeTests I (p := p)) (δ : ℝ),
      let v := markedLocalizedPotential (N.cutoff (.inr i)) a
      let x := Real.exp z • (θ : PoleModel)
      let value := ∑ j, (A.potentialValue v.val x j)^2
      let J := ∑ j : Fin 4, ‖fderiv ℝ ((fun y => A.potentialValue v.val y j) ∘
        markedLogChartMap i) (z,c θ)‖^2
      let raw := Real.exp (-(2*δ)*z) * (value + ∑ ij, (A.potentialJet v.val x ij)^2)
      let ordinary := Real.exp (-(2*δ)*z) * (value + J)
      m * raw ≤ ordinary ∧ ordinary ≤ b * raw := by
  obtain ⟨m,hm,b,hb,hJ⟩ := N.linkSourceCoordinates (d := d) i
  refine ⟨min 1 (m^2),lt_min zero_lt_one (sq_pos_of_pos hm),max 1 (b^2),zero_lt_one.trans_le (le_max_left ..),?_⟩
  intro θ hθ z hz a δ
  let c := extChartAt (𝓡 3) (i : MarkedCrossSection)
  let x := Real.exp z • (θ : PoleModel)
  let v := markedLocalizedPotential (N.cutoff (.inr i)) a
  let f := fun j y => A.potentialValue v.val y j
  have hsrc : θ ∈ c.source := by
    simpa only [c,extChartAt_source] using N.link.subordinate i hθ
  have hx : markedLogChartMap i (z,c θ) = x := by
    rw [markedLogChartMap_apply,c.left_inv hsrc]
  have hn : ‖x‖ = Real.exp z := by simp [x,norm_smul,norm_eq_of_mem_sphere θ]
  let l := fun j => Real.exp z • fderiv ℝ (f j) x
  let k := fun j => fderiv ℝ (f j ∘ markedLogChartMap i) (z,c θ)
  have eJ : (∑ ij, (A.potentialJet v.val x ij)^2) = ∑ j, ‖l j‖^2 := by
    rw [Fintype.sum_prod_type,Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    rw [← covectorComponents_sq]
    simp [l,f,MarkedCartesianAtlas.potentialJet,hn,smul_eq_mul]
  have h (j : Fin 4) : m*‖l j‖ ≤ ‖k j‖ ∧ ‖k j‖ ≤ b*‖l j‖ := by
    have hh := hJ θ hθ z hz a j
    change m * ‖Real.exp z • fderiv ℝ (f j) (markedLogChartMap i (z,c θ))‖ ≤ ‖k j‖ ∧
      ‖k j‖ ≤ b * ‖Real.exp z • fderiv ℝ (f j) (markedLogChartMap i (z,c θ))‖ at hh
    rw [hx] at hh
    exact hh
  have lower : m^2 * ∑ j, ‖l j‖^2 ≤ ∑ j, ‖k j‖^2 := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun j _ => (mul_pow _ _ 2).symm.le.trans (pow_le_pow_left₀ (by positivity) (h j).1 2)
  have upper : ∑ j, ‖k j‖^2 ≤ b^2 * ∑ j, ‖l j‖^2 := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun j _ => (pow_le_pow_left₀ (norm_nonneg _) (h j).2 2).trans_eq (mul_pow _ _ 2)
  dsimp only
  change min 1 (m^2) * (_ * (_ + ∑ ij, (A.potentialJet v.val x ij)^2)) ≤ _ ∧ _ ≤ max 1 (b^2) * (_ * (_ + ∑ ij, (A.potentialJet v.val x ij)^2))
  rw [eJ]
  let value := ∑ j, (A.potentialValue v.val x j)^2
  have nv : 0 ≤ value := Finset.sum_nonneg fun j _ => sq_nonneg _
  have nj : 0 ≤ ∑ j, ‖l j‖^2 := Finset.sum_nonneg fun j _ => sq_nonneg _
  have lo := add_le_add (mul_le_of_le_one_left nv (min_le_left 1 (m^2)))
    ((mul_le_mul_of_nonneg_right (min_le_right 1 (m^2)) nj).trans lower)
  have hi := add_le_add (le_mul_of_one_le_left nv (le_max_left 1 (b^2)))
    (upper.trans (mul_le_mul_of_nonneg_right (le_max_right 1 (b^2)) nj))
  rw [←mul_add] at lo hi
  constructor
  · rw [mul_left_comm]
    exact mul_le_mul_of_nonneg_left lo (Real.exp_pos _).le
  · rw [mul_left_comm]
    exact mul_le_mul_of_nonneg_left hi (Real.exp_pos _).le

end SmoothPoincare.MasterTwo
