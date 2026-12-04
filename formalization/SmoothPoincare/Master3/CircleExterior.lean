import SmoothPoincare.Master3.MarkedCases
import SmoothPoincare.Master3.CapFrame
import DifferentialGeometry.Topology.Manifold.SphereCylinderAnnulus

/-!
# A marked circle exterior in a chosen oriented smooth product tube

For Edward B. Baker III, 4 December 2026 (America/New_York), with OpenAI Codex.
F3-E02, checkout `0903a26a`, manuscript §3, and the F3-M2 cap coordinates.
Use radius one in an open tube parametrized by the entire normal vector space.
The chart records its actual derivative in the period-one angle coordinate.
-/

noncomputable section
open Set Manifold DifferentialGeometry.Topology
open scoped Manifold ContDiff ContinuousMap
namespace SmoothPoincare.Master3
namespace CircleExterior

abbrev Normal := EuclideanSpace ℝ (Fin 3)
abbrev Model := Circle × Normal
abbrev model := (𝓡 1).prod 𝓘(ℝ, Normal)

/-- Cover the circle by its period-one angle and keep the three normal coordinates. -/
def angle (q : ℝ × Normal) : Model := (Circle.exp (2 * Real.pi * q.1), q.2)

/-- A normalized smooth tubular chart around a representative of the specified weight.
The ordered derivative basis consists of the period-one tangent followed by the
three Cartesian normals. The chart includes a margin beyond the cut at radius one. -/
structure Chart (A : SpinCase) where
  param : C(Model, A.host.Carrier)
  openEmbedding : Topology.IsOpenEmbedding param
  localDiffeomorph : IsLocalDiffeomorph model (𝓡 4) ∞ param
  marked : A.marksCircle (param.comp ((ContinuousMap.id Circle).prodMk (.const _ 0)))
  frame : C(Model, PositiveFrame A.host)
  frame_point : ∀ q, (frame q).point = param q
  frame_derivative : ∀ (q v : ℝ × Normal),
    tangentMap 𝓘(ℝ, ℝ × Normal) (𝓡 4) (param ∘ angle) ⟨q, v⟩ =
      ⟨(frame (angle q)).point, v.1 • (frame (angle q)).basis 0 +
        ∑ i : Fin 3, v.2 i • (frame (angle q)).basis i.succ⟩

namespace Chart
variable {A : SpinCase} (T : Chart A)

theorem smooth : ContMDiff model (𝓡 4) ∞ T.param := T.localDiffeomorph.contMDiff

/-- The marked underlying core of the chart. -/
def coreCircle : C(Circle, A.host.Carrier) :=
  T.param.comp ((ContinuousMap.id Circle).prodMk (.const _ 0))

@[simp] theorem coreCircle_apply (z : Circle) : T.coreCircle z = T.param (z, 0) := rfl

/-- The host with the *open* unit normal tube removed. -/
def exterior : Set A.host.Carrier := (T.param '' {q : Model | ‖q.2‖ < 1})ᶜ

theorem exterior_closed : IsClosed T.exterior :=
  (T.openEmbedding.isOpenMap _ (isOpen_lt continuous_snd.norm continuous_const)).isClosed_compl

instance : CompactSpace T.exterior := isCompact_iff_compactSpace.mp T.exterior_closed.isCompact

@[simp] theorem param_mem_exterior (q : Model) : T.param q ∈ T.exterior ↔ 1 ≤ ‖q.2‖ := by
  simp [exterior, T.openEmbedding.injective.mem_set_image]

/-- The collar is written in the same coordinates as the specified tube. -/
def collar : C(Cap.Boundary × unitInterval, T.exterior) where
  toFun p := ⟨T.param (p.1.1, DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion (p.1.2, p.2)),
    (T.param_mem_exterior _).mpr (by
      change 1 ≤ ‖DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion _‖
      rw [DifferentialGeometry.Topology.Manifold.norm_sphereCylinderInclusion]
      linarith [p.2.2.1])⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply T.param.continuous.comp
    change Continuous (fun p : Cap.Boundary × unitInterval => (p.1.1, (1 + (p.2 : ℝ)) • (p.1.2 : Normal)))
    fun_prop

