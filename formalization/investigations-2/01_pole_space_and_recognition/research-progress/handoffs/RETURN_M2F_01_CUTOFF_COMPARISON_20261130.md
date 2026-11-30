# M2F-01-E03-C · Global cutoff comparison on the marked puncture

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Sol 6.2/ultra was requested for this bounded E packet.
Actual serving model and effort are unavailable. Input checkout `bcacf7a`.
[Reviewed marked realization](../../../reviews/MARKED_JET_OVERLAP_REVIEW_20261130.md) ·
[Scientific A1, §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility)

[WeightedCutoffComparison.lean](../../../../SmoothPoincare/MasterTwo/WeightedCutoffComparison.lean)
constructs a smooth cutoff on the original puncture for each choice of cut
above the atlas threshold. The original radius is bounded on the compact
core. A smooth step in the radius gives a cutoff in $[0,1]$ supported inside
the specified exterior and equal to one on a farther exterior. A second
smooth step produces an auxiliary smooth global coordinate map that equals
the inverse atlas as a germ at every point in the cutoff support.

The comparison acts on every global compact smooth one-form, with output
a global compact smooth scalar and an actual physical negative two-form.
Its scalar row blends the original radius-scaled codifferential and the
negative Cartesian trace of the ordinary scaled jet. Its chiral row blends
the radius-scaled physical negative projection with the frozen chiral
three-vector synthesized in the same physical projected frame. To construct
that frame, the proof pulls back the three normalized constant Cartesian
two-forms through the auxiliary coordinate map and applies the original
signed smooth Hodge projection. On the support of the cutoff the
derivatives of this map are the derivatives of the actual inverse atlas.
The frozen output there uses the original normalized frame.

The core and tail agreements hold on their entire respective regions.
`eventually_cutoffComparison_rows` gives the scalar mixture and the
three-coordinate mixture on one full exterior, uniformly over choices of
cutoff and compact smooth potential. Its geometric hypotheses are the
specified positive orthonormal normal marking, the original physical
metric and signed Hodge contract. The chiral proof pulls back the projected
forms and applies the previously checked smooth Cartesian frame readout.
The compact support proof uses compact support of the physical differential
and the fact that the actual ordinary jet vanishes off the potential's
support wherever the frozen row is active.

`ComparisonCutoff.comparisonLinear` packages the same comparison as a real
linear map on the original global test spaces. The proof evaluates the
operator at each physical point. A nonzero cutoff there places the
Cartesian jet in the smooth atlas, where its derivatives are linear in
the potential. At a zero cutoff the frozen term vanishes. The public
`comparisonLinear_apply` is the exact agreement with `comparison`.

This packet constructs the comparison on tests and identifies its rows.
Uniform ellipticity of the mixed principal symbol is a separate packet.
The Fredholm and stability implications, the completed analytic realization
of the comparison and the midpoint vanishings remain separate.

## Checks

`lake build SmoothPoincare.MasterTwo.WeightedCutoffComparison` passed
without diagnostics with 9,525 jobs under Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. An isolated import checked
the types of all 13 explicit public declarations. Each depends on
`propext`, `Classical.choice` and `Quot.sound`.
