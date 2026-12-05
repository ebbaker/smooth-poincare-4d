import SmoothPoincare.Master3.AttachingSpinFrames
import SmoothPoincare.Master3.RealTime.MetricSpinFrames

/-! # Rotation coefficients of smooth metric frames

Prepared for Edward B. Baker III with OpenAI Codex assistance, 4 December 2026
(America/New_York). F3-RTS-B02 successor E packet at `4181028aab6d`, Lean
`v4.35.0-rc3`, Mathlib `c55e6e786f49`, DifferentialGeometry `788efe978944`.
The issue specifies `gpt-6.2-sol` / ultra. This checks the projected rotation
on a common frame domain for the spin construction in Master 3 §7.2.
-/

set_option autoImplicit false

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Topology Manifold
open scoped ContDiff Manifold Quaternion

namespace SmoothPoincare.Master3.RealTime

open SpinFour

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "I₄" => 𝓡 4
local notation "stdFrame" => EuclideanSpace.basisFun (Fin 4) ℝ

variable {V : ConnectedClosedOrientedManifold.{0} 4}
variable (g : SmoothRiemannianMetric I₄ V.Carrier)

private theorem sum_standardColumns (v : E₄) : ∑ i, v i • stdFrame i = v := by
  simpa only [EuclideanSpace.basisFun_repr] using (EuclideanSpace.basisFun (Fin 4) ℝ).sum_repr v

/-- The `(i, j)` coefficient of the projected rotation is the metric pairing
of the reference frame's `i`th column with the new frame's `j`th column. -/
theorem metricRotation_coefficient {a b : orthonormalPositiveFrames g} (p : SpinPair)
    (h : Cap.changeFrame a.val (inCoordinates (rotationProjection p)) = b.val)
    (i j : Fin 4) :
    (inCoordinates (rotationProjection p)).val (stdFrame j) i =
      g.inner a.val.point (a.val.basis i) (b.val.basis j) := by
  classical
  let A := inCoordinates (rotationProjection p)
  let v := A.val (stdFrame j)
  have hb : (b.val.basis j : E₄) = frameReference a.val v :=
    (congrArg (fun f : PositiveFrame V => (f.basis j : E₄)) h).symm.trans
      (Cap.changeFrame_basis a.val A j)
  have href : frameReference a.val v = ∑ k, v k • a.val.basis k := by
    nth_rw 1 [← sum_standardColumns v]
    simp only [map_sum, map_smul, frameReference_basis]
    rfl
  change v i = g.inner a.val.point (a.val.basis i) (b.val.basis j)
  rw [hb, href, map_sum]
  simp only [map_smul, smul_eq_mul, a.property i]
  simp [mul_ite]

/-- Smooth tangent columns of the two ordinary sections give smooth quaternion
images under their projected rotation, for every fixed quaternion. -/
theorem contMDiff_spinAction_of_metricFrames {U : TopologicalSpace.Opens V.Carrier}
    (a b : U → orthonormalPositiveFrames g)
    (ha : ∀ x : U, (a x).val.point = x.val) (hb : ∀ x : U, (b x).val.point = x.val)
    (haSmooth : ∀ i : Fin 4, ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) ∞
      (fun x : U => (a x).val.columns i))
    (hbSmooth : ∀ i : Fin 4, ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) ∞
      (fun x : U => (b x).val.columns i))
    (p : U → SpinPair)
    (h : ∀ x : U,
      Cap.changeFrame (a x).val (inCoordinates (rotationProjection (p x))) = (b x).val)
    (q : ℍ[ℝ]) : ContMDiff I₄ 𝓘(ℝ, ℍ[ℝ]) ∞ (fun x : U => spinAction (p x) q) := by
  let A (x : U) := (inCoordinates (rotationProjection (p x))).val
  let Q := Quaternion.linearIsometryEquivTuple
  have hcolumn (c : U → orthonormalPositiveFrames g) (hc : ∀ x : U, (c x).val.point = x.val)
      (hcs : ∀ i : Fin 4, ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) ∞
        (fun x : U => (c x).val.columns i)) (i : Fin 4) :
      ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) ∞
        (fun x : U => (⟨x.val, (c x).val.basis i⟩ : TangentBundle I₄ V.Carrier)) :=
    (hcs i).congr fun x => congrArg
      (fun y : V.Carrier => (⟨y, (c x).val.basis i⟩ : TangentBundle I₄ V.Carrier)) (hc x).symm
  have hcoeff (i j : Fin 4) : ContMDiff I₄ 𝓘(ℝ, ℝ) ∞ (fun x : U => A x (stdFrame j) i) := by
    have htotal : ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, ℝ)) ∞
        (fun x : U => TotalSpace.mk' ℝ (E := fun _ : V.Carrier => ℝ) x.val
          (g.inner x.val ((a x).val.basis i) ((b x).val.basis j))) :=
      ContMDiff.clm_bundle_apply₂ (E₁ := TangentSpace I₄) (E₂ := TangentSpace I₄)
        (E₃ := fun _ : V.Carrier => ℝ) (b := Subtype.val)
        (g.contMDiff.comp contMDiff_subtype_val) (hcolumn a ha haSmooth i) (hcolumn b hb hbSmooth j)
    have hinner : ContMDiff I₄ 𝓘(ℝ, ℝ) ∞
        (fun x : U => g.inner x.val ((a x).val.basis i) ((b x).val.basis j)) :=
      fun x => (contMDiffAt_totalSpace.mp (htotal x)).2
    apply hinner.congr
    intro x
    exact (metricRotation_coefficient g (p x) (h x) i j).trans
      (congrArg (fun y : V.Carrier => g.inner y ((a x).val.basis i) ((b x).val.basis j)) (ha x))
  have hvec (j : Fin 4) : ContMDiff I₄ I₄ ∞ (fun x : U => A x (stdFrame j)) := by
    have hsum : ContMDiff I₄ I₄ ∞ (fun x : U => ∑ i, A x (stdFrame j) i • stdFrame i) :=
      ContMDiff.sum fun i _ => (hcoeff i j).smul contMDiff_const
    exact hsum.congr fun x => (sum_standardColumns (A x (stdFrame j))).symm
  have hsum : ContMDiff I₄ I₄ ∞ (fun x : U => ∑ j, Q q j • A x (stdFrame j)) := by
    apply ContMDiff.sum
    intro j _
    have hconstant : ContMDiff I₄ 𝓘(ℝ, ℝ) ∞ (fun _ : U => Q q j) := contMDiff_const
    exact hconstant.smul (hvec j)
  have himage : ContMDiff I₄ I₄ ∞ (fun x : U => A x (Q q)) := by
    apply hsum.congr
    intro x
    nth_rw 1 [← sum_standardColumns (Q q)]
    simp only [map_sum, map_smul]
  have hQ : ContMDiff I₄ 𝓘(ℝ, ℍ[ℝ]) ∞ Q.symm :=
    Q.symm.toContinuousLinearEquiv.toContinuousLinearMap.contMDiff
  apply (hQ.comp himage).congr
  intro x
  change spinAction (p x) q = Q.symm (Q (spinAction (p x) (Q.symm (Q q))))
  rw [Q.symm_apply_apply, Q.symm_apply_apply]

end SmoothPoincare.Master3.RealTime
