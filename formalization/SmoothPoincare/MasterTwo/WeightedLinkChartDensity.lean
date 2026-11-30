import SmoothPoincare.MasterTwo.WeightedPartitionCover
import DifferentialGeometry.Geometry.Metric.Euclidean.PolarCoordinates
import DifferentialGeometry.Geometry.Metric.Sphere.Round.Intrinsic
import DifferentialGeometry.Analysis.Integration.Measure.Parametric.Chart
import Mathlib.MeasureTheory.Function.Jacobian
import DifferentialGeometry.Analysis.Integration.Measure.ModelHaar
import Mathlib.MeasureTheory.Constructions.HaarToSphere

/-! # The radial sector of an original angular chart

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Frozen input `5d8c849` and the finite marked cover. Actual serving settings
are unavailable. The ambient and angular coordinates are Euclidean. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry
  DifferentialGeometry.Geometry.Riemannian DifferentialGeometry.Integral.Measure
  Filter Manifold Matrix MeasureTheory Metric Module Set
open scoped ContDiff ENNReal InnerProductSpace Manifold Topology

namespace SmoothPoincare.MasterTwo

private abbrev LinkModel := EuclideanSpace ℝ (Fin 3)
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "𝓘₃" => 𝓘(ℝ, LinkModel)
local notation "Link" => MarkedCrossSection

private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
private local instance : MeasurableSpace LinkModel := borel _
private local instance : BorelSpace LinkModel := ⟨rfl⟩

private def angularInverse (q : Link) : LinkModel → Link :=
  (extChartAt (𝓡 3) q).symm

private def angularDomain (q : Link) : Set LinkModel := (extChartAt (𝓡 3) q).target

private def linkSplit : PoleModel →L[ℝ] LinkModel × ℝ :=
  (show PoleModel →ₗ[ℝ] LinkModel × ℝ from
    { toFun := fun x => (WithLp.toLp 2 (fun i : Fin 3 => x i.succ), x 0)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }).toContinuousLinearMap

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
  exact ((euclideanPolarMap_smooth (n := 3)).comp_contMDiffOn
    (ha.prodMk hr.contMDiffOn)).contDiffOn

theorem markedLinkSectorMap_injOn (q : Link) :
    InjOn (markedLinkSectorMap q) (markedLinkSectorSource q) := by
  intro x hx y hy h
  have hz := euclideanPolarMap_injOn (n := 3)
    (show (angularInverse q (linkSplit x).1, (linkSplit x).2) ∈ _ from hx.2)
    (show (angularInverse q (linkSplit y).1, (linkSplit y).2) ∈ _ from hy.2) h
  have ha : (linkSplit x).1 = (linkSplit y).1 :=
    (extChartAt (𝓡 3) q).symm.injOn hx.1 hy.1 (congrArg Prod.fst hz)
  exact linkSplit_injective (Prod.ext ha (congrArg Prod.snd hz))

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
  have ha₀ : MDifferentiableAt 𝓘₃ (𝓡 3) (angularInverse q) (f x) :=
    ((contMDiffOn_extChartAt_symm q).contMDiffAt
      ((isOpen_extChartAt_target q).mem_nhds hx.1)).mdifferentiableAt (by simp)
  have ha : HasMFDerivAt 𝓘₄ (𝓡 3) a x
      ((mfderiv 𝓘₃ (𝓡 3) (angularInverse q) (f x)).comp
        ((ContinuousLinearMap.fst ℝ LinkModel ℝ).comp linkSplit)) :=
    ha₀.hasMFDerivAt.comp x hf
  have ht := ((euclideanPolarMap_smooth (n := 3)).mdifferentiable (by simp) (a x, r x)).hasMFDerivAt
    |>.comp x (ha.prodMk hr)
  have hd := DFunLike.congr_fun (ht.hasFDerivAt.fderiv) v
  change fderiv ℝ (markedLinkSectorMap q) x v = _ at *
  rw [hd, ContinuousLinearMap.comp_apply, euclideanPolarMap_mfderiv]
  rfl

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

end SmoothPoincare.MasterTwo
