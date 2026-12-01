# Verification of compact periods and the signed first-cap trial

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance, starting at `31ec30b9b93e4963db1010ce09ed86c673137164` with the previous punctured-degree-one and retained-mode work present. Lead selection GPT-6.2 Astra/ultra. Three bounded E assignments used GPT-6.2 Sol/ultra for the smooth chain calculation, first-cap trial, and independent application review. Exact serving settings unavailable. The lead supplied singular cochain exactness, cubical Stokes and the integrated original-inverse application. [Current handoff](../continuation-notes/WHOLE_FORMALIZATION_AFTER_COMPACT_TWO_20261130.md) · [Independent review](../reviews/COMPACT_TWO_FIRST_CAP_REPLAY_20261130.md)

## Pinned rebuild

The shared incremental build passed all 12,528 jobs with Lean `4.35.0-rc3` at `470d5ce1400764999581fd26d5d72b00d990b0f4`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. The toolchain, manifest and Lake configuration match HEAD. The manifest SHA-256 is `839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239`. The first and second master source digests are `f9565d8e5a439f355521513cf78d55670b20e65850eb661e60bea1379737374e` and `5f84754c179041f64cfdd71da66e3248b8a8a19dc6283f1ca35f04f489c69bba`. A1 and the original coupled B08 source digests are `db13563024da1a55899c724c3ba0034e9b98beda2549afa4a5cdfe455ec0accd` and `dc1c39a9bd5575130585431fec23be03ff3d52c1d90044b8fd5f320c5c39b9c1`. [Build log](COMPACT_TWO_LAKE_BUILD_20261130.txt) · [Manifest](../../lake-manifest.json)

## Integrated source versions

| Lean module | SHA-256 |
| --- | --- |
| [CompactSphereHomology](../../SmoothPoincare/MasterTwo/CompactSphereHomology.lean) | `e1d34517c55382e6b95ed02311cf2aa2b1146d6b445cb541e349a4a0a9733c6e` |
| [CompactDegreeTwoPeriods](../../SmoothPoincare/MasterTwo/CompactDegreeTwoPeriods.lean) | `d683dfd72dbec19917e0cf3bd06a7492259f881b3ec9b417998dd61c494c87c2` |
| [CompactPeriodStokes](../../SmoothPoincare/MasterTwo/CompactPeriodStokes.lean) | `8e25776f6beb53c2a8014874f58416dc447c9e6e655d2f7af81a1e32f3c4777c` |
| [CompactDegreeTwoInverse](../../SmoothPoincare/MasterTwo/CompactDegreeTwoInverse.lean) | `8b411907ce263b562156752e853f439b60387387053f4e48859391dd8f5d49ef` |
| [FirstCapResidualMeasurement](../../SmoothPoincare/MasterTwo/FirstCapResidualMeasurement.lean) | `8693472cceab8d3bd8d9f85d430cf7ce71b2e39112c97aebf03bf9cb855e3a67` |

## Public types

The public import was checked from a separate Lean file using the compiled inventory of all five added modules. The independent reviewer reran the full public checker and reproduced stdout byte for byte, SHA-256 `e5eb8b56717dbc5a94f0b02fb0349f94d2af03167365b9ac0a90a5478890890e`. The probes print the explicit type and the axiom dependencies for all 46 public names (29 smooth-period declarations, two singular results, two Stokes results, one integrated inverse and 12 signed measurements), including structure projections and recursors. The singular result allows any abelian coefficient group. Real two-cocycles are evaluated on integral chains, and the smooth integration complex uses real coefficients in the category of abelian groups. The extension of a smooth homology period is additive. The inverse returns a real continuous linear equivalence whose map equals the original realization. [Probes](PUBLIC_COMPACT_TWO_AUDIT_20261130.lean) · [Elaborated types](PUBLIC_COMPACT_TWO_AUDIT_20261130.txt)

## Kernel axioms

The checker traverses the loaded environment, rejects an added axiom declaration and accepts only `propext`, `Classical.choice` and `Quot.sound` in transitive dependencies. All 46 public axiom reports list exactly those three axioms. All 87 loaded constants passed. The independent reviewer reran the kernel checker and reproduced stdout byte for byte, SHA-256 `bc2e767844fa69d097c21af1406da0f7b13b0e3c13d50d4415a549bfc4239c88`. The module counts were 59 for smooth periods, two for singular topology, four for cubical Stokes, one for the integrated inverse and 21 for the first-cap measurements. The checker identified 103 compiler-only private implementation names. An independent cross-reader of the four compact modules also checked the compact supplier, cube orientation, original realization, both analytic arguments and the public axiom output of eight selected declarations. [Kernel checker](KERNEL_COMPACT_TWO_AUDIT_20261130.lean) · [Kernel counts](KERNEL_COMPACT_TWO_AUDIT_20261130.txt)

