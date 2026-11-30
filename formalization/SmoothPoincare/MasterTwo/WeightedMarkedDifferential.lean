import SmoothPoincare.MasterTwo.WeightedMarkedSourceNorm
import SmoothPoincare.MasterTwo.WeightedParametricDivergence
import SmoothPoincare.MasterTwo.WeightedNegativeFrameGram

/-! # The scalar and signed chiral rows of the geometric differential
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026. -/
noncomputable section
open Bundle DifferentialGeometry Filter Set
open scoped ContDiff Manifold Topology
namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M] [I.Boundaryless]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
namespace MarkedCartesianAtlas
variable (A : MarkedCartesianAtlas C e g)

omit [I.Boundaryless] in
private theorem gram_agrees {x : PoleModel} (hx : A.R < ‖x‖) :
    ∀ᶠ y in 𝓝 x, ∀ i j : Fin 4, invertedCartesianGram g C y i j =
      parametricCartesianGram (poleEndMetric I g p e.logFactor e.smooth_logFactor) A.param y i j :=
  (A.gram_germ hx).mono fun _ h i j => congrFun (congrFun h.symm i) j

omit [I.Boundaryless] in
/-- Voss–Weyl in the inverse of the given signed marking, for every smooth potential. -/
theorem scalarFlux (a : DifferentialForm I (poleOpen p) 1) {x : PoleModel} (hx : A.R < ‖x‖) :
    poleGaugeCodifferential I (poleEndMetric I g p e.logFactor e.smooth_logFactor) a (A.param x) =
      -(∑ i : Fin 4, fderiv ℝ (fun y => ∑ j, cartesianGaugeFlux (invertedCartesianGram g C y) i j *
          A.potentialValue a y j) x (EuclideanSpace.single i 1)) / cartesianVolumeRatio (invertedCartesianGram g C x) :=
  poleGaugeCodifferential_eq_parametricFlux _ A.param a (A.source_mem x hx) _ (A.gram_agrees hx)

/-- Alternation in increasing pair order 01, 02, 03, 12, 13, 23. -/
def alternatingJet (w : Fin 4 × Fin 4 → ℝ) : Fin 6 → ℝ :=
  ![w (0,1)-w (1,0), w (0,2)-w (2,0), w (0,3)-w (3,0),
    w (1,2)-w (2,1), w (1,3)-w (3,1), w (2,3)-w (3,2)]

