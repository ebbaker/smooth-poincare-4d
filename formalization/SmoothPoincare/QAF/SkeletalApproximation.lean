import SmoothPoincare.QAF.CubicalApproximation
import DifferentialGeometry.Topology.SimplicialComplex.Weights.DualSkeleton

/-! # Skeletal approximation on the finite cubical carrier

QAF-F09-E02, common skeleta, prepared for Edward B. Baker III with OpenAI Codex
assistance on 1 December 2026. Input `c273fe950` and the pinned packages.
Configured GPT-6.2 Sol / ultra. Independent serving metadata unavailable.
-/

open Set Metric Geometry DifferentialGeometry.Topology.PiecewiseLinear
open scoped ContinuousMap

namespace SmoothPoincare.QAF

private theorem mapsTo_simplicialMap_skeleton
    {E : Type*} [DecidableEq E] [NormedAddCommGroup E] [NormedSpace ℝ E]
    {J L : SimplicialComplex ℝ E} (hJ : IsSubdivision J L) {φ : E → E}
    (hφ : ∀ s ∈ J.faces, s.image φ ∈ L.faces) (k : ℕ) :
    MapsTo (simplicialMap J φ) (DifferentialGeometry.Topology.Engulfing.skeleton L k).space
      (DifferentialGeometry.Topology.Engulfing.skeleton L k).space := by
  intro x hx
  obtain ⟨t, ht, hxt⟩ := SimplicialComplex.mem_space_iff.mp hx
  obtain ⟨s, hs, hxs, hst⟩ := hJ.exists_face_subset_of_mem ht.1 hxt
  have hcard : s.card ≤ t.card :=
    (J.indep hs).card_le_card_of_subset_affineSpan
      ((subset_convexHull ℝ _).trans (hst.trans (convexHull_subset_affineSpan _)))
  refine (DifferentialGeometry.Topology.Engulfing.skeleton L k).convexHull_subset_space
    ⟨hφ s hs, Finset.card_image_le.trans (hcard.trans ht.2)⟩ ?_
  exact simplicialMap_mem_convexHull_image J φ hs hxs

