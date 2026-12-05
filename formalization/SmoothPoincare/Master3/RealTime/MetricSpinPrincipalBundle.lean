import SmoothPoincare.Master3.RealTime.MarkedMetricCharts
import SmoothPoincare.Master3.RealTime.SpinPairManifold
import DifferentialGeometry.Bundle.Principal.Defs

/-! # The principal bundle of marked metric spin frames

Prepared for Edward B. Baker III with OpenAI Codex assistance, 4 December 2026
(America/New_York). F3-RTS-B02, checkout `4181028aab6d`, Lean `v4.35.0-rc3`,
Mathlib `c55e6e786f49`, DifferentialGeometry `788efe978944`. The issue
specifies the bounded `gpt-6.2-sol` / ultra execution. The topology and
trivializations use the actual marked cover from the §7.2 construction.
-/

set_option autoImplicit false

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Topology Set Topology TopologicalSpace
open scoped Manifold ContDiff

namespace SmoothPoincare.Master3.RealTime

open SpinFour

variable {V : ConnectedClosedOrientedManifold.{0} 4} (s : SpinLift V)
variable (g : SmoothRiemannianMetric (𝓡 4) V.Carrier)

/-- The actual metric spin frames over the specified point of the carrier. -/
abbrev MetricSpinFiber (x : V.Carrier) := {u : metricSpinFrames s g // metricSpinBase s g u = x}

private def fiberRightCoordinate {x : V.Carrier} (u v : MetricSpinFiber s g x) : SpinPair :=
  (existsUnique_metricSpinRotate s g u.val v.val (v.property.trans u.property.symm)).exists.choose

private theorem fiberRightCoordinate_spec {x : V.Carrier} (u v : MetricSpinFiber s g x) :
    metricSpinRotate s g u.val (fiberRightCoordinate s g u v) = v.val :=
  (existsUnique_metricSpinRotate s g u.val v.val (v.property.trans u.property.symm)).exists.choose_spec

/-- Take inverse right rotation as the left torsor action required by the
pinned principal-bundle interface. -/
instance metricSpinFiberTorsor (x : V.Carrier) : Torsor SpinPair (MetricSpinFiber s g x) where
  smul k u := ⟨metricSpinRotate s g u.val k⁻¹, (metricSpinBase_rotate s g _ _).trans u.property⟩
  sdiv u v := (fiberRightCoordinate s g v u)⁻¹
  nonempty := by
    obtain ⟨W, hx, ⟨a⟩⟩ := exists_markedMetricSection s g x
    exact ⟨⟨a.lift ⟨x, hx⟩, a.base_lift ⟨x, hx⟩⟩⟩
  one_smul u := by
    apply Subtype.ext
    change metricSpinRotate s g u.val (1 : SpinPair)⁻¹ = u.val
    rw [inv_one, metricSpinRotate_one]
  mul_smul k l u := by
    apply Subtype.ext
    change metricSpinRotate s g u.val (k * l)⁻¹ =
      metricSpinRotate s g (metricSpinRotate s g u.val l⁻¹) k⁻¹
    rw [mul_inv_rev, metricSpinRotate_mul]
  sdiv_smul' u v := by
    apply Subtype.ext
    change metricSpinRotate s g v.val ((fiberRightCoordinate s g v u)⁻¹)⁻¹ = u.val
    rw [inv_inv, fiberRightCoordinate_spec]
  smul_sdiv' k u := by
    let v : MetricSpinFiber s g x :=
      ⟨metricSpinRotate s g u.val k⁻¹, (metricSpinBase_rotate s g _ _).trans u.property⟩
    change (fiberRightCoordinate s g u v)⁻¹ = k
    have h : fiberRightCoordinate s g u v = k⁻¹ :=
      metricSpinRotate_injective s g u.val (fiberRightCoordinate_spec s g u v)
    rw [h, inv_inv]

@[simp]
theorem metricSpinFiber_smul_val {x : V.Carrier} (k : SpinPair) (u : MetricSpinFiber s g x) :
    (k • u).val = metricSpinRotate s g u.val k⁻¹ := rfl

/-- The total space takes the topology of the actual metric spin frames. -/
instance metricSpinFiberTotalTopology : TopologicalSpace (TotalSpace SpinPair (MetricSpinFiber s g)) :=
  TopologicalSpace.induced (fun z => z.snd.val) inferInstance

/-- Forget the repeated base point in the total space of the actual fibers. -/
def metricSpinTotalHomeomorph : TotalSpace SpinPair (MetricSpinFiber s g) ≃ₜ metricSpinFrames s g where
  toFun z := z.snd.val
  invFun u := ⟨metricSpinBase s g u, ⟨u, rfl⟩⟩
  left_inv := by rintro ⟨x, u, hu⟩; subst x; rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.mpr continuous_id

@[simp]
theorem metricSpinTotalHomeomorph_apply (z : TotalSpace SpinPair (MetricSpinFiber s g)) :
    metricSpinTotalHomeomorph s g z = z.snd.val := rfl

@[simp]
theorem metricSpinTotalHomeomorph_base (z : TotalSpace SpinPair (MetricSpinFiber s g)) :
    metricSpinBase s g (metricSpinTotalHomeomorph s g z) = z.proj := z.snd.property

@[simp]
theorem metricSpinTotalHomeomorph_symm_proj (u : metricSpinFrames s g) :
    ((metricSpinTotalHomeomorph s g).symm u).proj = metricSpinBase s g u := rfl

variable {s g} {U : Opens V.Carrier}

local notation "P" => TotalSpace SpinPair (MetricSpinFiber s g)
local notation "πP" => (TotalSpace.proj : P → V.Carrier)

private def metricSpinTotalRestricted :
    (πP ⁻¹' (U : Set V.Carrier)) ≃ₜ ((metricSpinBase s g) ⁻¹' (U : Set V.Carrier)) := by
  let e := metricSpinTotalHomeomorph s g
  let f (z : πP ⁻¹' (U : Set V.Carrier)) : (metricSpinBase s g) ⁻¹' (U : Set V.Carrier) :=
    ⟨e z.val, (congrArg (fun x : V.Carrier => x ∈ U) (metricSpinTotalHomeomorph_base s g z.val)).mpr
      (show z.val.proj ∈ U from z.property)⟩
  refine {
    toFun := f
    invFun := fun u => ⟨e.symm u.val, u.property⟩
    left_inv := fun z => Subtype.ext (e.symm_apply_apply z.val)
    right_inv := fun u => Subtype.ext (e.apply_symm_apply u.val)
    continuous_toFun := (e.continuous.comp continuous_subtype_val).subtype_mk _
    continuous_invFun := (e.symm.continuous.comp continuous_subtype_val).subtype_mk _ }

private def spinPairInverseHomeomorph : SpinPair ≃ₜ SpinPair where
  toFun k := k⁻¹
  invFun k := k⁻¹
  left_inv := inv_inv
  right_inv := inv_inv
  continuous_toFun := (contMDiff_spinPair_inv (n := 0)).continuous
  continuous_invFun := (contMDiff_spinPair_inv (n := 0)).continuous

/-- Product coordinates in the native total space, using the inverse of the
right-rotation coordinate of the marked section. -/
def MarkedMetricSection.principalChart (a : MarkedMetricSection s g U) :
    (πP ⁻¹' (U : Set V.Carrier)) ≃ₜ U × SpinPair :=
  metricSpinTotalRestricted.trans (a.chart.trans ((Homeomorph.refl U).prodCongr spinPairInverseHomeomorph))

@[simp]
theorem MarkedMetricSection.principalChart_fst (a : MarkedMetricSection s g U)
    (z : πP ⁻¹' (U : Set V.Carrier)) : (a.principalChart z).1.val = z.val.proj :=
  metricSpinTotalHomeomorph_base s g z.val

theorem MarkedMetricSection.principalChart_snd (a : MarkedMetricSection s g U)
    (z : πP ⁻¹' (U : Set V.Carrier)) :
    (a.principalChart z).2 =
      (a.chart ⟨z.val.snd.val, by
        change metricSpinBase s g z.val.snd.val ∈ U
        rw [z.val.snd.property]
        exact z.property⟩).2⁻¹ := rfl

@[simp]
theorem MarkedMetricSection.principalChart_symm_val (a : MarkedMetricSection s g U)
    (x : U) (k : SpinPair) :
    metricSpinTotalHomeomorph s g (a.principalChart.symm (x, k)).val =
      metricSpinRotate s g (a.lift x) k⁻¹ :=
  ((metricSpinTotalHomeomorph s g).apply_symm_apply _).trans (a.chart_symm_val x k⁻¹)

/-- The native trivialization corresponding to a marked metric section. -/
def MarkedMetricSection.trivialization (a : MarkedMetricSection s g U) : Trivialization SpinPair πP := by
  classical
  let c := a.principalChart
  let f (z : P) : V.Carrier × SpinPair :=
    if hz : z.proj ∈ U then (z.proj, (c ⟨z, hz⟩).2) else (z.proj, 1)
  let back (y : V.Carrier × SpinPair) : P :=
    if hy : y.1 ∈ U then (c.symm (⟨y.1, hy⟩, y.2)).val
    else ⟨y.1, Classical.choice inferInstance⟩
  have hf (z : P) (hz : z.proj ∈ U) : f z = ((c ⟨z, hz⟩).1.val, (c ⟨z, hz⟩).2) := by
    rw [show f z = (z.proj, (c ⟨z, hz⟩).2) from dite_eq_left hz, a.principalChart_fst]
  have hback (y : V.Carrier × SpinPair) (hy : y.1 ∈ U) :
      back y = (c.symm (⟨y.1, hy⟩, y.2)).val := dite_eq_left hy
  refine {
    toFun := f
    invFun := back
    source := πP ⁻¹' U
    target := (U : Set V.Carrier) ×ˢ univ
    map_source' := ?_
    map_target' := ?_
    left_inv' := ?_
    right_inv' := ?_
    open_source := U.isOpen.preimage ((metricSpinBase s g).continuous.comp
      (metricSpinTotalHomeomorph s g).continuous |>.congr (metricSpinTotalHomeomorph_base s g))
    open_target := U.isOpen.prod isOpen_univ
    continuousOn_toFun := ?_
    continuousOn_invFun := ?_
    baseSet := U
    open_baseSet := U.isOpen
    source_eq := rfl
    target_eq := rfl
    proj_toFun := ?_ }
  · intro z hz
    rw [hf z hz]
    exact ⟨(c ⟨z, hz⟩).1.property, mem_univ _⟩
  · intro y hy
    rw [hback y hy.1]
    exact (c.symm (⟨y.1, hy.1⟩, y.2)).property
  · intro z hz
    let w := c ⟨z, hz⟩
    rw [hf z hz, hback _ w.1.property]
    exact congrArg Subtype.val (c.symm_apply_apply ⟨z, hz⟩)
  · intro y hy
    let w := c.symm (⟨y.1, hy.1⟩, y.2)
    rw [hback y hy.1, hf w.val w.property]
    exact congrArg (fun z : U × SpinPair => (z.1.val, z.2)) (c.apply_symm_apply (⟨y.1, hy.1⟩, y.2))
  · apply continuousOn_iff_continuous_domRestrict.mpr
    exact (((continuous_subtype_val.comp continuous_fst).prodMk continuous_snd).comp
      c.continuous).congr (fun z => (hf z.val z.property).symm)
  · apply continuousOn_iff_continuous_domRestrict.mpr
    let get (y : (U : Set V.Carrier) ×ˢ (univ : Set SpinPair)) : U × SpinPair :=
      (⟨y.val.1, y.property.1⟩, y.val.2)
    have hget : Continuous get :=
      (((continuous_fst.comp continuous_subtype_val).subtype_mk _).prodMk
        (continuous_snd.comp continuous_subtype_val))
    exact (continuous_subtype_val.comp (c.symm.continuous.comp hget)).congr
      (fun y => (hback y.val y.property.1).symm)
  · intro z hz
    change (f z).1 = z.proj
    rw [hf z hz, a.principalChart_fst]

@[simp]
theorem MarkedMetricSection.trivialization_baseSet (a : MarkedMetricSection s g U) :
    a.trivialization.baseSet = (U : Set V.Carrier) := rfl

theorem MarkedMetricSection.trivialization_apply (a : MarkedMetricSection s g U)
    (z : P) (hz : z.proj ∈ U) :
    a.trivialization z = (z.proj, (a.principalChart ⟨z, hz⟩).2) := dite_eq_left hz

theorem MarkedMetricSection.trivialization_symm_actual (a : MarkedMetricSection s g U)
    (x : U) (k : SpinPair) :
    metricSpinTotalHomeomorph s g (a.trivialization.toOpenPartialHomeomorph.symm (x.val, k)) =
      metricSpinRotate s g (a.lift x) k⁻¹ := by
  have h : a.trivialization.toOpenPartialHomeomorph.symm (x.val, k) =
      (a.principalChart.symm (x, k)).val := dite_eq_left x.property
  rw [h, a.principalChart_symm_val]

/-- The native coordinate of a left scalar multiple is left multiplication
by the same scalar on the model fiber. -/
theorem MarkedMetricSection.trivialization_smul (a : MarkedMetricSection s g U)
    {x : V.Carrier} (hx : x ∈ U) (k : SpinPair) (p : MetricSpinFiber s g x) :
    (a.trivialization ⟨x, k • p⟩).2 = k * (a.trivialization ⟨x, p⟩).2 := by
  let e := a.trivialization
  let z : P := ⟨x, p⟩
  let w : P := ⟨x, k • p⟩
  let l := (e z).2
  have hxy : e z = (x, l) := Prod.ext (e.coe_fst' hx) rfl
  have hez : e.toOpenPartialHomeomorph.symm (x, l) = z := by
    rw [← hxy]
    exact e.toOpenPartialHomeomorph.left_inv (e.mem_source.mpr hx)
  have hp : metricSpinRotate s g (a.lift ⟨x, hx⟩) l⁻¹ = p.val := by
    rw [← a.trivialization_symm_actual ⟨x, hx⟩ l, hez]
    rfl
  have hew : e.toOpenPartialHomeomorph.symm (x, k * l) = w := by
    apply (metricSpinTotalHomeomorph s g).injective
    rw [a.trivialization_symm_actual ⟨x, hx⟩ (k * l), mul_inv_rev, ← metricSpinRotate_mul, hp]
    rfl
  change (e w).2 = k * l
  rw [← hew]
  have hmem : (x, k * l) ∈ e.target := e.mem_target.mpr (show (x, k * l).1 ∈ e.baseSet from hx)
  exact congrArg Prod.snd (e.toOpenPartialHomeomorph.right_inv hmem)

variable (s g)

private def metricSpinTrivializationAtlas : Set (Trivialization SpinPair πP) :=
  {e | ∃ (U : Opens V.Carrier) (a : MarkedMetricSection s g U), e = a.trivialization}

private def metricSpinTrivializationAt (x : V.Carrier) :
    {e : Trivialization SpinPair πP // x ∈ e.baseSet ∧ e ∈ metricSpinTrivializationAtlas s g} :=
  Classical.choice <| by
    obtain ⟨U, hx, ⟨a⟩⟩ := exists_markedMetricSection s g x
    exact ⟨⟨a.trivialization, hx, U, a, rfl⟩⟩

/-- The designated native bundle atlas is the collection of all the marked
section trivializations on the given metric's actual spin cover. -/
instance metricSpinFiberBundle : FiberBundle SpinPair (MetricSpinFiber s g) where
  totalSpaceMk_isInducing' x := (metricSpinTotalHomeomorph s g).isInducing.of_comp_iff.mp
    (IsEmbedding.subtypeVal (p := fun u : metricSpinFrames s g => metricSpinBase s g u = x)).isInducing
  trivializationAtlas' := metricSpinTrivializationAtlas s g
  trivializationAt' x := (metricSpinTrivializationAt s g x).val
  mem_baseSet_trivializationAt' x := (metricSpinTrivializationAt s g x).property.1
  trivialization_mem_atlas' x := (metricSpinTrivializationAt s g x).property.2

theorem metricSpin_mem_trivializationAtlas_iff (e : Trivialization SpinPair πP) :
    MemTrivializationAtlas e ↔
      ∃ (U : Opens V.Carrier) (a : MarkedMetricSection s g U), e = a.trivialization :=
  ⟨fun he => he.out, fun he => ⟨he⟩⟩

instance metricSpinIsPrincipalBundle : IsPrincipalBundle (MetricSpinFiber s g) where
  trivialization_smul' e he x hx k p := by
    obtain ⟨U, a, rfl⟩ := (metricSpin_mem_trivializationAtlas_iff s g e).mp he
    exact a.trivialization_smul hx k p

instance MarkedMetricSection.mem_trivializationAtlas (a : MarkedMetricSection s g U) :
    MemTrivializationAtlas a.trivialization where
  out := ⟨U, a, rfl⟩

end SmoothPoincare.Master3.RealTime
