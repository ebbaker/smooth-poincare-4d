import SmoothPoincare.QAF.ContactCobordismLiouville
import SmoothPoincare.QAF.ContactCobordismRegion
import DifferentialGeometry.Topology.Manifold.EuclideanBoundaryCoordinates
import DifferentialGeometry.Topology.Manifold.OpenSubtypeDiffeomorph
import DifferentialGeometry.Topology.Manifold.RegularLevel.Coordinates
import DifferentialGeometry.Topology.Manifold.SmoothBoundaryAtlas.Tangent

/-! # Smooth boundary of the original ordinary contact region

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
M2F-02-E13 and QAF-F-E06, checkout `da84286b`. Actual serving model and effort
unavailable. The half-space atlas uses the two actual regular levels and
the original ambient smooth structure.
-/

noncomputable section

open DifferentialGeometry DifferentialGeometry.Topology Manifold Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

open SecondPuncture

local notation "𝓘₁" => 𝓘(ℝ, ℝ)
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

omit [T2Space M] in
private theorem contactInteriorChart {V : Set M} (hV : IsOpen V) {x : M} (hx : x ∈ V) :
    ∃ φ : PartialDiffeomorph I 𝓘₄ M PoleModel ∞,
      x ∈ φ.source ∧ φ.source ⊆ V ∧ ∀ y ∈ φ.source, 0 < φ y 0 := by
  let c := PartialDiffeomorph.extendedChart (I := I) x
  let v : PoleModel := WithLp.toLp 2 (fun _ ↦ 1) - c x
  let d := c.trans (translateDiffeomorph v).toPartialDiffeomorph
  have hxsource : x ∈ d.source := ⟨mem_extChartAt_source x, mem_univ _⟩
  have hxpos : 0 < d x 0 := by
    change 0 < (c x + v) 0
    simp [v]
  let W := (d.source ∩ d ⁻¹' {z | 0 < z 0}) ∩ V
  have hW : IsOpen W := (d.toOpenPartialHomeomorph.isOpen_inter_preimage
    (isOpen_lt continuous_const (by fun_prop))).inter hV
  exact ⟨PartialDiffeomorph.restrict d W hW, ⟨hxsource, ⟨hxsource, hxpos⟩, hx⟩,
    fun _ hy => hy.2.2, fun _ hy => hy.2.1.2⟩

omit [T2Space M] in
private theorem contactRegularBoundaryChart {K : Set M} {U : Opens M}
    (f : C^∞⟮I, U; ℝ⟯) {s : Set U} (hs : IsOpen s) {x : U} (hx : x ∈ s)
    (hzero : f x = 0) (hreg : mfderiv I 𝓘₁ f x ≠ 0)
    (hsides : ∀ y ∈ s, y.val ∈ K ↔ 0 ≤ f y) :
    ∃ φ : PartialDiffeomorph I 𝓘₄ M PoleModel ∞, x.val ∈ φ.source ∧
      (∀ y ∈ φ.source, y ∈ K ↔ 0 ≤ φ y 0) ∧ φ x.val 0 = 0 := by
  obtain ⟨Φ, hxΦ, hsΦ, hΦ⟩ :=
    DifferentialGeometry.Manifold.RegularLevel.exists_product_coordinates_of_contMDiffOn
      (m := 3) I (by simp [PoleModel]) hs f.contMDiff.contMDiffOn hx hreg
  let j := DifferentialGeometry.Manifold.openSubtypePartialDiffeomorph I U ⟨x⟩
  let σ := Diffeomorph.prodComm 𝓘₁ (𝓡 3) ℝ (EuclideanSpace ℝ (Fin 3)) ∞
  let φ := ((j.symm.trans Φ).trans σ.toPartialDiffeomorph).trans
    (signedNormalFirstDiffeomorph 3 true).toPartialDiffeomorph
  have hmem {y : M} (hy : y ∈ j.target) : (j.symm y).val = y :=
    j.right_inv hy
  have hcoord {y : M} (hy : y ∈ φ.source) : φ y 0 = f (j.symm y) := by
    change signedNormalFirstEquiv 3 true (σ (Φ (j.symm y))) 0 = _
    rw [signedNormalFirstEquiv_zero]
    exact hΦ (j.symm y) hy.1.1.2
  have hj : x.val ∈ j.target := by
    simp [j]
  have he : j.symm x.val = x := j.left_inv (by simp [j] : x ∈ j.source)
  have hxφ : x.val ∈ φ.source := by
    have hΦx : j.symm x.val ∈ Φ.source := by rw [he]; exact hxΦ
    exact ⟨⟨⟨hj, hΦx⟩, mem_univ _⟩, mem_univ _⟩
  refine ⟨φ, hxφ, ?_, by rw [hcoord hxφ, he, hzero]⟩
  intro y hy
  rw [hcoord hy]
  have hside := hsides (j.symm y) (hsΦ hy.1.1.2)
  rw [hmem hy.1.1.1] at hside
  exact hside

/-- The actual two-ball complement carries a smooth half-space atlas. Its
boundary predicate is the ambient frontier on the original subtype. -/
theorem exists_contactCobordismBoundaryAtlas {T : MarkedEnd I p} {D : Set M}
    {A : DifferentialForm I (twicePunctured p q) 1} (C : OutwardContactCut T D A)
    (hD : IsClosed D) (hDX : D ⊆ (poleOpen p : Set M))
    (hclear : T.neighborhood ≤ exterior p D hD) (a : Fin 3 → ℝ) :
    ∃ atlas : SmoothBoundaryAtlas I 4 (contactCobordismRegion T D),
      ∀ x : contactCobordismRegion T D,
        atlas.ambientChart x x.val 0 = 0 ↔ x.val ∈ frontier (contactCobordismRegion T D) := by
  classical
  let K := contactCobordismRegion T D
  obtain ⟨U, hU, hUrim, hUsides⟩ := C.contactCobordismRegion_inner_collar hD hDX hclear
  have hcharts (x : K) : ∃ φ : PartialDiffeomorph I 𝓘₄ M PoleModel ∞,
      x.val ∈ φ.source ∧ (∀ y ∈ φ.source, y ∈ K ↔ 0 ≤ φ y 0) ∧
      (φ x.val 0 = 0 ↔ x.val ∈ frontier K) := by
    by_cases hx : x.val ∈ frontier K
    · have hparts : x.val ∈ frontier D ∪ (contactOuterGerm T a).sphere :=
        contactCobordismRegion_frontier T hD hDX hclear C.givenBall a ▸ hx
      obtain ⟨φ, hsrc, hside, hzero⟩ :
          ∃ φ : PartialDiffeomorph I 𝓘₄ M PoleModel ∞,
            x.val ∈ φ.source ∧ (∀ y ∈ φ.source, y ∈ K ↔ 0 ≤ φ y 0) ∧ φ x.val 0 = 0 := by
        rcases hparts with hin | hout
        · let y : C.collar := ⟨x.val, C.rim_in hin⟩
          let s : Set C.collar := Subtype.val ⁻¹' (U : Set M)
          have hreg : mfderiv I 𝓘₁ C.level y ≠ 0 := by
            intro hz
            have h := C.outward y hin
            rw [hz, zero_apply] at h
            exact (lt_irrefl 0 h)
          refine contactRegularBoundaryChart C.level (U.isOpen.preimage continuous_subtype_val)
            (show y ∈ s from hUrim hin) ((C.rim y).mp hin) hreg ?_
          intro z hz
          have he : Opens.inclusion hU ⟨z.val, hz⟩ = z := Subtype.ext rfl
          simpa only [he] using hUsides (⟨z.val, hz⟩ : U)
        · let y : T.neighborhood := ⟨x.val, (contactOuterGerm T a).sphere_in hout⟩
          let f : C^∞⟮I, T.neighborhood; ℝ⟯ := ⟨-T.outerLevel, T.outerLevel.contMDiff.neg⟩
          have hreg : mfderiv I 𝓘₁ f y ≠ 0 := by
            intro hz
            change mfderiv I 𝓘₁ (-(T.outerLevel : T.neighborhood → ℝ)) y = 0 at hz
            rw [mfderiv_neg, neg_eq_zero] at hz
            have h := T.outerLiouville_outward a y hout
            rw [hz, zero_apply] at h
            exact (lt_irrefl 0 h)
          refine contactRegularBoundaryChart f isOpen_univ (mem_univ y)
            (neg_eq_zero.mpr ((T.outerLevel_zero_iff a y).mpr hout)) hreg ?_
          intro z _
          change z.val ∈ K ↔ 0 ≤ -T.outerLevel z
          rw [neg_nonneg]
          exact (T.outerLevel_nonpositive_iff_mem_region hD hclear z).symm
      exact ⟨φ, hsrc, hside, iff_of_true hzero hx⟩
    · have hi := (mem_interior_iff_notMem_frontier x.property).mpr hx
      obtain ⟨φ, hsrc, hsub, hpos⟩ := contactInteriorChart (I := I) isOpen_interior hi
      exact ⟨φ, hsrc, fun y hy => iff_of_true (interior_subset (hsub hy)) (hpos y hy).le,
        iff_of_false (hpos _ hsrc).ne' hx⟩
  choose φ hmem hside hzero using hcharts
  exact ⟨⟨φ, hmem, hside⟩, hzero⟩

/-- On the original compact-region subtype the ambient inclusion is smooth
with bijective tangent map, and the two named rims are its smooth boundary. -/
theorem exists_contactCobordismManifold {T : MarkedEnd I p} {D : Set M}
    {A : DifferentialForm I (twicePunctured p q) 1} (C : OutwardContactCut T D A)
    (hD : IsClosed D) (hDX : D ⊆ (poleOpen p : Set M))
    (hclear : T.neighborhood ≤ exterior p D hD) (a : Fin 3 → ℝ) :
    ∃ cs : ChartedSpace (EuclideanHalfSpace 4) (contactCobordismRegion T D),
      letI := cs
      IsManifold (𝓡∂ 4) ∞ (contactCobordismRegion T D) ∧
      ContMDiff (𝓡∂ 4) I ∞ (Subtype.val : contactCobordismRegion T D → M) ∧
      (∀ x : contactCobordismRegion T D,
        Function.Bijective (mfderiv (𝓡∂ 4) I (Subtype.val : contactCobordismRegion T D → M) x)) ∧
      (∀ x : contactCobordismRegion T D,
        (𝓡∂ 4).IsBoundaryPoint x ↔ x.val ∈ frontier D ∪ (contactOuterGerm T a).sphere) := by
  obtain ⟨atlas, hfront⟩ := exists_contactCobordismBoundaryAtlas C hD hDX hclear a
  refine ⟨atlas.toChartedSpace, atlas.isManifold, atlas.contMDiff_subtype_val,
    atlas.mfderiv_subtypeVal_bijective, fun x => (atlas.isBoundaryPoint_iff x).trans ?_⟩
  rw [hfront x, contactCobordismRegion_frontier T hD hDX hclear C.givenBall a]

end SmoothPoincare.QAF
