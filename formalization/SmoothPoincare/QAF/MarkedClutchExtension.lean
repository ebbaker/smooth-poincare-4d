import SmoothPoincare.QAF.MarkedCompactSide
import SmoothPoincare.QAF.MarkedFramePasting
import SmoothPoincare.QAF.ClutchCollar
import Mathlib.Geometry.Manifold.ContMDiffMFDeriv

/-! # Installing a clutch interpolation in the original smooth chart

For Edward B. Baker III with OpenAI Codex, 1 December 2026. QAF-F09-E02,
R01–R09 §2. The compact-side frame and its smooth clutch homotopy are inputs.
-/

noncomputable section
open Bundle DifferentialGeometry Filter Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.QAF.MarkedEnd

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p : M} (T : MarkedEnd I p)

/-- Original punctured pole chart with radius strictly less than the larger marking radius. -/
def innerFrameCollar (a : ℝ) : Opens M :=
  T.neighborhood ⊓ ⟨T.poleChart.chart.source ∩ T.poleChart.chart ⁻¹' ball 0 a,
    T.poleChart.chart.contMDiffOn.continuousOn.isOpen_inter_preimage
      T.poleChart.chart.open_source isOpen_ball⟩

private theorem held_in_innerFrameCollar {a : ℝ} (ha : T.held < a) :
    T.heldTail ⊆ (T.innerFrameCollar a : Set M) :=
  fun _ hx => ⟨T.heldTail_subset hx, hx.1.2, closedBall_subset_ball ha hx.2⟩

/-- Outside the *closed* ball is the open domain on which the compact frame is supplied. -/
def outerFrameDomain (b : ℝ) (hb : b ≤ T.outer) : Opens M :=
  ⟨(T.poleChart.chart.symm '' closedBall 0 b)ᶜ,
    ((isCompact_closedBall (0 : PoleModel) b).image_of_continuousOn
      (T.poleChart.chart.symm.contMDiffOn.continuousOn.mono
        ((closedBall_subset_closedBall hb).trans T.ball_in_chart))).isClosed.isOpen_compl⟩

theorem outerFrameDomain_mem_iff {b : ℝ} (hb : b ≤ T.outer) (x : M) :
    x ∈ T.outerFrameDomain b hb ↔
      ¬(x ∈ T.poleChart.chart.source ∧ ‖T.poleChart.chart x‖ ≤ b) := by
  let φ := T.poleChart.chart.toOpenPartialHomeomorph
  have hball : closedBall 0 b ⊆ φ.target :=
    (closedBall_subset_closedBall hb).trans T.ball_in_chart
  change x ∉ φ.symm '' closedBall 0 b ↔ _
  rw [φ.symm_image_eq_source_inter_preimage hball]
  simp [φ]

/-- The actual compact complement of the outer pole ball is contained in
the open domain of the compact-side frame. -/
theorem compactSide_subset_outerFrameDomain {b r : ℝ} (hbr : b < r) (hr : r ≤ T.outer) :
    T.compactSide r ⊆ (T.outerFrameDomain b (hbr.le.trans hr) : Set M) := by
  intro x hx
  apply (T.outerFrameDomain_mem_iff (hbr.le.trans hr) x).mpr
  exact fun h => hx ⟨h.1, mem_ball_zero_iff.mpr (h.2.trans_lt hbr)⟩

private theorem frameDomain_cover {b : ℝ} (hb : b < T.outer) (hpos : 0 ≤ b) :
    T.outerFrameDomain b hb.le ⊔ T.neighborhood = poleOpen p := by
  ext x
  change x ∈ T.outerFrameDomain b hb.le ∨ x ∈ T.neighborhood ↔ x ≠ p
  rw [T.outerFrameDomain_mem_iff]
  constructor
  · rintro (hx | hx)
    · rintro rfl
      exact hx ⟨T.poleChart.pole_mem, by simpa [T.poleChart.pole_eq_zero] using hpos⟩
    · exact hx.1
  · intro hx
    by_cases hin : x ∈ T.poleChart.chart.source ∧ ‖T.poleChart.chart x‖ ≤ b
    · exact Or.inr ⟨hx, hin.1, mem_ball_zero_iff.mpr (hin.2.trans_lt hb)⟩
    · exact Or.inl hin

theorem outerFrameDomain_le_poleOpen {b : ℝ} (hb : b < T.outer) (hpos : 0 ≤ b) :
    T.outerFrameDomain b hb.le ≤ poleOpen p :=
  (le_sup_left : T.outerFrameDomain b hb.le ≤ _ ⊔ T.neighborhood).trans_eq
    (T.frameDomain_cover hb hpos)

theorem innerFrameCollar_le_poleOpen (a : ℝ) : T.innerFrameCollar a ≤ poleOpen p :=
  fun _ hx => hx.1.1

