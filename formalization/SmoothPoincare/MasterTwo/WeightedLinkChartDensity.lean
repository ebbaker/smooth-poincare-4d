import SmoothPoincare.MasterTwo.WeightedPartitionCover
import DifferentialGeometry.Geometry.Metric.Euclidean.PolarCoordinates
import DifferentialGeometry.Geometry.Metric.Sphere.Round.Intrinsic
import DifferentialGeometry.Analysis.Integration.Measure.Parametric.Chart
import Mathlib.MeasureTheory.Function.Jacobian
import DifferentialGeometry.Analysis.Integration.Measure.ModelHaar
import DifferentialGeometry.Analysis.Integration.Measure.EuclideanCoordinates
import Mathlib.MeasureTheory.Constructions.HaarToSphere

/-! # The radial sector of an original angular chart

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Frozen input `5d8c849` and the finite marked cover. Actual serving settings
are unavailable. The ambient and angular coordinates are Euclidean. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry
  DifferentialGeometry.Geometry.Riemannian DifferentialGeometry.Integral.Measure
  Filter Manifold Matrix MeasureTheory Metric Module Set
open scoped ContDiff ENNReal InnerProductSpace Manifold NNReal Topology
open intervalIntegral

namespace SmoothPoincare.MasterTwo

private abbrev LinkModel := EuclideanSpace ℝ (Fin 3)
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "𝓘₃" => 𝓘(ℝ, LinkModel)
local notation "Link" => MarkedCrossSection

private local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
private local instance : MeasurableSpace LinkModel := borel _
private local instance : BorelSpace LinkModel := ⟨rfl⟩

private def angularInverse (q : Link) : LinkModel → Link :=
  (extChartAt (𝓡 3) q).symm

private def angularDomain (q : Link) : Set LinkModel := (extChartAt (𝓡 3) q).target

private def linkSplitEquiv : PoleModel ≃L[ℝ] LinkModel × ℝ :=
  (EuclideanSpace.finSuccEquivProd 3).trans (ContinuousLinearEquiv.prodComm ℝ ℝ LinkModel)

private abbrev linkSplit : PoleModel →L[ℝ] LinkModel × ℝ := linkSplitEquiv.toContinuousLinearMap

@[simp] private theorem linkSplit_snd (x : PoleModel) : (linkSplit x).2 = x 0 := rfl

@[simp] private theorem linkSplit_fst (x : PoleModel) (i : Fin 3) :
    (linkSplit x).1 i = x i.succ := rfl

private theorem linkSplit_injective : Function.Injective linkSplit := by
  intro x y h
  ext i
  refine Fin.cases ?_ (fun j => ?_) i
  · exact congrArg Prod.snd h
  · exact congrArg (fun w : LinkModel × ℝ => w.1 j) h

/-- The actual four-dimensional cone parametrization through the inverse link
chart. The radial coordinate is the first ambient model coordinate. -/
def markedLinkSectorMap (q : Link) (x : PoleModel) : PoleModel :=
  euclideanPolarMap (angularInverse q (linkSplit x).1, (linkSplit x).2)

/-- The open coordinate domain of the chart sector at positive radius. -/
def markedLinkSectorSource (q : Link) : Set PoleModel :=
  (fun x : PoleModel => (linkSplit x).1) ⁻¹' angularDomain q ∩ {x | 0 < x 0}

theorem isOpen_markedLinkSectorSource (q : Link) : IsOpen (markedLinkSectorSource q) :=
  ((isOpen_extChartAt_target q).preimage (continuous_fst.comp linkSplit.continuous)).inter
    (isOpen_Ioi.preimage
      ((show Continuous (fun x : LinkModel × ℝ => x.2) from continuous_snd).comp linkSplit.continuous))

theorem markedLinkSectorMap_smoothOn (q : Link) :
    ContDiffOn ℝ ∞ (markedLinkSectorMap q) (markedLinkSectorSource q) := by
  let f : PoleModel → LinkModel := fun x => (linkSplit x).1
  let r : PoleModel → ℝ := fun x => (linkSplit x).2
  have hf : ContMDiff 𝓘₄ 𝓘₃ ∞ f := (ContinuousLinearMap.fst ℝ LinkModel ℝ).contDiff.contMDiff.comp
    linkSplit.contDiff.contMDiff
  have hr : ContMDiff 𝓘₄ 𝓘(ℝ) ∞ r := (ContinuousLinearMap.snd ℝ LinkModel ℝ).contDiff.contMDiff.comp
    linkSplit.contDiff.contMDiff
  have ha : ContMDiffOn 𝓘₄ (𝓡 3) ∞ (fun x => angularInverse q (f x))
      (markedLinkSectorSource q) :=
    (contMDiffOn_extChartAt_symm q).comp hf.contMDiffOn (fun _ hx => hx.1)
  exact ((euclideanPolarMap_smooth (E := PoleModel) (n := 3)).comp_contMDiffOn
    (ha.prodMk hr.contMDiffOn)).contDiffOn

