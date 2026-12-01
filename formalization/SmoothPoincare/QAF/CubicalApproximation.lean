import SmoothPoincare.QAF.FiniteCubicalNeighborhood
import DifferentialGeometry.Topology.PiecewiseLinear.SimplicialApproximation
import DifferentialGeometry.Topology.PiecewiseLinear.Triangulation

/-! # Piecewise-affine approximation on the finite cubical carrier

QAF-F09-E02, bounded component D, prepared for Edward B. Baker III with OpenAI Codex
assistance on 1 December 2026. Input checkout `e4ed8396` and the pinned packages.
Configured GPT-6.2 Sol / ultra. Independent serving metadata unavailable.
The approximation takes place on the original carrier and uses a simplicial
triangulation of that carrier.
-/

open Set DifferentialGeometry.Topology.PiecewiseLinear
open scoped ContinuousMap

namespace SmoothPoincare.QAF

variable {n : ℕ}

/-- The two halfspaces for each coordinate cut out the original compact cube. -/
theorem isHPolytope_closedLatticeCube (mesh : ℝ) (k : Fin n → ℤ) :
    IsHPolytope (closedLatticeCube mesh k) := by
  let coordinate (i : Fin n) : EuclideanSpace ℝ (Fin n) →ₗ[ℝ] ℝ :=
    PiLp.projₗ 2 (fun _ : Fin n => ℝ) i
  refine ⟨isCompact_closedLatticeCube mesh k, Fin n ⊕ Fin n, inferInstance,
    Sum.elim (fun i => -(coordinate i)) coordinate,
    Sum.elim (fun i => -(mesh * (k i : ℝ))) (fun i => mesh * ((k i : ℝ) + 1)), ?_⟩
  ext x
  simp only [closedLatticeCube, mem_ofPred_eq, Sum.forall, Sum.elim_inl, Sum.elim_inr,
    LinearMap.neg_apply]
  constructor
  · intro hx
    exact ⟨fun i => neg_le_neg (hx i).1, fun i => (hx i).2⟩
  · rintro ⟨hl, hu⟩ i
    exact ⟨le_of_neg_le_neg (hl i), hu i⟩

/-- A finite geometric triangulation of the same carrier that respects each selected cube. -/
theorem exists_simplicialComplex_cubicalCarrier (mesh : ℝ) (cubes : Finset (Fin n → ℤ)) :
    ∃ L : Geometry.SimplicialComplex ℝ (EuclideanSpace ℝ (Fin n)),
      L.faces.Finite ∧ L.space = cubicalCarrier mesh cubes ∧
      ∀ k ∈ cubes, closedLatticeCube mesh k =
        ⋃ s ∈ {s ∈ L.faces | convexHull ℝ (s : Set (EuclideanSpace ℝ (Fin n))) ⊆
            closedLatticeCube mesh k}, convexHull ℝ (s : Set (EuclideanSpace ℝ (Fin n))) := by
  let C (k : {k // k ∈ cubes}) := closedLatticeCube mesh k.val
  obtain ⟨L, hfinite, hspace, hcover⟩ := exists_simplicialComplex_of_forall_isHPolytope C
    (fun k => isHPolytope_closedLatticeCube mesh k.val)
  have hUnion : (⋃ k, C k) = cubicalCarrier mesh cubes := by
    ext x
    constructor
    · intro hx
      obtain ⟨k, hk⟩ := mem_iUnion.mp hx
      exact mem_iUnion₂.mpr ⟨k.val, k.property, hk⟩
    · intro hx
      obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion.mpr ⟨⟨k, hk⟩, hxk⟩
  exact ⟨L, hfinite, hspace.trans hUnion, fun k hk => hcover ⟨k, hk⟩⟩

/-- Every continuous selfmap of a finite cubical carrier is homotopic within that carrier
to a piecewise-affine selfmap with the prescribed positive uniform error. -/
theorem exists_piecewiseAffine_cubical_selfmap_homotopic
    {mesh : ℝ} {cubes : Finset (Fin n → ℤ)}
    (f : C(cubicalCarrier mesh cubes, cubicalCarrier mesh cubes)) {ε : ℝ} (hε : 0 < ε) :
    ∃ (g : C(cubicalCarrier mesh cubes, cubicalCarrier mesh cubes))
      (φ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)),
      IsPiecewiseAffineOn φ (cubicalCarrier mesh cubes) ∧
      (∀ x : cubicalCarrier mesh cubes, (g x : EuclideanSpace ℝ (Fin n)) = φ x) ∧
      (∀ x : cubicalCarrier mesh cubes, dist (g x) (f x) < ε) ∧ f.Homotopic g := by
  classical
  obtain ⟨L, hfinite, hspace, _⟩ := exists_simplicialComplex_cubicalCarrier mesh cubes
  let : Finite L.faces := hfinite.to_subtype
  revert f
  rw [← hspace]
  intro f
  let f' (x : EuclideanSpace ℝ (Fin n)) :=
    if hx : x ∈ L.space then (f ⟨x, hx⟩ : EuclideanSpace ℝ (Fin n)) else 0
  have hf' (x : L.space) : f' x = (f x : EuclideanSpace ℝ (Fin n)) :=
    dite_eq_left x.property
  have hcont : ContinuousOn f' L.space := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact (continuous_subtype_val.comp f.continuous).congr fun x => (hf' x).symm
  have hmap : MapsTo f' L.space L.space := by
    intro x hx
    rw [hf' ⟨x, hx⟩]
    exact (f ⟨x, hx⟩).property
  obtain ⟨φ, hφ, hφmap, hdist, hhom⟩ :=
    exists_isPiecewiseAffineOn_mapsTo_dist_lt_homotopic L L hcont hmap hε
  let g : C(L.space, L.space) :=
    ⟨fun x => ⟨φ x, hφmap x.property⟩, hφ.continuousOn.domRestrict.subtype_mk _⟩
  have hF : (⟨fun x : L.space => ⟨f' x, hmap x.property⟩,
      hcont.domRestrict.subtype_mk _⟩ : C(L.space, L.space)) = f :=
    ContinuousMap.ext fun x => Subtype.ext (hf' x)
  refine ⟨g, φ, hφ, fun _ => rfl, fun x => ?_, ?_⟩
  · change dist (φ x) (f x : EuclideanSpace ℝ (Fin n)) < ε
    rw [← hf' x]
    exact hdist x x.property
  · simpa only [hF] using hhom

end SmoothPoincare.QAF
