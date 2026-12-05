import DifferentialGeometry.Bundle.ContinuousLinearMapSection.Basic
import SmoothPoincare.Master3.RealTime.AssociatedChartDerivative

/-! # Regularity of the associated derivative in marked charts

Prepared for Edward B. Baker III with OpenAI Codex assistance, 4–5 December
2026 (America/New_York). F3-RTS-E-REG revision 1 at `efd244b627af`, using the M2
associated charts. The issue specifies `gpt-6.2-sol` / ultra. Lean
`v4.35.0-rc3`, Mathlib `c55e6e786f49`, and DifferentialGeometry `788efe978944`.

Smooth quaternion one-forms and the differentiated formula in every marked
chart give the pinned smooth real covariant derivative on the associated bundle.
-/

set_option autoImplicit false

noncomputable section

open Bundle DifferentialGeometry DifferentialGeometry.Topology TopologicalSpace
open scoped ContDiff Manifold Quaternion

namespace SmoothPoincare.Master3.RealTime

open SpinFour

local notation "F₂" => EuclideanSpace ℂ (Fin 2)
local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "I₄" => 𝓡 4

variable {V : ConnectedClosedOrientedManifold.{0} 4} {s : SpinLift V}
variable {g : SmoothRiemannianMetric I₄ V.Carrier}
variable {ρ : ContRepresentation ℝ SpinPair F₂}

local notation "S" => metricSpinAssociatedFiber s g ρ
local notation "T₄" => (TangentSpace I₄ : V.Carrier → Type)