theorem markedLinkSectorMap_injOn (q : Link) :
    InjOn (markedLinkSectorMap q) (markedLinkSectorSource q) := by
  intro x hx y hy h
  have hz := euclideanPolarMap_injOn (E := PoleModel)
    (show (angularInverse q (linkSplit x).1, (linkSplit x).2) ∈ _ from hx.2)
    (show (angularInverse q (linkSplit y).1, (linkSplit y).2) ∈ _ from hy.2) h
  have ha : (linkSplit x).1 = (linkSplit y).1 :=
    (extChartAt (𝓡 3) q).symm.injOn hx.1 hy.1 (congrArg Prod.fst hz)
  exact linkSplit_injective (Prod.ext ha (congrArg (fun z : Link × ℝ => z.2) hz))

private def angularDerivative (q : Link) (u : LinkModel) : LinkModel →L[ℝ] PoleModel :=
  (dIncl (n := 3) (angularInverse q u)).comp (mfderiv 𝓘₃ (𝓡 3) (angularInverse q) u)

/-- The radial vector is the normal unit vector of the sphere. Angular
derivatives acquire exactly the scalar radius. -/
theorem markedLinkSectorMap_fderiv (q : Link) {x : PoleModel}
    (hx : x ∈ markedLinkSectorSource q) (v : PoleModel) :
    fderiv ℝ (markedLinkSectorMap q) x v =
      v 0 • (angularInverse q (linkSplit x).1 : PoleModel) +
        x 0 • angularDerivative q (linkSplit x).1 (linkSplit v).1 := by
  let f : PoleModel → LinkModel := fun y => (linkSplit y).1
  let r : PoleModel → ℝ := fun y => (linkSplit y).2
  let a : PoleModel → Link := fun y => angularInverse q (f y)
  have hf : HasMFDerivAt 𝓘₄ 𝓘₃ f x ((ContinuousLinearMap.fst ℝ LinkModel ℝ).comp linkSplit) :=
    ((ContinuousLinearMap.fst ℝ LinkModel ℝ).comp linkSplit).hasFDerivAt.hasMFDerivAt
  have hr : HasMFDerivAt 𝓘₄ 𝓘(ℝ) r x ((ContinuousLinearMap.snd ℝ LinkModel ℝ).comp linkSplit) :=
    ((ContinuousLinearMap.snd ℝ LinkModel ℝ).comp linkSplit).hasFDerivAt.hasMFDerivAt
  have hasm : ContMDiffAt 𝓘₃ (𝓡 3) ∞ (angularInverse q) (f x) :=
    (contMDiffOn_extChartAt_symm q).contMDiffAt ((isOpen_extChartAt_target q).mem_nhds hx.1)
  have ha₀ := hasm.mdifferentiableAt (by simp)
  have ha : HasMFDerivAt 𝓘₄ (𝓡 3) a x
      ((mfderiv 𝓘₃ (𝓡 3) (angularInverse q) (f x)).comp
        ((ContinuousLinearMap.fst ℝ LinkModel ℝ).comp linkSplit)) :=
    ha₀.hasMFDerivAt.comp x hf
  have ht := ((euclideanPolarMap_smooth (E := PoleModel) (n := 3)).mdifferentiable (by simp) (a x, r x)).hasMFDerivAt
    |>.comp x (ha.prodMk hr)
  let w : TangentSpace ((𝓡 3).prod 𝓘(ℝ)) (a x, r x) :=
    (mfderiv 𝓘₃ (𝓡 3) (angularInverse q) (f x) ((linkSplit v).1), (linkSplit v).2)
  have hdf := ht.mfderiv
  have h₁ : (fderiv ℝ (markedLinkSectorMap q) x v : PoleModel) =
      (mfderiv ((𝓡 3).prod 𝓘(ℝ)) 𝓘₄ euclideanPolarMap (a x, r x) w : PoleModel) := by
    have he := DFunLike.congr_fun hdf v
    rw [mfderiv_eq_fderiv] at he
    exact he
  have h₂ : (mfderiv ((𝓡 3).prod 𝓘(ℝ)) 𝓘₄ euclideanPolarMap (a x, r x) w : PoleModel) =
      v 0 • (angularInverse q (linkSplit x).1 : PoleModel) +
        x 0 • angularDerivative q (linkSplit x).1 (linkSplit v).1 :=
    euclideanPolarMap_mfderiv (n := 3) (a x, r x) w
  exact h₁.trans h₂

