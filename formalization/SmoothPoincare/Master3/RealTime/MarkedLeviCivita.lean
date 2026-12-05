import SmoothPoincare.Master3.RealTime.MetricSpinAtlas
import DifferentialGeometry.Bundle.Hom.Regularity
import DifferentialGeometry.Geometry.Connection.LeviCivita.Smooth.CovariantDerivative
import DifferentialGeometry.Geometry.Curvature.Riemann.Basic.Field

/-! # Levi–Civita coefficients in the marked metric frames

For Edward B. Baker III with OpenAI Codex, 4 December 2026 (America/New_York).
F3-RTS-E-LC and F3-RTS-E-FORM revision 1 at `efd244b627af`, on the M2 marked metric spin atlas.
The issue selects gpt-6.2-sol / ultra. The comparison is pointwise on the fixed
carrier for every smooth positive metric and every tangent direction.
-/

set_option autoImplicit false
noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Topology Module TopologicalSpace
open DifferentialGeometry.Geometry.Connection
open scoped ContDiff Manifold Matrix Topology

namespace SmoothPoincare.Master3.RealTime.MarkedMetricSection

open SpinFour

local notation "I₄" => 𝓡 4
local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "Mat₄" => Matrix (Fin 4) (Fin 4) ℝ
local notation "MatrixEntries" => (Fin 4 → Fin 4 → ℝ)
local notation "stdFrame" => EuclideanSpace.basisFun (Fin 4) ℝ

variable {V : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift V}
variable {g : SmoothRiemannianMetric I₄ V.Carrier} {U W : Opens V.Carrier}

/-- The basis obtained by projecting the actual marked lift over `x`. -/
def tangentBasis (a : MarkedMetricSection s g U) (x : U) :
    Basis (Fin 4) ℝ (TangentSpace I₄ x.val) :=
  (s.projection (a.lift x).val).basis

/-- The projected column on its chart, extended by zero for the carrier's
covariant derivative. At points of the open chart only its local germ enters. -/
def tangentColumn (a : MarkedMetricSection s g U) (i : Fin 4) (x : V.Carrier) :
    TangentSpace I₄ x := by
  classical
  exact if hx : x ∈ U then a.tangentBasis ⟨x, hx⟩ i else 0

theorem tangentColumn_apply (a : MarkedMetricSection s g U) (i : Fin 4) (x : U) :
    a.tangentColumn i x.val = a.tangentBasis x i := by
  classical
  exact dite_eq_left x.property

theorem contMDiffOn_tangentColumn (a : MarkedMetricSection s g U) (i : Fin 4) :
    ContMDiffOn I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) ∞
      (fun x => (⟨x, a.tangentColumn i x⟩ : TangentBundle I₄ V.Carrier)) U := by
  have h : ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) ∞
      (fun x : U => (⟨x.val, a.tangentColumn i x.val⟩ : TangentBundle I₄ V.Carrier)) := by
    apply (a.columns i).congr
    intro x
    change (⟨x.val, a.tangentColumn i x.val⟩ : TangentBundle I₄ V.Carrier) = _
    rw [a.tangentColumn_apply i x]
    exact congrArg (fun y : V.Carrier => (⟨y, a.tangentBasis x i⟩ : TangentBundle I₄ V.Carrier))
      (a.base_lift x).symm
  intro x hx
  exact ((contMDiffAt_subtype_iff (x := (⟨x, hx⟩ : U))).mp (h ⟨x, hx⟩)).contMDiffWithinAt

theorem tangentBasis_orthonormal (a : MarkedMetricSection s g U) (x : U) (i j : Fin 4) :
    g.inner x.val (a.tangentBasis x i) (a.tangentBasis x j) = if i = j then 1 else 0 := by
  have h : (metricSpinFrameProjection s g (a.lift x)).val.point = x.val := a.base_lift x
  exact (congrArg (fun y : V.Carrier => g.inner y (a.tangentBasis x i) (a.tangentBasis x j))
    h).symm.trans ((metricSpinFrameProjection s g (a.lift x)).property i j)

