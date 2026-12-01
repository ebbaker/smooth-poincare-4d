import SmoothPoincare.MasterTwo.WeightedRescaledInteriorEstimate
import SmoothPoincare.MasterTwo.WeightedFlatLaplacian
import Mathlib.Analysis.Calculus.LineDeriv.IntegrationByParts

/-! # Flat graph bound in the ordered-partial annular norms

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `0e13b02f16fa92df595e5daab4e13a3df39ae233`, M2F-01-B02/flat-graph.
Selected lead GPT-6.2 Astra/ultra, bounded helper configured GPT-6.2 Sol/ultra.
Actual serving settings unavailable.
-/

noncomputable section

open Matrix MeasureTheory Set
open scoped ContDiff

namespace SmoothPoincare.MasterTwo

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩

private abbrev Column := Fin 4 → ℝ
private abbrev direction (i : Fin 4) : PoleModel := EuclideanSpace.single i 1
private abbrev symbolMatrix (i : Fin 4) : Matrix (Fin 4) (Fin 4) ℝ :=
  flatWeightedSymbol (Pi.single i 1)

private def directional (v : PoleModel) (w : AnnularColumn) : AnnularColumn :=
  fun x => fderiv ℝ w x v

private theorem smooth_directional {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (v : PoleModel) : ContDiff ℝ ∞ (directional v w) :=
  (hw.fderiv_right (by simp)).clm_apply contDiff_const

private theorem compact_directional {w : AnnularColumn} (hw : HasCompactSupport w)
    (v : PoleModel) : HasCompactSupport (directional v w) :=
  hw.fderiv_apply ℝ v

private theorem fderiv_clm {F G : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [NormedAddCommGroup G] [NormedSpace ℝ G] (L : F →L[ℝ] G) {f : PoleModel → F}
    {x : PoleModel} (hf : DifferentiableAt ℝ f x) (v : PoleModel) :
    fderiv ℝ (fun y => L (f y)) x v = L (fderiv ℝ f x v) :=
  DFunLike.congr_fun (L.hasFDerivAt.comp x hf.hasFDerivAt).fderiv v

private theorem fderiv_component {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (x v : PoleModel) (i : Fin 4) :
    fderiv ℝ (fun y => w y i) x v = fderiv ℝ w x v i := by
  let e : Column →L[ℝ] ℝ := ContinuousLinearMap.proj (R := ℝ) i
  exact fderiv_clm e (hw.differentiable (by simp) x) v

/-- The existing annular expression has exactly the same scalar and chiral
coefficients as the flat differential in the adjoint composition. -/
theorem rescaledAnnularFlatOperator_eq_flatWeightedD0 {w : AnnularColumn}
    (hw : ContDiff ℝ ∞ w) : rescaledAnnularFlatOperator w = flatWeightedD0 w := by
  funext x
  rw [rescaledAnnularFlatOperator, markedFourRows_flat, flatWeightedD0]
  apply Finset.sum_congr rfl
  intro i _
  congr 1
  funext j
  exact fderiv_component hw x (direction i) j

private def matrixJet (A : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ) :
    (PoleModel →L[ℝ] Column) →L[ℝ] Column :=
  ∑ i, (A i).mulVecLin.toContinuousLinearMap.comp
    (ContinuousLinearMap.apply ℝ Column (direction i))

private theorem matrixJet_apply (A : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ)
    (L : PoleModel →L[ℝ] Column) :
    matrixJet A L = ∑ i, (A i).mulVec (L (direction i)) := by
  simp [matrixJet]

private theorem flat_as_matrixJet (w : AnnularColumn) :
    flatWeightedD0 w = fun x => matrixJet symbolMatrix (fderiv ℝ w x) := by
  funext x
  rw [matrixJet_apply]
  rfl

private theorem smooth_flat {w : AnnularColumn} (hw : ContDiff ℝ ∞ w) :
    ContDiff ℝ ∞ (flatWeightedD0 w) := by
  rw [flat_as_matrixJet]
  exact (matrixJet symbolMatrix).contDiff.comp (hw.fderiv_right (by simp))

private theorem compact_flat {w : AnnularColumn} (hw : HasCompactSupport w) :
    HasCompactSupport (flatWeightedD0 w) := by
  apply hw.mono'
  intro x hx
  by_contra hn
  apply hx
  simp [flat_as_matrixJet, fderiv_of_notMem_tsupport ℝ hn]

private theorem directional_flat {w : AnnularColumn} (hw : ContDiff ℝ ∞ w) (v : PoleModel) :
    directional v (flatWeightedD0 w) = flatWeightedD0 (directional v w) := by
  funext x
  have hdiff := (hw.fderiv_right (m := ∞) (by simp)).differentiable (by simp) x
  have hsymm := (hw.contDiffAt (x := x)).isSymmSndFDerivAt (by simp)
  have hflat : directional v (flatWeightedD0 w) x =
      matrixJet symbolMatrix (fderiv ℝ (fderiv ℝ w) x v) := by
    rw [flat_as_matrixJet]
    exact fderiv_clm (matrixJet symbolMatrix) hdiff v
  rw [hflat, matrixJet_apply, flatWeightedD0]
  apply Finset.sum_congr rfl
  intro i _
  congr 1
  exact (hsymm.eq v (direction i)).trans
    (fderiv_clm (ContinuousLinearMap.apply ℝ Column v) hdiff (direction i)).symm

private def columnPair : Column →L[ℝ] Column →L[ℝ] ℝ :=
  (LinearMap.toContinuousLinearMap.toLinearMap.comp
    (dotProductBilin ℝ ℝ (m := Fin 4))).toContinuousLinearMap

private theorem columnPair_apply (a b : Column) : columnPair a b = a ⬝ᵥ b := rfl

private theorem integrable_pair {f g : AnnularColumn} (hf : Continuous f)
    (hg : Continuous g) (hfc : HasCompactSupport f) :
    Integrable (fun x => f x ⬝ᵥ g x) (volume : Measure PoleModel) := by
  simp_rw [← columnPair_apply]
  apply ((columnPair.continuous.comp hf).clm_apply hg).integrable_of_hasCompactSupport
  apply hfc.mono'
  intro x hx
  by_contra hn
  apply hx
  change columnPair (f x) (g x) = 0
  rw [Function.notMem_support.mp (fun h => hn (subset_tsupport _ h))]
  simp

private theorem directional_ibp {f g : AnnularColumn} (hf : ContDiff ℝ ∞ f)
    (hg : ContDiff ℝ ∞ g) (hfc : HasCompactSupport f) (v : PoleModel) :
    (∫ x, f x ⬝ᵥ directional v g x ∂(volume : Measure PoleModel)) =
      -(∫ x, directional v f x ⬝ᵥ g x ∂(volume : Measure PoleModel)) := by
  simpa only [columnPair_apply, directional] using
    (integral_bilinear_fderiv_right_eq_neg_left_of_integrable
      (B := columnPair) (f := f) (g := g) (v := v) (μ := (volume : Measure PoleModel))
      (by
        simpa only [columnPair_apply, directional] using
          integrable_pair (smooth_directional hf v).continuous hg.continuous
            (compact_directional hfc v))
      (by
        simpa only [columnPair_apply, directional] using
          integrable_pair hf.continuous (smooth_directional hg v).continuous hfc)
      (by simpa only [columnPair_apply] using integrable_pair hf.continuous hg.continuous hfc)
      (fun x _ => hf.differentiable (by simp) x) (fun x _ => hg.differentiable (by simp) x))

private theorem adjoint_pair {f g : AnnularColumn} (hf : ContDiff ℝ ∞ f)
    (hg : ContDiff ℝ ∞ g) (hfc : HasCompactSupport f) :
    (∫ x, f x ⬝ᵥ flatWeightedD0 g x ∂(volume : Measure PoleModel)) =
      ∫ x, flatWeightedD0Adjoint f x ⬝ᵥ g x ∂(volume : Measure PoleModel) := by
  let A (i : Fin 4) : Column →L[ℝ] Column := (symbolMatrix i).transpose.mulVecLin.toContinuousLinearMap
  let a (i : Fin 4) : AnnularColumn := fun x => A i (f x)
  have ha (i : Fin 4) : ContDiff ℝ ∞ (a i) := (A i).contDiff.comp hf
  have hca (i : Fin 4) : HasCompactSupport (a i) := hfc.comp_left (map_zero (A i))
  have hd (i : Fin 4) (x : PoleModel) :
      directional (direction i) (a i) x = A i (directional (direction i) f x) :=
    fderiv_clm (A i) (hf.differentiable (by simp) x) _
  have ht (i : Fin 4) (x : PoleModel) :
      f x ⬝ᵥ (symbolMatrix i).mulVec (directional (direction i) g x) =
        a i x ⬝ᵥ directional (direction i) g x :=
    (dotProduct_transpose_mulVec (symbolMatrix i) _ _).symm.trans (dotProduct_comm _ _)
  simp only [flatWeightedD0, flatWeightedD0Adjoint, dotProduct_sum, neg_dotProduct, sum_dotProduct]
  change (∫ x, ∑ i, f x ⬝ᵥ (symbolMatrix i).mulVec (directional (direction i) g x)
    ∂(volume : Measure PoleModel)) =
      ∫ x, -(∑ i, A i (directional (direction i) f x) ⬝ᵥ g x) ∂(volume : Measure PoleModel)
  simp_rw [ht]
  change (∫ x, ∑ i, a i x ⬝ᵥ directional (direction i) g x ∂(volume : Measure PoleModel)) =
    ∫ x, -(∑ i, A i (directional (direction i) f x) ⬝ᵥ g x) ∂(volume : Measure PoleModel)
  simp_rw [← hd]
  rw [integral_neg,
    integral_finsetSum _ (fun i _ => integrable_pair (ha i).continuous
      (smooth_directional hg _).continuous (hca i)),
    integral_finsetSum _ (fun i _ => integrable_pair (smooth_directional (ha i) _).continuous
      hg.continuous (compact_directional (hca i) _)), ← Finset.sum_neg_distrib]
  exact Finset.sum_congr rfl fun i _ => directional_ibp (ha i) hg (hca i) _

private theorem cartesianEnergy_eq_pair (a : Column) : cartesianEnergy a = a ⬝ᵥ a := by
  simp [cartesianEnergy, dotProduct, pow_two]

private theorem flat_energy {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (hc : HasCompactSupport w) :
    (∫ x, cartesianEnergy (flatWeightedD0 w x) ∂(volume : Measure PoleModel)) =
      ∑ i : Fin 4, ∫ x, cartesianEnergy (directional (direction i) w x)
        ∂(volume : Measure PoleModel) := by
  simp_rw [cartesianEnergy_eq_pair]
  rw [adjoint_pair (smooth_flat hw) hw (compact_flat hc)]
  simp_rw [flatWeightedD0Adjoint_D0 (hw.contDiffAt.of_le (by simp)), flatWeightedLaplacian,
    neg_dotProduct, sum_dotProduct, integral_neg]
  have hsecond (i : Fin 4) (x : PoleModel) : directional (direction i) (directional (direction i) w) x =
      fderiv ℝ (fderiv ℝ w) x (direction i) (direction i) :=
    fderiv_clm (ContinuousLinearMap.apply ℝ Column (direction i))
      ((hw.fderiv_right (m := ∞) (by simp)).differentiable (by simp) x) (direction i)
  simp_rw [← hsecond]
  change -(∫ x, ∑ i, directional (direction i) (directional (direction i) w) x ⬝ᵥ w x
    ∂(volume : Measure PoleModel)) = _
  rw [integral_finsetSum _ (fun i _ => integrable_pair
    (smooth_directional (smooth_directional hw _) _).continuous hw.continuous
    (compact_directional (compact_directional hc _) _))]
  rw [← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro i _
  have h := directional_ibp hw (smooth_directional hw (direction i)) hc (direction i)
  simp_rw [dotProduct_comm (w _) (directional _ (directional _ w) _)] at h
  rw [h, neg_neg]

private def directionalList (w : AnnularColumn) : List PoleModel → AnnularColumn
  | [] => w
  | v :: vs => directional v (directionalList w vs)

private theorem smooth_directionalList {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (vs : List PoleModel) : ContDiff ℝ ∞ (directionalList w vs) := by
  induction vs with
  | nil => exact hw
  | cons v _ ih => exact smooth_directional ih v

private theorem compact_directionalList {w : AnnularColumn} (hw : HasCompactSupport w)
    (vs : List PoleModel) : HasCompactSupport (directionalList w vs) := by
  induction vs with
  | nil => exact hw
  | cons v _ ih => exact compact_directional ih v

private theorem directionalList_component {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (vs : List PoleModel) (i : Fin 4) :
    (fun x => directionalList w vs x i) = coefficientDerivatives (fun x => w x i) vs := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    rw [coefficientDerivatives, ← ih]
    funext x
    exact (fderiv_component (smooth_directionalList hw vs) x v i).symm

private theorem directionalList_flat {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (vs : List PoleModel) :
    directionalList (flatWeightedD0 w) vs = flatWeightedD0 (directionalList w vs) := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    rw [directionalList, directionalList, ih]
    exact directional_flat (smooth_directionalList hw vs) v

private abbrev orderedDirections {k : ℕ} (ds : Fin k → Fin 4) : List PoleModel :=
  List.ofFn (fun j => direction (ds j))

private def orderedEnergy (w : AnnularColumn) (k : ℕ) : ℝ :=
  ∑ ds : Fin k → Fin 4, ∫ x, cartesianEnergy (directionalList w (orderedDirections ds) x)
    ∂(volume : Measure PoleModel)

private theorem orderedEnergy_nonneg (w : AnnularColumn) (k : ℕ) : 0 ≤ orderedEnergy w k :=
  Finset.sum_nonneg fun _ _ => integral_nonneg fun _ => Finset.sum_nonneg fun _ _ => sq_nonneg _

private theorem orderedEnergy_zero (w : AnnularColumn) :
    orderedEnergy w 0 = ∫ x, cartesianEnergy (w x) ∂(volume : Measure PoleModel) := by
  simp [orderedEnergy, orderedDirections, directionalList, List.ofFn_zero]

private theorem orderedEnergy_succ {w : AnnularColumn} (hw : ContDiff ℝ ∞ w)
    (hc : HasCompactSupport w) (k : ℕ) :
    orderedEnergy w (k + 1) = orderedEnergy (flatWeightedD0 w) k := by
  have hcons (i : Fin 4) (ds : Fin k → Fin 4) :
      orderedDirections (Fin.cons i ds) = direction i :: orderedDirections ds := by
    rw [orderedDirections, List.ofFn_succ]
    rfl
  unfold orderedEnergy
  rw [← (Fin.consEquiv (fun _ : Fin (k + 1) => Fin 4)).sum_comp,
    Fintype.sum_prod_type, Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro ds _
  rw [directionalList_flat hw, flat_energy (smooth_directionalList hw _)
    (compact_directionalList hc _)]
  apply Finset.sum_congr rfl
  intro i _
  change (∫ x, cartesianEnergy (directionalList w (orderedDirections (Fin.cons i ds)) x)
    ∂(volume : Measure PoleModel)) = _
  rw [hcons]
  rfl

private theorem annularSobolevNorm_sq_eq_sum (n : ℕ) {w : AnnularColumn} (hw : ContDiff ℝ ∞ w) :
    annularSobolevNorm n univ w ^ 2 = ∑ k ∈ Finset.range (n + 1), orderedEnergy w k := by
  have hterms (k : ℕ) :
      (∑ ds : Fin (k+1) → Fin 4, ∫ x, cartesianEnergy (fun i =>
        coefficientDerivatives (fun y => w y i) (orderedDirections ds) x)
          ∂(volume : Measure PoleModel)) = orderedEnergy w (k+1) := by
    unfold orderedEnergy
    apply Finset.sum_congr rfl
    intro ds _
    apply integral_congr_ae
    filter_upwards with x
    congr 1
    funext i
    exact congrFun (directionalList_component hw (orderedDirections ds) i).symm x
  rw [annularSobolevNorm]
  dsimp only [orderedDirections, direction] at hterms
  simp only [Measure.restrict_univ, ← orderedEnergy_zero w, hterms]
  rw [Real.sq_sqrt (add_nonneg (orderedEnergy_nonneg w 0)
    (Finset.sum_nonneg fun k _ => orderedEnergy_nonneg w (k+1))),
    Finset.sum_range_succ', add_comm]

/-- Integration by parts gives an exact graph identity in every integer
order. Each Cartesian derivative word occurs once, in the order used in
`annularSobolevNorm`. Compact support anywhere in the model suffices. -/
theorem annularFlatGraph_sq (n : ℕ) {w : AnnularColumn}
    (hw : ContDiff ℝ ∞ w) (hc : HasCompactSupport w) :
    annularSobolevNorm (n+1) univ w ^ 2 =
      annularSobolevNorm n univ (rescaledAnnularFlatOperator w) ^ 2 +
        annularSobolevNorm 0 univ w ^ 2 := by
  rw [rescaledAnnularFlatOperator_eq_flatWeightedD0 hw, annularSobolevNorm_sq_eq_sum _ hw,
    annularSobolevNorm_sq_eq_sum _ (smooth_flat hw), annularSobolevNorm_sq_eq_sum _ hw,
    Finset.sum_range_succ']
  simp [orderedEnergy_succ hw hc]

/-- The flat graph field of `MarkedAnnularEuclideanInputs` at graph constant one. -/
theorem annularFlatGraph (n : Fin 3) (w : AnnularColumn) (hw : ContDiff ℝ ∞ w)
    (hc : HasCompactSupport w) (_hsub : tsupport w ⊆ rescaledAnnulus) :
    annularSobolevNorm (n.val+1) univ w ≤ 1 *
      (annularSobolevNorm n.val univ (rescaledAnnularFlatOperator w) +
        annularSobolevNorm n.val univ w) := by
  rw [one_mul]
  let a := annularSobolevNorm n.val univ (rescaledAnnularFlatOperator w)
  let b := annularSobolevNorm n.val univ w
  have ha : 0 ≤ a := Real.sqrt_nonneg _
  have hb : 0 ≤ b := Real.sqrt_nonneg _
  have hb₀ : annularSobolevNorm 0 univ w ^ 2 ≤ b ^ 2 := by
    rw [annularSobolevNorm_sq_eq_sum _ hw, show b = annularSobolevNorm n.val univ w from rfl,
      annularSobolevNorm_sq_eq_sum _ hw]
    simp only [Nat.zero_add, Finset.sum_range_one]
    exact Finset.single_le_sum (fun k _ => orderedEnergy_nonneg w k) (by simp)
  apply (sq_le_sq₀ (Real.sqrt_nonneg _) (add_nonneg ha hb)).mp
  change annularSobolevNorm (n.val+1) univ w ^ 2 ≤ (a + b) ^ 2
  rw [annularFlatGraph_sq n.val hw hc]
  change a ^ 2 + _ ≤ (a + b) ^ 2
  nlinarith only [hb₀, mul_nonneg ha hb]

end SmoothPoincare.MasterTwo
