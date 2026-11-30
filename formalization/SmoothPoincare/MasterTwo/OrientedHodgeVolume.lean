import SmoothPoincare.MasterTwo.PositivePoleFrame
import SmoothPoincare.MasterTwo.ConformalHodgeContract

/-! # The global orientation of the specified Hodge volume

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The nowhere-zero form determines the orientation in every actual tangent fibre.
-/

noncomputable section

open Bundle Filter Manifold Module Set
open DifferentialGeometry
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]

private abbrev TopDegree := finrank ℝ PoleCovector
private abbrev ModelTopForm := PoleModel [⋀^Fin TopDegree]→L[ℝ] ℝ

private theorem topDegree_eq : TopDegree = 4 := by
  simp [PoleModel]

private theorem modelDimension_eq : finrank ℝ PoleModel = TopDegree := by
  simp

private def topFormChart (ν : DifferentialForm I M TopDegree) (p x : M) : ModelTopForm :=
  let E := Bundle.continuousAlternatingMap ℝ (Fin TopDegree) PoleModel (TangentSpace I)
    ℝ (Bundle.Trivial M ℝ)
  (trivializationAt ModelTopForm E p ⟨x, ν x⟩).2

private theorem continuousAt_topFormChart (ν : DifferentialForm I M TopDegree) (p x : M)
    (hx : x ∈ (trivializationAt PoleModel (TangentSpace I) p).baseSet) :
    ContinuousAt (topFormChart ν p) x := by
  let E := Bundle.continuousAlternatingMap ℝ (Fin TopDegree) PoleModel (TangentSpace I)
    ℝ (Bundle.Trivial M ℝ)
  let e := trivializationAt ModelTopForm E p
  have hd : x ∈ e.baseSet := by
    change x ∈ (trivializationAt ModelTopForm E p).baseSet
    rw [FiberBundle.trivializationAt_continuousAlternatingMap_baseSet]
    exact ⟨hx, mem_univ x⟩
  exact ((e.contMDiffAt_section_iff hd).mp (ν.contMDiff_toFun x)).continuousAt

