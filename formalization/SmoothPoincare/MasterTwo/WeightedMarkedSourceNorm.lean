import SmoothPoincare.MasterTwo.WeightedMarkedAtlas
import SmoothPoincare.MasterTwo.WeightedPunctureCompletionChiral
import SmoothPoincare.MasterTwo.WeightedFrameEnergy
import SmoothPoincare.MasterTwo.WeightedParametricJet

/-! # The physical first jet and the product norm of actual global tests
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026. -/
noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Geometry.Connection DifferentialGeometry.Geometry.Metric
  DifferentialGeometry.Geometry.Riemannian.NormalCoordinates Filter Set
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M] [I.Boundaryless]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}

namespace MarkedCartesianAtlas
variable (A : MarkedCartesianAtlas C e g)
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor

omit [I.Boundaryless] in
theorem gram_germ {x : PoleModel} (hx : A.R < ‖x‖) :
    parametricCartesianGram hₑ A.param =ᶠ[𝓝 x] invertedCartesianGram g C :=
  (show ∀ᶠ y in 𝓝 x, A.R < ‖y‖ from
      (isOpen_lt continuous_const continuous_norm).mem_nhds hx).mono
    fun y hy => funext fun i => funext fun j => A.gram y hy i j

/-- The actual pulled-back covector, evaluated on a standard Cartesian vector. -/
def potentialValue (a : DifferentialForm I (poleOpen p) 1) (x : PoleModel) (j : Fin 4) : ℝ :=
  a (A.param x) (fun _ => parametricCartesianVector A.param x j)

private def raised (a : DifferentialForm I (poleOpen p) 1) :
    ContMDiffSection I PoleModel ∞ (TangentSpace I : poleOpen p → Type _) :=
  ⟨polePotentialSharp I hₑ a, contMDiff_polePotentialSharp I hₑ a⟩

omit [I.Boundaryless] in
private theorem value_eq (a : DifferentialForm I (poleOpen p) 1) (x : PoleModel) (j : Fin 4) :
    parametricCartesianCovector hₑ A.param (raised (e := e) (g := g) a) x j = A.potentialValue a x j := by
  change (hₑ).inner _ (metricSharp hₑ _ _) _ = _
  rw [inner_metricSharp]
  rfl

omit [I.Boundaryless] in
theorem potentialValue_smooth (a : DifferentialForm I (poleOpen p) 1) {x : PoleModel}
    (hx : x ∈ A.param.source) (j : Fin 4) :
    ContDiffAt ℝ ∞ (fun y => A.potentialValue a y j) x := by
  simp_rw [← A.value_eq a]
  exact contDiffAt_parametricCartesianCovector A.param hₑ (raised (e := e) (g := g) a) hx j

/-- Ordinary scaled Cartesian derivative of the same covector coefficient. -/
def potentialJet (a : DifferentialForm I (poleOpen p) 1) (x : PoleModel) (ij : Fin 4 × Fin 4) : ℝ :=
  ‖x‖ * fderiv ℝ (fun y => A.potentialValue a y ij.2) x (EuclideanSpace.single ij.1 1)

/-- The metric-lowered intrinsic derivative on the original marked tail. -/
theorem intrinsicJet_eq (a : DifferentialForm I (poleOpen p) 1) {x : PoleModel}
    (hx : A.R < ‖x‖) (i j : Fin 4) :
    ‖x‖ * (hₑ).inner (A.param x)
      (leviCivitaConnectionOfMetric (I := I) hₑ (polePotentialSharp I hₑ a) (A.param x)
        (parametricCartesianVector A.param x i)) (parametricCartesianVector A.param x j) =
      A.potentialJet a x (i,j) - ∑ l, scaledCartesianChristoffel (invertedCartesianGram g C) x l i j *
        A.potentialValue a x l := by
  have Hjet := scaledParametricCovectorJet A.param hₑ (raised (e := e) (g := g) a) (A.source_mem x hx) i j _ (A.gram_germ hx)
  simp only [A.value_eq] at Hjet
  rw [show (⇑(raised (e := e) (g := g) a)) = polePotentialSharp I hₑ a from rfl] at Hjet
  exact Hjet

