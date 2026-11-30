import SmoothPoincare.MasterTwo.WeightedPartitionSobolev
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.Instances.Sphere

/-! # Finite smooth core and cylindrical partitions on the marked puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input checkout `bcacf7aa9e3b53827c6f4cd542049ed4cb6f4113` and the checked
E03-P module. Actual serving settings unavailable. -/

noncomputable section
open Filter Metric Set TopologicalSpace
open scoped BigOperators Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

section FiniteCore

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  (I : ModelWithCorners ℝ E H)

structure FiniteChartPartition (K : Set M) where
  centers : Finset M
  partition : SmoothPartitionOfUnity centers I M K
  subordinate : partition.IsSubordinate (fun i => (chartAt H (i : M)).source)

variable {I} [FiniteDimensional ℝ E] [IsManifold I ∞ M] [T2Space M] [SigmaCompactSpace M]

/-- Select the finite chart cover first and put a smooth partition on this
finite type. The chart supports remain subordinate on the whole manifold. -/
theorem exists_finiteChartPartition {K : Set M} (hK : IsCompact K) :
    Nonempty (FiniteChartPartition I K) := by
  let U : M → Set M := fun x => (chartAt H x).source
  have hU (x : M) : IsOpen (U x) := (chartAt H x).open_source
  obtain ⟨d, hd⟩ := hK.elim_finite_subcover U hU (fun x _ =>
    mem_iUnion.mpr ⟨x, mem_chart_source H x⟩)
  obtain ⟨f, hf⟩ := SmoothPartitionOfUnity.exists_isSubordinate I hK.isClosed
    (fun i : d => U i) (fun i => hU i) (fun x hx => by
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hd hx)
      exact mem_iUnion.mpr ⟨⟨i, hi⟩, hxi⟩)
  exact ⟨⟨d, f, hf⟩⟩

variable [I.Boundaryless]

omit [FiniteDimensional ℝ E] [T2Space M] [SigmaCompactSpace M] in
/-- A smooth real cutoff has a bounded coordinate derivative on any compact
subset of an original chart domain. -/
theorem exists_chartCutoff_fderiv_bound (f : C^∞⟮I, M; 𝓘(ℝ), ℝ⟯) (q : M) {K : Set M}
    (hK : IsCompact K) (hs : K ⊆ (extChartAt I q).source) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ x ∈ extChartAt I q '' K,
      ‖fderiv ℝ (fun y => f ((extChartAt I q).symm y)) x‖ ≤ B := by
  let U := extChartAt I q
  have hU : IsOpen U.target := isOpen_extChartAt_target q
  have hmap : MapsTo U K U.target := fun x hx => U.map_source (hs hx)
  have hdiff : ContDiffOn ℝ ∞ (fun y => f (U.symm y)) U.target :=
    (f.contMDiff.comp_contMDiffOn (contMDiffOn_extChartAt_symm q)).contDiffOn
  have hcont := (hdiff.continuousOn_fderiv_of_isOpen hU (by simp)).norm
  have hImage : IsCompact (U '' K) := hK.image_of_continuousOn (continuousOn_extChartAt q |>.mono hs)
  obtain ⟨B, hB⟩ := hImage.bddAbove_image (hcont.mono (image_subset_iff.mpr hmap))
  exact ⟨max 0 B, le_max_left .., fun x hx => (hB (mem_image_of_mem _ hx)).trans (le_max_right ..)⟩

end FiniteCore

abbrev MarkedCrossSection := sphere (0 : PoleModel) 1

/-- The angular cover is finite on the actual unit three-sphere of the marked
Euclidean model. -/
theorem exists_finiteSphereChartPartition :
    Nonempty (FiniteChartPartition (𝓡 3) (univ : Set MarkedCrossSection)) :=
  exists_finiteChartPartition isCompact_univ

