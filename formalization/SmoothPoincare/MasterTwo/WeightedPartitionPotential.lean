import SmoothPoincare.MasterTwo.WeightedCoreChartJet
import SmoothPoincare.MasterTwo.WeightedPhysicalEllipticity
import SmoothPoincare.MasterTwo.WeightedMarkedNormTransport
/-! # Finite differentiated localization of the original global source
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 5d8c849. The local tests are actual products of the one-form by
the partition functions. -/
noncomputable section
open DifferentialGeometry DifferentialGeometry.Geometry.Connection DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
  DifferentialGeometry.Geometry.Operator Bundle Set Filter MeasureTheory
open scoped Manifold ContDiff Topology Bundle
namespace SmoothPoincare.MasterTwo

section Reconstruction
variable {X V J : Type*} [TopologicalSpace X] [AddCommGroup V] [Module ℝ V] [Fintype J]

/-- Finite reconstruction in any pointwise positive semidefinite pairing. -/
theorem IntegratedTestPairing.finite_reconstruction (P : IntegratedTestPairing X V)
    (x : X) (a : J → V) :
    P.pairing x (∑ i, a i) (∑ i, a i) ≤ (Fintype.card J : ℝ) * ∑ i, P.pairing x (a i) (a i) := by
  classical
  let b := P.pairing x
  have h (i j : J) : 2 * b (a i) (a j) ≤ b (a i) (a i) + b (a j) (a j) := by
    have hp := P.nonneg x (a i - a j)
    change 0 ≤ b (a i - a j) (a i - a j) at hp
    simp only [map_sub, LinearMap.sub_apply] at hp
    rw [show b (a j) (a i) = b (a i) (a j) from P.symm x _ _] at hp
    linarith
  have hs := Finset.sum_le_sum (s := Finset.univ) (fun i _ =>
    Finset.sum_le_sum (s := Finset.univ) (fun j _ => h i j))
  change b (∑ i, a i) (∑ i, a i) ≤ _
  simp only [map_sum, LinearMap.sum_apply]
  simp only [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul] at hs
  rw [Finset.sum_comm]
  change _ ≤ (Fintype.card J : ℝ) * ∑ i, b (a i) (a i)
  linarith

/-- The coordinate pairing can already be an equivalent core/end pairing.
Reconstruction gives the reverse bound for the differentiated local tests. -/
def finiteLocalizedOverlap (P : IntegratedTestPairing X V) (O : OverlapTestPairing P)
    (L : J → V →ₗ[ℝ] V) (hL : ∀ a, ∑ i, L i a = a)
    (B : ℝ) (hu : ∀ i x a, P.pairing x (L i a) (L i a) ≤ B * P.pairing x a a) :
    OverlapTestPairing P where
  cutoff := fun _ => 1
  cutoff_continuous := continuous_const
  cutoff_nonneg := fun _ => zero_le_one
  cutoff_le_one := fun _ => le_rfl
  endPairing x := ∑ i, (O.pairing.pairing x).compl₁₂ (L i) (L i)
  end_symmetric x _ a b := by
    simp only [LinearMap.sum_apply, LinearMap.compl₁₂_apply]
    exact Finset.sum_congr rfl fun i _ => O.pairing.symm x _ _
  end_continuous a b := by
    simp only [LinearMap.sum_apply, LinearMap.compl₁₂_apply]
    exact continuous_const.mul (continuous_finsetSum _ (fun i _ => O.pairing.continuous (L i a) (L i b)))
  constant := max 1 ((Fintype.card J : ℝ) * O.constant * max 1 B)
  one_le_constant := le_max_left ..
  compare x _ a := by
    let N : ℝ := Fintype.card J
    have hn : 0 ≤ N := Nat.cast_nonneg _
    have hK : 0 ≤ O.constant := zero_le_one.trans O.one_le_constant
    have hupper : ∑ i, O.pairing.pairing x (L i a) (L i a) ≤ (N * O.constant * max 1 B) * P.pairing x a a := by
      calc
        _ ≤ ∑ _ : J, O.constant * (max 1 B * P.pairing x a a) := by
          apply Finset.sum_le_sum
          intro i _
          exact (O.pairing_bounds x (L i a)).1.trans (mul_le_mul_of_nonneg_left
            ((hu i x a).trans (mul_le_mul_of_nonneg_right (le_max_right ..) (P.nonneg x a))) hK)
        _ = _ := by simp [N]; ring
    have hlow := P.finite_reconstruction x (fun i => L i a)
    rw [hL] at hlow
    have hsum : ∑ i, P.pairing x (L i a) (L i a) ≤
        O.constant * ∑ i, O.pairing.pairing x (L i a) (L i a) := by
      rw [Finset.mul_sum]
      exact Finset.sum_le_sum fun i _ => (O.pairing_bounds x (L i a)).2
    simp only [LinearMap.sum_apply, LinearMap.compl₁₂_apply]
    refine ⟨hupper.trans (mul_le_mul_of_nonneg_right (le_max_right ..) (P.nonneg x a)), ?_⟩
    apply (hlow.trans (mul_le_mul_of_nonneg_left hsum hn)).trans
    rw [← mul_assoc]
    apply mul_le_mul_of_nonneg_right _ (Finset.sum_nonneg fun i _ => O.pairing.nonneg x _)
    exact (le_mul_of_one_le_right (mul_nonneg hn hK) (le_max_left 1 B)).trans (le_max_right ..)
