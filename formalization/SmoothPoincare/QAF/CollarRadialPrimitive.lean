import SmoothPoincare.QAF.CartesianRadialPrimitive

/-! # Relative radial primitive on a two-sided Cartesian collar

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF-F10-E03b, the radial integral in `lem:ball-match`.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Filter Manifold MeasureTheory Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

set_option backward.isDefEq.respectTransparency false

local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "S³" => Metric.sphere (0 : PoleModel) 1
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

private abbrev offZero : Set PoleModel := ({0} : Set PoleModel)ᶜ
private abbrev PolarTwoForm := (PoleModel × ℝ) [⋀^Fin 2]→L[ℝ] ℝ

/-- The open Cartesian annulus between the radii `lo` and `hi`. -/
def cartesianAnnulus (lo hi : ℝ) : Set PoleModel := {x | lo < ‖x‖ ∧ ‖x‖ < hi}

theorem isOpen_cartesianAnnulus (lo hi : ℝ) : IsOpen (cartesianAnnulus lo hi) :=
  isOpen_Ioo.preimage continuous_norm

private abbrev collarCylinder (lo hi : ℝ) : Set (PoleModel × ℝ) := offZero ×ˢ Ioo lo hi

private theorem collarCylinder_open (lo hi : ℝ) : IsOpen (collarCylinder lo hi) :=
  isClosed_singleton.isOpen_compl.prod isOpen_Ioo

private theorem polarCartesian_contDiffAt {x : PoleModel} (hx : x ≠ 0) (r : ℝ) :
    ContDiffAt ℝ ∞ polarCartesian (x, r) :=
  polarCartesian_contDiffOn.contDiffAt
    ((isClosed_singleton.isOpen_compl.prod isOpen_univ).mem_nhds
      (show (x, r) ∈ offZero ×ˢ (univ : Set ℝ) from ⟨hx, mem_univ _⟩))

private theorem section_mem_collarCylinder {lo hi : ℝ} (hlo : 0 < lo)
    {x : PoleModel} (hx : x ∈ cartesianAnnulus lo hi) :
    cartesianRadialSection x ∈ collarCylinder lo hi :=
  ⟨norm_pos_iff.mp (hlo.trans hx.1), hx⟩

private def collarPolarForm (B : PoleModel → PoleTwoForm) (z : PoleModel × ℝ) : PolarTwoForm :=
  (B (polarCartesian z)).compContinuousLinearMap (fderiv ℝ polarCartesian z)

private theorem polarCartesian_mapsTo {lo hi : ℝ} (hlo : 0 < lo) :
    MapsTo polarCartesian (collarCylinder lo hi) (cartesianAnnulus lo hi) := by
  intro z hz
  have hn : ‖polarCartesian z‖ = z.2 := by
    rw [polarCartesian, norm_smul, Real.norm_of_nonneg (hlo.trans hz.2.1).le,
      mem_sphere_zero_iff_norm.mp (cartesianDirection z.1).property, mul_one]
  change lo < ‖polarCartesian z‖ ∧ ‖polarCartesian z‖ < hi
  rw [hn]
  exact hz.2

private theorem collarPolarForm_smooth {lo hi : ℝ} (hlo : 0 < lo)
    {B : PoleModel → PoleTwoForm} (hB : ContDiffOn ℝ ∞ B (cartesianAnnulus lo hi)) :
    ContDiffOn ℝ ∞ (collarPolarForm B) (collarCylinder lo hi) :=
  DifferentialForm.contDiffOn_pullback_infty polarCartesian B
    (polarCartesian_contDiffOn.mono (prod_mono_right (subset_univ _)))
    hB (polarCartesian_mapsTo hlo) (collarCylinder_open lo hi)

private theorem collarPolarForm_closed {lo hi : ℝ} (hlo : 0 < lo)
    {B : PoleModel → PoleTwoForm} (hB : ContDiffOn ℝ ∞ B (cartesianAnnulus lo hi))
    (hclosed : ∀ x ∈ cartesianAnnulus lo hi, extDeriv B x = 0) :
    ∀ z ∈ collarCylinder lo hi, extDeriv (collarPolarForm B) z = 0 := by
  rintro ⟨x, r⟩ hz
  have hp := polarCartesian_mapsTo hlo hz
  have hd := hB.contDiffAt ((isOpen_cartesianAnnulus lo hi).mem_nhds hp)
  unfold collarPolarForm
  rw [extDeriv_pullback (hd.differentiableAt (by simp)) (polarCartesian_contDiffAt hz.1 r)
    (by simp [minSmoothness_of_isRCLikeNormedField]), hclosed _ hp]
  rfl

