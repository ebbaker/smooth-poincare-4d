import SmoothPoincare.MasterTwo.SmoothReflectedRadial
import DifferentialGeometry.Topology.Manifold.Boundary.SmoothMap
import DifferentialGeometry.Geometry.Boundary.Model.EuclideanHalfSpace
import DifferentialGeometry.Topology.Manifold.SmoothBoundaryAtlas.Orientation
import DifferentialGeometry.Topology.Manifold.SphereOutwardFrameDictionary
import DifferentialGeometry.Analysis.Calculus.LocalExtrema

/-! # The reflected marking in the outward-first boundary orientation

Prepared for Edward B. Baker III on 29 November 2026 with OpenAI Codex
assistance. The frozen request specifies `gpt-6.2-sol`, ultra. Exact serving
settings were unavailable.
-/

noncomputable section

open Function Manifold Metric Set Module
open scoped ContDiff Manifold Topology InnerProductSpace

namespace SmoothPoincare.MasterTwo

open DifferentialGeometry DifferentialGeometry.Topology
open DifferentialGeometry.Topology.Manifold
open DifferentialGeometry.Integral.DivergenceTheorem.WithBoundary

local notation "V" => EuclideanSpace ℝ (Fin 4)
local notation "S³" => Metric.sphere (0 : V) 1
local notation "Strip" => S³ × Ico (0 : ℝ) 1
local notation "Istrip" => ModelWithCorners.prod (𝓡 3) (𝓡∂ 1)

local instance : Fact (Module.finrank ℝ V = 3 + 1) := ⟨by simp⟩
local instance : ChartedSpace (EuclideanHalfSpace 1) (Ico (0 : ℝ) 1) :=
  halfClosedIntervalChartedSpace zero_lt_one

private def stripZero : Ico (0 : ℝ) 1 := ⟨0, by simp⟩

variable {M : Type*} [TopologicalSpace M] [ChartedSpace V M]
  [T2Space M] [IsManifold (𝓡 4) ∞ M] (c : BallChart 4 (𝓡 4) M)

local instance : ChartedSpace (EuclideanHalfSpace 4) c.Punctured :=
  (reflectedPunctureAtlas c).toChartedSpace

local instance : IsManifold (𝓡∂ 4) ∞ c.Punctured :=
  (reflectedPunctureAtlas c).isManifold

local instance : ChartedSpace (EuclideanHalfSpace 4) ↥((c.chart '' ball (0 : V) 1)ᶜ) :=
  (reflectedPunctureAtlas c).toChartedSpace

local instance : IsManifold (𝓡∂ 4) ∞ ↥((c.chart '' ball (0 : V) 1)ᶜ) :=
  (reflectedPunctureAtlas c).isManifold

private abbrev B := BoundaryManifold (𝓡∂ 4) c.Punctured

local instance : ChartedSpace (EuclideanSpace ℝ (Fin 3)) (B c) :=
  BoundaryManifold.chartedSpace (I := 𝓡∂ 4)

private def boundaryValue (u : S³) : B c :=
  ⟨reflectedPunctureRadialMap c u stripZero,
    (reflectedPuncture_isBoundaryPoint_iff c _).mpr
      ⟨_, (reflectedPunctureDirection u).property, by
        rw [stripZero, reflectedPunctureRadialMap_zero, BallChart.boundaryMap_val]⟩⟩

private def boundaryInCollarImage (x : B c) : reflectedPunctureCollarImage c :=
  ⟨x.val, by
    obtain ⟨y, hy, hxy⟩ := (reflectedPuncture_isBoundaryPoint_iff c _).mp x.property
    exact ⟨y, by
      rw [mem_ball_zero_iff, mem_sphere_zero_iff_norm.mp hy]
      norm_num, hxy⟩⟩

