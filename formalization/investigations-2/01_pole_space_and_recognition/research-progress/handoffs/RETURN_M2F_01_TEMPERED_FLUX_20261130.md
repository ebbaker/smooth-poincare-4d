# M2F-01-B02 · Compact flux as a tempered equation · Checked return

30 November 2026 (America/New_York), prepared for Edward B. Baker III
with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra and
bounded E routing GPT-6.2 Sol/ultra. Actual serving configuration
unavailable. Input checkout `6f2dc19bfafd8acd4351a652b9194feb419c966d`.
The [frozen request](REQUEST_M2F_01_TEMPERED_FLUX_20261130.md) has blob
`de3b878d9818f2a096c6a9970c031824a2aba6bb`. The inputs were the
[real localized flux proof](../../../../SmoothPoincare/MasterTwo/CompactHodgeLocalizedFlux.lean)
at `2bcbe46028837f66f28eaf6920f42c2ce1c2189b` and the
[Fourier entry proof](../../../../SmoothPoincare/MasterTwo/CompactHodgeFourierEntry.lean)
at `498481200b30b5afeb93a0f44ef3b05f18f54cf3`.

## Checked distribution equation

Fix either of the two original weak chart flux pairings, the same
field, a second real covector, and a smooth cutoff with closed support
inside the full chart ball. Keep the physical coordinate density inside
each flux coefficient. The four localized columns multiply the original
constant first-covector columns by the cutoff. The cutoff flux uses the
differential of that same cutoff in the first slot. The coordinate linear
probes in the real localized identity give global Lebesgue integrability
of the columns, and the constant probe gives it for the cutoff flux.
Complexification by the continuous real-linear inclusion into the
complex numbers preserves integrability. The checked Fourier entry gives
actual `MemSobolev (-3) 2` for the distribution of each of those five
functions.

Expand a real test differential in the four Euclidean orthonormal
coordinate directions. Flux linearity gives the finite sum with the
localized columns. For any complex Schwartz test, apply the real
identity to its real and imaginary parts. The chain rule identifies
the coordinate derivatives of each part with the corresponding part
of the complex derivative. The products are integrable by the
Schwartz seminorm bounds and column integrability. The minus sign
in the distributional derivative cancels the negative cutoff term in
the real identity. The sum of the four directional derivatives of the
localized column distributions is therefore the distribution of the
cutoff flux. This also places the sum in the actual order-minus-three
space. [Pinned tempered-distribution API](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Distribution/TemperedDistribution.lean)

`CompactPoleL1WeakNegative.temperedFlux` supplies this equation for
either the wedge or metric pairing of the original compact field.
The chart can be centered at the marked pole. Wherever the cutoff is
one on a smaller open ball, each localized column agrees pointwise with
its original complexified coefficient and the cutoff flux vanishes.
The result supplies the distributional equation and entry order for
subsequent analysis of the original variable-coefficient system.
[Lean module, blob `135bec1c5e8d868fcd444f2e250b1ac05fe02787`](../../../../SmoothPoincare/MasterTwo/CompactHodgeTemperedFlux.lean)

## Pinned package check

The module imports `CompactHodgeLocalizedFlux` and
`CompactHodgeFourierEntry`. Checks used Lean `4.35.0-rc3` at
`470d5ce1400764999581fd26d5d72b00d990b0f4`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The manifest and toolchain
matched the input checkout.

- `lake env lean SmoothPoincare/MasterTwo/CompactHodgeTemperedFlux.lean` passed without warnings.
- `lake build +SmoothPoincare.MasterTwo.CompactHodgeTemperedFlux` passed with 9560 jobs.

The initial elaboration fixes used the explicit complex inclusion,
the real and imaginary integral theorems, and the evaluation linear
map for the distribution sum.

## Public type check

A temporary audit file imported the module directly and checked every
exported declaration.