private theorem topFormChart_toAlternatingMap (ν : DifferentialForm I M TopDegree) (p x : M)
    (hx : x ∈ (trivializationAt PoleModel (TangentSpace I) p).baseSet) :
    (topFormChart ν p x).toAlternatingMap =
      (ν x).toAlternatingMap.compLinearMap (tangentChartEquiv I M p x hx).symm := by
  let t := trivializationAt PoleModel (TangentSpace I) p
  let t' := Bundle.Trivial.trivialization M ℝ
  let _ : MemTrivializationAtlas t' := ⟨mem_singleton _⟩
  change ((t.continuousAlternatingMap ℝ (Fin TopDegree) t') ⟨x, ν x⟩).2.toAlternatingMap = _
  rw [Trivialization.continuousAlternatingMap_apply]
  ext v
  change t'.continuousLinearMapAt ℝ x (ν x (fun i => t.symmL ℝ x (v i))) =
    ν x (fun i => (tangentChartEquiv I M p x hx).symm (v i))
  rw [Bundle.Trivial.continuousLinearMapAt_trivialization]
  change ν x (fun i => t.symmL ℝ x (v i)) =
    ν x (fun i => (tangentChartEquiv I M p x hx).symm (v i))
  apply congrArg (fun u => ν x u)
  funext i
  exact t.symmL_apply hx (v i)

private theorem reindex_map_orientation {V W : Type*} [AddCommGroup V] [Module ℝ V]
    [AddCommGroup W] [Module ℝ W] {ι ι' : Type*} (e : ι ≃ ι') (L : V ≃ₗ[ℝ] W)
    (o : Orientation ℝ V ι) :
    Orientation.map ι' L (Orientation.reindex ℝ V e o) =
      Orientation.reindex ℝ W e (Orientation.map ι L o) := by
  induction o using Module.Ray.ind with
  | h a ha =>
    rw [Orientation.reindex_apply, Orientation.map_apply, Orientation.map_apply, Orientation.reindex_apply]
    rfl

variable {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (finrank ℝ PoleCovector)} {p : M} {s : PoleFibreScale}

private theorem volume_alternating_ne_zero (d : RiemannianHodgeContract I g ν p s) (x : M) :
    (ν x).toAlternatingMap ≠ 0 := by
  intro h
  apply d.volume_ne_zero I x
  exact ContinuousAlternatingMap.toAlternatingMap_injective h

private def volumeRay (d : RiemannianHodgeContract I g ν p s) (x : M) :
    Orientation ℝ (TangentSpace I x) (Fin TopDegree) :=
  rayOfNeZero ℝ (ν x).toAlternatingMap (volume_alternating_ne_zero d x)

private theorem chart_volumeRay_eq (d : RiemannianHodgeContract I g ν p s) (q x : M)
    (hx : x ∈ (trivializationAt PoleModel (TangentSpace I) q).baseSet) :
    ∃ h : (topFormChart ν q x).toAlternatingMap ≠ 0,
      Orientation.map (Fin TopDegree) (tangentChartEquiv I M q x hx) (volumeRay d x) =
        rayOfNeZero ℝ (topFormChart ν q x).toAlternatingMap h := by
  let L := tangentChartEquiv I M q x hx
  have hrep := topFormChart_toAlternatingMap ν q x hx
  have hn : (topFormChart ν q x).toAlternatingMap ≠ 0 := by
    rw [hrep]
    exact mt ((ν x).toAlternatingMap.compLinearEquiv_eq_zero_iff L.symm).mp
      (volume_alternating_ne_zero d x)
  refine ⟨hn, ?_⟩
  unfold volumeRay
  rw [Orientation.map_apply]
  exact (ray_eq_iff _ _).mpr (hrep.symm ▸ SameRay.refl _)

private theorem volumeRay_locally_constant (d : RiemannianHodgeContract I g ν p s)
    (q x : M) (hx : x ∈ (trivializationAt PoleModel (TangentSpace I) q).baseSet) :
    ∃ U : Set M, IsOpen U ∧ x ∈ U ∧
      ∃ hU : U ⊆ (trivializationAt PoleModel (TangentSpace I) q).baseSet,
      ∀ y : M, ∀ hy : y ∈ U,
        Orientation.map (Fin TopDegree) (tangentChartEquiv I M q y (hU hy)) (volumeRay d y) =
          Orientation.map (Fin TopDegree) (tangentChartEquiv I M q x hx) (volumeRay d x) := by
  let t := trivializationAt PoleModel (TangentSpace I) q
  let b := finBasisOfFinrankEq ℝ PoleModel modelDimension_eq
  let φ := topFormChart ν q
  let a (y : M) := φ y b
  obtain ⟨hφx, hrayx⟩ := chart_volumeRay_eq d q x hx
  have hax : a x ≠ 0 :=
    ((φ x).toAlternatingMap.map_basis_ne_zero_iff b).mpr hφx
  have hc : ContinuousAt a x :=
    (ContinuousAlternatingMap.apply ℝ PoleModel ℝ b).continuous.continuousAt.comp
      (continuousAt_topFormChart ν q x hx)
  have hpos : ∀ᶠ y in 𝓝 x, 0 < a y / a x := by
    by_cases h : 0 < a x
    · filter_upwards [hc.eventually (isOpen_Ioi.mem_nhds h)] with y hy
      exact div_pos hy h
    · have hh := lt_of_le_of_ne (le_of_not_gt h) hax
      filter_upwards [hc.eventually (isOpen_Iio.mem_nhds hh)] with y hy
      exact div_pos_of_neg_of_neg hy hh
  have hs : t.baseSet ∩ {y | 0 < a y / a x} ∈ 𝓝 x :=
    Filter.inter_mem (t.open_baseSet.mem_nhds hx) hpos
  obtain ⟨U, hU, hUopen, hxU⟩ := mem_nhds_iff.mp hs
  refine ⟨U, hUopen, hxU, fun _ hy => (hU hy).1, fun y hy => ?_⟩
  obtain ⟨hφy, hrayy⟩ := chart_volumeRay_eq d q y (hU hy).1
  rw [hrayy, hrayx, ray_eq_iff]
  have hcoef : (φ y).toAlternatingMap = (a y / a x) • (φ x).toAlternatingMap := by
    calc
      (φ y).toAlternatingMap = a y • b.det := (φ y).toAlternatingMap.eq_smul_basis_det b
      _ = (a y / a x) • (a x • b.det) := by rw [smul_smul, div_mul_cancel₀ _ hax]
      _ = (a y / a x) • (φ x).toAlternatingMap :=
        congrArg (_ • ·) ((φ x).toAlternatingMap.eq_smul_basis_det b).symm
  rw [hcoef]
  exact SameRay.sameRay_pos_smul_left _ (hU hy).2

/-- The volume form already specified in the contract determines a global manifold orientation. -/
def RiemannianHodgeContract.volumeOrientation (d : RiemannianHodgeContract I g ν p s) :
    ManifoldOrientation I M 4 where
  dimension_eq := modelDimension_eq.trans topDegree_eq
  orientation x := Orientation.reindex ℝ (TangentSpace I x) (finCongr topDegree_eq) (volumeRay d x)
  locally_constant q x hx := by
    obtain ⟨U, hUo, hxU, hU, hconst⟩ := volumeRay_locally_constant d q x hx
    refine ⟨U, hUo, hxU, hU, fun y hy => ?_⟩
    rw [reindex_map_orientation, reindex_map_orientation, hconst y hy]

/-- The global orientation recovers the existing signed ray at the original pole. -/
theorem RiemannianHodgeContract.volumeOrientation_at_pole
    (d : RiemannianHodgeContract I g ν p s) :
    d.volumeOrientation.orientation p = d.poleTopOrientation := by
  rfl

/-- Any supplied positive orthonormal frame at the original pole detects global agreement. -/
theorem RiemannianHodgeContract.volumeOrientation_eq_iff_of_frame [PreconnectedSpace M]
    (d : RiemannianHodgeContract I g ν p s) (O : ManifoldOrientation I M 4)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (horth : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (hpos : (poleFrameBasis F).orientation = O.orientation p) :
    d.volumeOrientation = O ↔ poleTopFrameValue ν F = 1 := by
  rw [d.poleTopFrameValue_eq_one_iff O F horth hpos, ← d.volumeOrientation_at_pole]
  exact ⟨fun h => congrArg (fun o : ManifoldOrientation I M 4 => o.orientation p) h,
    ManifoldOrientation.eq_of_eq_at d.volumeOrientation O p⟩

/-- The constructed frame also tests equality with the independent orientation. -/
theorem RiemannianHodgeContract.volumeOrientation_eq_iff [PreconnectedSpace M]
    (d : RiemannianHodgeContract I g ν p s) (O : ManifoldOrientation I M 4) :
    d.volumeOrientation = O ↔ poleTopFrameValue ν (positivePoleFrame g O p) = 1 :=
  d.volumeOrientation_eq_iff_of_frame O (positivePoleFrame g O p)
    (positivePoleFrame_inner g O p) (positivePoleFrame_orientation g O p)

/-- The positive conformal volume factor leaves the global orientation unchanged. -/
theorem RiemannianHodgeContract.conformal_volumeOrientation
    (d : RiemannianHodgeContract I g ν p s) (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) :
    (d.conformal I f hf).volumeOrientation = d.volumeOrientation := by
  apply ManifoldOrientation.ext
  intro x
  change Orientation.reindex ℝ (TangentSpace I x) (finCongr topDegree_eq)
      (volumeRay (d.conformal I f hf) x) =
    Orientation.reindex ℝ (TangentSpace I x) (finCongr topDegree_eq) (volumeRay d x)
  congr 1
  unfold volumeRay
  apply (ray_eq_iff _ _).mpr
  have h : (conformalTopForm I ν f hf x).toAlternatingMap =
      Real.exp (4 * f x) • (ν x).toAlternatingMap := rfl
  rw [h]
  exact SameRay.sameRay_pos_smul_left _ (Real.exp_pos _)

end SmoothPoincare.MasterTwo