/-- Scaled exterior differentiation in the actual pulled-back frame. -/
theorem exteriorJet_eq (a : DifferentialForm I (poleOpen p) 1) {x : PoleModel}
    (hx : A.R < ‖x‖) (i j : Fin 4) :
    ‖x‖ * DifferentialForm.exteriorDerivative a (A.param x)
        ![parametricCartesianVector A.param x i, parametricCartesianVector A.param x j] =
      A.potentialJet a x (i,j) - A.potentialJet a x (j,i) := by
  rw [poleExteriorDerivative_eq_covariantAlternation I, mul_sub,
    A.intrinsicJet_eq a hx, A.intrinsicJet_eq a hx]
  have hΓ (l : Fin 4) : scaledCartesianChristoffel (invertedCartesianGram g C) x l i j =
      scaledCartesianChristoffel (invertedCartesianGram g C) x l j i := by
    unfold scaledCartesianChristoffel
    congr 1
    apply Finset.sum_congr rfl
    intro k _
    -- The last lowered slot uses symmetry of the metric as a function, hence of its derivative.
    have heq : (fun y => invertedCartesianGram g C y i j) = (fun y => invertedCartesianGram g C y j i) :=
      funext fun y => g.symm _ _ _
    have hg := (contDiffAt_parametricCartesianGram A.param hₑ (A.source_mem x hx)).congr_of_eventuallyEq
      (A.gram_germ hx).symm
    have hd := hg.differentiableAt (by simp)
    have hder (u v : Fin 4) : fderiv ℝ (fun y => invertedCartesianGram g C y u v) x =
        ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) v).comp
        (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => Fin 4 → ℝ) u)).comp
        (fderiv ℝ (invertedCartesianGram g C) x) := by
      exact (((ContinuousLinearMap.proj v).hasFDerivAt.comp x
        ((ContinuousLinearMap.proj u).hasFDerivAt.comp x hd.hasFDerivAt))).fderiv.trans (by rfl)
    have hh := congrArg (fun f : PoleModel → ℝ => fderiv ℝ f x (EuclideanSpace.single k 1)) heq
    simp only [hder, ContinuousLinearMap.comp_apply, ContinuousLinearMap.proj_apply] at hh
    change _ * ((_ + _) - fderiv ℝ (invertedCartesianGram g C) x (EuclideanSpace.single k 1) i j) =
      _ * ((_ + _) - fderiv ℝ (invertedCartesianGram g C) x (EuclideanSpace.single k 1) j i)
    rw [hh, add_comm]
  rw [Finset.sum_congr rfl (fun l _ => congrArg (fun t : ℝ => t * A.potentialValue a x l) (hΓ l))]
  ring

omit [I.Boundaryless] in
/-- A smooth extension in the angular variable gives the genuine cylinder derivative
of every marked test. At unit direction the second tangent direction lies in the sphere. -/
theorem potentialJet_cylinder (a : DifferentialForm I (poleOpen p) 1) {x : PoleModel}
    (hx : A.R < ‖x‖) (i j : Fin 4) :
    let f := fun z : ℝ × PoleModel => A.potentialValue a (Real.exp z.1 • z.2) j
    A.potentialJet a x (i,j) = fderiv ℝ f (endCylinderChart 1 x)
      (endCylinderDirection (‖x‖⁻¹ • x) (EuclideanSpace.single i 1)) := by
  let f := fun z : ℝ × PoleModel => A.potentialValue a (Real.exp z.1 • z.2) j
  have hr := A.positive.trans hx
  have hinv (y : PoleModel) (hy : 0 < ‖y‖) :
      Real.exp (endCylinderChart 1 y).1 • (endCylinderChart 1 y).2 = y := by
    simp [endCylinderChart, Real.exp_log hy, smul_smul, ne_of_gt hy]
  have hdcoord : DifferentiableAt ℝ (endCylinderChart 1) x := by
    have hn : DifferentiableAt ℝ (fun y : PoleModel => ‖y‖) x := differentiableAt_id.norm ℝ (norm_pos_iff.mp hr)
    exact ((hn.log hr.ne').sub_const _).prodMk ((hn.inv hr.ne').smul differentiableAt_id)
  have hf : DifferentiableAt ℝ f (endCylinderChart 1 x) := by
    have h := (A.potentialValue_smooth a (A.source_mem x hx) j).differentiableAt (by simp)
    have hval : DifferentiableAt ℝ (fun y => A.potentialValue a y j)
        (Real.exp (endCylinderChart 1 x).1 • (endCylinderChart 1 x).2) := (hinv x hr).symm ▸ h
    let k := fun z : ℝ × PoleModel => Real.exp z.1 • z.2
    have hk : DifferentiableAt ℝ k (endCylinderChart 1 x) := by dsimp [k]; fun_prop
    exact DifferentiableAt.comp (f := k) (endCylinderChart 1 x) hval hk
  have he : f ∘ endCylinderChart 1 =ᶠ[𝓝 x] fun y => A.potentialValue a y j :=
    (show ∀ᶠ y in 𝓝 x, 0 < ‖y‖ from (isOpen_lt continuous_const continuous_norm).mem_nhds hr).mono
      (fun y hy => by simp [f, Function.comp_apply, hinv y hy])
  change ‖x‖ * _ = _
  rw [← endCylinderChart_scaledDerivative 1 x _ (norm_pos_iff.mp hr)]
  have hchain := congrArg (fun D : PoleModel →L[ℝ] ℝ => D (‖x‖ • EuclideanSpace.single i 1))
    (he.fderiv_eq.symm.trans (fderiv_comp x hf hdcoord))
  simpa only [ContinuousLinearMap.comp_apply, map_smul, smul_eq_mul] using hchain

