# M2F-REPLAY-COEFF-CORE · Independent verification

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Reviewer serving model and effort unavailable.
Starting checkout `fa997b9bb68cafb27f677c09934a5c328163dd79`. Toolchain
`v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and
DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.
Manifest SHA-256 `839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239`.
[Request](COEFFICIENT_CORE_REPLAY_REQUEST_20261130.md) · [Mathematical review](../../reviews/COEFFICIENT_CORE_REPLAY_20261130.md) · [Independent Lean client](../../reviews/COEFFICIENT_CORE_REPLAY_20261130.lean)

## Replayed fixtures

After the pinned 12,469-job public build, the following checks ran from
`formalization/`. Each reported exit status zero. The SHA-256 values
are of complete standard output.

| Fixture under `lake env lean -j1` | Output SHA-256 |
| --- | --- |
| [ED07_E54_PUBLIC_TYPES.lean](../../../investigations/research-progress/handoffs/ED07_E54_PUBLIC_TYPES.lean) | `803b910f609674d6f98268e8898ff665a6aa0bf130817cf8ddb7ced122a43cdc` |
| [ED07_E54_KERNEL_CHECK.lean](../../../investigations/research-progress/handoffs/ED07_E54_KERNEL_CHECK.lean) | `6698b140b45eee9de5c05ddbbaf3bd6c15541d6b953f99eeb90039b687f5f6e8` |
| [E54_HMP_CHECKS.lean](../../../investigations/reviews/E54_HMP_CHECKS.lean) | `e82b2aff36ce9f5a678f351e1c3053a62ab6b9eea9d47a0f1a1525251de3fc60` |
| [E54_CAP_CHECKS.lean](../../../investigations/reviews/E54_CAP_CHECKS.lean) | `2b81af43ad9ef665068c37529fc6b7c2a04d7571ccb50ab05f23f0219fcf3393` |
| [NATIVE_APPLICATION_REPLAY_20261130.lean](../../reviews/NATIVE_APPLICATION_REPLAY_20261130.lean) | `e96a632915530c748510574576f3c7c1eb2d16728505e3437ff8a1ca98b4fcd1` |
| [COEFFICIENT_CORE_REPLAY_20261130.lean](../../reviews/COEFFICIENT_CORE_REPLAY_20261130.lean) | `d6f6d45c5f1b1a6264d4ceb1f22d4b8ba8dfce533eec98020b5b0cbf882354a7` |

The new client imports only `SmoothPoincare` and ran as
`lake env lean -j1 investigations-2/reviews/COEFFICIENT_CORE_REPLAY_20261130.lean`.
It produced 12 exact public type and axiom pairs and 12 client axiom
reports. Every report lists `propext`, `Classical.choice` and
`Quot.sound` only. The run had no warnings. Its source SHA-256 is
`4757daa22a805cbce1dcb0ccd919f240f1b99664be7c3348adba5dd954378f79`.
The assembled coefficient inverse and signed trial sources have SHA-256
`f35fa8e1485b87012448a05b8602120e486fb181901b484912c9556d700cdb0b`
and `e00f89fe2c804ea3020652bf89a206ac1f3684f6368509985fb34c289c69e63a`,
respectively.

Python 3 also ran the published `fractions.Fraction` script enclosed in
the width-(1/15) review. The minimum occurs in cell zero of 64 and is
strictly between 117 and 118 by exact rational comparison. The decimal
diagnostic is `117.77089016817209`. The physical entry budget, the actual
HMP upper cancellation and the nonflat original-type cap return retain
the scopes in the E54 statement map. [Exact script](../../../investigations/reviews/E54_SWITCH_READBACK.md) · [First-edition receipt](../../../investigations/research-progress/handoffs/ED07_E54_VERIFICATION_20261127.md)

A source readback of the edition-seven chapter found separate checked
statement and proof marks on `prop:ed54-relative-trace`,
`prop:ed54-widened-switch` and `prop:ed54-measured-cap`. Both
`prob:ed07-universal-entry` and `prob:ed07-entered-recognition`
remain open. The measured cap proof explicitly retains the independent
nonflat fixed-type requirements. [First blueprint chapter](../../../blueprint/src/edition_seven_entry_and_marked_recognition.tex)

## Annular coefficient estimate

The new client uses the exact physical scalar and signed chiral rows.
Its concrete tests include the mixed derivative word `[2,1]` in the
last row, a half-budget estimate at every order through two for all
sufficiently large radii, and the cutoff-floor projection of the assembled
annular input. The further reduced inverse is applied at the midpoint
with the two null-space inclusions supplied by reflexivity. Fredholmness,
both smooth de Rham vanishings, the marked geometric inputs, the
cutoff commutator and order-three embedding remain in this tested
application. [New marked inverse](../../../SmoothPoincare/MasterTwo/AnnularCoefficientInverse.lean)

## Supplied compact-core data

The B08 pilot has a negative second-cap trial margin even before the net
cost is charged. Its compact first-cap product region has a nonzero
Weyl entry in the original metric, and belongs to the exact complementary
core of the original pole end. This obstructs a cover by domains on which
the current conformally Euclidean E03 comparison applies. The round
control gives a full cover in its fixed class, with the original
normal-coordinate marking and exact bracket (1-\sqrt3/4>1/2).
The checked compact-cover implication uses a furnished positive
projection on every closed region for one member of the marked pole
space. Fixed-boundary action, parametrization of the compact inside,
relative filling and universal existence retain their own prerequisites.
[Owner calculation](../../03_signed_estimates_and_profile/notes/COMPACT_CORE_TRIAL_20261130.md) · [Native marked end](../../../SmoothPoincare/MasterTwo/SignedPoleEnd.lean)

The second blueprint has separate checked statements and proofs for the
original-row product, the inverse with that product supplied and the two
finite trial margins. The original full weighted inverse and universal
existence remain open. The new round Lean client checks the constant
Euclidean column and its whole closed domain. The geometric round
identification and B08 cap and shell measurements are mathematical
replays. [Pole blueprint](../../../blueprint-2/src/pole_space.tex) · [Signed blueprint](../../../blueprint-2/src/signed_estimates.tex)
