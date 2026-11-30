import SmoothPoincare.MasterTwo.WeightedPartitionCover
import SmoothPoincare.MasterTwo.WeightedMarkedSourceNorm
import DifferentialGeometry.Geometry.Operator.OrthonormalTrace

/-! # Uniform scaled derivatives of the finite marked cutoffs

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Frozen input `5d8c849`; actual serving settings unavailable. The Cartesian
derivative acts on the original pullback through the marked inverse chart. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Analysis
  DifferentialGeometry.Geometry.Connection DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates Filter Manifold Metric Set
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {g : SmoothRiemannianMetric I M}

private theorem pullbackCutoff_contDiffOn (A : MarkedCartesianAtlas C e g)
    (f : C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯) :
    ContDiffOn ℝ ∞ (fun x => f (A.param x)) {x | A.R < ‖x‖} :=
  (f.contMDiff.comp_contMDiffOn (A.param.contMDiffOn.mono
    fun x hx => A.source_mem x hx)).contDiffOn

private theorem scaledDerivative_continuousOn {f : PoleModel → ℝ} {R : ℝ}
    (hf : ContDiffOn ℝ ∞ f {x | R < ‖x‖}) :
    ContinuousOn (fun x => ‖x‖ * ‖fderiv ℝ f x‖) {x | R < ‖x‖} :=
  continuous_norm.continuousOn.mul
    (hf.continuousOn_fderiv_of_isOpen (isOpen_lt continuous_const continuous_norm) (by simp)).norm

