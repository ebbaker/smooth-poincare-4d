# M2F-01-E04 · Remainder estimate and uniqueness of the principal coefficient

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. This bounded E packet fixes the input, method and
statement. The request specifies Sol 6.2 at ultra effort. Actual serving
model and effort are unavailable. Baseline `be008c4eaaf8a5f3951d28c637f783f69ef3fef0`.
Pinned Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`,
and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.
[Fixed request](REQUEST_M2F_01_PRINCIPAL_REMAINDER_20261129.md) ·
[Principal-part input](../../../../SmoothPoincare/MasterTwo/PolePrincipalPart.lean) ·
[Lean proof](../../../../SmoothPoincare/MasterTwo/PolePrincipalRemainder.lean)

## Order-zero comparison

For the real covariant coordinate two-form `β`, use its pullback along the
actual `fderiv ℝ poleInversion y` in both slots. If the difference between
`A y` and that pullback is `O(‖y‖⁻²)` on the deleted neighborhood of
coordinate zero, multiplication by `‖y‖⁴` makes the error `O(‖y‖²)` on
that filter. The latter tends to zero. The inverse power cancellation
uses eventual nonvanishing of the coordinate radius.

Taking `j = 0` in `PoleRemainderBounds R` and using the pinned
`norm_iteratedFDeriv_zero` identifies the zeroth multilinear operator
norm with the norm of `R y`. The eventual expansion makes this remainder
equal to `A` minus the actual inversion pullback. The first comparison
therefore applies with the original coordinate zero and coefficient.
The identity chart specialization of `polePrincipalPart_changeChart`
uses dilation one and the identity derivative to identify any two
supplied coefficients of the same field.

The proof supplies the order-zero premise for the marked comparison when
the stated expansion is given. Weighted construction, exhaustion and the
derivative estimates for a solution still require their separate
arguments. [Pole expansion](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex)

## Public declarations

All names are in `SmoothPoincare.MasterTwo`. The filter below is
`𝓝[≠] (0 : PoleModel)` and the inversion pullback is the operation
displayed above.

| Declaration | Checked statement |
| --- | --- |
| `hasPolePrincipalPart_of_bigO` | `HasPolePrincipalPart A β` from the Big-O bound for `A` minus the inversion pullback of `β` by `y ↦ (‖y‖ ^ 2)⁻¹` |
| `PoleRemainderBounds.zero_order` | `R =O[𝓝[≠] (0 : PoleModel)] (fun y => (‖y‖ ^ 2)⁻¹)` from `PoleRemainderBounds R` for any real normed-space target |
| `hasPolePrincipalPart_of_remainder` | `HasPolePrincipalPart A β` from `PoleRemainderBounds R` and the eventual equality of `A` with the inversion pullback of `β` plus `R` |
| `HasPolePrincipalPart.unique` | `β = γ` from `HasPolePrincipalPart A β` and `HasPolePrincipalPart A γ` |

## Verification

`lake build SmoothPoincare.MasterTwo.PolePrincipalRemainder` completed
cleanly in 3,379 jobs. A scratch import ran `#check` and `#print axioms`
on all four declarations. Each reported `propext`, `Classical.choice`,
and `Quot.sound`. Input module SHA-256
`d8dd5eb4b2debd344c389e05a120534e95ae092dccef382adc5d5231352ea4d4`.
Output module SHA-256
`702b4fe7d2caf5a6aae654f1f3929cfdaa5087831f0e79422cb6af6ce9994f43`.
