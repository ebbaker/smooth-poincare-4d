# M2F-01 · Signed complementary chart rows · Checked return

30 November 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra and bounded E routing GPT-6.2 Sol/ultra. Actual serving configuration unavailable. Input checkout `a3373c7d93f02f1e8f0157eb3654b6a0911ea83a`. [Frozen request, blob `490793cd5e0ba0d80b20361bf3734ef60f00275a`](REQUEST_M2F_01_SIGNED_CHART_ROWS_20261130.md) · [Lean module, blob `a9352df3281ef2952056f20870e00cf4516d4c81`](../../../../SmoothPoincare/MasterTwo/CompactHodgeSignedChartRows.lean)

## Coordinate identity with the original orientation

`compactHodgeSignedChartRows d C hx ε hsign F` applies to any field at any
point `x` of the chart target. Its premise equates the measured compact
Jacobian to `ε` times the coefficient of the original signed top form in
the inverse chart frame. The six Jacobian-weighted wedge rows, with first
and second test covectors taken in the increasing coordinate order, equal
`ε` times the flat Cartesian star of the six corresponding coefficients
of the pullback of the original field by the inverse chart differential.

On the chart target, the composition of the chart and its inverse agrees
with the identity on a neighborhood. The chain rule makes the composition
of the two differentials the identity, so the forward differential is the
inverse of the linear equivalence supplied by the inverse chart. The
elementary Cartesian wedge test pulls back by the forward differential to
the two actual wedge covectors. The physical wedge times the signed top
coefficient is the flat top wedge in these coordinates. The elementary
wedge coordinates and the signed complementary-slot identity give the
required Cartesian star, and the measured Jacobian premise supplies the
factor `ε`. [Physical signed wedge and coordinate slots](../../../../SmoothPoincare/MasterTwo/WeightedNegativeFrameGram.lean)

`compactHodgeFlux_swap g C A F x ξ η` also proves the sign reversal
under swapping test covectors for every allowed pairing `A` and every
field. This uses the alternating determinant formula before the physical
pairing and subsequent multiplication by the original Jacobian.

## Pinned package and public type checks

`lake build +SmoothPoincare.MasterTwo.CompactHodgeSignedChartRows` passed
with 9699 jobs under Lean `4.35.0-rc3` at
`470d5ce1400764999581fd26d5d72b00d990b0f4`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The direct-import
`#check` and `#print axioms` audit passed for both public declarations.
Each uses only `propext`, `Classical.choice` and `Quot.sound`.