@[simp] theorem collar_apply (p : Cap.Boundary) (t : unitInterval) :
    (T.collar (p,t) : A.host.Carrier) = T.param (p.1, (1 + (t : ℝ)) • (p.2 : Normal)) := rfl

private theorem collar_injective : Function.Injective T.collar := by
  rintro ⟨⟨z,y⟩,s⟩ ⟨⟨z',y'⟩,t⟩ h
  have H := T.openEmbedding.injective (congrArg Subtype.val h)
  obtain ⟨rfl, hv⟩ := Prod.mk.inj H
  have h' := congrArg (DifferentialGeometry.Topology.Manifold.sphereCylinderProjection Cap.north) hv
  simp only [DifferentialGeometry.Topology.Manifold.sphereCylinderProjection_inclusion] at h'
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj h'
  rfl

theorem collar_closedEmbedding : Topology.IsClosedEmbedding T.collar :=
  T.collar.continuous.isClosedEmbedding T.collar_injective

local instance : Fact (Module.finrank ℝ Normal = 2 + 1) := ⟨by simp⟩

/-- In the original host the collar parametrization is smooth up to both
ends of the interval. Its radial inverse in tube coordinates is smooth on
the closed normal annulus. -/
theorem collar_smooth :
    ContMDiff (((𝓡 1).prod (𝓡 2)).prod (𝓡∂ 1)) (𝓡 4) ∞
      (fun p : Cap.Boundary × unitInterval => (T.collar p : A.host.Carrier)) := by
  apply T.smooth.comp
  exact (contMDiff_fst.comp contMDiff_fst).prodMk
    (DifferentialGeometry.Topology.Manifold.contMDiff_sphereCylinderInclusion.comp
      ((contMDiff_snd.comp contMDiff_fst).prodMk contMDiff_snd))

/-- Radius zero of the collar is radius one in the original tube. -/
def rim : C(Cap.Boundary, T.exterior) := T.collar.comp ((ContinuousMap.id _).prodMk (.const _ 0))

@[simp] theorem rim_apply (p : Cap.Boundary) : (T.rim p : A.host.Carrier) = T.param (p.1,p.2) := by
  change T.param (p.1, (1 + (0 : ℝ)) • (p.2 : Normal)) = _
  simp

theorem rim_injective : Function.Injective T.rim := fun x y h =>
  congrArg Prod.fst (T.collar_injective (show T.collar (x,0) = T.collar (y,0) from h))

/-- The half-open collar fills a relative open neighborhood of the attaching rim. -/
theorem collar_neighborhood :
    T.collar '' {q | (q.2 : ℝ) < 1} =
      Subtype.val ⁻¹' (T.param '' {q : Model | ‖q.2‖ < 2}) := by
  ext x
  constructor
  · rintro ⟨⟨⟨z,y⟩,t⟩, ht, rfl⟩
    refine ⟨_, ?_, rfl⟩
    change ‖DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion (y,t)‖ < 2
    rw [DifferentialGeometry.Topology.Manifold.norm_sphereCylinderInclusion]
    change (t : ℝ) < 1 at ht
    linarith
  · rintro ⟨⟨z,v⟩, hv, hx⟩
    have h1 := (T.param_mem_exterior (z,v)).mp (hx ▸ x.property)
    change 1 ≤ ‖v‖ at h1
    change ‖v‖ < 2 at hv
    let b := DifferentialGeometry.Topology.Manifold.sphereCylinderProjection Cap.north v
    have hb : DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion b = v :=
      DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion_projection _ ⟨h1, hv.le⟩
    have ht := DifferentialGeometry.Topology.Manifold.norm_sphereCylinderInclusion b
    rw [hb] at ht
    exact ⟨((z,b.1),b.2), by change (b.2 : ℝ) < 1; linarith, Subtype.ext (by
      change T.param (z,DifferentialGeometry.Topology.Manifold.sphereCylinderInclusion b) = _
      rwa [hb])⟩

theorem isOpen_collar_neighborhood : IsOpen (T.collar '' {q | (q.2 : ℝ) < 1}) := by
  rw [T.collar_neighborhood]
  exact (T.openEmbedding.isOpenMap _ (isOpen_lt continuous_snd.norm continuous_const)).preimage continuous_subtype_val

end Chart
end CircleExterior
end SmoothPoincare.Master3
