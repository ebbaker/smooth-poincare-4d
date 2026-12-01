# M2F-03 · Curved first-cap return

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra. The executing helper's serving variant and effort are unavailable. Started at 9e102441525e577ebf8d7b8da2fc540e599ec8eb. [Request](CURVED_PILOT_REQUEST_20261130.md) · [Derivation](../../notes/CURVED_PILOT_PROPAGATION_20261130.md)

## Fixed application

On the unchanged \(\tau<1/4\) region of the first cap, \(h\) is the flat disk times the unit sphere, with disk-first orientation. The smooth marked \(Lu_1\) is the original A1 member with the unit negative-chiral residue at the retained north pole. Its projection on \(J=(dx\wedge dy+\sigma)/\sqrt2\) solves the scalar product Laplace equation. Each actual complete fibre has zero oriented period, given by its coefficient integral divided by \(\sqrt2\) in physical round area. Consequently every fibre has a scalar zero. Nontrivial fibres form an open dense set of basepoints, and each takes both signs. This last assertion uses the mixed bidegree equations, \(H^1(S^2)=0\) and the cited unique-continuation theorem. [Scientific source hashes](#scientific-inputs)

The same equations identify the remaining mixed components through the spherical Poisson inverse applied to the two planar derivatives of the projection. A local exact control has zero scalar period and strictly positive full norm. The actual form still needs a mixed-component lower bound where its projection vanishes. On a proper patch the signed tangential trace on both faces gives a sufficient lower bound through the closure. The local barrier charges the signed one-sided scalar PDE defect and the pointwise boundary error separately. On the explicit patch of disk radius \(1/8\) and spherical cap \(p_0\cdot n>1/2\), the explicit harmonic comparison succeeds if its signed trace error is less than \(e^{-\sqrt2/8}/\sqrt2\). In the existing B08 global trial the first-cap potential is zero. The required signed observables therefore come from its actual weighted correction, and there are no supplied numerical face enclosures. No positive complete first-cap margin, full-field zero or nonflat whole-core certificate follows. [Physical application and matched comparison](../../notes/CURVED_PILOT_PROPAGATION_20261130.md#an-observable-on-a-proper-patch) · [Checked scalar barrier and net](../../../../SmoothPoincare/MasterTwo/SignedProductPatch.lean)

## Lean verification

The targeted build ran from the Lean package.

~~~sh
lake build SmoothPoincare.MasterTwo.SignedProductPilot
~~~

It completed successfully on Lean v4.35.0-rc3 (470d5ce1400764999581fd26d5d72b00d990b0f4) with mathlib c55e6e786f49471c72fbddbec5415808896aec1e and DifferentialGeometry 788efe97894474c032de6dfb1289d515f613d15a. The module imports Mathlib.Analysis.Real.Sqrt, Mathlib.MeasureTheory.Integral.Bochner.Basic, and Mathlib.Topology.Order.IntermediateValue. A separate import under `lake env lean --stdin` checked the elaborated statements and printed axioms for both declarations. Both depend on propext, Classical.choice and Quot.sound. [Module](../../../../SmoothPoincare/MasterTwo/SignedProductPilot.lean)

| Declaration | Elaborated premises and conclusion |
| --- | --- |
| signedProductProjection_signs_of_zeroPeriod | A continuous, integrable real \(f\) on a topological measurable space with a measure positive on nonempty open sets, zero integral of \(f/\sqrt2\), and one nonzero value. There exists a strictly negative value and there exists a strictly positive value. |
| signedProductProjection_exists_zero_of_zeroPeriod | The same continuity, integrability, positivity of measure and zero integral on a connected nonempty fibre give a point at which \(f=0\). |

The Lean domain and measure are abstract to permit application to the physical round area. The proof uses strict positivity of the integral of a continuous, integrable, nonnegative function with a nonzero value, followed by the intermediate value theorem. The oriented fibre restriction identity and exact Stokes period, scalar differential equation for the marked geometric form, reconstruction of the mixed components, and the application of unique continuation are written calculations. The scalar patch declarations independently take the geometric PDE and measured boundary data as hypotheses.

## Scientific inputs

The linked files were read at these SHA-256 prefixes.

| Input | Prefix |
| --- | --- |
| [Marked B04 freeze](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) | d87dc4f71886074e |
| [A1](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md) | db13563024da1a55 |
| [E07 cap atlas](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) | ea60a02278bd296a |
| [E08 fibre and trace](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_CAP_TRACE.md) | 4292d9c76b8ae465 |
| [Frozen first-cap metric](../../../../../papers/investigations-1/07_positive_subcritical_entry/notes/MARKED_CONNECTION_ASSEMBLY.md) | e27a89ae784451f6 |
| [B08 coupled trial](../../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md) | dc1c39a9bd557513 |
| [Global residual and weighted correction](../../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md) | 79989fb63cebb03f |
