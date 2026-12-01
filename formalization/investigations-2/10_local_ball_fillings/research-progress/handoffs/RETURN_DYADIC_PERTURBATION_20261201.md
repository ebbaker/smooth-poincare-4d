# QAF-F10-E02 dyadic perturbation return

Prepared for Edward B. Baker III on 1 December 2026 (America/New_York) with
OpenAI Codex assistance. The helper was routed to `gpt-6.2-sol` at ultra
effort. Input checkout `d3fa7e6`, Lean `leanprover/lean4:v4.35.0-rc3`,
mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The input manuscript is
`prop:shell` in `ball_filling.tex`, Git blob
`4a3643f7b428e49e70e662b4ac0bc6f01343a342`.
[Module](../../../../SmoothPoincare/QAF/DyadicPerturbation.lean) ·
[Manuscript](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex)

## Verified

- `dyadicAngularRadial_bound` proves
  \((\pi s^2+(r^2-s^2)/2)/r\le\pi s\) for \(0<s\le r\le 2s\), including
  both endpoints.
- `minSkewSingularValue_sub_le` lower-bounds the minimum contraction norm
  of \(G\) by that of \(F_0\) minus \(\lVert G-F_0\rVert\). The proof uses
  the isometric currying of alternating forms and the attained minimum on
  the unit sphere.
- `orientedSquare_pos_of_norm_sub_lt` proves that
  \(0<F_0^2\) and \(\lVert G-F_0\rVert<m(F_0)\) imply \(0<G^2\)
  in the positive ordinary chart. In the ordered Cartesian frame, the
  actual contraction matrix has determinant
  \((\operatorname{orientedSquare}(F)/2)^2\). The segment from \(F_0\) to
  \(G\) stays nonsingular, and continuity preserves its orientation sign.
- `oneFormWedge_norm_le` proves the comass estimate
  \(\lVert d\chi\wedge a\rVert\le\lVert d\chi\rVert\lVert a\rVert\)
  for the pinned shuffle wedge of actual one-forms. It uses its
  two-slot evaluation, orthogonal projection in the real Riesz dual and
  Bessel's inequality on the resulting orthonormal pair.
- `orientedSquare_pos_of_dyadicCutoff` retains the full correction
  \(F_0+\chi\Omega+d\chi\wedge a\). Under \(0\le\chi\le1\),
  \(\lVert\Omega\rVert\le\varepsilon\),
  \(\lVert d\chi\rVert\le2/s\), and \(\lVert a\rVert\le\pi s\varepsilon\),
  it applies the strict \((1+2\pi)\varepsilon<m(F_0)\) margin to that form.

## Replay and scope

`lake build +SmoothPoincare.QAF.DyadicPerturbation` succeeded from
`formalization/`. A temporary module replayed all five `#check` and
`#print axioms` commands with `lake env lean`. Each declaration uses
exactly `[propext, Classical.choice, Quot.sound]`.

## Smooth cutoff

`dyadicCutoff hs`, for \(s>0\), is the integral from \(s\) to the given radius
of a smooth bump centered at \(3s/2\), normalized by the total mass on
\([s,2s]\). The bump has inner radius \(s/4\) and outer radius \(3s/8\).
It equals one on the inner interval, which gives mass at least \(s/2\).
The resulting function is smooth and nondecreasing, has values in \([0,1]\),
equals zero for \(r\le9s/8\), and equals one for \(r\ge15s/8\). Thus the
two prescribed cut radii lie in the interiors of the respective plateaus.
Its derivative is the normalized bump and has absolute value at most
\(2/s\) at every real radius.
[Cutoff module](../../../../SmoothPoincare/QAF/DyadicCutoff.lean)

`lake build +SmoothPoincare.QAF.DyadicCutoff` succeeded. A separate
`lake env lean` audit checked the cutoff definition and all six public
theorems. Each theorem uses exactly
`[propext, Classical.choice, Quot.sound]`.

These modules supply the smooth scalar cutoff, the radial scalar estimate,
and pointwise preservation of the positive square once the angular
primitive bound is supplied. The curvature of the assembled replacement,
its full-shell gauge and agreement as a one-form, and the quantitative
lower bound on square density remain separate obligations for the full filling.
