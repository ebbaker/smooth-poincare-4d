import SmoothPoincare.MasterTwo.WeightedPaperSobolev

/-! # The order-zero ordinary coordinate energy of global target tests
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Reviewed input 2369602. One smooth readout per core support works before any
weight is selected. The end term is the signed product frame of the atlas. -/
noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Set Filter
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [SigmaCompactSpace (poleOpen p)] {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C} {d : RiemannianHodgeContract I g ν p s}
  {A : MarkedCartesianAtlas C e g}
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "X" => poleOpen p
local notation "μ" => poleGaugeVolume I e g
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
namespace MarkedFiniteAtlasNorms
variable (N : MarkedFiniteAtlasNorms d A)

/-- Ordinary local component squares, with the core chart Jacobian divided
out against physical volume and the signed exterior frame on the link. -/
def ordinaryTargetDensity (b : N.core.centers → Fin 3 → DifferentialForm I X 2)
    (η : ℝ) (q : X) (u : poleGaugeTargetTests I d) : ℝ :=
  (∑ i : N.core.centers, (N.cutoff (.inl i) q)^2 / chartDensity hₑ (i : X) q *
    ((u.val.1 q)^2 + cartesianEnergy (markedCoreProjectedRead d e (b i) u.val.2 q))) +
  ∑ i : N.link.centers, (N.cutoff (.inr i) q)^2 * markedPartitionTargetEndPairing d A η (A.param.symm q) u u

omit [I.Boundaryless] [SigmaCompactSpace X] in
private theorem target_core_diag (η : ℝ) (c q : X) (hq : q ∈ (chartAt H c).source)
    (u : poleGaugeTargetTests I d) :
    chartDensity hₑ c q * markedCorePartitionTargetPairing e d η c q u u =
      (u.val.1 q)^2 + ((d.scale q.val).conformal (e.logFactor q)).formMetric (u.val.2 q) (u.val.2 q) := by
  rw [markedCorePartitionTargetPairing_apply e d η c q hq]
  unfold markedCoreTargetRead
  rw [((d.scale q.val).conformal (e.logFactor q)).exists_negativeOrthonormalCoordinates.choose_spec]
  simp only [sq]

