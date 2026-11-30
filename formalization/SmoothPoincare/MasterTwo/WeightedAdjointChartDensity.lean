import SmoothPoincare.MasterTwo.WeightedComplexFormalAdjoint

/-! # Compact and cylindrical coordinates of the same target dual density
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602. Coordinates on compact patches use the chart Haar density.
On the cylinder the signed readout uses polar area times log-radius measure. -/
noncomputable section
open DifferentialGeometry DifferentialGeometry.Integral.Measure MeasureTheory Filter Set
open scoped Manifold ContDiff Topology Matrix
namespace SmoothPoincare.MasterTwo

private theorem gramSquare_energy (B : Matrix (Fin 3) (Fin 3) ℝ) (v : Fin 3 → ℝ) :
    cartesianContraction (B.transpose * B) v = cartesianEnergy (B.mulVec v) := by
  have contract (T : Matrix (Fin 3) (Fin 3) ℝ) :
      cartesianContraction T v = dotProduct v (T.mulVec v) := by
    simp only [cartesianContraction, Matrix.mulVec, dotProduct, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [contract, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose]
  simp [cartesianEnergy,dotProduct,sq]

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  (d : RiemannianHodgeContract I g ν p s)
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
local notation "X" => poleOpen p
local notation "μ" => poleGaugeVolume I e g
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor

/-- The full Gram multiplier and its inverse preserve the weighted L² scale
up to uniform constants. One exterior works for every weight and every coefficient. -/
theorem markedProductAdjoint_weighted_bounds [T2Space (TangentBundle I M)]
    (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ (δ f : ℝ) (b : Fin 3 → ℝ),
      let w := markedProductAdjointField (invertedCartesianGram g C x) ‖x‖ f b
      let P := (‖x‖ ^ (-endAdjointWeight δ))^2 * (f^2 + cartesianEnergy b)
      let W := (‖x‖ ^ δ)^2 * (w.1^2 + cartesianEnergy w.2)
      P / 8 ≤ W ∧ W ≤ 8 * P := by
  let B : PoleModel → Matrix (Fin 3) (Fin 3) ℝ := fun x => cartesianNegativeTargetGram (invertedCartesianGram g C x)
  have hb : Tendsto B poleCoordinateInfinity (𝓝 1) :=
    tendsto_pi_nhds.mpr fun i => tendsto_pi_nhds.mpr fun j => by
      simpa only [Matrix.one_apply] using markedNegativeTargetGram_tendsto g C F hn ho i j
  have hc : Tendsto (fun x => (B x).transpose * B x) poleCoordinateInfinity (𝓝 1) := by
    simpa using (continuous_id.matrix_transpose.continuousAt.tendsto.comp hb).mul hb
  have he := cartesianNearIdentityContraction (fun x => (B x).transpose * B x) (fun i j => by
    simpa only [Matrix.one_apply] using (tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hc i) j))
  obtain ⟨_,_,hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  filter_upwards [he,hρ,Filter.Eventually.comap (eventually_gt_atTop (0 : ℝ)) (fun x : PoleModel => ‖x‖)]
    with x hx hρ xpos
  intro δ f b
  dsimp only
  let ρ := cartesianVolumeRatio (invertedCartesianGram g C x)
  have hρl : (1/2 : ℝ) ≤ ρ := hρ.1
  have hρu : ρ ≤ 2 := hρ.2.1
  have lo := (hx b).1
  have hi := (hx b).2
  rw [gramSquare_energy] at lo hi
  let m := ‖x‖ ^ (-endAdjointWeight δ)
  have heq : (‖x‖ ^ δ)^2 * ((markedProductAdjointField (invertedCartesianGram g C x) ‖x‖ f b).1^2 +
      cartesianEnergy (markedProductAdjointField (invertedCartesianGram g C x) ‖x‖ f b).2) =
      m^2 * (ρ^2 * (f^2 + cartesianEnergy ((B x).mulVec b))) := by
    have hsc (t : ℝ) (c : Fin 3 → ℝ) : cartesianEnergy (fun i => t * c i) = t^2 * cartesianEnergy c := by
      simp [cartesianEnergy, mul_pow, Finset.mul_sum]
    change _ * ((ρ * ‖x‖^3 * f)^2 + cartesianEnergy (fun i => (ρ * ‖x‖^3) * (B x).mulVec b i)) = _
    rw [hsc, show m = ‖x‖ ^ δ * ‖x‖^3 from (markedProductAdjointField_weight δ _ xpos).symm]
    ring
  rw [heq]
  have nn : 0 ≤ cartesianEnergy b := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have nn' : 0 ≤ cartesianEnergy ((B x).mulVec b) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have h₁ : (1/2:ℝ)^2 ≤ ρ^2 := pow_le_pow_left₀ (by norm_num) hρl 2
  have h₂ : ρ^2 ≤ 2^2 := pow_le_pow_left₀ (by linarith) hρu 2
  have l := mul_le_mul h₁ (show (f^2 + cartesianEnergy b)/2 ≤ f^2 + cartesianEnergy ((B x).mulVec b) by nlinarith [sq_nonneg f]) (by positivity) (sq_nonneg _)
  have u := mul_le_mul h₂ (show f^2 + cartesianEnergy ((B x).mulVec b) ≤ 2*(f^2 + cartesianEnergy b) by nlinarith [sq_nonneg f]) (by positivity) (by norm_num)
  change m^2 * _ / 8 ≤ _ ∧ _ ≤ 8*(m^2 * _)
  constructor <;> nlinarith [mul_le_mul_of_nonneg_left l (sq_nonneg m), mul_le_mul_of_nonneg_left u (sq_nonneg m)]

/-- The reciprocal density and inverse signed Gram give a two-sided inverse
on one exterior, chosen before the real weight. -/
theorem eventually_productAdjoint_inverse [T2Space (TangentBundle I M)]
    (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) :
    ∀ᶠ x in poleCoordinateInfinity,
      let Q := invertedCartesianGram g C x
      let G : Matrix (Fin 3) (Fin 3) ℝ := cartesianNegativeTargetGram Q
      let k := cartesianVolumeRatio Q * ‖x‖^3
      let push := fun u : ℝ × (Fin 3 → ℝ) => markedProductAdjointField Q ‖x‖ u.1 u.2
      let pull := fun w : ℝ × (Fin 3 → ℝ) => (k⁻¹*w.1, k⁻¹ • G⁻¹.mulVec w.2)
      Function.LeftInverse pull push ∧ Function.RightInverse pull push := by
  let B : PoleModel → Matrix (Fin 3) (Fin 3) ℝ := fun x => cartesianNegativeTargetGram (invertedCartesianGram g C x)
  have hb : Tendsto B poleCoordinateInfinity (𝓝 1) :=
    tendsto_pi_nhds.mpr fun i => tendsto_pi_nhds.mpr fun j => by
      simpa only [Matrix.one_apply] using markedNegativeTargetGram_tendsto g C F hn ho i j
  have hd : Tendsto (fun x => (B x).det) poleCoordinateInfinity (𝓝 1) := by
    simpa only [id_eq,Function.comp_def,Matrix.det_one] using continuous_id.matrix_det.continuousAt.tendsto.comp hb
  obtain ⟨_,_,hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  filter_upwards [hd.eventually_ne (by norm_num : (1:ℝ) ≠ 0),hρ,
    Filter.Eventually.comap (eventually_gt_atTop (0 : ℝ)) (fun x : PoleModel => ‖x‖)] with x hx hρ hr
  let k := cartesianVolumeRatio (invertedCartesianGram g C x) * ‖x‖^3
  have hk : k ≠ 0 := mul_ne_zero (ne_of_gt ((by norm_num : (0:ℝ)<1/2).trans_le hρ.1)) (pow_ne_zero _ hr.ne')
  have hu : IsUnit (B x).det := isUnit_iff_ne_zero.mpr hx
  constructor
  · rintro ⟨f,b⟩
    change (k⁻¹*(k*f),k⁻¹ • (B x)⁻¹.mulVec (k • (B x).mulVec b)) = _
    rw [Matrix.mulVec_smul,Matrix.mulVec_mulVec,Matrix.nonsing_inv_mul _ hu,Matrix.one_mulVec,
      smul_smul,inv_mul_cancel₀ hk,one_smul,inv_mul_cancel_left₀ hk]
  · rintro ⟨f,b⟩
    change (k*(k⁻¹*f),k • (B x).mulVec (k⁻¹ • (B x)⁻¹.mulVec b)) = _
    rw [Matrix.mulVec_smul,Matrix.mulVec_mulVec,Matrix.mul_nonsing_inv _ hu,Matrix.one_mulVec,
      smul_smul,mul_inv_cancel₀ hk,one_smul,mul_inv_cancel_left₀ hk]

/-- A target dual in coordinates relative to the chart's Haar measure. Its
three nonscalar entries pair the physical field with the smooth frame columns. -/
def markedCoreAdjointDensity (e : MarkedEndRadius I C) (c : X) (b : Fin 3 → DifferentialForm I X 2)
    (x : X) (f : ℝ) (β : PoleTwoForm) : ℝ × (Fin 3 → ℝ) :=
  let k := chartDensity (poleEndMetric I g p e.logFactor e.smooth_logFactor) c x / e.radius x
  (k*f, fun i => k * ((d.scale x.val).conformal (e.logFactor x)).formMetric (b i x) β)

omit [I.Boundaryless] in
/-- The reconstructed global test pairs with this density in every compact
chart. The absolute chart Jacobian is the sole change in the base density. -/
theorem markedCoreAdjointDensity_pair (e : MarkedEndRadius I C) (c : X)
    (b : Fin 3 → DifferentialForm I X 2) (u : poleGaugeTargetTests I d) (f : X → ℝ)
    (β : X → PoleTwoForm) (x : X) (a : Fin 3 → ℝ)
    (ha : ∑ j, a j • (b j x : PoleTwoForm) = u.val.2 x) :
    let w := markedCoreAdjointDensity d e c b x (f x) (β x)
    u.val.1 x * w.1 + ∑ j, a j * w.2 j = chartDensity (poleEndMetric I g p e.logFactor e.smooth_logFactor) c x * markedAdjointCurrent d e u f β x := by
  let B := ((d.scale x.val).conformal (e.logFactor x)).formMetric.toContinuousLinearMap
  let V : Fin 3 → PoleTwoForm := fun j => b j x
  have hsum : B (u.val.2 x : PoleTwoForm) (β x) = ∑ j, a j * B (V j) (β x) := by
    calc
      _ = B (∑ j, a j • V j) (β x) := congrArg (fun v : PoleTwoForm => B v (β x)) ha.symm
      _ = _ := by simp only [map_sum, _root_.sum_apply, map_smul, _root_.smul_apply,smul_eq_mul]
  let k := chartDensity (poleEndMetric I g p e.logFactor e.smooth_logFactor) c x
  change _ * (k / e.radius x * f x) + ∑ j, a j * (k / e.radius x * B (V j) (β x)) =
    k * ((e.radius x)⁻¹ * (u.val.1 x * f x + B (u.val.2 x : PoleTwoForm) (β x)))
  rw [hsum]
  simp only [mul_add, Finset.mul_sum, div_eq_mul_inv]
  apply congrArg₂ (· + ·)
  · ring
  · exact Finset.sum_congr rfl fun j _ => by ring

/-- Signed current in each actual core patch, on every measurable subset
of its supported chart. Testing both signs recovers the ordinary signed
integral whenever the represented test is integrable. -/
theorem MarkedFiniteAtlasNorms.coreAdjointCurrent_chart [SigmaCompactSpace X]
    {A : MarkedCartesianAtlas C e g} (N : MarkedFiniteAtlasNorms d A) (i : N.core.centers) :
    let c := extChartAt I (i : X)
    let K := tsupport (N.cutoff (.inl i))
    ∃ b : Fin 3 → DifferentialForm I X 2, ∀ S : Set PoleModel, MeasurableSet S → S ⊆ c '' K →
      ∀ (u : poleGaugeTargetTests I d) (f : X → ℝ) (β : X → PoleTwoForm) (sign : ℝ),
      (∫⁻ q in c.symm '' S, ENNReal.ofReal (sign * markedAdjointCurrent d e u f β q) ∂μ) =
      ∫⁻ y in S, let x := c.symm y
        let a := markedCoreProjectedRead d e b u.val.2 x
        let w := markedCoreAdjointDensity d e i b x (f x) (β x)
        ENNReal.ofReal (sign * (u.val.1 x * w.1 + ∑ j, a j * w.2 j)) ∂modelHaar := by
  let K := tsupport (N.cutoff (.inl i))
  let c := extChartAt I (i : X)
  have hK : IsCompact K := (N.coreSupport i).1
  have hsrc : K ⊆ c.source := by simpa [c] using (N.coreSupport i).2
  obtain ⟨U,_,hk,_,b,_,_,hframe⟩ := exists_markedCoreProjectedFrame d e i hK.isClosed hsrc
  refine ⟨b,?_⟩
  intro S hS hSK u f β sign
  have ht : S ⊆ c.target := fun _ hy => by
    obtain ⟨q,hq,rfl⟩ := hSK hy
    exact c.map_source (hsrc hq)
  refine (riemVol_param_lint hₑ (PartialDiffeomorph.extChartAt I 1 (i : X)).symm
    (fun q => ENNReal.ofReal (sign * markedAdjointCurrent d e u f β q)) hS ht).trans ?_
  apply setLIntegral_congr_fun hS
  intro y hy
  dsimp only
  rw [paramDensity_extChartAt_symm hₑ (i : X) (ht hy)]
  obtain ⟨q,hq,rfl⟩ := hSK hy
  change ENNReal.ofReal (chartDensity hₑ (i : X) (c.symm (c q))) * _ = _
  simp only [c.left_inv (hsrc hq)]
  obtain ⟨E,hE⟩ := hframe q (hk hq)
  have hneg := ((d.scale q.val).conformal (e.logFactor q)).mem_negativeForms (u.val.2 q)
  have hu : (u.val.2 q : PoleTwoForm) ∈ ((d.scale q.val).conformal (e.logFactor q)).negativeForms := by
    apply hneg.mpr
    rw [PoleFibreScale.conformal_formStar]
    exact ((mem_poleGaugeTargetTests I d u.val).mp u.property).2 q
  have hrec := markedCoreProjectedRead_reconstructs d e b u.val.2 q E hE hu
  have hden : 0 < chartDensity hₑ (i : X) q := chartDensity_pos hₑ (i : X) ((N.coreSupport i).2 hq)
  have h₁ : (extChartAt I (i : X)).symm (extChartAt I (i : X) q) = q := c.left_inv (hsrc hq)
  have h₂ : (PartialDiffeomorph.extChartAt I 1 (i : X)).symm (extChartAt I (i : X) q) = q := h₁
  simp only [h₁,h₂]
  change ENNReal.ofReal (chartDensity hₑ (i : X) q) *
    ENNReal.ofReal (sign * markedAdjointCurrent d e u f β q) = _
  rw [← ENNReal.ofReal_mul hden.le]
  change _ = ENNReal.ofReal (sign * (u.val.1 q * _ + ∑ j, markedCoreProjectedRead d e b u.val.2 q j * _))
  rw [markedCoreAdjointDensity_pair d e i b u f β q _ hrec, mul_left_comm]

end SmoothPoincare.MasterTwo