private theorem collarPolarForm_horizontal_zero {B : PoleModel → PoleTwoForm} {s : ℝ}
    (htrace : ∀ n : S³, (B (shellSphereParameter s n)).compContinuousLinearMap
      (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n) = 0) {x : PoleModel} (hx : x ≠ 0) :
    cylinderHorizontal (collarPolarForm B (x, s)) = 0 := by
  apply ContinuousAlternatingMap.ext
  intro v
  let n := cartesianDirection x
  let D := mfderiv 𝓘₄ 𝓘₃ cartesianDirection x
  have h := DFunLike.congr_fun (htrace n) (D ∘ v)
  change B (shellSphereParameter s n)
    (fun i => mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n (D (v i))) = 0 at h
  simp only [n, D, mfderiv_shellSphereParameter, _root_.smul_apply] at h
  change B (shellSphereParameter s n) (fun i => fderiv ℝ polarCartesian (x, s) (v i, 0)) = 0
  simp only [n, fderiv_polarCartesian_space hx]
  convert h using 3

private theorem radialIncrement_intervalIntegrable {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Set E} {J : Set ℝ}
    (hconv : Convex ℝ J) {η : E × ℝ → (E × ℝ) [⋀^Fin 2]→L[ℝ] ℝ}
    (hη : ContinuousOn η (U ×ˢ J)) {x : E} (hx : x ∈ U)
    {s r : ℝ} (hs : s ∈ J) (hr : r ∈ J) :
    IntervalIntegrable (fun t => contractCylinderTime (η (x, t))) volume s r :=
  ((contractCylinderTime (E := E)).continuous.comp_continuousOn
    (hη.comp (continuous_const.prodMk continuous_id).continuousOn
      (fun _ ht => ⟨hx, hconv.ordConnected.uIcc_subset hs hr ht⟩))).intervalIntegrable

/-- Rebase the signed integral temporarily below the point of differentiation.
The horizontal derivative of the new initial value supplies the initial trace. -/
private theorem extDeriv_collarCylinderPrimitive {lo s hi : ℝ}
    (hs : s ∈ Ioo lo hi) {η : PoleModel × ℝ → PolarTwoForm}
    (hη : ContDiffOn ℝ ∞ η (collarCylinder lo hi))
    (hclosed : ∀ z ∈ collarCylinder lo hi, extDeriv η z = 0)
    (hzero : ∀ x ∈ offZero, cylinderHorizontal (η (x, s)) = 0)
    {x : PoleModel} {r : ℝ} (hz : (x, r) ∈ collarCylinder lo hi) :
    extDeriv (radialCylinderPrimitive η 0 s) (x, r) = η (x, r) := by
  obtain ⟨t, hlt, htr⟩ := exists_between hz.2.1
  have ht : t ∈ Ioo lo hi := ⟨hlt, htr.trans hz.2.2⟩
  let initial (y : PoleModel) := radialIncrement η s (y, t)
  have hU : IsOpen offZero := isClosed_singleton.isOpen_compl
  have hJ : IsOpen (Ioo lo hi) := isOpen_Ioo
  have hconv : Convex ℝ (Ioo lo hi) := convex_Ioo lo hi
  have hinitial : ContDiffOn ℝ ∞ initial offZero :=
    (contDiffOn_radialIncrement hU hJ hconv hs hη).comp
      (contDiff_id.prodMk contDiff_const).contDiffOn (fun _ hy => ⟨hy, ht⟩)
  have hid (y : PoleModel) (hy : y ∈ offZero) : extDeriv initial y =
      cylinderHorizontal (η (y, t)) := by
    dsimp only [initial]
    rw [extDeriv_radialIncrement_horizontal hU hJ hconv hs ht hη hclosed hy,
      hzero y hy, sub_zero]
  have heq : radialCylinderPrimitive η 0 s =ᶠ[𝓝 (x, r)]
      radialCylinderPrimitive η initial t := by
    filter_upwards [(collarCylinder_open lo hi).mem_nhds hz] with y hy
    have h := intervalIntegral.integral_add_adjacent_intervals
      (radialIncrement_intervalIntegrable hconv hη.continuousOn hy.1 hs ht)
      (radialIncrement_intervalIntegrable hconv hη.continuousOn hy.1 ht hy.2)
    simp only [radialCylinderPrimitive, Pi.zero_apply, zero_add, initial, radialIncrement]
    rw [h]
  rw [heq.extDeriv_eq]
  exact extDeriv_radialCylinderPrimitive hU hJ hconv ht hz.2 htr.le hη hclosed hinitial hid hz.1

