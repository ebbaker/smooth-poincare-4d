# QAF-F10-E03e · Marked pasting with arbitrary collar width

Prepared for Edward B. Baker III on 1 December 2026 (America/New_York) with
OpenAI Codex assistance. The fixed E packet requested GPT-6.2 Sol/ultra.
Actual serving model and effort are unavailable to this helper. Input checkout
`e44375e3bdc378bc534a2daac6aba6292cf1b181`, Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. Source is `lem:ball-match` in
`ball_filling.tex`, Git blob `4a3643f7b428e49e70e662b4ac0bc6f01343a342`.
[Frozen request](REQUEST_COLLAR_MARKED_PASTING_20261201.md) ·
[Lean module](../../../../SmoothPoincare/QAF/DyadicMarkedCap.lean) ·
[Source](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex)

## Checked descent theorem

`OrdinaryCut.exists_localBallReplacement_of_cartesianCap` fixes the original
positive chart at the ordinary puncture and the given marked exterior $E$.
It assumes $s>0$, $0<b<s$, and that the closed coordinate $s$-ball lies in
`C.freeChart`. It takes a smooth one-form $A$ on the open ball of radius $s$
with positive oriented square everywhere and literal agreement with the
inverse-chart pullback of $E$ on $s-b<\lVert x\rVert<s$. The retained open
is the twice-punctured exterior minus the chart image of the closed ball
of radius $s-b/2$. That image is compact, lies in the cap, and misses the
held end. The retained open contains the rim and every point beyond it,
including points outside the chart.

The result supplies `R : LocalBallReplacement C s E`, the smooth coordinate
map `φ` of its cap, the pointwise identification of `φ` with the original
chart, and equality of `R.primitive` with the pullback of $A$ by `φ`. It
also supplies the explicit chartwise equality on the overlap: composing
the covector $A(\phi(x))$ with the derivative of the original chart gives
the value of the given $E$ at $x$. This is the identity used for pasting.
The frame comparison transports positive curvature square through the
original positive chart. Pasting yields a marked form with both
restrictions and equality to $E$ everywhere outside the open $s$-ball.
The identification on the cap retains a prescribed germ of $A$ at zero.
[Pasting contract](../../../../SmoothPoincare/QAF/FillingApplication.lean)

The arbitrary-width and dyadic constructions share the marked chart descent
and overlap proofs. The dyadic entry uses its existing cap radius $2s$ and
retained radius $31s/16$. E03e consumes an already matched positive cap. The
remaining implication from one-sphere tangential equality is the construction
of the transported cap with full curvature agreement on a two-sided band,
which then supplies the gauge input.

## Replay

`lake build +SmoothPoincare.QAF.DyadicShellReduction` succeeded, including
the existing dyadic cap and its applications. A separate `lake env lean`
import checked the new statement and its use with `LocalBallReplacement.paste`,
composing the cap restriction into the actual pullback and obtaining equality
to the given exterior outside the open ball. The replay printed the public
types and proof and returned `[propext, Classical.choice, Quot.sound]` for
`cartesianCapBall`, `OrdinaryCut.exists_localBallReplacement_of_cartesianCap`,
`DyadicCartesianCap.toLocalBallReplacement` and
`OrdinaryCut.exists_positiveFilling_of_dyadicShell`. The existing
`02_QAF_CARTESIAN_ANNULUS_REPLAY_20261201.lean` also succeeded.
