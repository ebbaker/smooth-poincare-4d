import DifferentialGeometry.Topology.Handle.Defs
import Mathlib.Analysis.Normed.Module.RCLike.Real
import Mathlib.Topology.Homeomorph.Lemmas

/-! # The marked carrier of a partial cocore carve

CRV E01 takes the normal coordinate first in each enlarged bidisk.
The deleted set contains every cocore coordinate, including its boundary.
The results here concern the carrier before rounding corners. They apply
to the underlying homeomorphism of the given stabilized diffeomorphism.
-/

open DifferentialGeometry.Topology Set Metric
open scoped Topology

namespace SmoothPoincare.MasterTwo

variable {σ X Y : Type*}

/-- Relative interior in the full enlarged bidisk. The test is independent
of the second coordinate, even when that coordinate lies on the belt face. -/
theorem interior_cocoreProduct {r : ℝ} (hr : 0 < r) (hsmall : r < 1) :
    interior {p : Handle.StandardHandle 2 2 | ‖p.1.val‖ ≤ r} =
      {p : Handle.StandardHandle 2 2 | ‖p.1.val‖ < r} := by
  let cut : Set (ClosedCell 2) := {z | ‖z.val‖ ≤ r}
  change interior (Prod.fst ⁻¹' cut) = _
  rw [← isOpenMap_fst.preimage_interior_eq_interior_preimage continuous_fst]
  ext p
  change p.1 ∈ interior cut ↔ ‖p.1.val‖ < r
  constructor
  · intro h
    have hle : p.1 ∈ cut := interior_subset h
    change ‖p.1.val‖ ≤ r at hle
    have hunitOpen : IsOpen {z : EuclideanSpace ℝ (Fin 2) | ‖z‖ < 1} :=
      isOpen_lt continuous_norm continuous_const
    have hunit : {z : EuclideanSpace ℝ (Fin 2) | ‖z‖ ≤ 1} ∈ 𝓝 p.1.val :=
      Filter.mem_of_superset (hunitOpen.mem_nhds (hle.trans_lt hsmall))
        fun z (hz : ‖z‖ < 1) ↦ le_of_lt hz
    have hcut : {z : EuclideanSpace ℝ (Fin 2) | ‖z‖ ≤ r} ∈ 𝓝 p.1.val := by
      have hp : {z : EuclideanSpace ℝ (Fin 2) | ‖z‖ ≤ r} ∈
          𝓝[{z | ‖z‖ ≤ 1}] p.1.val :=
        preimage_coe_mem_nhds_subtype.mp (mem_interior_iff_mem_nhds.mp h)
      rwa [nhdsWithin_eq_nhds.mpr hunit] at hp
    have hball : p.1.val ∈ interior (closedBall 0 r) := by
      simpa only [mem_interior_iff_mem_nhds, closedBall, dist_zero_right] using hcut
    rwa [interior_closedBall _ hr.ne', mem_ball_zero_iff] at hball
  · intro h
    have hopen : IsOpen {z : ClosedCell 2 | ‖z.val‖ < r} :=
      isOpen_lt (continuous_norm.comp continuous_subtype_val) continuous_const
    exact mem_interior_iff_mem_nhds.mpr <| Filter.mem_of_superset (hopen.mem_nhds h)
      fun z (hz : ‖z.val‖ < r) ↦ le_of_lt hz

/-- Exterior of the specified open normal disks, including their removal on
the old belt face. Here `product i` parametrizes the full enlarged bidisk. -/
def cocoreCarveCarrier (product : σ → Handle.StandardHandle 2 2 → X)
    (carved : Finset σ) (radius : ℝ) : Set X :=
  {x | ∀ i ∈ carved, ∀ p : Handle.StandardHandle 2 2,
    ‖p.1.val‖ < radius → x ≠ product i p}

/-- Read the carve inside one labelled chart. On a selected chart the entire
normal rim survives, also at the boundary of the cocore. -/
theorem mem_cocoreCarveCarrier_on_product
    (product : σ → Handle.StandardHandle 2 2 → X)
    (hcharts : Function.Injective (fun s : σ × Handle.StandardHandle 2 2 ↦ product s.1 s.2))
    (carved : Finset σ) (radius : ℝ) (i : σ) (p : Handle.StandardHandle 2 2) :
    product i p ∈ cocoreCarveCarrier product carved radius ↔
      i ∉ carved ∨ radius ≤ ‖p.1.val‖ := by
  constructor
  · intro h
    by_cases hi : i ∈ carved
    · exact Or.inr (le_of_not_gt fun hlt ↦ h i hi p hlt rfl)
    · exact Or.inl hi
  · intro hs j hj q hlt heq
    have hp : (i, p) = (j, q) := hcharts heq
    cases hp
    exact hs.elim (fun hi ↦ hi hj) (fun hr ↦ (not_lt_of_ge hr) hlt)

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- In an attached manifold with boundary, the enlarged open chart still
includes the whole closed cocore. Its smaller closed product has the stated
ambient interior, also at points of the old boundary. -/
theorem interior_image_cocoreProduct
    (e : Handle.StandardHandle 2 2 → X) (he : Continuous e) (hinj : Function.Injective e)
    (hopen : IsOpenMap (fun p : {q : Handle.StandardHandle 2 2 // ‖q.1.val‖ < 1} ↦ e p.val))
    {r : ℝ} (hr : 0 < r) (hsmall : r < 1) :
    interior (e '' {p | ‖p.1.val‖ ≤ r}) = e '' {p | ‖p.1.val‖ < r} := by
  apply Subset.antisymm
  · rintro y hy
    obtain ⟨p, _, rfl⟩ := interior_subset hy
    have hpre : e ⁻¹' interior (e '' {q | ‖q.1.val‖ ≤ r}) ⊆ {q | ‖q.1.val‖ ≤ r} := by
      intro q hq
      change e q ∈ interior _ at hq
      obtain ⟨q', hq', hqq⟩ := interior_subset hq
      exact hinj hqq ▸ hq'
    have hp : p ∈ interior {q : Handle.StandardHandle 2 2 | ‖q.1.val‖ ≤ r} :=
      interior_maximal hpre (isOpen_interior.preimage he) (a := p) hy
    rw [interior_cocoreProduct hr hsmall] at hp
    exact ⟨p, hp, rfl⟩
  · have hsub : {p : Handle.StandardHandle 2 2 | ‖p.1.val‖ < r} ⊆ {p | ‖p.1.val‖ ≤ r} :=
      fun p (hp : ‖p.1.val‖ < r) ↦ le_of_lt hp
    apply interior_maximal (image_mono (f := e) hsub)
    have hs : IsOpen {q : Handle.StandardHandle 2 2 | ‖q.1.val‖ < r} :=
      isOpen_lt (continuous_norm.comp (continuous_subtype_val.comp continuous_fst)) continuous_const
    have H := hopen _ (hs.preimage continuous_subtype_val)
    convert H using 1
    ext y
    constructor
    · rintro ⟨p, hp, rfl⟩
      exact ⟨⟨p, lt_trans hp hsmall⟩, hp, rfl⟩
    · rintro ⟨p, hp, rfl⟩
      exact ⟨p.val, hp, rfl⟩

/-- One ambient map transports all the labelled product parameters at once
and restricts, in both directions, to the actual exterior carriers. -/
def cocoreCarveHomeomorph (φ : X ≃ₜ Y) (product : σ → Handle.StandardHandle 2 2 → X)
    (carved : Finset σ) (radius : ℝ) :
    cocoreCarveCarrier product carved radius ≃ₜ
      cocoreCarveCarrier (fun i ↦ φ ∘ product i) carved radius :=
  φ.subtype fun x ↦ by
    constructor
    · intro hx i hi p hp heq
      exact hx i hi p hp (φ.injective heq)
    · intro hy i hi p hp heq
      exact hy i hi p hp (congrArg φ heq)

/-- Read the restricted map and its inverse at all retained points. In
particular one can substitute a point on the original parametrized collar. -/
theorem cocoreCarveHomeomorph_values (φ : X ≃ₜ Y)
    (product : σ → Handle.StandardHandle 2 2 → X) (carved : Finset σ) (radius : ℝ) :
    let ψ := cocoreCarveHomeomorph φ product carved radius
    (∀ x, (ψ x).val = φ x.val) ∧ (∀ y, (ψ.symm y).val = φ.symm y.val) :=
  ⟨fun _ ↦ rfl, fun _ ↦ rfl⟩

end SmoothPoincare.MasterTwo
