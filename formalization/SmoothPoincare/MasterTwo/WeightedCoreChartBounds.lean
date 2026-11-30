import SmoothPoincare.MasterTwo.WeightedCoreChartJet
import SmoothPoincare.MasterTwo.WeightedSmoothNegativeFrame
import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.InnerProductSpace.GramMatrix

/-! # Uniform compact-core comparison with the ordinary first partial derivatives
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 5d8c849. Compactness is used in the product of the supported chart
piece and the unit sphere of all twenty independent first-jet components. -/
noncomputable section
open DifferentialGeometry DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
  DifferentialGeometry.Analysis Filter Set Matrix Metric
open scoped Manifold ContDiff Topology Matrix Kronecker
namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} (e : MarkedEndRadius I C) (g : SmoothRiemannianMetric I M)
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor
abbrev CoreJetArray := EuclideanSpace ℝ (Fin 4 ⊕ (Fin 4 × Fin 4))

private theorem frameGram_positive (c : poleOpen p) {x : PoleModel} (hx : x ∈ (extChartAt I c).target) :
    (Matrix.of (parametricCartesianGram hₑ (PartialDiffeomorph.extChartAt I ∞ c).symm x)).PosDef := by
  let Φ := (PartialDiffeomorph.extChartAt I ∞ c).symm
  let b := parametricCartesianBasis Φ (show x ∈ Φ.source from hx)
  let N := (euclideanNormalFrame hₑ (Φ x)).symm
  let v := fun i => N (b i)
  have hi : LinearIndependent ℝ v := b.linearIndependent.map' N.toLinearMap
    (LinearMap.ker_eq_bot_of_injective N.injective)
  have he : Matrix.of (parametricCartesianGram hₑ Φ x) = Matrix.gram ℝ v := by
    ext i j
    change (hₑ).inner (Φ x) (parametricCartesianVector Φ x i) (parametricCartesianVector Φ x j) =
      inner ℝ (N (b i)) (N (b j))
    rw [← euclideanNormalFrame_inner hₑ (Φ x)]
    simp only [N, ContinuousLinearEquiv.apply_symm_apply, b, parametricCartesianBasis_apply]
  rw [he]
  exact Matrix.posDef_gram_of_linearIndependent hi

