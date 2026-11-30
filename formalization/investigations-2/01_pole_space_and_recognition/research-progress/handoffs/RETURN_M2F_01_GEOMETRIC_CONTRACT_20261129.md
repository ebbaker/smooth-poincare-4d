# M2F-01-E01 · Geometric scale and contract construction

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead retained; actual serving settings unavailable. Baseline e6c4d628cb148247432b0b9ee0932d7398b1365f. Pinned environment and original marked data retained. [B decision](../../brainstorm/notes/B01_GEOMETRIC_PAIRING_SUPPLIERS_20261129.md) · [Input identities](../../../numerics/GEOMETRIC_SUPPLIERS_INTAKE_20261129.json).

## Exact construction

The [module](../../../../SmoothPoincare/MasterTwo/GeometricHodgeContract.lean) defines the bilinear cometric of the actual g by B(a,b)=a(sharp_g b), proves its equality to g(sharp a,sharp b), symmetry, positivity and bijectivity. No metric rescaling or replacement occurs. `orientedTopTensor` is bridge⁻¹(ν). `IsRiemannianUnitTopForm` is exactly the scalar equation B_top(θ,θ)=1 at every point, using that same metric. It assumes neither a scale field nor smoothness of any derived pairing.

Unit length makes θ nonzero. The map r↦rθ is a linear equivalence from ℝ to the one-dimensional top exterior power; its inverse is the volume functional. This constructs `riemannianPoleScale` with exactly the specified signed top tensor. `PoleFibreScale.ext_metric_unitVolume` proves that metric and inverse-volume-at-one determine the whole scale. The two primitive equations at the original p therefore identify the constructed scale with the original supplied PoleFibreScale exactly.

The independent [G](RETURN_M2F_01_METRIC_SUPPLIER_20261129.md) and [W](RETURN_M2F_01_WEDGE_SUPPLIER_20261129.md) supplier proofs yield `smoothHodgePairings_of_metric_volume` on any smooth real manifold with corners modeled on PoleModel. Its inputs are g, ν, a scale field and the two pointwise geometric matching equations; no primitive pairing smoothness is assumed. Applying it to the constructed field gives `riemannianHodgeContract`.

`nonempty_riemannianHodgeContract_iff` identifies existence with exactly three primitive conditions: ν unit everywhere for g; originalScale's dual metric equals g's cometric at p; originalScale's top tensor equals ν_p. The forward direction follows from a contract's matching and normalization; the reverse constructs the field and derives all regularity. `scale_unique` and `star_unique` show that witnesses for these same data cannot change either the fibre field or the smooth operator. The prior `star_at_pole` and `star_star` apply to the constructed witness.

## Scope and verification

There are 19 explicitly named public declarations in this module. Its targeted pinned build passed with 3578 jobs. The final public import audit, full package build and non-author review are recorded in the parent milestone receipt. A separately given original orientation still needs to be related to the specified ν. No positive normal chart, conformal law, weighted existence/exhaustion A1, recognition A2 or Z follows from these local geometric supplier results.
