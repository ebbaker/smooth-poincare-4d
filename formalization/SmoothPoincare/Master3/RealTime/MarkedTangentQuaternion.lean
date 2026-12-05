import SmoothPoincare.Master3.RealTime.MarkedSpinConnection

/-! # Quaternion coordinates of actual marked tangent vectors

For Edward B. Baker III with OpenAI Codex, 5 December 2026 (America/New_York).
F3-MS-E01-FRAME revision 1 at `2e38be1099cb`, with the M3 marked Levi–Civita
frame and signed spin transition. The issue specifies gpt-6.2-sol / ultra.
The coordinate and overlap formulas use the given positive metric on the
smooth carrier and the quaternion order `1,i,j,k`.
-/

set_option autoImplicit false
noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped ContDiff Manifold Quaternion

namespace SmoothPoincare.Master3.RealTime.MarkedMetricSection

open SpinFour

local notation "I₄" => 𝓡 4
local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "stdFrame" => EuclideanSpace.basisFun (Fin 4) ℝ
private abbrev Q := Quaternion.linearIsometryEquivTuple

variable {V : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift V}
variable {g : SmoothRiemannianMetric I₄ V.Carrier} {U W : Opens V.Carrier}

private def carrierTangentQuaternion (a : MarkedMetricSection s g U) (x : V.Carrier) :
    TangentSpace I₄ x →L[ℝ] ℍ :=
  ∑ i, (g.inner x (a.tangentColumn i x)).smulRight (Q.symm (stdFrame i))

/-- Quaternion coordinates in the actual marked orthonormal frame. -/
def tangentQuaternion (a : MarkedMetricSection s g U) (x : U) :
    TangentSpace I₄ x.val →L[ℝ] ℍ :=
  a.carrierTangentQuaternion x.val

private theorem carrierTangentQuaternion_apply (a : MarkedMetricSection s g U)
    (x : V.Carrier) (X : TangentSpace I₄ x) :
    a.carrierTangentQuaternion x X =
      ∑ i, g.inner x (a.tangentColumn i x) X • Q.symm (stdFrame i) := by
  simp only [carrierTangentQuaternion, sum_apply, ContinuousLinearMap.smulRight_apply]

private theorem sum_standard_coord (c : Fin 4 → ℝ) (i : Fin 4) :
    (∑ j, c j • stdFrame j) i = c i := by
  simp [EuclideanSpace.basisFun_apply, Pi.single_apply, Finset.sum_apply, smul_eq_mul, mul_ite]

/-- The coordinates are the metric pairings with the marked columns. -/
theorem tangentQuaternion_coord (a : MarkedMetricSection s g U) (x : U)
    (X : TangentSpace I₄ x.val) (i : Fin 4) :
    Quaternion.linearIsometryEquivTuple (a.tangentQuaternion x X) i =
      g.inner x.val (a.tangentBasis x i) X := by
  change Q (a.carrierTangentQuaternion x.val X) i = _
  rw [carrierTangentQuaternion_apply]
  simp only [map_sum, map_smul, Q.apply_symm_apply, a.tangentColumn_apply]
  exact sum_standard_coord _ i

@[simp] theorem tangentQuaternion_basis (a : MarkedMetricSection s g U) (x : U) (j : Fin 4) :
    a.tangentQuaternion x (a.tangentBasis x j) =
      Quaternion.linearIsometryEquivTuple.symm (stdFrame j) := by
  apply Q.injective
  ext i
  rw [Q.apply_symm_apply, a.tangentQuaternion_coord, a.tangentBasis_orthonormal]
  simp [EuclideanSpace.basisFun_apply, PiLp.single_apply, eq_comm]

private theorem tangentBasis_repr (a : MarkedMetricSection s g U) (x : U)
    (X : TangentSpace I₄ x.val) (i : Fin 4) :
    (a.tangentBasis x).repr X i = g.inner x.val (a.tangentBasis x i) X := by
  classical
  nth_rw 2 [← (a.tangentBasis x).sum_repr X]
  simp only [map_sum, map_smul, smul_eq_mul, a.tangentBasis_orthonormal]
  simp [mul_ite]

/-- The real quaternion inner product is the given Riemannian metric in the
marked frame. -/
theorem tangentQuaternion_inner (a : MarkedMetricSection s g U) (x : U)
    (X Y : TangentSpace I₄ x.val) :
    inner ℝ (a.tangentQuaternion x X) (a.tangentQuaternion x Y) = g.inner x.val X Y := by
  rw [← Q.inner_map_map, PiLp.inner_apply]
  simp only [a.tangentQuaternion_coord, RCLike.inner_apply, starRingEnd_apply, star_trivial]
  nth_rw 2 [← (a.tangentBasis x).sum_repr Y]
  simp only [map_sum, map_smul, smul_eq_mul, a.tangentBasis_repr, g.symm x.val]

theorem tangentQuaternion_norm_sq (a : MarkedMetricSection s g U) (x : U)
    (X : TangentSpace I₄ x.val) :
    ‖a.tangentQuaternion x X‖ ^ 2 = g.inner x.val X X :=
  (real_inner_self_eq_norm_sq _).symm.trans (a.tangentQuaternion_inner x X X)