```text
@compactHodgeLocalizedColumn : {H : Type u_1} →
  {M : Type u_2} →
    [inst : TopologicalSpace H] →
      [inst_1 : TopologicalSpace M] →
        [inst_2 : ChartedSpace H M] →
          {I : ModelWithCorners ℝ PoleModel H} →
            [inst_3 : IsManifold I (↑⊤) M] →
              {z : M} →
                DifferentialGeometry.SmoothRiemannianMetric I M →
                  SmoothPoleChart I M z →
                    (M → PoleTwoForm ≃L[ℝ] PoleTwoForm →L[ℝ] ℝ) →
                      (M → PoleTwoForm) → (PoleModel → ℝ) → (PoleModel →L[ℝ] ℝ) → Fin 4 → PoleModel → ℂ
@compactHodgeCutoffFlux : {H : Type u_1} →
  {M : Type u_2} →
    [inst : TopologicalSpace H] →
      [inst_1 : TopologicalSpace M] →
        [inst_2 : ChartedSpace H M] →
          {I : ModelWithCorners ℝ PoleModel H} →
            [inst_3 : IsManifold I (↑⊤) M] →
              {z : M} →
                DifferentialGeometry.SmoothRiemannianMetric I M →
                  SmoothPoleChart I M z →
                    (M → PoleTwoForm ≃L[ℝ] PoleTwoForm →L[ℝ] ℝ) →
                      (M → PoleTwoForm) → (PoleModel → ℝ) → (PoleModel →L[ℝ] ℝ) → PoleModel → ℂ
@CompactHodgeChartTests.temperedFlux : ∀ {H : Type u_1} {M : Type u_2} [inst : TopologicalSpace H]
  [inst_1 : TopologicalSpace M] [inst_2 : ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [inst_3 : IsManifold I (↑⊤) M] {z : M} {g : DifferentialGeometry.SmoothRiemannianMetric I M}
  {C : SmoothPoleChart I M z} {A : M → PoleTwoForm ≃L[ℝ] PoleTwoForm →L[ℝ] ℝ} {F : M → PoleTwoForm} {R : ℝ},
  CompactHodgeChartTests g C R A F →
    ∀ {χ : PoleModel → ℝ},
      ContDiff ℝ (↑⊤) χ →
        tsupport χ ⊆ Metric.ball 0 R →
          ∀ (η : PoleModel →L[ℝ] ℝ),
            have a := compactHodgeLocalizedColumn g C A F χ η;
            have k := compactHodgeCutoffFlux g C A F χ η;
            ∃ (ha : ∀ (i : Fin 4), MeasureTheory.Integrable (a i) MeasureTheory.volume) (hk :
              MeasureTheory.Integrable k MeasureTheory.volume),
              (∀ (i : Fin 4),
                  TemperedDistribution.MemSobolev (-3) 2
                    (MeasureTheory.Lp.toTemperedDistribution (MeasureTheory.Integrable.toL1 (a i) ⋯))) ∧
                TemperedDistribution.MemSobolev (-3) 2
                    (MeasureTheory.Lp.toTemperedDistribution (MeasureTheory.Integrable.toL1 k hk)) ∧
                  ∑ i,
                      ∂_{(EuclideanSpace.basisFun (Fin 4) ℝ) i}
                        (MeasureTheory.Lp.toTemperedDistribution (MeasureTheory.Integrable.toL1 (a i) ⋯)) =
                    MeasureTheory.Lp.toTemperedDistribution (MeasureTheory.Integrable.toL1 k hk)
@CompactPoleL1WeakNegative.temperedFlux : ∀ {H : Type u_1} {M : Type u_2} [inst : TopologicalSpace H]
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
            ∀ {χ : PoleModel → ℝ},
              ContDiff ℝ (↑⊤) χ →
                tsupport χ ⊆ Metric.ball 0 R →
                  ∀ (η : PoleModel →L[ℝ] ℝ),
                    have a := compactHodgeLocalizedColumn g C A F χ η;
                    have k := compactHodgeCutoffFlux g C A F χ η;
                    ∃ (ha : ∀ (i : Fin 4), MeasureTheory.Integrable (a i) MeasureTheory.volume) (hk :
                      MeasureTheory.Integrable k MeasureTheory.volume),
                      (∀ (i : Fin 4),
                          TemperedDistribution.MemSobolev (-3) 2
                            (MeasureTheory.Lp.toTemperedDistribution (MeasureTheory.Integrable.toL1 (a i) ⋯))) ∧
                        TemperedDistribution.MemSobolev (-3) 2
                            (MeasureTheory.Lp.toTemperedDistribution (MeasureTheory.Integrable.toL1 k hk)) ∧
                          ∑ i,
                              ∂_{(EuclideanSpace.basisFun (Fin 4) ℝ) i}
                                (MeasureTheory.Lp.toTemperedDistribution (MeasureTheory.Integrable.toL1 (a i) ⋯)) =
                            MeasureTheory.Lp.toTemperedDistribution (MeasureTheory.Integrable.toL1 k hk)
@compactHodgeTemperedFlux_eq_and_zero_on_ball : ∀ {H : Type u_1} {M : Type u_2} [inst : TopologicalSpace H]
  [inst_1 : TopologicalSpace M] [inst_2 : ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H}
  [inst_3 : IsManifold I (↑⊤) M] {z : M} {g : DifferentialGeometry.SmoothRiemannianMetric I M}
  {C : SmoothPoleChart I M z} (A : M → PoleTwoForm ≃L[ℝ] PoleTwoForm →L[ℝ] ℝ) (F : M → PoleTwoForm) {χ : PoleModel → ℝ}
  {r : ℝ},
  Set.EqOn χ (fun x => 1) (Metric.ball 0 r) →
    ∀ {x : PoleModel},
      x ∈ Metric.ball 0 r →
        ∀ (η : PoleModel →L[ℝ] ℝ),
          (∀ (i : Fin 4),
              compactHodgeLocalizedColumn g C A F χ η i x = ↑(compactHodgeFlux g C A F x (EuclideanSpace.proj i) η)) ∧
            compactHodgeCutoffFlux g C A F χ η x = 0
```

## Axiom check

`#print axioms` for all five declarations returned
`[propext, Classical.choice, Quot.sound]`.