private theorem coord_ne_zero (x : T.neighborhood) : T.poleChart.chart x.val ≠ 0 :=
  fun hz => x.property.1 (T.poleChart.chart.injOn x.property.2.1 T.poleChart.pole_mem
    (hz.trans T.poleChart.pole_eq_zero.symm))

/-- Push the actual coordinate columns through the inverse marked chart. -/
def chartFrameColumn (v : PoleModel → PoleModel) (x : T.neighborhood) :
    TangentSpace I x.val :=
  mfderiv 𝓘₄ I T.poleChart.chart.symm (T.poleChart.chart x.val) (v (T.poleChart.chart x.val))

theorem chartFrameColumn_smooth {v : PoleModel → PoleModel}
    (hv : ContDiffOn ℝ ∞ v ({0}ᶜ : Set PoleModel)) :
    ContMDiff I I.tangent ∞ (fun x : T.neighborhood =>
      (⟨x.val, T.chartFrameColumn v x⟩ : TangentBundle I M)) := by
  let F := T.poleChart.chart.symm
  let y := fun x : T.neighborhood => T.poleChart.chart x.val
  have hy : ContMDiff I 𝓘₄ ∞ y := fun x =>
    (T.poleChart.chart.contMDiffOn.contMDiffAt
      (T.poleChart.chart.open_source.mem_nhds x.property.2.1)).comp x
      contMDiff_subtype_val.contMDiffAt
  intro x
  have hV := (hv.contDiffAt (isClosed_singleton.isOpen_compl.mem_nhds (T.coord_ne_zero x))).contMDiffAt
  have hLift : ContMDiffAt I (𝓘₄).tangent ∞
      (fun t : T.neighborhood => (⟨y t, v (y t)⟩ : TangentBundle 𝓘₄ PoleModel)) x := by
    rw [Bundle.contMDiffAt_totalSpace]
    refine ⟨hy x, ?_⟩
    simpa only [trivializationAt_model_space_apply, Function.comp_def] using hV.comp x (hy x)
  have ht := F.contMDiffOn.contMDiffOn_tangentMapWithin (m := ∞) le_rfl F.open_source.uniqueMDiffOn
  have hu : IsOpen (TotalSpace.proj ⁻¹' F.source : Set (TangentBundle 𝓘₄ PoleModel)) :=
    F.open_source.preimage (FiberBundle.continuous_proj PoleModel (TangentSpace 𝓘₄))
  have hsrc (t : T.neighborhood) : y t ∈ F.source := T.poleChart.chart.map_source t.property.2.1
  have h := (ht.contMDiffAt (hu.mem_nhds (hsrc x : (⟨y x, v (y x)⟩ : TangentBundle 𝓘₄ PoleModel) ∈ _))).comp x hLift
  refine h.congr_of_eventuallyEq (Eventually.of_forall fun t => ?_)
  change (⟨t.val, T.chartFrameColumn v t⟩ : TangentBundle I M) =
    ⟨F (y t), mfderivWithin 𝓘₄ I F F.source (y t) (v (y t))⟩
  erw [mfderivWithin_of_isOpen F.open_source (hsrc t)]
  congr 1
  exact (T.poleChart.chart.left_inv t.property.2.1).symm

/-- A positive coefficient determinant in the original positive chart gives a
positive tangent frame. Columns are indexed by the Cartesian input basis. -/
theorem chartFrameColumn_positive (v : Fin 4 → PoleModel → PoleModel) (x : T.neighborhood)
    (hv : 0 < (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.det
      (fun i => v i (T.poleChart.chart x.val))) :
    0 < T.volume x.val (fun i => T.chartFrameColumn (v i) x) := by
  let y := T.poleChart.chart x.val
  let L := mfderiv 𝓘₄ I T.poleChart.chart.symm y
  let τ := (T.volume x.val).compContinuousLinearMap L
  let e := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  have hbase : 0 < τ e := by
    have h := T.chart_positive y (T.poleChart.chart.map_source x.property.2.1)
    change 0 < T.volume (T.poleChart.chart.symm y) (fun i => L (e i)) at h
    rwa [show T.poleChart.chart.symm y = x.val from T.poleChart.chart.left_inv x.property.2.1] at h
  change 0 < τ.toAlternatingMap (fun i => v i y)
  rw [τ.toAlternatingMap.eq_smul_basis_det e]
  change 0 < τ e * e.det (fun i => v i y)
  exact mul_pos hbase hv


open Matrix
open scoped Matrix.Norms.Elementwise
set_option backward.isDefEq.respectTransparency false
local notation "S³" => Metric.sphere (0 : PoleModel) 1
local notation "Mat₄" => Matrix (Fin 4) (Fin 4) ℝ
local notation "𝓘cyl" => ModelWithCorners.prod 𝓘(ℝ, ℝ) 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

/-- The compact transition in the positive pole coordinates, evaluated at the
angular direction of the same point. The columns send core components to
ball components before applying the inverse-chart differential. -/
def compactClutchColumn (g : S³ → Mat₄) (x : T.neighborhood) (i : Fin 4) :
    TangentSpace I x.val :=
  T.chartFrameColumn (fun y =>
    WithLp.toLp 2 ((g (quatDirection (Quaternion.linearIsometryEquivTuple.symm y))).col i)) x

/-- A smooth positive core frame flattened to its compact-to-ball clutch on
the outer overlap, and a smooth positive-determinant homotopy to that clutch
from the reflected matrix, suffice for actual marked tangent-frame extension. -/
theorem existsFrame_of_clutchHomotopy {a b : ℝ}
    (ha : T.held < a) (hab : a < b) (hb : b < T.outer)
    (K : PositiveTangentFrame T (T.outerFrameDomain b hb.le)) (g : S³ → Mat₄)
    (flat : ∀ (x : T.neighborhood) (hk : x.val ∈ T.outerFrameDomain b hb.le),
      K.column ⟨x.val, hk⟩ = T.compactClutchColumn g x)
    (P : ℝ × S³ → Mat₄)
    (smooth : ContMDiffOn 𝓘cyl 𝓘(ℝ, Mat₄) ∞ P (Icc (0 : ℝ) 1 ×ˢ univ))
    (positive : ∀ t ∈ Icc (0 : ℝ) 1, ∀ n, 0 < (P (t,n)).det)
    (start : ∀ n, P (0,n) = reflectedClutchMatrix (quatInclusion n))
    (finish : ∀ n, P (1,n) = g n) :
    ∃ F : PositiveTangentFrame T (poleOpen p),
      (∀ x : T.outerFrameDomain b hb.le, F.column (Opens.inclusion
        (T.outerFrameDomain_le_poleOpen hb (T.held_pos.trans (ha.trans hab)).le) x) = K.column x) ∧
      T.heldTail ⊆ (T.innerFrameCollar a : Set M) ∧
      ∀ x : T.innerFrameCollar a, F.column (Opens.inclusion (T.innerFrameCollar_le_poleOpen a) x) =
        T.reflectedTangentColumn (Opens.inclusion (show T.innerFrameCollar a ≤ T.neighborhood
          from inf_le_left) x) := by
  let v (i : Fin 4) (y : PoleModel) := clutchCollarCartesianColumn a b P y i
  let collar : PositiveTangentFrame T T.neighborhood := {
    column := fun x i => T.chartFrameColumn (v i) x
    smooth := fun i => T.chartFrameColumn_smooth (clutchCollarCartesianColumn_contDiffOn a b smooth i)
    positive := fun x => T.chartFrameColumn_positive v x (by
      rw [Module.Basis.det_apply]
      exact clutchCollarCartesianColumn_det_pos a b positive (T.coord_ne_zero x)) }
  have hpos := (T.held_pos.trans (ha.trans hab)).le
  have compat (z : M) (hk : z ∈ T.outerFrameDomain b hb.le) (hv : z ∈ T.neighborhood) :
      K.column ⟨z, hk⟩ = collar.column ⟨z, hv⟩ := by
    let x : T.neighborhood := ⟨z,hv⟩
    have hr : b ≤ ‖T.poleChart.chart z‖ := le_of_lt (lt_of_not_ge
      (fun h => (T.outerFrameDomain_mem_iff hb.le z).mp hk ⟨hv.2.1,h⟩))
    rw [flat x hk]
    funext i
    exact congrArg (mfderiv 𝓘₄ I T.poleChart.chart.symm (T.poleChart.chart z))
      (clutchCollarCartesianColumn_eq_outer hab hr finish i).symm
  have germ (x : T.innerFrameCollar a) :
      collar.column (⟨x.val, x.property.1⟩ : T.neighborhood) =
        T.reflectedTangentColumn ⟨x.val, x.property.1⟩ := by
    funext i
    rw [T.reflectedTangentColumn_eq_chart]
    exact congrArg (mfderiv 𝓘₄ I T.poleChart.chart.symm (T.poleChart.chart x.val))
      (clutchCollarCartesianColumn_eq_reflectedTangent hab (T.coord_ne_zero ⟨x.val,x.property.1⟩)
        (mem_ball_zero_iff.mp x.property.2.2).le start i)
  obtain ⟨F, hK, _, htail, hinner⟩ := existsFrame_eq_reflectedOnTail T
    (T.outerFrameDomain_le_poleOpen hb hpos) (show T.neighborhood ≤ poleOpen p from inf_le_left)
    (fun x => (show x.val ∈ T.outerFrameDomain b hb.le ⊔ T.neighborhood by
      rw [T.frameDomain_cover hb hpos]; exact x.property))
    K collar compat (show T.innerFrameCollar a ≤ T.neighborhood from inf_le_left)
    (show T.innerFrameCollar a ≤ T.neighborhood from inf_le_left) (T.held_in_innerFrameCollar ha) germ
  exact ⟨F, hK, htail, hinner⟩

end SmoothPoincare.QAF.MarkedEnd
