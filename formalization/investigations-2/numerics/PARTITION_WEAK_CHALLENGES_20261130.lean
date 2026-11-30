import SmoothPoincare

/-! Independent E03-R checks for Edward B. Baker III, 30 November 2026, with
OpenAI Codex assistance. Input bcacf7aa and the E03 working modules. Requested
review configuration Astra/ultra. Serving model and effort unavailable. -/

noncomputable section
open DifferentialGeometry Filter MeasureTheory Set
open scoped Manifold ContDiff Topology RealInnerProductSpace
open SmoothPoincare.MasterTwo

namespace PartitionWeakReview

-- Both cutoffs take values in [0,1] on the entire line. At zero their
-- derivatives affect the localized jets with opposite signs.
private def cutoff (c : ℝ) (x : ℝ) : ℝ := (1 + c * Real.sin x) / 2

example (x : ℝ) : 0 ≤ cutoff 1 x ∧ 0 ≤ cutoff (-1) x ∧
    cutoff 1 x + cutoff (-1) x = 1 := by
  unfold cutoff
  constructor
  · linarith [Real.neg_one_le_sin x]
  constructor
  · linarith [Real.sin_le_one x]
  · ring

private theorem localized_derivative (c : ℝ) :
    deriv (fun x : ℝ => cutoff c x * (x + 2)) 0 = 1/2 + c := by
  have hc : HasDerivAt (cutoff c) (c / 2) 0 := by
    change HasDerivAt (fun x : ℝ => (1 + c * Real.sin x) / 2) (c / 2) 0
    convert (((Real.hasDerivAt_sin 0).const_mul c).const_add 1).div_const 2 using 1
    norm_num
  have hu := (hasDerivAt_id (0 : ℝ)).add_const 2
  calc
    _ = (c / 2) * (id 0 + 2) + cutoff c 0 * 1 := (hc.mul hu).deriv
    _ = 1 / 2 + c := by simp [cutoff]; ring

example :
    (deriv (fun x : ℝ => cutoff 1 x * (x + 2)) 0,
     deriv (fun x : ℝ => cutoff (-1) x * (x + 2)) 0) = (3/2,-1/2) := by
  rw [localized_derivative, localized_derivative]
  norm_num

-- Use a different chiral slot in the output and input, so the mixed
-- Gram entry is visible. The radius 2 distinguishes r³ from r⁴.
example (Q : PoleCartesianGram) (i j : Fin 3) :
    (markedProductAdjointField Q 2 5 (Pi.single j 1)).1 = 40 * cartesianVolumeRatio Q ∧
    (markedProductAdjointField Q 2 5 (Pi.single j 1)).2 i =
      8 * cartesianVolumeRatio Q * cartesianNegativeTargetGram Q i j := by
  constructor
  · change cartesianVolumeRatio Q * 2 ^ 3 * 5 = _
    ring
  · change cartesianVolumeRatio Q * 2 ^ 3 *
      (∑ k : Fin 3, cartesianNegativeTargetGram Q i k * (Pi.single j (1 : ℝ) : Fin 3 → ℝ) k) = _
    simp only [Pi.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq',
      Finset.mem_univ, ite_true]
    ring

example : endAdjointWeight (-1) = -2 ∧ endAdjointWeight (-2) = -1 := by
  norm_num [endAdjointWeight]

-- Taking the real axis is enough for descending closed range, but the
-- imaginary axis must also see the original kernel, including nonzero vectors.
example {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F] (T : E →L[ℝ] F)
    (a b : E) : hilbertComplexPair a b ∈ (hilbertComplexOperator T).ker ↔
      a ∈ T.ker ∧ b ∈ T.ker := by
  change hilbertComplexOperator T (hilbertComplexPair a b) = 0 ↔ _
  have hz : hilbertComplexPair (0 : F) 0 = 0 := by
    ext x
    simp [hilbertComplexPair_apply]
  rw [← hz, hilbertComplexOperator_pair, hilbertComplexPair_inj]
  rfl

-- A representative is produced for every y before testing whether it
-- annihilates the range. The functions remain the same for every test a.
section Marked
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} [SigmaCompactSpace (poleOpen p)]
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

example (δ : ℝ) (y : PoleGaugeL2Completion I d e δ) :
    ∃ f β, PoleGaugeWeakRepresentative d e δ y f β ∧
      (y ∈ (markedGaugeRealization d e δ).rangeᗮ ↔
        ∀ a : poleGaugeTests I (p := p),
          Integrable (physicalAdjointTestIntegrand d e a f β) (poleGaugeVolume I e g) ∧
          ∫ x, physicalAdjointTestIntegrand d e a f β x ∂poleGaugeVolume I e g = 0) := by
  obtain ⟨f, β, h⟩ := exists_poleGaugeWeakRepresentative d e δ y
  exact ⟨f, β, h, h.distribution_iff d e δ⟩

-- This uses only a chosen transpose test pair. A Green operator producing
-- such a pair for every negative two-form is a further theorem.
example (δ : ℝ) (z : PoleGaugeSobolevCompletion I e g δ) :
    let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
    ∃ A : (x : poleOpen p) → TangentSpace I x, RepresentsMarkedValue e δ z A ∧
      ∀ v b, IsMarkedTransposeTest d e v b →
        markedWeakDifferential d e δ z v =
          ∫ x, h.inner x (A x) (polePotentialSharp I h b.val x) ∂poleGaugeVolume I e g := by
  obtain ⟨A, hA⟩ := exists_representsMarkedValue g e δ z
  exact ⟨A, hA, fun v b hb => hA.transpose d e δ v b hb⟩

