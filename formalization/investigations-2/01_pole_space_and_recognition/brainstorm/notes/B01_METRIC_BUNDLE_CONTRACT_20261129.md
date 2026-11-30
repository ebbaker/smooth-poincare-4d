# B01 · Actual metric and alternating-bundle contract

29 November 2026 (America/New_York), prepared for Edward B. Baker III with
OpenAI Codex assistance. Selected lead preserved; actual serving model/effort
unavailable. Input baseline `85c17134fcae03c981d31955dcdd28e75a893079`; pins and
manuscript hash in [intake](../../../numerics/NORMALIZED_INTAKE_20261129.json).
This is a B representation decision followed by bounded E integration. The
[reviewed covariant decision](B01_COVARIANT_HODGE_BRIDGE_20261129.md) remains in force.

## Fixed geometric objects

Use the existing `DifferentialGeometry.SmoothRiemannianMetric I M`, an actual
smooth positive-definite tangent-bundle metric, and the existing
`DifferentialGeometry.DifferentialForm I M 2`, the entire space of smooth
sections of the continuous alternating tangent bundle. Let ν be the specified
smooth unit top form encoding an orientation. An application must identify
its sign with the original orientation; this contract has no independent
Lean Orientation object or theorem supplying that comparison. Do not infer
orientation from an arbitrary sign choice after the fact. The fibre scale at
each x must have dual metric

    B_x(a,b) = g_x(sharp_g(a), sharp_g(b))

and its inverse top-volume functional at 1 must be exactly ν_x under the
canonical covariant bridge. Thus `volume_unit` is the unit normalization for
that same form, and the top functional is evaluation relative to ν, not ν
itself. At the original marked p retain the original scale by exact equality.
No different pole, rescaled metric or substitute top form is introduced.

## Primitive smoothness contract and bounded execution

For the canonical actual two-form bundle trivialization e centred at each x₀, form the local
bilinear operators G_x and W_x by pulling both slots of the induced exterior
metric and the wedge-volume pairing back through e.symmL. The star's local
matrix is G_x^{-1} W_x. The earlier defining Hodge identity proves this
formula. The independently assigned inverse packet proves smoothness from
smoothness of these primitive operators and invertibility of G_x.

The bounded lead implementation will prove this coordinate identity and
construct a linear operation on **all actual smooth differential two-forms**
when the primitive G/W chart smoothness obligations are supplied. It will
retain the metric/top-form/pole matching equations in a separate typed
geometric contract. Neither a smooth-star field nor the desired global pole
space theorem is admitted as an input. No claim of automatic construction
from an arbitrary g is made until the G/W supplier obligations have been
proved from that g and ν in the actual bundle atlas.

The pinned `Geometry/Metric/Duality.lean` defines `metricSharp` from the
inverse metric-flat linear equivalence. `TensorInner/Cotangent/InverseMetricField.lean`
proves cometric smoothness on covector sections; this is useful evidence for
the G supplier, not yet the complete alternating-degree-two coordinate theorem.
`Tensor/Exterior/Defs.lean` supplies actual form sections and wedge products.
The project `CovariantExteriorBridge.lean` has determinant normalization with
no factorial. The remaining W supplier must check its identification against
the continuous wedge convention explicitly. These are exact library-source
inspections, not a new literature import.

Own new `MetricHodgeBundle.lean` and this decision; helpers own only their
frozen new modules. Completion: precise public types, no sorry/project axioms,
local build, non-author mathematical review, full public audit and blueprint.
Escalate any need to assume star smoothness, alter ν/p/g, or identify a formal
local family with the geometric metric without the matching equations.

## Boundary

Smoothness in x for a specified smooth metric is different from smoothness
on an infinite-dimensional space of metrics. The inverse lemma permits
additional finite-dimensional parameters, but no metric-space calculus is
claimed. Conformal invariance, the coefficient factor exp(4f(p)), positive
normal charts, weighted existence/exhaustion (A1), global recognition (A2)
and the universal zero-free existence assertion Z remain separate.
