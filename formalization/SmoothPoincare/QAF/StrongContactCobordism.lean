import SmoothPoincare.QAF.ContactCobordismBoundary
import DifferentialGeometry.Topology.Manifold.InteriorAtlas

/-! # Exact forms on the given contact cobordism

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
M2F-02-E13 and QAF-F-E06, checkout `da84286b`. Actual serving settings unavailable.
The forms are smooth pullbacks along the original inclusion. The curvature
extends the intrinsic exterior derivative on the interior and comes from
the same ambient primitive across both boundary components.
-/

noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology Manifold Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

open SecondPuncture

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p} {D : Set M}

local notation "K" => contactCobordismRegion T D
local notation "V" => twicePunctured p q

/-- The actual inclusion of the compact region into the twice-punctured open. -/
def contactRegionInclusion (hq : q ∈ interior D) (x : K) : V :=
  ⟨x.val, contactCobordismRegion_subset_twicePunctured T hq x.property⟩

variable (atlas : SmoothBoundaryAtlas I 4 (contactCobordismRegion T D))

omit [I.Boundaryless] in
theorem contactRegionInclusion_smooth (hq : q ∈ interior D) :
    letI := atlas.toChartedSpace
    ContMDiff (𝓡∂ 4) I ∞ (contactRegionInclusion (T := T) hq) := by
  let := atlas.toChartedSpace
  exact (ContMDiff.subtypeVal_comp_iff V _).mp atlas.contMDiff_subtype_val

