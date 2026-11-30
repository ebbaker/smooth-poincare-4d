# M2F-01-B02 · Localized compact Hodge flux · Checked return

30 November 2026 (America/New_York), prepared for Edward B. Baker III
with OpenAI Codex assistance. Selected lead Astra/ultra and bounded E
routing Sol 6.2/ultra. Actual serving configuration unavailable. Input
checkout `6f2dc19bfafd8acd4351a652b9194feb419c966d` and the
[request](REQUEST_M2F_01_LOCALIZED_FLUX_20261130.md) with blob
`debb28261a7da93f8f0ee6283ade318dc727d3e7`. Inspected
[chart tests](../../../../SmoothPoincare/MasterTwo/CompactHodgeChartTests.lean)
at blob `541c9646bd897dbb8a097e855a749425f585a7b2` and the
[compact interior application](../../../../SmoothPoincare/MasterTwo/CompactHodgeInterior.lean)
at blob `9f5b5ad1f60d56f7c106e80ebd54ce6bc1596876`.

## Cutoff identity

Work in the actual Euclidean model of the chosen compact chart, with
the original field, pulled-back covectors and Riemannian Jacobian kept
in `compactHodgeFlux`. For each fixed second covector, this flux is
linear in its first covector. Expand the differentiated test in the four
constant coordinate columns. A continuous scalar multiplier times each
coordinate derivative is bounded on the closed ball by compactness.
Column integrability and the finite sum give integrability on the
open ball for each weighted test. This uses exactly the original
column integrals. [Compact Hodge derivation](../../notes/B02_COMPACT_FLUX_AND_NEGATIVE_ORDER_20261130.md)

The full-ball weak test applies to `χ * ψ`, since its closed support
is contained in that of the smooth cutoff `χ`. The derivative product
rule and flux linearity express the zero test as the sum of the
localized test and the cutoff term. Outside the full ball, the cutoff
is identically zero on a neighborhood, so both products vanish there.
Consequently both products are Lebesgue-integrable on the whole
Euclidean model and the whole-space identity is

$$
  \int \chi(x) K_A(x;d\psi(x),\eta)\,dx
  = -\int \psi(x) K_A(x;d\chi(x),\eta)\,dx .
$$

`CompactPoleL1WeakNegative.localizedFlux` applies this result to either
of the original wedge and metric pairings for the same field. The
smooth test `ψ` is arbitrary, so the identity applies at the marked-pole
chart with `ψ(0) ≠ 0` and applies in particular to Schwartz tests.
On any smaller open ball where `χ = 1`, the derivative is pointwise
zero throughout that ball, so the localized flux and original flux
agree there and the cutoff term vanishes. This supplies the cutoff
term for the nested chart tests. Interior regularity for the associated
variable-coefficient two-form system is a subsequent dependency.
[Lean module, blob `2bcbe46028837f66f28eaf6920f42c2ce1c2189b`](../../../../SmoothPoincare/MasterTwo/CompactHodgeLocalizedFlux.lean)

## Pinned package check

The module imports `SmoothPoincare.MasterTwo.CompactHodgeChartTests`.
Lean `4.35.0-rc3` reported commit
`470d5ce1400764999581fd26d5d72b00d990b0f4`. The chart proof uses the
unchanged mathlib and DifferentialGeometry pins
`c55e6e786f49471c72fbddbec5415808896aec1e` and
`788efe97894474c032de6dfb1289d515f613d15a`.

- `lake env lean SmoothPoincare/MasterTwo/CompactHodgeLocalizedFlux.lean` passed without warnings.
- `lake build +SmoothPoincare.MasterTwo.CompactHodgeLocalizedFlux` passed with 9558 jobs.

The initial check resolved the current finite-sum integrability name
and the evaluation of the identically zero derivative function.

## Public type check

A temporary file importing the module directly checked all four
exported declarations.