private theorem contract_dot {ι : Type*} [Fintype ι] (Q : Matrix ι ι ℝ) (v : ι → ℝ) :
    cartesianContraction Q v = star v ⬝ᵥ Q.mulVec v := by
  simp only [cartesianContraction, dotProduct, mulVec, Pi.star_apply, star_trivial,
    Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  exact Finset.sum_congr rfl fun j _ => by ring

/-- Quadratic energy on a free twenty-component chart jet. The corrected
derivative is obtained by subtracting Γ times its value component. -/
def coreJetQuadratic (c : poleOpen p) (δ : ℝ) (x : PoleModel) (v : CoreJetArray) : ℝ :=
  let Φ := (PartialDiffeomorph.extChartAt I ∞ c).symm
  let G := parametricCartesianGram hₑ Φ
  let Q := cartesianCometric (G x)
  let r := e.radius (Φ x)
  let u := fun j => v (.inl j)
  let J := fun ij : Fin 4 × Fin 4 => v (.inr ij) -
    ∑ l, parametricCartesianChristoffel G x l ij.1 ij.2 * u l
  r ^ (-4 : ℝ) * (r ^ (-δ))^2 * cartesianContraction Q u +
    r ^ (-4 : ℝ) * (r ^ (-(δ-1)))^2 * cartesianContraction (fun i j : Fin 4 × Fin 4 => Q i.1 j.1 * Q i.2 j.2) J

private theorem coreJetQuadratic_pos (c : poleOpen p) (δ : ℝ) {x : PoleModel}
    (hx : x ∈ (extChartAt I c).target) {v : CoreJetArray} (hv : v ≠ 0) :
    0 < coreJetQuadratic e g c δ x v := by
  let Φ := (PartialDiffeomorph.extChartAt I ∞ c).symm
  let G := parametricCartesianGram hₑ Φ
  let Q : Matrix (Fin 4) (Fin 4) ℝ := (Matrix.of (G x))⁻¹
  let u := fun j => v (Sum.inl j)
  let J := fun ij : Fin 4 × Fin 4 => v (.inr ij) - ∑ l, parametricCartesianChristoffel G x l ij.1 ij.2 * u l
  have hQ : Q.PosDef := (frameGram_positive e g c hx).inv
  have hQQ := hQ.kronecker hQ
  let r := e.radius (Φ x)
  have hr : 0 < r := e.positive _
  change 0 < r^(-4:ℝ)*(r^(-δ))^2*cartesianContraction Q u +
    r^(-4:ℝ)*(r^(-(δ-1)))^2*cartesianContraction (Q ⊗ₖ Q) J
  rw [contract_dot, contract_dot]
  by_cases hu : u = 0
  · have hJ : J ≠ 0 := by
      intro hz
      apply hv
      ext k
      cases k with
      | inl k => exact congrFun hu k
      | inr k =>
        have he := congrFun hz k
        simpa [J, hu] using he
    have hpos := hQQ.dotProduct_mulVec_pos hJ
    rw [hu]
    simp only [star_zero, zero_dotProduct, mul_zero, zero_add]
    positivity
  · have hpos := hQ.dotProduct_mulVec_pos hu
    have hnn := hQQ.posSemidef.dotProduct_mulVec_nonneg J
    positivity

private theorem coreJetQuadratic_smul (c : poleOpen p) (δ : ℝ) (x : PoleModel) (t : ℝ) (v : CoreJetArray) :
    coreJetQuadratic e g c δ x (t • v) = t^2 * coreJetQuadratic e g c δ x v := by
  let G := parametricCartesianGram hₑ (PartialDiffeomorph.extChartAt I ∞ c).symm
  let u := fun j => v (Sum.inl j)
  have hJ (ij : Fin 4 × Fin 4) : t * v (.inr ij) - ∑ l, parametricCartesianChristoffel G x l ij.1 ij.2 * (t*u l) =
      t*(v (.inr ij) - ∑ l, parametricCartesianChristoffel G x l ij.1 ij.2 * u l) := by
    rw [mul_sub, Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl
    intro l _
    ring
  have hc {ι : Type} [Fintype ι] (B : ι → ι → ℝ) (v : ι → ℝ) :
      cartesianContraction B (fun i => t*v i) = t^2 * cartesianContraction B v := by
    simp only [cartesianContraction, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    exact Finset.sum_congr rfl fun j _ => by ring
  unfold coreJetQuadratic
  dsimp only
  simp only [PiLp.smul_apply, smul_eq_mul]
  change _ * cartesianContraction _ (fun i => t*u i) +
    _ * cartesianContraction _ (fun ij => t * v (.inr ij) - ∑ l, parametricCartesianChristoffel G x l ij.1 ij.2 * (t*u l)) = _
  simp only [hJ]
  rw [hc _ u, hc _ (fun ij : Fin 4 × Fin 4 => v (.inr ij) - ∑ l,
    parametricCartesianChristoffel G x l ij.1 ij.2 * u l)]
  dsimp only [G,u]
  ring

private theorem coreJetQuadratic_continuousAt (c : poleOpen p) (δ : ℝ) {x : PoleModel}
    (hx : x ∈ (extChartAt I c).target) (v : CoreJetArray) :
    ContinuousAt (fun z : PoleModel × CoreJetArray => coreJetQuadratic e g c δ z.1 z.2) (x,v) := by
  let Φ := (PartialDiffeomorph.extChartAt I ∞ c).symm
  let G := parametricCartesianGram hₑ Φ
  have hx' : x ∈ Φ.source := hx
  have hG := contDiffAt_parametricCartesianGram Φ hₑ hx'
  have hQ (i j : Fin 4) : ContinuousAt (fun x => cartesianCometric (G x) i j) x := by
    have hdet := (frameGram_positive e g c hx).det_pos.ne'
    have hh : ContDiffAt ℝ ∞ (fun Q : PoleCartesianGram => cartesianCometric Q i j) (G x) :=
      contDiffAt_inv_of_entries _ (by intro k l; change ContDiff ℝ ∞ fun Q : PoleCartesianGram => Q k l; fun_prop)
        hdet i j
    exact (hh.comp x hG).continuousAt
  have hDG : ContinuousAt (fderiv ℝ G) x := (hG.fderiv_right (m := 0) (by simp)).continuousAt
  have hd (i j k : Fin 4) : ContinuousAt (fun y => fderiv ℝ G y (EuclideanSpace.single i 1) j k) x :=
    (continuous_apply k).continuousAt.comp ((continuous_apply j).continuousAt.comp (hDG.clm_apply continuousAt_const))
  have hΓ (l i j) : ContinuousAt (fun y => parametricCartesianChristoffel G y l i j) x := by
    apply continuousAt_const.mul
    apply tendsto_finsetSum
    intro k _
    exact (hQ l k).mul (((hd i j k).add (hd j i k)).sub (hd k i j))
  let pt := (x,v)
  have hQp (i j : Fin 4) : ContinuousAt (fun z : PoleModel × CoreJetArray => cartesianCometric (G z.1) i j) pt :=
    (hQ i j).tendsto.comp continuousAt_fst
  have hΓp (l i j : Fin 4) : ContinuousAt (fun z : PoleModel × CoreJetArray => parametricCartesianChristoffel G z.1 l i j) pt :=
    (hΓ l i j).tendsto.comp continuousAt_fst
  have hcoord (k) : ContinuousAt (fun z : PoleModel × CoreJetArray => z.2 k) pt :=
    (PiLp.continuous_apply 2 _ k).continuousAt.comp continuousAt_snd
  have hJ (ij : Fin 4 × Fin 4) : ContinuousAt (fun z : PoleModel × CoreJetArray =>
      z.2 (.inr ij) - ∑ l, parametricCartesianChristoffel G z.1 l ij.1 ij.2 * z.2 (.inl l)) pt :=
    (hcoord _).sub (tendsto_finsetSum _ fun l _ => (hΓp l ij.1 ij.2).tendsto.mul (hcoord (.inl l)))
  have hr : ContinuousAt (fun z : PoleModel × CoreJetArray => e.radius (Φ z.1)) pt :=
    e.smooth.continuous.continuousAt.comp (((Φ.contMDiffOn.contMDiffAt (Φ.open_source.mem_nhds hx')).continuousAt).comp continuousAt_fst)
  have hrp (t : ℝ) := hr.rpow (continuousAt_const (y := t)) (Or.inl (e.positive (Φ x)).ne')
  unfold coreJetQuadratic cartesianContraction
  dsimp only
  apply ContinuousAt.add
  · apply ((hrp (-4)).mul ((hrp (-δ)).pow 2)).mul
    exact tendsto_finsetSum _ fun i _ => tendsto_finsetSum _ fun j _ =>
      ((hQp i j).tendsto.mul (hcoord (.inl i))).mul (hcoord (.inl j))
  · apply ((hrp (-4)).mul ((hrp (-(δ-1))).pow 2)).mul
    exact tendsto_finsetSum _ fun i _ => tendsto_finsetSum _ fun j _ =>
      (((hQp i.1 j.1).tendsto.mul (hQp i.2 j.2)).mul (hJ i)).mul (hJ j)

/-- On every compact subset of the original chart target the physical
quadratic energy is uniformly equivalent to the ordinary uncorrected first
partial jet. Both constants are obtained from the metric and chart. -/
theorem coreJetQuadratic_compact_bounds (c : poleOpen p) (δ : ℝ) {K : Set PoleModel}
    (hK : IsCompact K) (hU : K ⊆ (extChartAt I c).target) :
    ∃ m > 0, ∃ b > 0, ∀ x ∈ K, ∀ v : CoreJetArray,
      m * ‖v‖^2 ≤ coreJetQuadratic e g c δ x v ∧ coreJetQuadratic e g c δ x v ≤ b * ‖v‖^2 := by
  classical
  by_cases hne : K.Nonempty
  · let S := sphere (0 : CoreJetArray) 1
    let E := fun z : PoleModel × CoreJetArray => coreJetQuadratic e g c δ z.1 z.2
    have hc : IsCompact (K ×ˢ S) := hK.prod (isCompact_sphere _ _)
    have hs : S.Nonempty := ⟨EuclideanSpace.single (.inl (0 : Fin 4)) 1, by simp [S]⟩
    have hcont : ContinuousOn E (K ×ˢ S) := fun z hz =>
      (coreJetQuadratic_continuousAt e g c δ (hU hz.1) z.2).continuousWithinAt
    obtain ⟨a,ha,hmin⟩ := hc.exists_isMinOn (hne.prod hs) hcont
    obtain ⟨b,hb,hmax⟩ := hc.exists_isMaxOn (hne.prod hs) hcont
    have pos (z : PoleModel × CoreJetArray) (hz : z ∈ K ×ˢ S) : 0 < E z := by
      apply coreJetQuadratic_pos e g c δ (hU hz.1)
      intro he
      have hz' := hz.2
      simp [S,he] at hz'
    refine ⟨E a,pos a ha,E b,pos b hb,fun x hx v => ?_⟩
    by_cases hv : v = 0
    · have h0 := coreJetQuadratic_smul e g c δ x 0 v
      simp only [zero_smul, zero_pow (by decide : 2 ≠ 0), zero_mul] at h0
      simp [hv,h0]
    · have hn := norm_pos_iff.mpr hv
      let w := ‖v‖⁻¹ • v
      have h : (x,w) ∈ K ×ˢ S := ⟨hx,by simp [S,w,norm_smul,hn.ne']⟩
      have hl := mul_le_mul_of_nonneg_right (hmin h) (sq_nonneg ‖v‖)
      have hu := mul_le_mul_of_nonneg_right (hmax h) (sq_nonneg ‖v‖)
      have heq : E (x,w) * ‖v‖^2 = E (x,v) := by
        change coreJetQuadratic e g c δ x (‖v‖⁻¹ • v) * ‖v‖^2 = _
        rw [coreJetQuadratic_smul]
        change _ = coreJetQuadratic e g c δ x v
        field_simp [hn.ne']
      rw [heq] at hl hu
      exact ⟨hl,hu⟩
  · exact ⟨1,zero_lt_one,1,zero_lt_one,fun x hx => (hne ⟨x,hx⟩).elim⟩

/-- The preceding comparison applies to the value and ordinary first partials
of every smooth potential, including the actual differentiated cutoff tests. -/
def coreOrdinaryJet (c : poleOpen p) (a : DifferentialForm I (poleOpen p) 1) (x : PoleModel) : CoreJetArray :=
  let Φ := (PartialDiffeomorph.extChartAt I ∞ c).symm
  let u := parametricCartesianCovector hₑ Φ (polePotentialSharp I hₑ a)
  WithLp.toLp 2 (Sum.elim (u x) (fun ij => fderiv ℝ (fun y => u y ij.2) x (EuclideanSpace.single ij.1 1)))

theorem coreOrdinaryJet_energy (c : poleOpen p) (δ : ℝ) (a : DifferentialForm I (poleOpen p) 1) {x : PoleModel}
    (hx : x ∈ (extChartAt I c).target) :
    coreJetQuadratic e g c δ x (coreOrdinaryJet e g c a x) =
      poleGaugeSobolevIntegrand I e g δ a a ((extChartAt I c).symm x) :=
  coreCoordinateSourceEnergy_eq e g δ a c hx
end SmoothPoincare.MasterTwo