private theorem boundaryInCollarImage_zero (x : B c) :
    ((reflectedPunctureRadialDiffeomorph c).symm (boundaryInCollarImage c x)).2 = stripZero := by
  let p := (reflectedPunctureRadialDiffeomorph c).symm (boundaryInCollarImage c x)
  obtain ⟨y, hy, hxy⟩ := (reflectedPuncture_isBoundaryPoint_iff c x.val).mp x.property
  have h := congrArg (fun w : reflectedPunctureCollarImage c => ((w.val : c.Punctured) : M))
    ((reflectedPunctureRadialDiffeomorph c).apply_symm_apply (boundaryInCollarImage c x))
  change c.chart ((1 + p.2.val) • (reflectedPunctureDirection p.1 : V)) = x.val.val at h
  have hnorm := reflectedPuncture_radius p.1 p.2.property.1
  have hmem : (1 + p.2.val) • (reflectedPunctureDirection p.1 : V) ∈ c.chart.source := by
    apply c.closedBall_subset_source
    rw [mem_closedBall_zero_iff, hnorm]
    linarith [p.2.property.2]
  have he := c.chart.toPartialEquiv.injOn hmem (c.sphere_subset_source hy) (h.trans hxy.symm)
  rw [he, mem_sphere_zero_iff_norm.mp hy] at hnorm
  exact Subtype.ext (by change p.2.val = 0; linarith)

/-- The zero-parameter slice of the existing radial collar is an intrinsic
boundary diffeomorphism in the chosen complement atlas. -/
def reflectedPunctureBoundaryDiffeomorph :
    S³ ≃ₘ⟮𝓡 3, 𝓡 3⟯ BoundaryManifold (𝓡∂ 4) c.Punctured := by
  let D := reflectedPunctureRadialDiffeomorph c
  let g : B c → S³ := fun x ↦ (D.symm (boundaryInCollarImage c x)).1
  have hg : ContMDiff (𝓡 3) (𝓡 3) ∞ g := by
    have h : ContMDiff (𝓡 3) (𝓡∂ 4) ∞ (boundaryInCollarImage c) :=
      (ContMDiff.subtypeVal_comp_iff _ _).mp
        (boundaryInclusion_contMDiff (I := 𝓡∂ 4) (M := c.Punctured))
    exact contMDiff_fst.comp (D.symm.contMDiff.comp h)
  refine ⟨⟨boundaryValue c, g, ?_, ?_⟩, ?_, hg⟩
  · intro u
    have h : boundaryInCollarImage c (boundaryValue c u) = D (u, stripZero) := rfl
    rw [show g (boundaryValue c u) = (D.symm (boundaryInCollarImage c (boundaryValue c u))).1
      from rfl, h, D.symm_apply_apply]
  · intro x
    have h : D.symm (boundaryInCollarImage c x) = (g x, stripZero) :=
      Prod.ext rfl (boundaryInCollarImage_zero c x)
    have hx := D.apply_symm_apply (boundaryInCollarImage c x)
    rw [h] at hx
    exact BoundaryManifold.ext (congrArg (fun q : reflectedPunctureCollarImage c ↦ q.val) hx)
  · have hslice : ContMDiff (𝓡 3) Istrip ∞ (fun u : S³ ↦ (u, stripZero)) :=
      contMDiff_id.prodMk contMDiff_const
    exact (DifferentialGeometry.Manifold.Boundary.contMDiff_boundary_iff
      (k := ∞) (J := 𝓡 3) (f := boundaryValue c) le_rfl).mpr
        ((contMDiff_reflectedPunctureRadialMap c).comp hslice)

@[simp] theorem reflectedPunctureBoundaryDiffeomorph_val (u : S³) :
    (reflectedPunctureBoundaryDiffeomorph c u : c.Punctured) =
      reflectedPunctureRadialMap c u ⟨0, by simp⟩ := rfl

/-- The differential equivalence of the original chart at a unit direction. -/
def punctureChartDifferential (z : S³) : V ≃L[ℝ] V :=
  (c.chart.isLocalDiffeomorphAt (𝓡 4) (𝓡 4) ∞
    (c.sphere_subset_source z.property)).mfderivToContinuousLinearEquiv (by simp)

private theorem boundary_value_ambient (u : S³) :
    ((reflectedPunctureBoundaryDiffeomorph c u).val : M) =
      c.chart (reflectedPunctureDirection u) := by
  rw [← BallChart.boundaryMap_val, ← reflectedPunctureRadialMap_zero]
  rfl