/-- A single family of smooth component readouts and one norm constant
work on every global target test and at every real target label. -/
theorem ordinaryTargetDensity_compare :
    ∃ (b : N.core.centers → Fin 3 → DifferentialForm I X 2),
      (∀ i, ∃ U : Set X, IsOpen U ∧ tsupport (N.cutoff (.inl i)) ⊆ U ∧
        ∀ (a : DifferentialForm I X 2) j, ContMDiffOn I 𝓘(ℝ) ∞
          (fun q => markedCoreProjectedRead d e (b i) a q j) U) ∧
      ∃ K ≥ (1:ℝ), ∀ η q (u : poleGaugeTargetTests I d),
        let P := (N.target η).pairing.pairing q u u
        let Q := N.ordinaryTargetDensity b η q u
        P ≤ K * Q ∧ Q ≤ K * P := by
  classical
  choose U ho hs b hb m B hm hB hc using N.coreTargetCoordinates (d := d)
  let k := fun i => max 1 (max (m i)⁻¹ (B i))
  let K := 1 + ∑ i, k i
  have hk i : 1 ≤ k i := le_max_left ..
  have hnon i : 0 ≤ k i := zero_le_one.trans (hk i)
  have hK : 1 ≤ K := le_add_of_nonneg_right (Finset.sum_nonneg fun i _ => hnon i)
  have hle i : k i ≤ K := by
    exact (Finset.single_le_sum (fun j _ => hnon j) (Finset.mem_univ i)).trans (by dsimp [K]; linarith)
  refine ⟨b,fun i => ⟨U i,ho i,hs i,hb i⟩,K,hK,?_⟩
  intro η q u
  let core i := (N.cutoff (.inl i) q)^2 * markedCorePartitionTargetPairing e d η i q u u
  let coord i := (N.cutoff (.inl i) q)^2 / chartDensity hₑ (i:X) q *
    ((u.val.1 q)^2 + cartesianEnergy (markedCoreProjectedRead d e (b i) u.val.2 q))
  have hcomp (i) : core i ≤ K * coord i ∧ coord i ≤ K * core i := by
    by_cases hx : q ∈ tsupport (N.cutoff (.inl i))
    · let J := chartDensity hₑ (i:X) q
      let P := markedCorePartitionTargetPairing e d η i q u u
      let Q := (u.val.1 q)^2 + cartesianEnergy (markedCoreProjectedRead d e (b i) u.val.2 q)
      have hj : 0 < J := chartDensity_pos hₑ _ ((N.coreSupport i).2 hx)
      have hq : 0 ≤ Q := add_nonneg (sq_nonneg _) (Finset.sum_nonneg fun _ _ => sq_nonneg _)
      have he := target_core_diag (d:=d) (e:=e) η i q ((N.coreSupport i).2 hx) u
      have hh := hc i q hx u
      change m i * Q ≤ _ ∧ _ ≤ B i * Q at hh
      rw [← he] at hh
      have hLo : (m i)⁻¹ ≤ K := (le_max_left ..).trans ((le_max_right ..).trans (hle i))
      have hHi : B i ≤ K := (le_max_right ..).trans ((le_max_right ..).trans (hle i))
      have hP : 0 ≤ J * P := (mul_nonneg (hm i).le hq).trans hh.1
      have low : J * P ≤ K * Q := hh.2.trans (mul_le_mul_of_nonneg_right hHi hq)
      have high : Q ≤ K * (J*P) := by
        calc
          Q = (m i)⁻¹ * (m i * Q) := (inv_mul_cancel_left₀ (hm i).ne' Q).symm
          _ ≤ (m i)⁻¹ * (J*P) := mul_le_mul_of_nonneg_left hh.1 (inv_nonneg.mpr (hm i).le)
          _ ≤ _ := mul_le_mul_of_nonneg_right hLo hP
      let t := (N.cutoff (.inl i) q)^2 / J
      have ht : 0 ≤ t := div_nonneg (sq_nonneg _) hj.le
      have eqP : core i = t*(J*P) := by
        dsimp only [core,t,P,J]
        field_simp [show chartDensity hₑ (i:X) q ≠ 0 from hj.ne']
      change core i ≤ K * (t*Q) ∧ t*Q ≤ K * core i
      rw [eqP,mul_left_comm K t,mul_left_comm K t]
      exact ⟨mul_le_mul_of_nonneg_left low ht,mul_le_mul_of_nonneg_left high ht⟩
    · have hz : N.cutoff (.inl i) q = 0 := image_eq_zero_of_notMem_tsupport hx
      simp [core,coord,hz]
  let E := ∑ i : N.link.centers, (N.cutoff (.inr i) q)^2 *
    markedPartitionTargetEndPairing d A η (A.param.symm q) u u
  have hn : 0 ≤ E := by
    apply Finset.sum_nonneg
    intro i _
    rw [markedPartitionTargetEndPairing_apply]
    unfold cartesianVolumeRatio
    simp only [←sq]
    positivity
  have he : E ≤ K * E := le_mul_of_one_le_left hn hK
  dsimp only
  rw [N.target_spec,ordinaryTargetDensity]
  change (∑ i, core i) + E ≤ K*((∑ i, coord i)+E) ∧ (∑ i, coord i)+E ≤ K*((∑ i,core i)+E)
  simp only [mul_add,Finset.mul_sum]
  exact ⟨add_le_add (Finset.sum_le_sum fun i _ => (hcomp i).1) he,
    add_le_add (Finset.sum_le_sum fun i _ => (hcomp i).2) he⟩

/-- The same smooth frame and comparison constant control the integrated
ordinary target energy for every weight and every original global test. -/
theorem ordinaryTargetLIntegral_compare :
    ∃ (b : N.core.centers → Fin 3 → DifferentialForm I X 2),
      (∀ i, ∃ U : Set X, IsOpen U ∧ tsupport (N.cutoff (.inl i)) ⊆ U ∧
        ∀ (a : DifferentialForm I X 2) j, ContMDiffOn I 𝓘(ℝ) ∞
          (fun q => markedCoreProjectedRead d e (b i) a q j) U) ∧
      ∃ K ≥ (1:ℝ), ∀ η (u : poleGaugeTargetTests I d),
        let P := ∫⁻ q, ENNReal.ofReal ((N.target η).pairing.pairing q u u) ∂μ
        let Q := ∫⁻ q, ENNReal.ofReal (N.ordinaryTargetDensity b η q u) ∂μ
        P ≤ ENNReal.ofReal K * Q ∧ Q ≤ ENNReal.ofReal K * P ∧ Q < ⊤ := by
  obtain ⟨b,hb,K,hK,h⟩ := N.ordinaryTargetDensity_compare
  refine ⟨b,hb,K,hK,?_⟩
  intro η u
  let T := (N.target η).pairing
  let P := ∫⁻ q, ENNReal.ofReal (T.pairing q u u) ∂μ
  let Q := ∫⁻ q, ENNReal.ofReal (N.ordinaryTargetDensity b η q u) ∂μ
  have hi : Integrable (fun q => T.pairing q u u) μ :=
    (T.continuous u u).integrable_of_hasCompactSupport (T.compact u u)
  have hfinite : P < ⊤ := by
    dsimp only [P]
    rw [← ofReal_integral_eq_lintegral_ofReal hi (Eventually.of_forall fun q => T.nonneg q u)]
    exact ENNReal.ofReal_lt_top
  have heq : P ≤ ENNReal.ofReal K * Q ∧ Q ≤ ENNReal.ofReal K * P := by
    dsimp only [P,Q,T]
    constructor <;> rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top] <;> apply lintegral_mono <;>
      intro q <;> dsimp only <;> rw [← ENNReal.ofReal_mul (zero_le_one.trans hK)]
    · exact ENNReal.ofReal_le_ofReal (h η q u).1
    · exact ENNReal.ofReal_le_ofReal (h η q u).2
  exact ⟨heq.1,heq.2,heq.2.trans_lt (ENNReal.mul_lt_top ENNReal.ofReal_lt_top hfinite)⟩

end MarkedFiniteAtlasNorms
end SmoothPoincare.MasterTwo
