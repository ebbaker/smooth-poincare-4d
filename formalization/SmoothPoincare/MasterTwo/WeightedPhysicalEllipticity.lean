import SmoothPoincare.MasterTwo.WeightedPunctureCompletionChiral
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-! # Pointwise ellipticity of the physical marked gauge operator

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Actual serving model and effort unavailable. Input checkout `bcacf7a`.
The same signed negative fibre is used at every point of the puncture. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Operator
  DifferentialGeometry.Geometry.Connection Module exteriorPower
open scoped Manifold ContDiff

namespace SmoothPoincare.MasterTwo

/-- Wedge by the covector in the symbol slot, with the existing determinant normalization. -/
def physicalPrincipalWedge (ξ : PoleCovector) : PoleCovector →ₗ[ℝ] PoleTwoForm :=
  (covariantExteriorBridge PoleModel 2).toLinearMap.comp
    ((ιMulti ℝ 2 : (PoleCovector [⋀^Fin 2]→ₗ[ℝ] CovariantPoleTensor)).toMultilinearMap.toLinearMap
      ![ξ, 0] 1)

private theorem physicalPrincipalWedge_bridge (ξ a : PoleCovector) :
    physicalPrincipalWedge ξ a = covariantExteriorBridge PoleModel 2
      (ιMulti ℝ 2 ![ξ, a]) := by
  change covariantExteriorBridge PoleModel 2
      (ιMulti ℝ 2 (Function.update ![ξ, 0] 1 a)) = _
  congr 2

theorem physicalPrincipalWedge_apply (ξ a : PoleCovector) (v : Fin 2 → PoleModel) :
    physicalPrincipalWedge ξ a v = ξ (v 0) * a (v 1) - ξ (v 1) * a (v 0) := by
  rw [physicalPrincipalWedge_bridge, covariantExteriorBridge_apply_ιMulti, Matrix.det_fin_two]
  simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
  ring