```text
@CompactHodgeChartTests.integrableOn_mul_flux_fderiv : ∀ {H : Type u_1} {M : Type u_2} [inst : TopologicalSpace H]
  [inst_1 : TopologicalSpace M] [inst_2 : ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [inst_3 : IsManifold I (↑⊤) M] {z : M} {g : DifferentialGeometry.SmoothRiemannianMetric I M}
  {C : SmoothPoleChart I M z} {A : M → PoleTwoForm ≃L[ℝ] PoleTwoForm →L[ℝ] ℝ} {F : M → PoleTwoForm} {R : ℝ},
  CompactHodgeChartTests g C R A F →
    ∀ {u ψ : PoleModel → ℝ},
      Continuous u →
        ContDiff ℝ (↑⊤) ψ →
          ∀ (η : PoleModel →L[ℝ] ℝ),
            MeasureTheory.IntegrableOn (fun x => u x * compactHodgeFlux g C A F x (fderiv ℝ ψ x) η) (Metric.ball 0 R)
              MeasureTheory.volume
@CompactHodgeChartTests.localizedFlux : ∀ {H : Type u_1} {M : Type u_2} [inst : TopologicalSpace H]
  [inst_1 : TopologicalSpace M] [inst_2 : ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [inst_3 : IsManifold I (↑⊤) M] {z : M} {g : DifferentialGeometry.SmoothRiemannianMetric I M}
  {C : SmoothPoleChart I M z} {A : M → PoleTwoForm ≃L[ℝ] PoleTwoForm →L[ℝ] ℝ} {F : M → PoleTwoForm} {R : ℝ},
  CompactHodgeChartTests g C R A F →
    ∀ {χ ψ : PoleModel → ℝ},
      ContDiff ℝ (↑⊤) χ →
        tsupport χ ⊆ Metric.ball 0 R →
          ContDiff ℝ (↑⊤) ψ →
            ∀ (η : PoleModel →L[ℝ] ℝ),
              MeasureTheory.Integrable (fun x => χ x * compactHodgeFlux g C A F x (fderiv ℝ ψ x) η)
                  MeasureTheory.volume ∧
                MeasureTheory.Integrable (fun x => ψ x * compactHodgeFlux g C A F x (fderiv ℝ χ x) η)
                    MeasureTheory.volume ∧
                  ∫ (x : PoleModel), χ x * compactHodgeFlux g C A F x (fderiv ℝ ψ x) η =
                    -∫ (x : PoleModel), ψ x * compactHodgeFlux g C A F x (fderiv ℝ χ x) η
@CompactPoleL1WeakNegative.localizedFlux : ∀ {H : Type u_1} {M : Type u_2} [inst : TopologicalSpace H]
  [inst_1 : TopologicalSpace M] [inst_2 : ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [inst_3 : IsManifold I (↑⊤) M] {p z : M} {g : DifferentialGeometry.SmoothRiemannianMetric I M}
  {C : SmoothPoleChart I M z} {ν : DifferentialGeometry.DifferentialForm I M (Module.finrank ℝ PoleCovector)}
  {s : PoleFibreScale} [inst_4 : I.Boundaryless] [inst_5 : T2Space M] [inst_6 : SigmaCompactSpace M]
  {d : RiemannianHodgeContract I g ν p s} {F : M → PoleTwoForm},
  CompactPoleL1WeakNegative d F →
    ∀ {R : ℝ},
      Metric.closedBall 0 R ⊆ C.chart.target →
        ∀ (A : M → PoleTwoForm ≃L[ℝ] PoleTwoForm →L[ℝ] ℝ),
          ((A = fun q => (d.scale q).formWedge) ∨ A = fun q => (d.scale q).formMetric) →
            ∀ {χ ψ : PoleModel → ℝ},
              ContDiff ℝ (↑⊤) χ →
                tsupport χ ⊆ Metric.ball 0 R →
                  ContDiff ℝ (↑⊤) ψ →
                    ∀ (η : PoleModel →L[ℝ] ℝ),
                      MeasureTheory.Integrable (fun x => χ x * compactHodgeFlux g C A F x (fderiv ℝ ψ x) η)
                          MeasureTheory.volume ∧
                        MeasureTheory.Integrable (fun x => ψ x * compactHodgeFlux g C A F x (fderiv ℝ χ x) η)
                            MeasureTheory.volume ∧
                          ∫ (x : PoleModel), χ x * compactHodgeFlux g C A F x (fderiv ℝ ψ x) η =
                            -∫ (x : PoleModel), ψ x * compactHodgeFlux g C A F x (fderiv ℝ χ x) η
@compactHodgeFlux_localized_eq_and_error_zero_on_ball : ∀ {H : Type u_1} {M : Type u_2} [inst : TopologicalSpace H]
  [inst_1 : TopologicalSpace M] [inst_2 : ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [inst_3 : IsManifold I (↑⊤) M] {z : M} {g : DifferentialGeometry.SmoothRiemannianMetric I M}
  {C : SmoothPoleChart I M z} (A : M → PoleTwoForm ≃L[ℝ] PoleTwoForm →L[ℝ] ℝ) (F : M → PoleTwoForm)
  {χ ψ : PoleModel → ℝ} {r : ℝ},
  Set.EqOn χ (fun x => 1) (Metric.ball 0 r) →
    ∀ {x : PoleModel},
      x ∈ Metric.ball 0 r →
        ∀ (ξ η : PoleModel →L[ℝ] ℝ),
          χ x * compactHodgeFlux g C A F x ξ η = compactHodgeFlux g C A F x ξ η ∧
            ψ x * compactHodgeFlux g C A F x (fderiv ℝ χ x) η = 0
```

## Axiom check

`#print axioms` on all four declarations returned
`[propext, Classical.choice, Quot.sound]`.