/-- Degree-zero homogeneity outside a radius makes the scaled derivative
uniformly bounded there. Its value is controlled on one fixed compact sphere. -/
theorem exists_scaledDerivative_bound_of_homogeneous {f : PoleModel → ℝ} {R : ℝ}
    (hR : 0 < R) (hf : ContDiffOn ℝ ∞ f {x | R < ‖x‖})
    (hscale : ∀ (x : PoleModel) (c : ℝ), R < ‖x‖ → 0 < c → R < ‖c • x‖ → f (c • x) = f x) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ x : PoleModel, R < ‖x‖ → ‖x‖ * ‖fderiv ℝ f x‖ ≤ K := by
  let S := R + 1
  have hRS : R < S := lt_add_one R
  have hS : 0 < S := hR.trans hRS
  have hsub : sphere (0 : PoleModel) S ⊆ {x | R < ‖x‖} := by
    intro x hx
    change R < ‖x‖
    rw [mem_sphere_zero_iff_norm.mp hx]
    exact hRS
  obtain ⟨K, hK⟩ := (isCompact_sphere (0 : PoleModel) S).bddAbove_image
    ((scaledDerivative_continuousOn hf).mono hsub)
  refine ⟨max 0 K, le_max_left .., ?_⟩
  intro x hx
  have hx₀ : 0 < ‖x‖ := hR.trans hx
  let c := S / ‖x‖
  have hcpos : 0 < c := div_pos hS hx₀
  have hnorm : ‖c • x‖ = S := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos hcpos]
    exact div_mul_cancel₀ _ hx₀.ne'
  have hxc : R < ‖c • x‖ := hnorm ▸ hRS
  let T : PoleModel →L[ℝ] PoleModel := c • ContinuousLinearMap.id ℝ PoleModel
  have he : f =ᶠ[𝓝 x] f ∘ T := by
    have hU : IsOpen {x : PoleModel | R < ‖x‖} := isOpen_lt continuous_const continuous_norm
    have hxT : x ∈ T ⁻¹' {y : PoleModel | R < ‖y‖} := hxc
    filter_upwards [hU.mem_nhds hx, (hU.preimage T.continuous).mem_nhds hxT] with y hy hy'
    exact (hscale y c hy hcpos hy').symm
  have hdiff := (hf.contDiffAt ((isOpen_lt continuous_const continuous_norm).mem_nhds hxc)).differentiableAt
    (by simp : (∞ : ℕ∞ω) ≠ 0)
  have hd : fderiv ℝ f x = (fderiv ℝ f (c • x)).comp T := by
    rw [he.fderiv_eq, fderiv_comp x (show DifferentiableAt ℝ f (T x) from hdiff) T.differentiableAt,
      T.fderiv]
    rfl
  have hTnorm : ‖T‖ ≤ c := by
    rw [show T = c • ContinuousLinearMap.id ℝ PoleModel from rfl, norm_smul, Real.norm_eq_abs,
      abs_of_pos hcpos]
    exact mul_le_of_le_one_right hcpos.le ContinuousLinearMap.norm_id_le
  have hbound := hK (mem_image_of_mem (fun y => ‖y‖ * ‖fderiv ℝ f y‖)
    (mem_sphere_zero_iff_norm.mpr hnorm))
  calc
    ‖x‖ * ‖fderiv ℝ f x‖ = ‖x‖ * ‖(fderiv ℝ f (c • x)).comp T‖ := by rw [hd]
    _ ≤ ‖x‖ * (‖fderiv ℝ f (c • x)‖ * ‖T‖) :=
      mul_le_mul_of_nonneg_left (ContinuousLinearMap.opNorm_comp_le ..) hx₀.le
    _ ≤ ‖x‖ * (‖fderiv ℝ f (c • x)‖ * c) := by gcongr
    _ = (c * ‖x‖) * ‖fderiv ℝ f (c • x)‖ := by ring
    _ = ‖c • x‖ * ‖fderiv ℝ f (c • x)‖ := by
      rw [hnorm, show c * ‖x‖ = S from div_mul_cancel₀ _ hx₀.ne']
    _ ≤ K := hbound
    _ ≤ max 0 K := le_max_right ..

private theorem exists_scaledDerivative_bound_on_tail {f : PoleModel → ℝ} {a b : ℝ}
    (hf : ContDiffOn ℝ ∞ f {x | a < ‖x‖})
    {B : ℝ} (hB : 0 ≤ B) (htail : ∀ x, b < ‖x‖ → ‖x‖ * ‖fderiv ℝ f x‖ ≤ B)
    {L : ℝ} (hL : a < L) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ x, L < ‖x‖ → ‖x‖ * ‖fderiv ℝ f x‖ ≤ K := by
  let Q := {x : PoleModel | L ≤ ‖x‖} ∩ closedBall 0 b
  have hQ : IsCompact Q := (isCompact_closedBall (0 : PoleModel) b).of_isClosed_subset
    ((isClosed_le continuous_const continuous_norm).inter isClosed_closedBall) inter_subset_right
  have hsub : Q ⊆ {x | a < ‖x‖} := fun _ hx => hL.trans_le hx.1
  obtain ⟨K, hK⟩ := hQ.bddAbove_image ((scaledDerivative_continuousOn hf).mono hsub)
  refine ⟨max B K, hB.trans (le_max_left ..), fun x hx => ?_⟩
  by_cases ht : b < ‖x‖
  · exact (htail x ht).trans (le_max_left ..)
  · have hmem : x ∈ Q := ⟨hx.le, by simpa [mem_closedBall, dist_zero_right] using le_of_not_gt ht⟩
    exact (hK (mem_image_of_mem _ hmem)).trans (le_max_right ..)

private theorem compactCutoff_eventually_zero (A : MarkedCartesianAtlas C e g)
    (χ : C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯) (hχ : HasCompactSupport χ) :
    ∃ S > A.R, ∀ x, S < ‖x‖ → χ (A.param x) = 0 := by
  obtain ⟨S, hS⟩ := hχ.bddAbove_image e.smooth.continuous.continuousOn
  refine ⟨max A.R S + 1, (le_max_left ..).trans_lt (lt_add_one _), ?_⟩
  intro x hx
  by_contra hn
  have h₁ : ‖x‖ ≤ S := by
    rw [← A.radius_eq x ((le_max_left ..).trans_lt ((lt_add_one _).trans hx))]
    exact hS (mem_image_of_mem _ (subset_tsupport χ hn))
  exact (not_lt_of_ge h₁) ((le_max_right ..).trans_lt ((lt_add_one _).trans hx))

section FiniteCover

variable [I.Boundaryless] (A : MarkedCartesianAtlas C e g)
  {J : Type*} [Fintype J]
  (Q : FiniteChartPartition (𝓡 3) (univ : Set MarkedCrossSection))
  (χ : SmoothPartitionOfUnity (J ⊕ Q.centers) I (poleOpen p) univ)
  {L t : ℝ}

omit [I.Boundaryless] [Fintype J] in
private theorem angularCutoff_homogeneous
    (hL : A.R < L) (ht : L < t)
    (hz : ∀ (z : ℝ) (θ : MarkedCrossSection), L < Real.exp z → ∀ i : Q.centers,
      χ (Sum.inr i) (A.param (Real.exp z • (θ : PoleModel))) =
        Real.smoothTransition (Real.exp z - t) * Q.partition i θ)
    (i : Q.centers) (x : PoleModel) (c : ℝ) (hx : t+1 < ‖x‖) (hcpos : 0 < c) (hy : t+1 < ‖c • x‖) :
    χ (Sum.inr i) (A.param (c • x)) = χ (Sum.inr i) (A.param x) := by
  have hxt : L < ‖x‖ := ht.trans ((lt_add_one t).trans hx)
  have hyt : L < ‖c • x‖ := ht.trans ((lt_add_one t).trans hy)
  have hx₀ : 0 < ‖x‖ := A.positive.trans (hL.trans hxt)
  have hn (y : PoleModel) (hy : 0 < ‖y‖) : ‖‖y‖⁻¹ • y‖ = 1 := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hy), inv_mul_cancel₀ hy.ne']
  let θ : MarkedCrossSection := ⟨‖x‖⁻¹ • x, mem_sphere_zero_iff_norm.mpr (hn x hx₀)⟩
  have hrep (c : ℝ) : c • (θ : PoleModel) = (c * ‖x‖⁻¹) • x := by
    change c • (‖x‖⁻¹ • x) = _
    rw [smul_smul]
  have hnorm : ‖c • x‖ = c * ‖x‖ := by rw [norm_smul, Real.norm_eq_abs, abs_of_pos hcpos]
  have hx' : Real.exp (Real.log ‖x‖) • (θ : PoleModel) = x := by
    rw [Real.exp_log hx₀, hrep, mul_inv_cancel₀ hx₀.ne', one_smul]
  have hy₀ : 0 < ‖c • x‖ := A.positive.trans (hL.trans hyt)
  have hy' : Real.exp (Real.log ‖c • x‖) • (θ : PoleModel) = c • x := by
    rw [Real.exp_log hy₀, hrep, hnorm, mul_assoc, mul_inv_cancel₀ hx₀.ne', mul_one]
  have hxx := hz (Real.log ‖x‖) θ (by simpa only [Real.exp_log hx₀] using hxt) i
  have hyy := hz (Real.log ‖c • x‖) θ (by simpa only [Real.exp_log hy₀] using hyt) i
  rw [hx', Real.exp_log hx₀, Real.smoothTransition.one_of_one_le (by linarith), one_mul] at hxx
  rw [hy', Real.exp_log hy₀, Real.smoothTransition.one_of_one_le (by linarith), one_mul] at hyy
  exact hyy.trans hxx.symm

omit [I.Boundaryless] in
/-- Every member of the same finite core/cylinder partition has one uniform
bound on the whole selected marked exterior, including the transition. -/
theorem MarkedCartesianAtlas.exists_markedPartitionScaledCutoffBound
    (hL : A.R < L) (ht : L < t)
    (hc : ∀ i : J, HasCompactSupport (χ (Sum.inl i)))
    (hz : ∀ (z : ℝ) (θ : MarkedCrossSection), L < Real.exp z → ∀ i : Q.centers,
      χ (Sum.inr i) (A.param (Real.exp z • (θ : PoleModel))) =
        Real.smoothTransition (Real.exp z - t) * Q.partition i θ) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ i x, L < ‖x‖ →
      ‖x‖ * ‖fderiv ℝ (fun y => χ i (A.param y)) x‖ ≤ K := by
  classical
  have hbound (i : J ⊕ Q.centers) : ∃ B : ℝ, 0 ≤ B ∧ ∀ x, L < ‖x‖ →
      ‖x‖ * ‖fderiv ℝ (fun y => χ i (A.param y)) x‖ ≤ B := by
    cases i with
    | inl j =>
      obtain ⟨S, _, hcut⟩ := compactCutoff_eventually_zero A (χ (Sum.inl j)) (hc j)
      refine exists_scaledDerivative_bound_on_tail (b := S)
        (pullbackCutoff_contDiffOn A (χ (Sum.inl j))) (B := 0) le_rfl ?_ hL
      intro x hx
      have he : (fun y => χ (Sum.inl j) (A.param y)) =ᶠ[𝓝 x] (fun _ => (0 : ℝ)) := by
        filter_upwards [(isOpen_lt continuous_const continuous_norm).mem_nhds hx] with y hy
        exact hcut y hy
      rw [he.fderiv_eq, fderiv_const_apply, norm_zero, mul_zero]
    | inr j =>
      have ht' : A.R < t+1 := hL.trans (ht.trans (lt_add_one _))
      obtain ⟨B, hB, hB'⟩ :=
        exists_scaledDerivative_bound_of_homogeneous (A.positive.trans ht')
          ((pullbackCutoff_contDiffOn A (χ (Sum.inr j))).mono (fun _ hx => ht'.trans hx))
          (angularCutoff_homogeneous A Q χ hL ht hz j)
      exact exists_scaledDerivative_bound_on_tail (pullbackCutoff_contDiffOn A (χ (Sum.inr j)))
        hB hB' hL
  choose B hB hBound using hbound
  refine ⟨∑ i, B i, Finset.sum_nonneg (fun i _ => hB i), fun i x hx => ?_⟩
  exact (hBound i x hx).trans (Finset.single_le_sum (fun j _ => hB j) (Finset.mem_univ i))

local notation "hmetric" => poleEndMetric I g p e.logFactor e.smooth_logFactor

private theorem physicalCutoffEnergy_continuous
    (e : MarkedEndRadius I C) (g : SmoothRiemannianMetric I M)
    (f : C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯) :
    let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
    Continuous (fun q => h.inner q (e.radius q • gradFun h f q)
      (e.radius q • gradFun h f q)) := by
  dsimp only
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let v : Cₛ^∞⟮I; PoleModel, (TangentSpace I : poleOpen p → Type)⟯ :=
    ⟨fun q => e.radius q • gradFun h f q,
      e.smooth.smul_section (gradFun_contMDiff_total_section h f.contMDiff)⟩
  exact TangentBundle.continuous_g_inner_of_smooth_sections h v v

variable [T2Space (TangentBundle I M)]

/-- A single bound on the scaled physical differential of every cutoff of
the original finite marked partition, measured in any orthonormal fibre
coordinates supplied by the physical metric's normal basis. -/
theorem MarkedCartesianAtlas.exists_markedPartitionPhysicalCutoffBound
    (hL : A.R ≤ L) (ht : L < t)
    (hc : ∀ i : J, HasCompactSupport (χ (Sum.inl i)))
    (hz : ∀ (z : ℝ) (θ : MarkedCrossSection), L < Real.exp z → ∀ i : Q.centers,
      χ (Sum.inr i) (A.param (Real.exp z • (θ : PoleModel))) =
        Real.smoothTransition (Real.exp z - t) * Q.partition i θ)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ i q,
      (∑ j, (e.radius q * mvfderiv I (χ i) q (normalBasis hmetric q j)) ^ 2) ≤ K := by
  classical
  let L' := (L+t)/2
  have hL' : L < L' := by dsimp [L']; linarith
  have ht' : L' < t := by dsimp [L']; linarith
  obtain ⟨B, hB, hcut⟩ := A.exists_markedPartitionScaledCutoffBound Q χ (hL.trans_lt hL') ht' hc
    (fun z θ hz' => hz z θ (hL'.trans hz'))
  obtain ⟨R, hR⟩ := eventually_atTop.mp (eventually_comap.mp (markedFibreEnergy_bounds g C F hn ho))
  let S := max L' R
  have hSA : A.R ≤ S := (hL.trans hL'.le).trans (le_max_left ..)
  let W := A.param '' {x | S < ‖x‖}
  have hW : IsCompact Wᶜ := A.compact_core S hSA
  let E (i : J ⊕ Q.centers) (q : poleOpen p) : ℝ :=
    (hmetric).inner q (e.radius q • gradFun hmetric (χ i) q) (e.radius q • gradFun hmetric (χ i) q)
  have henergy (i : J ⊕ Q.centers) (q : poleOpen p) :
      E i q = ∑ j, (e.radius q * mvfderiv I (χ i) q (normalBasis hmetric q j)) ^ 2 := by
    dsimp only [E]
    rw [inner_self_eq_sum_sq_of_orthonormalBasis hmetric q (normalBasis hmetric q)
      (normalBasis_inner hmetric q)]
    apply Finset.sum_congr rfl
    intro j _
    have hj : (hmetric).inner q (gradFun hmetric (χ i) q) (normalBasis hmetric q j) =
        mvfderiv I (χ i) q (normalBasis hmetric q j) := inner_gradFun hmetric (χ i) q _
    rw [map_smul, smul_apply, hj, smul_eq_mul]
  have hK (i : J ⊕ Q.centers) := hW.bddAbove_image (physicalCutoffEnergy_continuous e g (χ i)).continuousOn
  choose K hcore using hK
  let D := ∑ i, max 0 (K i)
  refine ⟨max (8 * B^2) D, (show 0 ≤ 8 * B^2 by positivity).trans (le_max_left ..), fun i q => ?_⟩
  rw [← henergy i q]
  by_cases hq : q ∈ W
  · obtain ⟨x, hx, rfl⟩ := hq
    have hxS : S < ‖x‖ := hx
    have hxA : A.R < ‖x‖ := hSA.trans_lt hxS
    let b := parametricCartesianBasis A.param (A.source_mem x hxA)
    let a : Fin 4 → ℝ := fun j => ‖x‖ *
      fderiv ℝ (fun y => χ i (A.param y)) x (EuclideanSpace.single j 1)
    have hslot (j : Fin 4) :
        (hmetric).inner (A.param x) (e.radius (A.param x) • gradFun hmetric (χ i) (A.param x)) (b j) = a j := by
      have hd := mfderiv_comp x
        ((χ i).contMDiff.mdifferentiable (by simp) (A.param x))
        (A.param.mdifferentiableAt (by simp) (A.source_mem x hxA))
      rw [mfderiv_eq_fderiv] at hd
      have hj := DFunLike.congr_fun hd (EuclideanSpace.single j (1 : ℝ))
      simp only [b, parametricCartesianBasis_apply, map_smul, smul_apply, inner_gradFun,
        A.radius_eq x hxA, a]
      exact congrArg (‖x‖ * ·) hj.symm
    have hQ (j k : Fin 4) :
        invertedCartesianGram g C x j k = (hmetric).inner (A.param x) (b j) (b k) := by
      simp only [b, parametricCartesianBasis_apply]
      exact (A.gram x hxA j k).symm
    have heq : E i (A.param x) = cartesianContraction
        (cartesianCometric (invertedCartesianGram g C x)) a := by
      dsimp only [E]
      rw [physicalFrameContraction hmetric (A.param x) b _ hQ]
      simp only [hslot, cartesianContraction]
    have ha (j : Fin 4) : |a j| ≤ B := by
      have hunit : ‖(EuclideanSpace.single j (1 : ℝ) : PoleModel)‖ = 1 := by simp
      dsimp only [a]
      rw [abs_mul, abs_of_nonneg (norm_nonneg x)]
      calc
        _ ≤ ‖x‖ * (‖fderiv ℝ (fun y => χ i (A.param y)) x‖ *
            ‖(EuclideanSpace.single j (1 : ℝ) : PoleModel)‖) :=
          mul_le_mul_of_nonneg_left ((fderiv ℝ (fun y => χ i (A.param y)) x).le_opNorm _)
            (norm_nonneg x)
        _ ≤ _ := by rw [hunit, mul_one]; exact hcut i x ((le_max_left ..).trans_lt hxS)
    have hsum : cartesianEnergy a ≤ 4 * B^2 := by
      change (∑ j, (a j)^2) ≤ _
      calc
        _ ≤ ∑ _ : Fin 4, B^2 := Finset.sum_le_sum fun j _ => by
          rw [← sq_abs (a j)]
          exact pow_le_pow_left₀ (abs_nonneg _) (ha j) 2
        _ = _ := by simp
    have hb := (hR ‖x‖ ((le_max_right ..).trans hxS.le) x rfl a
      (fun _ : Fin 4 × Fin 4 => 0)).2
    have hb' : cartesianContraction (cartesianCometric (invertedCartesianGram g C x)) a
        ≤ 2 * cartesianEnergy a := by
      simpa [cartesianContraction, cartesianEnergy] using hb
    rw [heq]
    exact (hb'.trans (by linarith)).trans (le_max_left ..)
  · calc
      E i q ≤ K i := hcore i (mem_image_of_mem (E i) hq)
      _ ≤ max 0 (K i) := le_max_right ..
      _ ≤ D := Finset.single_le_sum (fun j _ => le_max_left ..) (Finset.mem_univ i)
      _ ≤ max (8 * B^2) D := le_max_right ..

end FiniteCover

end SmoothPoincare.MasterTwo