/-- Each angular partition function has bounded coordinate derivative
on its entire compact chart support. -/
theorem FiniteChartPartition.sphere_supportDerivative_bound
    (Q : FiniteChartPartition (𝓡 3) (univ : Set MarkedCrossSection)) (i : Q.centers) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ y ∈ extChartAt (𝓡 3) (i : MarkedCrossSection) ''
        tsupport (Q.partition i),
      ‖fderiv ℝ (fun y => Q.partition i ((extChartAt (𝓡 3) (i : MarkedCrossSection)).symm y)) y‖ ≤ B :=
  exists_chartCutoff_fderiv_bound (Q.partition i) (i : MarkedCrossSection)
    isClosed_closure.isCompact (by simpa only [extChartAt_source] using Q.subordinate i)

/-- The first logarithmic derivative of a smooth radius transition is
bounded on the whole real line. It vanishes below and above a compact
interval. -/
theorem exists_radialTransition_logDerivative_bound {t : ℝ} (ht : 0 < t) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ z : ℝ, ‖fderiv ℝ (fun w => Real.smoothTransition (Real.exp w - t)) z‖ ≤ B := by
  let u : ℝ → ℝ := fun z => Real.smoothTransition (Real.exp z - t)
  let K := Icc (Real.log t) (Real.log (t + 1))
  have hd : ContDiff ℝ ∞ u := Real.smoothTransition.contDiff.comp (Real.contDiff_exp.sub contDiff_const)
  have hc := (hd.continuous_fderiv (by simp)).norm
  obtain ⟨B, hB⟩ := (isCompact_Icc (a := Real.log t) (b := Real.log (t + 1))).bddAbove_image hc.continuousOn
  refine ⟨max 0 B, le_max_left .., fun z => ?_⟩
  change ‖fderiv ℝ u z‖ ≤ max 0 B
  by_cases hz : z ∈ K
  · exact (hB (mem_image_of_mem _ hz)).trans (le_max_right ..)
  have hzero : fderiv ℝ u z = 0 := by
    by_cases hlo : z < Real.log t
    · have he : u =ᶠ[nhds z] (fun _ => 0) := by
        filter_upwards [Iio_mem_nhds hlo] with w hw
        exact Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr (by
          simpa [Real.exp_log ht] using Real.exp_le_exp.mpr (le_of_lt hw)))
      rw [he.fderiv_eq, fderiv_const_apply]
    · have hhi : Real.log (t + 1) < z :=
        lt_of_not_ge (fun hh => hz ⟨le_of_not_gt hlo, hh⟩)
      have he : u =ᶠ[nhds z] (fun _ => 1) := by
        filter_upwards [Ioi_mem_nhds hhi] with w hw
        have he := Real.exp_le_exp.mpr (le_of_lt hw)
        rw [Real.exp_log (by positivity : 0 < t + 1)] at he
        exact Real.smoothTransition.one_of_one_le (by linarith)
      rw [he.fderiv_eq, fderiv_const_apply]
  simp [hzero]

