# M2F-03-E01 · Signed Stokes on the original end · Checked return

30 November 2026 (America/New_York), prepared for Edward B. Baker III
with OpenAI Codex assistance. Selected lead Astra/ultra and configured
bounded E routing Sol 6.2/ultra. Actual serving configuration unavailable.
Input checkout `6f2dc19bfafd8acd4351a652b9194feb419c966d`. The fixed E
packet concerns `eq:exact-error` in the [master manuscript, blob `ee58cb05bfc72cff6b639be210ae45989e23f541`](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex#L994).
The [frozen request](REQUEST_M2F_03_SIGNED_STOKES_20261130.md) has blob
`b65f978bf60bf2b0016bf5f540fd3168b362e3e9`.

## Signed Stokes and the physical bounds

The smooth four-dimensional puncture, marked Cartesian atlas, normal
orthonormal germ, original metric and signed volume use the existing
Hodge contract and end data. `midpoint_primal_cutoff_stokes_signed`
applies compact Stokes to the smooth three-form `χ (a ∧ da)` for
every smooth one-form `a`. It retains the signed top coefficient of
`da ∧ da` and the minus sign in front of the integrated
`dχ ∧ a ∧ da` term. The previous self-dual primal theorem remains a
specialization. The general cutoff pointwise estimate uses the Hodge
star isometry, Cauchy–Schwarz and the degree-two bound for the wedge of
two one-forms. The radial cutoff is constant away from its closed
physical annulus. [Stokes module, blob `e299226487c8f83ac17635e879a9ed9c82aa9cb3`](../../../../SmoothPoincare/MasterTwo/WeightedPrimalCutoffStokes.lean)

For large $R$, the physical annulus $R\le r\le 2R$ is entirely in
the marked Cartesian exterior. The complementary original core has
bounded radius by compactness. The exact change of measure on that
same exterior and the bound of two on the Gram density give
$\mathrm{vol}_h(\{R\le r\le 2R\})\le VR^4$, with $V$ twice the
Euclidean closed-ball volume at radius $2$. The already
verified radial derivative estimate gives $\lvert d\chi_R\rvert_h\le K/R$.
The stipulated physical bounds $\lvert a\rvert_h\le C_a r^{-3/2}$ and
$\lvert da\rvert_h\le C_d r^{-5/2}$ bound
$\lvert d\chi_R\wedge a\wedge da\rvert_h$ by $K C_a C_d/R^5$ on
the annulus. Integration gives $KC_a C_d V/R$. The same physical
measure comparison bounds $\lvert da\rvert_h^2$ on the tail by an
integrable multiple of $(1+\lVert x\rVert)^{-5}$ in Euclidean four-space.
Continuity on the compact core gives integrability there. [Physical volume](../../../../SmoothPoincare/MasterTwo/WeightedPhysicalTailMeasure.lean) · [Gram density bounds](../../../../SmoothPoincare/MasterTwo/WeightedGaugeCoefficients.lean)

The signed coefficient has absolute value at most $\lvert da\rvert_h^2$.
The cutoffs converge pointwise to one and dominated convergence applies
to the signed integral. Stokes and the $R^{-1}$ estimate therefore give
$\int_X da\wedge da=0$. The physical squared chiral lengths are
half the sum and half the difference of the full squared length and
the signed coefficient. For the same supplied self-dual smooth
$w=d(A+a)$, the positive part of $da$ is $w-P^+dA$ and its
negative part is $-P^-dA$. The theorem returns integrability of both
squared residual lengths and equality of their physical $L^2$ norms.
The two bounds are posed directly in the physical metric on the
original end. The application to a specific pole field still supplies
the correction $a$, the equality $w=d(A+a)$, self-duality of $w$
and these bounds for that correction. [Signed residual module, blob `84f417755cd2d5ef0ae20014fe717620a45f54ce`](../../../../SmoothPoincare/MasterTwo/SignedResidual.lean) · [Manuscript correction and residual](../../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md)

## Pinned package check

Lean `4.35.0-rc3` reported commit
`470d5ce1400764999581fd26d5d72b00d990b0f4`. The mathlib and
DifferentialGeometry pins were `c55e6e786f49471c72fbddbec5415808896aec1e`
and `788efe97894474c032de6dfb1289d515f613d15a`. The toolchain and
manifest matched the input checkout.

- `lake env lean SmoothPoincare/MasterTwo/SignedResidual.lean` passed without warnings.
- `lake build +SmoothPoincare.MasterTwo.SignedResidual` passed without warnings with 9539 jobs, including the refactored Stokes module.

Elaboration adjustments used the same Borel structure as the physical
tail API, differential-form subtraction as addition of `(-1) • _`,
and division in the direction required by the inverse-radius limit.

## Public type check

The temporary audit imported `SmoothPoincare.MasterTwo.SignedResidual`.
Here `residualScale` in the elaborated type is the original contract's
scale at the point, conformally rescaled by the original end log factor.
The main statements elaborated as follows.

```text
@midpoint_primal_cutoff_stokes_signed : ∀ {H : Type u_1} {M : Type u_2} [inst : TopologicalSpace H]
  [inst_1 : TopologicalSpace M] [inst_2 : ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [inst_3 : IsManifold I (↑⊤) M] [inst_4 : I.Boundaryless] [inst_5 : T2Space M] {p : M}
  {g : DifferentialGeometry.SmoothRiemannianMetric I M}
  {ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
  [inst_6 : SigmaCompactSpace ↥(poleOpen p)] (χ : ContMDiffMap I (modelWithCornersSelf ℝ ℝ) ↥(poleOpen p) ℝ ↑⊤),
  HasCompactSupport ⇑χ →
    ∀ (a : DifferentialGeometry.DifferentialForm I (↥(poleOpen p)) 1),
      ∫ (x : ↥(poleOpen p)), χ x * midpointPrimalSignedBulk d e a x ∂poleGaugeVolume I e g =
        -∫ (x : ↥(poleOpen p)), midpointPrimalCutoffError d e χ a x ∂poleGaugeVolume I e g

@signedResidual_cutoff_error_bound : ∀ {H : Type u_1} {M : Type u_2} [inst : TopologicalSpace H]
  [inst_1 : TopologicalSpace M] [inst_2 : ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [inst_3 : IsManifold I (↑⊤) M] [inst_4 : I.Boundaryless] [inst_5 : T2Space M] {p : M}
  {g : DifferentialGeometry.SmoothRiemannianMetric I M}
  {ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
  [inst_6 : SigmaCompactSpace ↥(poleOpen p)] [CompactSpace M] [inst_8 : T2Space (TangentBundle I M)]
  (A : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p),
  ↑C.chart.toPartialEquiv =ᶠ[nhds p] ↑(framedNormalPoleChart g p F).chart.toPartialEquiv →
    (∀ (u v : PoleModel), ((g.inner p) (F u)) (F v) = inner ℝ u v) →
      ∀ (a : DifferentialGeometry.DifferentialForm I (↥(poleOpen p)) 1) {Ca Cd R₀ : ℝ},
        0 ≤ Ca →
          0 ≤ Cd →
            (∀ (x : ↥(poleOpen p)), R₀ ≤ e.radius x → poleResidualPotentialLength e a x ≤ Ca * e.radius x ^ (-3 / 2)) →
              (∀ (x : ↥(poleOpen p)),
                  R₀ ≤ e.radius x → poleResidualDerivativeLength d e a x ≤ Cd * e.radius x ^ (-5 / 2)) →
                ∃ B,
                  0 ≤ B ∧
                    ∀ᶠ (R : ℝ) in Filter.atTop,
                      ‖∫ (x : ↥(poleOpen p)),
                            midpointPrimalCutoffError d e (midpointPrimalRadialCutoff e R) a x ∂poleGaugeVolume I e g‖ ≤
                        B / R

@signedResidual_integral_zero : ∀ {H : Type u_1} {M : Type u_2} [inst : TopologicalSpace H]
  [inst_1 : TopologicalSpace M] [inst_2 : ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [inst_3 : IsManifold I (↑⊤) M] [inst_4 : I.Boundaryless] [inst_5 : T2Space M] {p : M}
  {g : DifferentialGeometry.SmoothRiemannianMetric I M}
  {ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
  [inst_6 : SigmaCompactSpace ↥(poleOpen p)] [CompactSpace M] [inst_8 : T2Space (TangentBundle I M)]
  (A : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p),
  ↑C.chart.toPartialEquiv =ᶠ[nhds p] ↑(framedNormalPoleChart g p F).chart.toPartialEquiv →
    (∀ (u v : PoleModel), ((g.inner p) (F u)) (F v) = inner ℝ u v) →
      ∀ (a : DifferentialGeometry.DifferentialForm I (↥(poleOpen p)) 1) {Ca Cd R₀ : ℝ},
        0 ≤ Ca →
          0 ≤ Cd →
            (∀ (x : ↥(poleOpen p)), R₀ ≤ e.radius x → poleResidualPotentialLength e a x ≤ Ca * e.radius x ^ (-3 / 2)) →
              (∀ (x : ↥(poleOpen p)),
                  R₀ ≤ e.radius x → poleResidualDerivativeLength d e a x ≤ Cd * e.radius x ^ (-5 / 2)) →
                MeasureTheory.Integrable (midpointPrimalSignedBulk d e a) (poleGaugeVolume I e g) ∧
                  ∫ (x : ↥(poleOpen p)), midpointPrimalSignedBulk d e a x ∂poleGaugeVolume I e g = 0

@poleResidualNormEq : ∀ {H : Type u_1} {M : Type u_2} [inst : TopologicalSpace H] [inst_1 : TopologicalSpace M]
  [inst_2 : ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [inst_3 : IsManifold I (↑⊤) M]
  [inst_4 : I.Boundaryless] [inst_5 : T2Space M] {p : M} {g : DifferentialGeometry.SmoothRiemannianMetric I M}
  {ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {C : SmoothPoleChart I M p} (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
  [inst_6 : SigmaCompactSpace ↥(poleOpen p)] [CompactSpace M] [inst_8 : T2Space (TangentBundle I M)]
  (atlas : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p),
  ↑C.chart.toPartialEquiv =ᶠ[nhds p] ↑(framedNormalPoleChart g p F).chart.toPartialEquiv →
    (∀ (u v : PoleModel), ((g.inner p) (F u)) (F v) = inner ℝ u v) →
      ∀ (A a : DifferentialGeometry.DifferentialForm I (↥(poleOpen p)) 1)
        (w : DifferentialGeometry.DifferentialForm I (↥(poleOpen p)) 2),
        w = (A + a).exteriorDerivative →
          (∀ (x : ↥(poleOpen p)), (SmoothPoincare.MasterTwo.residualScale✝ d e x).formStar (w x) = w x) →
            ∀ {Ca Cd R₀ : ℝ},
              0 ≤ Ca →
                0 ≤ Cd →
                  (∀ (x : ↥(poleOpen p)),
                      R₀ ≤ e.radius x → poleResidualPotentialLength e a x ≤ Ca * e.radius x ^ (-3 / 2)) →
                    (∀ (x : ↥(poleOpen p)),
                        R₀ ≤ e.radius x → poleResidualDerivativeLength d e a x ≤ Cd * e.radius x ^ (-5 / 2)) →
                      MeasureTheory.Integrable
                          (poleResidualEnergy d e (w - poleResidualPositivePart d e A.exteriorDerivative))
                          (poleGaugeVolume I e g) ∧
                        MeasureTheory.Integrable
                            (poleResidualEnergy d e (poleResidualNegativePart d e A.exteriorDerivative))
                            (poleGaugeVolume I e g) ∧
                          poleResidualL2Norm d e (w - poleResidualPositivePart d e A.exteriorDerivative) =
                            poleResidualL2Norm d e (poleResidualNegativePart d e A.exteriorDerivative)
```

The same audit checked `midpointPrimalSignedBulk`,
`midpointPrimalSignedBulk_continuous`, `midpointPrimalCutoffError_continuous`,
`continuous_physical_formMetric`, `PoleFibreScale.formWedge_abs_le`,
`midpoint_primal_cutoff_error_abs_le_signed`,
`midpointPrimalRadialCutoffDerivativeLength_zero`, the two prior
self-dual lemmas, `signedResidualAnnulus`, `poleResidualEnergy`,
`poleResidualL2Norm`, `poleResidualPositivePart`,
`poleResidualNegativePart`, `poleResidualPotentialLength`,
`poleResidualDerivativeLength`, `signedResidual_cutoff_error_le`,
`signedResidual_annulus_volume_le`, `signedResidual_bulk_integrable`,
`signedResidual_integral_zero_of_cutoff` and
`poleResidualNormEq_of_cutoff`.

## Axiom check

`#print axioms` on all 25 checked declarations returned
`[propext, Classical.choice, Quot.sound]`.
