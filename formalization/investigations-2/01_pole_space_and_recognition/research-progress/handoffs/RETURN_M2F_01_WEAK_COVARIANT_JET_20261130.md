# M2F-01 · Physical weak covariant first jet

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November
2026 (America/New_York). Bounded E03-J helper packet (dispatch E02) on checkout `5d8c849`.
The serving model and effort are unavailable. The fixed inputs are the
[physical value representative](../../../../SmoothPoincare/MasterTwo/WeightedPotentialRepresentative.lean)
and the original real
[weighted Sobolev test completion](../../../../SmoothPoincare/MasterTwo/WeightedPunctureCompletion.lean).
The marked metric, weight and physical measure follow the
[A1 conventions, §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility).

## Result

[WeightedWeakCovariantJet.lean](../../../../SmoothPoincare/MasterTwo/WeightedWeakCovariantJet.lean)
uses the same puncture, smooth metric \(h\), globally positive marked radius
\(r\), and original \(dV_h\). For every real weight and every vector \(z\) of
`PoleGaugeSobolevCompletion`, it produces a tangent value field \(A\) and a
field \(J_x:T_xX\to T_xX\) in the actual tangent endomorphism fibres. A
single sequence of the original compact smooth potential tests converges
to \(z\) and converges almost everywhere in value and in every directional
contraction of the tensor. The tensor on smooth inputs is
\(\nabla^h(a^\sharp)\), using the existing physical Levi-Civita derivative.

The pointwise weighted square is the sum of the value energy with density
\(r^{-2\delta-4}\) and the Hilbert–Schmidt first-jet energy with density
\(r^{-2\delta-2}\), both against physical volume. For every original smooth
potential \(b\), the integrated square of its difference from \((A,J)\)
is exactly \(\|\iota b-z\|^2\). Thus every approximation in the original
Sobolev norm has weighted \(L^2\) convergence in both slots. The pair is
unique up to physical-volume almost-everywhere equality. Its value
realizes the existing `RepresentsMarkedValue` using the common sequence.

For smooth tangent fields \(X,B\) with \(X\) compactly supported, the
completed tensor obeys the physical weak identity
\[
\int_X h(JX,B)\,dV_h
 =-\int_X h\bigl(A,\nabla^h_X B+(\operatorname{div}_h X)B\bigr)\,dV_h .
\]
Both integrands are integrable. The direction field supplies localization
and the divergence correction uses the same physical volume. The proof
first uses metric compatibility and compactly supported integration by
parts on the original smooth tests. Weighted \(L^2\) control against the
reciprocal-weighted compact tests then passes both sides to the limit.

The construction uses orthonormal frames pointwise in each fibre. Smooth
Sobolev energies supply measurability of the scalar weighted distances
without requiring a smooth global tangent frame. Summable scalar \(L^2\)
increments give a pointwise limit in the finite-dimensional fibres and a
common majorant. Dominated convergence gives the norm identity.

## Scope

The compact-direction identities give the covariant weak derivative for
each pair obtained from the original completion. The converse density
statement for arbitrary locally weak \(W^{1,2}\) sections of finite global
energy, chartwise Sobolev comparison, elliptic regularity, and identification
of every chiral target test with its geometric transpose remain separate
obligations. The packet uses the real smooth Riemannian puncture and
sigma-compactness, and uses boundarylessness for the physical Green identity.

## Declaration map

- `exists_representsMarkedCovariantJet` supplies the representative of each
  completed potential. `markedJetDistance_sq` identifies the physical
  energies and `RepresentsMarkedCovariantJet.tendsto_error_sq` gives
  convergence for every smooth approximating sequence.
- `representsMarkedCovariantJet_smooth` identifies the classical fields.
  `RepresentsMarkedCovariantJet.exists_pointwise` supplies a sequence for
  both slots and `RepresentsMarkedCovariantJet.ae_unique` proves uniqueness.
- `RepresentsMarkedCovariantJet.representsMarkedValue` gives the earlier
  value-test interface. `RepresentsMarkedCovariantJet.integral_covariantAlong_eq_neg`
  uses the actual physical derivative of the localized test and its
  divergence correction.

## Verification

`lake build SmoothPoincare.MasterTwo.WeightedWeakCovariantJet` passed with
9,398 jobs under Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The module has five linter
warnings about unused section variables.
An importing `lake env lean` audit replayed `#check` and `#print axioms` for
the classical value and tensor and all eight declarations above. Every
audited declaration uses only `propext`, `Classical.choice` and `Quot.sound`.
The audited module SHA-256 prefix is `124ce95095ae`. The value representative
and Sobolev completion input prefixes are `8c5093264042` and
`d26cb55cd915`, respectively.

Lead integration subsequently removed the five unused assumptions with scoped `omit` declarations. The final public inventory and package build are recorded in the [milestone verification](../../../numerics/ATLAS_GREEN_VERIFICATION_20261130.md).
