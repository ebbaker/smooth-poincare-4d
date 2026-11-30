# E return · The first-order cutoff error in four dimensions

Prepared for Edward B. Baker III on 29 November 2026 (America/New_York)
with OpenAI Codex assistance. Serving model and effort are unavailable
to the packet worker. Input baseline `fa369bf7490a7ba00ac8cf7dbd36f5c47cc7d561`
and the removability argument in [E01 §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility).

## Annular estimate

[WeightedFlatRemovability.lean](../../../../SmoothPoincare/MasterTwo/WeightedFlatRemovability.lean)
uses `PoleModel = EuclideanSpace ℝ (Fin 4)` and its Lebesgue measure.
`flatCutoffAnnulus ε` is the measurable set
({x:epsilonleq |x|leq 2epsilon}).
`volume_real_closedBall_poleModel R hR` proves the closed-ball volume
((pi^2/2)R^4) for (Rgeq 0).

`FlatCutoffErrorBounds u χ e C K a ρ` takes normed additive coefficient
spaces for the field (u) and the error (e), a real cutoff family
(chi_epsilon), and (C,Kgeq0), (ho>0). Its assumptions are
(|u(x)|leq C|x|^a) for every (0<|x|<ho), almost-everywhere
strong measurability of (e_epsilon) on each small annulus,
(|Dchi_epsilon(x)|leq K/epsilon) there, and
(|e_epsilon(x)|leq|Dchi_epsilon(x)|,|u(x)|) there.
Here (Dchi_epsilon(x)) is the actual Lean Fréchet derivative, and
a fixed coefficient bound for a symbol or test factor may be
included in (C) by taking the corresponding scaled coefficient
field in the error estimate.

The resulting declarations concern the integral norm
`flatCutoffErrorMass e ε = ∫ x in flatCutoffAnnulus ε, ‖e ε x‖`.

| Declaration | Conclusion |
| --- | --- |
| `flatCutoffErrorMass_le h hε hsmall` | For `0 < ε` and `2 * ε < ρ`, `flatCutoffErrorMass e ε ≤ (8 * Real.pi ^ 2 * C * K * max 1 ((2 : ℝ) ^ a)) * ε ^ (a + 3)` |
| `flatCutoffErrorMass_isBigO h` | `flatCutoffErrorMass e =O[𝓝[>] (0 : ℝ)] fun ε => ε ^ (a + 3)` |
| `flatCutoffErrorMass_tendsto_zero h ha` | For `-3 < a`, `Tendsto (flatCutoffErrorMass e) (𝓝[>] (0 : ℝ)) (𝓝 0)` |

The proof bounds the annular power by
(max(1,2^a)epsilon^a), integrates a constant over the actual
annulus, and compares its measure to the ball of radius (2epsilon).
This estimate uses every direction and any real (a), including
(a=operatorname{Re}q) for a complex exponent when the supplied
growth bound has that exponent.

## Passage of the weak test

`flatCutoff_weak_test` additionally takes the integrable uncut
test integrand `f : PoleModel → F` with a real normed coefficient
space `F`. It assumes the measurable cutoffs satisfy (0leqchi_epsilon
leq1) and are one where (2epsilon<|x|) for (epsilon>0).
For all sufficiently small positive (epsilon), it assumes
(e_epsilon=0) off the annulus and the supplied identity
[
 int chi_epsilon f,dx+int e_epsilon,dx=0.
]
It proves `(∫ x, f x) = 0` for (a>-3). Dominated convergence
uses the volume-null singleton at the origin. The norm of the error
integral is bounded by its annular mass, so the error tends to zero.

For an operator application the hypotheses to supply are the
integrability of the uncut test pairing, the cutoff family and its
localization and derivative estimates, the product-rule error, and
the punctured-test integration-by-parts identity. The packet proves
the analytic passage to the limit. The operator-specific identities
and elliptic regularity remain separate.

## Checks

`lake build +SmoothPoincare.MasterTwo.WeightedFlatRemovability` passed
with 2,897 jobs under Lean `4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. An isolated import
`#check`ed the nine named public declarations. Each `#print axioms`
lists only `propext`, `Classical.choice` and `Quot.sound`.