private def valueSlot (x : PoleModel) (j : Fin 4) : poleGaugeTests I (p := p) →ₗ[ℝ] ℝ where
  toFun a := A.potentialValue a.val x j
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

private def jetSlot (x : PoleModel) (hx : x ∈ A.param.source) (ij : Fin 4 × Fin 4) :
    poleGaugeTests I (p := p) →ₗ[ℝ] ℝ where
  toFun a := A.potentialJet a.val x ij
  map_add' a b := by
    change ‖x‖ * fderiv ℝ ((fun y => A.potentialValue a.val y ij.2) + fun y => A.potentialValue b.val y ij.2) x _ = _
    rw [fderiv_add (A.potentialValue_smooth a.val hx _ |>.differentiableAt (by simp))
      (A.potentialValue_smooth b.val hx _ |>.differentiableAt (by simp)), _root_.add_apply, mul_add]
    rfl
  map_smul' c a := by
    change ‖x‖ * fderiv ℝ (c • fun y => A.potentialValue a.val y ij.2) x _ = _
    rw [fderiv_const_smul (A.potentialValue_smooth a.val hx _ |>.differentiableAt (by simp))]
    change ‖x‖ * (c * _) = c * (‖x‖ * _)
    exact mul_left_comm ..

/-- Relative to physical volume, the product-measure density carries a factor 1/ρ. -/
def sourceDensity (δ : ℝ) (x : PoleModel) : ℝ :=
  ‖x‖ ^ (-4 : ℝ) * (‖x‖ ^ (-δ)) ^ 2 / cartesianVolumeRatio (invertedCartesianGram g C x)

private def slotProduct {V : Type*} [AddCommGroup V] [Module ℝ V] (f : V →ₗ[ℝ] ℝ) :
    V →ₗ[ℝ] V →ₗ[ℝ] ℝ := (LinearMap.mul ℝ ℝ).compl₁₂ f f

/-- Product first-order pairing of pulled-back global one-forms in the Cartesian trivialization. -/
def sourceEndPairing (δ : ℝ) (x : PoleModel) :
    poleGaugeTests I (p := p) →ₗ[ℝ] poleGaugeTests I (p := p) →ₗ[ℝ] ℝ :=
  open Classical in
  if hx : x ∈ A.param.source then sourceDensity (g := g) (C := C) δ x •
    ((∑ j, slotProduct (A.valueSlot x j)) + ∑ ij, slotProduct (A.jetSlot x hx ij)) else 0

omit [I.Boundaryless] in
theorem sourceEndPairing_apply (δ : ℝ) {x : PoleModel} (hx : x ∈ A.param.source)
    (a b : poleGaugeTests I (p := p)) :
    A.sourceEndPairing δ x a b = sourceDensity (g := g) (C := C) δ x *
      ((∑ j, A.potentialValue a.val x j * A.potentialValue b.val x j) +
       ∑ ij, A.potentialJet a.val x ij * A.potentialJet b.val x ij) := by
  simp only [sourceEndPairing, dite_eq_left hx, LinearMap.smul_apply, LinearMap.add_apply, LinearMap.sum_apply,
    smul_eq_mul]
  rfl