private theorem contMDiffAt_quaternion_derivative_apply
    {f : V.Carrier → ℍ} {x : V.Carrier} (hf : ContMDiffAt I₄ 𝓘(ℝ, ℍ) ∞ f x)
    (Y : Cₛ^∞⟮I₄; E₄, T₄⟯) :
    ContMDiffAt I₄ 𝓘(ℝ, ℍ) ∞ (fun y => mvfderiv I₄ f y (Y y)) x := by
  let θ (y : V.Carrier) : T₄ y →L[ℝ] Bundle.Trivial V.Carrier ℍ y := mvfderiv I₄ f y
  have hθ : ContMDiffAt I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄ →L[ℝ] ℍ)) ∞
      (fun y => TotalSpace.mk' (E₄ →L[ℝ] ℍ) (E := fun z =>
        T₄ z →L[ℝ] Bundle.Trivial V.Carrier ℍ z) y (θ y)) x := by
    rw [contMDiffAt_hom_bundle]
    refine ⟨contMDiffAt_id, ?_⟩
    have h := hf.mfderiv_const (m := ∞) (by rw [ENat.coe_top_add_one])
    convert h using 1
    funext y
    apply ContinuousLinearMap.ext
    intro v
    simp only [inTangentCoordinates, ContinuousLinearMap.inCoordinates,
      Bundle.Trivial.fiberBundle_trivializationAt', Bundle.Trivial.continuousLinearMapAt_trivialization,
      TangentBundle.continuousLinearMapAt_model_space, θ, mvfderiv, ContinuousLinearMap.coe_comp,
      Function.comp_apply, ContinuousLinearMap.coe_id', id_eq]
    rfl
  exact (contMDiffAt_section (F := ℍ) (E := Bundle.Trivial V.Carrier ℍ) x).mp
    (hθ.clm_bundle_apply Y.contMDiff.contMDiffAt)

set_option maxHeartbeats 600000 in
/-- The all-chart quaternion formula with smooth one-form coefficients makes the real
associated covariant derivative smooth. -/
theorem associatedDerivative_contMDiff
    (hρ : ContMDiff spinPairModel 𝓘(ℝ, F₂ →L[ℝ] F₂) ∞ (fun p => ρ p))
    (A : ∀ {U : Opens V.Carrier}, MarkedMetricSection s g U → (x : U) → T₄ x.val →L[ℝ] ℍ) :
    letI := metricSpinAssociatedTopology s g ρ hρ
    letI := metricSpinAssociatedFiberBundle s g ρ hρ
    letI := metricSpinAssociatedVectorBundle s g ρ hρ
    ∀ (cov : CovariantDerivative I₄ F₂ S),
      (∀ {U : Opens V.Carrier} (a : MarkedMetricSection s g U),
        ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄ →L[ℝ] ℍ)) ∞
          (fun x : U => TotalSpace.mk' (E₄ →L[ℝ] ℍ)
            (E := fun y : V.Carrier => T₄ y →L[ℝ] ℍ) x.val (A a x))) →
      (∀ {U : Opens V.Carrier} (a : MarkedMetricSection s g U) (σ : ∀ y, S y)
        (x : U) (X : T₄ x.val),
        MDifferentiableAt I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, F₂))
          (fun y => (⟨y, σ y⟩ : TotalSpace F₂ S)) x.val →
        a.spinorEvaluation x.val (cov σ x.val X) =
          mvfderiv I₄ (a.spinorValue σ) x.val X + A a x X * a.spinorValue σ x.val) →
      CovariantDerivative.ContMDiffCovariantDerivative cov ∞ := by
  let := metricSpinAssociatedTopology s g ρ hρ
  let := metricSpinAssociatedFiberBundle s g ρ hρ
  let := metricSpinAssociatedVectorBundle s g ρ hρ
  let := metricSpinAssociatedSmooth s g ρ hρ
  intro cov hA hcov
  refine ⟨⟨?_⟩⟩
  intro σ hσ
  rw [ENat.coe_top_add_one] at hσ
  have hσ' : ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, F₂)) ∞
      (fun y => (⟨y, σ y⟩ : TotalSpace F₂ S)) := contMDiffOn_univ.mp hσ
  apply ContMDiff.contMDiffOn
  apply contMDiff_continuousLinearMap_section_of_apply (φ := cov σ)
  intro Y x₀
  obtain ⟨U, hx₀, ⟨a⟩⟩ := exists_markedMetricSection s g x₀
  let := a.mem_trivializationAtlas
  let e : Trivialization F₂ (π F₂ S) := ρ.toRepresentation.associatedTrivialization
    ((hρ.continuous.comp continuous_fst).clm_apply continuous_snd) a.trivialization
  have : MemTrivializationAtlas (E := S) e := ⟨a.trivialization, a.mem_trivializationAtlas, rfl⟩
  have he : x₀ ∈ e.baseSet := hx₀
  have hψ : ContMDiffAt I₄ 𝓘(ℝ, ℍ) ∞ (a.spinorValue σ) x₀ :=
    complexHalfSpinCoordinates.symm.toContinuousLinearEquiv.toContinuousLinearMap.contMDiff.contMDiffAt.comp
      x₀ ((e.contMDiffAt_section_iff he).mp (hσ' x₀))
  have hAeval : ContMDiff I₄ 𝓘(ℝ, ℍ) ∞ (fun x : U => A a x (Y x.val)) := by
    have hY : ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄)) ∞
        (fun x : U => (⟨x.val, Y x.val⟩ : TangentBundle I₄ V.Carrier)) :=
      Y.contMDiff.comp contMDiff_subtype_val
    have hA' : ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, E₄ →L[ℝ] ℍ)) ∞
        (fun x : U => TotalSpace.mk' (E₄ →L[ℝ] ℍ)
          (E := fun y : V.Carrier => T₄ y →L[ℝ] Bundle.Trivial V.Carrier ℍ y) x.val (A a x)) := hA a
    have hpair : ContMDiff I₄ (ModelWithCorners.prod I₄ 𝓘(ℝ, ℍ)) ∞
        (fun x : U => TotalSpace.mk' ℍ (E := Bundle.Trivial V.Carrier ℍ) x.val (A a x (Y x.val))) :=
      hA'.clm_bundle_apply hY
    intro x
    exact (contMDiffAt_totalSpace.mp (hpair x)).2
  let q₀ : U := ⟨x₀, hx₀⟩
  have hval : ContMDiffAt I₄ I₄ ∞ (Subtype.val : U → V.Carrier) q₀ :=
    contMDiff_subtype_val.contMDiffAt
  have hm := ((ContinuousLinearMap.mul ℝ ℍ).contMDiff.contMDiffAt.comp q₀ (hAeval q₀)).clm_apply
    (hψ.comp q₀ hval)
  have hformula := ((contMDiffAt_quaternion_derivative_apply hψ Y).comp q₀ hval).add hm
  apply (e.contMDiffAt_section_iff (s := fun y => cov σ y (Y y)) he).mpr
  apply (contMDiffAt_subtype_iff (x := q₀)).mp
  refine (complexHalfSpinCoordinates.toContinuousLinearEquiv.toContinuousLinearMap.contMDiff.contMDiffAt.comp
    q₀ hformula).congr_of_eventuallyEq ?_
  filter_upwards with x
  have h := hcov a σ x (Y x.val) ((hσ' x.val).mdifferentiableAt (by simp))
  symm
  change complexHalfSpinCoordinates
    (mvfderiv I₄ (a.spinorValue σ) x.val (Y x.val) + A a x (Y x.val) * a.spinorValue σ x.val) =
      cov σ x.val (Y x.val) (a.trivialization.principalSection x.val)
  rw [← h]
  exact complexHalfSpinCoordinates.apply_symm_apply _

end SmoothPoincare.Master3.RealTime