/-- The round metric density against the actual link chart's model Haar
measure. It is positive and smooth through the whole chart target. -/
def markedLinkChartHaarDensity (q : Link) : LinkModel → ℝ :=
  chartDensityOnE (roundMetric (E := PoleModel) (n := 3)) q

theorem markedLinkChartHaarDensity_pos (q : Link) {u : LinkModel} (hu : u ∈ angularDomain q) :
    0 < markedLinkChartHaarDensity q u := by
  apply chartDensity_pos
  exact Tensor.Coordinates.extChartAt_symm_mem_trivializationAt_baseSet (I := 𝓡 3) q hu

theorem markedLinkChartHaarDensity_contDiffOn (q : Link) :
    ContDiffOn ℝ ∞ (markedLinkChartHaarDensity q) (angularDomain q) :=
  chartDensityOnE_contDiffOn (roundMetric (E := PoleModel) (n := 3)) q

theorem markedLinkChartHaarDensity_compact_bounds (q : Link) {K : Set LinkModel}
    (hK : IsCompact K) (hU : K ⊆ angularDomain q) :
    ∃ m M : ℝ, 0 < m ∧ 0 < M ∧ ∀ x ∈ K,
      m ≤ markedLinkChartHaarDensity q x ∧ markedLinkChartHaarDensity q x ≤ M := by
  have h := (markedLinkChartHaarDensity_contDiffOn q).continuousOn.mono hU
  obtain ⟨m, hm, hlo⟩ := hK.exists_forall_le' h fun x hx => markedLinkChartHaarDensity_pos q (hU hx)
  obtain ⟨M, hM⟩ := hK.bddAbove_image h
  exact ⟨m, max 1 M, hm, zero_lt_one.trans_le (le_max_left ..), fun x hx =>
    ⟨hlo x hx, (hM (mem_image_of_mem _ hx)).trans (le_max_right ..)⟩⟩

private def angularGram (q : Link) (u : LinkModel) : Matrix (Fin 3) (Fin 3) ℝ :=
  fun i j => inner ℝ (angularDerivative q u (EuclideanSpace.single i 1))
    (angularDerivative q u (EuclideanSpace.single j 1))