/-- The physical squared norm on the end comprises the value and the corrected first jet. -/
theorem sobolevIntegrand_eq (δ : ℝ) (a : DifferentialForm I (poleOpen p) 1) {x : PoleModel}
    (hx : A.R < ‖x‖) :
    let Q := invertedCartesianGram g C x
    let B := fun i j : Fin 4 × Fin 4 => cartesianCometric Q i.1 j.1 * cartesianCometric Q i.2 j.2
    let v := A.potentialValue a x
    let b := fun ij : Fin 4 × Fin 4 => A.potentialJet a x ij -
      ∑ l, scaledCartesianChristoffel (invertedCartesianGram g C) x l ij.1 ij.2 * v l
    poleGaugeSobolevIntegrand I e g δ a a (A.param x) =
      ‖x‖ ^ (-4 : ℝ) * (‖x‖ ^ (-δ)) ^ 2 * (cartesianContraction (cartesianCometric Q) v +
        cartesianContraction B b) := by
  let q := A.param x
  let u := polePotentialSharp I hₑ a
  let T := leviCivitaConnectionOfMetric (I := I) hₑ u q
  let b := parametricCartesianBasis A.param (A.source_mem x hx)
  let Q := invertedCartesianGram g C x
  have hQ (i j : Fin 4) : Q i j = (hₑ).inner q (b i) (b j) := by
    simp only [b, parametricCartesianBasis_apply]
    exact (A.gram x hx i j).symm
  have hv (i : Fin 4) : (hₑ).inner q (u q) (b i) = A.potentialValue a x i := by
    simp only [b, parametricCartesianBasis_apply]
    exact A.value_eq a x i
  have hvv : (hₑ).inner q (u q) (u q) = cartesianContraction (cartesianCometric Q) (A.potentialValue a x) := by
    rw [physicalFrameContraction hₑ q b Q hQ]
    simp only [hv, cartesianContraction]
  have hjet := physicalFrameJetContraction hₑ q b Q hQ (‖x‖ • T)
  have hslot (ij : Fin 4 × Fin 4) :
      (hₑ).inner q ((‖x‖ • T) (b ij.1)) (b ij.2) = A.potentialJet a x ij -
        ∑ l, scaledCartesianChristoffel (invertedCartesianGram g C) x l ij.1 ij.2 * A.potentialValue a x l := by
    rw [_root_.smul_apply, map_smul, _root_.smul_apply, smul_eq_mul]
    simp only [b, parametricCartesianBasis_apply]
    exact A.intrinsicJet_eq a hx ij.1 ij.2
  simp only [hslot] at hjet
  have hs k : (hₑ).inner q ((‖x‖ • T) (normalBasis hₑ q k)) ((‖x‖ • T) (normalBasis hₑ q k)) =
      ‖x‖ ^ 2 * (hₑ).inner q (T (normalBasis hₑ q k)) (T (normalBasis hₑ q k)) := by
    simp only [_root_.smul_apply, map_smul, smul_eq_mul]
    ring
  simp only [hs, ← Finset.mul_sum] at hjet
  dsimp only
  rw [← hjet, ← hvv]
  unfold poleGaugeSobolevIntegrand
  rw [A.radius_eq x hx, show -(δ - 1) = -δ + 1 by ring, Real.rpow_add (A.positive.trans hx),
    Real.rpow_one]
  change _ * _ * (hₑ).inner q (u q) (u q) + _ * _ * (∑ k, (hₑ).inner q (T _) (T _)) = _
  ring