end Reconstruction

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} (e : MarkedEndRadius I C) (g : SmoothRiemannianMetric I M)

def markedLocalizedPotential (χ : C^∞⟮I, poleOpen p; ℝ⟯) :
    poleGaugeTests I (p := p) →ₗ[ℝ] poleGaugeTests I (p := p) where
  toFun a := ⟨polePotentialMul χ χ.contMDiff a.val, by
    apply (mem_poleGaugeTests I _).mpr
    apply ((mem_poleGaugeTests I _).mp a.property).of_isClosed_subset isClosed_closure
    apply closure_mono
    intro x hx
    change a.val x ≠ 0
    intro hz
    apply hx
    change χ x • a.val x = 0
    rw [hz, smul_zero]⟩
  map_add' a b := by
    apply Subtype.ext
    apply ContMDiffSection.ext
    intro x
    exact smul_add (χ x) (a.val x) (b.val x)
  map_smul' c a := by
    apply Subtype.ext
    apply ContMDiffSection.ext
    intro x
    exact smul_comm (χ x) c (a.val x)

omit [I.Boundaryless] in
theorem markedLocalizedPotential_sum {J : Type*} [Fintype J]
    (χ : SmoothPartitionOfUnity J I (poleOpen p) univ) (a : poleGaugeTests I (p := p)) :
    ∑ i, markedLocalizedPotential (χ i) a = a := by
  classical
  let eval (x : poleOpen p) : poleGaugeTests I (p := p) →ₗ[ℝ] (TangentSpace I x [⋀^Fin 1]→L[ℝ] ℝ) :=
    { toFun := fun t => t.val x, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
  apply Subtype.ext
  apply ContMDiffSection.ext
  intro x
  change eval x (∑ i, markedLocalizedPotential (χ i) a) = eval x a
  rw [map_sum]
  change ∑ i, χ i x • a.val x = a.val x
  rw [← Finset.sum_smul, ← finsum_eq_sum_of_fintype, χ.sum_eq_one (mem_univ x), one_smul]

local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
local notation "∇ₑ" => leviCivitaConnectionOfMetric (I := I) hₑ

/-- The scaled physical squared norm of a partition derivative, measured in
the original metric at the point. -/
def markedCutoffDerivativeEnergy (χ : C^∞⟮I, poleOpen p; ℝ⟯) (x : poleOpen p) : ℝ :=
  ∑ j, (e.radius x * (show ℝ from mfderiv I 𝓘(ℝ) χ x (normalBasis hₑ x j)))^2

omit [I.Boundaryless] in
private theorem inner_add_self_bound (x : poleOpen p) (u v : TangentSpace I x) :
    (hₑ).inner x (u+v) (u+v) ≤ 2*(hₑ).inner x u u + 2*(hₑ).inner x v v := by
  have hp := metric_inner_self_nonneg hₑ x (u-v)
  simp only [map_sub, _root_.sub_apply] at hp
  simp only [map_add, _root_.add_apply]
  linarith

omit [I.Boundaryless] in
/-- Both weight slots are used in bounding the derivative of the localized
test. The derivative of the cutoff carries exactly one power of radius. -/
theorem markedLocalizedPotential_energy_bound (χ : C^∞⟮I, poleOpen p; ℝ⟯)
    (δ : ℝ) (x : poleOpen p) (a : poleGaugeTests I (p := p)) (hc : 0 ≤ χ x) (hc' : χ x ≤ 1)
    {B : ℝ} (hb : 0 ≤ B) (hB : markedCutoffDerivativeEnergy e g χ x ≤ B) :
    poleGaugeSobolevIntegrand I e g δ (markedLocalizedPotential χ a).val (markedLocalizedPotential χ a).val x ≤
      (2+2*B) * poleGaugeSobolevIntegrand I e g δ a.val a.val x := by
  let A := polePotentialSharp I hₑ a.val
  let ξ : TangentSpace I x →L[ℝ] ℝ := mfderiv I 𝓘(ℝ) χ x
  let c := χ x
  let r := e.radius x
  let V := (hₑ).inner x (A x) (A x)
  let T := fun j => ∇ₑ A x (normalBasis hₑ x j)
  let E := ∑ j, (hₑ).inner x (T j) (T j)
  let w := r ^ (-4 : ℝ) * (r ^ (-δ)) ^ 2
  have hraise := polePotentialSharp_mul hₑ χ χ.contMDiff a.val
  have hraise' : polePotentialSharp I hₑ (markedLocalizedPotential χ a).val = (⇑χ) • A := hraise
  have hprod (v : TangentSpace I x) :
      ∇ₑ ((⇑χ) • A) x v = c • ∇ₑ A x v + ξ v • A x := by
    have hp := ∇ₑ.isCovariantDerivativeOnUniv.leibniz
      (((contMDiff_polePotentialSharp I hₑ a.val) x).mdifferentiableAt (by simp))
      (χ.contMDiff.mdifferentiableAt (by simp) (x := x))
    have hh := DFunLike.congr_fun hp v
    change ∇ₑ ((⇑χ) • A) x v = c • ∇ₑ A x v + mvfderiv I χ x v • A x at hh
    rwa [mvfderiv_real_eq_mfderiv] at hh
  have hV : 0 ≤ V := metric_inner_self_nonneg hₑ x _
  have hE : 0 ≤ E := Finset.sum_nonneg fun j _ => metric_inner_self_nonneg hₑ x _
  have hw : 0 ≤ w := mul_nonneg (Real.rpow_nonneg (e.positive x).le _) (sq_nonneg _)
  have hr : 0 < r := e.positive x
  have hweight : r^(-4:ℝ)*(r^(-(δ-1)))^2 = w*r^2 := by
    rw [show -(δ-1) = -δ+1 by ring, Real.rpow_add hr, Real.rpow_one]
    dsimp [w]; ring
  have hs (k : ℝ) (v : TangentSpace I x) : (hₑ).inner x (k • v) (k • v) = k^2*(hₑ).inner x v v := by
    simp only [map_smul, _root_.smul_apply, smul_eq_mul]
    ring
  have hsum : ∑ j, r^2 * (hₑ).inner x (∇ₑ ((⇑χ) • A) x (normalBasis hₑ x j))
      (∇ₑ ((⇑χ) • A) x (normalBasis hₑ x j)) ≤ 2*c^2*r^2*E + 2*V*B := by
    calc
      _ ≤ ∑ j, (2*c^2*r^2 * (hₑ).inner x (T j) (T j) + 2*V*(r*ξ (normalBasis hₑ x j))^2) := by
        apply Finset.sum_le_sum
        intro j _
        rw [hprod]
        apply (mul_le_mul_of_nonneg_left (inner_add_self_bound e g x _ _) (sq_nonneg r)).trans_eq
        rw [hs, hs]
        dsimp only [T,V]; ring
      _ = 2*c^2*r^2*E + 2*V*markedCutoffDerivativeEnergy e g χ x := by
        rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
        rfl
      _ ≤ _ := add_le_add le_rfl (mul_le_mul_of_nonneg_left hB (show 0 ≤ 2*V by positivity))
  have hc2 : c^2 ≤ 1 := by nlinarith [mul_nonneg hc (sub_nonneg.mpr hc')]
  unfold poleGaugeSobolevIntegrand
  dsimp only
  rw [hraise']
  change w * (hₑ).inner x (c • A x) (c • A x) +
      (r^(-4:ℝ)*(r^(-(δ-1)))^2) * (∑ j, _) ≤ (2+2*B)*(w*V + (r^(-4:ℝ)*(r^(-(δ-1)))^2)*E)
  rw [hs, hweight, mul_assoc w (r^2), Finset.mul_sum]
  have hk := mul_le_mul_of_nonneg_left hsum hw
  change w * (c^2*V) + _ ≤ _
  nlinarith [mul_nonneg (mul_nonneg hw hV) (sub_nonneg.mpr hc2),
    mul_nonneg (mul_nonneg (mul_nonneg hw (sq_nonneg r)) hE) (sub_nonneg.mpr hc2),
    mul_nonneg (mul_nonneg (mul_nonneg hw (sq_nonneg r)) hE) hb, mul_nonneg hw hV]

variable {J : Type*} [Fintype J] (χ : SmoothPartitionOfUnity J I (poleOpen p) univ)

/-- Complete the sum of the actual differentiated local tests in a marked
source norm. The two-sided comparison keeps all global overlap constraints. -/
def markedDifferentiatedSource (δ : ℝ)
    (O : OverlapTestPairing (poleGaugePotentialPairing I e g δ)) {B : ℝ} (hB : 0 ≤ B)
    (hχ : ∀ i x, markedCutoffDerivativeEnergy e g (χ i) x ≤ B) :
    OverlapTestPairing (poleGaugePotentialPairing I e g δ) :=
  finiteLocalizedOverlap _ O (fun i => markedLocalizedPotential (χ i)) (markedLocalizedPotential_sum χ)
    (2+2*B) (fun i x a => by
      simpa only [poleGaugePotentialPairing_eq] using markedLocalizedPotential_energy_bound e g
        (χ i) δ x a (χ.nonneg i x) (χ.le_one i x) hB (hχ i x))

omit [I.Boundaryless] in
theorem markedDifferentiatedSource_pairing (δ : ℝ)
    (O : OverlapTestPairing (poleGaugePotentialPairing I e g δ)) {B : ℝ} (hB : 0 ≤ B)
    (hχ : ∀ i x, markedCutoffDerivativeEnergy e g (χ i) x ≤ B) (x : poleOpen p)
    (a b : poleGaugeTests I (p := p)) :
    (markedDifferentiatedSource e g χ δ O hB hχ).pairing.pairing x a b =
      ∑ i, O.pairing.pairing x (markedLocalizedPotential (χ i) a) (markedLocalizedPotential (χ i) b) := by
  rw [OverlapTestPairing.pairing_apply]
  simp only [markedDifferentiatedSource, finiteLocalizedOverlap, sub_self, zero_mul,
    one_mul, zero_add, LinearMap.sum_apply, LinearMap.compl₁₂_apply]

/-- On the physical core every summand is the actual covariant-coordinate
energy of a localized global test in any chart containing the point. -/
theorem markedDifferentiatedSource_core (δ : ℝ) (c : poleOpen p) {x : PoleModel}
    (hx : x ∈ (extChartAt I c).target)
    (O : OverlapTestPairing (poleGaugePotentialPairing I e g δ))
    (hO : O.cutoff ((extChartAt I c).symm x) = 0) {B : ℝ} (hB : 0 ≤ B)
    (hχ : ∀ i x, markedCutoffDerivativeEnergy e g (χ i) x ≤ B)
    (a : poleGaugeTests I (p := p)) :
    (markedDifferentiatedSource e g χ δ O hB hχ).pairing.pairing ((extChartAt I c).symm x) a a =
      ∑ i, coreCoordinateSourceEnergy e g δ (markedLocalizedPotential (χ i) a).val c x := by
  rw [markedDifferentiatedSource_pairing]
  apply Finset.sum_congr rfl
  intro i _
  rw [OverlapTestPairing.pairing_apply, hO, sub_zero, one_mul, zero_mul, add_zero,
    coreCoordinateSourceEnergy_eq e g δ _ c hx, poleGaugePotentialPairing_eq]

omit [I.Boundaryless] in
/-- On the entire far cylinder the order-one density consists of the four
localized value coefficients and the sixteen actual scaled partial
derivatives of those localized coefficients. -/
theorem markedDifferentiatedSource_far (δ : ℝ) (A : MarkedCartesianAtlas C e g)
    (O : OverlapTestPairing (poleGaugePotentialPairing I e g δ))
    (hO : IsMarkedProductNorm A O (A.sourceEndPairing δ)) {B : ℝ} (hB : 0 ≤ B)
    (hχ : ∀ i x, markedCutoffDerivativeEnergy e g (χ i) x ≤ B) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ a : poleGaugeTests I (p := p),
      (markedDifferentiatedSource e g χ δ O hB hχ).pairing.pairing (A.param x) a a =
        ∑ i, MarkedCartesianAtlas.sourceDensity (g := g) (C := C) δ x *
          ((∑ j, ((χ i) (A.param x) * A.potentialValue a.val x j)^2) +
            ∑ ij : Fin 4 × Fin 4, (‖x‖ * fderiv ℝ
              (fun y => (χ i) (A.param y) * A.potentialValue a.val y ij.2) x (EuclideanSpace.single ij.1 1))^2) := by
  filter_upwards [hO.far_pairing, Filter.Eventually.comap (eventually_gt_atTop A.R) (fun x : PoleModel => ‖x‖)] with x hx hr
  intro a
  rw [markedDifferentiatedSource_pairing]
  apply Finset.sum_congr rfl
  intro i _
  rw [hx, A.sourceEndPairing_apply δ (A.source_mem x hr)]
  simp only [sq]
  rfl

end SmoothPoincare.MasterTwo