private theorem simpleWedge_square_zero (w : Fin 2 → PoleCovector) :
    wedge ℝ PoleCovector 2 2 (ιMulti ℝ 2 w) (ιMulti ℝ 2 w) = 0 := by
  have h : wedge ℝ PoleCovector 2 2 (ιMulti ℝ 2 w) (ιMulti ℝ 2 w) =
      ιMulti ℝ (2 + 2) (Fin.append w w) := by
    apply Subtype.ext
    simp only [DirectSum.gMulLHom_apply_apply, SetLike.coe_gMul, ιMulti_apply_coe,
      ExteriorAlgebra.ιMulti_apply, List.ofFn_add, List.prod_append, Fin.append_left', Fin.append_right]
  rw [h]
  exact (ιMulti ℝ 4).map_eq_zero_of_eq (Fin.append w w) (i := 0) (j := 2) (by
    rw [show (0 : Fin 4) = Fin.castAdd 2 (0 : Fin 2) from rfl,
      show (2 : Fin 4) = Fin.natAdd 2 (0 : Fin 2) from rfl,
      Fin.append_left, Fin.append_right]) (by decide)

private theorem physicalPrincipalWedge_pairing_zero (t : PoleFibreScale) (ξ a : PoleCovector) :
    t.formWedge (physicalPrincipalWedge ξ a) (physicalPrincipalWedge ξ a) = 0 := by
  rw [physicalPrincipalWedge_bridge, t.formWedge_apply]
  simp only [LinearEquiv.symm_apply_apply, wedgePairing, LinearMap.compr₂_apply,
    simpleWedge_square_zero, map_zero]

private theorem physicalPrincipalWedge_metric (t : PoleFibreScale) (ξ a : PoleCovector) :
    t.formMetric (physicalPrincipalWedge ξ a) (physicalPrincipalWedge ξ a) =
      t.dualMetric ξ ξ * t.dualMetric a a - t.dualMetric ξ a * t.dualMetric a ξ := by
  rw [physicalPrincipalWedge_bridge, t.formMetric_apply]
  simp only [LinearEquiv.symm_apply_apply]
  rw [LinearMap.BilinForm.exteriorPower, LinearMap.comp_apply, exteriorPower.map_apply_ιMulti,
    exteriorPower.pairingDual_ιMulti_ιMulti, Matrix.det_fin_two]
  simp only [Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Function.comp_apply]
  ring

private theorem normalizedNegativePart_mem (t : PoleFibreScale) (b : PoleTwoForm) :
    t.normalizedNegativePart b ∈ t.negativeForms := by
  rw [t.mem_negativeForms, PoleFibreScale.normalizedNegativePart, map_smul, map_sub,
    t.formStar_formStar, ← neg_sub, smul_neg]

private def normalizedNegativeLinear (t : PoleFibreScale) : PoleTwoForm →ₗ[ℝ] t.negativeForms :=
  (((Real.sqrt 2 / 2) : ℝ) • (LinearMap.id - t.formStar.toContinuousLinearMap.toLinearMap)).codRestrict
    t.negativeForms (normalizedNegativePart_mem t)

/-- The scalar codifferential row and the signed, normalized chiral row of the
real principal symbol. The target is the actual negative eigenspace. -/
def PoleFibreScale.physicalGaugePrincipalSymbol (t : PoleFibreScale) (ξ : PoleCovector) :
    PoleCovector →ₗ[ℝ] ℝ × t.negativeForms :=
  (-t.dualMetric ξ).prod ((normalizedNegativeLinear t).comp (physicalPrincipalWedge ξ))

theorem PoleFibreScale.physicalGaugePrincipalSymbol_rows (t : PoleFibreScale) (ξ a : PoleCovector) :
    (t.physicalGaugePrincipalSymbol ξ a).1 = -t.dualMetric ξ a ∧
    ((t.physicalGaugePrincipalSymbol ξ a).2 : PoleTwoForm) =
      t.normalizedNegativePart (physicalPrincipalWedge ξ a) := ⟨rfl, rfl⟩

/-- For any nonzero real cotangent vector the physical symbol has zero kernel. -/
theorem PoleFibreScale.physicalGaugePrincipalSymbol_injective (t : PoleFibreScale)
    {ξ : PoleCovector} (hξ : ξ ≠ 0) : Function.Injective (t.physicalGaugePrincipalSymbol ξ) := by
  apply (injective_iff_map_eq_zero _).mpr
  intro a h
  have hrows := t.physicalGaugePrincipalSymbol_rows ξ a
  rw [h] at hrows
  have horth : t.dualMetric ξ a = 0 := by
    have he : -t.dualMetric ξ a = 0 := hrows.1.symm
    exact neg_eq_zero.mp he
  let b := physicalPrincipalWedge ξ a
  have hb : t.normalizedNegativePart b = 0 := hrows.2.symm
  have hhalf : (Real.sqrt 2 / 2 : ℝ) ≠ 0 := by positivity
  have hd : t.formStar b = b := by
    rw [PoleFibreScale.normalizedNegativePart, smul_eq_zero, or_iff_right hhalf, sub_eq_zero] at hb
    exact hb.symm
  have hnorm : t.formMetric b b = 0 := by
    have hp := DFunLike.congr_fun (t.formMetric_formStar b) b
    rw [hd, physicalPrincipalWedge_pairing_zero t ξ a] at hp
    exact hp
  change t.formMetric (physicalPrincipalWedge ξ a) (physicalPrincipalWedge ξ a) = 0 at hnorm
  rw [physicalPrincipalWedge_metric, horth, zero_mul, sub_zero] at hnorm
  by_contra hne
  exact (mul_pos (t.positive ξ hξ) (t.positive a hne)).ne' hnorm

set_option backward.isDefEq.respectTransparency false in
/-- The real symbol is an isomorphism onto scalar and negative two-form fibres. -/
theorem PoleFibreScale.physicalGaugePrincipalSymbol_bijective (t : PoleFibreScale)
    {ξ : PoleCovector} (hξ : ξ ≠ 0) : Function.Bijective (t.physicalGaugePrincipalSymbol ξ) := by
  let : Module.Free ℝ t.negativeForms := Module.Free.of_divisionRing ℝ t.negativeForms
  have hdim : finrank ℝ PoleCovector = finrank ℝ (ℝ × t.negativeForms) := by
    rw [Module.finrank_prod, Module.finrank_self, t.finrank_negativeForms]
    simp [PoleCovector, PoleModel]
  have hi := t.physicalGaugePrincipalSymbol_injective hξ
  refine ⟨hi, ?_⟩
  exact (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (K := ℝ) (V := PoleCovector) (V₂ := ℝ × t.negativeForms) hdim
    (f := t.physicalGaugePrincipalSymbol ξ)).mp hi

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (finrank ℝ PoleCovector)}
  {p : M} {s : PoleFibreScale} {C : SmoothPoleChart I M p}

