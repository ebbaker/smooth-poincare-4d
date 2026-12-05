import SmoothPoincare.Master3.RealTime.MetricSpinFrames
import DifferentialGeometry.Geometry.Metric.VectorBundle.OrthonormalFrame

/-! # Smooth local positive orthonormal sections

Prepared for Edward B. Baker III with OpenAI Codex assistance, 4 December 2026
(America/New_York). F3-RTS-B02 ordinary-section packet at `4181028aab6d`,
Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, DifferentialGeometry `788efe978944`.
The issue specifies `gpt-6.2-sol` / ultra for the bounded execution. This
constructs the ordinary tangent columns for Master 3 §7.2 on the given carrier.
-/

set_option autoImplicit false

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Topology Manifold Module Set
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.Master3.RealTime

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "I₄" => 𝓡 4

variable {V : ConnectedClosedOrientedManifold.{0} 4}

private theorem positiveFrame_eq_of_basis {x : V.Carrier}
    {b c : Basis (Fin 4) ℝ (TangentSpace I₄ x)}
    (hb : b.orientation = V.orientation.orientation x)
    (hc : c.orientation = V.orientation.orientation x) (h : b = c) :
    (⟨x, b, hb⟩ : PositiveFrame V) = ⟨x, c, hc⟩ := by
  subst c
  rfl

