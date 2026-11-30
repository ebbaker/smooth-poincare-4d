# M2F-01-B02 · Flat weighted operator symbol

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. This is a bounded E packet within B02 with the
operator, normalization and acceptance tests fixed at dispatch. The
request specifies Sol 6.2 at ultra effort. Actual serving model and
effort are unavailable. Baseline `fa369bf7490a7ba00ac8cf7dbd36f5c47cc7d561`
with concurrent work. Pinned Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.
[Flat operator convention](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility) ·
[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedFlatSymbol.lean)

## Coordinate and sign conventions

In the positive compact normal chart the coordinate coframe is positive.
Inversion to the end coordinates has negative derivative determinant.
Thus the geometric negative target of $D_0=(d^*,\sqrt2 P^-d)$ is the
positive two-form space for the usual ordering of the end coordinates
$x_0,\ldots,x_3$. In that ordering the coordinate star sends $01$ to
$23$, $02$ to $-13$, and $03$ to $12$, with $ij$ denoting
$dx_i\wedge dx_j$. The reviewed determinant pairing makes the six
increasing elementary wedges orthonormal. Use the target basis
$(01+23,02-13,03+12)/\sqrt2$ preceded by the scalar component, and the
ordered Cartesian coframe as the domain basis. Projection against
each unit target form divides the corresponding signed sum by $\sqrt2$.
The $\sqrt2$ in the operator cancels that divisor. [Inversion determinant](../../../../SmoothPoincare/MasterTwo/PoleInversion.lean) ·
[Exterior norm review](../../../reviews/CONFORMAL_MARKED_REVIEW_20261129.md#metric-volume-and-the-entire-punctured-space)

For real covector $\xi$ and real one-form coefficients $a$, replace
$\partial_j$ by $\xi_j$ and write $w_{ij}=\xi_i a_j-\xi_j a_i$.
The resulting action is
$(-\sum_j\xi_j a_j,w_{01}+w_{23},w_{02}-w_{13},w_{03}+w_{12})$.
The negative sign in the first slot is the Euclidean codifferential.
`flatWeightedSymbol` is this real linear matrix-valued map. The two
transpose products are each $|\xi|^2 I$ on the corresponding real
coefficient space. For $\xi\ne0$ the checked inverse in the unit witness
is $|\xi|^{-2}\sigma(\xi)^{\mathsf T}$.

`flatWeightedD0` applies the matrices $A_j=\sigma(dx_j)$ to the four
directional derivatives of the coefficient field and sums. The
component theorem computes the negative divergence and the signed
exterior derivative combinations at an actual differentiability point.
With Fourier kernel $e^{-i x\cdot\xi}$ the first-order multiplier is
$i\sigma(\xi)$. The Euclidean formal adjoint on compactly supported
fields has derivative matrices $-A_j^{\mathsf T}$ by integration by parts,
so its Fourier multiplier is $-i\sigma(\xi)^{\mathsf T}$. The two
composed multipliers accordingly have the positive Laplacian sign.
The checked results are the real matrix identities and the first-order
coordinate formulas. The Fourier and formal-adjoint interpretation is
the stated calculation in these flat coefficient frames. Variable
coefficient operators, limiting cylinder coefficients and the weighted
Fredholm import require their separate comparisons.

## Public declarations

All names are in `SmoothPoincare.MasterTwo`.

| Declaration | Checked statement |
| --- | --- |
| `flatWeightedSymbol` | `(Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ` |
| `flatWeightedNormSq` | `∑ j, ξ j ^ 2` |
| `flatWeightedSymbol_mulVec` | `(flatWeightedSymbol ξ).mulVec a` equals the four stated signed symbol slots |
| `flatWeightedSymbol_transpose_mul` | `(flatWeightedSymbol ξ).transpose * flatWeightedSymbol ξ = flatWeightedNormSq ξ • 1` |
| `flatWeightedSymbol_mul_transpose` | `flatWeightedSymbol ξ * (flatWeightedSymbol ξ).transpose = flatWeightedNormSq ξ • 1` |
| `flatWeightedSymbol_isUnit` | `IsUnit (flatWeightedSymbol ξ)` for `ξ ≠ 0` |
| `flatWeightedSymbol_det_ne_zero` | `(flatWeightedSymbol ξ).det ≠ 0` for `ξ ≠ 0` |
| `flatWeightedD0` | `(PoleModel → (Fin 4 → ℝ)) → PoleModel → (Fin 4 → ℝ)` |
| `flatWeightedD0_apply` | For `p i j = fderiv ℝ a x (EuclideanSpace.single i 1) j`, the result is `![-(∑ j, p j j), (p 0 1 - p 1 0) + (p 2 3 - p 3 2), (p 0 2 - p 2 0) - (p 1 3 - p 3 1), (p 0 3 - p 3 0) + (p 1 2 - p 2 1)]` |

## Verification

`lake build SmoothPoincare.MasterTwo.WeightedFlatSymbol` completed cleanly
in 2,565 jobs. A scratch import ran `#check` and `#print axioms` on all
nine declarations. Each reported `propext`, `Classical.choice`, and
`Quot.sound`. Source note E01_A1 SHA-256
`db13563024da1a55899c724c3ba0034e9b98beda2549afa4a5cdfe455ec0accd`.
Module SHA-256
`727f40265c772800a427865366b3866d0605230860beeb13abda4bc8214e4fe6`.
