# QAF-F10-E02 · Polar components of the measured shell

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. This fixed E packet was routed as GPT-6.2 Sol/ultra.
Actual serving settings are unavailable. Checkout
`d3fa7e63d60ac67cf512656853734559a4a3b49c`. The numerical factors and
domains come from Proposition `prop:shell` in `ball_filling.tex`,
SHA-256 `089ddc9541a3f53bdc51e43c071a80da7e3a2e41a159db921784aeb7ef478936`.
[Manuscript](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex#L45) · [Plan](../../research-plan/02_PLAN.md)

`OrdinaryCut.exteriorCoordinateCurvature_germ` proves that the curvature
of the specified exterior primitive, in the specified inverse chart, is
smooth and closed throughout the punctured chart target. The proof uses
the actual chart pullback and its differential and identifies the open
subtype inclusions by their identity differentials. The totalized
coordinate curvature is used only on that punctured target in the shell
estimates. [DyadicPolarTrace.lean](../../../../SmoothPoincare/QAF/DyadicPolarTrace.lean)

At every $s\le r\le2s$, the coordinate point $rn$ is in the target of the
same ordinary chart and lies off the cut center. The radial derivative of
$r\mapsto rn$ in direction $1$ is $n$. The angular derivative of
$j_r(n)=rn$ is $rJ$, where $J$ is the derivative of the unit-sphere
inclusion. With $\Omega=dA_e-F_0$, the two scalar traces are
$\Omega(rn)(n,rJv)$ and $\Omega(rn)(rJu,rJv)$. The Cartesian
alternating-map norm gives respective bounds $r\varepsilon\Vert Jv\Vert$
and $r^2\varepsilon\Vert Ju\Vert\Vert Jv\Vert$.
`OrdinaryCut.exists_dyadicPolarTrace_bounds_of_qualifyingShell` keeps
both the full four-dimensional premise for the same tolerance and its
strict singular-value margin. [DyadicPolarTrace.lean](../../../../SmoothPoincare/QAF/DyadicPolarTrace.lean)

The mixed scalar trace is continuous on the full closed band and is
interval-integrable on every $[s,r]$ in it. The lead's
`OrdinaryCut.exists_dyadicRadialTracePrimitive` then uses this trace and
the bounded inner primitive to check the physical ray estimate
$|a_s(n)(v)+\int_s^r p(t)(n)(v)\,dt|/r\le
\pi s\varepsilon\Vert Jv\Vert$ throughout the closed band. The separate
`OrdinaryCut.exists_dyadicGauge` gives a single smooth real gauge on the
open annulus from a supplied smooth one-form with the exact shell
curvature discrepancy. Their public types keep the same exterior
primitive and ordinary chart. [Radial estimate](../../../../SmoothPoincare/QAF/DyadicShellFilling.lean) · [Gauge](../../../../SmoothPoincare/QAF/DyadicGauge.lean)

Targeted Lake builds of `DyadicPolarTrace`, `DyadicShellFilling` and
`DyadicGauge` succeeded. Public import replay through `lake env lean --stdin`
checked the radial derivative, coordinate curvature agreement and germ,
chart membership, the two traces, continuity, interval integrability
and both bound declarations. All ten polar audits listed exactly
`[propext, Classical.choice, Quot.sound]`. The radial and gauge public
declarations were read back on the same inputs. Pins are Lean
`v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and
DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.
[Manifest](../../../../lake-manifest.json)