/-- Integrate the mixed polar component from `s` to the physical radius.
The covector is evaluated in the original Cartesian tangent space. -/
def collarRadialPrimitive (B : PoleModel → PoleTwoForm) (s : ℝ) (x : PoleModel) :
    PoleModel [⋀^Fin 1]→L[ℝ] ℝ :=
  radialIncrement (collarPolarForm B) s (cartesianRadialSection x)

private theorem collarRadialPrimitive_eq_pullback (B : PoleModel → PoleTwoForm) (s : ℝ)
    {x : PoleModel} (hx : x ≠ 0) :
    collarRadialPrimitive B s x =
      (radialCylinderPrimitive (collarPolarForm B) 0 s (cartesianRadialSection x)).compContinuousLinearMap
        (fderiv ℝ cartesianRadialSection x) := by
  apply ContinuousAlternatingMap.ext
  intro v
  have h : (fun i => (fderiv ℝ cartesianRadialSection x (v i)).1) = v := by
    funext i
    exact fderiv_cartesianRadialSection_fst hx (v i)
  simp only [collarRadialPrimitive, radialCylinderPrimitive, Pi.zero_apply, zero_add,
    compContinuousLinearMap_apply]
  change _ = radialIncrement (collarPolarForm B) s (cartesianRadialSection x)
    (fun i => (fderiv ℝ cartesianRadialSection x (v i)).1)
  rw [h]

theorem contDiffOn_collarRadialPrimitive {lo s hi : ℝ} (hlo : 0 < lo)
    (hs : s ∈ Ioo lo hi) {B : PoleModel → PoleTwoForm}
    (hB : ContDiffOn ℝ ∞ B (cartesianAnnulus lo hi)) :
    ContDiffOn ℝ ∞ (collarRadialPrimitive B s) (cartesianAnnulus lo hi) :=
  (contDiffOn_radialIncrement isClosed_singleton.isOpen_compl isOpen_Ioo (convex_Ioo lo hi)
    hs (collarPolarForm_smooth hlo hB)).comp
    (cartesianRadialSection_contDiffOn.mono (fun _ hx => (section_mem_collarCylinder hlo hx).1))
    (fun _ hx => section_mem_collarCylinder hlo hx)