private theorem sum_tangentBasis (a : MarkedMetricSection s g U) (x : U)
    (v : TangentSpace I₄ x.val) :
    ∑ i, g.inner x.val (a.tangentBasis x i) v • a.tangentBasis x i = v := by
  classical
  have h (i : Fin 4) : g.inner x.val (a.tangentBasis x i) v = (a.tangentBasis x).repr v i := by
    nth_rw 1 [← (a.tangentBasis x).sum_repr v]
    simp only [map_sum, map_smul, smul_eq_mul, a.tangentBasis_orthonormal]
    simp [mul_ite]
  simp only [h, Basis.sum_repr]

/-- The Levi–Civita coefficients in the column convention
`Ωᵢⱼ(X) = g(eᵢ, ∇ₓ eⱼ)`. -/
def leviCivitaMatrix (a : MarkedMetricSection s g U) (x : U)
    (X : TangentSpace I₄ x.val) : Matrix (Fin 4) (Fin 4) ℝ :=
  fun i j => g.inner x.val (a.tangentBasis x i)
    (leviCivitaConnectionOfMetric g (a.tangentColumn j) x.val X)

private def carrierLeviCivitaMatrixForm (a : MarkedMetricSection s g U) (x : V.Carrier) :
    TangentSpace I₄ x →L[ℝ] MatrixEntries :=
  LinearMap.toContinuousLinearMap
    { toFun := fun X i j => g.inner x (a.tangentColumn i x)
        (leviCivitaConnectionOfMetric g (a.tangentColumn j) x X)
      map_add' := fun X Y => by ext i j; simp
      map_smul' := fun c X => by ext i j; simp }

/-- The ordinary connection matrix as a continuous linear one-form in the
tangent direction, with the elementwise matrix norm. -/
def leviCivitaMatrixForm (a : MarkedMetricSection s g U) (x : U) :
    TangentSpace I₄ x.val →L[ℝ] Mat₄ :=
  a.carrierLeviCivitaMatrixForm x.val

@[simp] theorem leviCivitaMatrixForm_apply (a : MarkedMetricSection s g U) (x : U)
    (X : TangentSpace I₄ x.val) : a.leviCivitaMatrixForm x X = a.leviCivitaMatrix x X := by
  ext i j
  change g.inner x.val (a.tangentColumn i x.val) _ = g.inner x.val (a.tangentBasis x i) _
  rw [a.tangentColumn_apply i x]

private theorem contMDiffOn_carrierLeviCivitaMatrixForm (a : MarkedMetricSection s g U) :
    ContMDiffOn I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄ →L[ℝ] MatrixEntries)) ∞
      (fun x => (⟨x, a.carrierLeviCivitaMatrixForm x⟩ :
        TotalSpace (E₄ →L[ℝ] MatrixEntries)
          (fun y : V.Carrier => TangentSpace I₄ y →L[ℝ] MatrixEntries))) U := by
  apply (contMDiffOn_clm_bundle_map_iff (W := Bundle.Trivial V.Carrier MatrixEntries)).mp
  intro p hp
  have hpU : p.proj ∈ U := hp
  have hproj := (contMDiff_proj (IB := I₄) (F := E₄) (n := ∞)
    (TangentSpace I₄ : V.Carrier → Type)).contMDiffAt (x := p)
  have hcol (i : Fin 4) :=
    ((a.contMDiffOn_tangentColumn i).contMDiffAt (U.isOpen.mem_nhds hpU)).comp p hproj
  have hder (j : Fin 4) :
      ContMDiffAt (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) ∞
        (fun q : TangentBundle I₄ V.Carrier => (⟨q.proj,
          leviCivitaConnectionOfMetric g (a.tangentColumn j) q.proj q.snd⟩ :
          TangentBundle I₄ V.Carrier)) p := by
    have hLC := leviCivitaConnectionOfMetric_contMDiffCovariantDerivativeLocally g U.isOpen
    have hh := hLC.contMDiff (σ := a.tangentColumn j)
      ((a.contMDiffOn_tangentColumn j).of_le (by simp))
    exact ((hh.contMDiffAt (U.isOpen.mem_nhds hpU)).comp p hproj).clm_bundle_apply contMDiffAt_id
  have hentry (i j : Fin 4) :
      ContMDiffAt (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) 𝓘(ℝ, ℝ) ∞
        (fun q : TangentBundle I₄ V.Carrier => a.carrierLeviCivitaMatrixForm q.proj q.snd i j) p := by
    have hg := g.contMDiff.contMDiffAt.comp p hproj
    have h := hg.clm_bundle_apply₂ (F₁ := E₄) (F₂ := E₄) (F₃ := ℝ)
      (E₃ := Bundle.Trivial V.Carrier ℝ) (b := Bundle.TotalSpace.proj) (hcol i) (hder j)
    exact (contMDiffAt_totalSpace.mp h).2
  apply ContMDiffAt.contMDiffWithinAt
  apply contMDiffAt_totalSpace.mpr
  refine ⟨hproj, ?_⟩
  change ContMDiffAt _ 𝓘(ℝ, MatrixEntries) ∞
    (fun q : TangentBundle I₄ V.Carrier => a.carrierLeviCivitaMatrixForm q.proj q.snd) p
  exact contMDiffAt_pi_space.mpr fun i => contMDiffAt_pi_space.mpr (hentry i)