omit [I.Boundaryless] in
private theorem contactRegionInclusion_derivative (hq : q ∈ interior D) (x : K) :
    letI := atlas.toChartedSpace
    mfderiv (𝓡∂ 4) I (contactRegionInclusion (T := T) hq) x =
      mfderiv (𝓡∂ 4) I (Subtype.val : K → M) x := by
  let := atlas.toChartedSpace
  let := atlas.isManifold
  have h := mfderiv_comp (I := 𝓡∂ 4) (I' := I) (I'' := I) x
    ((contMDiff_subtype_val (U := V) (I := I) (n := ∞)).mdifferentiableAt (by simp))
    ((contactRegionInclusion_smooth atlas hq).mdifferentiableAt (by simp))
  ext v
  have hv := DFunLike.congr_fun h v
  change mfderiv (𝓡∂ 4) I (Subtype.val : K → M) x v =
    mfderiv I I (Subtype.val : V → M) _ (mfderiv (𝓡∂ 4) I (contactRegionInclusion hq) x v) at hv
  rw [mfderiv_subtype_val_apply] at hv
  exact hv.symm

/-- The pullback of the original primitive, including both boundary rims. -/
def contactRegionPrimitive (hq : q ∈ interior D) (A : DifferentialForm I V 1) :
    letI := atlas.toChartedSpace
    letI := atlas.isManifold
    DifferentialForm (𝓡∂ 4) K 1 := by
  letI := atlas.toChartedSpace
  letI := atlas.isManifold
  exact A.pullback (contactRegionInclusion (T := T) hq) (contactRegionInclusion_smooth atlas hq)

/-- The exact curvature on the region in its ambient-extension presentation. -/
def contactRegionCurvature (hq : q ∈ interior D) (A : DifferentialForm I V 1) :
    letI := atlas.toChartedSpace
    letI := atlas.isManifold
    DifferentialForm (𝓡∂ 4) K 2 := by
  letI := atlas.toChartedSpace
  letI := atlas.isManifold
  exact A.exteriorDerivative.pullback (contactRegionInclusion (T := T) hq)
    (contactRegionInclusion_smooth atlas hq)

/-- The physical volume form pulled back along the same ambient inclusion. -/
def contactRegionVolume :
    letI := atlas.toChartedSpace
    letI := atlas.isManifold
    DifferentialForm (𝓡∂ 4) K 4 := by
  letI := atlas.toChartedSpace
  letI := atlas.isManifold
  exact T.volume.pullback Subtype.val atlas.contMDiff_subtype_val

/-- The exact curvature of the pulled-back primitive in the intrinsic
interior. The smooth curvature on the whole region is its ambient extension. -/
theorem contactRegionCurvature_interior (hq : q ∈ interior D) (A : DifferentialForm I V 1) :
    letI := atlas.toChartedSpace
    letI := atlas.isManifold
    let U := DifferentialGeometry.Manifold.intrinsicInterior (𝓡∂ 4) ∞ (by simp) (M := K)
    let j : U → K := Subtype.val
    let hj : ContMDiff (𝓡∂ 4) (𝓡∂ 4) ∞ j := contMDiff_subtype_val
    ((contactRegionPrimitive atlas hq A).pullback j hj).exteriorDerivative =
      (contactRegionCurvature atlas hq A).pullback j hj := by
  let := atlas.toChartedSpace
  let := atlas.isManifold
  let U := DifferentialGeometry.Manifold.intrinsicInterior (𝓡∂ 4) ∞ (by simp) (M := K)
  let j : U → K := Subtype.val
  let hj : ContMDiff (𝓡∂ 4) (𝓡∂ 4) ∞ j := contMDiff_subtype_val
  change ((contactRegionPrimitive atlas hq A).pullback j hj).exteriorDerivative =
    (contactRegionCurvature atlas hq A).pullback j hj
  rw [contactRegionPrimitive, contactRegionCurvature,
    ← DifferentialForm.pullback_comp, ← DifferentialForm.pullback_comp]
  exact (DifferentialForm.exteriorDerivative_pullback _ _ A).symm

omit [T2Space M] [I.Boundaryless] in
/-- The pulled-back physical volume is nonzero even at a boundary point. -/
theorem contactRegionVolume_ne (x : K) :
    letI := atlas.toChartedSpace
    letI := atlas.isManifold
    contactRegionVolume atlas x ≠ 0 := by
  let := atlas.toChartedSpace
  let := atlas.isManifold
  classical
  intro hz
  apply T.volume_ne x.val
  ext v
  let L := mfderiv (𝓡∂ 4) I (Subtype.val : K → M) x
  have hsurj := (atlas.mfderiv_subtypeVal_bijective x).surjective
  let u (i : Fin 4) : TangentSpace (𝓡∂ 4) x := (hsurj (v i)).choose
  have hv : L ∘ u = v := funext (fun i => (hsurj (v i)).choose_spec)
  have hz' := DFunLike.congr_fun hz u
  change T.volume x.val (L ∘ u) = (0 : TangentSpace (𝓡∂ 4) x [⋀^Fin 4]→L[ℝ] ℝ) u at hz'
  change T.volume x.val (L ∘ u) = (0 : ℝ) at hz'
  change T.volume x.val v = (0 : TangentSpace I x.val [⋀^Fin 4]→L[ℝ] ℝ) v
  change T.volume x.val v = (0 : ℝ)
  rwa [hv] at hz'

/-- The pulled-back exact square has the original physical positive sign in
every positive frame of the cobordism, including along its boundary. -/
theorem contactRegionCurvatureSquare_pos (hq : q ∈ interior D)
    (A : DifferentialForm I V 1) (hA : PositivePrimitive T A) (x : K) :
    letI := atlas.toChartedSpace
    letI := atlas.isManifold
    ∀ v : Fin 4 → TangentSpace (𝓡∂ 4) x, 0 < contactRegionVolume atlas x v →
      0 < ((contactRegionCurvature atlas hq A).wedge (contactRegionCurvature atlas hq A)) x v := by
  let := atlas.toChartedSpace
  let := atlas.isManifold
  intro v hv
  let L := mfderiv (𝓡∂ 4) I (Subtype.val : K → M) x
  let e := contactRegionInclusion (T := T) hq
  let he := contactRegionInclusion_smooth atlas hq
  change 0 < T.volume x.val (L ∘ v) at hv
  change 0 < ((A.exteriorDerivative.pullback e he).wedge (A.exteriorDerivative.pullback e he)) x v
  rw [← DifferentialForm.pullback_wedge, DifferentialForm.pullback_apply,
    ContinuousAlternatingMap.compContinuousLinearMap_apply,
    contactRegionInclusion_derivative atlas hq x]
  exact hA (e x) (L ∘ v) hv

/-- The curvature square is nowhere zero on the original compact region. -/
theorem contactRegionCurvatureSquare_ne (hq : q ∈ interior D)
    (A : DifferentialForm I V 1) (hA : PositivePrimitive T A) (x : K) :
    letI := atlas.toChartedSpace
    letI := atlas.isManifold
    ((contactRegionCurvature atlas hq A).wedge (contactRegionCurvature atlas hq A)) x ≠ 0 := by
  let := atlas.toChartedSpace
  let := atlas.isManifold
  classical
  have hn := contactRegionVolume_ne atlas x
  obtain ⟨v, hv⟩ : ∃ v : Fin 4 → TangentSpace (𝓡∂ 4) x,
      contactRegionVolume atlas x v ≠ 0 := by
    by_contra! hz
    exact hn (ContinuousAlternatingMap.ext (fun v => hz v))
  let d := contactRegionVolume atlas x v
  let w := Function.update v 0 (d • v 0)
  have hw : 0 < contactRegionVolume atlas x w := by
    change 0 < (contactRegionVolume atlas x).toAlternatingMap
      (Function.update v 0 (d • v 0))
    rw [AlternatingMap.map_update_smul, Function.update_eq_self, smul_eq_mul]
    exact mul_self_pos.mpr hv
  intro hz
  have hpos := contactRegionCurvatureSquare_pos atlas hq A hA x w hw
  rw [hz] at hpos
  change 0 < (0 : TangentSpace (𝓡∂ 4) x [⋀^Fin 4]→L[ℝ] ℝ) w at hpos
  change (0 : ℝ) < 0 at hpos
  exact (lt_irrefl 0 hpos)

/-- Liouville equations on one actual ambient open and the derivative sign
against a defining function that is nonpositive on the region. -/
structure SignedContactRegionBoundary (A : DifferentialForm I V 1)
    (Y : ContactBoundaryGerm I M) (hY : Y.collar ≤ V)
    (level : C^∞⟮I, Y.collar; ℝ⟯)
    (Z : (x : Y.collar) → TangentSpace I x) (outward : Bool) : Prop where
  curvature : Y.alpha.exteriorDerivative = restrictSmoothFormOfLE hY A.exteriorDerivative
  contraction : ∀ (x : Y.collar) (w : TangentSpace I x),
    Y.alpha x ![w] = (restrictSmoothFormOfLE hY A.exteriorDerivative) x ![Z x, w]
  sign : ∀ x : Y.collar, x.val ∈ Y.sphere →
    let r : ℝ := mfderiv I 𝓘(ℝ, ℝ) level x (Z x)
    if outward then 0 < r else r < 0

/-- The original compact smooth region, its physical positivity, and the
signed Liouville data of its two named boundaries. The primitive and
curvature on its atlas are `contactRegionPrimitive` and `contactRegionCurvature`. -/
structure ExactContactCobordism {A : DifferentialForm I V 1}
    (C : OutwardContactCut T D A) (a : Fin 3 → ℝ) (hq : q ∈ interior D) where
  atlas : SmoothBoundaryAtlas I 4 K
  compact : IsCompact K
  boundary : letI := atlas.toChartedSpace
    ∀ x : K, (𝓡∂ 4).IsBoundaryPoint x ↔ x.val ∈ frontier D ∪ (contactOuterGerm T a).sphere
  positiveSquare : letI := atlas.toChartedSpace
    letI := atlas.isManifold
    ∀ (x : K) (v : Fin 4 → TangentSpace (𝓡∂ 4) x), 0 < contactRegionVolume atlas x v →
      0 < ((contactRegionCurvature atlas hq A).wedge (contactRegionCurvature atlas hq A)) x v
  innerSide : ∃ (U : Opens M) (hU : U ≤ C.collar), frontier D ⊆ (U : Set M) ∧
    ∀ x : U, x.val ∈ K ↔ C.innerLevel (Opens.inclusion hU x) ≤ 0
  inner : SignedContactRegionBoundary A C.innerGerm C.collar_in C.innerLevel C.liouville false
  outerIn : T.neighborhood ≤ V
  outerSide : ∀ x : T.neighborhood, x.val ∈ K ↔ T.outerLevel x ≤ 0
  outer : SignedContactRegionBoundary A (contactOuterGerm T a) outerIn T.outerLevel
    T.outerLiouville true

/-- Construct the exact region and its signed local boundary conditions
from the fixed outward cut and literal radial end curvature. -/
theorem exists_exactContactCobordism [CompactSpace M] {A : DifferentialForm I V 1}
    (C : OutwardContactCut T D A) (a : Fin 3 → ℝ) (hD : IsClosed D)
    (hDX : D ⊆ (poleOpen p : Set M)) (hq : q ∈ interior D)
    (hclear : T.neighborhood ≤ exterior p D hD) (hA : PositivePrimitive T A)
    (hcurv : restrictSmoothFormOfLE (hclear.trans (exterior_le_twice hD hq))
      A.exteriorDerivative = (radial T a).exteriorDerivative) :
    Nonempty (ExactContactCobordism C a hq) := by
  obtain ⟨B, hfront⟩ := exists_contactCobordismBoundaryAtlas C hD hDX hclear a
  obtain ⟨U, hU, hUrim, hUsides⟩ := C.contactCobordismRegion_inner_collar hD hDX hclear
  obtain ⟨hiCurv, hiContraction, hiSign⟩ := C.innerLiouville_equations
  let hNV := hclear.trans (exterior_le_twice hD hq)
  obtain ⟨hoCurv, hoContraction⟩ := T.outerLiouville_equations a A hNV hcurv
  refine ⟨⟨B, contactCobordismRegion_isCompact T D, ?_,
    contactRegionCurvatureSquare_pos B hq A hA, ?_, ⟨hiCurv, hiContraction, hiSign⟩,
    hNV, fun x => (T.outerLevel_nonpositive_iff_mem_region hD hclear x).symm,
    ⟨hoCurv, hoContraction, T.outerLiouville_outward a⟩⟩⟩
  · intro x
    rw [B.isBoundaryPoint_iff x, hfront x,
      contactCobordismRegion_frontier T hD hDX hclear C.givenBall a]
  · refine ⟨U, hU, hUrim, fun x => (hUsides x).trans ?_⟩
    exact neg_nonpos.symm

end SmoothPoincare.QAF
