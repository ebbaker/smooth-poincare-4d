# M2F-01-E03-F4 · Actual angular chart density

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Frozen input `5d8c849` plus the marked finite cover and preceding frame packets. The bounded execution uses the original charts of the Euclidean unit three-sphere. Actual serving model and effort are unavailable. [Owning register](../REGISTER.md) · [Order-zero frame return](RETURN_M2F_01_ATLAS_FRAMES_20261130.md)

## Returned declarations

- `markedLinkSectorMap` takes the actual inverse angular chart and multiplies its point by the radial coordinate. The positive sector is open, the map is smooth and injective there, and `markedLinkSectorMap_fderiv` gives the derivative in the original Euclidean four-model. The first tangent direction is the radial unit vector. The other three are the angular derivatives multiplied by the radius.
- `markedLinkSectorMap_absDet` computes its absolute Jacobian as the third power of the radius times the chart Haar normalization and the round link density. The ambient Gram is block diagonal by radial-angular orthogonality. The two Haar bases are related by the checked Euclidean volume coordinate split. `markedLinkSectorMap_fderiv_surjective` follows from the strictly positive density.
- `markedLinkChart_toSphere_image` gives the exact change of measure on every measurable subset of the actual extended angular chart target. Its image measure for `volume.toSphere` equals the chart density integral in model Haar measure. The proof evaluates the sector between radii 1 and 2 by the Euclidean Jacobian and by polar product measure, and cancels the common radial mass of 15/4.
- `markedLinkChart_toSphere_map` pushes the density-weighted original model Haar measure restricted to any measurable angular coordinate subset to the sphere measure restricted to its actual inverse-chart image. `markedLinkChart_toSphere_lintegral` gives the corresponding formula for every measurable nonnegative integrand. Either can be used for the angular variable of the marked source and target cylinder integrals.
- `markedLinkChartHaarDensity_compact_bounds` gives positive lower and upper constants on every compact subset of the chart target. Together with the measure identity this applies to the supported angular patches of the original finite marked partition.

[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedLinkChartDensity.lean)

## Scope

The angular reference measure is the one in the marked product integrals. The setwise comparison, restricted pushforward, and local integral formula all use the same actual angular charts. The core chart and signed negative-frame constructions retain their own proofs. The analytic Fredholm and stability import remains a separate dependency.

## Verification

The pinned module build completed successfully with 9,555 jobs. A standalone import audited the derivative, absolute Jacobian, derivative surjectivity, exact angular measure and compact density bounds. All five kernel reports listed exactly `propext`, `Classical.choice` and `Quot.sound`.

The pinned build also passed after adding the restricted measure map and integral specialization, again with 9,555 jobs. A standalone import checked both exact types. Both kernel reports listed exactly `propext`, `Classical.choice` and `Quot.sound`.
