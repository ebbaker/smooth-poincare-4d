import SmoothPoincare.MasterTwo.WeightedComplexFormalAdjoint
import SmoothPoincare.MasterTwo.WeightedNullRegularity

/-! # Single-weight Fredholmness and closed-segment null distributions
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602 and the smooth-value and dual representation results of this
milestone. The two external results of Lockhart--McOwen are separate premises. -/
noncomputable section
open MeasureTheory DifferentialGeometry Filter Set
open scoped Manifold Topology ContDiff RealInnerProductSpace
set_option maxHeartbeats 2000000
set_option backward.isDefEq.respectTransparency false
namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [SigmaCompactSpace (poleOpen p)] {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C} {d : RiemannianHodgeContract I g ν p s}
  {A : MarkedCartesianAtlas C e g}
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g
local notation "X" => poleOpen p
local notation "mid" => (-(3/2) : ℝ)

/-- Real physical value representatives of primal null distributions. The
common carrier of these sets is independent of the Sobolev weight. -/
def markedPrimalNullValues (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C) (δ : ℝ) :
    Set ((x : X) → TangentSpace I x) :=
  {V | ∃ z ∈ (markedGaugeRealization d e δ).ker, ∃ J, RepresentsMarkedCovariantJet g e δ z V J}

namespace MarkedFiniteAtlasNorms
variable (N : MarkedFiniteAtlasNorms d A)

/-- The nullspace of the distributional formal adjoint, as restrictions to
one fixed space of compact complex target tests. -/
def formalAdjointNullTests (δ : ℝ) : Set ((poleGaugeTargetTests I d × poleGaugeTargetTests I d) → ℂ) :=
  {w | ∃ L : (IntegratedTestCompletion (N.target (δ+1)).pairing μ →L[ℝ] ℂ) →L[ℂ] ℂ,
    (∀ a, L (N.complexOperator δ a) = 0) ∧ ∀ s, L (complexSobolevTest (N.target (δ+1)).pairing μ s) = w s}

/-- On original global values the complex primal kernel consists of the
two real physical primal kernels. The radius shift is injective. -/
theorem complexOperator_kernel_pair (δ : ℝ) (u v : PoleGaugeSobolevCompletion I e g δ) :
    let S := integratedOverlapEquiv (N.source δ) μ
    N.complexOperator δ (hilbertComplexPair (S u) (S v)) = 0 ↔
      u ∈ (markedGaugeRealization d e δ).ker ∧ v ∈ (markedGaugeRealization d e δ).ker := by
  let S := integratedOverlapEquiv (N.source δ) μ
  let K := N.radiusTargetEquiv δ
  let D := markedGaugeRealization d e δ
  have h (a) : N.realOperator δ (S a) = K (D a) := K.symm_apply_eq.mp (N.radiusTargetEquiv_operator δ a)
  change hilbertComplexOperator (N.realOperator δ) (hilbertComplexPair (S u) (S v)) = 0 ↔ D u = 0 ∧ D v = 0
  rw [hilbertComplexOperator_pair,h,h]
  have hz : hilbertComplexPair (0 : IntegratedTestCompletion (N.target (δ+1)).pairing μ) 0 = 0 := by
    ext x
    simp [hilbertComplexPair_apply]
  rw [← hz,hilbertComplexPair_inj]
  simp [K]

private theorem formalAdjointNullTests_vanish (δ : ℝ)
    (hy : (markedGaugeRealization d e δ).rangeᗮ = ⊥) :
    ∀ w ∈ N.formalAdjointNullTests δ, w = 0 := by
  rintro w ⟨L,hnull,hL⟩
  obtain ⟨y,b,f,k,β,γ,rep₁,rep₂,form,iffNull⟩ := N.formalAdjoint_representation δ L
  obtain ⟨hf,hk⟩ := iffNull.mp hnull
  have h₁ := (rep₁.weakAdjointNull_iff d e δ).mp hf
  have h₂ := (rep₂.weakAdjointNull_iff d e δ).mp hk
  rw [hy] at h₁ h₂
  have hz (v) : L v = 0 := by
    obtain ⟨z,rfl⟩ := (hilbertComplexEquiv (N.radiusTargetEquiv δ)).surjective v
    simpa only [show y = 0 from h₁,show b = 0 from h₂,map_zero,mul_zero,sub_zero] using form z
  funext s
  exact (hL s).symm.trans (hz _)

private theorem rangeOrthogonal_of_nullTests (δ : ℝ)
    (h : ∀ w ∈ N.formalAdjointNullTests δ, w = 0) :
    (markedGaugeRealization d e δ).rangeᗮ = ⊥ := by
  apply eq_bot_iff.mpr
  intro y hy
  let K := N.radiusTargetEquiv δ
  let S := integratedOverlapEquiv (N.source δ) μ
  let D := markedGaugeRealization d e δ
  let L := (hilbertComplexHermitianDual y 0).comp (hilbertComplexEquiv K).symm.toContinuousLinearMap
  have hv (z) : L (hilbertComplexEquiv K z) = z y - Complex.I * z 0 := by
    change hilbertComplexHermitianDual y 0 ((hilbertComplexEquiv K).symm ((hilbertComplexEquiv K) z)) = _
    rw [ContinuousLinearEquiv.symm_apply_apply]
    rfl
  have hnull := (hilbertComplexHermitianDual_annihilator_iff D (N.realOperator δ) S K
    (fun a => K.symm_apply_eq.mp (N.radiusTargetEquiv_operator δ a)) L y 0 hv).mpr ⟨hy,zero_mem _⟩
  let i := complexSobolevTest (N.target (δ+1)).pairing μ
  have hz := h (L ∘ i) ⟨L,hnull,fun _ => rfl⟩
  have he := (denseRange_complexSobolevTest (N.target (δ+1)).pairing μ).equalizer L.continuous
    (continuous_const (y := (0:ℂ))) hz
  have h0 := congrFun he (hilbertComplexEquiv K (hilbertComplexReal y))
  rw [hv] at h0
  change y = 0
  apply (inner_self_eq_zero (𝕜 := ℝ)).mp
  have hinner : (hilbertComplexReal y) y = (inner ℝ y y : ℂ) := rfl
  simpa only [hinner,map_zero,mul_zero,sub_zero,Complex.ofReal_re,Complex.zero_re] using congrArg Complex.re h0