/-- A smooth positive orthonormal frame section through the given frame.
Smoothness is expressed by its four maps into the actual tangent bundle. -/
theorem exists_smoothLocalMetricFrame (g : SmoothRiemannianMetric I₄ V.Carrier)
    (a : orthonormalPositiveFrames g) :
    ∃ (U : TopologicalSpace.Opens V.Carrier) (haU : a.val.point ∈ U)
      (σ : U → orthonormalPositiveFrames g),
      σ ⟨a.val.point, haU⟩ = a ∧
      (∀ x : U, (σ x).val.point = x.val) ∧
      ∀ i : Fin 4, ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) ∞
        (fun x : U => (σ x).val.columns i) := by
  classical
  let : RiemannianBundle (TangentSpace I₄ : V.Carrier → Type) := ⟨g.toRiemannianMetric⟩
  let metricNorm (x : V.Carrier) : NormedAddCommGroup (TangentSpace I₄ x) :=
    Bundle.instNormedAddCommGroupOfRiemannianBundleOfIsTopologicalAddGroupOfContinuousConstSMulReal x
  let : ∀ x : V.Carrier, NormedAddCommGroup (TangentSpace I₄ x) := metricNorm
  let : ∀ x : V.Carrier, SeminormedAddCommGroup (TangentSpace I₄ x) :=
    fun x => (metricNorm x).toSeminormedAddCommGroup
  let : ∀ x : V.Carrier, InnerProductSpace ℝ (TangentSpace I₄ x) :=
    fun x => Bundle.instInnerProductSpaceReal x
  let : ∀ x : V.Carrier, NormedSpace ℝ (TangentSpace I₄ x) :=
    fun _ => InnerProductSpace.toNormedSpace
  let : IsContMDiffRiemannianBundle I₄ ∞ E₄ (TangentSpace I₄ : V.Carrier → Type) :=
    ⟨g.inner, g.contMDiff, fun _ _ _ => rfl⟩
  have ha : Orthonormal ℝ (fun i => a.val.basis i) :=
    orthonormal_iff_ite.mpr a.property
  obtain ⟨U, hU, haU, e, he, horth, he₀⟩ :=
    exists_contMDiff_orthonormal_sections (I := I₄) (F := E₄) (m := ∞) a.val.point
      (fun i => a.val.basis i) ha
  have hcard (x : V.Carrier) : Fintype.card (Fin 4) = Module.finrank ℝ (TangentSpace I₄ x) := by
    rw [Fintype.card_fin]
    exact V.orientation.dimension_eq.symm
  let b (x : V.Carrier) (hx : x ∈ U) :=
    basisOfOrthonormalOfCardEqFinrank (horth x hx) (hcard x)
  have hb (x : V.Carrier) (hx : x ∈ U) (i : Fin 4) : b x hx i = e i x :=
    congrFun (coe_basisOfOrthonormalOfCardEqFinrank (horth x hx) (hcard x)) i
  have hb₀ : b a.val.point haU = a.val.basis :=
    DFunLike.ext _ _ fun i => (hb a.val.point haU i).trans (he₀ i)
  let t := trivializationAt E₄ (TangentSpace I₄) a.val.point
  have ht₀ : a.val.point ∈ t.baseSet := mem_baseSet_trivializationAt _ _ _
  obtain ⟨W, hW, haW, hWt, horient⟩ :=
    V.orientation.locally_constant a.val.point a.val.point ht₀
  let ref := a.val.basis.map (tangentChartEquiv I₄ V.Carrier a.val.point a.val.point ht₀)
  let column (j : Fin 4) (x : V.Carrier) : TangentBundle I₄ V.Carrier := ⟨x, e j x⟩
  let A (x : V.Carrier) : Matrix (Fin 4) (Fin 4) ℝ :=
    fun i j => ref.coord i (t (column j x)).2
  have hA (x : V.Carrier) (hx : x ∈ U) (ht : x ∈ t.baseSet) :
      A x = ref.toMatrix ((b x hx).map (tangentChartEquiv I₄ V.Carrier a.val.point x ht)) := by
    ext i j
    simp only [A, Basis.toMatrix_apply, Basis.map_apply, hb]
    rfl
  have hentry (i j : Fin 4) : ContinuousOn (fun x => A x i j) (U ∩ W) := by
    have ht : ContinuousOn (fun x => t (column j x)) (U ∩ W) :=
      t.continuousOn.comp ((he j).continuousOn.mono inter_subset_left)
        (fun x hx => t.mem_source.mpr (hWt hx.2))
    exact ((ref.coord i).continuous_of_finiteDimensional.comp continuous_snd).comp_continuousOn ht
  have hdet : ContinuousOn (fun x => (A x).det) (U ∩ W) := by
    simp only [Matrix.det_apply']
    exact continuousOn_finsetSum _ fun p _ => continuousOn_const.mul
      (continuousOn_finsetProd _ fun i _ => hentry (p i) i)
  let S : TopologicalSpace.Opens V.Carrier :=
    ⟨(U ∩ W) ∩ (fun x => (A x).det) ⁻¹' Ioi 0,
      hdet.isOpen_inter_preimage (hU.inter hW) isOpen_Ioi⟩
  have haS : a.val.point ∈ S := by
    refine ⟨⟨haU, haW⟩, ?_⟩
    change 0 < (A a.val.point).det
    rw [hA _ haU ht₀, hb₀]
    change 0 < (ref.toMatrix ref).det
    simp
  have hpos (x : V.Carrier) (hx : x ∈ S) :
      (b x hx.1.1).orientation = V.orientation.orientation x := by
    let q := tangentChartEquiv I₄ V.Carrier a.val.point x (hWt hx.1.2)
    have h : 0 < ref.det ((b x hx.1.1).map q) := by
      rw [Basis.det_apply, ← hA x hx.1.1 (hWt hx.1.2)]
      exact hx.2
    apply (Orientation.map (Fin 4) q).injective
    rw [← Basis.orientation_map, horient x hx.1.2, ← a.val.positive, ← Basis.orientation_map]
    exact ((ref.orientation_eq_iff_det_pos _).mpr h).symm
  let σ (x : S) : orthonormalPositiveFrames g :=
    ⟨⟨x.val, b x.val x.property.1.1, hpos x x.property⟩, by
      intro i j
      change g.inner x.val (b x.val x.property.1.1 i) (b x.val x.property.1.1 j) = _
      rw [hb x.val x.property.1.1 i, hb x.val x.property.1.1 j]
      exact (orthonormal_iff_ite.mp (horth x.val x.property.1.1)) i j⟩
  refine ⟨S, haS, σ, ?_, fun _ => rfl, ?_⟩
  · apply Subtype.ext
    exact positiveFrame_eq_of_basis (hpos a.val.point haS) a.val.positive hb₀
  · intro i
    have heq : (fun x : S => (σ x).val.columns i) = fun x : S => column i x.val := by
      funext x
      change (⟨x.val, b x.val x.property.1.1 i⟩ : TangentBundle I₄ V.Carrier) = column i x.val
      rw [hb x.val x.property.1.1 i]
    rw [heq]
    intro x
    have hx := S.isOpen.mem_nhds x.property
    have hxU : U ∈ 𝓝 x.val := Filter.mem_of_superset hx (fun _ (hy : _ ∈ S) => hy.1.1)
    exact contMDiffAt_subtype_iff.mpr ((he i x.val x.property.1.1).contMDiffAt hxU)

end SmoothPoincare.Master3.RealTime
