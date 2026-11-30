# M2F-01 · Original physical inverse amplitudes · Checked return

30 November 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra and bounded E routing GPT-6.2 Sol/ultra. Actual serving configuration unavailable. Input checkout `a3373c7d93f02f1e8f0157eb3654b6a0911ea83a`. [Frozen request, blob `2b3be39f52fcc85fb6fd0c20d78c6b37f3f2cd1c`](REQUEST_M2F_01_PHYSICAL_AMPLITUDE_20261130.md) · [Lean module, blob `23d5a133c9f1b40468bf9708197ed613a18430a6`](../../../../SmoothPoincare/MasterTwo/CompactHodgePhysicalAmplitude.lean)

## Physical coefficients and pointwise equation

The definition `compactHodgePhysicalAmplitude d C i j m` uses the
original chart cometric for its matrix and the physical normalized
negative Gram for its numerator. Its arguments are the spatial point
and the Euclidean direction in the order `(x, θ)`.

`compactHodgePhysicalAmplitude_contDiffAt d C hR hx hθ i j m`
proves joint smoothness at every point of the open chart ball and
every unit direction. The actual cotangent coframe gives an invertible
cometric, and the Rayleigh denominator is the positive physical
squared length of the pulled-back nonzero direction. The proof uses
joint differentiation of the inverse matrix and the quotient through
the checked symbol amplitude. [Physical Gram](../../../../SmoothPoincare/MasterTwo/CompactHodgeChartGram.lean) · [Joint symbol amplitude](../../../../SmoothPoincare/MasterTwo/CompactHodgeSymbolAmplitude.lean)

`compactHodgePhysicalAmplitude_flux d C hx hθ i j hF` proves the
exact reconstruction of the target coordinate wedge flux using the
four rows with first covector `innerSL ℝ θ` and second covector the
(m)th coordinate projection. Here `hx` belongs to the chart target
and `hF` is the actual pointwise negative star equation for the same
field. The pullback of the Euclidean inner product covector has
coordinates `θ n` in the physical coframe. The common original
Riemannian chart density multiplies both sides of the fibre
reconstruction. The identity uses only the field's pointwise
chirality. [Coframe and signed fibre reconstruction](../../../../SmoothPoincare/MasterTwo/CompactHodgeCoframe.lean)

## Pinned package and public type checks

`lake build +SmoothPoincare.MasterTwo.CompactHodgePhysicalAmplitude`
passed with 9711 jobs under Lean `4.35.0-rc3` at
`470d5ce1400764999581fd26d5d72b00d990b0f4`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. Direct import,
`#check` and `#print axioms` passed for all three public names.
Each uses only `propext`, `Classical.choice` and `Quot.sound`.
