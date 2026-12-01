import SmoothPoincare.QAF.DyadicGauge
import SmoothPoincare.QAF.DyadicPolarTrace
import SmoothPoincare.QAF.DyadicRadialPrimitive
import SmoothPoincare.QAF.SphereAmbientRestriction

/-! # The radial primitive in the original Cartesian chart

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
The model cylinder uses the punctured Cartesian variable for its angular
direction and a separate second coordinate for the radius.
-/

noncomputable section
open ContinuousAlternatingMap DifferentialGeometry Manifold Metric Set SmoothPoincare.MasterTwo
open scoped Quaternion ContDiff Manifold Topology

namespace SmoothPoincare.QAF

set_option backward.isDefEq.respectTransparency false

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "𝓘ℍ" => 𝓘(ℝ, ℍ)
local notation "S³" => Metric.sphere (0 : PoleModel) 1
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

private abbrev offZero : Set PoleModel := ({0} : Set PoleModel)ᶜ
private abbrev CartesianOneForm := PoleModel [⋀^Fin 1]→L[ℝ] ℝ
private abbrev PolarTwoForm := (PoleModel × ℝ) [⋀^Fin 2]→L[ℝ] ℝ

/-- The actual unit direction of a nonzero Cartesian point. -/
def cartesianDirection (x : PoleModel) : S³ :=
  quatDirection (Quaternion.linearIsometryEquivTuple.symm x)

theorem cartesianDirection_val {x : PoleModel} (hx : x ≠ 0) :
    (cartesianDirection x).val = ‖x‖⁻¹ • x := by
  let L := Quaternion.linearIsometryEquivTuple
  have hL : L.symm x ≠ 0 := by
    intro h
    apply hx
    simpa [h] using L.apply_symm_apply x |>.symm
  rw [cartesianDirection, quatDirection_val hL]
  change L (‖L.symm x‖⁻¹ • L.symm x) = _
  rw [map_smul, L.symm.norm_map, L.apply_symm_apply]

theorem cartesianDirection_contMDiffOn :
    ContMDiffOn 𝓘₄ 𝓘₃ ∞ cartesianDirection offZero := by
  let L := Quaternion.linearIsometryEquivTuple
  exact quatDirection_contMDiffOn.comp L.symm.contDiff.contMDiff.contMDiffOn
    (fun x hx => by
      change L.symm x ≠ 0
      intro h
      apply hx
      simpa [h] using L.apply_symm_apply x |>.symm)

/-- The independent radius multiplied by the Cartesian direction. -/
def polarCartesian (z : PoleModel × ℝ) : PoleModel :=
  z.2 • (cartesianDirection z.1).val

theorem polarCartesian_contDiffOn :
    ContDiffOn ℝ ∞ polarCartesian (offZero ×ˢ (univ : Set ℝ)) := by
  have hd : ContDiffOn ℝ ∞ (fun x => (cartesianDirection x).val) offZero :=
    (contMDiff_coe_sphere.comp_contMDiffOn cartesianDirection_contMDiffOn).contDiffOn
  exact contDiffOn_snd.smul (hd.comp contDiffOn_fst (fun _ h => h.1))

/-- The graph of the physical radius in the auxiliary cylinder. -/
def cartesianRadialSection (x : PoleModel) : PoleModel × ℝ := (x, ‖x‖)

theorem cartesianRadialSection_contDiffOn :
    ContDiffOn ℝ ∞ cartesianRadialSection offZero :=
  contDiffOn_id.prodMk (fun _ hx => (contDiffAt_norm ℝ hx).contDiffWithinAt)

theorem polarCartesian_radialSection {x : PoleModel} (hx : x ≠ 0) :
    polarCartesian (cartesianRadialSection x) = x := by
  rw [polarCartesian, cartesianRadialSection, cartesianDirection_val hx,
    smul_inv_smul₀ (norm_ne_zero_iff.mpr hx)]

