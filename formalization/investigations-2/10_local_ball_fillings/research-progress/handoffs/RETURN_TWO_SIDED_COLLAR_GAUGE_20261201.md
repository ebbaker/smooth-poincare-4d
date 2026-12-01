# QAF-F10-E03c · Gauge on the two-sided collar

Prepared for Edward B. Baker III on 1 December 2026 (America/New_York) with
OpenAI Codex assistance. The fixed E packet requested GPT-6.2 Sol/ultra.
Actual serving model and effort are unavailable to this helper. Input checkout
`e44375e3bdc378bc534a2daac6aba6292cf1b181`, Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. Source is `lem:ball-match` in
`ball_filling.tex`, Git blob `4a3643f7b428e49e70e662b4ac0bc6f01343a342`.
[Frozen request](REQUEST_TWO_SIDED_COLLAR_20261201.md) ·
[Lean module](../../../../SmoothPoincare/QAF/CollarGauge.lean) ·
[Source](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex)

## Single-valued gauge

`collarOpen s a` is the open subset of the original Euclidean four-chart
defined by $s-a<\lVert x\rVert<s+a$. For $0<a<s$ the rescaling by $1/(s+a)$
identifies it with the annulus of radii $(s-a)/(s+a)$ and $1$. The pinned
annulus theorem gives simple connectivity from that of the unit $S^3$.
`exists_twoSidedCollarGauge` takes smooth real one-forms $A,E$ on this whole
open band and the equality $dA=dE$ as full two-forms. It returns a single
smooth real function $f$ on the whole band such that $E=A+df$. The degree-one
exactness step is `exists_function_primitive_of_simplyConnected` on the
boundaryless annulus applied to the closed difference $E-A$.
[Exactness interface](../../../../SmoothPoincare/MasterTwo/PuncturedDegreeOnePrimitive.lean)

## Localized correction

`exists_twoSidedCollarGaugeReplacement` takes the transported cap $A$ and the
given exterior $E$ on open Cartesian sets $U,V$, both containing the whole
open band. Its curvature premise is pointwise agreement of the full
Cartesian two-forms after the ordinary open inclusions. Multiply the gauge
by a smooth bump in $r=\lVert x\rVert$ with inner radius $a/2$ and outer
radius $3a/4$ about $r=s$. The product extends smoothly by zero over the
full Cartesian chart. Restrict the product to $U$ and add its differential
to $A$. The resulting $A'$ is smooth on $U$ and satisfies

- $dA'=dA$ on all of $U$, so any positive curvature square of the
  transported cap in the original orientation is preserved.
- $A'=A$ at every point of $U$ with $\lVert x\rVert<s-a$. For a cap on a
  neighborhood of the closed $s$-ball, this is equality on an open
  neighborhood of the center.
- $A'=E$ as full covectors on the open two-sided band
  $s-a/2<\lVert x\rVert<s+a/2$. The theorem uses the supplied $E$ directly.

The remaining implication in `lem:ball-match` is upstream of E03c.
The transported cap must be constructed from the original cap and the
exterior under equality of just their tangential traces at the cut,
with full curvature agreement on an open band and preservation of the
original cap's center germ.

## Replay

`lake build +SmoothPoincare.QAF.CollarGauge` succeeded. A separate
`lake env lean` import checked `collarOpen`, `collarOpen_mono`,
`collarOpen_simplyConnected`, `exists_twoSidedCollarGauge` and
`exists_twoSidedCollarGaugeReplacement`. Each `#print axioms` returned
`[propext, Classical.choice, Quot.sound]`. The import also replayed equality
as equality of the two restricted smooth forms on `collarOpen s (a / 2)`.
