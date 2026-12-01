# M2F-REPLAY-CUTOFF-PILOT · Independent verification

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Lead selected GPT-6.2 Astra/ultra. Reviewer configured
GPT-6.2 Sol/ultra. Actual serving identifier and effort unavailable. Starting
checkout `9e102441525e577ebf8d7b8da2fc540e599ec8eb`, Lean `v4.35.0-rc3`,
mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. Manifest SHA-256
`839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239`.
[Request](FIXED_CUTOFF_PILOT_REPLAY_REQUEST_20261130.md) · [Mathematical review](../../reviews/FIXED_CUTOFF_PILOT_REPLAY_20261130.md) · [Independent public client](../../reviews/FIXED_CUTOFF_PILOT_REPLAY_20261130.lean)

## First-edition E54 and earlier second-edition applications

After the 12,475-job public build, the earlier fixtures were rerun with
`lake env lean -j1` from the formalization directory. The eight outputs
match their earlier SHA-256 values. [Public build receipt](../../numerics/FIXED_CUTOFF_PILOT_LAKE_BUILD_20261130.txt) · [Earlier E54 receipt](../../../investigations/research-progress/handoffs/ED07_E54_VERIFICATION_20261127.md) · [Earlier coefficient receipt](COEFFICIENT_CORE_REPLAY_RETURN_20261130.md)

| Fixture | Output SHA-256 |
| --- | --- |
| [E54 public types](../../../investigations/research-progress/handoffs/ED07_E54_PUBLIC_TYPES.lean) | `803b910f609674d6f98268e8898ff665a6aa0bf130817cf8ddb7ced122a43cdc` |
| [E54 kernel](../../../investigations/research-progress/handoffs/ED07_E54_KERNEL_CHECK.lean) | `6698b140b45eee9de5c05ddbbaf3bd6c15541d6b953f99eeb90039b687f5f6e8` |
| [Marking, core and rank](../../../investigations/reviews/E53_MARKING_AND_CORE_CHECKS.lean) | `ba071d7c0b08e7bb9ef6a9c9925ade58dce6f5987ca36a1c627a088c6e3e173c` |
| [Metric and sign](../../../investigations/reviews/E53_METRIC_AND_SIGN_CHECKS.lean) | `586f51213ac5365515284aed8a9acf7c540debea7b8a1cd83233b5462b159751` |
| [E54 HMP](../../../investigations/reviews/E54_HMP_CHECKS.lean) | `e82b2aff36ce9f5a678f351e1c3053a62ab6b9eea9d47a0f1a1525251de3fc60` |
| [E54 physical cap](../../../investigations/reviews/E54_CAP_CHECKS.lean) | `2b81af43ad9ef665068c37529fc6b7c2a04d7571ccb50ab05f23f0219fcf3393` |
| [Native given-member application](../../reviews/NATIVE_APPLICATION_REPLAY_20261130.lean) | `e96a632915530c748510574576f3c7c1eb2d16728505e3437ff8a1ca98b4fcd1` |
| [Coefficient and core applications](../../reviews/COEFFICIENT_CORE_REPLAY_20261130.lean) | `d6f6d45c5f1b1a6264d4ceb1f22d4b8ba8dfce533eec98020b5b0cbf882354a7` |

The first two tests check 69 public type and axiom pairs and 287 loaded
kernel declarations from the seven E54 modules. The physical HMP and cap
fixtures exercise six and eight applications, respectively. Python 3 ran
the published `fractions.Fraction` source for all 64 cells. The minimum
is in cell zero and lies strictly between 117 and 118. The decimal
diagnostic is `117.77089016817209`. [Exact rational partition](../../../investigations/reviews/E54_SWITCH_READBACK.md)

## Candidate source identity

| Source at replay | SHA-256 |
| --- | --- |
| [Public import](../../../SmoothPoincare.lean) | `0f543ee22d56f0706e1516f05351999ed8acc2e9c1174ddbdf7c16c56d444147` |
| [Cutoff commutator](../../../SmoothPoincare/MasterTwo/AnnularCutoffRows.lean) | `1987f9e7c184bc5cb026b5585b6e94c3438a06ee8af3532b00b4178d3d3e99ff` |
| [Cutoff row bounds](../../../SmoothPoincare/MasterTwo/AnnularCutoffRowsBound.lean) | `65164accc04ccfbb3803b223789510dc51da849302a80970fb328c223c923aa0` |
| [Order-zero norm](../../../SmoothPoincare/MasterTwo/AnnularCutoffNorm.lean) | `7a255bc6eee960b519f06ba143b78ad93e468db05d67d7f6aa9e97449c932ec7` |
| [Ordered norm aggregation](../../../SmoothPoincare/MasterTwo/AnnularProductNorm.lean) | `4ec42dfddf8215ce3b66e7313772fc661d099bdd065e42e8282df843a73fc51a` |
| [Reduced inverse](../../../SmoothPoincare/MasterTwo/AnnularCutoffInverse.lean) | `b82db62dc80e8f8ad927617108292364d716a88af4da9e618c3bbb1323040af8` |
| [Curved scalar comparison](../../../SmoothPoincare/MasterTwo/SignedProductPatch.lean) | `e82d64e7658ebeaf3935557ba53c6a9971f2a474232e3fdf91075ac766bf5832` |
| [Oriented zero-period consequences](../../../SmoothPoincare/MasterTwo/SignedProductPilot.lean) | `37240c4c2f971511884fce21d01773b5397c4089bc9e107b813392e49a9196b1` |

The independent client imports only `SmoothPoincare`. The command
`lake env lean -j1 investigations-2/reviews/FIXED_CUTOFF_PILOT_REPLAY_20261130.lean`
exited zero without warnings. Eight exact public type probes and 18
axiom reports cover the public targets and ten independent applications.
The reports list `propext`, `Classical.choice` and `Quot.sound`.
Source SHA-256 is
`c726c78885aa8ab686aeebb3cb73216675803d94ef9373e2cf4a5718fdd19f05`.
Complete stdout SHA-256 is
`ef541299c23abe9d6047965acaf6559b39b224f907709ab6df60089aa542f38d`.

## Application scope

The annular client uses the actual fixed cutoffs and obtains all three
stages from one eventual radius and constant. It checks the negative
scalar commutator sign, the exact open-annulus input at stage zero, the
preceding cutoff norms at stages one and two, and the last lower-column
bound separately. The inverse is applied at weight $-1$ with its
normal marking, positivity, $H^3$ embedding, one-weight Fredholmness,
two signed null-space inclusions on the closed interval and both
de Rham vanishings supplied. This identifies the original marked
realization as the resulting equivalence. [Inverse](../../../SmoothPoincare/MasterTwo/AnnularCutoffInverse.lean)

The curved client checks both zero-period consequences in the same
physical measure and uses a nonconstant trial of residual $-4$ and a
separate charged net. The actual projected field and period are
identified by the written product geometry and oriented Stokes
calculation. The proper-patch estimate still needs the actual
two-face pointwise trace or a verified sample and modulus. The
fixed scalar has zeros on every full fibre. The mixed components
and the rest of the core remain separate measurement inputs for
nonvanishing of the original field. [Product derivation](../../03_signed_estimates_and_profile/notes/CURVED_PILOT_PROPAGATION_20261130.md)