/-- Lemma 7.1's inclusions of the same distributions transport the two
midpoint vanishings. Neither a change of Hilbert Riesz representative nor
any regularity away from the midpoint is a premise of this step. -/
theorem kernel_and_annihilator_of_null_inclusions (δ : ℝ)
    (persistence : markedPrimalNullValues d e δ ⊆ markedPrimalNullValues d e mid)
    (dualPersistence : N.formalAdjointNullTests δ ⊆ N.formalAdjointNullTests mid)
    (primalMid : (markedGaugeRealization d e mid).ker = ⊥)
    (adjointMid : (markedGaugeRealization d e mid).rangeᗮ = ⊥) :
    (markedGaugeRealization d e δ).ker = ⊥ ∧ (markedGaugeRealization d e δ).rangeᗮ = ⊥ := by
  constructor
  · apply eq_bot_iff.mpr
    intro z hz
    obtain ⟨V,J,hrep⟩ := exists_representsMarkedCovariantJet g e δ z
    obtain ⟨b,hb,K,hm⟩ := persistence (show V ∈ markedPrimalNullValues d e δ from ⟨z,hz,J,hrep⟩)
    rw [primalMid] at hb
    exact (hrep.eq_zero_iff_value_ae_zero δ).mpr ((hm.eq_zero_iff_value_ae_zero mid).mp hb)
  · apply N.rangeOrthogonal_of_nullTests
    exact fun w hw => N.formalAdjointNullTests_vanish mid adjointMid w (dualPersistence hw)

/-- Application in the paper weight σ=-δ. Theorem 6.2 is used only at
σ. Lemma 7.1 acts on representatives along the closed interval joining
σ and 3/2. Compactness, regularity and topology in the two midpoint
vanishings have their own geometric suppliers. -/
theorem inverse_of_null_distributions (δ : ℝ) (hl : -3 < δ) (hr : δ < 0)
    (fredholm : δ ∉ flatAngularExceptionalWeights → (N.complexOperator δ).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3/2 : ℝ) (-δ), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e δ ⊆ markedPrimalNullValues d e mid ∧
      N.formalAdjointNullTests δ ⊆ N.formalAdjointNullTests mid)
    (primalMid : (markedGaugeRealization d e mid).ker = ⊥)
    (adjointMid : (markedGaugeRealization d e mid).rangeᗮ = ⊥) :
    ∃ E : PoleGaugeSobolevCompletion I e g δ ≃L[ℝ] PoleGaugeL2Completion I d e δ,
      E.toContinuousLinearMap = markedGaugeRealization d e δ := by
  have clear (σ : ℝ) (hσ : σ ∈ uIcc (3/2 : ℝ) (-δ)) : -σ ∉ flatAngularExceptionalWeights := by
    apply not_mem_flatAngularExceptionalWeights
    · have hmax : max (3/2 : ℝ) (-δ) < 3 := max_lt (by norm_num) (by linarith)
      linarith [hσ.2.trans_lt hmax]
    · have hmin : 0 < min (3/2 : ℝ) (-δ) := lt_min (by norm_num) (by linarith)
      linarith [hmin.trans_le hσ.1]
  obtain ⟨hp,ha⟩ := stability clear
  obtain ⟨hk,ho⟩ := N.kernel_and_annihilator_of_null_inclusions δ hp ha primalMid adjointMid
  let D := markedGaugeRealization d e δ
  let R := markedTargetWeightIsometry d e δ (δ+1)
  have hc := isClosed_real_range_of_complexFredholm _
    ((N.complexFredholm_iff δ).mp (fredholm (not_mem_flatAngularExceptionalWeights hl hr)))
  have he : (D.range : Set (PoleGaugeL2Completion I d e δ)) = R ⁻¹' (markedRadiusRealization d e δ).range := by
    ext y
    exact ⟨fun ⟨a,h⟩ => ⟨a,congrArg R h⟩,fun ⟨a,h⟩ => ⟨a,R.injective h⟩⟩
  have hclosed : IsClosed (D.range : Set (PoleGaugeL2Completion I d e δ)) := by
    rw [he]
    exact hc.preimage R.continuous
  have htop : D.range = ⊤ := by
    rw [← hclosed.submodule_topologicalClosure_eq, ← Submodule.orthogonal_orthogonal_eq_closure,
      show D.rangeᗮ = ⊥ from ho, Submodule.bot_orthogonal_eq_top]
  exact ⟨ContinuousLinearEquiv.ofBijective D hk htop,rfl⟩

end MarkedFiniteAtlasNorms
end SmoothPoincare.MasterTwo
