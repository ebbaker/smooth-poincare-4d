# M2F-01-CUTOFF-ROWS · Original commutator and lower column

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input checkout 9e102441525e577ebf8d7b8da2fc540e599ec8eb. Selected lead GPT-6.2 Astra/ultra. Bounded E writer configured GPT-6.2 Sol/ultra. Actual serving model and effort unavailable. [Frozen request](FIXED_CUTOFF_ROWS_REQUEST_20261130.md) · [Owner register](../REGISTER.md)

## Original row identity

For the actual rescaled real four-column operator, write $G_R^{ij}$ for its inverse-metric entries and $C_R^{ab}$ for its normalized signed chiral matrix. For the six ordered pairs $(p_b,q_b)$, the scalar and three chiral commutator components are
$$
\begin{aligned}
[D_R,\chi]u_0 &=-\sum_{i,j}G_R^{ij}(\partial_i\chi)u_j,\\
[D_R,\chi]u_{a+1}
 &=\sum_b C_R^{ab}\big((\partial_{p_b}\chi)u_{q_b}-(\partial_{q_b}\chi)u_{p_b}\big).
\end{aligned}
$$
The original $|y|^{-1}$-scaled cylindrical drift cancels by multiplication, and the terms differentiating $u$ cancel by the product rule. The identity holds for every point of the Euclidean model with a globally differentiable cutoff and a potential differentiable at the cutoff support. Off the support both sides are zero on a neighborhood. The sign and chiral row are those of the original marked end, where the orientation-reversing inversion represents the physical negative rows in the positive Cartesian frame. [A1 §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility) · [Lean identity](../../../../SmoothPoincare/MasterTwo/AnnularCutoffRows.lean)

## Ordered bound on the same nested cutoffs

The theorem `exists_annularCutoffRows_bound` gives one $B\ge0$ for the three stages, both outputs, and every order $k\le n\le2$. Its premises are the given smooth compact nested cutoffs, the original coefficient table at the specified tolerance, twice continuously differentiable original rows on the closed annulus, and smoothness of the input at points of that closed annulus. Each output is globally $C^n$ with compact topological support inside the open annulus. Each ordered scalar partial is bounded in absolute value by $B\sqrt{\mathrm{JetEnergy}_n(v)}$. The function `annularCutoffSource cut n u` is $u$ at stage zero and the preceding cut column at stages one and two. At points in the support of the current cutoff the preceding cutoff is one on a neighborhood, so the original input jets equal the corresponding source jets. Off that support, every ordered derivative vanishes, including the values at stage zero outside the open annulus. [Lean bound](../../../../SmoothPoincare/MasterTwo/AnnularCutoffRowsBound.lean)

Compactness of the closed annulus gives a common bound $K$ for the cutoffs and their first directional derivatives through two further partials. The original two-jet closeness and the finite frozen slots give a radius-independent bound $A$ for the original coefficient derivatives. Two ordered product estimates give at most a factor $4$ for each product, and the scalar row contains 16 terms while the alternating chiral rows contain 12. The proof takes $B=256(A+1)K$, which also covers the lower term. One may therefore use the same constant on the eventual large-radius set supplied by the marked coefficient regularity and closeness theorems. [Original coefficient results](../../../../SmoothPoincare/MasterTwo/AnnularCoefficientRows.lean) · [Ordered product rule](../../../../SmoothPoincare/MasterTwo/AnnularCoefficientLeibniz.lean)

The return supplies the pointwise data for integration. The lead owns the Sobolev aggregation, comparison with the uncut order-zero mass on the open annulus, and inverse integration.

## Pinned verification

From `formalization/`, `lake build +SmoothPoincare.MasterTwo.AnnularCutoffRowsBound` passed without warnings with 9,573 jobs. An isolated `lake env lean` probe checked the public equality, bound and ordered-component types. It checked the stage-zero source and support, both positive-stage sources, and the simultaneous eventual estimate on the existing three cutoffs at tolerance $1/1600$ under the original framed normal marking. The reports for the identity, bound and two off-support lemmas list exactly `propext`, `Classical.choice` and `Quot.sound`. Pins are Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. [Lake manifest](../../../../lake-manifest.json)
