# M2F-01-E03-W · The marked weak domain and midpoint reductions

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Sol 6.2/ultra was requested for this bounded E packet.
Actual serving model and effort are unavailable. Input checkout `bcacf7a`.
The global equations use the original open puncture, real one-form source,
scalar plus physically negative two-form target and physical Riemannian
volume. [Reviewed marked realization](../../../reviews/MARKED_JET_OVERLAP_REVIEW_20261130.md) ·
[Scientific A1, §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility)

## Completed test equations

[WeightedMarkedWeakDomain.lean](../../../../SmoothPoincare/MasterTwo/WeightedMarkedWeakDomain.lean)
proves that the full family of global target tests detects membership in the
completed kernel. For a compactly supported smooth potential, kernel
membership is equivalent to pointwise vanishing of the actual gauge
differential. The full family of global source tests detects orthogonality to
the completed gauge range through their actual geometric images. The proofs
use density of the original inclusions and continuity of the Hilbert pairing.

The physical target norm at source weight `δ` has squared density
$r^{-4}(r^{-(\delta-1)})^2$ against physical volume. Multiplying both slots
of a physical dual test by $r^{2\delta+2}$ gives a test in the same smooth
compactly supported negative target and cancels this squared density in
the cross pairing. At the midpoint the multiplier is $r^{-1}$ and the
physical dual weight is $-3/2$. The physical integral with the original
scalar and two-form slots equals the weighted Hilbert inner product.
A compact smooth physical dual test has all the requisite weighted,
chirality and measurability data, and its reweighted inclusion is
orthogonal to the completed range exactly when it satisfies the original
`IsPoleGaugeWeakAdjointNull` predicate.

## Distinct midpoint suppliers

`PoleGaugeWeakRepresentative` specifies a completed target vector and
physical fields with almost-everywhere negative chirality, the existing
scalar and form-pairing measurability conditions and the complementary
weighted square-integrability. For every global target test it requires
integrability of the actual unweighted cross pairing and exact agreement
of its integral with pairing against the specified Hilbert vector.
For such a representative, `weakAdjointNull_iff` identifies the existing
physical predicate with orthogonality to the completed range. An
almost-everywhere zero representative gives the zero Hilbert vector
by density.

`markedGauge_midpoint_adjoint_of_weak` reduces the Hilbert annihilator
vanishing to representation of every annihilator vector and physical
almost-everywhere vanishing of every midpoint weak solution. The theorem
uses the represented weak equation for measurable fields. A general
section-space realization of the target completion and adjoint elliptic
regularity remain open.

`markedGauge_midpoint_primal_of_smooth` uses a different supplier.
A completed midpoint null vector must have a smooth solution of the
pointwise physical gauge equation, finite in the original weighted
Sobolev predicate, with its integrated first jet representing the vector
against all compact source tests. Given this realization and vanishing
of such smooth solutions, the completion has trivial kernel. The
smooth realization and geometric vanishing remain separate analytic
inputs. The Fredholm import and weight stability require their own
suppliers.

## Checks

`lake build SmoothPoincare.MasterTwo.WeightedMarkedWeakDomain` passed
without diagnostics with 4,238 jobs. An isolated import checked the
types of all 15 explicit public declarations. Each depends on
`propext`, `Classical.choice` and `Quot.sound`. The build used Lean
`v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and
DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.