theorem fderiv_polarCartesian_space {x : PoleModel} (hx : x ≠ 0) (r : ℝ) (v : PoleModel) :
    fderiv ℝ polarCartesian (x, r) (v, 0) =
      r • mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) (cartesianDirection x)
        (mfderiv 𝓘₄ 𝓘₃ cartesianDirection x v) := by
  have hr : (x, r) ∈ offZero ×ˢ (univ : Set ℝ) := ⟨hx, mem_univ _⟩
  have hp := (polarCartesian_contDiffOn.contDiffAt
    ((isClosed_singleton.isOpen_compl.prod isOpen_univ).mem_nhds hr)).differentiableAt (by simp)
  have hi : HasFDerivAt (fun z : PoleModel => (z, r))
      (ContinuousLinearMap.inl ℝ PoleModel ℝ) x :=
    (hasFDerivAt_id x).prodMk (hasFDerivAt_const r x)
  have hco := (hp.hasFDerivAt.comp x hi).fderiv
  have hd := cartesianDirection_contMDiffOn.contMDiffAt
    (isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ offZero from hx))
  have hval : ContMDiff 𝓘₃ 𝓘₄ ∞ (Subtype.val : S³ → PoleModel) := contMDiff_coe_sphere
  have hchain := mfderiv_comp x (hval.mdifferentiableAt (by simp)) (hd.mdifferentiableAt (by simp))
  rw [mfderiv_eq_fderiv] at hchain
  have hsp : (fun z => polarCartesian (z, r)) =
      r • ((Subtype.val : S³ → PoleModel) ∘ cartesianDirection) := rfl
  have hc := DFunLike.congr_fun hco v
  change fderiv ℝ (fun z => polarCartesian (z, r)) x v =
    fderiv ℝ polarCartesian (x, r) (v, 0) at hc
  rw [← hc, hsp, fderiv_const_smul]
  · change r • (fderiv ℝ ((Subtype.val : S³ → PoleModel) ∘ cartesianDirection) x) v = _
    exact congrArg (r • ·) (DFunLike.congr_fun hchain v)
  · exact ((hval.contMDiffAt.comp x hd).contDiffAt).differentiableAt (by simp)

theorem fderiv_polarCartesian_radial {x : PoleModel} (hx : x ≠ 0) (r : ℝ) :
    fderiv ℝ polarCartesian (x, r) (0, 1) = (cartesianDirection x).val := by
  have hr : (x, r) ∈ offZero ×ˢ (univ : Set ℝ) := ⟨hx, mem_univ _⟩
  have hp := (polarCartesian_contDiffOn.contDiffAt
    ((isClosed_singleton.isOpen_compl.prod isOpen_univ).mem_nhds hr)).differentiableAt (by simp)
  have h := DFunLike.congr_fun
    ((hp.hasFDerivAt.comp r (hasFDerivAt_prodMk_right (𝕜 := ℝ) x r)).fderiv) (1 : ℝ)
  change fderiv ℝ (fun t => shellSphereParameter t (cartesianDirection x)) r 1 =
    fderiv ℝ polarCartesian (x, r) (0, 1) at h
  exact h.symm.trans (fderiv_shellSphereParameter_radial _ _)

/-- Differential of the polar map in both variables. -/
theorem fderiv_polarCartesian_apply {x : PoleModel} (hx : x ≠ 0) (r : ℝ)
    (v : PoleModel) (w : ℝ) :
    fderiv ℝ polarCartesian (x, r) (v, w) =
      w • (cartesianDirection x).val +
        r • (show PoleModel from mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) (cartesianDirection x)
          (mfderiv 𝓘₄ 𝓘₃ cartesianDirection x v)) := by
  have hs : (v, w) = ((v, 0) : PoleModel × ℝ) + w • ((0, 1) : PoleModel × ℝ) := by
    ext <;> simp
  rw [hs, map_add, map_smul, fderiv_polarCartesian_space hx, fderiv_polarCartesian_radial hx,
    add_comm]

/-- The radius section leaves a tangent vector's Cartesian projection intact. -/
theorem fderiv_cartesianRadialSection_fst {x : PoleModel} (hx : x ≠ 0) (v : PoleModel) :
    (fderiv ℝ cartesianRadialSection x v).1 = v := by
  have hN : ContDiffAt ℝ ∞ (fun y : PoleModel => ‖y‖) x := contDiffAt_norm ℝ hx
  have hn := (hN.differentiableAt (by simp)).hasFDerivAt
  rw [show fderiv ℝ cartesianRadialSection x = _ from
    ((hasFDerivAt_id x).prodMk hn).fderiv]
  rfl

/-- Ambient angular lift of the actual initial one-form. -/
def cartesianInnerLift (inner : DifferentialForm 𝓘₃ S³ 1) : PoleModel → CartesianOneForm :=
  coordinatePullback inner cartesianDirection

