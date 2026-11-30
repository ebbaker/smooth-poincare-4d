# M2F-01-E03-C4 · Conditional midpoint adjoint vanishing

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Base checkout `797cedb6ec4af1f919236980e91f2fca82a98854` with the integrated scalar and compact midpoint removal results. The packet uses the assigned bounded research configuration. Actual serving model and effort are unavailable. [Implementation](../../../../SmoothPoincare/MasterTwo/WeightedCompactAdjointNull.lean) · [Compact midpoint removal](../../../../SmoothPoincare/MasterTwo/WeightedMidpointRemoval.lean) · [Global weak test](RETURN_M2F_01_SOBOLEV_C3_20261130.md)

`compactPoleExtendTwoForm_ae_zero_to_physical` transfers almost-everywhere vanishing of the compact extension to the same coefficient field on the original physical puncture. The open inclusion pushes the restricted compact metric volume to the restriction of the original compact measure. Pulling the null statement back through the measurable embedding gives zero for the restricted metric on the puncture. The conformal density gives absolute continuity of the physical volume with respect to that measure, so the same null statement holds with the original physical midpoint pairing.

`midpoint_adjoint_rangeOrthogonal_of_regularity_exactness` takes the existing compact, boundaryless, marked Riemannian geometry and the original orthonormal normal chart germ, with connected punctured geometry in the form of preconnectedness. It retains two suppliers.

- Each physical weak midpoint null has a smooth scalar representative agreeing almost everywhere for the physical volume.
- For each scalar-free physical weak midpoint null, the compact extension agrees almost everywhere for the original compact volume with a smooth compact two-form. The smooth form is pointwise negative and has a smooth one-form primitive on that compact manifold.

The checked weighted scalar argument eliminates the scalar. The compact signed energy argument vanishes the smooth exact representative, and the measure transfer gives almost-everywhere vanishing of the original physical two-form. The existing physical representative of a completed target vector then vanishes in the Hilbert completion. The conclusion is that the range orthogonal of the actual marked real midpoint differential is the bottom submodule. These steps leave the two regularity and exactness suppliers explicit.

## Verification

`lake build SmoothPoincare.MasterTwo.WeightedCompactAdjointNull` passed without warnings under the pinned toolchain. Both public declarations elaborated and use only `propext`, `Classical.choice` and `Quot.sound`.
