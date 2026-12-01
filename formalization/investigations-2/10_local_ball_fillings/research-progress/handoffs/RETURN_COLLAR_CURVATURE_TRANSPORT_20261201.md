# QAF-F10-E03d · Curvature along the backward collar flow

1 December 2026 (America/New_York). Prepared for Edward B. Baker III
with OpenAI Codex assistance. The fixed execution packet was routed as
GPT-6.2 Sol/ultra. Actual serving metadata is unavailable. Checkout
`e44375e3bdc378bc534a2daac6aba6292cf1b181`, manuscript blob
`4a3643f7b428e49e70e662b4ac0bc6f01343a342`. This packet covers the
transport step of `lem:ball-match`, lines 131–143.
[Request](REQUEST_MOSER_TRANSPORT_20261201.md) · [Manuscript](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex#L131)

`SmoothPoincare.QAF.curvature_eq_pullback_timeDependentFlow` uses
the actual global `Diffeomorph.timeDependentFlow X hX hXc` of a smooth
compactly supported field $X$. For $s,d,a>0$, the Cartesian inputs
$F_c,F_e,\Theta$ are smooth on $|\|x\|-s|<2d$ and satisfy
$d F_c=0$ and $d\Theta=F_e-F_c$ there. The hypotheses give
$\iota_{X_t}((1-t)F_c+tF_e)=-\Theta$ on the $d$-band for $0\le t\le1$.
Every trajectory from time $1$ with value $y$ in $|\|y\|-s|<a$ stays
in that $d$-band for $0\le t\le1$. The conclusion at every such $y$ is
$$
F_e(y)=F_c(\psi_{1\to0}(y))\circ
   \bigl(D\psi_{1\to0}(y),D\psi_{1\to0}(y)\bigr).
$$
The equality is of real continuous alternating maps in the original
Euclidean coordinates.
[Lean source](../../../../SmoothPoincare/QAF/CollarCurvatureTransport.lean)

The proof constructs the closed spacetime form $F_c+d(t\Theta)$ on the
open $2d$-band times the real time axis. The differential of
$(y,t)\mapsto(\psi_{1\to t}(y),t)$ sends the time vector to $(X_t,1)$
and the spatial vector $v$ to $(D\psi_{1\to t}(y)v,0)$. The mixed
coefficient of the pulled-back form cancels by the contraction equation
throughout the open terminal band. At each fixed time this gives a spatial
germ equal to zero, so closedness and
`hasDerivAt_cylinderHorizontal_of_closed` give zero time derivative
of its horizontal coefficient. Constancy on the closed time interval
gives the equality between the identity slice at time $1$ and the
backward-flow slice at time $0$.

From `formalization/`, `lake build +SmoothPoincare.QAF.CollarCurvatureTransport`
and a separate `lake env lean --stdin` public import succeeded. The
import replay ran `#check`, `#print`, and `#print axioms`, then used
`Diffeomorph.timeDependentFlow_symm` to recover the inverse of the forward
flow and checked evaluation on two arbitrary Cartesian vectors. Both
axiom outputs listed exactly `[propext, Classical.choice, Quot.sound]`.
The pins are Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.
[Manifest](../../../../lake-manifest.json)

The consuming proof supplies the global compactly supported field, its
contraction equation and the uniform trajectory trapping hypothesis. It
then applies curvature naturality to the actual cap primitive on the
terminal band before the relative gauge construction.
