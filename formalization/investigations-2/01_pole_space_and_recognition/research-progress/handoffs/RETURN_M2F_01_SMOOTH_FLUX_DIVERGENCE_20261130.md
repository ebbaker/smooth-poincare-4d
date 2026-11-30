# M2F-01-B02 · Classical divergence of the smooth chart flux rows

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet based on `a3373c7d93f02f1e8f0157eb3654b6a0911ea83a` and the current compact Hodge row definitions. The request records GPT-6.2 Astra/ultra for the lead and GPT-6.2 Sol/ultra for the bounded helper. Actual serving model and effort are unavailable. [Frozen request](REQUEST_M2F_01_SMOOTH_FLUX_DIVERGENCE_20261130.md)

## Measured rows and pointwise divergence

For the actual `CompactHodgeChartTests g C R A F`, fix $j:\mathrm{Fin}(4)$ and let $r\le R$. Supply smooth real functions $k_i$ agreeing almost everywhere on $B(0,r)$ with the original measured densities $K(dx_i,dx_j)$. The almost-everywhere equalities, original tests and new divergence all use the Euclidean model of the same chart. Its metric volume factor is already included in $K$. Then
$$
\sum_{i=0}^3 Dk_i(x)(e_i)=0
\qquad (x\in B(0,r)).
$$
For a compact smooth test supported in the ball of radius $r$, apply the original test on the ball of radius $R$. The Fréchet derivative of the test vanishes off its closed support, so restricting the integral from the larger ball to the smaller ball preserves it. The actual column expansion at unit cutoff, followed by the four a.e. equalities on the same restricted measure, gives the weak divergence identity. The pinned `DeGiorgi.HasWeakDiv.eqOn_sum_fderiv` evaluates it classically throughout the smaller ball, which includes the marked center when $r>0$. [Measured chart tests](../../../../SmoothPoincare/MasterTwo/CompactHodgeChartTests.lean) · [Actual column expansion](../../../../SmoothPoincare/MasterTwo/CompactHodgeTemperedFlux.lean) · [Pinned classical divergence](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Analysis/Sobolev/Euclidean/WeakDerivative/ClassicalDivergence.lean)

## Complementary signed Euclidean form

For a smooth array $k_{ij}$, `compactHodgeComplementaryForm` applies the existing flat coordinate star to its six increasing entries and then uses the actual alternating-form coordinate equivalence. In the standard Euclidean orientation $(0,1,2,3)$ its coefficients in order $01,02,03,12,13,23$ are
$$
(k_{23},-k_{13},k_{12},k_{03},-k_{02},k_{01}).
$$
On any open set where the array is skew and all four columns have zero divergence, the resulting actual Euclidean form is closed. The proof uses the literal `extDeriv` evaluation on the four increasing triples. In their order $012,013,023,123$, the derivatives are the column divergences for $j=3,2,1,0$ with signs $+,-,+,-$. The derivative of skew symmetry and the vanishing differentiated diagonal entries give the identities. Permutation signs and the spanning property of the standard basis yield equality of the full continuous alternating maps. [Euclidean proof module](../../../../SmoothPoincare/MasterTwo/CompactHodgeSmoothDivergence.lean) · [Coordinate star](../../../../SmoothPoincare/MasterTwo/WeightedFlatProjection.lean) · [Alternating form coordinates](../../../../SmoothPoincare/MasterTwo/WeightedNegativeFrameMarked.lean)

| Public declaration under `SmoothPoincare.MasterTwo` | Scope |
| --- | --- |
| `CompactHodgeChartTests.smooth_column_divergence` | Every point of the inner ball for a fixed original measured column. |
| `compactHodge_extDeriv_eq_zero_of_complementary` | A supplied differentiable Euclidean two-form with the six complementary evaluations is closed where the skew columns have zero divergence. |
| `compactHodgeComplementaryForm` | The actual Euclidean form obtained from the existing coordinate maps. |
| `compactHodgeComplementaryForm_contDiff` | Global smoothness from global smoothness of all rows. |
| `compactHodgeComplementaryForm_extDeriv_eq_zero` | Exterior closedness of the constructed form on the open set of skewness and zero divergence. |

The measured row identification with this complementary form on the physical manifold and the passage from the chart orientation to the marked orientation are separate geometric dependencies. Global gluing uses those identities.

## Pinned replay

From `formalization/`, `lake build +SmoothPoincare.MasterTwo.CompactHodgeSmoothDivergence` passed without warnings with 9,569 jobs. A separate `lake env lean` import of the built module checked the types of all five declarations and ran `#print axioms` on each. Each check reported only `propext`, `Classical.choice` and `Quot.sound`. The import also checked exterior closedness for the zero array on the entire Euclidean chart. The pins were Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. [Lake manifest](../../../../lake-manifest.json)
