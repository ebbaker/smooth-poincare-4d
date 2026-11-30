# M2F-01-E03-F2 · Scaled derivatives of the marked partition

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Frozen input `5d8c849` plus the returned order-zero frame packet. Bounded execution uses fixed Cartesian and physical first-derivative comparisons. Actual serving model and effort are unavailable. The puncture, metric, radius and normal-coordinate germ are the original project data. This result concerns smooth real cutoffs of the Riemannian puncture. [Owning register](../REGISTER.md) · [Target frame return](RETURN_M2F_01_ATLAS_FRAMES_20261130.md)

## Returned declarations

- `exists_scaledDerivative_bound_of_homogeneous` bounds the radius times the Cartesian derivative norm of any smooth degree-zero scalar outside a positive radius. At each point the proof takes a constant dilation onto one fixed sphere and differentiates the resulting equality of germs. The inverse dilation from the derivative is cancelled by the radius factor.
- `MarkedCartesianAtlas.exists_markedPartitionScaledCutoffBound` takes the compact support and radial–angular formula of the very same cutoffs used by the target. The angular cutoffs are constant on each ray beyond the switch. The core cutoffs eventually vanish. On any selected full exterior starting strictly within the marked chart, the rest is controlled by a compact Cartesian annulus. One constant bounds every index of the finite cover.
- `MarkedCartesianAtlas.exists_markedPartitionPhysicalCutoffBound` returns one constant over the entire puncture and every index of this partition. Its expression is the sum of squares of the physical orthonormal slots of the radius-scaled manifold derivative. The proof uses the inverse Cartesian Gram and the actual differential of the original marked parameterization on the end, and smooth gradient energy on the compact complement. It consumes the same compact support and stationary formula directly, even when the starting radius of the given cover equals the atlas radius.

[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedPartitionCutoffBound.lean)

## Scope

The comparison covers the derivative multiplier in the source product rule and applies uniformly to tests meeting the transition. The source first-jet pairing and the analytic Fredholm input have their own obligations. The checks in this packet use a dilation at an arbitrary point and preserve the complete finite index set in the global bound.

## Verification

The pinned module build completed successfully with 9,548 jobs. A probe importing only the built module checked the public type of the global bound, the definitional equality of `mvfderiv` with the manifold derivative on real functions, and the dilation bound stated with a ray relation. The three kernel reports listed exactly `propext`, `Classical.choice` and `Quot.sound`.