open Classical DifferentialGeometry.Topology.Engulfing in
/-- Every continuous self-map of a finite cubical carrier admits a homotopic
piecewise-affine representative, uniformly within the prescribed positive
tolerance, preserving every skeleton of a single finite triangulation. -/
theorem exists_skeletal_cubical_selfmap_homotopic
    {n : ℕ} {mesh : ℝ} {cubes : Finset (Fin n → ℤ)}
    (d : C(cubicalCarrier mesh cubes, cubicalCarrier mesh cubes)) {ε : ℝ} (hε : 0 < ε) :
    ∃ (L : SimplicialComplex ℝ (EuclideanSpace ℝ (Fin n)))
      (g : C(cubicalCarrier mesh cubes, cubicalCarrier mesh cubes))
      (φ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)),
      L.faces.Finite ∧ L.space = cubicalCarrier mesh cubes ∧
      IsPiecewiseAffineOn φ (cubicalCarrier mesh cubes) ∧
      (∀ x : cubicalCarrier mesh cubes, (g x : EuclideanSpace ℝ (Fin n)) = φ x) ∧
      (∀ x, dist (g x) (d x) < ε) ∧ d.Homotopic g ∧
      ∀ k, MapsTo g (Subtype.val ⁻¹' (skeleton L k).space)
        (Subtype.val ⁻¹' (skeleton L k).space) := by
  obtain ⟨K, hKfinite, hKspace, _⟩ := exists_simplicialComplex_cubicalCarrier mesh cubes
  let : Finite K.faces := hKfinite.to_subtype
  obtain ⟨L, hL, hLfinite, _, hLdiam⟩ := exists_isSubdivision_diam_lt K
    (N := Module.finrank ℝ (EuclideanSpace ℝ (Fin n)))
    (fun _ hs => card_le_finrank_succ_of_mem_faces K hs) hε
  let : Finite L.faces := hLfinite.to_subtype
  have hspace := hL.space_eq.trans hKspace
  revert d
  rw [← hspace]
  intro d
  let f (x : EuclideanSpace ℝ (Fin n)) :=
    if hx : x ∈ L.space then (d ⟨x, hx⟩ : EuclideanSpace ℝ (Fin n)) else 0
  have hfval (x : L.space) : f x = (d x : EuclideanSpace ℝ (Fin n)) :=
    dite_eq_left x.property
  have hf : ContinuousOn f L.space := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact (continuous_subtype_val.comp d.continuous).congr fun x => (hfval x).symm
  have hfmap : MapsTo f L.space L.space := by
    intro x hx
    rw [hfval ⟨x, hx⟩]
    exact (d ⟨x, hx⟩).property
  obtain ⟨J, ψ, hJ, hJfinite, hψ, hclose⟩ :=
    exists_isSubdivision_simplicialApproximation L L hf hfmap
  have hdec : (fun a b : EuclideanSpace ℝ (Fin n) => Classical.propDecidable (a = b)) =
      (inferInstance : DecidableEq (EuclideanSpace ℝ (Fin n))) := Subsingleton.elim _ _
  rw [hdec] at hψ
  let : Finite J.faces := hJfinite.to_subtype
  let φ := simplicialMap J ψ
  have haff : IsPiecewiseAffineOn φ L.space := by
    rw [← hJ.space_eq]
    exact isPiecewiseAffineOn_simplicialMap J ψ
  have hφmap : MapsTo φ L.space L.space := by
    simpa only [hJ.space_eq] using simplicialMap_mapsTo J L ψ hψ
  let g : C(L.space, L.space) :=
    ⟨fun x => ⟨φ x, hφmap x.property⟩, haff.continuousOn.domRestrict.subtype_mk _⟩
  have hdist (x : L.space) : dist (g x) (d x) < ε := by
    change dist (φ x) (d x : EuclideanSpace ℝ (Fin n)) < ε
    rw [← hfval x]
    have hbdd : Bornology.IsBounded
        (convexHull ℝ (carrierFace L (f x) : Set (EuclideanSpace ℝ (Fin n)))) :=
      isBounded_convexHull.mpr (carrierFace L (f x)).finite_toSet.isBounded
    exact lt_of_le_of_lt
      (dist_le_diam_of_mem hbdd (hclose x x.property)
        (mem_convexHull_carrierFace (hfmap x.property)))
      (hLdiam _ (carrierFace_mem (hfmap x.property)))
  have hhom : d.Homotopic g := by
    let H (p : ℝ × EuclideanSpace ℝ (Fin n)) := (1 - p.1) • f p.2 + p.1 • φ p.2
    have hH : ContinuousOn H (Icc (0 : ℝ) 1 ×ˢ L.space) := by
      exact ((continuousOn_const.sub continuous_fst.continuousOn).smul
        (hf.comp continuous_snd.continuousOn fun _ hp => hp.2)).add
        (continuous_fst.continuousOn.smul
          (haff.continuousOn.comp continuous_snd.continuousOn fun _ hp => hp.2))
    have hHmap : MapsTo H (Icc (0 : ℝ) 1 ×ˢ L.space) L.space :=
      fun p hp => mapsTo_lineMap_of_mem_convexHull_carrierFace L hfmap hclose
        hp.1.1 hp.1.2 hp.2
    have hd : (⟨fun x : L.space => ⟨f x, hfmap x.property⟩,
        hf.domRestrict.subtype_mk _⟩ : C(L.space, L.space)) = d :=
      ContinuousMap.ext fun x => Subtype.ext (hfval x)
    rw [← hd]
    exact homotopic_restrict_of_continuousOn hf haff.continuousOn hfmap hφmap hH hHmap
      (fun x _ => by simp [H]) (fun x _ => by simp [H])
  exact ⟨L, g, φ, hLfinite, rfl, haff, fun _ => rfl, hdist, hhom,
    fun k x hx => mapsTo_simplicialMap_skeleton hJ hψ k hx⟩

end SmoothPoincare.QAF
