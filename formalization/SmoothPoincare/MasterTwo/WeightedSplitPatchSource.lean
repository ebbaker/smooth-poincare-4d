import SmoothPoincare.MasterTwo.WeightedCommonExterior

/-! # Separate core and product-end pairings on one smooth partition
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 5d8c849 and the checked common exterior source comparison. -/
noncomputable section
open DifferentialGeometry DifferentialGeometry.Geometry.Connection DifferentialGeometry.Geometry.Operator
  Bundle Filter MeasureTheory Set
open scoped Bundle ContDiff Manifold Topology
namespace SmoothPoincare.MasterTwo

section Comparison
variable {X V J K : Type*} [TopologicalSpace X] [AddCommGroup V] [Module ℝ V]
  [Fintype J] [Fintype K]

/-- Use the physical pairing on core patches and the comparison pairing on end patches. -/
def splitLocalizedOverlap (P : IntegratedTestPairing X V) (O : OverlapTestPairing P)
    (L : J ⊕ K → V →ₗ[ℝ] V) (hL : ∀ a, ∑ i, L i a = a)
    (B : ℝ) (hu : ∀ i x a, P.pairing x (L i a) (L i a) ≤ B * P.pairing x a a) :
    OverlapTestPairing P := by
  let Q : J ⊕ K → IntegratedTestPairing X V := Sum.elim (fun _ => P) (fun _ => O.pairing)
  have hQ (i : J ⊕ K) (x : X) (a : V) :
      (Q i).pairing x a a ≤ O.constant * P.pairing x a a ∧
      P.pairing x a a ≤ O.constant * (Q i).pairing x a a := by
    cases i with
    | inl i =>
      exact ⟨le_mul_of_one_le_left (P.nonneg x a) O.one_le_constant,
        le_mul_of_one_le_left (P.nonneg x a) O.one_le_constant⟩
    | inr i => exact O.pairing_bounds x a
  refine {
    cutoff := fun _ => 1
    cutoff_continuous := continuous_const
    cutoff_nonneg := fun _ => zero_le_one
    cutoff_le_one := fun _ => le_rfl
    endPairing := fun x => ∑ i, ((Q i).pairing x).compl₁₂ (L i) (L i)
    end_symmetric := ?_
    end_continuous := ?_
    constant := max 1 ((Fintype.card (J ⊕ K) : ℝ) * O.constant * max 1 B)
    one_le_constant := le_max_left ..
    compare := ?_ }
  · intro x _ a b
    simp only [LinearMap.sum_apply, LinearMap.compl₁₂_apply]
    exact Finset.sum_congr rfl fun i _ => (Q i).symm x _ _
  · intro a b
    simp only [LinearMap.sum_apply, LinearMap.compl₁₂_apply]
    exact continuous_const.mul (continuous_finsetSum _ (fun i _ => (Q i).continuous (L i a) (L i b)))
  · intro x _ a
    let N : ℝ := Fintype.card (J ⊕ K)
    have hn : 0 ≤ N := Nat.cast_nonneg _
    have hK : 0 ≤ O.constant := zero_le_one.trans O.one_le_constant
    have hupper : ∑ i, (Q i).pairing x (L i a) (L i a) ≤
        (N * O.constant * max 1 B) * P.pairing x a a := by
      calc
        _ ≤ ∑ _ : J ⊕ K, O.constant * (max 1 B * P.pairing x a a) := by
          apply Finset.sum_le_sum
          intro i _
          exact (hQ i x (L i a)).1.trans (mul_le_mul_of_nonneg_left
            ((hu i x a).trans (mul_le_mul_of_nonneg_right (le_max_right ..) (P.nonneg x a))) hK)
        _ = _ := by simp [N]; ring
    have hlow := P.finite_reconstruction x (fun i => L i a)
    rw [hL] at hlow
    have hsum : ∑ i, P.pairing x (L i a) (L i a) ≤
        O.constant * ∑ i, (Q i).pairing x (L i a) (L i a) := by
      rw [Finset.mul_sum]
      exact Finset.sum_le_sum fun i _ => (hQ i x (L i a)).2
    simp only [LinearMap.sum_apply, LinearMap.compl₁₂_apply]
    refine ⟨hupper.trans (mul_le_mul_of_nonneg_right (le_max_right ..) (P.nonneg x a)), ?_⟩
    apply (hlow.trans (mul_le_mul_of_nonneg_left hsum hn)).trans
    rw [← mul_assoc]
    apply mul_le_mul_of_nonneg_right _ (Finset.sum_nonneg fun i _ => (Q i).nonneg x _)
    exact (le_mul_of_one_le_right (mul_nonneg hn hK) (le_max_left 1 B)).trans (le_max_right ..)