/-- The principal symbol uses the conformal representative of the original metric
on the original puncture, including its compact core. -/
def markedGaugePrincipalSymbol (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (x : poleOpen p) (ξ : PoleCovector) :
    PoleCovector →ₗ[ℝ] ℝ × ((d.scale x.val).conformal (e.logFactor x)).negativeForms :=
  ((d.scale x.val).conformal (e.logFactor x)).physicalGaugePrincipalSymbol ξ

theorem markedGaugePrincipalSymbol_rows (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (x : poleOpen p) (ξ a : PoleCovector) :
    let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
    (markedGaugePrincipalSymbol d e x ξ a).1 = -ξ (metricSharp h x a) ∧
    ((markedGaugePrincipalSymbol d e x ξ a).2 : PoleTwoForm) =
      (d.scale x.val).normalizedNegativePart (physicalPrincipalWedge ξ a) := by
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  have hr := ((d.scale x.val).conformal (e.logFactor x)).physicalGaugePrincipalSymbol_rows ξ a
  refine ⟨?_, ?_⟩
  · change (markedGaugePrincipalSymbol d e x ξ a).1 = -ξ (metricSharp h x a)
    rw [markedGaugePrincipalSymbol, hr.1, poleGaugeConformalScale_cometric I d e]
    exact congrArg Neg.neg (inner_metricSharp h x ξ (metricSharp h x a))
  · rw [markedGaugePrincipalSymbol, hr.2, PoleFibreScale.normalizedNegativePart,
      PoleFibreScale.conformal_formStar]
    rfl

/-- A rank-one derivative of the raised covector contributes precisely the
negative trace of that derivative to the scalar row. -/
theorem markedGaugePrincipalSymbol_trace (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (x : poleOpen p) (ξ a : PoleCovector) :
    let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
    (markedGaugePrincipalSymbol d e x ξ a).1 =
      -LinearMap.trace ℝ (TangentSpace I x)
        ((show TangentSpace I x →ₗ[ℝ] ℝ from ξ).smulRight (metricSharp h x a)) := by
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  have ht := LinearMap.trace_smulRight (R := ℝ) (M := TangentSpace I x)
    (show TangentSpace I x →ₗ[ℝ] ℝ from ξ) (metricSharp h x a)
  exact (markedGaugePrincipalSymbol_rows d e x ξ a).1.trans (congrArg Neg.neg ht.symm)

theorem markedGaugePrincipalSymbol_bijective (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (x : poleOpen p) {ξ : PoleCovector} (hξ : ξ ≠ 0) :
    Function.Bijective (markedGaugePrincipalSymbol d e x ξ) :=
  ((d.scale x.val).conformal (e.logFactor x)).physicalGaugePrincipalSymbol_bijective hξ


/-- Multiplication by the positive marked radius preserves the ellipticity of rD. -/
theorem markedScaledGaugePrincipalSymbol_bijective (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (x : poleOpen p) {ξ : PoleCovector} (hξ : ξ ≠ 0) :
    Function.Bijective (e.radius x • markedGaugePrincipalSymbol d e x ξ) := by
  let V := ℝ × ((d.scale x.val).conformal (e.logFactor x)).negativeForms
  let E : V ≃ V := Equiv.smulRight (e.positive x).ne'
  exact E.bijective.comp (markedGaugePrincipalSymbol_bijective d e x hξ)

/-- Evaluation of the original smooth one-form as a model covector. -/
def polePotentialCovectorAt (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) : PoleCovector :=
  ((ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ)
    (E := TangentSpace I x) (F := ℝ) (0 : Fin 1)).symm (a x)).toLinearMap

/-- Multiply an actual smooth one-form by a smooth scalar on the puncture. -/
def polePotentialMul (f : poleOpen p → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f)
    (a : DifferentialForm I (poleOpen p) 1) : DifferentialForm I (poleOpen p) 1 :=
  ⟨fun x => f x • a x, hf.smul_section a.contMDiff_toFun⟩

set_option backward.isDefEq.respectTransparency false in
private theorem polePotentialSharp_mul (h : SmoothRiemannianMetric I (poleOpen p))
    (f : poleOpen p → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f)
    (a : DifferentialForm I (poleOpen p) 1) :
    polePotentialSharp I h (polePotentialMul f hf a) = f • polePotentialSharp I h a := by
  funext x
  let L := (ContinuousAlternatingMap.ofSubsingletonLIE (𝕜 := ℝ)
    (E := TangentSpace I x) (F := ℝ) (0 : Fin 1)).symm
  change (metricFlatMap h x).symm (L (f x • a x)).toLinearMap =
    f x • (metricFlatMap h x).symm (L (a x)).toLinearMap
  rw [map_smul, ContinuousLinearMap.toLinearMap_smul, map_smul]

variable [I.Boundaryless]

set_option backward.isDefEq.respectTransparency false in
set_option maxHeartbeats 800000 in
/-- The Leibniz rule identifies the defined symbol with the actual physical
differential expression on smooth potentials. The covector in the symbol is df. -/
theorem markedGaugePrincipalSymbol_leibniz (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (f : poleOpen p → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f)
    (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    let ξ : PoleCovector := (mfderiv I 𝓘(ℝ) f x).toLinearMap
    let σ := markedGaugePrincipalSymbol d e x ξ (polePotentialCovectorAt a x)
    poleGaugeOperator I d e.logFactor e.smooth_logFactor (polePotentialMul f hf a) x =
      f x • poleGaugeOperator I d e.logFactor e.smooth_logFactor a x +
        (σ.1, (σ.2 : PoleTwoForm)) := by
  let ξ : PoleCovector := (mfderiv I 𝓘(ℝ) f x).toLinearMap
  let α := polePotentialCovectorAt a x
  let σ := markedGaugePrincipalSymbol d e x ξ α
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let cov := leviCivitaConnectionOfMetric (I := I) h
  let A := polePotentialSharp I h a
  let fa := polePotentialMul f hf a
  have hA : MDiffAt (T% A) x :=
    ((contMDiff_polePotentialSharp I h a) x).mdifferentiableAt (by simp)
  have hF := (hf x).mdifferentiableAt (by simp)
  have hraise : polePotentialSharp I h fa = f • A := polePotentialSharp_mul h f hf a
  have htrace : divergence (I := I) cov (f • A) x =
      f x * divergence (I := I) cov A x + ξ (A x) := by
    have hdiv := divergence_smul (I := I) cov inferInstance hF hA
    rw [mvfderiv_real_eq_mfderiv] at hdiv
    exact hdiv
  have hjet (v : TangentSpace I x) :
      cov (polePotentialSharp I h fa) x v = f x • cov A x v + ξ v • A x := by
    have hp := cov.isCovariantDerivativeOnUniv.leibniz hA hF
    have hpv := DFunLike.congr_fun hp v
    change cov (f • A) x v = f x • cov A x v + mvfderiv I f x v • A x at hpv
    rw [mvfderiv_real_eq_mfderiv] at hpv
    rw [hraise]
    exact hpv
  have hinner (v : TangentSpace I x) : h.inner x (A x) v = α v :=
    inner_metricSharp h x α v
  let dfa : PoleTwoForm := DifferentialForm.exteriorDerivative fa x
  let da : PoleTwoForm := DifferentialForm.exteriorDerivative a x
  have hExt : dfa = f x • da + physicalPrincipalWedge ξ α := by
    apply ContinuousAlternatingMap.ext
    intro v
    have hv : v = ![v 0, v 1] := by
      funext i
      fin_cases i <;> rfl
    rw [hv]
    simp only [ContinuousAlternatingMap.add_apply, ContinuousAlternatingMap.smul_apply]
    rw [show dfa ![v 0, v 1] = _ from poleExteriorDerivative_eq_covariantAlternation I h fa x _ _,
      show da ![v 0, v 1] = _ from poleExteriorDerivative_eq_covariantAlternation I h a x _ _]
    change h.inner x (cov (polePotentialSharp I h fa) x (v 0)) (v 1) -
        h.inner x (cov (polePotentialSharp I h fa) x (v 1)) (v 0) =
      f x • (h.inner x (cov A x (v 0)) (v 1) - h.inner x (cov A x (v 1)) (v 0)) +
        physicalPrincipalWedge ξ α ![v 0, v 1]
    rw [hjet, hjet, physicalPrincipalWedge_apply]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, map_add, map_smul,
      _root_.add_apply, _root_.smul_apply, hinner, smul_eq_mul]
    ring
  have hrows := markedGaugePrincipalSymbol_rows d e x ξ α
  apply Prod.ext
  · change -divergence (I := I) cov (polePotentialSharp I h fa) x =
      f x * -divergence (I := I) cov A x + σ.1
    rw [hraise, htrace, hrows.1]
    change -(f x * divergence (I := I) cov A x + ξ (A x)) =
      f x * -divergence (I := I) cov A x + -ξ (A x)
    ring
  · change (d.scale x.val).normalizedNegativePart dfa =
      f x • (d.scale x.val).normalizedNegativePart da +
        (σ.2 : PoleTwoForm)
    rw [hExt, hrows.2]
    let t := d.scale x.val
    change (↑(normalizedNegativeLinear t
      (f x • da + physicalPrincipalWedge ξ α)) : PoleTwoForm) =
      f x • t.normalizedNegativePart da +
        t.normalizedNegativePart (physicalPrincipalWedge ξ α)
    rw [map_add, map_smul]
    rfl

end SmoothPoincare.MasterTwo
