import SmoothPoincare.MasterTwo.WeightedPunctureCompletion
import DifferentialGeometry.Geometry.Connection.ExteriorDerivative
import DifferentialGeometry.Geometry.Connection.LeviCivita.Defs
import DifferentialGeometry.Analysis.InnerProductSpace.ExteriorPower.Musical

/-! # Exterior differentiation of physical puncture one-forms

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input checkout `75adc0e`. Actual serving model and effort are unavailable.
The Levi-Civita derivative of the raised form computes its exterior derivative
by antisymmetrization at each point. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Geometry.Operator DifferentialGeometry.Geometry.Riemannian.NormalCoordinates
open scoped Manifold ContDiff Topology Bundle

namespace SmoothPoincare.MasterTwo

private theorem formWedge_symm (t : PoleFibreScale) (a b : PoleTwoForm) :
    t.formWedge a b = t.formWedge b a := by
  let B := exteriorPower.wedgePairing t.volume (show 2 + 2 = Module.finrank ℝ PoleCovector by
    simp [PoleCovector, PoleModel])
  have h : B.flip = B := by
    apply exteriorPower.linearMap_ext
    apply AlternatingMap.ext
    intro u
    apply exteriorPower.linearMap_ext
    apply AlternatingMap.ext
    intro v
    change B (exteriorPower.ιMulti ℝ 2 v) (exteriorPower.ιMulti ℝ 2 u) =
      B (exteriorPower.ιMulti ℝ 2 u) (exteriorPower.ιMulti ℝ 2 v)
    suffices hw : exteriorPower.wedge ℝ PoleCovector 2 2
        (exteriorPower.ιMulti ℝ 2 v) (exteriorPower.ιMulti ℝ 2 u) =
        exteriorPower.wedge ℝ PoleCovector 2 2
          (exteriorPower.ιMulti ℝ 2 u) (exteriorPower.ιMulti ℝ 2 v) by
      simp only [B, exteriorPower.wedgePairing, LinearMap.compr₂_apply, hw]
    apply Subtype.ext
    simp only [exteriorPower.wedge, DirectSum.gMulLHom_apply_apply, SetLike.coe_gMul]
    have hs : (-1 : ℤˣ) ^ (2 * 2) = 1 := by decide
    simpa only [exteriorPower.ιMulti_apply_coe, hs, one_smul] using ExteriorAlgebra.ιMulti_mul_ιMulti_anticomm ℝ v u
  rw [PoleFibreScale.formWedge_apply, PoleFibreScale.formWedge_apply]
  exact DFunLike.congr_fun (DFunLike.congr_fun h
    ((covariantExteriorBridge PoleModel 2).symm b)) ((covariantExteriorBridge PoleModel 2).symm a)

/-- The physical Hodge star in degree two is symmetric for its fibre metric. -/
theorem PoleFibreScale.formStar_symmetric (t : PoleFibreScale) (a b : PoleTwoForm) :
    t.formMetric (t.formStar a) b = t.formMetric a (t.formStar b) := by
  rw [t.formMetric_formStar, t.formMetric_symm a (t.formStar b), t.formMetric_formStar]
  exact formWedge_symm t a b

/-- The normalized negative part has squared operator norm at most two in the
same physical two-form metric. -/
theorem PoleFibreScale.normalizedNegativePart_sq_le (t : PoleFibreScale) (a : PoleTwoForm) :
    t.formMetric (t.normalizedNegativePart a) (t.normalizedNegativePart a) ≤ 2 * t.formMetric a a := by
  let b := t.formStar a
  have hb : t.formMetric b b = t.formMetric a a := by
    change t.formMetric (t.formStar a) (t.formStar a) = _
    rw [t.formStar_symmetric, t.formStar_formStar]
  have hp := t.formMetric_nonneg (a + b)
  have hdiag : t.formMetric (a - b) (a - b) ≤ 4 * t.formMetric a a := by
    simp only [map_add, add_apply, hb, t.formMetric_symm b a] at hp
    simp only [map_sub, sub_apply, hb, t.formMetric_symm b a]
    linarith
  have ht : (Real.sqrt 2 / 2) * (Real.sqrt 2 / 2) = 1 / 2 := by
    nlinarith only [Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)]
  unfold PoleFibreScale.normalizedNegativePart
  change t.formMetric ((Real.sqrt 2 / 2) • (a - b)) ((Real.sqrt 2 / 2) • (a - b)) ≤ _
  simp only [map_smul, smul_apply, smul_eq_mul, ← mul_assoc, ht]
  linarith

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  (I : ModelWithCorners ℝ PoleModel H) [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M}

