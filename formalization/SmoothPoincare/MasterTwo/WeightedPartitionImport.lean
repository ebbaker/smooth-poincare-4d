import SmoothPoincare.MasterTwo.WeightedPhysicalStability
import SmoothPoincare.MasterTwo.WeightedPartitionSobolev

/-! # Change of partition coordinates for the complex Fredholm supplier
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input bcacf7aa and the reviewed smooth-pencil working tree. -/
noncomputable section
open DifferentialGeometry MeasureTheory
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

section Coordinates
variable {E F G K : Type*}
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup G] [InnerProductSpace ℝ G] [CompleteSpace G]
  [NormedAddCommGroup K] [InnerProductSpace ℝ K] [CompleteSpace K]

/-- Equivalent real Hilbert norms give complex-linearly equivalent Banach realizations. -/
def hilbertComplexEquiv (L : E ≃L[ℝ] F) : (E →L[ℝ] ℂ) ≃L[ℂ] (F →L[ℝ] ℂ) where
  toFun := hilbertComplexOperator L.toContinuousLinearMap
  invFun := hilbertComplexOperator L.symm.toContinuousLinearMap
  map_add' := map_add _
  map_smul' := map_smul _
  left_inv f := by
    obtain ⟨a,b,rfl⟩ := hilbertComplexPair_surjective f
    simp only [hilbertComplexOperator_pair, ContinuousLinearEquiv.coe_coe, L.symm_apply_apply]
  right_inv f := by
    obtain ⟨a,b,rfl⟩ := hilbertComplexPair_surjective f
    simp only [hilbertComplexOperator_pair, ContinuousLinearEquiv.coe_coe, L.apply_symm_apply]
  continuous_toFun := (hilbertComplexOperator _).continuous
  continuous_invFun := (hilbertComplexOperator _).continuous

private theorem complexFredholm_transport (T : E →L[ℝ] F) (S : G →L[ℝ] K)
    (L : E ≃L[ℝ] G) (N : F ≃L[ℝ] K) (h : ∀ x, S (L x) = N (T x))
    (hs : (hilbertComplexOperator S).IsFredholm) : (hilbertComplexOperator T).IsFredholm := by
  let l := hilbertComplexEquiv L
  let n := hilbertComplexEquiv N.symm
  have he : hilbertComplexOperator T =
      n.toContinuousLinearMap.comp ((hilbertComplexOperator S).comp l.toContinuousLinearMap) := by
    ext1 f
    obtain ⟨a,b,rfl⟩ := hilbertComplexPair_surjective f
    change _ = hilbertComplexOperator N.symm.toContinuousLinearMap
      (hilbertComplexOperator S (hilbertComplexOperator L.toContinuousLinearMap (hilbertComplexPair a b)))
    simp only [hilbertComplexOperator_pair, ContinuousLinearEquiv.coe_coe, h, N.symm_apply_apply]
  rw [he]
  exact n.isFredholm.comp (hs.comp l.isFredholm)

theorem hilbertComplexFredholm_iff_of_equiv (T : E →L[ℝ] F) (S : G →L[ℝ] K)
    (L : E ≃L[ℝ] G) (N : F ≃L[ℝ] K) (h : ∀ x, S (L x) = N (T x)) :
    (hilbertComplexOperator S).IsFredholm ↔ (hilbertComplexOperator T).IsFredholm := by
  refine ⟨complexFredholm_transport T S L N h, complexFredholm_transport S T L.symm N.symm ?_⟩
  intro y
  apply N.injective
  rw [N.apply_symm_apply, ← h, L.apply_symm_apply]

end Coordinates

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g
variable {ι E U F ι' E' U' F' : Type*} [Fintype ι] [Fintype ι']
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup U] [NormedSpace ℝ U]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup U'] [NormedSpace ℝ U']
  [NormedAddCommGroup F'] [InnerProductSpace ℝ F']
variable (δ : ℝ)
  (L : PartitionSobolevData (poleGaugePotentialPairing I e g δ) ι E U F)
  (N : PartitionSobolevData (poleGaugeTargetPairing I d e (δ+1)) ι' E' U' F')

/-- The complex partition-domain operator tested in Theorem 6.2 at the
common cylinder weight −δ, in the paper's convention. -/
def markedComplexPartitionOperator :
    (L.Completion μ →L[ℝ] ℂ) →L[ℂ] (N.Completion μ →L[ℝ] ℂ) :=
  hilbertComplexOperator (L.completedOperator μ N (markedRadiusRealization d e δ))

/-- The paper's complex Fredholm conclusion for the localized operator gives
exactly the complex Fredholm hypothesis in the physical inverse criterion. -/
theorem markedComplexPartitionOperator_fredholm_iff :
    (markedComplexPartitionOperator d e δ L N).IsFredholm ↔
      (hilbertComplexOperator (markedRadiusRealization d e δ)).IsFredholm :=
  hilbertComplexFredholm_iff_of_equiv _ _ (L.completionEquiv μ) (N.completionEquiv μ)
    (fun x => DFunLike.congr_fun (L.completedOperator_commutes μ N (markedRadiusRealization d e δ)) x)

set_option maxHeartbeats 700000 in
theorem markedComplexPartitionOperator_test (a b : poleGaugeTests I (p := p)) :
    let i := integratedTestInclusion L.overlap.pairing μ
    let j := integratedTestInclusion N.overlap.pairing μ
    let D := fun u => markedTargetShiftTest d e δ (δ+1) (poleGaugeDifferential I d e u)
    markedComplexPartitionOperator d e δ L N (hilbertComplexPair (i a) (i b)) =
      hilbertComplexPair (j (D a)) (j (D b)) := by
  let D := (markedTargetShiftTest d e δ (δ+1)).comp (poleGaugeDifferential I d e)
  let T := L.completedOperator μ N (markedRadiusRealization d e δ)
  let i := integratedTestInclusion L.overlap.pairing μ
  let j := integratedTestInclusion N.overlap.pairing μ
  have ht (u : poleGaugeTests I (p := p)) : T (i u) = j (D u) :=
    L.completedOperator_test μ N D (markedRadiusRealization d e δ)
      (markedRadiusRealization_test d e δ) u
  exact (hilbertComplexOperator_pair T (i a) (i b)).trans (congrArg₂ hilbertComplexPair (ht a) (ht b))

end SmoothPoincare.MasterTwo