## Independent applications

The independent client uses the first-edition carrier, derives a real singular one-cochain primitive, evaluates the compact smooth period implication, and specializes the original marked inverse at $\delta=-1$ with both analytic arguments. It tests cubical Stokes in degree two and signed volume measurement on the full pair of closed faces. The 13 new applications and 23 probed public types generated 36 axiom reports, all using exactly the three standard axioms. The lead and the independent reviewer reproduced identical stdout, SHA-256 `19c2c1c5da9947e705e6450644ecb86f4fd86b7b506ab7436d7d67daad42ab0e`. Eleven previous application fixtures reproduced their recorded stdout. The prior 20-type and 36-constant puncture/retained-mode audit outputs also matched byte for byte. The independent calculation checks the original cutoff, product volume, connection shear and actual residual constants used for the explicit retained interval. The residual radius is $56{,}600{,}000{,}000$, the true sphere mean is zero, and the strict omitted-mode allowance is $1/256$. Signed-centre enclosures and the charge obstruction are applications to this member under the physical inputs. [Independent client](../reviews/COMPACT_TWO_FIRST_CAP_REPLAY_20261130.lean) · [Replay output](COMPACT_TWO_FIRST_CAP_REPLAY_20261130.txt) · [Scientific derivation and input scope](../03_signed_estimates_and_profile/notes/FIRST_CAP_RESIDUAL_MEASUREMENT_20261130.md)

## Three E54 applications

The independent reviewer reran the 64-cell rational long-cuff switch test, the original HMP attaching tube and framed meridian, and the capped Euclidean member. The exact minimum is in $(117,118)$ on cell zero. E54's 69 public declarations again produced SHA-256 `803b910f609674d6f98268e8898ff665a6aa0bf130817cf8ddb7ced122a43cdc`. The seven-module kernel checker again passed for 287 loaded constants, with 662 compiler-only private names. Universal entry, both cancellations and actual filled closing, and nonflat fixed-type attainment retain their separate hypotheses. [E54 baseline, clients and pins](../../investigations/research-progress/handoffs/ED07_E54_VERIFICATION_20261127.md)

## First-edition blueprint marks

The first PDF and website were rebuilt. All 280 labels, 975 distinct Lean declarations across 979 source occurrences, 371 dependencies and the six E54 checked/open statuses passed the audit. Its 71-page PDF parsed with Ghostscript. The web graph has 265 vertices and 299 edges. [First-edition receipt](COMPACT_TWO_FIRST_BLUEPRINT_CHECKS_20261130.json)

## Second-edition blueprint marks

The second PDF and website were rebuilt from the final compiled source index. The six new checked statements and their proofs cover singular degree two, cubical Stokes, the compact smooth period criterion, the conditional inverse, the measured trial and the charged two-face criterion. The compact smooth comparison and the actual sign of the given member are open. The 44-page PDF passed Ghostscript, and each of 169 PDF labels resolved to its labelled page. All 115 statement and 114 proof marks match the rendered chapter and graph. Both chapter and graph resolve 471 Lean declarations into 207 compiled source modules. All 273 dependency pairs are reachable in the acyclic 169-node, 213-edge graph. The sole TeX overflow is an inherited 0.36 pt line in the metric-preservation paragraph. The independent check also inspects fixed-boundary action, the independently parametrized inside, prescribed relative filling, global recognition and the universal question. [Second-edition receipt](COMPACT_TWO_BLUEPRINT_CHECKS_20261130.json)

## Repository checks

The whitespace check passed. The repository hygiene scan reports six inherited file-and-line links in the investigation 09 partial chat. The previous receipt records the same six issues. All six first-edition receipt hashes and all 22 second-edition receipt hashes match the final artifacts. [Previous hygiene finding](PUNCTURED_RIM_VERIFICATION_20261130.md#commands)

## Replay commands

From the pinned `formalization/` package, run the following checks.

```sh
lake build
lake env lean -j1 investigations-2/numerics/PUBLIC_COMPACT_TWO_AUDIT_20261130.lean
lake env lean -j1 investigations-2/numerics/KERNEL_COMPACT_TWO_AUDIT_20261130.lean
lake env lean -j1 investigations-2/reviews/COMPACT_TWO_FIRST_CAP_REPLAY_20261130.lean
lake env lean -j1 investigations/research-progress/handoffs/ED07_E54_PUBLIC_TYPES.lean
lake env lean -j1 investigations/research-progress/handoffs/ED07_E54_KERNEL_CHECK.lean
make -C blueprint
make -C blueprint-2
```