/-- The marked matrix one-form is smooth as a section of the bundle of
continuous linear maps from the carrier's tangent fibers to matrices, using
the matrix entry coordinates with the elementwise norm. -/
theorem contMDiff_leviCivitaMatrixForm (a : MarkedMetricSection s g U) :
    ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄ →L[ℝ] MatrixEntries)) ∞
      (fun x : U => (⟨x.val, a.leviCivitaMatrixForm x⟩ :
        TotalSpace (E₄ →L[ℝ] MatrixEntries)
          (fun y : V.Carrier => TangentSpace I₄ y →L[ℝ] MatrixEntries))) := by
  intro x
  exact (a.contMDiffOn_carrierLeviCivitaMatrixForm.contMDiffAt
    (U.isOpen.mem_nhds x.property)).comp x contMDiff_subtype_val.contMDiffAt

/-- The matrix of the actual marked transition in the basis `1,i,j,k`. -/
def rotationMatrix (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : ↥(U ⊓ W)) : Matrix (Fin 4) (Fin 4) ℝ :=
  fun i j => (inCoordinates (rotationProjection (a.transition b x))).val (stdFrame j) i

/-- The entrywise manifold derivative of the actual rotation on the open overlap. -/
def rotationMatrixDerivative (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : ↥(U ⊓ W)) (X : TangentSpace I₄ x) : Matrix (Fin 4) (Fin 4) ℝ :=
  fun i j => mfderiv I₄ 𝓘(ℝ, ℝ) (fun y => a.rotationMatrix b y i j) x X

theorem rotationMatrix_apply (a : MarkedMetricSection s g U) (b : MarkedMetricSection s g W)
    (x : ↥(U ⊓ W)) (i j : Fin 4) :
    a.rotationMatrix b x i j =
      g.inner x.val (a.tangentBasis (Set.inclusion inf_le_left x) i)
        (b.tangentBasis (Set.inclusion inf_le_right x) j) := by
  have h := metricRotation_coefficient g
    (a := metricSpinFrameProjection s g (a.lift (Set.inclusion inf_le_left x)))
    (b := metricSpinFrameProjection s g (b.lift (Set.inclusion inf_le_right x)))
    (a.transition b x) (a.transition_projection b x) i j
  exact h.trans (congrArg (fun y : V.Carrier => g.inner y
    (a.tangentBasis (Set.inclusion inf_le_left x) i)
    (b.tangentBasis (Set.inclusion inf_le_right x) j))
    (a.base_lift (Set.inclusion inf_le_left x)))