/-- The radial and angular derivative bounds give a bound in every product
direction for a localized cutoff. The factors themselves are bounded by one. -/
theorem productCutoff_fderiv_le {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {u : ℝ → ℝ} {v : E → ℝ} {z : ℝ} {y : E} {Bz By : ℝ}
    (hu : DifferentiableAt ℝ u z) (hv : DifferentiableAt ℝ v y)
    (hu₁ : |u z| ≤ 1) (hv₁ : |v y| ≤ 1)
    (hBz : ‖fderiv ℝ u z‖ ≤ Bz) (hBy : ‖fderiv ℝ v y‖ ≤ By) (w : ℝ × E) :
    ‖fderiv ℝ (fun p : ℝ × E => u p.1 * v p.2) (z,y) w‖ ≤ Bz * ‖w.1‖ + By * ‖w.2‖ := by
  have h₁ := hu.hasFDerivAt.comp (z, y) (hasFDerivAt_fst (𝕜 := ℝ) (p := (z, y)))
  have h₂ := hv.hasFDerivAt.comp (z, y) (hasFDerivAt_snd (𝕜 := ℝ) (p := (z, y)))
  change ‖fderiv ℝ (fun p => (u ∘ Prod.fst) p * (v ∘ Prod.snd) p) (z, y) w‖ ≤ _
  rw [localizedCoefficient_fderiv h₁.differentiableAt h₂.differentiableAt, h₁.fderiv, h₂.fderiv]
  change ‖u z * fderiv ℝ v y w.2 + fderiv ℝ u z w.1 * v y‖ ≤ _
  calc
    _ ≤ ‖u z * fderiv ℝ v y w.2‖ + ‖fderiv ℝ u z w.1 * v y‖ := norm_add_le _ _
    _ = ‖u z‖ * ‖fderiv ℝ v y w.2‖ + ‖fderiv ℝ u z w.1‖ * ‖v y‖ := by rw [norm_mul, norm_mul]
    _ ≤ 1 * (By * ‖w.2‖) + (Bz * ‖w.1‖) * 1 := by
      refine add_le_add
        (mul_le_mul (by simpa only [Real.norm_eq_abs] using hu₁) ?_ (norm_nonneg _) zero_le_one)
        (mul_le_mul ?_ (by simpa only [Real.norm_eq_abs] using hv₁) (norm_nonneg _) ?_)
      · exact ((fderiv ℝ v y).le_opNorm w.2).trans (mul_le_mul_of_nonneg_right hBy (norm_nonneg _))
      · exact ((fderiv ℝ u z).le_opNorm w.1).trans (mul_le_mul_of_nonneg_right hBz (norm_nonneg _))
      · exact mul_nonneg ((norm_nonneg _).trans hBz) (norm_nonneg _)
    _ = _ := by rw [one_mul, mul_one, add_comm]

section Cancellation

variable {E H M ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M] [Fintype ι]
  {I : ModelWithCorners ℝ E H}

/-- The intrinsic first derivatives of a finite smooth partition sum to zero,
including through the core/end transition. -/
theorem sum_mfderiv_partition_zero (χ : ι → C^∞⟮I, M; 𝓘(ℝ), ℝ⟯)
    (hsum : ∀ q, ∑ i, χ i q = 1) (q : M) :
    (∑ i, (mfderiv I 𝓘(ℝ) (χ i) q : TangentSpace I q →L[ℝ] ℝ)) =
      (0 : TangentSpace I q →L[ℝ] ℝ) := by
  have hd := (HasMFDerivAt.sum (z := q) (t := Finset.univ) (fun i _ =>
    ((χ i).contMDiff.mdifferentiableAt (by simp)).hasMFDerivAt)).mfderiv
  have he : (∑ i, (χ i : M → ℝ)) = fun _ => 1 := by
    funext x
    simpa only [Finset.sum_apply] using hsum x
  rw [he, mfderiv_const] at hd
  exact hd.symm

end Cancellation

section Direction

private abbrev PoleModelOffOrigin : Opens PoleModel :=
  ⟨{0}ᶜ, isClosed_singleton.isOpen_compl⟩

private def sphereDirection (x : PoleModelOffOrigin) : MarkedCrossSection :=
  ⟨‖(x : PoleModel)‖⁻¹ • (x : PoleModel), by
    have hx : (x : PoleModel) ≠ 0 := x.property
    have hr := norm_pos_iff.mpr hx
    simp [norm_smul, hr.ne']⟩

private theorem sphereDirection_smooth :
    ContMDiff 𝓘(ℝ, PoleModel) (𝓡 3) ∞ sphereDirection := by
  have hs : ContMDiff 𝓘(ℝ, PoleModel) 𝓘(ℝ, PoleModel) ∞
      (fun x : PoleModelOffOrigin => ‖(x : PoleModel)‖⁻¹ • (x : PoleModel)) := by
    intro x
    have hx : (x : PoleModel) ≠ 0 := x.property
    have hd : ContDiffAt ℝ ∞ (fun y : PoleModel => ‖y‖⁻¹ • y) (x : PoleModel) :=
      ((contDiffAt_norm ℝ hx).inv (norm_ne_zero_iff.mpr hx)).smul contDiffAt_id
    exact hd.contMDiffAt.comp x contMDiff_subtype_val.contMDiffAt
  have : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp⟩
  exact hs.codRestrict_sphere (fun x => (sphereDirection x).property)

private theorem sphereDirection_exp (z : ℝ) (θ : MarkedCrossSection) :
    sphereDirection ⟨Real.exp z • (θ : PoleModel),
      smul_ne_zero (Real.exp_ne_zero z) (ne_zero_of_mem_unit_sphere θ)⟩ = θ := by
  apply Subtype.ext
  have hr : ‖Real.exp z • (θ : PoleModel)‖ = Real.exp z := by
    simp [norm_smul, norm_eq_of_mem_sphere θ, abs_of_pos (Real.exp_pos z)]
  change ‖Real.exp z • (θ : PoleModel)‖⁻¹ • (Real.exp z • (θ : PoleModel)) = θ
  rw [hr, smul_smul, inv_mul_cancel₀ (Real.exp_ne_zero z), one_smul]

end Direction

section Glue

variable {E H M : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H}
  {K W : Set M} (P : FiniteChartPartition I K)
  (Q : FiniteChartPartition (𝓡 3) (univ : Set MarkedCrossSection))
  (χ : C^∞⟮I, M; 𝓘(ℝ), ℝ⟯) (θ : M → MarkedCrossSection)

/-- The core uses the complementary cutoff. Each product patch uses the same
radial factor times a function of the angular coordinate. -/
def coreCylinderCutoff : P.centers ⊕ Q.centers → M → ℝ := Sum.elim
  (fun i q => (1 - χ q) * P.partition i q)
  (fun i q => χ q * Q.partition i (θ q))

private theorem tsupport_cutoff_mul_comp {φ : MarkedCrossSection → ℝ}
    (hW : IsOpen W) (hχW : tsupport χ ⊆ W) (hθ : ContinuousOn θ W) :
    tsupport (fun q => χ q * φ (θ q)) ⊆ W ∩ θ ⁻¹' (tsupport φ) := by
  let U : Set M := W ∩ θ ⁻¹' (tsupport φ)ᶜ
  have hU : IsOpen U := hθ.isOpen_inter_preimage hW isClosed_closure.isOpen_compl
  have hsub : tsupport (fun q => χ q * φ (θ q)) ⊆ Uᶜ := by
    apply closure_minimal _ hU.isClosed_compl
    intro q hq hq'
    apply hq
    change χ q * φ (θ q) = 0
    rw [image_eq_zero_of_notMem_tsupport hq'.2, mul_zero]
  intro q hq
  have hqW : q ∈ W := hχW (tsupport_mul_subset_left hq)
  have ht : θ q ∈ tsupport φ := by
    by_contra hn
    exact hsub hq (show q ∈ U from ⟨hqW, hn⟩)
  exact ⟨hqW, ht⟩

/-- A radial changeover subordinate to an open end glues a finite chart
partition of its compact complement to a finite angular partition. The
result covers every point, with derivative cancellation on the entire
original manifold. -/
theorem exists_gluedCoreCylinderPartition
    (hW : IsOpen W) (hχW : tsupport χ ⊆ W)
    (hχ0 : ∀ q, 0 ≤ χ q) (hχ1 : ∀ q, χ q ≤ 1)
    (hcore : ∀ q, 1 - χ q ≠ 0 → q ∈ K)
    (hθ : ContMDiffOn I (𝓡 3) ∞ θ W) :
    ∃ f : SmoothPartitionOfUnity (P.centers ⊕ Q.centers) I M univ,
      (∀ i q, f i q = coreCylinderCutoff P Q χ θ i q) ∧
      (∀ i : P.centers, tsupport (f (Sum.inl i)) ⊆ (chartAt H (i : M)).source) ∧
      (∀ i : Q.centers, tsupport (f (Sum.inr i)) ⊆ W ∩
        θ ⁻¹' (chartAt (EuclideanSpace ℝ (Fin 3)) (i : MarkedCrossSection)).source) ∧
      ∀ q : M, (∑ i, (mfderiv I 𝓘(ℝ) (f i) q : TangentSpace I q →L[ℝ] ℝ)) =
        (0 : TangentSpace I q →L[ℝ] ℝ) := by
  let cut := coreCylinderCutoff P Q χ θ
  have hsm : ∀ i, ContMDiff I 𝓘(ℝ) ∞ (cut i) := by
    rintro (i | i)
    · exact (contMDiff_const.sub χ.contMDiff).mul (P.partition i).contMDiff
    · apply contMDiff_of_tsupport
      intro q hq
      have hqW := hχW (tsupport_mul_subset_left hq)
      exact χ.contMDiff.contMDiffAt.mul ((Q.partition i).contMDiff.contMDiffAt.comp q
        (hθ.contMDiffAt (hW.mem_nhds hqW)))
  have hsum (q : M) : ∑ i, cut i q = 1 := by
    rw [Fintype.sum_sum_type]
    change (∑ i : P.centers, (1 - χ q) * P.partition i q) +
      (∑ i : Q.centers, χ q * Q.partition i (θ q)) = 1
    rw [← Finset.mul_sum, ← Finset.mul_sum]
    have hsQ : (∑ i : Q.centers, Q.partition i (θ q)) = 1 := by
      simpa only [finsum_eq_sum_of_fintype] using Q.partition.sum_eq_one (mem_univ (θ q))
    rw [hsQ, mul_one]
    by_cases h : 1 - χ q = 0
    · simp [sub_eq_zero.mp h]
    · have hsP : (∑ i : P.centers, P.partition i q) = 1 := by
        simpa only [finsum_eq_sum_of_fintype] using P.partition.sum_eq_one (hcore q h)
      rw [hsP, mul_one, sub_add_cancel]
  let f : SmoothPartitionOfUnity (P.centers ⊕ Q.centers) I M univ := {
    toFun := fun i => ⟨cut i, hsm i⟩
    locallyFinite' := locallyFinite_of_finite _
    nonneg' := by
      rintro (i | i) q
      · exact mul_nonneg (sub_nonneg.mpr (hχ1 q)) (P.partition.nonneg i q)
      · exact mul_nonneg (hχ0 q) (Q.partition.nonneg i (θ q))
    sum_eq_one' := by
      intro q _
      change (∑ᶠ i, cut i q) = 1
      rw [finsum_eq_sum_of_fintype, hsum]
    sum_le_one' := by
      intro q
      change (∑ᶠ i, cut i q) ≤ 1
      rw [finsum_eq_sum_of_fintype, hsum]
  }
  refine ⟨f, fun i q => rfl, ?_, ?_, sum_mfderiv_partition_zero (fun i => f i) hsum⟩
  · intro i
    exact (tsupport_mul_subset_right (f := fun q => 1 - χ q)).trans (P.subordinate i)
  · intro i
    exact (tsupport_cutoff_mul_comp χ θ hW hχW hθ.continuousOn).trans
      (inter_subset_inter_right _ (preimage_mono (Q.subordinate i)))

end Glue

section Marked

open Bundle DifferentialGeometry

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {e : MarkedEndRadius I C}

private def baseDirection : PoleModelOffOrigin :=
  ⟨EuclideanSpace.single (0 : Fin 4) (1 : ℝ), by simp⟩

private def inverseOffOrigin (A : MarkedCartesianAtlas C e g) (q : poleOpen p) :
    PoleModelOffOrigin :=
  if h : A.param.symm q ≠ 0 then ⟨A.param.symm q, h⟩ else baseDirection

/-- The angular projection of the original inverted marked parametrization.
An arbitrary fallback value is used off the exterior. -/
def MarkedCartesianAtlas.angularProjection (A : MarkedCartesianAtlas C e g)
    (q : poleOpen p) : MarkedCrossSection :=
  sphereDirection (inverseOffOrigin A q)

private theorem exterior_open (A : MarkedCartesianAtlas C e g) {L : ℝ} (hL : A.R ≤ L) :
    IsOpen (A.param '' {x | L < ‖x‖}) :=
  image_opens_isOpen A.param (U := ⟨_, isOpen_lt continuous_const continuous_norm⟩)
    (fun x hx => A.source_mem x (hL.trans_lt hx))

private theorem inverseOffOrigin_eq (A : MarkedCartesianAtlas C e g) {L : ℝ} (hL : A.R ≤ L)
    {x : PoleModel} (hx : L < ‖x‖) :
    (inverseOffOrigin A (A.param x) : PoleModel) = x := by
  have hleft := A.param.left_inv (A.source_mem x (hL.trans_lt hx))
  have hx0 : x ≠ 0 := norm_pos_iff.mp (A.positive.trans (hL.trans_lt hx))
  simp [inverseOffOrigin, hleft, hx0]

theorem MarkedCartesianAtlas.angularProjection_smoothOn (A : MarkedCartesianAtlas C e g)
    {L : ℝ} (hL : A.R ≤ L) :
    ContMDiffOn I (𝓡 3) ∞ A.angularProjection (A.param '' {x | L < ‖x‖}) := by
  let W : Set (poleOpen p) := A.param '' {x | L < ‖x‖}
  have hW : IsOpen W := exterior_open A hL
  have hsymm : ContMDiffOn I 𝓘(ℝ,PoleModel) ∞ A.param.symm W :=
    A.param.symm.contMDiffOn.mono (by
      rintro _ ⟨x, hx, rfl⟩
      exact A.param.map_source (A.source_mem x (hL.trans_lt hx)))
  have heq (q : poleOpen p) (hq : q ∈ W) :
      Subtype.val ∘ inverseOffOrigin A =ᶠ[nhds q] A.param.symm := by
    filter_upwards [hW.mem_nhds hq] with y hy
    obtain ⟨x, hx, rfl⟩ := hy
    exact (inverseOffOrigin_eq A hL hx).trans
      (A.param.left_inv (A.source_mem x (hL.trans_lt hx))).symm
  intro q hq
  have hnonzero : ContMDiffAt I 𝓘(ℝ,PoleModel) ∞ (inverseOffOrigin A) q :=
    (ContMDiffAt.subtypeVal_comp_iff PoleModelOffOrigin (inverseOffOrigin A) q).mp
      ((hsymm.contMDiffAt (hW.mem_nhds hq)).congr_of_eventuallyEq (heq q hq))
  exact (sphereDirection_smooth.contMDiffAt.comp q hnonzero).contMDiffWithinAt

theorem MarkedCartesianAtlas.angularProjection_exp (A : MarkedCartesianAtlas C e g)
    (z : ℝ) (θ : MarkedCrossSection) (hz : A.R < Real.exp z) :
    A.angularProjection (A.param (Real.exp z • (θ : PoleModel))) = θ := by
  have hr : ‖Real.exp z • (θ : PoleModel)‖ = Real.exp z := by
    simp [norm_smul, norm_eq_of_mem_sphere θ, abs_of_pos (Real.exp_pos z)]
  have he : inverseOffOrigin A (A.param (Real.exp z • (θ : PoleModel))) =
      ⟨Real.exp z • (θ : PoleModel),
        smul_ne_zero (Real.exp_ne_zero z) (ne_zero_of_mem_unit_sphere θ)⟩ :=
    Subtype.ext (inverseOffOrigin_eq A le_rfl (x := Real.exp z • (θ : PoleModel)) (by rwa [hr]))
  rw [MarkedCartesianAtlas.angularProjection, he, sphereDirection_exp]

/-- Choose a single explicit radial changeover. Its support lies in the chosen
marked exterior and its complement vanishes beyond the far cut. -/
theorem MarkedCartesianAtlas.exists_radialChangeover (A : MarkedCartesianAtlas C e g)
    {L : ℝ} (hL : A.R ≤ L) :
    ∃ t > L, let χ := fun q => Real.smoothTransition (e.radius q - t)
      tsupport χ ⊆ A.param '' {x | L < ‖x‖} ∧
      ∀ x, t + 1 ≤ ‖x‖ → χ (A.param x) = 1 := by
  let W : Set (poleOpen p) := A.param '' {x | L < ‖x‖}
  have hr := e.smooth.continuous
  obtain ⟨b, hb⟩ := (A.compact_core L hL).bddAbove_image hr.continuousOn
  let t := max L b + 1
  have htL : L < t := (le_max_left ..).trans_lt (lt_add_one _)
  have htb : b < t := (le_max_right ..).trans_lt (lt_add_one _)
  refine ⟨t, htL, ?_, ?_⟩
  · have hclosed : IsClosed (e.radius ⁻¹' Ici t) := isClosed_Ici.preimage hr
    refine (closure_minimal ?_ hclosed).trans ?_
    · intro q hq
      change t ≤ e.radius q
      by_contra! hh
      exact hq (Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr hh.le))
    · intro q hq
      by_contra hn
      exact (not_lt_of_ge (hb (mem_image_of_mem e.radius hn))) (htb.trans_le hq)
  · intro x hx
    have hxr := hL.trans_lt (htL.trans ((lt_add_one t).trans_le hx))
    change Real.smoothTransition (e.radius (A.param x) - t) = 1
    rw [A.radius_eq x hxr]
    exact Real.smoothTransition.one_of_one_le (by linarith)

/-- A finite smooth partition of the original puncture, with compact core
chart pieces and product pieces at every point of one full exterior. -/
theorem MarkedCartesianAtlas.exists_finiteSmoothCover [SigmaCompactSpace (poleOpen p)]
    (A : MarkedCartesianAtlas C e g)
    {L : ℝ} (hL : A.R ≤ L) :
    ∃ (t : ℝ) (_ : L < t)
      (P : FiniteChartPartition I ((A.param '' {x | t + 1 < ‖x‖})ᶜ))
      (Q : FiniteChartPartition (𝓡 3) (univ : Set MarkedCrossSection))
      (f : SmoothPartitionOfUnity (P.centers ⊕ Q.centers) I (poleOpen p) univ),
      (∀ i : P.centers, HasCompactSupport (f (Sum.inl i)) ∧
        tsupport (f (Sum.inl i)) ⊆ (chartAt H (i : poleOpen p)).source) ∧
      (∀ i : Q.centers, tsupport (f (Sum.inr i)) ⊆
        (A.param '' {x | L < ‖x‖}) ∩
        A.angularProjection ⁻¹' (chartAt (EuclideanSpace ℝ (Fin 3)) (i : MarkedCrossSection)).source) ∧
      (∀ (z : ℝ) (θ : MarkedCrossSection), L < Real.exp z → ∀ i : Q.centers,
        f (Sum.inr i) (A.param (Real.exp z • (θ : PoleModel))) =
          Real.smoothTransition (Real.exp z - t) * Q.partition i θ) ∧
      (∀ q : poleOpen p, (∑ i, (mfderiv I 𝓘(ℝ) (f i) q : TangentSpace I q →L[ℝ] ℝ)) =
        (0 : TangentSpace I q →L[ℝ] ℝ)) := by
  obtain ⟨t, ht, hχW, hχ1⟩ := A.exists_radialChangeover hL
  have hK := A.compact_core (t + 1) (hL.trans (ht.trans (lt_add_one t)).le)
  obtain ⟨P⟩ := exists_finiteChartPartition (I := I) hK
  obtain ⟨Q⟩ := exists_finiteSphereChartPartition
  let χ : C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯ :=
    ⟨fun q => Real.smoothTransition (e.radius q - t), Real.smoothTransition.contDiff.contMDiff.comp (e.smooth.sub contMDiff_const)⟩
  have hc (q : poleOpen p) (hq : 1 - χ q ≠ 0) : q ∈ (A.param '' {x | t + 1 < ‖x‖})ᶜ := by
    rintro ⟨x, hx, rfl⟩
    exact hq (sub_eq_zero.mpr (hχ1 x hx.le).symm)
  obtain ⟨f, hf, hP, hQ, hd⟩ := exists_gluedCoreCylinderPartition P Q χ A.angularProjection
    (exterior_open A hL) hχW (fun _ => Real.smoothTransition.nonneg _)
    (fun _ => Real.smoothTransition.le_one _) hc (A.angularProjection_smoothOn hL)
  refine ⟨t, ht, P, Q, f, ?_, hQ, ?_, hd⟩
  · intro i
    refine ⟨?_, hP i⟩
    apply HasCompactSupport.intro hK
    intro q hq
    have hz : 1 - χ q = 0 := by
      by_contra hn
      exact hq (hc q hn)
    rw [hf]
    change (1 - χ q) * P.partition i q = 0
    rw [hz, zero_mul]
  · intro z θ hz i
    have hr : ‖Real.exp z • (θ : PoleModel)‖ = Real.exp z := by
      simp [norm_smul, norm_eq_of_mem_sphere θ, abs_of_pos (Real.exp_pos z)]
    rw [hf]
    change Real.smoothTransition (e.radius (A.param (Real.exp z • (θ : PoleModel))) - t) *
      Q.partition i (A.angularProjection (A.param (Real.exp z • (θ : PoleModel)))) = _
    have hx : A.R < ‖Real.exp z • (θ : PoleModel)‖ := by rw [hr]; exact hL.trans_lt hz
    rw [A.angularProjection_exp z θ (hL.trans_lt hz), A.radius_eq _ hx, hr]

private theorem pullbackCutoff_differentiableAt (A : MarkedCartesianAtlas C e g)
    (f : C^∞⟮I, poleOpen p; 𝓘(ℝ), ℝ⟯) {x : PoleModel} (hx : A.R < ‖x‖) :
    DifferentiableAt ℝ (fun y => f (A.param y)) x := by
  have hC : ContMDiffAt 𝓘(ℝ,PoleModel) 𝓘(ℝ) ∞ (fun y => f (A.param y)) x :=
    f.contMDiff.contMDiffAt.comp x
      (A.param.contMDiffOn.contMDiffAt (A.param.open_source.mem_nhds (A.source_mem x hx)))
  exact hC.contDiffAt.differentiableAt (by simp)

/-- The actual scaled Cartesian derivative of the pulled-back cutoffs sums to
zero in every direction on the marked tail. -/
theorem MarkedCartesianAtlas.sum_scaledCutoffDerivative_zero {ι : Type*} [Fintype ι]
    (A : MarkedCartesianAtlas C e g)
    (f : SmoothPartitionOfUnity ι I (poleOpen p) univ) {x : PoleModel}
    (hx : A.R < ‖x‖) (w : PoleModel) :
    (∑ i, ‖x‖ * fderiv ℝ (fun y => f i (A.param y)) x w) = 0 := by
  have hs (y : PoleModel) : (∑ i, f i (A.param y)) = 1 := by
    simpa only [finsum_eq_sum_of_fintype] using (f.sum_eq_one (mem_univ (A.param y)))
  have hh := sum_fderiv_partition_zero (fun i y => f i (A.param y)) x
    (fun i => pullbackCutoff_differentiableAt A (f i) hx) (Eventually.of_forall hs)
  have hd := DFunLike.congr_fun hh w
  simp only [sum_apply, zero_apply] at hd
  rw [← Finset.mul_sum, hd, mul_zero]

/-- Summing the differentiated localized coefficients reconstructs the
original scaled Cartesian potential jet. -/
theorem MarkedCartesianAtlas.sum_localizedPotentialJet {ι : Type*} [Fintype ι]
    (A : MarkedCartesianAtlas C e g)
    (f : SmoothPartitionOfUnity ι I (poleOpen p) univ)
    (a : DifferentialForm I (poleOpen p) 1) {x : PoleModel}
    (hx : A.R < ‖x‖) (ij : Fin 4 × Fin 4) :
    (∑ i, ‖x‖ * fderiv ℝ (fun y => f i (A.param y) * A.potentialValue a y ij.2)
      x (EuclideanSpace.single ij.1 1)) = A.potentialJet a x ij := by
  have he (i : ι) := A.localizedPotentialJet a hx
    (pullbackCutoff_differentiableAt A (f i) hx) ij
  simp_rw [he, Finset.sum_add_distrib, ← Finset.sum_mul]
  have hf : ∑ i, f i (A.param x) = 1 := by
    simpa only [finsum_eq_sum_of_fintype] using f.sum_eq_one (mem_univ (A.param x))
  rw [hf, A.sum_scaledCutoffDerivative_zero f hx, one_mul, zero_mul, add_zero]

end Marked
end SmoothPoincare.MasterTwo