omit [I.Boundaryless] in
private theorem differential_eq {x : PoleModel} (hx : A.R < ‖x‖) :
    mfderiv 𝓘(ℝ,PoleModel) I A.param x =
      mfderiv 𝓘(ℝ,PoleModel) I (C.chart.symm ∘ poleInversion) x := by
  have he : Subtype.val ∘ A.param =ᶠ[𝓝 x] C.chart.symm ∘ poleInversion :=
    (show ∀ᶠ y in 𝓝 x, A.R < ‖y‖ from (isOpen_lt continuous_const continuous_norm).mem_nhds hx).mono
      fun y hy => A.marked y hy
  have hd := he.mfderiv_eq (I := 𝓘(ℝ,PoleModel)) (I' := I)
  rw [mfderiv_comp x ((contMDiff_subtype_val (U := poleOpen p) (I := I) (n := ∞)).mdifferentiableAt (by simp))
    (A.param.mdifferentiableAt (by simp) (A.source_mem x hx))] at hd
  ext v
  have hv := DFunLike.congr_fun hd v
  change mfderiv I I (Subtype.val : poleOpen p → M) (A.param x) _ = _ at hv
  rwa [mfderiv_subtype_val_apply] at hv

private theorem alternation_coefficients (a : DifferentialForm I (poleOpen p) 1) {x : PoleModel}
    (hx : A.R < ‖x‖) :
    ‖x‖ • flatCoordinateFormEquiv ((DifferentialForm.exteriorDerivative a (A.param x)).compContinuousLinearMap
      (mfderiv 𝓘(ℝ,PoleModel) I A.param x)) = alternatingJet (A.potentialJet a x) := by
  funext k
  let pair : Fin 6 → Fin 2 → Fin 4 := ![![0,1],![0,2],![0,3],![1,2],![1,3],![2,3]]
  let T := mfderiv 𝓘(ℝ,PoleModel) I A.param x
  change ‖x‖ * DifferentialForm.exteriorDerivative a (A.param x) (fun j => T (weightedCartesianTangentBasis (pair k j))) = _
  have he : (fun j => T (weightedCartesianTangentBasis (pair k j))) =
      ![parametricCartesianVector A.param x (pair k 0), parametricCartesianVector A.param x (pair k 1)] := by
    funext j
    fin_cases j <;> simp [T, weightedCartesianTangentBasis, parametricCartesianVector, EuclideanSpace.basisFun_apply]
  rw [he, A.exteriorJet_eq a hx]
  fin_cases k <;> rfl

set_option backward.isDefEq.respectTransparency false in
/-- On one full exterior rD is the displayed operator on values and ordinary
scaled jets. Both sides refer to the same physical point and the given signed scale. -/
theorem scaledGaugeRows [T2Space (TangentBundle I M)] (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v) (hpos : 0 < poleTopFrameValue ν F) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ a : DifferentialForm I (poleOpen p) 1,
      let out := poleGaugeOperator I d e.logFactor e.smooth_logFactor a (A.param x)
      let w := A.potentialJet a x
      let Q := invertedCartesianGram g C x
      ‖x‖ * out.1 = -(∑ i, ∑ j, cartesianCometric Q i j * w (i,j)) +
        ∑ j, cylindricalGaugeDrift (invertedCartesianGram g C) j x * A.potentialValue a x j ∧
      ‖x‖ • flatCoordinateFormEquiv (out.2.compContinuousLinearMap (mfderiv 𝓘(ℝ,PoleModel) I A.param x)) =
        Real.sqrt 2 • cartesianEndNegativePart Q (alternatingJet w) := by
  obtain ⟨_, _, hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  filter_upwards [Filter.Eventually.comap (eventually_gt_atTop A.R) (fun x : PoleModel => ‖x‖), hρ,
    d.eventually_atInfinity_invertedProjection_eq_cartesian C e F hn hpos] with x hx hr hp
  obtain ⟨hx0, hC, hp⟩ := hp
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  have hd := (contDiffAt_parametricCartesianGram A.param h (A.source_mem x hx)).congr_of_eventuallyEq
    (A.gram_germ hx).symm
  intro a
  dsimp only
  constructor
  · have hh := norm_mul_poleGaugeCodifferential_eq_parametricPrincipal_add_drift h A.param a (A.source_mem x hx)
      _ (A.gram_agrees hx) (hd.differentiableAt (by simp)) (lt_of_lt_of_le (by norm_num) hr.1)
      (fun j => (A.potentialValue_smooth a (A.source_mem x hx) j).differentiableAt (by simp))
    have hcomponent (j : Fin 4) : parametricPotentialComponent A.param a j = fun y => A.potentialValue a y j := rfl
    simp only [map_smul, smul_eq_mul, hcomponent] at hh
    exact hh
  · let u : PoleTwoForm := DifferentialForm.exteriorDerivative a (A.param x)
    let P := C.invertedFormPullback x hx0 hC
    have hpul (v : PoleTwoForm) : v.compContinuousLinearMap (mfderiv 𝓘(ℝ,PoleModel) I A.param x) = P v := by
      rw [A.differential_eq hx, C.invertedFormPullback_apply]
    have hu : ‖x‖ • flatCoordinateFormEquiv (P u) = alternatingJet (A.potentialJet a x) :=
      (congrArg (fun v => ‖x‖ • flatCoordinateFormEquiv v) (hpul u).symm).trans
        (A.alternation_coefficients a hx)
    change ‖x‖ • flatCoordinateFormEquiv (((d.scale (A.param x).val).normalizedNegativePart u).compContinuousLinearMap _) = _
    rw [hpul ((d.scale (A.param x).val).normalizedNegativePart u), A.marked x hx]
    have hnrm := d.invertedFormProjection_normalized C x hx0 hC u
    change P _ = _ at hnrm
    rw [hnrm, map_smul, smul_comm ‖x‖ (Real.sqrt 2)]
    congr 1
    have hscaled := hp (‖x‖ • P u)
    simpa only [map_smul, hu] using hscaled

end MarkedCartesianAtlas
end SmoothPoincare.MasterTwo
