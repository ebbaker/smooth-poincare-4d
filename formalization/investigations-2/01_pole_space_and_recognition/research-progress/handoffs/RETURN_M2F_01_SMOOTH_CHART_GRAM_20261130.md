# M2F-01 · Smooth physical compact-chart coefficients · Checked return

30 November 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra and bounded E routing GPT-6.2 Sol/ultra. Actual serving configuration unavailable. Input checkout `a3373c7d93f02f1e8f0157eb3654b6a0911ea83a`. [Frozen request, blob `aa7f8cc0d158292056985ab0bca5ae4f7d41041b`](REQUEST_M2F_01_SMOOTH_CHART_GRAM_20261130.md) · [Compiled Lean module, blob `bd730731213dc41fb859344a64a562965dfc9bb9`](../../../../SmoothPoincare/MasterTwo/CompactHodgeChartGram.lean)

## Physical entries on the original chart

Let `C` be the given smooth coordinate centered at `z` and `d` the original Riemannian Hodge contract. At the chart point `x` over `q = C.chart.symm x`, define `compactHodgeChartCovector C x i` to be the continuous covector obtained by composing the standard Euclidean projection with the physical manifold differential of `C.chart` at `q`. Its underlying real linear map gives the argument to `physicalPrincipalWedge`.

- `compactHodgeChartCometric d C x i j` is the physical dual metric applied to the two covectors. The proof chooses a smooth continuation of the given chart around the closed ball. The chain rule identifies the actual differentials of its coordinate functions with the stated covectors. Raising those differentials by the original smooth metric gives smooth gradients. Their physical inner product is smooth and agrees with the scalar cometric entry on the entire open ball. [Existing chart continuation](../../../../SmoothPoincare/MasterTwo/WeightedCompactWedgeTest.lean) · [Pinned gradient supplier](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Geometry/Operator/Gradient/Basic.lean)
- `compactHodgeChartNegativeGram d C x i j k l` is the physical two-form metric evaluated on the normalized negative projections of the two actual coordinate wedges. The wedges of the smooth coordinate differentials give genuine smooth two-forms with the required values. The contract supplies the smooth Hodge star from its primitive pairing hypotheses. After applying the normalized projection to the smooth forms, the metric pairs their local bundle coordinates smoothly. The pointwise identities retain the `√2 / 2` normalization and the contract's specified orientation. [Original metric, wedge and star contract](../../../../SmoothPoincare/MasterTwo/MetricHodgeBundle.lean)

Composition with the given inverse chart and equality on a neighborhood yield `contDiffAt_compactHodgeChartCometric d C hR hx i j` and `contDiffAt_compactHodgeChartNegativeGram d C hR hx i j k l`. They require `hR : closedBall 0 R ⊆ C.chart.target` and `hx : x ∈ ball 0 R` for arbitrary `R` and `x`, on a Hausdorff, sigma-compact, boundaryless smooth manifold. The chart center falls within the result whenever `R > 0`. The statements concern scalar pairings formed in the actual fibre. The varying-direction calculation, inverse matrix, compact derivative bounds and integration are owned by the lead.

## Pinned package and public type checks

`lake build +SmoothPoincare.MasterTwo.CompactHodgeChartGram`
passed with 9700 jobs using Lean `4.35.0-rc3` at
`470d5ce1400764999581fd26d5d72b00d990b0f4`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The temporary direct-import
audit ran `#check` and `#print axioms` on all five public names listed
above. Both smoothness declarations elaborate to `ContDiffAt ℝ ∞` of
the indicated scalar coefficient in the fixed model. All five declarations
use only `propext`, `Classical.choice` and `Quot.sound`.