private theorem radial_chart_head_positive (u : S³) :
    let C := reflectedPunctureAtlas c
    let x := (reflectedPunctureBoundaryDiffeomorph c u).val
    let z := reflectedPunctureDirection u
    let L : V →L[ℝ] V := mfderiv (𝓡 4) (𝓡 4) (C.ambientChart x) x.val
    0 < L (punctureChartDifferential c z z) 0 := by
  let C := reflectedPunctureAtlas c
  let x := (reflectedPunctureBoundaryDiffeomorph c u).val
  let z := reflectedPunctureDirection u
  let a := C.ambientChart x
  let p : V →L[ℝ] ℝ := EuclideanSpace.proj 0
  let φ : V →L[ℝ] ℝ := innerSL ℝ (z : V)
  let L : V ≃L[ℝ] V := (a.isLocalDiffeomorphAt (𝓡 4) (𝓡 4) ∞
    (C.mem_source x)).mfderivToContinuousLinearEquiv (by simp)
  have hx : x.val = c.chart z := boundary_value_ambient c u
  have hn : ‖(z : V)‖ = 1 := mem_sphere_zero_iff_norm.mp z.property
  have hφ : φ z = 1 := by
    change ⟪(z : V), (z : V)⟫_ℝ = 1
    rw [real_inner_self_eq_norm_sq, hn]
    norm_num
  have hzero : p (a (c.chart z)) = 0 := by
    rw [← hx]
    exact (C.isBoundaryPoint_iff x).mp (reflectedPunctureBoundaryDiffeomorph c u).property
  have ha : MDifferentiableAt (𝓡 4) (𝓡 4) a x.val :=
    (a.contMDiffOn_toFun.contMDiffAt (a.open_source.mem_nhds (C.mem_source x))).mdifferentiableAt
      (by simp)
  have hc : MDifferentiableAt (𝓡 4) (𝓡 4) c.chart (z : V) :=
    (c.chart.contMDiffOn_toFun.contMDiffAt
      (c.chart.open_source.mem_nhds (c.sphere_subset_source z.property))).mdifferentiableAt (by simp)
  have hcomp : HasFDerivAt (a ∘ c.chart)
      ((L : V →L[ℝ] V).comp (punctureChartDifferential c z : V →L[ℝ] V)) (z : V) := by
    have ha' : MDifferentiableAt (𝓡 4) (𝓡 4) a (c.chart z) := hx ▸ ha
    apply (ha'.comp (z : V) hc).differentiableAt.hasFDerivAt.congr_fderiv
    have hfd : (mfderiv (𝓡 4) (𝓡 4) (a ∘ c.chart) (z : V) : V →L[ℝ] V) =
        fderiv ℝ (a ∘ c.chart) (z : V) := mfderiv_eq_fderiv
    rw [← hfd, mfderiv_comp (z : V) ha' hc, ← hx]
    rfl
  have hf : HasFDerivAt (fun y : V ↦ φ y - 1) φ z := φ.hasFDerivAt.sub_const 1
  have hg := p.hasFDerivAt.comp (z : V) hcomp
  have hd : p.comp ((L : V →L[ℝ] V).comp (punctureChartDifferential c z : V →L[ℝ] V)) ≠ 0 := by
    intro hz
    let v := (punctureChartDifferential c z).symm (L.symm (EuclideanSpace.single 0 1))
    have hv := congrArg (fun A : V →L[ℝ] ℝ ↦ A v) hz
    change p (L ((punctureChartDifferential c z) v)) = 0 at hv
    simp [v, p] at hv
  have hopen : ∀ᶠ y : V in 𝓝 (z : V), c.chart y ∈ a.source :=
    hc.continuousAt.eventually_mem (a.open_source.mem_nhds (hx ▸ C.mem_source x))
  have hnear : ∀ᶠ y : V in 𝓝 (z : V), y ∈ c.chart.source :=
    c.chart.open_source.mem_nhds (c.sphere_subset_source z.property)
  have hnonneg : ∀ᶠ y : V in 𝓝 (z : V), 0 < φ y - 1 → 0 ≤ p (a (c.chart y)) := by
    filter_upwards [hopen, hnear] with y hay hcy hy
    apply (C.mem_iff x (c.chart y) hay).mp
    intro hs
    obtain ⟨w, hw, he⟩ := hs
    have hw' := c.chart.toPartialEquiv.injOn (c.ball_subset_source hw) hcy he
    have hle := real_inner_le_norm (z : V) y
    change ⟪(z : V), y⟫_ℝ ≤ ‖(z : V)‖ * ‖y‖ at hle
    rw [hn, one_mul] at hle
    have hy' : ‖y‖ < 1 := mem_ball_zero_iff.mp (hw' ▸ hw)
    change 0 < ⟪(z : V), y⟫_ℝ - 1 at hy
    linarith
  exact hf.apply_pos_of_eventually_nonneg hg (sub_eq_zero.mpr hφ) hzero hd hnonneg
    (hφ.symm ▸ zero_lt_one)

private theorem chosen_chart_differential (x : c.Punctured) :
    let C := reflectedPunctureAtlas c
    mfderiv (𝓡∂ 4) (𝓡 4) (extChartAt (𝓡∂ 4) x) x =
      (mfderiv (𝓡 4) (𝓡 4) (C.ambientChart x) x.val).comp
        (C.inclusionDifferentialEquiv x : V →L[ℝ] V) := by
  let C := reflectedPunctureAtlas c
  let a := C.ambientChart x
  let incl : c.Punctured → M := Subtype.val
  have hcomp : (a ∘ incl) =ᶠ[𝓝 x] extChartAt (𝓡∂ 4) x := by
    filter_upwards [(C.chart x).open_source.mem_nhds (C.mem_source x)] with y hy
    change a y.val = (C.chart x y).val
    exact (OpenPartialHomeomorph.restrictSubtypes_apply _ _ _ _ _ _ _ hy).symm
  have ha : MDifferentiableAt (𝓡 4) (𝓡 4) a x.val :=
    (a.contMDiffOn_toFun.contMDiffAt (a.open_source.mem_nhds (C.mem_source x))).mdifferentiableAt
      (by simp)
  have hi : MDifferentiableAt (𝓡∂ 4) (𝓡 4) incl x :=
    (show ContMDiff (𝓡∂ 4) (𝓡 4) ∞ incl from C.contMDiff_subtype_val).mdifferentiableAt (by simp)
  change _ = (mfderiv (𝓡 4) (𝓡 4) a (incl x)).comp (mfderiv (𝓡∂ 4) (𝓡 4) incl x)
  rw [← mfderiv_comp x ha hi, hcomp.mfderiv_eq]
  rfl

private theorem volumeForm_map_pos_iff (e : V ≃ₗ[ℝ] V)
    (o : Orientation ℝ V (Fin 4)) (w : Fin 4 → V) :
    0 < (Orientation.map (Fin 4) e o).volumeForm (e ∘ w) ↔ 0 < o.volumeForm w := by
  let b := o.finOrthonormalBasis (by decide) finrank_euclideanSpace_fin
  let o' := Orientation.map (Fin 4) e o
  let b' := o'.finOrthonormalBasis (by decide) finrank_euclideanSpace_fin
  have hb : b.toBasis.orientation = o := o.finOrthonormalBasis_orientation _ _
  have hb' : b'.toBasis.orientation = o' := o'.finOrthonormalBasis_orientation _ _
  have hmap : (b.toBasis.map e).orientation = o' := by
    rw [Basis.orientation_map, hb]
  have hp : 0 < b'.toBasis.det (b.toBasis.map e) :=
    (b'.toBasis.orientation_eq_iff_det_pos (b.toBasis.map e)).mp (hb'.trans hmap.symm)
  have hdet : b'.toBasis.det (e ∘ w) =
      b'.toBasis.det (b.toBasis.map e) * b.toBasis.det w := by
    exact DFunLike.congr_fun ((b'.toBasis.det.compLinearMap e.toLinearMap).eq_smul_basis_det b.toBasis) w
  change 0 < o'.volumeForm (e ∘ w) ↔ _
  rw [o'.volumeForm_robust b' hb', o.volumeForm_robust b hb, hdet, mul_pos_iff_of_pos_left hp]

private theorem reflected_frame_det (u : S³) (w : Fin 3 → V) :
    (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.det
        (Fin.cons (-(punctureReflection (u : V))) (punctureReflection ∘ w)) =
      (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.det (Fin.cons (u : V) w) := by
  let b := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis
  have heq := b.det.map_update_neg
    (punctureReflection ∘ Fin.cons (u : V) w) 0 (punctureReflection (u : V))
  rw [Fin.comp_cons, Fin.update_cons_zero, Fin.update_cons_zero] at heq
  rw [heq, ← Fin.comp_cons, show (punctureReflection : V → V) = punctureReflection.toLinearMap from rfl,
    Basis.det_comp, punctureReflection_det, neg_one_mul, neg_neg]

private theorem boundary_differential_map (u : S³) :
    let C := reflectedPunctureAtlas c
    let j := reflectedPunctureBoundaryDiffeomorph c
    let x := (j u).val
    let T : EuclideanSpace ℝ (Fin 3) →L[ℝ] V :=
      mfderiv (𝓡 3) (𝓡∂ 4) (boundaryInclusion (𝓡∂ 4) c.Punctured ∘ j) u
    let D : EuclideanSpace ℝ (Fin 3) →L[ℝ] V := mfderiv (𝓡 3) (𝓡 4) (Subtype.val : S³ → V) u
    (C.inclusionDifferentialEquiv x : V →L[ℝ] V).comp T =
      (punctureChartDifferential c (reflectedPunctureDirection u) : V →L[ℝ] V).comp
        ((punctureReflection.toContinuousLinearEquiv : V →L[ℝ] V).comp D) := by
  let C := reflectedPunctureAtlas c
  let j := reflectedPunctureBoundaryDiffeomorph c
  let z := reflectedPunctureDirection u
  let b := boundaryInclusion (𝓡∂ 4) c.Punctured ∘ j
  let i : c.Punctured → M := Subtype.val
  let R := punctureReflection.toContinuousLinearEquiv
  let s : S³ → V := Subtype.val
  have hb := (show ContMDiff (𝓡 3) (𝓡∂ 4) ∞ b from
    (boundaryInclusion_contMDiff (I := 𝓡∂ 4) (M := c.Punctured)).comp j.contMDiff).mdifferentiableAt
      (by simp) (x := u)
  have hi := (show ContMDiff (𝓡∂ 4) (𝓡 4) ∞ i from C.contMDiff_subtype_val).mdifferentiableAt
    (by simp) (x := b u)
  have hs : MDifferentiableAt (𝓡 3) (𝓡 4) s u :=
    (contMDiff_coe_sphere (m := ∞) (n := 3)).mdifferentiableAt (by simp)
  have hR : MDifferentiableAt (𝓡 4) (𝓡 4) R (s u) := R.mdifferentiableAt
  have hc : MDifferentiableAt (𝓡 4) (𝓡 4) c.chart ((R ∘ s) u) :=
    (c.chart.contMDiffOn_toFun.contMDiffAt
      (c.chart.open_source.mem_nhds (c.sphere_subset_source z.property))).mdifferentiableAt (by simp)
  have heq : i ∘ b = c.chart ∘ (R ∘ s) := funext (boundary_value_ambient c)
  change (mfderiv (𝓡∂ 4) (𝓡 4) i (b u)).comp (mfderiv (𝓡 3) (𝓡∂ 4) b u) =
    (mfderiv (𝓡 4) (𝓡 4) c.chart ((R ∘ s) u)).comp
      ((R : V →L[ℝ] V).comp (mfderiv (𝓡 3) (𝓡 4) s u))
  rw [← mfderiv_comp u hi hb, mfderiv_congr heq, mfderiv_comp u hc (hR.comp u hs),
    mfderiv_comp u hR hs, R.mfderiv_eq]
  rfl

/-- The boundary derivative carries a standard positive sphere frame to
an outward-first positive frame for the inherited orientation of the actual
complement. The chosen outward vector is the negative chart radial vector. -/
theorem reflectedPunctureBoundary_outwardFirst (O : ManifoldOrientation (𝓡 4) M 4)
    (hpos : ∀ z : S³, Orientation.map (Fin 4) (punctureChartDifferential c z).toLinearEquiv
      (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.orientation = O.orientation (c.chart z))
    (u : S³) (b : Basis (Fin 3) ℝ (TangentSpace (𝓡 3) u)) :
    let C := reflectedPunctureAtlas c
    let j := reflectedPunctureBoundaryDiffeomorph c
    let x := (j u).val
    let z := reflectedPunctureDirection u
    let v : V := (C.inclusionDifferentialEquiv x).symm (punctureChartDifferential c z (-(z : V)))
    let H : V →L[ℝ] V := mfderiv (𝓡∂ 4) (𝓡 4) (extChartAt (𝓡∂ 4) x) x
    let T : EuclideanSpace ℝ (Fin 3) →L[ℝ] V :=
      mfderiv (𝓡 3) (𝓡∂ 4) (boundaryInclusion (𝓡∂ 4) c.Punctured ∘ j) u
    H v 0 < 0 ∧
      (0 < ((C.orientation O).orientation x).volumeForm (Fin.cons v (T ∘ b)) ↔
        b.orientation = (DifferentialGeometry.sphereOrientation 3 (by decide)).orientation u) := by
  let C := reflectedPunctureAtlas c
  let j := reflectedPunctureBoundaryDiffeomorph c
  let x := (j u).val
  let z := reflectedPunctureDirection u
  let e := (punctureChartDifferential c z).trans (C.inclusionDifferentialEquiv x).symm
  let v : V := e (-(z : V))
  let H : V →L[ℝ] V := mfderiv (𝓡∂ 4) (𝓡 4) (extChartAt (𝓡∂ 4) x) x
  let T : EuclideanSpace ℝ (Fin 3) →L[ℝ] V :=
    mfderiv (𝓡 3) (𝓡∂ 4) (boundaryInclusion (𝓡∂ 4) c.Punctured ∘ j) u
  let D : EuclideanSpace ℝ (Fin 3) →L[ℝ] V := mfderiv (𝓡 3) (𝓡 4) (Subtype.val : S³ → V) u
  let o := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis.orientation
  let Q := (C.orientation O).orientation x
  change H v 0 < 0 ∧ (0 < Q.volumeForm (Fin.cons v (T ∘ b)) ↔ _)
  constructor
  · have hv : C.inclusionDifferentialEquiv x v = punctureChartDifferential c z (-(z : V)) :=
      (C.inclusionDifferentialEquiv x).apply_symm_apply _
    have h := chosen_chart_differential c x
    change H = _ at h
    rw [h]
    let L : V →L[ℝ] V := mfderiv (𝓡 4) (𝓡 4) (C.ambientChart x) x.val
    change L (C.inclusionDifferentialEquiv x v) 0 < 0
    rw [hv, map_neg, map_neg]
    exact neg_lt_zero.mpr (radial_chart_head_positive c u)
  · have ho : Orientation.map (Fin 4) e.toLinearEquiv o = Q := by
      change Orientation.map (Fin 4)
        ((punctureChartDifferential c z).toLinearEquiv.trans (C.inclusionDifferentialEquiv x).symm.toLinearEquiv) o = Q
      rw [DifferentialGeometry.orientation_map_trans, hpos z, ← boundary_value_ambient c u]
      rw [← C.orientation_map_inclusion O x]
      exact (Orientation.map (Fin 4) (C.inclusionDifferentialEquiv x).toLinearEquiv).symm_apply_apply Q
    have ht (w : EuclideanSpace ℝ (Fin 3)) : T w = e (punctureReflection (D w)) := by
      apply (C.inclusionDifferentialEquiv x).injective
      have h := DFunLike.congr_fun (boundary_differential_map c u) w
      change C.inclusionDifferentialEquiv x (T w) = punctureChartDifferential c z (punctureReflection (D w)) at h
      exact h.trans ((C.inclusionDifferentialEquiv x).apply_symm_apply _).symm
    have hframe : Fin.cons v (T ∘ b) = e.toLinearEquiv ∘
        Fin.cons (-(punctureReflection (u : V))) (punctureReflection ∘ D ∘ b) := by
      rw [Fin.comp_cons]
      congr 1
      funext k
      exact ht (b k)
    rw [hframe, ← ho, volumeForm_map_pos_iff]
    rw [o.volumeForm_robust (EuclideanSpace.basisFun (Fin 4) ℝ) rfl, reflected_frame_det]
    exact DifferentialGeometry.sphereOutwardFrame_pos_iff_sphereOrientation 3 (by decide) u b

end SmoothPoincare.MasterTwo
