# M2F-01-E01 · Conformal invariance of the marked growth space

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The bounded E packet fixes the input, method and
statement. The request specifies Sol 6.2 at ultra effort. Actual serving
model and effort are unavailable. Baseline `be008c4eaaf8a5f3951d28c637f783f69ef3fef0`.
Pinned Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`
and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.
[Fixed request](REQUEST_M2F_01_CONFORMAL_GROWTH_20261129.md) ·
[Marked space](../../../../SmoothPoincare/MasterTwo/MarkedPoleSpace.lean) ·
[Conformal contract](../../../../SmoothPoincare/MasterTwo/ConformalHodgeContract.lean) ·
[Lean proof](../../../../SmoothPoincare/MasterTwo/ConformalPoleSpace.lean)

## Growth comparison

Let `g'` be the actual `conformalMetricOfContDiff g f hf` and let `K`
be the compact maximum of `|f|`. A `g'`-orthonormal tangent frame `e`
becomes `g`-orthonormal after multiplication by `exp (f x)`. Continuous
alternating bilinearity multiplies each of its six increasing components
by `exp (2*f x)`. Taking the Euclidean component norm gives a bound by
`exp (2*K)` for the ratio used to pass from the original norm to the
new norm. All evaluations use the same form `α` on `poleOpen p`.

The tangent quadratic forms satisfy `g' ≤ exp (2*K) g`. The pinned
`edistOf_le_of_quad` bounds the ambient length distance by `exp K`
times the original ambient length distance. The extended distances are
finite by `riemannianEDistOf_ne_top` using preconnectedness. Their real
values are positive off the diagonal by the pinned metric topology and
Hausdorffness. Raising the length inequality to the fourth power and
inverting bounds the original quartic weight by `(exp K)^4` times the
new one. An original growth constant `C` therefore gives the constant
`exp (2*K) * C * (exp K)^4` on the same deleted neighborhood, uniformly
over the new orthonormal frames. The reverse implication applies the
same argument to `g'` and `-f`. The pinned formula for the tangent
inner product proves that the second change recovers `g`, so this
direction also uses the pinned length comparison on the original
ambient manifold.

Closedness is the identical equation on `poleOpen p`. The finite
conformal form-star comparison gives identical self-duality conditions
at every point of that puncture. The resulting equality is a submodule
equality, including the zero form and every smooth form satisfying the
growth condition. The supplied-compatible version uses the geometric
contract's identification of the specified transformed original
scale and its scale-field uniqueness.

## Public declarations

All names are in `SmoothPoincare.MasterTwo`.

| Declaration | Checked statement |
| --- | --- |
| `poleFormComponents_smul_frame` | `poleFormComponents (fun i => c • e i) α = c ^ 2 • poleFormComponents e α` for any real `c`, four-frame `e`, and covariant two-form `α` |
| `hasQuarticPoleGrowth_conformal_iff` | `HasQuarticPoleGrowth I (conformalMetricOfContDiff g f hf) p α ↔ HasQuarticPoleGrowth I g p α` |
| `poleSpace_conformal` | `poleSpace I (d.conformal I f hf) = poleSpace I d` |
| `poleSpace_conformal_of_compatible` | `poleSpace I e = poleSpace I d` for `e : RiemannianHodgeContract I (conformalMetricOfContDiff g f hf) (conformalTopForm I ν f hf) p s'` |

The growth equivalence uses the real four-dimensional smooth manifold
model with `[T2Space M]`, `[CompactSpace M]` and `[PreconnectedSpace M]`.
The marked point supplies nonemptiness. The two space equalities also
use `[I.Boundaryless]` for the exterior derivative in `poleSpace`.
This proof addresses the full, previously defined growth submodule.
Weighted existence and exhaustion, asymptotic coefficient comparison,
and smooth recognition require their separate arguments. [Pole proposition](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex)

## Verification

`lake build SmoothPoincare.MasterTwo.ConformalPoleSpace` completed
cleanly in 3,792 jobs. A scratch import checked all four public types
and audited their axioms. Each uses only `propext`, `Classical.choice`,
and `Quot.sound`. Module SHA-256
`80848ab00b91cdbbeb1c76bdea710f5f1da1959cb89322308b7552577c35628f`.
