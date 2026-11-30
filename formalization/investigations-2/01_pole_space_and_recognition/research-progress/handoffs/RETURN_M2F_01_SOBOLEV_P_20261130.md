# M2F-01-E03-P · Primal cutoff Stokes on the marked puncture

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen request specifies GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Input checkout `2369602547e459b0f671792466ac364995da1868`. [Frozen request](REQUEST_M2F_01_SOBOLEV_ADJOINT_20261130.md) · [Reviewed atlas and Green identity](../../notes/B02_ATLAS_JETS_AND_GREEN_20261130.md)

## Signed identity and error bound

On the original smooth boundaryless puncture, let $h$ be the marked conformal Riemannian metric, $r$ its marked radius and $a$ a smooth real one-form. The signed top coefficient uses the orientation in the given Hodge contract. For each smooth compact scalar cutoff $\chi$, the localized three-form is pointwise $\chi(a\wedge da)$. The pinned product rule, wedge associativity and $d^2a=0$ give $d\chi\wedge a\wedge da+\chi\,da\wedge da$. The coefficient of the second term is $\chi|da|_h^2$ when $da$ is self-dual. Compact support and smoothness give integrability of both scalar coefficients. Applied to this actual three-form, `markedCompactStokes` proves
\[
  \int \chi|da|_h^2\,dV_h
  =-\int [d\chi\wedge a\wedge da]_{dV_h}\,dV_h.
\]
[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedPrimalCutoffStokes.lean)

- `midpoint_primal_cutoff_stokes` supplies the signed equality for all smooth compact $\chi$ and smooth $a$ with self-dual $da$. It uses the boundaryless, Hausdorff puncture and its sigma-compact Riemannian volume.
- `midpoint_primal_cutoff_error_abs_le` gives the physical pointwise bound $|d\chi|_h|a|_h|da|_h$. It identifies the wedge of the two actual covectors with the determinant-normalized symbol wedge, bounds its squared norm by the product of the two covector squares, and applies Cauchy–Schwarz using the self-duality of $da$.
- `midpoint_primal_cutoff_error_integral_le` bounds the absolute signed error by $\sqrt{2}K/(2R)$ times the actual midpoint source energy, given $|d\chi|_h\le K/R$, $K\ge0$ and $R>0$. The antisymmetrization bound is $|da|_h^2\le2|\nabla^h a|_h^2$. Positivity of the radius identifies the two energy slots of `HasFinitePoleGaugeSobolevNorm` with $r^{-1}|a|_h^2$ and $r|\nabla^h a|_h^2$ against the original physical volume.

## Actual radial cutoff and closedness

The smooth cutoff is $\chi_R=\operatorname{smoothTransition}(2-r/R)$. It is one through radius $R$ and zero from $2R$ onward. The compact cores of the original marked Cartesian atlas give compact support. The physical inverse metric is uniformly bounded in the pushed Cartesian frame on a sufficiently distant exterior from the given orthonormal normal germ. There the marked radius is the Euclidean norm, whose ordinary derivative has operator norm at most one. Continuity on the compact core supplies a global bound for $|dr|_h$. The chain rule and the bounded derivative of the transition give $|d\chi_R|_h\le K/R$ with one $K$ for all $R>0$. This is `exists_midpoint_primal_radial_cutoff_bound`.

`midpoint_primal_exteriorDerivative_zero` takes the marked Cartesian atlas, an orthonormal normal germ for the same $g,p,C$, the Hausdorff tangent bundle hypothesis of the end metric comparison, a smooth $a$ of finite midpoint source norm and the pointwise zero chiral row of the physical gauge expression. The row gives self-duality. The signed error tends to zero, and on each fixed localization the nonnegative bulk is bounded by that of every sufficiently large cutoff. Continuity and positivity of volume on open sets give $da=0$ pointwise. The intermediate `midpoint_primal_exteriorDerivative_zero_of_radial_cutoff_bound` uses the raw eventual derivative bound instead of the normal germ and its exterior metric comparison.

The remaining primal kernel step needs punctured $H^1$ exactness for this closed one-form and control of a primitive at the same end. The existing punctured harmonic uniqueness consumes a common primitive limit, or the stated radial and angular oscillation estimates. [Scientific A1 argument, §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md) · [Punctured harmonic uniqueness](../../../../SmoothPoincare/MasterTwo/WeightedMidpointHarmonic.lean)

## Verification

`lake build +SmoothPoincare.MasterTwo.WeightedPrimalCutoffStokes` succeeded, including the public cutoff support and plateau facts exposed for E03-P2. The signed Stokes, pointwise error, integrated error, geometric cutoff derivative and closedness theorem types were inspected with `#check`. Their axiom reports contain `propext`, `Classical.choice` and `Quot.sound`.
