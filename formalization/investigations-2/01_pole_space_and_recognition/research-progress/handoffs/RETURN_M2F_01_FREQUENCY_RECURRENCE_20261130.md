# M2F-01 · Frequency recurrence for the original compact Hodge rows · Checked return

30 November 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra and bounded E routing GPT-6.2 Sol/ultra. Actual serving configuration unavailable. Input checkout `a3373c7d93f02f1e8f0157eb3654b6a0911ea83a`. [Frozen request, blob `5ff8164b430875d29d1a050bcdf9835b76eb8677`](REQUEST_M2F_01_FREQUENCY_RECURRENCE_20261130.md) · [Lean module, blob `2c7a9c1654fad771e8b8393cbb10ca582468cf3c`](../../../../SmoothPoincare/MasterTwo/CompactHodgeFrequencyRecurrence.lean)

## Exact recurrence

`CompactPoleL1WeakNegative.fourierRecurrence h C hR a ha hsa θ hθ r i j hb hc`
takes the original compact weak negative field, a smooth scalar test amplitude
supported inside the open chart ball, an arbitrary real radius `r` and a unit
Euclidean direction `θ`. For the fixed target row `(i,j)`, it multiplies
the starting amplitude by the checked physical test amplitude to obtain
`b m`. The next amplitude `c m n` evaluates the spatial differential of
`b m` on the (n)th Euclidean basis vector. The right-hand side tests
the row `(n,m)` with `c m n`. With `U` denoting the complexified
Jacobian-weighted original coordinate wedge flux, the result is
```math
(2\pi i)\,r\,\widehat U(a,i,j)(r\theta)
  = \sum_m\sum_n \widehat U(c_{mn},n,m)(r\theta).
```

The compact change of variables puts the original negative-star
equation on the open ball almost everywhere for the chart Lebesgue
measure. There the physical pointwise row inverse reconstructs the
target. Outside the ball the support condition makes both sides of
this reconstruction zero. The real-linearity of the first flux slot
incorporates the exact factor `r`, including `r = 0`. The finite
sum has integrable terms, so Fourier transformation preserves the
decomposition. Apply the actual localized oscillatory identity to each
`b m`, expand its differential in the four constant Euclidean
covectors, and Fourier transform the resulting finite sum. [Physical inverse amplitude](../../../../SmoothPoincare/MasterTwo/CompactHodgePhysicalAmplitude.lean) · [Localized Fourier equation](../../../../SmoothPoincare/MasterTwo/CompactHodgeOscillatory.lean) · [Finite Fourier sum](../../../../SmoothPoincare/MasterTwo/CompactHodgeNestedEstimate.lean)

The statement explicitly takes smoothness and support of `b m` and
`c m n` at the fixed direction as hypotheses. The induction, uniform
estimates in the direction and regularity of the weak field are separate
steps in the owning investigation.

## Pinned package and public type checks

`lake build +SmoothPoincare.MasterTwo.CompactHodgeFrequencyRecurrence`
passed with 9714 jobs under Lean `4.35.0-rc3` at
`470d5ce1400764999581fd26d5d72b00d990b0f4`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The temporary direct-import
`#check` and `#print axioms` audit confirmed the displayed frequency,
row order, derivatives and cutoff hypotheses. The declaration uses
only `propext`, `Classical.choice` and `Quot.sound`.
