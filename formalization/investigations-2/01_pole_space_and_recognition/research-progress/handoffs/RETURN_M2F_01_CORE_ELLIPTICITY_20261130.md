# E03-G return · The symbol of the physical gauge differential

30 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Sol 6.2/ultra was requested. Actual serving model
and effort are unavailable. Input checkout
`bcacf7aa9e3b53827c6f4cd542049ed4cb6f4113`.
[Physical conventions](../../notes/B02_PHYSICAL_REALIZATION_20261130.md) ·
[Marked transport](../../notes/B02_MARKED_JET_OVERLAP_20261130.md) ·
[Scientific A1, §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md) ·
[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedPhysicalEllipticity.lean)

For a positive normalized real four-dimensional covariant fibre \(t\) and a
real covector \(\xi\), `PoleFibreScale.physicalGaugePrincipalSymbol` is the
linear map to the scalar and actual negative eigenspace given by
\[
 \sigma_t(\xi)a=\left(-\langle \xi,a\rangle_t,\;\sqrt{2}\,P^-_t(\xi\wedge a)\right).
\]
The wedge is the determinant-normalized alternating two-form. It uses the
same bridge and orientation as the physical chiral differential.

In the kernel the scalar row gives \(\langle\xi,a\rangle_t=0\) and the
chiral row implies that \(b=\xi\wedge a\) is self-dual. Its square wedge
vanishes because the alternating fourfold product repeats a covector.
The metric–star identity gives \(\langle b,b\rangle_t=0\). The exterior
metric on this simple wedge is the two-by-two Gram determinant, so
\(\langle \xi,\xi\rangle_t\langle a,a\rangle_t=0\). Positivity for
nonzero \(\xi\) forces \(a=0\). Real dimensions four and \(1+3\) then
give bijectivity.

`markedGaugePrincipalSymbol` specializes this map to the original
Riemannian Hodge contract and the conformally scaled metric \(h=r^4g\)
at any point of the actual puncture, including its compact core.
`markedGaugePrincipalSymbol_rows` identifies the scalar row with
\(-\xi(a^{\sharp_h})\) and the chiral row with the original signed
projection. `markedGaugePrincipalSymbol_trace` identifies the scalar
row with minus the trace of the rank-one vector derivative.
`markedGaugePrincipalSymbol_bijective` and
`markedScaledGaugePrincipalSymbol_bijective` prove the fibre
bijections for \(D\) and \(rD\), respectively.

`markedGaugePrincipalSymbol_leibniz` identifies the fibre map with
the actual differential. For every smooth real function \(f\) and
global smooth one-form \(a\) on the same puncture it proves
\[
 D(fa)(x)=f(x)D(a)(x)+\sigma_x(df_x)a_x
\]
in the physical scalar and continuous two-form slots. The proof raises
the scaled potential with \(h\), uses the pinned divergence product
rule, and applies the Levi-Civita product rule to both terms of the
actual exterior derivative's covariant alternation. The conformal
pairing and star identities preserve the same signed negative target.
The interpolation and the Fredholm application on the global bundles
are separate steps.

## Verification

`lake build +SmoothPoincare.MasterTwo.WeightedPhysicalEllipticity`
passed with 4,218 jobs under Lean `4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. A scratch import checked the
explicit types and transitive axioms of all 14 named public declarations.
Each uses only `propext`, `Classical.choice`, and `Quot.sound`.
