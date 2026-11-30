# M2F-01-E03-C3 · Global compact weak wedge identity

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input checkout `797cedb6ec4af1f919236980e91f2fca82a98854` with the checked E03-C2 transfer. The packet uses the assigned bounded research configuration. Actual serving model and effort are unavailable. [E03-C2 return](RETURN_M2F_01_SOBOLEV_C2_20261130.md) · [Implementation](../../../../SmoothPoincare/MasterTwo/WeightedCompactWedgeGlobal.lean)

`compactPole_weak_adjoint_wedge_global` takes the original smooth compact Hausdorff boundaryless four-manifold, Riemannian metric, signed normalized top form, marked point and radius. The hypothesis is the scalar-free midpoint weak adjoint representative $β$ on the sigma-compact puncture. For every smooth real one-form $a$ on the original compact manifold, the signed coefficient of $da∧β$ is Bochner integrable against the original metric volume and its integral is zero. The extension keeps the same coefficient field at every punctured point and assigns zero at the marked point, as in E03-C2.

The C2 radius and Jacobian theorem supplies a single original chart ball. A smooth cutoff $χ$ equals one near the pole and vanishes on a neighborhood of the complement of that open ball. The compact manifold test splits as $a=b+c$ with $b=χa$ and $c=a-b$. The support of $b$ is compactly contained in the ball and $db$ vanishes outside it by locality of the exterior derivative. The C2 wedge identity therefore transfers to the original compact metric using the inverse chart and its forward map on the ball. The complementary test vanishes near the pole, so its restriction is compactly supported in the puncture. The punctured midpoint weak adjoint equation supplies its zero signed wedge integral, and the weak pairing also supplies integrability after the conformal volume factor cancels the middle-degree wedge factor. The open-subtype measure map returns both statements to the compact manifold. Linearity of the exterior derivative and the signed pairing combines the two integrals.

Scalar elimination, compact elliptic regularity across the pole, and compact exactness for the final vanishing remain separate inputs.

## Verification

`lake build SmoothPoincare.MasterTwo.WeightedCompactWedgeGlobal` passed without warnings under the pinned toolchain. The public theorem elaborated and uses only `propext`, `Classical.choice` and `Quot.sound`.
