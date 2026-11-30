# M2F-01-B02 · Flat adjoint compositions and harmonic coefficients

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. This is the bounded E packet dependent on the
accepted coordinate symbol convention. The packet fixes the flat real
coefficient fields, the two composition identities and the neighborhood
kernel consequence. The request specifies Sol 6.2 at ultra effort.
Actual serving model and effort are unavailable. Baseline
`fa369bf7490a7ba00ac8cf7dbd36f5c47cc7d561` with concurrent work. Pinned Lean
`v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, and
DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.
[Symbol convention and checked input](RETURN_M2F_01_WEIGHTED_FLAT_SYMBOL_20261129.md) ·
[Weighted A1 derivation](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility) ·
[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedFlatLaplacian.lean)

## Compositions on the same Euclidean fields

For the four matrices $A_j=\sigma(dx_j)$ of the flat chiral symbol,
the adjoint expression is $-\sum_j A_j^{\mathsf T}\partial_j$.
The operators act on functions from `PoleModel` to the four real
Cartesian coefficients, with the scalar and three chiral slots for
the output of $D_0$. Differentiability of the original derivative and
continuity of the matrix actions give the composition formula as a
double sum over the second Fréchet derivative.

Polarizing each checked identity for $\sigma(\xi)^{\mathsf T}\sigma(\xi)$
and $\sigma(\xi)\sigma(\xi)^{\mathsf T}$ at the coordinate covectors
gives

$$
A_i^{\mathsf T}A_j+A_j^{\mathsf T}A_i=2\delta_{ij} I,
\qquad
A_i A_j^{\mathsf T}+A_j A_i^{\mathsf T}=2\delta_{ij} I.
$$

The pinned `ContDiffAt.isSymmSndFDerivAt` makes the two derivatives in
the double sum symmetric at a `C²` point. Interchanging the two finite
indices and averaging therefore leaves the trace alone. Both orders of
composition equal the positive Euclidean Laplacian
$-\sum_j\partial_j^2$ on the same differentiable coefficient field.
The orthonormal-basis formula
`InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis` for
`EuclideanSpace.basisFun` confirms the negative of mathlib's convention
for `Laplacian.laplacian`.

The neighborhood identity $D_0a=0$ gives zero derivative of $D_0a$ at
the base point by `Filter.EventuallyEq.fderiv_eq`. The same kernel
condition and `C²` regularity persist on a neighborhood of that point,
so the Laplacian vanishes there. That gives the pinned
`InnerProductSpace.HarmonicAt` for the field and, by continuous linear
projection, for each scalar Cartesian coefficient. These declarations
provide the flat harmonic reduction. Spherical separation, spectral
completeness, variable coefficient comparison, and the weighted
Fredholm step retain their separate hypotheses.

## Public declarations

All names are in `SmoothPoincare.MasterTwo`. Write `ha` for
`ContDiffAt ℝ 2 a x` and `hker` for
`flatWeightedD0 a =ᶠ[𝓝 x] fun _ => 0`.

| Declaration | Checked statement |
| --- | --- |
| `flatWeightedD0Adjoint` | Negative sum of the transposed coefficient matrices applied to the corresponding directional derivatives |
| `flatWeightedLaplacian` | Negative sum of the four diagonal second directional derivatives |
| `flatWeightedLaplacian_eq_neg_laplacian` | `flatWeightedLaplacian a x = -Laplacian.laplacian a x` |
| `flatWeightedD0Adjoint_D0` | `flatWeightedD0Adjoint (flatWeightedD0 a) x = flatWeightedLaplacian a x` from `ha` |
| `flatWeightedD0_D0Adjoint` | `flatWeightedD0 (flatWeightedD0Adjoint a) x = flatWeightedLaplacian a x` from `ha` |
| `flatWeightedLaplacian_eq_zero_of_D0_eventuallyEq_zero` | `flatWeightedLaplacian a x = 0` from `ha` and `hker` |
| `flatWeightedHarmonicAt_of_D0_eventuallyEq_zero` | `InnerProductSpace.HarmonicAt a x` from `ha` and `hker` |
| `flatWeightedComponent_harmonicAt_of_D0_eventuallyEq_zero` | `InnerProductSpace.HarmonicAt (fun y => a y j) x` from `ha` and `hker` for every `j : Fin 4` |

## Verification

`lake build SmoothPoincare.MasterTwo.WeightedFlatLaplacian` completed
cleanly in 2,590 jobs. A scratch import ran `#check` and `#print axioms`
on all eight declarations. Each reported `propext`, `Classical.choice`,
and `Quot.sound`. Input symbol module SHA-256
`727f40265c772800a427865366b3866d0605230860beeb13abda4bc8214e4fe6`.
Output module SHA-256
`f4e50596cd2dcc13ac2bd3294acf87cefad87efb82af3b00f7cacf0b44bf16d8`.
