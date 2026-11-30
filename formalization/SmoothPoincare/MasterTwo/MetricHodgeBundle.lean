import SmoothPoincare.MasterTwo.NormalizedHodge
import SmoothPoincare.MasterTwo.SmoothPairingInverse
import DifferentialGeometry.Geometry.Metric.Duality
import Mathlib.Geometry.Manifold.VectorBundle.Hom

/-! # Primitive pairings and the actual smooth two-form bundle

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The local smoothness obligations below concern the metric and wedge pairings,
not the star itself. Their automatic construction from an arbitrary geometric
metric and oriented unit volume remains a separate supplier obligation.
-/

noncomputable section
open Bundle Module exteriorPower Filter
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

private local instance : NormedAddCommGroup (PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace
private local instance : NormedAddCommGroup (PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedAddCommGroup
private local instance : NormedSpace ℝ (PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) :=
  ContinuousLinearMap.toNormedSpace

instance poleTwoForm_finiteDimensional : FiniteDimensional ℝ PoleTwoForm :=
  FiniteDimensional.of_surjective (covariantExteriorBridge PoleModel 2).toLinearMap
    (covariantExteriorBridge PoleModel 2).surjective

/-- The induced metric identifies the continuous two-form fibre with its dual. -/
def PoleFibreScale.formMetric (g : PoleFibreScale) :
    PoleTwoForm ≃L[ℝ] (PoleTwoForm →L[ℝ] ℝ) := by
  let e : PoleTwoForm ≃ₗ[ℝ] (PoleTwoForm →L[ℝ] ℝ) :=
    (((covariantExteriorBridge PoleModel 2).symm.trans
    (LinearEquiv.ofBijective (g.dualMetric.exteriorPower 2)
      (g.dualMetric.bijective_exteriorPower 2 g.nonsingular))).trans
    (covariantExteriorBridge PoleModel 2).symm.dualMap |>.trans
      LinearMap.toContinuousLinearMap)
  exact LinearEquiv.toContinuousLinearEquiv (𝕜 := ℝ) (E := PoleTwoForm)
    (F := PoleTwoForm →L[ℝ] ℝ) e

/-- The wedge pairing is transported with the same canonical normalization. -/
def PoleFibreScale.formWedge (g : PoleFibreScale) :
    PoleTwoForm ≃L[ℝ] (PoleTwoForm →L[ℝ] ℝ) := by
  let e : PoleTwoForm ≃ₗ[ℝ] (PoleTwoForm →L[ℝ] ℝ) :=
    (((covariantExteriorBridge PoleModel 2).symm.trans
    (wedgePairing g.volume (by simp [PoleCovector, PoleModel])).toPerfPair).trans
    (covariantExteriorBridge PoleModel 2).symm.dualMap |>.trans
      LinearMap.toContinuousLinearMap)
  exact LinearEquiv.toContinuousLinearEquiv (𝕜 := ℝ) (E := PoleTwoForm)
    (F := PoleTwoForm →L[ℝ] ℝ) e

theorem PoleFibreScale.formMetric_apply (g : PoleFibreScale) (α β : PoleTwoForm) :
    g.formMetric α β = g.dualMetric.exteriorPower 2
      ((covariantExteriorBridge PoleModel 2).symm α)
      ((covariantExteriorBridge PoleModel 2).symm β) := rfl

theorem PoleFibreScale.formWedge_apply (g : PoleFibreScale) (α β : PoleTwoForm) :
    g.formWedge α β = wedgePairing g.volume (by simp [PoleCovector, PoleModel])
      ((covariantExteriorBridge PoleModel 2).symm α)
      ((covariantExteriorBridge PoleModel 2).symm β) := rfl

/-- This is the defining pairing identity, not an additional star hypothesis. -/
theorem PoleFibreScale.formMetric_formStar (g : PoleFibreScale) (α : PoleTwoForm) :
    g.formMetric (g.formStar α) = g.formWedge α := by
  obtain ⟨η, rfl⟩ := (covariantExteriorBridge PoleModel 2).surjective α
  ext β
  rw [g.formStar_bridge, g.formMetric_apply, g.formWedge_apply]
  simp only [LinearEquiv.symm_apply_apply]
  change g.dualMetric.exteriorPower 2
    (hodgeStar g.dualMetric g.nonsingular g.volume (by simp [PoleCovector, PoleModel]) η) _ = _
  rw [hodgeStar_apply]
  exact DFunLike.congr_fun
    ((LinearEquiv.ofBijective _ (g.dualMetric.bijective_exteriorPower 2 g.nonsingular)).apply_symm_apply _) _

/-- Pull back both slots of a continuous bilinear pairing by the same map. -/
def pullPairing (B : PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ)
    (A : PoleTwoForm →L[ℝ] PoleTwoForm) : PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ :=
  ((ContinuousLinearMap.compL ℝ PoleTwoForm PoleTwoForm ℝ).flip A).comp (B.comp A)

theorem pullPairing_apply (B : PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ)
    (A : PoleTwoForm →L[ℝ] PoleTwoForm) (α β : PoleTwoForm) :
    pullPairing B A α β = B (A α) (A β) := rfl

/-- A change of fibre coordinates preserves invertibility of a pairing. -/
theorem pullPairing_isInvertible
    (B : PoleTwoForm ≃L[ℝ] (PoleTwoForm →L[ℝ] ℝ))
    (A : PoleTwoForm ≃L[ℝ] PoleTwoForm) :
    (pullPairing B.toContinuousLinearMap A.toContinuousLinearMap).IsInvertible := by
  let D : (PoleTwoForm →L[ℝ] ℝ) ≃ₗ[ℝ] (PoleTwoForm →L[ℝ] ℝ) :=
    (LinearMap.toContinuousLinearMap.symm.trans A.toLinearEquiv.dualMap).trans
      LinearMap.toContinuousLinearMap
  let DC : (PoleTwoForm →L[ℝ] ℝ) ≃L[ℝ] (PoleTwoForm →L[ℝ] ℝ) :=
    LinearEquiv.toContinuousLinearEquiv (𝕜 := ℝ) (E := PoleTwoForm →L[ℝ] ℝ)
      (F := PoleTwoForm →L[ℝ] ℝ) D
  let T := (A.trans B).trans DC
  exact ⟨T, rfl⟩

section Bundle

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M]
  [ChartedSpace H M] (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M]

/-- The actual covariant two-form bundle used by `DifferentialForm`. -/
abbrev PoleFormBundle := Bundle.continuousAlternatingMap ℝ (Fin 2) PoleModel
  (TangentSpace I : M → Type _) ℝ (Bundle.Trivial M ℝ)

/-- The primitive metric pairing in the actual bundle trivialization at x₀. -/
def localFormMetric (scale : M → PoleFibreScale) (x₀ x : M) :
    PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ :=
  pullPairing (scale x).formMetric.toContinuousLinearMap
    ((trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀).symmL ℝ x)

/-- The primitive wedge pairing in that same trivialization. -/
def localFormWedge (scale : M → PoleFibreScale) (x₀ x : M) :
    PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ :=
  pullPairing (scale x).formWedge.toContinuousLinearMap
    ((trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀).symmL ℝ x)

/-- Primitive supplier obligations, with no star-smoothness premise. -/
structure SmoothHodgePairings (scale : M → PoleFibreScale) : Prop where
  metric : ∀ x₀, ContMDiffAt I 𝓘(ℝ, PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) ∞
    (localFormMetric I scale x₀) x₀
  wedge : ∀ x₀, ContMDiffAt I 𝓘(ℝ, PoleTwoForm →L[ℝ] PoleTwoForm →L[ℝ] ℝ) ∞
    (localFormWedge I scale x₀) x₀

/-- The local metric pairing is invertible throughout the chart base set. -/
theorem localFormMetric_isInvertible (scale : M → PoleFibreScale) (x₀ x : M)
    (hx : x ∈ (trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀).baseSet) :
    (localFormMetric I scale x₀ x).IsInvertible := by
  let e := trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀
  have he := e.symm_continuousLinearEquivAt_eq' (R := ℝ) hx
  unfold localFormMetric
  rw [← he]
  exact pullPairing_isInvertible (scale x).formMetric
    (e.continuousLinearEquivAt ℝ x hx).symm

set_option backward.isDefEq.respectTransparency false in
/-- In actual two-form coordinates, the star is metric inverse times wedge. -/
theorem localFormStar_eq_pairingInverse (scale : M → PoleFibreScale) (x₀ x : M)
    (hx : x ∈ (trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀).baseSet)
    (α : PoleFormBundle I (M := M) x) :
    (trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀
      ⟨x, (scale x).formStar α⟩).2 =
    pairingInverse (localFormMetric I scale x₀ x) (localFormWedge I scale x₀ x)
      ((trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀ ⟨x, α⟩).2) := by
  let e := trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀
  have hc (β : PoleFormBundle I (M := M) x) : e.symmL ℝ x (e ⟨x, β⟩).2 = β := by
    rw [← Trivialization.continuousLinearMapAt_apply_of_mem ℝ e hx]
    exact e.symmL_continuousLinearMapAt hx β
  have hInv := localFormMetric_isInvertible I scale x₀ x hx
  apply Eq.symm
  change (localFormMetric I scale x₀ x).inverse _ = _
  apply hInv.inverse_apply_eq.mpr
  ext β
  change (scale x).formWedge (e.symmL ℝ x (e ⟨x, α⟩).2) (e.symmL ℝ x β) =
    (scale x).formMetric (e.symmL ℝ x (e ⟨x, (scale x).formStar α⟩).2)
      (e.symmL ℝ x β)
  calc
    _ = (scale x).formWedge α (e.symmL ℝ x β) :=
      congrArg (fun a : PoleTwoForm => (scale x).formWedge a (e.symmL ℝ x β)) (hc α)
    _ = (scale x).formMetric ((scale x).formStar α) (e.symmL ℝ x β) :=
      (DFunLike.congr_fun ((scale x).formMetric_formStar α) (e.symmL ℝ x β)).symm
    _ = _ := congrArg (fun a : PoleTwoForm => (scale x).formMetric a (e.symmL ℝ x β))
      (hc ((scale x).formStar α)).symm

/-- Primitive smooth pairings make the pointwise star a genuine smooth section. -/
theorem SmoothHodgePairings.contMDiff_star {scale : M → PoleFibreScale}
    (h : SmoothHodgePairings I scale) (α : DifferentialGeometry.DifferentialForm I M 2) :
    ContMDiff I (I.prod 𝓘(ℝ, PoleTwoForm)) ∞
      (fun x => TotalSpace.mk' PoleTwoForm (E := PoleFormBundle I) x
        ((scale x).formStar (α x))) := by
  intro x₀
  apply (Bundle.contMDiffAt_section (IB := I) (F := PoleTwoForm)
    (E := PoleFormBundle I) (s := fun x => (scale x).formStar (α x)) x₀).mpr
  have hα := (Bundle.contMDiffAt_section (IB := I) (F := PoleTwoForm)
    (E := PoleFormBundle I) (s := fun x => α x) x₀).mp (α.contMDiff_toFun x₀)
  have hInv := localFormMetric_isInvertible I scale x₀ x₀
    (mem_baseSet_trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀)
  have hs := contMDiffAt_pairingInverse_apply (h.metric x₀) (h.wedge x₀) hInv hα
  apply hs.congr_of_eventuallyEq
  filter_upwards [(trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀).open_baseSet.mem_nhds
    (mem_baseSet_trivializationAt PoleTwoForm (PoleFormBundle I (M := M)) x₀)] with x hx
  exact localFormStar_eq_pairingInverse I scale x₀ x hx (α x)

/-- The resulting linear operator acts on all actual smooth two-forms. -/
def SmoothHodgePairings.star {scale : M → PoleFibreScale} (h : SmoothHodgePairings I scale) :
    DifferentialGeometry.DifferentialForm I M 2 →ₗ[ℝ]
      DifferentialGeometry.DifferentialForm I M 2 where
  toFun α := ⟨fun x => (scale x).formStar (α x), h.contMDiff_star I α⟩
  map_add' α β := by
    apply ContMDiffSection.ext
    intro x
    exact (scale x).formStar.map_add (α x) (β x)
  map_smul' a α := by
    apply ContMDiffSection.ext
    intro x
    exact (scale x).formStar.map_smul a (α x)

theorem SmoothHodgePairings.star_apply {scale : M → PoleFibreScale}
    (h : SmoothHodgePairings I scale) (α : DifferentialGeometry.DifferentialForm I M 2) (x : M) :
    h.star I α x = (scale x).formStar (α x) := rfl

/-- A smooth metric, specified unit top form encoding an orientation, and original pole scale
must be identified with the very same fibre field. Smoothness of the primitive
pairings remains an explicit supplier; no existence assertion is made here. -/
structure RiemannianHodgeContract
    (g : DifferentialGeometry.SmoothRiemannianMetric I M)
    (ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector))
    (p : M) (originalScale : PoleFibreScale) where
  scale : M → PoleFibreScale
  dualMetric_eq : ∀ x a b, (scale x).dualMetric a b = g.inner x
    (DifferentialGeometry.Geometry.Operator.metricSharp g x a)
    (DifferentialGeometry.Geometry.Operator.metricSharp g x b)
  unitVolume_eq : ∀ x, covariantExteriorBridge PoleModel (Module.finrank ℝ PoleCovector)
    ((scale x).volume.symm 1) = ν x
  at_pole : scale p = originalScale
  smoothPairings : SmoothHodgePairings I scale