private theorem covariantProductRule (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) {x : V.Carrier} (hx : x ∈ U) (hy : x ∈ W)
    (X : TangentSpace I₄ x) (i j : Fin 4) :
    mfderiv I₄ 𝓘(ℝ, ℝ) (fun y => g.inner y (a.tangentColumn i y) (b.tangentColumn j y))
        x X =
      g.inner x (leviCivitaConnectionOfMetric g (a.tangentColumn i) x X) (b.tangentColumn j x) +
      g.inner x (a.tangentColumn i x) (leviCivitaConnectionOfMetric g (b.tangentColumn j) x X) :=
  (leviCivitaConnectionOfMetric_isMetricCompatible g).apply
    (((a.contMDiffOn_tangentColumn i).contMDiffAt (U.isOpen.mem_nhds hx)).mdifferentiableAt (by simp))
    (((b.contMDiffOn_tangentColumn j).contMDiffAt (W.isOpen.mem_nhds hy)).mdifferentiableAt (by simp)) X

/-- Metric compatibility makes the matrix of connection coefficients skew. -/
theorem leviCivitaMatrix_skew (a : MarkedMetricSection s g U) (x : U)
    (X : TangentSpace I₄ x.val) : (a.leviCivitaMatrix x X)ᵀ = -(a.leviCivitaMatrix x X) := by
  ext i j
  have h := covariantProductRule a a x.property x.property X i j
  have hc : (fun y => g.inner y (a.tangentColumn i y) (a.tangentColumn j y)) =ᶠ[𝓝 x.val]
      fun _ => if i = j then 1 else 0 := by
    filter_upwards [U.isOpen.mem_nhds x.property] with y hy
    rw [a.tangentColumn_apply i ⟨y, hy⟩, a.tangentColumn_apply j ⟨y, hy⟩]
    exact a.tangentBasis_orthonormal ⟨y, hy⟩ i j
  rw [hc.mfderiv_eq] at h
  simp only [mfderiv_const, ContinuousLinearMap.comp_zero, zero_apply,
    a.tangentColumn_apply i x, a.tangentColumn_apply j x] at h
  change a.leviCivitaMatrix x X j i = -a.leviCivitaMatrix x X i j
  apply eq_neg_of_add_eq_zero_left
  unfold leviCivitaMatrix
  rw [g.symm x.val (a.tangentBasis x j)]
  exact h.symm