end Comparison

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} (e : MarkedEndRadius I C) (g : SmoothRiemannianMetric I M)
  {J K : Type*} [Fintype J] [Fintype K] (χ : SmoothPartitionOfUnity (J ⊕ K) I (poleOpen p) univ)

local notation "P₀" => poleGaugePotentialPairing I e g
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor

/-- The mixed source norm uses the two families of actual localized global tests. -/
def markedSplitSource (δ : ℝ) (O : OverlapTestPairing (P₀ δ)) {B : ℝ} (hB : 0 ≤ B)
    (hχ : ∀ i x, markedCutoffDerivativeEnergy e g (χ i) x ≤ B) :
    OverlapTestPairing (P₀ δ) :=
  splitLocalizedOverlap _ O (fun i => markedLocalizedPotential (χ i)) (markedLocalizedPotential_sum χ)
    (2+2*B) (fun i x a => by
      simpa only [poleGaugePotentialPairing_eq] using markedLocalizedPotential_energy_bound e g
        (χ i) δ x a (χ.nonneg i x) (χ.le_one i x) hB (hχ i x))

omit [I.Boundaryless] in
/-- The two parts of the mixed source pairing, on every point and each pair of global tests. -/
theorem markedSplitSource_pairing (δ : ℝ) (O : OverlapTestPairing (P₀ δ)) {B : ℝ} (hB : 0 ≤ B)
    (hχ : ∀ i x, markedCutoffDerivativeEnergy e g (χ i) x ≤ B) (x : poleOpen p)
    (a b : poleGaugeTests I (p := p)) :
    (markedSplitSource e g χ δ O hB hχ).pairing.pairing x a b =
      (∑ i : J, (P₀ δ).pairing x (markedLocalizedPotential (χ (.inl i)) a)
        (markedLocalizedPotential (χ (.inl i)) b)) +
      ∑ i : K, O.pairing.pairing x (markedLocalizedPotential (χ (.inr i)) a)
        (markedLocalizedPotential (χ (.inr i)) b) := by
  rw [OverlapTestPairing.pairing_apply]
  simp only [markedSplitSource, splitLocalizedOverlap, sub_self, zero_mul, one_mul, zero_add,
    Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr, LinearMap.add_apply, LinearMap.sum_apply,
    LinearMap.compl₁₂_apply]

omit [I.Boundaryless] in
/-- The physical value and covariant derivative both vanish off the localizing cutoff support. -/
theorem markedLocalizedPotential_energy_eq_zero_off_support (δ : ℝ) (φ : C^∞⟮I, poleOpen p; ℝ⟯)
    (a : poleGaugeTests I (p := p)) {x : poleOpen p} (hx : x ∉ tsupport φ) :
    (P₀ δ).pairing x (markedLocalizedPotential φ a) (markedLocalizedPotential φ a) = 0 := by
  let b := (markedLocalizedPotential φ a).val
  let cov := leviCivitaConnectionOfMetric (I := I) hₑ
  have hφ := (notMem_tsupport_iff_eventuallyEq (f := (⇑φ : poleOpen p → ℝ))).mp hx
  have hv : polePotentialSharp I hₑ b =ᶠ[𝓝 x] (0 : (y : poleOpen p) → TangentSpace I y) := by
    have hh : polePotentialSharp I hₑ b = (⇑φ) • polePotentialSharp I hₑ a.val :=
      polePotentialSharp_mul hₑ φ φ.contMDiff a.val
    rw [hh]
    exact hφ.mono fun y hy => by
      change φ y = 0 at hy
      change φ y • polePotentialSharp I hₑ a.val y = 0
      rw [hy, zero_smul]
  have hcov : cov (polePotentialSharp I hₑ b) x = 0 := by
    rw [cov.isCovariantDerivativeOnUniv.congr_of_eventuallyEq
      ((contMDiff_polePotentialSharp I hₑ b x).mdifferentiableAt (by simp))
      (mdifferentiableAt_zeroSection ..) (by simp) hv]
    exact congrFun cov.zero x
  rw [poleGaugePotentialPairing_eq]
  change poleGaugeSobolevIntegrand I e g δ b b x = 0
  unfold poleGaugeSobolevIntegrand
  dsimp only
  rw [hv.eq_of_nhds]
  change _ * (hₑ).inner x 0 0 + _ * (∑ j, (hₑ).inner x
    (cov (polePotentialSharp I hₑ b) x (DifferentialGeometry.Geometry.Riemannian.NormalCoordinates.normalBasis hₑ x j))
    (cov (polePotentialSharp I hₑ b) x (DifferentialGeometry.Geometry.Riemannian.NormalCoordinates.normalBasis hₑ x j))) = 0
  rw [hcov]
  simp

