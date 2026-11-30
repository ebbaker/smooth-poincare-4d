# M2F-01-E03 · Full physical Green transpose

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Frozen input `5d8c849` and the independently reviewed partition and physical dual calculation. Actual serving model and effort were unavailable. This execution packet concerns real smooth compact tests on the original marked puncture of an oriented, boundaryless Riemannian four-manifold. Its metric is the smooth physical end metric $h$. Its negative chirality uses the specified orientation, and its chiral row is $\sqrt{2}P_h^-d$. [B02 derivation](../../notes/B02_PARTITION_AND_PHYSICAL_DUAL_20261130.md) · [Reviewed inputs](../../../reviews/PARTITION_WEAK_REVIEW_20261130.md) · [Scientific A1 argument](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md)

## Construction and signs

`markedFullTranspose` constructs the globally smooth compact one-form $df+\sqrt{2}d_h^*\beta$ on the original target test pair $(f,\beta)$. For negative \(\beta\), the code constructs the second summand using \(*_h d\beta\), with the signed defining relation
\[
  \langle a,*_h d\beta\rangle_h=-\frac{a\wedge d\beta}{\nu_h}.
\]
Here \(\nu_h\) is the oriented unit volume form associated to \(h\), and the quotient means its signed scalar coefficient. The one-form is smooth by the smooth wedge and the nonzero chart coefficient of \(\nu_h\). Exterior differentiation preserves containment of topological support, so the constructed test has support contained in the compact support of the scalar and two-form input pair. [Implementation](../../../../SmoothPoincare/MasterTwo/WeightedFullGreen.lean)

`markedFullGreen_with_defect` combines the scalar divergence identity with the negative wedge pairing and the exact Leibniz identity \(d(a\wedge\beta)=da\wedge\beta-a\wedge d\beta\). The only residual is \(-\sqrt{2}\int_X d(a\wedge\beta)/\nu_h\,d\mu_h\). All summands are integrable on the physical Riemannian measure \(d\mu_h\). The equality uses the unweighted physical volume. [Scalar Green identity and original completion](../../../../SmoothPoincare/MasterTwo/WeightedPrimalDistribution.lean)

## Compact Stokes on the physical puncture

For each three-form \(\tau\), invert volume contraction pointwise to obtain \(X\) with \(\iota_X\nu_h=\tau\). The model map is invertible by evaluating the alternating complements of a basis. Its inverse in each chart is a fixed linear map divided by the nowhere-zero signed volume coefficient. Thus \(X\) is smooth and has support contained in the support of \(\tau\).

In a chart with model basis \((b_i)\) and signed volume coefficient \(m\), the flux satisfies \(mX^i=(-1)^i\tau(b_0,\ldots,\widehat b_i,\ldots,b_3)\). The absolute value of \(m\) equals the chart measure density by applying the Gram determinant to the coordinate frame expressed in a positive orthonormal frame. The quotient \(|m|/m\) is locally constant. The alternating directional derivative formula for \(d\tau\) is therefore the Voss–Weyl divergence of \(X\), including when the chart has negative orientation. Compact-support divergence proves the required Stokes equality. [Pinned exterior derivative](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Tensor/Exterior/Basic.lean#L226) · [Voss–Weyl formula](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Analysis/Integration/DivergenceTheorem/Local/Formula.lean#L41) · [Compact-support divergence](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Analysis/Integration/DivergenceTheorem/Global/Support.lean#L505)

## Pinned checks

`lake build SmoothPoincare.MasterTwo.WeightedFullGreen` succeeded on Lean `v4.35.0-rc3` with mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. `#print axioms` listed only `propext`, `Classical.choice`, and `Quot.sound` for `markedFullTranspose`, `markedFullGreen_with_defect`, `markedCompactStokes`, `markedTransposeTests`, and `RepresentsMarkedValue.ker_iff_fullTranspose`. The last two declarations use the proved Stokes equality on the physical puncture.

## Scope

The conclusion supplies the original `IsMarkedTransposeTest` family for the represented primal equation, with the physical normalization and measure. The weighted Fredholm and stability import, Sobolev regularity and global midpoint argument have separate hypotheses.
