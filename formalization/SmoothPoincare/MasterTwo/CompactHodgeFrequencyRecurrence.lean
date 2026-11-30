import SmoothPoincare.MasterTwo.CompactHodgePhysicalAmplitude
import SmoothPoincare.MasterTwo.CompactHodgeNestedEstimate

/-! # Frequency recurrence for the original localized compact Hodge rows -/

noncomputable section

open DifferentialGeometry MeasureTheory Metric FourierTransform
open scoped ContDiff Manifold Real RealInnerProductSpace BigOperators

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless]
  [T2Space M] [SigmaCompactSpace M]
  {p z : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩

local notation "cᵢ" => (EuclideanSpace.proj (𝕜 := ℝ) (ι := Fin 4))
local notation "eᵢ" => (EuclideanSpace.basisFun (Fin 4) ℝ)

/-- The localized physical wedge measurement obeys an exact Fourier recurrence.
The next amplitudes are the spatial derivatives of the product of the starting
amplitude with the actual physical inverse coefficient at the fixed direction. -/
theorem CompactPoleL1WeakNegative.fourierRecurrence
    {d : RiemannianHodgeContract I g ν p s} {F : M → PoleTwoForm}
    (h : CompactPoleL1WeakNegative d F) (C : SmoothPoleChart I M z)
    {R : ℝ} (hR : closedBall (0 : PoleModel) R ⊆ C.chart.target)
    (a : PoleModel → ℝ) (_ha : ContDiff ℝ ∞ a) (hsa : tsupport a ⊆ ball 0 R)
    (θ : PoleModel) (hθ : ‖θ‖ = 1) (r : ℝ) (i j : Fin 4) :
    let b (m : Fin 4) (y : PoleModel) := a y * compactHodgePhysicalAmplitude d C i j m (y, θ)
    let c (m n : Fin 4) (y : PoleModel) := fderiv ℝ (b m) y (eᵢ n)
    let U (a : PoleModel → ℝ) (k l : Fin 4) :=
      compactHodgeDirectionDensity g C (fun q => (d.scale q).formWedge) F a (cᵢ k) (cᵢ l)
    (∀ m, ContDiff ℝ ∞ (b m) ∧ tsupport (b m) ⊆ ball 0 R) →
    (∀ m n, ContDiff ℝ ∞ (c m n) ∧ tsupport (c m n) ⊆ ball 0 R) →
    (2 * Real.pi * Complex.I) * (r : ℂ) * 𝓕 (U a i j) (r • θ) =
      ∑ m : Fin 4, ∑ n : Fin 4, 𝓕 (U (c m n) n m) (r • θ) := by
  intro b c U hb hc
  let A := fun q => (d.scale q).formWedge
  let v := r • θ
  let w (m : Fin 4) := compactHodgeDirectionDensity g C A F (b m) (innerSL ℝ v) (cᵢ m)
  have ht := (h.chartTests C hR).1
  have hi (m : Fin 4) : Integrable (w m) :=
    ht.directionDensity_integrable (hb m).1 (hb m).2 _ _
  have hneg := (ae_restrict_iff' measurableSet_ball).mp (compactHodge_chart_ae C hR h.weakNegative.1)
  have hv : innerSL ℝ v = r • innerSL ℝ θ := by simp [v]
  have he : (fun x => (r : ℂ) * U a i j x) =ᵐ[volume] (fun x => ∑ m, w m x) := by
    filter_upwards [hneg] with x hx
    by_cases hxb : x ∈ ball (0 : PoleModel) R
    · have hrec := compactHodgePhysicalAmplitude_flux d C (hR (ball_subset_closedBall hxb))
        hθ i j (hx hxb)
      simp only [U, w, compactHodgeDirectionDensity, hv, compactHodgeFlux_smul_left,
        ← Complex.ofReal_mul, ← Complex.ofReal_sum]
      apply congrArg Complex.ofReal
      change r * (a x * compactHodgeFlux g C A F x (cᵢ i) (cᵢ j)) =
        ∑ m : Fin 4, b m x * (r * compactHodgeFlux g C A F x (innerSL ℝ θ) (cᵢ m))
      rw [hrec, Finset.mul_sum, Finset.mul_sum]
      exact Finset.sum_congr rfl (fun m _ => by dsimp only [b]; ring)
    · have hz : a x = 0 := image_eq_zero_of_notMem_tsupport (fun hx => hxb (hsa hx))
      simp [U, w, b, compactHodgeDirectionDensity, hz]
  have hf : (r : ℂ) * 𝓕 (U a i j) v = ∑ m, 𝓕 (w m) v := by
    have hsum := compactHodge_fourier_sum_ae hi he v
    have hs := congrFun (VectorFourier.fourierIntegral_const_smul Real.fourierChar
      volume (innerₗ PoleModel) (U a i j) (r : ℂ)) v
    exact hs.symm.trans hsum
  have hcut (m : Fin 4) :
      𝓕 (compactHodgeCutoffFlux g C A F (b m) (cᵢ m)) v =
        ∑ n : Fin 4, 𝓕 (U (c m n) n m) v := by
    apply compactHodge_fourier_sum_ae
      (fun n => ht.directionDensity_integrable (hc m n).1 (hc m n).2 _ _)
    filter_upwards with y
    have hy := compactHodgeFlux_sum_columns (g := g) (C := C) A F (fun _ => 1)
      y (fderiv ℝ (b m) y) (cᵢ m)
    simp only [compactHodgeLocalizedColumn, one_mul, Complex.ofReal_re] at hy
    have hz := congrArg Complex.ofReal hy
    simpa only [compactHodgeCutoffFlux, U, c, compactHodgeDirectionDensity,
      Complex.ofReal_sum, Complex.ofReal_mul] using hz
  change (2 * Real.pi * Complex.I) * (r : ℂ) * 𝓕 (U a i j) v =
    ∑ m : Fin 4, ∑ n : Fin 4, 𝓕 (U (c m n) n m) v
  rw [mul_assoc, hf, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro m _
  exact (ht.fourierDirection (hb m).1 (hb m).2 (cᵢ m) v).trans (hcut m)

end SmoothPoincare.MasterTwo