theorem cartesianInnerLift_smooth (inner : DifferentialForm 𝓘₃ S³ 1) :
    ContDiffOn ℝ ∞ (cartesianInnerLift inner) offZero :=
  fun _ hx => ((coordinatePullback_germ inner isClosed_singleton.isOpen_compl
    cartesianDirection_contMDiffOn hx).1).contDiffWithinAt

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

namespace OrdinaryCut

variable (C : OrdinaryCut T q)

omit [I.Boundaryless] in
/-- Actual exterior curvature error pulled back by the polar map. -/
def cartesianPolarError (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm) :
    PoleModel × ℝ → PolarTwoForm :=
  fun z => (C.exteriorCoordinateCurvature E (polarCartesian z) - F₀).compContinuousLinearMap
    (fderiv ℝ polarCartesian z)

omit [I.Boundaryless] in
/-- The radial cylinder solution evaluated along the Cartesian radius section. -/
def cartesianRadialPrimitive (E : MarkedPrimitive T (twicePunctured p q))
    (F₀ : PoleTwoForm) (s : ℝ) (inner : DifferentialForm 𝓘₃ S³ 1) : PoleModel → CartesianOneForm :=
  fun x => (radialCylinderPrimitive (C.cartesianPolarError E F₀)
    (cartesianInnerLift inner) s (cartesianRadialSection x)).compContinuousLinearMap
      (fderiv ℝ cartesianRadialSection x)

variable {s : ℝ} (hs : 0 < s)
  (hball : closedBall (0 : PoleModel) (2 * s) ⊆ C.freeChart)

private abbrev polarDomain (s : ℝ) : Set (PoleModel × ℝ) :=
  offZero ×ˢ Ioo 0 (2 * s)

private theorem polarDomain_open (s : ℝ) : IsOpen (polarDomain s) :=
  isClosed_singleton.isOpen_compl.prod isOpen_Ioo

private abbrev errorDomain : Set PoleModel := C.chart.chart.target ∩ offZero