theorem extDeriv_collarRadialPrimitive {lo s hi : ℝ} (hlo : 0 < lo)
    (hs : s ∈ Ioo lo hi) {B : PoleModel → PoleTwoForm}
    (hB : ContDiffOn ℝ ∞ B (cartesianAnnulus lo hi))
    (hclosed : ∀ x ∈ cartesianAnnulus lo hi, extDeriv B x = 0)
    (htrace : ∀ n : S³, (B (shellSphereParameter s n)).compContinuousLinearMap
      (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n) = 0)
    {x : PoleModel} (hx : x ∈ cartesianAnnulus lo hi) :
    extDeriv (collarRadialPrimitive B s) x = B x := by
  let A := radialCylinderPrimitive (collarPolarForm B) 0 s
  have hz := section_mem_collarCylinder hlo hx
  have hx₀ : x ≠ 0 := hz.1
  have hq := cartesianRadialSection_contDiffOn.contDiffAt
    (isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ offZero from hx₀))
  have hA : ContDiffAt ℝ ∞ A (cartesianRadialSection x) :=
    (contDiffOn_radialCylinderPrimitive isClosed_singleton.isOpen_compl isOpen_Ioo
      (convex_Ioo lo hi) hs (collarPolarForm_smooth hlo hB) contDiffOn_const).contDiffAt
      ((collarCylinder_open lo hi).mem_nhds hz)
  have heq : collarRadialPrimitive B s =ᶠ[𝓝 x]
      fun y => (A (cartesianRadialSection y)).compContinuousLinearMap
        (fderiv ℝ cartesianRadialSection y) := by
    filter_upwards [isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ offZero from hx₀)] with y hy
    exact collarRadialPrimitive_eq_pullback B s hy
  rw [heq.extDeriv_eq, extDeriv_pullback (hA.differentiableAt (by simp)) hq
    (by simp [minSmoothness_of_isRCLikeNormedField])]
  have hfull : extDeriv A (cartesianRadialSection x) =
      collarPolarForm B (cartesianRadialSection x) :=
    extDeriv_collarCylinderPrimitive hs (collarPolarForm_smooth hlo hB)
      (collarPolarForm_closed hlo hB hclosed)
      (fun _ hy => collarPolarForm_horizontal_zero htrace hy) hz
  rw [hfull, collarPolarForm, compContinuousLinearMap_compContinuousLinearMap,
    polarCartesian_radialSection hx₀]
  have hid : polarCartesian ∘ cartesianRadialSection =ᶠ[𝓝 x] id := by
    filter_upwards [isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ offZero from hx₀)] with y hy
    exact polarCartesian_radialSection hy
  have hcomp := fderiv_comp x ((polarCartesian_contDiffAt hx₀ ‖x‖).differentiableAt (by simp))
    (hq.differentiableAt (by simp))
  rw [hid.fderiv_eq, fderiv_id] at hcomp
  rw [← hcomp, compContinuousLinearMap_id]

theorem collarRadialPrimitive_zero_on_cut (B : PoleModel → PoleTwoForm) {x : PoleModel} {s : ℝ}
    (hx : ‖x‖ = s) : collarRadialPrimitive B s x = 0 := by
  simp [collarRadialPrimitive, radialIncrement, cartesianRadialSection, hx]