-- A genuine finite partition on the marked exterior gives identical
-- angular readouts on any two sufficiently distant links on the same ray.
example (A : MarkedCartesianAtlas C e g) :
    ∃ (t : ℝ) (P : FiniteChartPartition I ((A.param '' {x | t + 1 < ‖x‖})ᶜ))
      (Q : FiniteChartPartition (𝓡 3) (univ : Set MarkedCrossSection))
      (f : SmoothPartitionOfUnity (P.centers ⊕ Q.centers) I (poleOpen p) univ),
      ∀ (θ : MarkedCrossSection) (z z' : ℝ), t + 1 ≤ Real.exp z → t + 1 ≤ Real.exp z' →
        ∀ j : Q.centers, f (Sum.inr j) (A.param (Real.exp z • (θ : PoleModel))) =
          f (Sum.inr j) (A.param (Real.exp z' • (θ : PoleModel))) := by
  obtain ⟨t, ht, P, Q, f, _, _, h, _⟩ := A.exists_finiteSmoothCover (L := A.R) le_rfl
  refine ⟨t, P, Q, f, fun θ z z' hz hz' j => ?_⟩
  rw [h z θ (by linarith) j, h z' θ (by linarith) j,
    Real.smoothTransition.one_of_one_le (x := Real.exp z - t) (by linarith),
    Real.smoothTransition.one_of_one_le (x := Real.exp z' - t) (by linarith)]

-- On a two-cutoff overlap with both cutoffs equal to one half, the
-- localized target energy is precisely half the uncut physical energy.
example (χ : SmoothPartitionOfUnity (Fin 2) I (poleOpen p) univ)
    (δ : ℝ) (x : poleOpen p) (hχ : ∀ i, χ i x = 1 / 2) (u : poleGaugeTargetTests I d) :
    (physicalPartitionTarget d e χ δ).pairing.pairing x u u =
      (1 / 2 : ℝ) * (poleGaugeTargetPairing I d e δ).pairing x u u := by
  rw [OverlapTestPairing.pairing_apply]
  change (1-1)*_ + 1*((∑ i : Fin 2, (χ i x)^2) * _) = _
  rw [Fin.sum_univ_two, hχ, hχ]
  ring

-- Test an imaginary compact input. The imaginary output contains rD
-- through the target index shift, and the real output vanishes.
section ComplexPartition
variable {J E U V J' E' U' V' : Type*} [Fintype J] [Fintype J']
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup U] [NormedSpace ℝ U]
  [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup U'] [NormedSpace ℝ U']
  [NormedAddCommGroup V'] [InnerProductSpace ℝ V']
example (δ : ℝ) (L : PartitionSobolevData (poleGaugePotentialPairing I e g δ) J E U V)
    (N : PartitionSobolevData (poleGaugeTargetPairing I d e (δ+1)) J' E' U' V')
    (b : poleGaugeTests I (p := p)) :
    let μ := poleGaugeVolume I e g
    let i := integratedTestInclusion L.overlap.pairing μ
    let j := integratedTestInclusion N.overlap.pairing μ
    markedComplexPartitionOperator d e δ L N (hilbertComplexPair (i (0 : poleGaugeTests I (p := p))) (i b)) =
      hilbertComplexPair (j (0 : poleGaugeTargetTests I d)) (j (markedTargetShiftTest d e δ (δ+1) (poleGaugeDifferential I d e b))) := by
  simpa only [map_zero] using markedComplexPartitionOperator_test d e δ L N 0 b
end ComplexPartition

end Marked

-- Zero radial change along two rays does not force their primitive limits
-- to agree. An angular estimate (or a substitute) is essential.
example : ∃ F : ℝ → Bool → ℝ,
    (∀ r t θ, F r θ = F t θ) ∧
    ¬ ∃ c : ℝ, ∀ θ, Tendsto (fun r : ℝ => F r θ) atTop (𝓝 c) := by
  refine ⟨fun _ θ => if θ then 1 else 0, fun _ _ _ => rfl, ?_⟩
  rintro ⟨c, h⟩
  have h0 : (0 : ℝ) = c := tendsto_nhds_unique tendsto_const_nhds (h false)
  have h1 : (1 : ℝ) = c := tendsto_nhds_unique tendsto_const_nhds (h true)
  linarith

-- The compact four-dimensional radial mass includes s³ ds. The model
-- coefficient s⁻² has finite mass with the extra factor s and infinite
-- unweighted squared mass on the same punctured ball.
example :
    IntegrableOn (fun s : ℝ => s ^ (1 + 3 - 2 * 2 : ℝ)) (Ioo 0 1) ∧
    ¬ IntegrableOn (fun s : ℝ => s ^ (3 - 2 * 2 : ℝ)) (Ioo 0 1) := by
  rw [intervalIntegral.integrableOn_Ioo_rpow_iff zero_lt_one,
    intervalIntegral.integrableOn_Ioo_rpow_iff zero_lt_one]
  norm_num

end PartitionWeakReview