omit [I.Boundaryless] [Fintype J] [Fintype K] in
/-- The complete end patch integrand vanishes outside the corresponding cutoff support. -/
theorem markedSplitSource_end_eq_zero (δ : ℝ) (O : OverlapTestPairing (P₀ δ))
    (i : K) (a b : poleGaugeTests I (p := p)) {q : poleOpen p}
    (hq : q ∉ tsupport ((χ (.inr i)) : poleOpen p → ℝ)) :
    O.pairing.pairing q (markedLocalizedPotential (χ (.inr i)) a)
      (markedLocalizedPotential (χ (.inr i)) b) = 0 := by
  let L := markedLocalizedPotential (χ (.inr i))
  let f := O.pairing.pairing q
  have hd (a : poleGaugeTests I (p := p)) : f (L a) (L a) = 0 := by
    refine le_antisymm ((O.pairing_bounds q (L a)).1.trans_eq ?_) (O.pairing.nonneg q (L a))
    rw [markedLocalizedPotential_energy_eq_zero_off_support e g δ _ a hq, mul_zero]
  have hs := hd (a + b)
  simp only [map_add, LinearMap.add_apply, hd a, hd b, zero_add, add_zero] at hs
  rw [show f (L b) (L a) = f (L a) (L b) from O.pairing.symm q _ _] at hs
  exact (add_self_eq_zero.mp hs)

omit [I.Boundaryless] [Fintype J] [Fintype K] in
/-- Throughout the supplied common exterior, every end term uses the product norm
of the true localized one-form, including its differentiated cutoff. -/
theorem markedSplitSource_end_eq (δ : ℝ) (O : OverlapTestPairing (P₀ δ))
    (A : MarkedCartesianAtlas C e g) {L : ℝ}
    (sourceExterior : ∀ x, L < ‖x‖ → ∀ a b,
      O.pairing.pairing (A.param x) a b = A.sourceEndPairing δ x a b)
    (i : K) {x : PoleModel} (hx : L < ‖x‖) (a b : poleGaugeTests I (p := p)) :
    O.pairing.pairing (A.param x) (markedLocalizedPotential (χ (.inr i)) a)
      (markedLocalizedPotential (χ (.inr i)) b) =
    A.sourceEndPairing δ x (markedLocalizedPotential (χ (.inr i)) a)
      (markedLocalizedPotential (χ (.inr i)) b) :=
  sourceExterior x hx _ _

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩

/-- Complete in the split source norm by the identity on original global tests. -/
def markedSplitSourceEquiv [SigmaCompactSpace (poleOpen p)] (δ : ℝ)
    (O : OverlapTestPairing (P₀ δ)) {B : ℝ} (hB : 0 ≤ B)
    (hχ : ∀ i x, markedCutoffDerivativeEnergy e g (χ i) x ≤ B) :
    PoleGaugeSobolevCompletion I e g δ ≃L[ℝ]
      IntegratedTestCompletion (markedSplitSource e g χ δ O hB hχ).pairing (poleGaugeVolume I e g) :=
  integratedOverlapEquiv _ _

end SmoothPoincare.MasterTwo