private theorem fderiv_polarCartesian_euler {x : PoleModel} (hx : x ≠ 0) (r : ℝ) :
    fderiv ℝ polarCartesian (x, r) (x, 0) = 0 := by
  let L := (ContinuousLinearMap.id ℝ ℝ).smulRight x
  have hL : HasDerivAt (fun t : ℝ => (t • x, r)) (x, 0) 1 := by
    have h := (L.hasFDerivAt (x := (1 : ℝ))).prodMk (hasFDerivAt_const r (1 : ℝ))
    simpa [L] using h.hasDerivAt
  have hd : HasDerivAt (fun t : ℝ => polarCartesian (t • x, r))
      (fderiv ℝ polarCartesian (x, r) (x, 0)) 1 := by
    have h := (polarCartesian_contDiffAt hx r).differentiableAt (by simp)
    exact h.hasFDerivAt.comp_hasDerivAt_of_eq 1 hL (by simp)
  have heq : (fun t : ℝ => polarCartesian (t • x, r)) =ᶠ[𝓝 (1 : ℝ)]
      fun _ => polarCartesian (x, r) := by
    filter_upwards [Ioi_mem_nhds zero_lt_one] with t ht
    have ht₀ : 0 < t := ht
    change r • (cartesianDirection (t • x)).val = r • (cartesianDirection x).val
    apply congrArg (r • ·)
    rw [cartesianDirection_val (smul_ne_zero ht₀.ne' hx),
      cartesianDirection_val hx, norm_smul, Real.norm_of_nonneg ht₀.le, smul_smul,
      mul_inv_rev, mul_assoc, inv_mul_cancel₀ ht₀.ne', mul_one]
  exact hd.unique ((hasDerivAt_const 1 (polarCartesian (x, r))).congr_of_eventuallyEq heq)

/-- Evaluation of the constructed covector is the signed physical ray integral. -/
theorem collarRadialPrimitive_apply {lo s hi : ℝ} (hlo : 0 < lo)
    (hs : s ∈ Ioo lo hi) {B : PoleModel → PoleTwoForm}
    (hB : ContDiffOn ℝ ∞ B (cartesianAnnulus lo hi))
    {x : PoleModel} (hx : x ∈ cartesianAnnulus lo hi) (v : PoleModel) :
    collarRadialPrimitive B s x ![v] = ∫ t in s..‖x‖,
      B (shellSphereParameter t (cartesianDirection x))
        ![(cartesianDirection x).val, fderiv ℝ polarCartesian (x, t) (v, 0)] := by
  have hx₀ : x ≠ 0 := (section_mem_collarCylinder hlo hx).1
  have hr : ‖x‖ ∈ Ioo lo hi := hx
  let ev := ContinuousAlternatingMap.apply ℝ PoleModel ℝ ![v]
  change ev (∫ t in s..‖x‖, contractCylinderTime (collarPolarForm B (x, t))) = _
  rw [← ev.intervalIntegral_comp_comm
    (radialIncrement_intervalIntegrable (convex_Ioo lo hi)
      (collarPolarForm_smooth hlo hB).continuousOn hx₀ hs hr)]
  apply intervalIntegral.integral_congr
  intro t _
  change contractCylinderTime (collarPolarForm B (x, t)) ![v] = _
  rw [contractCylinderTime_apply]
  change B (shellSphereParameter t (cartesianDirection x))
    (fderiv ℝ polarCartesian (x, t) ∘ ![(0, 1), (v, 0)]) = _
  congr 1
  funext i
  fin_cases i
  · exact fderiv_polarCartesian_radial hx₀ t
  · rfl

/-- The Euler vector spans the physical normal at every point of the collar. -/
theorem collarRadialPrimitive_euler_zero {lo s hi : ℝ} (hlo : 0 < lo)
    (hs : s ∈ Ioo lo hi) {B : PoleModel → PoleTwoForm}
    (hB : ContDiffOn ℝ ∞ B (cartesianAnnulus lo hi))
    {x : PoleModel} (hx : x ∈ cartesianAnnulus lo hi) : collarRadialPrimitive B s x ![x] = 0 := by
  have hx₀ : x ≠ 0 := (section_mem_collarCylinder hlo hx).1
  rw [collarRadialPrimitive_apply hlo hs hB hx]
  calc
    _ = ∫ _ in s..‖x‖, (0 : ℝ) := by
      apply intervalIntegral.integral_congr
      intro t _
      dsimp only
      rw [fderiv_polarCartesian_euler hx₀ t]
      exact (B _).map_coord_zero 1 (by rfl)
    _ = 0 := by simp

/-- The relative primitive exists on the full open two-sided Cartesian collar.
Its full exterior derivative recovers `B`, and the entire covector vanishes at the cut. -/
theorem exists_collarRadialPrimitive {lo s hi : ℝ} (hlo : 0 < lo) (hls : lo < s) (hsh : s < hi)
    {B : PoleModel → PoleTwoForm} (hB : ContDiffOn ℝ ∞ B (cartesianAnnulus lo hi))
    (hclosed : ∀ x ∈ cartesianAnnulus lo hi, extDeriv B x = 0)
    (htrace : ∀ n : S³, (B (shellSphereParameter s n)).compContinuousLinearMap
      (mfderiv 𝓘₃ 𝓘₄ (shellSphereParameter s) n) = 0) :
    ∃ Θ : PoleModel → PoleModel [⋀^Fin 1]→L[ℝ] ℝ,
      Θ = collarRadialPrimitive B s ∧ ContDiffOn ℝ ∞ Θ (cartesianAnnulus lo hi) ∧
      (∀ x ∈ cartesianAnnulus lo hi, extDeriv Θ x = B x) ∧
      (∀ x, ‖x‖ = s → Θ x = 0) ∧ (∀ x ∈ cartesianAnnulus lo hi, Θ x ![x] = 0) := by
  have hs : s ∈ Ioo lo hi := ⟨hls, hsh⟩
  exact ⟨collarRadialPrimitive B s, rfl, contDiffOn_collarRadialPrimitive hlo hs hB,
    fun _ hx => extDeriv_collarRadialPrimitive hlo hs hB hclosed htrace hx,
    fun _ hx => collarRadialPrimitive_zero_on_cut B hx,
    fun _ hx => collarRadialPrimitive_euler_zero hlo hs hB hx⟩

end SmoothPoincare.QAF