/-- On one end, for every real weight and every global test, the ordinary
Cartesian first jet gives both squared norm inequalities with factor 132. -/
theorem sourceEndPairing_bounds [T2Space (TangentBundle I M)]
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ (δ : ℝ) (a : poleGaugeTests I (p := p)),
      A.sourceEndPairing δ x a a ≤ 132 * (poleGaugePotentialPairing I e g δ).pairing (A.param x) a a ∧
      (poleGaugePotentialPairing I e g δ).pairing (A.param x) a a ≤ 132 * A.sourceEndPairing δ x a a := by
  obtain ⟨_, _, hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  filter_upwards [hρ, markedCoordinateSobolevEnergy_bounds g C F hn ho,
    Filter.Eventually.comap (eventually_gt_atTop A.R) (fun x : PoleModel => ‖x‖)] with x hρ he hx
  intro δ a
  have hr : 0 < cartesianVolumeRatio (invertedCartesianGram g C x) := lt_of_lt_of_le (by norm_num) hρ.1
  let W := ‖x‖ ^ (-4 : ℝ) * (‖x‖ ^ (-δ)) ^ 2
  have hW : 0 ≤ W := by dsimp [W]; positivity
  let v := A.potentialValue a.val x
  let w := A.potentialJet a.val x
  let B := fun i j : Fin 4 × Fin 4 =>
    cartesianCometric (invertedCartesianGram g C x) i.1 j.1 * cartesianCometric (invertedCartesianGram g C x) i.2 j.2
  let b := fun ij : Fin 4 × Fin 4 => w ij - ∑ l, scaledCartesianChristoffel (invertedCartesianGram g C) x l ij.1 ij.2 * v l
  let E := cartesianContraction (cartesianCometric (invertedCartesianGram g C x)) v + cartesianContraction B b
  let J := cartesianEnergy v + cartesianEnergy w
  obtain ⟨hl, hu⟩ := he v w
  change J / 132 ≤ _ * E at hl
  change _ * E ≤ 132 * J at hu
  rw [poleGaugePotentialPairing_eq, A.sobolevIntegrand_eq δ a.val hx, A.sourceEndPairing_apply δ (A.source_mem x hx)]
  simp only [← sq]
  change W / _ * J ≤ 132 * (W * E) ∧ W * E ≤ 132 * (W / _ * J)
  constructor
  · have h := mul_le_mul_of_nonneg_left ((div_le_iff₀ (by norm_num : (0:ℝ)<132)).mp hl) hW
    field_simp [hr.ne']
    linarith only [h]
  · have h := mul_le_mul_of_nonneg_left hu hW
    field_simp [hr.ne']
    linarith only [h]

omit [I.Boundaryless] in
theorem sourceEndPairing_continuousAt (δ : ℝ) (a b : poleGaugeTests I (p := p)) {x : PoleModel}
    (hx : A.R < ‖x‖) (hρ : cartesianVolumeRatio (invertedCartesianGram g C x) ≠ 0) :
    ContinuousAt (fun y => A.sourceEndPairing δ y a b) x := by
  have hsrc := A.source_mem x hx
  have hc (a : poleGaugeTests I (p := p)) (j : Fin 4) := A.potentialValue_smooth a.val hsrc j
  have hj (a : poleGaugeTests I (p := p)) (ij : Fin 4 × Fin 4) :
      ContinuousAt (fun y => A.potentialJet a.val y ij) x :=
    continuous_norm.continuousAt.mul (((hc a ij.2).fderiv_right (m := 0) (by simp)).continuousAt.clm_apply continuousAt_const)
  have hg := ((contDiffAt_parametricCartesianGram A.param hₑ hsrc).congr_of_eventuallyEq (A.gram_germ hx).symm).continuousAt
  have hd : ContinuousAt (sourceDensity (C := C) (g := g) δ) x := by
    have hpos := A.positive.trans hx
    apply ContinuousAt.div (g := fun y => cartesianVolumeRatio (invertedCartesianGram g C y)) _ _ hρ
    · exact (continuous_norm.continuousAt.rpow_const (Or.inl hpos.ne')).mul
        ((continuous_norm.continuousAt.rpow_const (Or.inl hpos.ne')).pow 2)
    · apply Real.continuous_sqrt.continuousAt.comp
      exact continuous_id.matrix_det.continuousAt.comp (continuousAt_pi.mpr fun i =>
        continuousAt_pi.mpr fun j => continuousAt_pi.mp (continuousAt_pi.mp hg i) j)
  have hsum : ContinuousAt (fun y => sourceDensity (g := g) (C := C) δ y *
      ((∑ j, A.potentialValue a.val y j * A.potentialValue b.val y j) +
      ∑ ij, A.potentialJet a.val y ij * A.potentialJet b.val y ij)) x :=
    hd.mul ((tendsto_finsetSum Finset.univ (fun j _ => (hc a j).continuousAt.mul (hc b j).continuousAt)).add
      (tendsto_finsetSum Finset.univ (fun ij _ => (hj a ij).mul (hj b ij))))
  apply hsum.congr_of_eventuallyEq
  exact (show ∀ᶠ y in 𝓝 x, y ∈ A.param.source from A.param.open_source.mem_nhds hsrc).mono
    fun y hy => A.sourceEndPairing_apply δ hy a b

end MarkedCartesianAtlas
end SmoothPoincare.MasterTwo
