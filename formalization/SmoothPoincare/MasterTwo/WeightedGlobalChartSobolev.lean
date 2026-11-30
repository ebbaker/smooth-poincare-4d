import SmoothPoincare.MasterTwo.WeightedPaperSobolev

/-! # Global comparison with the ordinary coordinate Sobolev energy
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2369602. All integrals localize a single global test section. Densities
below are relative to physical volume, so that the core coordinates integrate
in chart Haar and the cylindrical coordinates in polar area times log-radius. -/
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

omit [I.Boundaryless] in
private theorem polar_on_exterior {q : X} (hq : q ∈ A.param '' {x | N.L < ‖x‖}) :
    let z := Real.log ‖A.param.symm q‖
    let θ := A.angularProjection q
    Real.exp z • (θ : PoleModel) = A.param.symm q ∧
      A.param (Real.exp z • (θ : PoleModel)) = q ∧ N.L < Real.exp z := by
  obtain ⟨x,hx,rfl⟩ := hq
  have hR := N.exterior.trans_lt hx
  have hpos := A.positive.trans hR
  have hn : ‖‖x‖⁻¹ • x‖ = 1 := by
    rw [norm_smul, Real.norm_of_nonneg (inv_nonneg.mpr hpos.le), inv_mul_cancel₀ hpos.ne']
  let θ : MarkedCrossSection := ⟨‖x‖⁻¹ • x,mem_sphere_zero_iff_norm.mpr hn⟩
  have he : Real.exp (Real.log ‖x‖) • (θ : PoleModel) = x := by
    change Real.exp (Real.log ‖x‖) • (‖x‖⁻¹ • x) = x
    rw [Real.exp_log hpos,smul_smul,mul_inv_cancel₀ hpos.ne',one_smul]
  have hθ := A.angularProjection_exp (Real.log ‖x‖) θ (by rwa [Real.exp_log hpos])
  rw [he] at hθ
  have hinv : A.param.symm.toPartialEquiv (A.param x) = x := A.param.left_inv (A.source_mem x hR)
  dsimp only
  rw [hinv, hθ, he, Real.exp_log hpos]
  exact ⟨rfl,rfl,hx⟩

omit [I.Boundaryless] in
/-- Even in the transition annulus the angular projection of the whole end
cutoff support lies in the compact support on which ordinary derivatives
and chart density have their uniform bounds. -/
theorem angularSupport (i : N.link.centers) {q : X} (hq : q ∈ tsupport (N.cutoff (.inr i))) :
    A.angularProjection q ∈ tsupport (N.link.partition i) := by
  let W := A.param '' {x | N.L < ‖x‖}
  have hW : IsOpen W := image_opens_isOpen A.param (U := ⟨_,isOpen_lt continuous_const continuous_norm⟩)
    (fun x hx => A.source_mem x (N.exterior.trans_lt hx))
  have hqW := ((N.endSupport i) hq).1
  by_contra hθ
  have hO := (isClosed_tsupport (N.link.partition i)).isOpen_compl.mem_nhds hθ
  have hπ := (A.angularProjection_smoothOn N.exterior).continuousOn.continuousAt (hW.mem_nhds hqW)
  apply ((notMem_tsupport_iff_eventuallyEq (f := (N.cutoff (.inr i) : X → ℝ))).mpr ?_) hq
  filter_upwards [hW.mem_nhds hqW,hπ hO] with q₁ hx hy
  obtain ⟨_,hpolar,hz⟩ := N.polar_on_exterior hx
  have h := N.stationary (Real.log ‖A.param.symm q₁‖) (A.angularProjection q₁) hz i
  rw [hpolar, image_eq_zero_of_notMem_tsupport hy, mul_zero] at h
  exact h

private def ordinaryCoreSourceDensity (i : N.core.centers) (q : X)
    (a : poleGaugeTests I (p := p)) : ℝ := by
  classical
  exact if q ∈ tsupport (N.cutoff (.inl i)) then
    let b := markedLocalizedPotential (N.cutoff (.inl i)) a
    ‖coreOrdinaryJet e g i b.val (extChartAt I (i : X) q)‖^2 / chartDensity hₑ (i : X) q else 0

private def ordinaryLinkSourceDensity (δ : ℝ) (i : N.link.centers) (q : X)
    (a : poleGaugeTests I (p := p)) : ℝ := by
  classical
  exact if q ∈ tsupport (N.cutoff (.inr i)) then
    let b := markedLocalizedPotential (N.cutoff (.inr i)) a
    let x := A.param.symm q
    let z := Real.log ‖x‖
    let θ := A.angularProjection q
    let c := extChartAt (𝓡 3) (i : MarkedCrossSection)
    MarkedCartesianAtlas.sourceDensity (g := g) (C := C) δ x *
      ((∑ j, (A.potentialValue b.val x j)^2) + ∑ j : Fin 4,
        ‖fderiv ℝ ((fun y => A.potentialValue b.val y j) ∘ markedLogChartMap i) (z,c θ)‖^2)
    else 0

/-- The test density with ordinary chart partials, after the actual
partition cutoff on each patch. It is integrated against physical volume. -/
def ordinarySourceDensity (δ : ℝ) (q : X) (a : poleGaugeTests I (p := p)) : ℝ :=
  (∑ i : N.core.centers, N.ordinaryCoreSourceDensity i q a) +
    ∑ i : N.link.centers, N.ordinaryLinkSourceDensity δ i q a

private theorem coreComparison (δ : ℝ) (i : N.core.centers) :
    ∃ m > 0, ∃ b > 0, ∀ q ∈ tsupport (N.cutoff (.inl i)), ∀ a : poleGaugeTests I (p := p),
      let u := markedLocalizedPotential (N.cutoff (.inl i)) a
      let raw := (poleGaugePotentialPairing I e g δ).pairing q u u
      let Q := ‖coreOrdinaryJet e g i u.val (extChartAt I (i : X) q)‖^2 / chartDensity hₑ (i : X) q
      m*raw ≤ Q ∧ Q ≤ b*raw := by
  let K := tsupport (N.cutoff (.inl i))
  have hK : IsCompact K := (N.coreSupport i).1
  have hc := (chartDensity_contMDiffOn hₑ (i:X)).continuousOn.mono (N.coreSupport i).2
  obtain ⟨j,hj,hlo⟩ := hK.exists_forall_le' hc fun q hq => chartDensity_pos hₑ (i:X) ((N.coreSupport i).2 hq)
  obtain ⟨k',hk'⟩ := hK.bddAbove_image hc
  let k := max 1 k'
  have hk : 0 < k := zero_lt_one.trans_le (le_max_left ..)
  obtain ⟨l,hl,b,hb,h⟩ := N.coreSourceCoordinates (d := d) i δ
  refine ⟨(b*k)⁻¹,by positivity,(l*j)⁻¹,by positivity,?_⟩
  intro q hq a
  let u := markedLocalizedPotential (N.cutoff (.inl i)) a
  let c := extChartAt I (i:X)
  have hs : q ∈ c.source := by simpa only [c,extChartAt_source] using (N.coreSupport i).2 hq
  let J := chartDensity hₑ (i:X) q
  let v := coreOrdinaryJet e g i u.val (c q)
  have h₁ := h q hq v
  have he := coreOrdinaryJet_energy e g i δ u.val (c.map_source hs)
  rw [show (extChartAt I (i:X)).symm (c q) = q from c.left_inv hs] at he
  let raw := (poleGaugePotentialPairing I e g δ).pairing q u u
  have hn : 0 ≤ raw := (poleGaugePotentialPairing I e g δ).nonneg q u
  have eqn : coreJetQuadratic e g i δ (c q) v = raw := he.trans (poleGaugePotentialPairing_eq I e g δ q u u).symm
  rw [eqn] at h₁
  have hJ : 0 < J := hj.trans_le (hlo q hq)
  have hJ' : J ≤ k := (hk' (mem_image_of_mem _ hq)).trans (le_max_right ..)
  change (b*k)⁻¹ * raw ≤ ‖v‖^2 / J ∧ ‖v‖^2 / J ≤ (l*j)⁻¹ * raw
  rw [inv_mul_eq_div,inv_mul_eq_div]
  exact ⟨(div_le_div_iff₀ (by positivity) hJ).mpr (by nlinarith [mul_le_mul h₁.2 hJ' hJ.le (by positivity)]),
    (div_le_div_iff₀ hJ (by positivity)).mpr (by nlinarith [mul_le_mul h₁.1 (hlo q hq) hj.le hn])⟩

omit [I.Boundaryless] in
private theorem linkComparison (i : N.link.centers) :
    ∃ m > 0, ∃ b > 0, ∀ δ q, q ∈ tsupport (N.cutoff (.inr i)) → ∀ a : poleGaugeTests I (p := p),
      let u := markedLocalizedPotential (N.cutoff (.inr i)) a
      let x := A.param.symm q
      let c := extChartAt (𝓡 3) (i : MarkedCrossSection)
      let raw := (N.sourceModel δ).pairing.pairing q u u
      let Q := MarkedCartesianAtlas.sourceDensity (g := g) (C := C) δ x *
        ((∑ j, (A.potentialValue u.val x j)^2) + ∑ j : Fin 4,
          ‖fderiv ℝ ((fun y => A.potentialValue u.val y j) ∘ markedLogChartMap i)
            (Real.log ‖x‖,c (A.angularProjection q))‖^2)
      m*raw ≤ Q ∧ Q ≤ b*raw := by
  obtain ⟨m,hm,b,hb,h⟩ := N.linkSobolevEnergy i
  refine ⟨m,hm,b,hb,?_⟩
  intro δ q hq a
  obtain ⟨x,hx,rfl⟩ := ((N.endSupport i) hq).1
  let u := markedLocalizedPotential (N.cutoff (.inr i)) a
  have hs := A.source_mem x (N.exterior.trans_lt hx)
  have ⟨hpolar,_,hz⟩ := N.polar_on_exterior ((N.endSupport i hq).1)
  have hinv : A.param.symm.toPartialEquiv (A.param x) = x := A.param.left_inv hs
  rw [hinv] at hpolar hz
  have hh := h _ (N.angularSupport i hq) _ hz a 0
  dsimp only at hh ⊢
  rw [hpolar] at hh
  simp only [mul_zero,neg_zero,zero_mul,Real.exp_zero,one_mul] at hh
  rw [hinv, N.sourceExterior δ x hx, A.sourceEndPairing_apply δ hs]
  simp only [← pow_two]
  have hn : 0 ≤ MarkedCartesianAtlas.sourceDensity (g := g) (C := C) δ x := by
    unfold MarkedCartesianAtlas.sourceDensity cartesianVolumeRatio
    positivity
  constructor
  · rw [mul_left_comm]
    exact mul_le_mul_of_nonneg_left hh.1 hn
  · rw [mul_left_comm b]
    exact mul_le_mul_of_nonneg_left hh.2 hn

/-- At each real weight the finite ordinary-chart source density is uniformly
equivalent to the diagonal of the existing split physical/product source
pairing on the same global test. -/
theorem ordinarySourceDensity_compare (δ : ℝ) :
    ∃ K ≥ (1 : ℝ), ∀ q (a : poleGaugeTests I (p := p)),
      let P := (N.source δ).pairing.pairing q a a
      let Q := N.ordinarySourceDensity δ q a
      P ≤ K * Q ∧ Q ≤ K * P := by
  choose mc hmc bc _ hc using fun i => N.coreComparison δ i
  choose ml hml bl _ hl using fun i => N.linkComparison i
  let Patch := N.core.centers ⊕ N.link.centers
  let m : Patch → ℝ := Sum.elim mc ml
  let b : Patch → ℝ := Sum.elim bc bl
  let raw (i : Patch) (q : X) (a : poleGaugeTests I (p := p)) : ℝ :=
    let u := markedLocalizedPotential (N.cutoff i) a
    Sum.elim (fun _ => (poleGaugePotentialPairing I e g δ).pairing q u u)
      (fun _ => (N.sourceModel δ).pairing.pairing q u u) i
  let ordinary (i : Patch) (q : X) (a : poleGaugeTests I (p := p)) : ℝ :=
    Sum.elim (fun j => N.ordinaryCoreSourceDensity j q a)
      (fun j => N.ordinaryLinkSourceDensity δ j q a) i
  have hm (i : Patch) : 0 < m i := by
    cases i with
    | inl j => exact hmc j
    | inr j => exact hml j
  have hraw (i : Patch) (q : X) (a : poleGaugeTests I (p := p)) : 0 ≤ raw i q a := by
    cases i with
    | inl j => exact (poleGaugePotentialPairing I e g δ).nonneg q _
    | inr j => exact (N.sourceModel δ).pairing.nonneg q _
  have hp (i : Patch) (q : X) (a : poleGaugeTests I (p := p)) :
      m i * raw i q a ≤ ordinary i q a ∧ ordinary i q a ≤ b i * raw i q a := by
    cases i with
    | inl j =>
      by_cases hj : q ∈ tsupport (N.cutoff (.inl j))
      · simpa only [m, b, raw, ordinary, Sum.elim_inl, ordinaryCoreSourceDensity, ite_eq_left hj]
          using hc j q hj a
      · simp only [m, b, raw, ordinary, Sum.elim_inl, ordinaryCoreSourceDensity, ite_eq_right hj,
          markedLocalizedPotential_energy_eq_zero_off_support e g δ _ a hj, mul_zero, le_refl, and_self]
    | inr j =>
      by_cases hj : q ∈ tsupport (N.cutoff (.inr j))
      · simpa only [m, b, raw, ordinary, Sum.elim_inr, ordinaryLinkSourceDensity, ite_eq_left hj]
          using hl j δ q hj a
      · simp only [m, b, raw, ordinary, Sum.elim_inr, ordinaryLinkSourceDensity, ite_eq_right hj,
          markedSplitSource_end_eq_zero e g N.cutoff δ (N.sourceModel δ) j a a hj, mul_zero,
          le_refl, and_self]
  let c (i : Patch) : ℝ := max (m i)⁻¹ (b i)
  let K := max 1 (∑ i : Patch, c i)
  have hc_nonneg (i : Patch) : 0 ≤ c i := (inv_nonneg.mpr (hm i).le).trans (le_max_left ..)
  have hcK (i : Patch) : c i ≤ K :=
    (Finset.single_le_sum (fun j _ => hc_nonneg j) (Finset.mem_univ i)).trans (le_max_right ..)
  have hlocal (i : Patch) (q : X) (a : poleGaugeTests I (p := p)) :
      raw i q a ≤ K * ordinary i q a ∧ ordinary i q a ≤ K * raw i q a := by
    have hQ := (mul_nonneg (hm i).le (hraw i q a)).trans (hp i q a).1
    constructor
    · calc
        raw i q a = (m i)⁻¹ * (m i * raw i q a) := by
          rw [← mul_assoc, inv_mul_cancel₀ (hm i).ne', one_mul]
        _ ≤ (m i)⁻¹ * ordinary i q a :=
          mul_le_mul_of_nonneg_left (hp i q a).1 (inv_nonneg.mpr (hm i).le)
        _ ≤ K * ordinary i q a :=
          mul_le_mul_of_nonneg_right ((le_max_left ..).trans (hcK i)) hQ
    · exact (hp i q a).2.trans
        (mul_le_mul_of_nonneg_right ((le_max_right ..).trans (hcK i)) (hraw i q a))
  refine ⟨K, le_max_left .., fun q a => ?_⟩
  have hP : (N.source δ).pairing.pairing q a a = ∑ i : Patch, raw i q a := by
    rw [N.source_pairing, Fintype.sum_sum_type]
    rfl
  have hQ : N.ordinarySourceDensity δ q a = ∑ i : Patch, ordinary i q a := by
    rw [Fintype.sum_sum_type]
    rfl
  dsimp only
  simp only [hP, hQ, Finset.mul_sum]
  exact ⟨Finset.sum_le_sum (fun i _ => (hlocal i q a).1),
    Finset.sum_le_sum (fun i _ => (hlocal i q a).2)⟩

/-- Integrating the uniform density comparison gives the two-sided squared
source comparison on every original compact smooth potential. -/
theorem ordinarySourceLIntegral_compare (δ : ℝ) :
    ∃ K ≥ (1 : ℝ), ∀ a : poleGaugeTests I (p := p),
      let P := ∫⁻ q, ENNReal.ofReal ((N.source δ).pairing.pairing q a a) ∂μ
      let Q := ∫⁻ q, ENNReal.ofReal (N.ordinarySourceDensity δ q a) ∂μ
      P ≤ ENNReal.ofReal K * Q ∧ Q ≤ ENNReal.ofReal K * P := by
  obtain ⟨K, hK, h⟩ := N.ordinarySourceDensity_compare δ
  refine ⟨K, hK, fun a => ?_⟩
  dsimp only
  constructor
  · rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    apply lintegral_mono
    intro q
    dsimp only
    rw [← ENNReal.ofReal_mul (zero_le_one.trans hK)]
    exact ENNReal.ofReal_le_ofReal (h q a).1
  · rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    apply lintegral_mono
    intro q
    dsimp only
    rw [← ENNReal.ofReal_mul (zero_le_one.trans hK)]
    exact ENNReal.ofReal_le_ofReal (h q a).2

/-- The ordinary chart energy is finite on every original compact smooth test. -/
theorem ordinarySourceLIntegral_lt_top (δ : ℝ) (a : poleGaugeTests I (p := p)) :
    (∫⁻ q, ENNReal.ofReal (N.ordinarySourceDensity δ q a) ∂μ) < ⊤ := by
  obtain ⟨K, _, h⟩ := N.ordinarySourceLIntegral_compare δ
  let P := (N.source δ).pairing
  have hP : Integrable (fun q => P.pairing q a a) μ :=
    (P.continuous a a).integrable_of_hasCompactSupport (P.compact a a)
  have hfinite : (∫⁻ q, ENNReal.ofReal (P.pairing q a a) ∂μ) < ⊤ := by
    rw [← ofReal_integral_eq_lintegral_ofReal hP (Eventually.of_forall fun q => P.nonneg q a)]
    exact ENNReal.ofReal_lt_top
  exact (h a).2.trans_lt (ENNReal.mul_lt_top ENNReal.ofReal_lt_top hfinite)

end MarkedFiniteAtlasNorms
end SmoothPoincare.MasterTwo
