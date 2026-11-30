# M2F-01 · Pointwise field synthesis from the original compact rows · Checked return

30 November 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra and bounded E routing GPT-6.2 Sol/ultra. Actual serving configuration unavailable. Input checkout `a3373c7d93f02f1e8f0157eb3654b6a0911ea83a`. [Frozen request, blob `089f4360c55155faa5a464cb3ea7ad365112915c`](REQUEST_M2F_01_FIELD_FROM_ROWS_20261130.md) · [Lean module, blob `40e397d853593577bf07afb3fbe10210179c77ba`](../../../../SmoothPoincare/MasterTwo/CompactHodgeFieldFromRows.lean)

## Signed synthesis in the physical fibre

`PoleFibreScale.compactHodgeField_eq_rows` fixes any physical cotangent coframe,
any nonzero real frequency covector and a two-form in the actual negative
fibre. Write `G` for the coframe cometric matrix and `f` for the four signed
wedge measurements. The metric dual of the row has coordinates
`G⁻¹.mulVec f`, since applying the physical cometric to its basis expansion
gives the original row. The normalized negative symbol on this dual equals
the field multiplied by `-√2 / 2 * t.dualMetric ξ ξ`. The scalar is nonzero
by positivity of the cometric. Expanding the normalized negative symbol
in the coframe proves the claimed finite synthesis. [Physical symbol square](../../../../SmoothPoincare/MasterTwo/CompactHodgeFluxSquare.lean) · [Coframe invertibility](../../../../SmoothPoincare/MasterTwo/CompactHodgeRowInverse.lean)

`compactHodgeChartFieldFromRows_eq d C hx hF` applies the formula to the
pulled-back zeroth coordinate covector and the signed fluxes measured against
each of the four coordinate covectors. `compactHodgeChartFieldFromRows`
divides each measured row by the original chart Jacobian before taking the
metric dual. The Jacobian is positive on the chart target, and the pointwise
formula returns the identical value of the original field at the inverse
chart point using only its negative-star condition there.

## Smooth sections and the three-dimensional fibre

`exists_smooth_compactHodgeChartNegativeSections d C hR` supplies smooth
two-form sections on the original manifold agreeing with
`compactHodgeChartNegativeSection d C x k` over the full closed ball.
It differentiates the continued original coordinates, wedges with the
zeroth coordinate differential and applies the contract's smooth normalized
negative projection. The self-wedge column vanishes. The other three
columns span by the field synthesis and hence form a basis by the known
rank of the negative fibre. This yields
`PoleFibreScale.compactHodge_negativeBasis` and
`compactHodgeChartNegativeSection_basis`. The smooth sections give the
basis functions used in a local reconstruction. Smoothness or closedness of
a reconstructed weak field still requires the corresponding regularity
and differential steps. [Physical Hodge bundle contract](../../../../SmoothPoincare/MasterTwo/MetricHodgeBundle.lean)

## Pinned package and public type checks

`lake build +SmoothPoincare.MasterTwo.CompactHodgeFieldFromRows` passed
with 9709 jobs under Lean `4.35.0-rc3` at
`470d5ce1400764999581fd26d5d72b00d990b0f4`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The direct-import
`#check` and `#print axioms` audit passed for the seven public
declarations. Each uses only `propext`, `Classical.choice` and
`Quot.sound`.