/-- The actual signed marking changes tangent quaternion coordinates from
the `b` frame to the `a` frame by the projected tangent rotation. -/
theorem tangentQuaternion_transition (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) (x : ↥(U ⊓ W)) (X : TangentSpace I₄ x.val) :
    a.tangentQuaternion (Set.inclusion inf_le_left x) X =
      spinAction (a.transition b x) (b.tangentQuaternion (Set.inclusion inf_le_right x) X) := by
  let xa : U := Set.inclusion inf_le_left x
  let xb : W := Set.inclusion inf_le_right x
  let R := spinIsometry (a.transition b x)
  have h :
      (a.tangentQuaternion xa).toLinearMap =
        R.toLinearMap.comp (b.tangentQuaternion xb).toLinearMap := by
    apply (b.tangentBasis xb).ext
    intro j
    change a.tangentQuaternion xa (b.tangentBasis xb j) =
      R (b.tangentQuaternion xb (b.tangentBasis xb j))
    rw [b.tangentQuaternion_basis, spinIsometry_apply]
    apply Q.injective
    rw [← a.rotationMatrix_spinAction, Q.apply_symm_apply]
    ext i
    rw [a.tangentQuaternion_coord, ← a.rotationMatrix_apply b x i j]
    rw [Matrix.toEuclideanLin_eq_toLin_orthonormal]
    change a.rotationMatrix b x i j =
      ((a.rotationMatrix b x).toLin (stdFrame).toBasis (stdFrame).toBasis ((stdFrame).toBasis j)) i
    rw [Matrix.toLin_self]
    exact (sum_standard_coord _ i).symm
  change a.tangentQuaternion xa X = spinAction (a.transition b x) (b.tangentQuaternion xb X)
  rw [← spinIsometry_apply]
  exact LinearMap.congr_fun h X

/-- Quaternion coordinates of a tangent field smooth at a marked point.
The field may be taken from any other chart smooth at that point. -/
theorem contMDiffAt_tangentQuaternion (a : MarkedMetricSection s g U) (x : U)
    {X : ∀ y : V.Carrier, TangentSpace I₄ y}
    (hX : ContMDiffAt I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) ∞
      (fun y => (⟨y, X y⟩ : TangentBundle I₄ V.Carrier)) x.val) :
    ContMDiffAt I₄ 𝓘(ℝ, ℍ) ∞ (fun y : U => a.tangentQuaternion y (X y.val)) x := by
  have h : ContMDiffAt I₄ 𝓘(ℝ, ℍ) ∞
      (fun y : V.Carrier => a.carrierTangentQuaternion y (X y)) x.val := by
    simp only [carrierTangentQuaternion_apply]
    apply ContMDiffAt.sum
    intro i _
    have hcol := (a.contMDiffOn_tangentColumn i).contMDiffAt (U.isOpen.mem_nhds x.property)
    exact (DifferentialGeometry.Geometry.Curvature.CovariantDerivative.metric_inner_contMDiffAt
      g hcol hX le_rfl).smul contMDiffAt_const
  exact h.comp x contMDiff_subtype_val.contMDiffAt

/-- Smooth tangent fields have smooth quaternion coordinates throughout the
marked chart. -/
theorem contMDiff_tangentQuaternion_apply (a : MarkedMetricSection s g U)
    {X : ∀ y : V.Carrier, TangentSpace I₄ y}
    (hX : ContMDiffOn I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) ∞
      (fun y => (⟨y, X y⟩ : TangentBundle I₄ V.Carrier)) U) :
    ContMDiff I₄ 𝓘(ℝ, ℍ) ∞ (fun y : U => a.tangentQuaternion y (X y.val)) :=
  fun x => a.contMDiffAt_tangentQuaternion x (hX.contMDiffAt (U.isOpen.mem_nhds x.property))

/-- The coordinate maps form a smooth quaternion-valued one-form on the
marked chart. -/
theorem contMDiff_tangentQuaternion (a : MarkedMetricSection s g U) :
    ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄ →L[ℝ] ℍ)) ∞
      (fun x : U => (⟨x.val, a.tangentQuaternion x⟩ :
        TotalSpace (E₄ →L[ℝ] ℍ) (fun y : V.Carrier => TangentSpace I₄ y →L[ℝ] ℍ))) := by
  have hform : ContMDiffOn I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄ →L[ℝ] ℍ)) ∞
      (fun x : V.Carrier => (⟨x, a.carrierTangentQuaternion x⟩ :
        TotalSpace (E₄ →L[ℝ] ℍ) (fun y : V.Carrier => TangentSpace I₄ y →L[ℝ] ℍ))) U := by
    apply (contMDiffOn_clm_bundle_map_iff (W := Bundle.Trivial V.Carrier ℍ)).mp
    intro p hp
    have hpU : p.proj ∈ U := hp
    have hproj := (contMDiff_proj (IB := I₄) (F := E₄) (n := ∞)
      (TangentSpace I₄ : V.Carrier → Type)).contMDiffAt (x := p)
    apply ContMDiffAt.contMDiffWithinAt
    apply contMDiffAt_totalSpace.mpr
    refine ⟨hproj, ?_⟩
    change ContMDiffAt _ 𝓘(ℝ, ℍ) ∞
      (fun q : TangentBundle I₄ V.Carrier => a.carrierTangentQuaternion q.proj q.snd) p
    simp only [carrierTangentQuaternion_apply]
    apply ContMDiffAt.sum
    intro i _
    have hcol := ((a.contMDiffOn_tangentColumn i).contMDiffAt (U.isOpen.mem_nhds hpU)).comp p hproj
    have hmetric := g.contMDiff.contMDiffAt.comp p hproj
    have hpair := hmetric.clm_bundle_apply₂ (F₁ := E₄) (F₂ := E₄) (F₃ := ℝ)
      (E₃ := Bundle.Trivial V.Carrier ℝ) (b := Bundle.TotalSpace.proj) hcol contMDiffAt_id
    exact ((contMDiffAt_totalSpace.mp hpair).2).smul contMDiffAt_const
  intro x
  exact (hform.contMDiffAt (U.isOpen.mem_nhds x.property)).comp x contMDiff_subtype_val.contMDiffAt

end SmoothPoincare.Master3.RealTime.MarkedMetricSection
