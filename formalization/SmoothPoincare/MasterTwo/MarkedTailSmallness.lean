import SmoothPoincare.MasterTwo.AnnularCoefficientRows
import SmoothPoincare.MasterTwo.WeightedCylinderEnergy

/-! # Uniform smallness of the marked operator on the tail

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input checkout 7c644bae2097f30f5104440219840d1a2682b4d7.
Actual serving model and effort unavailable.
-/

noncomputable section

open Bundle DifferentialGeometry Filter Matrix MeasureTheory Metric Set
open scoped Manifold ContDiff Topology ENNReal

namespace SmoothPoincare.MasterTwo

private theorem abs_entry_le_sqrt_energy {ι : Type*} [Fintype ι]
    (u : ι → ℝ) {B : ℝ} (hB : cartesianEnergy u ≤ B) (i : ι) : |u i| ≤ Real.sqrt B := by
  classical
  rw [← Real.sqrt_sq_eq_abs]
  exact Real.sqrt_le_sqrt ((Finset.single_le_sum
    (f := fun j => u j ^ 2) (fun j _ => sq_nonneg _) (Finset.mem_univ i)).trans hB)

/-- Uniform comparison of all four rows, on the same value and ordinary scaled jet.
The bounds on entries include the complete scalar drift. -/
theorem markedFourRows_difference_energy (Q : PoleCartesianGram) (drift v : Fin 4 → ℝ)
    (w : Fin 4 × Fin 4 → ℝ) {η : ℝ} (hη : 0 ≤ η)
    (hG : ∀ i j, |cartesianCometric Q i j - cartesianCometric flatCartesianGram i j| ≤ η)
    (hB : ∀ i j, |cartesianChiralCoefficientMatrix Q i j -
      cartesianChiralCoefficientMatrix flatCartesianGram i j| ≤ η)
    (hdrift : ∀ j, |drift j| ≤ η) :
    cartesianEnergy (markedFourRows Q drift v w - markedFourRows flatCartesianGram 0 v w) ≤
      (40 * η) ^ 2 * (cartesianEnergy v + cartesianEnergy w) := by
  let B := cartesianEnergy v + cartesianEnergy w
  let K := Real.sqrt B
  have hv : 0 ≤ cartesianEnergy v := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hw : 0 ≤ cartesianEnergy w := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hK : 0 ≤ K := Real.sqrt_nonneg _
  have hv' (i : Fin 4) : |v i| ≤ K := abs_entry_le_sqrt_energy v (le_add_of_nonneg_right hw) i
  have hw' (ij : Fin 4 × Fin 4) : |w ij| ≤ K :=
    abs_entry_le_sqrt_energy w (le_add_of_nonneg_left hv) ij
  have habs (a b : ℝ) (ha : |a| ≤ η) (hb : |b| ≤ K) : |a * b| ≤ η * K := by
    rw [abs_mul]
    exact mul_le_mul ha hb (abs_nonneg _) hη
  have hrow (i : Fin 4) :
      |(markedFourRows Q drift v w - markedFourRows flatCartesianGram 0 v w) i| ≤ 20 * η * K := by
    induction i using Fin.cases with
    | zero =>
      have heq : (markedFourRows Q drift v w - markedFourRows flatCartesianGram 0 v w) 0 =
          -(∑ i : Fin 4, ∑ j : Fin 4, (cartesianCometric Q i j -
              cartesianCometric flatCartesianGram i j) * w (i,j)) +
            ∑ j, drift j * v j := by
        simp only [markedFourRows, markedFramedJet, Pi.sub_apply, Pi.add_apply, Fin.cons_zero,
          Pi.zero_apply, zero_mul, Finset.sum_const_zero, add_zero, sub_mul, Finset.sum_sub_distrib]
        ring
      rw [heq]
      have h1 : |∑ i : Fin 4, ∑ j : Fin 4, (cartesianCometric Q i j -
              cartesianCometric flatCartesianGram i j) * w (i,j)| ≤ 16 * (η * K) := by
        apply (Finset.abs_sum_le_sum_abs _ _).trans
        apply (Finset.sum_le_sum (fun i _ => Finset.abs_sum_le_sum_abs _ _)).trans
        have h := Finset.sum_le_sum (s := (Finset.univ : Finset (Fin 4))) fun i _ =>
          Finset.sum_le_sum (s := (Finset.univ : Finset (Fin 4))) fun j _ =>
            habs _ _ (hG i j) (hw' (i,j))
        exact h.trans_eq (by norm_num; ring)
      have h2 : |∑ j, drift j * v j| ≤ 4 * (η * K) := by
        apply (Finset.abs_sum_le_sum_abs _ _).trans
        have h := Finset.sum_le_sum (s := (Finset.univ : Finset (Fin 4))) fun j _ =>
          habs _ _ (hdrift j) (hv' j)
        exact h.trans_eq (by norm_num)
      apply (abs_add_le _ _).trans
      rw [abs_neg]
      linarith
    | succ i =>
      have heq : (markedFourRows Q drift v w - markedFourRows flatCartesianGram 0 v w) i.succ =
          ∑ j : Fin 6, (cartesianChiralCoefficientMatrix Q i j -
            cartesianChiralCoefficientMatrix flatCartesianGram i j) *
            MarkedCartesianAtlas.alternatingJet w j := by
        simp only [markedFourRows, markedFramedJet, Pi.sub_apply, Pi.add_apply, Fin.cons_succ,
          Pi.zero_apply, add_zero]
        rw [← cartesianChiralCoefficientMatrix_mulVec, ← cartesianChiralCoefficientMatrix_mulVec]
        simp only [Matrix.mulVec, dotProduct, sub_mul, Finset.sum_sub_distrib]
      have halt (j : Fin 6) : |MarkedCartesianAtlas.alternatingJet w j| ≤ 2 * K := by
        have heq' : MarkedCartesianAtlas.alternatingJet w j =
            w (annularJetPairs j) - w (annularJetPairs j).swap := by
          fin_cases j <;> rfl
        rw [heq']
        linarith [abs_sub (w (annularJetPairs j)) (w (annularJetPairs j).swap),
          hw' (annularJetPairs j), hw' (annularJetPairs j).swap]
      rw [heq]
      apply (Finset.abs_sum_le_sum_abs _ _).trans
      have hm (j : Fin 6) :
          |(cartesianChiralCoefficientMatrix Q i j - cartesianChiralCoefficientMatrix flatCartesianGram i j) *
                  MarkedCartesianAtlas.alternatingJet w j| ≤ η * (2 * K) := by
        rw [abs_mul]
        exact mul_le_mul (hB i j) (halt j) (abs_nonneg _) hη
      apply (Finset.sum_le_sum fun j _ => hm j).trans
      norm_num
      nlinarith [mul_nonneg hη hK]
  have hs (i : Fin 4) :
      ((markedFourRows Q drift v w - markedFourRows flatCartesianGram 0 v w) i)^2 ≤
        (20 * η)^2 * B := by
    have hh := pow_le_pow_left₀ (abs_nonneg _) (hrow i) 2
    rwa [sq_abs, mul_pow, Real.sq_sqrt (add_nonneg hv hw)] at hh
  apply (Finset.sum_le_sum fun i _ => hs i).trans_eq
  norm_num
  ring

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [T2Space (TangentBundle I M)] {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}

private theorem eventually_small_of_quadratic {f : PoleModel → ℝ}
    (hf : ∃ B : ℝ, ∀ᶠ x in poleCoordinateInfinity, |f x| ≤ B * ‖x‖⁻¹ ^ 2)
    {η : ℝ} (hη : 0 < η) : ∀ᶠ x in poleCoordinateInfinity, |f x| ≤ η := by
  obtain ⟨B, hB⟩ := hf
  have ht : Tendsto (fun x : PoleModel => ‖x‖⁻¹) poleCoordinateInfinity (𝓝 0) :=
    tendsto_inv_atTop_zero.comp tendsto_comap
  have hlim : Tendsto (fun x : PoleModel => B * ‖x‖⁻¹ ^ 2) poleCoordinateInfinity (𝓝 0) := by
    simpa using (ht.pow 2).const_mul B
  filter_upwards [hB, hlim.eventually_lt_const hη] with x hx hlimx
  exact hx.trans hlimx.le

/-- The marked coefficient difference tends to zero in the Euclidean operator bound
on all combined value and jet columns, with a threshold independent of those columns. -/
theorem markedFourRows_eventually_small (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ (v : Fin 4 → ℝ) (w : Fin 4 × Fin 4 → ℝ),
      cartesianEnergy (markedFourRows (invertedCartesianGram g C x)
          (fun j => cylindricalGaugeDrift (invertedCartesianGram g C) j x) v w -
        markedFourRows flatCartesianGram 0 v w) ≤
        ε ^ 2 * (cartesianEnergy v + cartesianEnergy w) := by
  let η := ε / 40
  have hη : 0 < η := by positivity
  have hg (i j : Fin 4) : ∀ᶠ x in poleCoordinateInfinity,
      |cartesianCometric (invertedCartesianGram g C x) i j -
        cartesianCometric flatCartesianGram i j| ≤ η := by
    have hflat : cartesianCometric flatCartesianGram i j = flatCartesianGram i j := by
      have hm : Matrix.of flatCartesianGram = 1 := by ext i j; rfl
      simp [cartesianCometric, hm, flatCartesianGram, Matrix.one_apply]
    rw [hflat]
    obtain ⟨K, _, hK⟩ := markedGaugeCoefficient_bounds g C F hn ho i j
    exact eventually_small_of_quadratic ⟨K, hK.mono fun x hx => hx.2.2.1⟩ hη
  have hb (i : Fin 3) (j : Fin 6) : ∀ᶠ x in poleCoordinateInfinity,
      |cartesianChiralCoefficientMatrix (invertedCartesianGram g C x) i j -
        cartesianChiralCoefficientMatrix flatCartesianGram i j| ≤ η := by
    obtain ⟨K, _, hK⟩ := markedChiralCoefficient_bounds g C F hn ho (Pi.single j 1) i
    apply eventually_small_of_quadratic _ hη
    exact ⟨K, hK.mono fun x hx => by
      simpa only [cartesianChiralCoefficientMatrix, Matrix.of_apply, cartesianChiralOutput_flat] using hx.2.1⟩
  have hd (j : Fin 4) : ∀ᶠ x in poleCoordinateInfinity,
      |cylindricalGaugeDrift (invertedCartesianGram g C) j x| ≤ η := by
    obtain ⟨K, _, hK⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 j
    exact eventually_small_of_quadratic ⟨K, hK.mono fun x hx => hx.2.2.2⟩ hη
  filter_upwards [eventually_all.mpr fun i => eventually_all.mpr (hg i),
    eventually_all.mpr fun i => eventually_all.mpr (hb i), eventually_all.mpr hd] with x hG hB hD
  intro v w
  simpa only [show 40 * η = ε by dsimp [η]; ring] using
    markedFourRows_difference_energy _ _ v w hη.le hG hB hD

namespace MarkedCartesianAtlas

/-- Square of the coordinate error of the physical radial operator relative to
the frozen radial operator, on the same potential on the same marked end. -/
def physicalRowsDifferenceEnergy (A : MarkedCartesianAtlas C e g)
    (d : RiemannianHodgeContract I g ν p s) (a : poleGaugeTests I (p := p)) (x : PoleModel) : ℝ :=
  let out := poleGaugeOperator I d e.logFactor e.smooth_logFactor a.val (A.param x)
  let Q := invertedCartesianGram g C x
  let v := A.potentialValue a.val
  cartesianEnergy
    (Fin.cons (‖x‖ * out.1) (cartesianNegativeFrameRead Q (‖x‖ • A.twoFormCoordinates x out.2)) -
      ‖x‖ • flatWeightedD0 v x)

/-- One original full exterior works for every test. The target is read using
the actual scalar and marked negative three-frame, and the model is the frozen
four-row operator evaluated on the same pulled-back potential. -/
theorem exists_physicalRows_tail_small (A : MarkedCartesianAtlas C e g)
    (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F) {ε : ℝ} (hε : 0 < ε) :
    ∃ L ≥ A.R, ∀ x : PoleModel, L < ‖x‖ → ∀ a : poleGaugeTests I (p := p),
      A.physicalRowsDifferenceEnergy d a x ≤ ε ^ 2 *
        (cartesianEnergy (A.potentialValue a.val x) + cartesianEnergy (A.potentialJet a.val x)) := by
  have h := (A.eventually_fourRows d F hn ho hpos).and (markedFourRows_eventually_small F hn ho hε)
  obtain ⟨L, hL⟩ := eventually_atTop.mp (eventually_comap.mp h)
  refine ⟨max L A.R, le_max_right .., ?_⟩
  intro x hx a
  have hx' := hL ‖x‖ ((le_max_left L A.R).trans hx.le) x rfl
  have hderiv (j : Fin 4) : DifferentiableAt ℝ (fun y => A.potentialValue a.val y j) x :=
    (A.potentialValue_smooth a.val (A.source_mem x ((le_max_right L A.R).trans_lt hx)) j).differentiableAt (by simp)
  have hflat : markedFourRows flatCartesianGram 0 (A.potentialValue a.val x) (A.potentialJet a.val x) =
      ‖x‖ • flatWeightedD0 (A.potentialValue a.val) x := by
    rw [← markedFourRows_flat_field]
    congr 1
    funext ij
    rw [fderiv_pi hderiv]
    rfl
  rw [physicalRowsDifferenceEnergy, hx'.1 a.val, ← hflat]
  exact hx'.2 _ _

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

/-- Weighted squared error on any sufficiently far original end, with the product
cylinder measure and the same physical-test source norm as the completed realization. -/
theorem exists_weightedPhysicalRows_tail_small [CompactSpace M] [SigmaCompactSpace (poleOpen p)]
    (A : MarkedCartesianAtlas C e g) (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hpos : 0 < poleTopFrameValue ν F) {δ ε : ℝ} (hε : 0 < ε)
    {O : OverlapTestPairing (poleGaugePotentialPairing I e g δ)}
    (hO : IsMarkedProductNorm A O (A.sourceEndPairing δ)) :
    ∃ R ≥ A.R, ∀ L ≥ R, ∀ a : poleGaugeTests I (p := p),
      (∫⁻ θ : sphere (0 : PoleModel) 1, ∫⁻ z in Ioi (Real.log L),
        ENNReal.ofReal (Real.exp (-(2*δ)*z)) *
          ENNReal.ofReal (A.physicalRowsDifferenceEnergy d a (Real.exp z • (θ : PoleModel)))
          ∂volume ∂(volume : Measure PoleModel).toSphere) ≤
      ENNReal.ofReal (ε ^ 2) *
        ENNReal.ofReal (‖integratedTestInclusion O.pairing (poleGaugeVolume I e g) a‖ ^ 2) := by
  obtain ⟨L₀, hL₀, hsmall⟩ := A.exists_physicalRows_tail_small d F hn ho hpos hε
  obtain ⟨L₁, _, hsource⟩ := hO.sourceCylinder F hn ho
  refine ⟨max L₀ L₁, hL₀.trans (le_max_left ..), ?_⟩
  intro L hL a
  have hLpos : 0 < L := A.positive.trans_le (hL₀.trans ((le_max_left ..).trans hL))
  rw [hsource L ((le_max_right ..).trans hL) a]
  apply le_trans _ (mul_le_mul_right le_add_self (ENNReal.ofReal (ε ^ 2)))
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  apply lintegral_mono
  intro θ
  dsimp only
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  apply setLIntegral_mono' measurableSet_Ioi
  intro z hz
  let x : PoleModel := Real.exp z • (θ : PoleModel)
  have hx : L < ‖x‖ := by
    rw [show ‖x‖ = Real.exp z by simp [x, norm_smul, norm_eq_of_mem_sphere θ, abs_of_pos (Real.exp_pos _)]]
    exact (Real.log_lt_iff_lt_exp hLpos).mp hz
  have herr := ENNReal.ofReal_le_ofReal (hsmall x (((le_max_left L₀ L₁).trans hL).trans_lt hx) a)
  rw [ENNReal.ofReal_mul (sq_nonneg ε)] at herr
  convert mul_le_mul_right herr (ENNReal.ofReal (Real.exp (-(2 * δ) * z))) using 1; ac_rfl

end MarkedCartesianAtlas
end SmoothPoincare.MasterTwo