set_option backward.isDefEq.respectTransparency false in
/-- For actual smooth one-forms the Riemannian Levi-Civita antisymmetrization
computes both slots of the exterior derivative in any two tangent directions. -/
theorem poleExteriorDerivative_eq_covariantAlternation
    (h : SmoothRiemannianMetric I (poleOpen p)) (a : DifferentialForm I (poleOpen p) 1)
    (x : poleOpen p) (v w : TangentSpace I x) :
    DifferentialForm.exteriorDerivative a x ![v, w] =
      h.inner x (leviCivitaConnectionOfMetric (I := I) h (polePotentialSharp I h a) x v) w -
        h.inner x (leviCivitaConnectionOfMetric (I := I) h (polePotentialSharp I h a) x w) v := by
  let A := polePotentialSharp I h a
  let θ := metricFlat h A
  have hA := contMDiff_polePotentialSharp I h a
  have hθ : ContMDiff I (I.prod 𝓘(ℝ, PoleModel →L[ℝ] ℝ)) ∞
      (fun q => TotalSpace.mk' (PoleModel →L[ℝ] ℝ) q (θ q)) :=
    ContMDiff.clm_bundle_apply
      (E₁ := fun q : poleOpen p => TangentSpace I q)
      (E₂ := fun q : poleOpen p => TangentSpace I q →L[ℝ] ℝ)
      (b := fun q : poleOpen p => q) (ϕ := fun q => h.inner q) (v := A) h.contMDiff hA
  have ha : a = DifferentialForm.ofCotangent θ hθ := by
    apply ContMDiffSection.ext
    intro q
    apply ContinuousAlternatingMap.ext
    intro u
    rw [DifferentialForm.ofCotangent_apply]
    change a q u = h.inner q (metricSharp h q _) (u 0)
    rw [inner_metricSharp]
    have hu : u = fun _ => u 0 := by
      funext i
      fin_cases i
      rfl
    rw [hu]
    rfl
  nth_rw 1 [ha]
  rw [DifferentialForm.exteriorDerivative_ofCotangent_apply (LeviCivita h) θ hθ,
    LeviCivita_torsion_eq_zero]
  rw [show (0 : (y : poleOpen p) → TangentSpace I y →L[ℝ] TangentSpace I y →L[ℝ]
      TangentSpace I y) x v w = 0 from rfl, map_zero, add_zero]
  have hdiff := (hA x).mdifferentiableAt (by simp)
  rw [cotangentCov_metricDuality h hdiff, cotangentCov_metricDuality h hdiff,
    LeviCivita_eq_leviCivitaConnectionOfMetric]

variable {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} {C : SmoothPoleChart I M p}

omit [I.Boundaryless] in
attribute [-instance] DifferentialGeometry.Tensor0SBundle.tangentSpaceNormedAddCommGroup
  DifferentialGeometry.Tensor0SBundle.tangentSpaceNormedSpace in
set_option maxHeartbeats 900000 in
set_option backward.isDefEq.respectTransparency false in
/-- The physical alternating norm is one half the squared sum over all ordered
pairs in the physical orthonormal tangent frame. -/
theorem poleGaugeFormMetric_eq_half_frameSum (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (x : poleOpen p) (a : PoleTwoForm) :
    let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
    let t := (d.scale x.val).conformal (e.logFactor x)
    2 * t.formMetric a a = ∑ j : Fin 2 → Fin (Module.finrank ℝ PoleModel),
      a (fun i => normalBasis h x (j i)) ^ 2 := by
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let t := (d.scale x.val).conformal (e.logFactor x)
  let V : poleOpen p → Type := TangentSpace I
  let : RiemannianBundle V := ⟨h.toRiemannianMetric⟩
  let L : TangentSpace I x ≃ₗ[ℝ] PoleCovector := metricFlatMap h x
  let U := exteriorPower.map 2 L.toLinearMap
  have hL (v w : TangentSpace I x) : t.dualMetric (L v) (L w) = inner ℝ v w := by
    rw [poleGaugeConformalScale_cometric I d e]
    change h.inner x (L.symm (L v)) (L.symm (L w)) = _
    rw [L.symm_apply_apply, L.symm_apply_apply]
    rfl
  let T := covariantExteriorBridge (TangentSpace I x) 2
  let S := exteriorPower.musicalEquiv 2 (E := TangentSpace I x)
  have hTU : T.toLinearMap.comp U = S.toLinearEquiv.toLinearMap := by
    apply exteriorPower.linearMap_ext
    apply AlternatingMap.ext
    intro v
    apply ContinuousAlternatingMap.ext
    intro w
    change T (U (exteriorPower.ιMulti ℝ 2 v)) w = S (exteriorPower.ιMulti ℝ 2 v) w
    rw [exteriorPower.map_apply_ιMulti]
    change covariantExteriorBridge (TangentSpace I x) 2 (exteriorPower.ιMulti ℝ 2 (L ∘ v)) w =
      exteriorPower.musicalEquiv 2 (exteriorPower.ιMulti ℝ 2 v) w
    rw [covariantExteriorBridge_apply_ιMulti, exteriorPower.musicalEquiv_ιMulti_apply]
    rfl
  have hnorm : (t.dualMetric.exteriorPower 2).compl₁₂ U U = innerₗ (⋀[ℝ]^2 (TangentSpace I x)) := by
    apply exteriorPower.linearMap_ext
    apply AlternatingMap.ext
    intro v
    apply exteriorPower.linearMap_ext
    apply AlternatingMap.ext
    intro w
    change t.dualMetric.exteriorPower 2 (U (exteriorPower.ιMulti ℝ 2 v))
      (U (exteriorPower.ιMulti ℝ 2 w)) = inner ℝ (exteriorPower.ιMulti ℝ 2 v) (exteriorPower.ιMulti ℝ 2 w)
    rw [exteriorPower.map_apply_ιMulti, exteriorPower.map_apply_ιMulti,
      LinearMap.BilinForm.exteriorPower, LinearMap.comp_apply, exteriorPower.map_apply_ιMulti,
      exteriorPower.pairingDual_ιMulti_ιMulti, exteriorPower.inner_ιMulti_ιMulti]
    congr 1
    ext i j
    exact hL _ _
  have ha : T.symm a = U (S.symm a) := by
    apply T.injective
    rw [T.apply_symm_apply]
    have he := DFunLike.congr_fun hTU (S.symm a)
    change T (U (S.symm a)) = S (S.symm a) at he
    rw [he, S.apply_symm_apply]
  let b := normalBasis h x
  have hb : Orthonormal ℝ b := orthonormal_iff_ite.mpr fun i j => normalBasis_inner h x i j
  let B := OrthonormalBasis.mk hb (by simp [b])
  have hs := exteriorPower.sum_mul_eq_factorial_mul_inner 2 B a a
  change 2 * t.formMetric a a = ∑ j : Fin 2 → Fin (Module.finrank ℝ PoleModel),
    a (fun i => normalBasis h x (j i)) ^ 2
  rw [show t.formMetric a a = inner ℝ (S.symm a) (S.symm a) by
    rw [PoleFibreScale.formMetric_apply]
    change t.dualMetric.exteriorPower 2 (T.symm a) (T.symm a) = _
    rw [ha]
    exact DFunLike.congr_fun (DFunLike.congr_fun hnorm (S.symm a)) (S.symm a)]
  have hfac : (↑(Nat.factorial 2) : ℝ) = 2 := by norm_num [Nat.factorial]
  rw [hfac] at hs
  simp only [b, B, OrthonormalBasis.coe_mk] at hs
  rw [show (2 * inner ℝ (S.symm a) (S.symm a)) = _ from hs.symm]
  simp only [pow_two]
  rfl

private theorem sum_pair_index {ι : Type*} [Fintype ι] (f : ι → ι → ℝ) :
    (∑ j : Fin 2 → ι, f (j 0) (j 1)) = ∑ i, ∑ j, f i j := by
  calc
    _ = ∑ q : ι × ι, f q.1 q.2 := Equiv.sum_comp (finTwoArrowEquiv ι) (fun q => f q.1 q.2)
    _ = _ := Fintype.sum_prod_type _

attribute [-instance] DifferentialGeometry.Tensor0SBundle.tangentSpaceNormedAddCommGroup
  DifferentialGeometry.Tensor0SBundle.tangentSpaceNormedSpace in
set_option backward.isDefEq.respectTransparency false in
private theorem poleGaugeExteriorDerivative_sq_le (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
    let t := (d.scale x.val).conformal (e.logFactor x)
    let b : PoleTwoForm := DifferentialForm.exteriorDerivative a x
    t.formMetric b b ≤ 2 * ∑ j,
      let w := leviCivitaConnectionOfMetric (I := I) h (polePotentialSharp I h a) x (normalBasis h x j)
      h.inner x w w := by
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let t := (d.scale x.val).conformal (e.logFactor x)
  let b : PoleTwoForm := DifferentialForm.exteriorDerivative a x
  let V : poleOpen p → Type := TangentSpace I
  let : RiemannianBundle V := ⟨h.toRiemannianMetric⟩
  let frame := normalBasis h x
  have horth : Orthonormal ℝ frame := orthonormal_iff_ite.mpr fun i j => normalBasis_inner h x i j
  let frameOrtho := OrthonormalBasis.mk horth (by simp [frame])
  let w := fun j => leviCivitaConnectionOfMetric (I := I) h (polePotentialSharp I h a) x (frame j)
  let c := fun i j => h.inner x (w i) (frame j)
  have hsum (i) : (∑ j, c i j ^ 2) = h.inner x (w i) (w i) := by
    have he := frameOrtho.sum_sq_inner_left (w i)
    rw [← real_inner_self_eq_norm_sq (w i)] at he
    simp only [frameOrtho, OrthonormalBasis.coe_mk] at he
    change (∑ j, c i j ^ 2) = h.inner x (w i) (w i) at he
    exact he
  have hval (j : Fin 2 → Fin (Module.finrank ℝ PoleModel)) :
      b (fun i => frame (j i)) = c (j 0) (j 1) - c (j 1) (j 0) := by
    have he : (fun i => frame (j i)) = ![frame (j 0), frame (j 1)] := by
      funext i
      fin_cases i <;> rfl
    rw [he]
    exact poleExteriorDerivative_eq_covariantAlternation I h a x _ _
  have hnorm := poleGaugeFormMetric_eq_half_frameSum I d e x b
  change 2 * t.formMetric b b = ∑ j : Fin 2 → Fin (Module.finrank ℝ PoleModel),
    b (fun i => frame (j i)) ^ 2 at hnorm
  rw [Finset.sum_congr rfl (fun j _ => congrArg (· ^ 2) (hval j)),
    sum_pair_index (fun i j => (c i j - c j i) ^ 2)] at hnorm
  have hineq : (∑ i, ∑ j, (c i j - c j i) ^ 2) ≤ 4 * ∑ i, h.inner x (w i) (w i) := by
    calc
      _ ≤ ∑ i, ∑ j, 2 * (c i j ^ 2 + c j i ^ 2) := by
        exact Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => by
          nlinarith [sq_nonneg (c i j + c j i)]
      _ = 4 * ∑ i, h.inner x (w i) (w i) := by
        simp only [← Finset.mul_sum, Finset.sum_add_distrib]
        rw [show (∑ i, ∑ j, c j i ^ 2) = ∑ i, ∑ j, c i j ^ 2 from Finset.sum_comm]
        simp only [hsum]
        ring
  change t.formMetric b b ≤ 2 * ∑ j, h.inner x (w j) (w j)
  linarith only [hnorm, hineq]

/-- The physical chiral slot satisfies a uniform squared bound of four times
 the squared physical covariant derivative. -/
theorem poleGaugeChiral_sq_le (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (a : DifferentialForm I (poleOpen p) 1) (x : poleOpen p) :
    let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
    let t := (d.scale x.val).conformal (e.logFactor x)
    let β := (poleGaugeOperator I d e.logFactor e.smooth_logFactor a x).2
    t.formMetric β β ≤ 4 * ∑ j,
      let w := leviCivitaConnectionOfMetric (I := I) h (polePotentialSharp I h a) x (normalBasis h x j)
      h.inner x w w := by
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  let t := (d.scale x.val).conformal (e.logFactor x)
  let b : PoleTwoForm := DifferentialForm.exteriorDerivative a x
  let β := (poleGaugeOperator I d e.logFactor e.smooth_logFactor a x).2
  have he : β = t.normalizedNegativePart b :=
    poleGaugeOperator_snd_conformal I d e.logFactor e.smooth_logFactor a x
  have h1 := t.normalizedNegativePart_sq_le b
  have h2 := poleGaugeExteriorDerivative_sq_le I d e a x
  change t.formMetric β β ≤ _
  rw [he]
  exact h1.trans ((mul_le_mul_of_nonneg_left h2 (by norm_num)).trans_eq (by ring))

private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
variable [SigmaCompactSpace (poleOpen p)]

/-- The complete physical first-order gauge operator exists and its agreement
on every global compact smooth test determines it uniquely. -/
theorem existsUnique_poleGaugeBoundedRealization (d : RiemannianHodgeContract I g ν p s)
    (e : MarkedEndRadius I C) (δ : ℝ) :
    ∃! T : PoleGaugeSobolevCompletion I e g δ →L[ℝ] PoleGaugeL2Completion I d e δ,
      ∀ a : IntegratedTestSpace (poleGaugePotentialPairing I e g δ) (poleGaugeVolume I e g),
        T (integratedTestInclusion (poleGaugePotentialPairing I e g δ) (poleGaugeVolume I e g) a) =
          integratedTestInclusion (poleGaugeTargetPairing I d e δ) (poleGaugeVolume I e g)
            (poleGaugeDifferential I d e a) :=
  existsUnique_poleGaugeCompletedOperator I d e δ 4 (by norm_num) (poleGaugeChiral_sq_le I d e)

end SmoothPoincare.MasterTwo