/-- The geometric contract gives the smooth operator, retaining every matching premise. -/
def RiemannianHodgeContract.star
    {g : DifferentialGeometry.SmoothRiemannianMetric I M}
    {ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)}
    {p : M} {originalScale : PoleFibreScale}
    (d : RiemannianHodgeContract I g ν p originalScale) :
    DifferentialGeometry.DifferentialForm I M 2 →ₗ[ℝ]
      DifferentialGeometry.DifferentialForm I M 2 := d.smoothPairings.star I

/-- Evaluation at the marked point uses the originally supplied scale exactly. -/
theorem RiemannianHodgeContract.star_at_pole
    {g : DifferentialGeometry.SmoothRiemannianMetric I M}
    {ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)}
    {p : M} {originalScale : PoleFibreScale}
    (d : RiemannianHodgeContract I g ν p originalScale)
    (α : DifferentialGeometry.DifferentialForm I M 2) :
    d.star I α p = originalScale.formStar (α p) := by
  change (d.scale p).formStar (α p) = _
  rw [d.at_pole]

/-- Involution holds on the whole smooth-form space once primitive smoothness is supplied. -/
theorem SmoothHodgePairings.star_star {scale : M → PoleFibreScale}
    (h : SmoothHodgePairings I scale) (α : DifferentialGeometry.DifferentialForm I M 2) :
    h.star I (h.star I α) = α := by
  apply ContMDiffSection.ext
  intro x
  exact (scale x).formStar_formStar (α x)

/-- The specified top form is nonzero at every point; its sign encodes the chosen orientation. -/
theorem RiemannianHodgeContract.volume_ne_zero
    {g : DifferentialGeometry.SmoothRiemannianMetric I M}
    {ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)}
    {p : M} {originalScale : PoleFibreScale}
    (d : RiemannianHodgeContract I g ν p originalScale) (x : M) : ν x ≠ 0 := by
  rw [← d.unitVolume_eq x]
  apply (map_ne_zero_iff _ (covariantExteriorBridge PoleModel _).injective).mpr
  intro hzero
  have h := congrArg (d.scale x).volume hzero
  simp at h

end Bundle
end SmoothPoincare.MasterTwo