theorem rotationMatrixDerivative_apply (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) (x : ↥(U ⊓ W)) (X : TangentSpace I₄ x) (i j : Fin 4) :
    a.rotationMatrixDerivative b x X i j =
      g.inner x.val (leviCivitaConnectionOfMetric g (a.tangentColumn i) x.val X)
        (b.tangentBasis (Set.inclusion inf_le_right x) j) +
      g.inner x.val (a.tangentBasis (Set.inclusion inf_le_left x) i)
        (leviCivitaConnectionOfMetric g (b.tangentColumn j) x.val X) := by
  let f := fun y => g.inner y (a.tangentColumn i y) (b.tangentColumn j y)
  have hEq : (fun y => a.rotationMatrix b y i j) = f ∘ (Subtype.val : ↥(U ⊓ W) → V.Carrier) := by
    funext y
    change a.rotationMatrix b y i j = g.inner y.val (a.tangentColumn i y.val) (b.tangentColumn j y.val)
    rw [a.tangentColumn_apply i (Set.inclusion inf_le_left y),
      b.tangentColumn_apply j (Set.inclusion inf_le_right y)]
    exact a.rotationMatrix_apply b y i j
  have ha := (a.contMDiffOn_tangentColumn i).contMDiffAt (U.isOpen.mem_nhds x.property.1)
  have hb := (b.contMDiffOn_tangentColumn j).contMDiffAt (W.isOpen.mem_nhds x.property.2)
  have hf : MDifferentiableAt I₄ 𝓘(ℝ, ℝ) f x.val :=
    (DifferentialGeometry.Geometry.Curvature.CovariantDerivative.metric_inner_contMDiffAt
      g ha hb le_rfl).mdifferentiableAt (by simp)
  have hval : MDifferentiableAt I₄ I₄ (Subtype.val : ↥(U ⊓ W) → V.Carrier) x :=
    (contMDiff_subtype_val (I := I₄) (U := U ⊓ W) (n := ∞)).contMDiffAt.mdifferentiableAt (by simp)
  have hd := mfderiv_comp_apply (I := I₄) (I' := I₄) (I'' := 𝓘(ℝ, ℝ)) x hf hval X
  rw [mfderiv_subtype_val_apply] at hd
  have h := covariantProductRule a b x.property.1 x.property.2 X i j
  rw [a.tangentColumn_apply i (Set.inclusion inf_le_left x),
    b.tangentColumn_apply j (Set.inclusion inf_le_right x)] at h
  change mfderiv I₄ 𝓘(ℝ, ℝ) (fun y => a.rotationMatrix b y i j) x X = _
  rw [hEq]
  exact hd.trans h

/-- The ordinary differentiated change of frame on the marked overlap.
Here `b = a R` and the derivative uses the actual overlap function. -/
theorem rotationMatrix_mul_leviCivitaMatrix (a : MarkedMetricSection s g U)
    (b : MarkedMetricSection s g W) (x : ↥(U ⊓ W)) (X : TangentSpace I₄ x) :
    a.rotationMatrix b x * b.leviCivitaMatrix (Set.inclusion inf_le_right x) X =
      a.leviCivitaMatrix (Set.inclusion inf_le_left x) X * a.rotationMatrix b x +
        a.rotationMatrixDerivative b x X := by
  ext i j
  let xa : U := Set.inclusion inf_le_left x
  let xb : W := Set.inclusion inf_le_right x
  let da := leviCivitaConnectionOfMetric g (a.tangentColumn i) x.val X
  let db := leviCivitaConnectionOfMetric g (b.tangentColumn j) x.val X
  have hskew (k : Fin 4) : a.leviCivitaMatrix xa X i k = -a.leviCivitaMatrix xa X k i :=
    congrFun (congrFun (a.leviCivitaMatrix_skew xa X) k) i
  have hleft :
      (a.rotationMatrix b x * b.leviCivitaMatrix xb X) i j =
        g.inner x.val (a.tangentBasis xa i) db := by
    nth_rw 1 [← b.sum_tangentBasis xb db]
    rw [Matrix.mul_apply, map_sum]
    apply Finset.sum_congr rfl
    intro k _
    rw [a.rotationMatrix_apply b x, map_smul, smul_eq_mul, mul_comm]
    rfl
  have hright :
      (a.leviCivitaMatrix xa X * a.rotationMatrix b x) i j =
        -g.inner x.val da (b.tangentBasis xb j) := by
    rw [g.symm x.val da, ← a.sum_tangentBasis xa da, map_sum, ← Finset.sum_neg_distrib,
      Matrix.mul_apply]
    apply Finset.sum_congr rfl
    intro k _
    rw [a.rotationMatrix_apply b x, hskew, map_smul, smul_eq_mul, neg_mul]
    change -(g.inner x.val (a.tangentBasis xa k) da *
      g.inner x.val (a.tangentBasis xa k) (b.tangentBasis xb j)) =
      -(g.inner x.val (a.tangentBasis xa k) da *
        g.inner x.val (b.tangentBasis xb j) (a.tangentBasis xa k))
    rw [g.symm x.val (a.tangentBasis xa k) (b.tangentBasis xb j)]
  rw [Matrix.add_apply, hleft, hright, a.rotationMatrixDerivative_apply b x X i j]
  change g.inner x.val (a.tangentBasis xa i) db =
    -g.inner x.val da (b.tangentBasis xb j) +
      (g.inner x.val da (b.tangentBasis xb j) + g.inner x.val (a.tangentBasis xa i) db)
  ring

end SmoothPoincare.Master3.RealTime.MarkedMetricSection