omit [I.Boundaryless] hs in
include hball in
private theorem polarCartesian_mem_errorDomain :
    MapsTo polarCartesian (polarDomain s) C.errorDomain := by
  intro z hz
  have hn : ‖polarCartesian z‖ = z.2 := by
    rw [polarCartesian, norm_smul, Real.norm_of_nonneg hz.2.1.le,
      mem_sphere_zero_iff_norm.mp (cartesianDirection z.1).property, mul_one]
  have hzball : polarCartesian z ∈ closedBall (0 : PoleModel) (2 * s) := by
    rw [mem_closedBall_zero_iff, hn]
    exact hz.2.2.le
  exact ⟨(hball hzball).1, norm_ne_zero_iff.mp (hn.trans_ne hz.2.1.ne')⟩

private theorem cartesianCurvatureError_germ
    (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm)
    {x : PoleModel} (hx : x ∈ C.errorDomain) :
    ContDiffAt ℝ ∞ (fun z => C.exteriorCoordinateCurvature E z - F₀) x ∧
      extDeriv (fun z => C.exteriorCoordinateCurvature E z - F₀) x = 0 := by
  obtain ⟨hB, hd⟩ := C.exteriorCoordinateCurvature_germ E hx.1 hx.2
  refine ⟨hB.sub contDiffAt_const, ?_⟩
  have hc : fderiv ℝ (fun _ : PoleModel => F₀) x = 0 := (hasFDerivAt_const F₀ x).fderiv
  change alternatizeUncurryFin
    (fderiv ℝ (C.exteriorCoordinateCurvature E - (fun _ => F₀)) x) = 0
  rw [fderiv_sub (hB.differentiableAt (by simp)) (differentiableAt_const F₀), hc, sub_zero]
  exact hd

include hball in
theorem cartesianPolarError_smooth (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm) :
    ContDiffOn ℝ ∞ (C.cartesianPolarError E F₀) (polarDomain s) :=
  DifferentialForm.contDiffOn_pullback_infty polarCartesian
    (fun z => C.exteriorCoordinateCurvature E z - F₀)
    (polarCartesian_contDiffOn.mono (prod_mono_right (subset_univ _)))
    (fun _ hz => (C.cartesianCurvatureError_germ E F₀ hz).1.contDiffWithinAt)
    (C.polarCartesian_mem_errorDomain hball) (polarDomain_open s)

include hball in
theorem cartesianPolarError_closed (E : MarkedPrimitive T (twicePunctured p q)) (F₀ : PoleTwoForm)
    (z : PoleModel × ℝ) (hz : z ∈ polarDomain s) :
    extDeriv (C.cartesianPolarError E F₀) z = 0 := by
  obtain ⟨hB, hd⟩ := C.cartesianCurvatureError_germ E F₀ (C.polarCartesian_mem_errorDomain hball hz)
  have hP := polarCartesian_contDiffOn.contDiffAt
    ((isClosed_singleton.isOpen_compl.prod isOpen_univ).mem_nhds
      (show z ∈ offZero ×ˢ (univ : Set ℝ) from ⟨hz.1, mem_univ _⟩))
  change extDeriv (fun y => ContinuousAlternatingMap.compContinuousLinearMap
    (C.exteriorCoordinateCurvature E (polarCartesian y) - F₀) (fderiv ℝ polarCartesian y)) z = 0
  rw [extDeriv_pullback (hB.differentiableAt (by simp)) hP
    (by simp [minSmoothness_of_isRCLikeNormedField]), hd]
  rfl

include hs hball in
theorem cartesianInnerLift_derivative (E : MarkedPrimitive T (twicePunctured p q))
    (F₀ : PoleTwoForm) (inner : DifferentialForm 𝓘₃ S³ 1)
    (hinner : inner.exteriorDerivative = C.shellSphereError hs hball E F₀)
    {x : PoleModel} (hx : x ≠ 0) :
    extDeriv (cartesianInnerLift inner) x = cylinderHorizontal (C.cartesianPolarError E F₀ (x, s)) := by
  rw [cartesianInnerLift, (coordinatePullback_germ inner isClosed_singleton.isOpen_compl
    cartesianDirection_contMDiffOn (show x ∈ offZero from hx)).2, hinner]
  apply ContinuousAlternatingMap.ext
  intro v
  let n := cartesianDirection x
  let D := mfderiv 𝓘₄ 𝓘₃ cartesianDirection x
  let J := mfderiv 𝓘₃ 𝓘₄ (Subtype.val : S³ → PoleModel) n
  let B := C.exteriorCoordinateCurvature E (shellSphereParameter s n) - F₀
  change C.shellSphereError hs hball E F₀ n (fun i => D (v i)) =
    B (fun i => fderiv ℝ polarCartesian (x, s) (v i, 0))
  simp only [fderiv_polarCartesian_space hx]
  have htuple : (fun i => D (v i)) = ![D (v 0), D (v 1)] := by
    funext i
    fin_cases i <;> rfl
  rw [htuple, C.shellSphereError_apply hs hball E F₀]
  rw [← C.exteriorCoordinateCurvature_apply E
    (C.shellSphereParameter_mem_chart hs hball n) (shellSphereParameter_ne_zero hs n)]
  change s ^ 2 * B ![J (D (v 0)), J (D (v 1))] = B (fun i => s • J (D (v i)))
  have htuple' : (![J (D (v 0)), J (D (v 1))] : Fin 2 → PoleModel) =
      (fun i => J (D (v i))) := by
    funext i
    fin_cases i <;> rfl
  rw [htuple']
  simpa only [Fin.prod_univ_two, pow_two, smul_eq_mul] using
    (B.map_smul_univ (fun _ => s) (fun i => J (D (v i)))).symm

private theorem section_mapsTo (hs : 0 < s) :
    MapsTo cartesianRadialSection (dyadicOpen s : Set PoleModel) (polarDomain s) := by
  intro x hx
  have h : s < ‖x‖ ∧ ‖x‖ < 2 * s := hx
  exact ⟨norm_pos_iff.mp (hs.trans h.1), hs.trans h.1, h.2⟩

private theorem dyadic_subset_offZero (hs : 0 < s) :
    (dyadicOpen s : Set PoleModel) ⊆ offZero :=
  fun _ hx => (section_mapsTo hs hx).1

include hs hball in
theorem contDiffOn_cartesianRadialPrimitive (E : MarkedPrimitive T (twicePunctured p q))
    (F₀ : PoleTwoForm) (inner : DifferentialForm 𝓘₃ S³ 1) :
    ContDiffOn ℝ ∞ (C.cartesianRadialPrimitive E F₀ s inner) (dyadicOpen s : Set PoleModel) := by
  have hsJ : s ∈ Ioo 0 (2 * s) := ⟨hs, by linarith⟩
  exact DifferentialForm.contDiffOn_pullback_infty cartesianRadialSection
    (radialCylinderPrimitive (C.cartesianPolarError E F₀) (cartesianInnerLift inner) s)
    (cartesianRadialSection_contDiffOn.mono (dyadic_subset_offZero hs))
    (contDiffOn_radialCylinderPrimitive isClosed_singleton.isOpen_compl isOpen_Ioo
      (convex_Ioo _ _) hsJ (C.cartesianPolarError_smooth hball E F₀) (cartesianInnerLift_smooth inner))
    (section_mapsTo hs) (dyadicOpen s).isOpen

include hs hball in
theorem extDeriv_cartesianRadialPrimitive (E : MarkedPrimitive T (twicePunctured p q))
    (F₀ : PoleTwoForm) (inner : DifferentialForm 𝓘₃ S³ 1)
    (hinner : inner.exteriorDerivative = C.shellSphereError hs hball E F₀)
    {x : PoleModel} (hx : x ∈ (dyadicOpen s : Set PoleModel)) :
    extDeriv (C.cartesianRadialPrimitive E F₀ s inner) x = C.exteriorCoordinateCurvature E x - F₀ := by
  let A := radialCylinderPrimitive (C.cartesianPolarError E F₀) (cartesianInnerLift inner) s
  have hsJ : s ∈ Ioo 0 (2 * s) := ⟨hs, by linarith⟩
  have hrad : s < ‖x‖ ∧ ‖x‖ < 2 * s := hx
  have hz := section_mapsTo hs hx
  have hx₀ : x ≠ 0 := hz.1
  have hq := cartesianRadialSection_contDiffOn.contDiffAt
    (isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ offZero from hz.1))
  have hA : ContDiffAt ℝ ∞ A (cartesianRadialSection x) :=
    (contDiffOn_radialCylinderPrimitive isClosed_singleton.isOpen_compl isOpen_Ioo (convex_Ioo _ _)
      hsJ (C.cartesianPolarError_smooth hball E F₀) (cartesianInnerLift_smooth inner)).contDiffAt
      ((polarDomain_open s).mem_nhds hz)
  change extDeriv (fun y => (A (cartesianRadialSection y)).compContinuousLinearMap
    (fderiv ℝ cartesianRadialSection y)) x = _
  rw [extDeriv_pullback (hA.differentiableAt (by simp)) hq
    (by simp [minSmoothness_of_isRCLikeNormedField])]
  have hfull : extDeriv A (cartesianRadialSection x) = C.cartesianPolarError E F₀ (cartesianRadialSection x) :=
    extDeriv_radialCylinderPrimitive isClosed_singleton.isOpen_compl isOpen_Ioo (convex_Ioo _ _)
      hsJ hz.2 hrad.1.le (C.cartesianPolarError_smooth hball E F₀)
      (C.cartesianPolarError_closed hball E F₀) (cartesianInnerLift_smooth inner)
      (fun _ hx' => C.cartesianInnerLift_derivative hs hball E F₀ inner hinner hx') hz.1
  rw [hfull]
  change ContinuousAlternatingMap.compContinuousLinearMap
    (ContinuousAlternatingMap.compContinuousLinearMap
      (C.exteriorCoordinateCurvature E (polarCartesian (cartesianRadialSection x)) - F₀)
      (fderiv ℝ polarCartesian (cartesianRadialSection x)))
    (fderiv ℝ cartesianRadialSection x) = _
  rw [polarCartesian_radialSection hx₀]
  have hP := polarCartesian_contDiffOn.contDiffAt
    ((isClosed_singleton.isOpen_compl.prod isOpen_univ).mem_nhds
      (show cartesianRadialSection x ∈ offZero ×ˢ (univ : Set ℝ) from ⟨hz.1, mem_univ _⟩))
  have heq : polarCartesian ∘ cartesianRadialSection =ᶠ[𝓝 x] id := by
    filter_upwards [isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ offZero from hz.1)] with y hy
    exact polarCartesian_radialSection hy
  have hcomp := fderiv_comp x (hP.differentiableAt (by simp)) (hq.differentiableAt (by simp))
  rw [heq.fderiv_eq, fderiv_id] at hcomp
  apply ContinuousAlternatingMap.ext
  intro v
  change (C.exteriorCoordinateCurvature E x - F₀)
      (fun i => ((fderiv ℝ polarCartesian (cartesianRadialSection x)).comp
          (fderiv ℝ cartesianRadialSection x)) (v i)) =
    (C.exteriorCoordinateCurvature E x - F₀) v
  rw [← hcomp]
  rfl

end OrdinaryCut
end SmoothPoincare.QAF