private theorem angularGram_haar (q : Link) {u : LinkModel} (hu : u ∈ angularDomain q) :
    Real.sqrt (angularGram q u).det =
      (Measure.addHaarScalarFactor (modelHaar (E := LinkModel)) volume : ℝ) *
        markedLinkChartHaarDensity q u := by
  let g := roundMetric (E := PoleModel) (n := 3)
  let T := mfderiv 𝓘₃ (𝓡 3) (angularInverse q) u
  let B : LinearMap.BilinForm ℝ LinkModel :=
    (g.inner (angularInverse q u)).toBilinForm.comp T.toLinearMap T.toLinearMap
  have hh := modelHaarScalarFactor_mul_sqrt_det_toMatrix B (EuclideanSpace.basisFun (Fin 3) ℝ)
  have ha : B.toMatrix (Tensor.Coordinates.chartModelBasis LinkModel) =
      paramGramMatrix g (angularInverse q) u := by
    ext i j
    rw [LinearMap.BilinForm.toMatrix_apply]
    rfl
  have hb : B.toMatrix (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis = angularGram q u := by
    ext i j
    rw [LinearMap.BilinForm.toMatrix_apply]
    simp only [OrthonormalBasis.coe_toBasis, EuclideanSpace.basisFun_apply]
    change g.inner (angularInverse q u) (T (EuclideanSpace.single i 1)) (T (EuclideanSpace.single j 1)) = _
    exact roundMetric_inner _ _ _

  rw [ha, hb] at hh
  have hg := paramDensity_extChartAt_symm g q hu
  have hg' : paramDensity g (angularInverse q) u = markedLinkChartHaarDensity q u := hg
  rw [← hg']
  exact hh.symm

private theorem euclidean_absDet_eq_sqrt_gram (D : PoleModel →L[ℝ] PoleModel) :
    |D.det| = Real.sqrt (Matrix.of fun i j : Fin 4 =>
      inner ℝ (D (EuclideanSpace.single i 1)) (D (EuclideanSpace.single j 1))).det := by
  let b := EuclideanSpace.basisFun (Fin 4) ℝ
  let M := D.toLinearMap.toMatrix b.toBasis b.toBasis
  have hM (i j : Fin 4) : M i j = inner ℝ (b i) (D (b j)) := by
    change (D.toLinearMap.toMatrix b.toBasis b.toBasis) i j = _
    rw [LinearMap.toMatrix_apply, OrthonormalBasis.coe_toBasis,
      b.coe_toBasis_repr_apply, b.repr_apply_apply]
    rfl
  have h : Matrix.of (fun i j : Fin 4 =>
      inner ℝ (D (EuclideanSpace.single i 1)) (D (EuclideanSpace.single j 1))) = Mᵀ * M := by
    ext i j
    rw [Matrix.mul_apply]
    simp only [Matrix.transpose_apply, hM, Matrix.of_apply]
    rw [← EuclideanSpace.basisFun_apply (Fin 4) ℝ i, ← EuclideanSpace.basisFun_apply (Fin 4) ℝ j]
    change inner ℝ (D (b i)) (D (b j)) = _
    rw [← b.sum_inner_mul_inner (D (b i)) (D (b j))]
    exact Finset.sum_congr rfl fun k _ => by rw [real_inner_comm (D (b i)) (b k)]
  rw [h, Matrix.det_mul, Matrix.det_transpose, LinearMap.det_toMatrix, Real.sqrt_mul_self_eq_abs]

set_option maxHeartbeats 800000 in
/-- The radial sector Jacobian is exactly the third power of the radius times
the link chart's round density, with the chart Haar normalization. -/
theorem markedLinkSectorMap_absDet (q : Link) {x : PoleModel}
    (hx : x ∈ markedLinkSectorSource q) :
    |(fderiv ℝ (markedLinkSectorMap q) x).det| = (x 0)^3 *
      ((Measure.addHaarScalarFactor (modelHaar (E := LinkModel)) volume : ℝ) *
        markedLinkChartHaarDensity q (linkSplit x).1) := by
  let r := x 0
  let u := (linkSplit x).1
  let a := angularInverse q u
  let D := fderiv ℝ (markedLinkSectorMap q) x
  let T := angularDerivative q u
  have hr : 0 < r := hx.2
  have hperp (w : LinkModel) : inner ℝ (a : PoleModel) (T w) = 0 :=
    dIncl_orth (n := 3) a _
  have hperp' (w : LinkModel) : inner ℝ (T w) (a : PoleModel) = 0 := by
    rw [real_inner_comm]
    exact hperp w
  have h0 : D (EuclideanSpace.single 0 1) = (a : PoleModel) := by
    have hS : linkSplit (EuclideanSpace.single 0 1) = (0, 1) :=
      congrArg Prod.swap (EuclideanSpace.finSuccEquivProd_single_zero 3)
    rw [show D = fderiv ℝ (markedLinkSectorMap q) x from rfl, markedLinkSectorMap_fderiv q hx,
      show (EuclideanSpace.single (0 : Fin 4) (1 : ℝ)) 0 = 1 from congrArg Prod.snd hS,
      show (linkSplit (EuclideanSpace.single 0 1)).1 = 0 from congrArg Prod.fst hS,
      map_zero, smul_zero, add_zero, one_smul]
  have hsucc (i : Fin 3) :
      D (EuclideanSpace.single i.succ 1) = r • T (EuclideanSpace.single i 1) := by
    have hS : linkSplit (EuclideanSpace.single i.succ 1) = (EuclideanSpace.single i 1, 0) :=
      congrArg Prod.swap (EuclideanSpace.finSuccEquivProd_single_succ 3 i)
    rw [show D = fderiv ℝ (markedLinkSectorMap q) x from rfl, markedLinkSectorMap_fderiv q hx,
      show (EuclideanSpace.single i.succ (1 : ℝ)) 0 = 0 from congrArg Prod.snd hS,
      show (linkSplit (EuclideanSpace.single i.succ 1)).1 = EuclideanSpace.single i 1 from congrArg Prod.fst hS,
      zero_smul, zero_add]

  let G : Matrix (Fin 4) (Fin 4) ℝ :=
    fun i j => inner ℝ (D (EuclideanSpace.single i 1)) (D (EuclideanSpace.single j 1))
  let J : Fin 1 ⊕ Fin 3 ≃ Fin 4 := finSumFinEquiv
  have hJ0 : J (Sum.inl 0) = 0 := rfl
  have hJs (i : Fin 3) : J (Sum.inr i) = i.succ := by
    apply Fin.ext
    change 1 + (i : ℕ) = i + 1
    omega
  have hblocks : G.submatrix J J =
      Matrix.fromBlocks (1 : Matrix (Fin 1) (Fin 1) ℝ) 0 0 (r^2 • angularGram q u) := by
    ext i j
    change G (J i) (J j) = _
    rcases i with i | i <;> rcases j with j | j
    · fin_cases i
      fin_cases j
      simp [hJ0, G, h0]
    · fin_cases i
      simp [hJ0, hJs, G, h0, hsucc, real_inner_smul_right, hperp]
    · fin_cases j
      simp [hJ0, hJs, G, h0, hsucc, real_inner_smul_left, hperp']
    · simp [hJs, G, hsucc, angularGram, T, real_inner_smul_left,
        real_inner_smul_right, pow_two, mul_assoc]

  have hdet : G.det = r^6 * (angularGram q u).det := by
    have h := congrArg Matrix.det hblocks
    rw [Matrix.det_submatrix_equiv_self, Matrix.det_fromBlocks_zero₂₁, Matrix.det_one,
      one_mul, Matrix.det_smul, Fintype.card_fin] at h
    exact h.trans (by ring)
  rw [← angularGram_haar q hx.1]
  change |D.det| = r^3 * Real.sqrt (angularGram q u).det
  rw [euclidean_absDet_eq_sqrt_gram, show
    Matrix.of (fun i j : Fin 4 => inner ℝ (D (EuclideanSpace.single i 1))
      (D (EuclideanSpace.single j 1))) = G from rfl, hdet,
    show r^6 = (r^3)^2 by ring, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (pow_nonneg hr.le _)]

/-- The actual sector derivative is onto at every positive radius in its chart. -/
theorem markedLinkSectorMap_fderiv_surjective (q : Link) {x : PoleModel}
    (hx : x ∈ markedLinkSectorSource q) :
    Function.Surjective (fderiv ℝ (markedLinkSectorMap q) x) := by
  let D := fderiv ℝ (markedLinkSectorMap q) x
  have hc : 0 < ((Measure.addHaarScalarFactor (modelHaar (E := LinkModel)) volume : ℝ≥0) : ℝ) := by
    exact_mod_cast Measure.addHaarScalarFactor_pos_of_isAddHaarMeasure (modelHaar (E := LinkModel))
      (volume : Measure LinkModel)
  have hr : 0 < x 0 := hx.2
  have hd : 0 < |D.det| := by
    rw [show |D.det| = _ from markedLinkSectorMap_absDet q hx]
    exact mul_pos (pow_pos hr _) (mul_pos hc (markedLinkChartHaarDensity_pos q hx.1))
  have hD : IsUnit D.toLinearMap.det := (isUnit_iff_ne_zero).mpr (abs_pos.mp hd)
  intro v
  obtain ⟨w, hw⟩ := (LinearMap.equivOfIsUnitDet hD).surjective v
  exact ⟨w, (LinearMap.equivOfIsUnitDet_apply hD w).symm.trans hw⟩

private theorem linkSplit_preserving :
    MeasurePreserving linkSplit volume ((volume : Measure LinkModel).prod volume) := by
  let E := (EuclideanSpace.equiv (Fin 3) ℝ).toHomeomorph.toMeasurableEquiv
  have hE : MeasurePreserving E (volume : Measure LinkModel) (volume : Measure (Fin 3 → ℝ)) := by
    refine ⟨E.measurable, ?_⟩
    change Measure.map (EuclideanSpace.equiv (Fin 3) ℝ) (volume : Measure LinkModel) = _
    rw [← (EuclideanSpace.basisFun (Fin 3) ℝ).addHaar_eq_volume, Module.Basis.map_addHaar]
    have hB : (EuclideanSpace.basisFun (Fin 3) ℝ).toBasis.map
        (EuclideanSpace.equiv (Fin 3) ℝ).toLinearEquiv = Pi.basisFun ℝ (Fin 3) := by
      apply Module.Basis.eq_of_apply_eq
      intro i
      ext j
      simp [Pi.single_apply]
    rw [hB, Module.Basis.addHaar_def, Module.Basis.parallelepiped_basisFun, addHaarMeasure_eq_volume_pi]
  let f : PoleModel → (Fin 3 → ℝ) × ℝ := fun x => ((fun i => x i.succ), x 0)
  have hf : MeasurePreserving f (volume : Measure PoleModel)
      ((volume : Measure (Fin 3 → ℝ)).prod volume) := EuclideanSpace.measurePreserving_tail_prod_head 3
  let p : (Fin 3 → ℝ) × ℝ → LinkModel × ℝ := fun x => (E.symm x.1, x.2)
  have hp : MeasurePreserving p ((volume : Measure (Fin 3 → ℝ)).prod volume)
      ((volume : Measure LinkModel).prod volume) :=
    hE.symm.prod (MeasurePreserving.id (volume : Measure ℝ))
  refine ⟨linkSplit.continuous.measurable, ?_⟩
  change Measure.map (p ∘ f) (volume : Measure PoleModel) = _
  rw [← Measure.map_map hp.measurable hf.measurable, hf.map_eq, hp.map_eq]

private def shell : Set ℝ := Ioo 1 2

private def shellRadialMass : ℝ≥0∞ :=
  ∫⁻ r in shell, ENNReal.ofReal (r^3) ∂volume

private theorem shellRadialMass_eq : shellRadialMass = ENNReal.ofReal (15 / 4) := by
  unfold shellRadialMass shell
  rw [Measure.restrict_congr_set Ioo_ae_eq_Ioc, ← ofReal_integral_eq_lintegral_ofReal (intervalIntegrable_pow _).1,
    ← integral_of_le (by norm_num : (1 : ℝ) ≤ 2)]
  · norm_num
  · filter_upwards [ae_restrict_mem measurableSet_Ioc] with r hr
    exact pow_nonneg (zero_le_one.trans hr.1.le) _

private def positiveShell : Set (Ioi (0 : ℝ)) := Subtype.val ⁻¹' shell

private theorem positiveShell_measurable : MeasurableSet positiveShell :=
  measurable_subtype_coe measurableSet_Ioo

private theorem positiveShell_mass : Measure.volumeIoiPow 3 positiveShell = shellRadialMass := by
  rw [Measure.volumeIoiPow, withDensity_apply _ positiveShell_measurable,
    setLIntegral_subtype measurableSet_Ioi _ (fun r : ℝ => ENNReal.ofReal (r^3))]
  have he : Subtype.val '' positiveShell = shell := by
    ext r
    constructor
    · rintro ⟨r, hr, rfl⟩
      exact hr
    · intro hr
      exact ⟨⟨r, zero_lt_one.trans hr.1⟩, hr, rfl⟩
  rw [he]
  rfl

private theorem sectorImage_eq_polarPreimage (q : Link) (K : Set LinkModel) :
    markedLinkSectorMap q '' (linkSplit ⁻¹' (K ×ˢ shell)) =
      Subtype.val '' (homeomorphUnitSphereProd PoleModel ⁻¹'
        ((angularInverse q '' K) ×ˢ positiveShell)) := by
  let P := homeomorphUnitSphereProd PoleModel
  ext z
  constructor
  · rintro ⟨x, hx, rfl⟩
    have h : (linkSplit x).1 ∈ K ∧ (linkSplit x).2 ∈ shell := hx
    let v : Link × Ioi (0 : ℝ) := (angularInverse q (linkSplit x).1,
      ⟨(linkSplit x).2, (zero_lt_one : (0 : ℝ) < 1).trans h.2.1⟩)
    refine ⟨P.symm v, ?_, rfl⟩
    change P (P.symm v) ∈ (angularInverse q '' K) ×ˢ positiveShell
    rw [P.apply_symm_apply]
    exact ⟨mem_image_of_mem _ h.1, h.2⟩
  · rintro ⟨w, hw, rfl⟩
    have hw' : (P w).1 ∈ angularInverse q '' K ∧ (P w).2 ∈ positiveShell := hw
    obtain ⟨u, hu, hu'⟩ := hw'.1
    let x := linkSplitEquiv.symm (u, ((P w).2 : ℝ))
    have hX : linkSplit x = (u, ((P w).2 : ℝ)) := linkSplitEquiv.apply_symm_apply _
    refine ⟨x, ?_, ?_⟩
    · change linkSplit x ∈ K ×ˢ shell
      rw [hX]
      exact ⟨hu, hw'.2⟩
    · unfold markedLinkSectorMap
      rw [hX]
      change (P w).2.1 • (angularInverse q u : PoleModel) = (w : PoleModel)
      rw [hu']
      exact congrArg Subtype.val (P.symm_apply_apply w)

private theorem markedLinkSector_polarVolume (q : Link) (K : Set LinkModel)
    (hM : MeasurableSet (angularInverse q '' K)) :
    (volume : Measure PoleModel) (markedLinkSectorMap q '' (linkSplit ⁻¹' (K ×ˢ shell))) =
      (volume : Measure PoleModel).toSphere (angularInverse q '' K) * shellRadialMass := by
  let B := (angularInverse q '' K) ×ˢ positiveShell
  have hB : MeasurableSet B := hM.prod positiveShell_measurable
  have hP := (Measure.measurePreserving_homeomorphUnitSphereProd (E := PoleModel) volume)
  have h := hP.measure_preimage hB.nullMeasurableSet
  change (volume : Measure PoleModel).comap (fun x : ({0}ᶜ : Set PoleModel) => x.val)
      (homeomorphUnitSphereProd PoleModel ⁻¹' B) = _ at h
  rw [(MeasurableEmbedding.subtype_coe (measurableSet_singleton (0 : PoleModel)).compl).comap_apply,
    show Module.finrank ℝ PoleModel - 1 = 3 by simp [PoleModel], Measure.prod_prod,
    positiveShell_mass] at h
  rw [sectorImage_eq_polarPreimage]
  exact h

/-- On every measurable set within the original angular chart, the sphere
measure induced by Cartesian volume is the actual chart Haar density. -/
theorem markedLinkChart_toSphere_image (q : Link) {K : Set LinkModel} (hK : MeasurableSet K)
    (hU : K ⊆ angularDomain q) :
    (volume : Measure PoleModel).toSphere (angularInverse q '' K) =
      ∫⁻ u in K, ENNReal.ofReal (markedLinkChartHaarDensity q u) ∂modelHaar := by
  let V : Set (LinkModel × ℝ) := K ×ˢ shell
  let W : Set PoleModel := linkSplit ⁻¹' V
  have hV : MeasurableSet V := hK.prod measurableSet_Ioo
  have hW : MeasurableSet W := linkSplit_preserving.measurable hV
  have hWS : W ⊆ markedLinkSectorSource q := by
    intro x hx
    have h : (linkSplit x).1 ∈ K ∧ (linkSplit x).2 ∈ shell := hx
    exact ⟨hU h.1, (zero_lt_one : (0 : ℝ) < 1).trans h.2.1⟩
  have hM : MeasurableSet (angularInverse q '' K) := by
    exact hK.image_of_continuousOn_injOn
      ((continuousOn_extChartAt_symm (I := 𝓡 3) q).mono hU)
      ((extChartAt (𝓡 3) q).symm.injOn.mono hU)
  let c := Measure.addHaarScalarFactor (modelHaar (E := LinkModel)) volume
  let a : LinkModel → ℝ≥0∞ := fun u => ENNReal.ofReal (c * markedLinkChartHaarDensity q u)
  let b : ℝ → ℝ≥0∞ := fun r => ENNReal.ofReal (r^3)
  have haC : ContinuousOn a K :=
    ENNReal.continuous_ofReal.comp_continuousOn
      (continuous_const.continuousOn.mul ((markedLinkChartHaarDensity_contDiffOn q).continuousOn.mono hU))
  have ha := haC.aemeasurable (μ := volume) hK
  have hb : Measurable b := (continuous_id.pow 3).measurable.ennreal_ofReal
  have hJac := lintegral_image_eq_lintegral_abs_det_fderiv_mul (μ := (volume : Measure PoleModel))
    hW (fun x hx => ((markedLinkSectorMap_smoothOn q).contDiffAt
      ((isOpen_markedLinkSectorSource q).mem_nhds (hWS hx))).differentiableAt
        (by simp) |>.hasFDerivAt.hasFDerivWithinAt)
    ((markedLinkSectorMap_injOn q).mono hWS) (fun _ => 1)
  simp only [lintegral_const, Measure.restrict_apply_univ, one_mul, mul_one] at hJac
  have hscale : (∫⁻ u in K, a u ∂volume) =
      ∫⁻ u in K, ENNReal.ofReal (markedLinkChartHaarDensity q u) ∂modelHaar := by
    rw [(modelHaar (E := LinkModel)).isAddLeftInvariant_eq_smul volume, Measure.restrict_smul,
      lintegral_smul_measure]
    change _ = (c : ℝ≥0∞) * _
    rw [← lintegral_const_mul' _ _ ENNReal.coe_ne_top]
    apply setLIntegral_congr_fun hK
    intro u _
    dsimp [a]
    rw [ENNReal.ofReal_mul c.coe_nonneg, ENNReal.ofReal_coe_nnreal]
  have hp :
      (∫⁻ x in W, ENNReal.ofReal |(fderiv ℝ (markedLinkSectorMap q) x).det| ∂volume) =
        (∫⁻ u in K, ENNReal.ofReal (markedLinkChartHaarDensity q u) ∂modelHaar) * shellRadialMass := by
    calc
      _ = ∫⁻ x in W, a (linkSplit x).1 * b (linkSplit x).2 ∂volume := by
        apply setLIntegral_congr_fun hW
        intro x hx
        change ENNReal.ofReal |(fderiv ℝ (markedLinkSectorMap q) x).det| =
          a (linkSplit x).1 * b (linkSplit x).2
        have hr : 0 < x 0 := (hWS hx).2
        rw [markedLinkSectorMap_absDet q (hWS hx), ENNReal.ofReal_mul (pow_nonneg hr.le 3)]
        exact mul_comm _ _
      _ = ∫⁻ y in V, a y.1 * b y.2 ∂(volume : Measure LinkModel).prod volume := by
        exact linkSplit_preserving.setLIntegral_comp_preimage_emb
          linkSplitEquiv.toHomeomorph.measurableEmbedding (fun y => a y.1 * b y.2) V
      _ = _ := by
        change (∫⁻ y in K ×ˢ shell, a y.1 * b y.2 ∂(volume : Measure LinkModel).prod volume) = _
        rw [← Measure.prod_restrict, lintegral_prod_mul ha (hb.aemeasurable), hscale]
        rfl
  have he := (markedLinkSector_polarVolume q K hM).symm.trans (hJac.trans hp)
  have hzero : shellRadialMass ≠ 0 := by rw [shellRadialMass_eq]; norm_num
  have htop : shellRadialMass ≠ (∞ : ℝ≥0∞) := by rw [shellRadialMass_eq]; simp
  exact (ENNReal.mul_left_inj hzero htop).mp he

/-- The inverse of the original angular chart pushes its density-weighted
model Haar measure to the induced sphere measure on the same patch. -/
theorem markedLinkChart_toSphere_map (q : Link) {K : Set LinkModel} (hK : MeasurableSet K)
    (hU : K ⊆ (extChartAt (𝓡 3) q).target) :
    Measure.map (extChartAt (𝓡 3) q).symm ((modelHaar.restrict K).withDensity
      (fun u => ENNReal.ofReal (markedLinkChartHaarDensity q u))) =
      (volume : Measure PoleModel).toSphere.restrict ((extChartAt (𝓡 3) q).symm '' K) := by
  let η := angularInverse q
  let μ := (modelHaar (E := LinkModel)).restrict K
  let ρ := fun u => ENNReal.ofReal (markedLinkChartHaarDensity q u)
  have hηc : ContinuousOn η K := (continuousOn_extChartAt_symm (I := 𝓡 3) q).mono hU
  have hη : AEMeasurable η (μ.withDensity ρ) :=
    (hηc.aemeasurable (μ := modelHaar) hK).mono_ac (withDensity_absolutelyContinuous μ ρ)
  change Measure.map η (μ.withDensity ρ) = (volume : Measure PoleModel).toSphere.restrict (η '' K)
  refine Measure.ext fun A hA => ?_
  have hKA : MeasurableSet (η ⁻¹' A ∩ K) := by
    have hm : Measurable (fun u : K => η u) := hηc.domRestrict.measurable
    convert (MeasurableEmbedding.subtype_coe hK).measurableSet_image'
      (hA.preimage hm) using 1
    ext u
    simp only [mem_image, mem_preimage, mem_inter_iff, Subtype.exists, exists_and_right, exists_eq_right]
    exact ⟨fun ⟨ha, hk⟩ => ⟨hk, ha⟩, fun ⟨hk, ha⟩ => ⟨ha, hk⟩⟩
  rw [Measure.map_apply_of_aemeasurable hη hA, Measure.restrict_apply hA, withDensity_apply',
    show μ = modelHaar.restrict K from rfl, Measure.restrict_restrict' hK,
    ← Set.image_preimage_inter η K A]
  exact (markedLinkChart_toSphere_image q hKA (inter_subset_right.trans hU)).symm

/-- Nonnegative local integration in the actual angular chart. The reference
measure is its original model Haar measure, with the round chart density. -/
theorem markedLinkChart_toSphere_lintegral (q : Link) {K : Set LinkModel}
    (hK : MeasurableSet K) (hU : K ⊆ (extChartAt (𝓡 3) q).target)
    (f : Link → ℝ≥0∞) (hf : Measurable f) :
    (∫⁻ θ in (extChartAt (𝓡 3) q).symm '' K, f θ ∂(volume : Measure PoleModel).toSphere) =
      ∫⁻ u in K, ENNReal.ofReal (markedLinkChartHaarDensity q u) *
        f ((extChartAt (𝓡 3) q).symm u) ∂modelHaar := by
  let η := angularInverse q
  let μ := (modelHaar (E := LinkModel)).restrict K
  let ρ := fun u => ENNReal.ofReal (markedLinkChartHaarDensity q u)
  have hη : AEMeasurable η μ :=
    ((continuousOn_extChartAt_symm (I := 𝓡 3) q).mono hU).aemeasurable (μ := modelHaar) hK
  have hρ : AEMeasurable ρ μ :=
    (ENNReal.continuous_ofReal.comp_continuousOn
      ((markedLinkChartHaarDensity_contDiffOn q).continuousOn.mono hU)).aemeasurable (μ := modelHaar) hK
  rw [← markedLinkChart_toSphere_map q hK hU]
  change (∫⁻ θ, f θ ∂Measure.map η (μ.withDensity ρ)) = ∫⁻ u, ρ u * f (η u) ∂μ
  rw [lintegral_map' hf.aemeasurable (hη.mono_ac (withDensity_absolutelyContinuous μ ρ))]
  exact lintegral_withDensity_eq_lintegral_mul₀ hρ (hf.comp_aemeasurable hη)

end SmoothPoincare.MasterTwo
