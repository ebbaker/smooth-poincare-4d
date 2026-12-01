# Compact primitive, marked inverse and first-cap interface verification

1 December 2026, America/New_York. Prepared for Edward B. Baker III with Codex assistance at 6945e9e9c890f5326ae83daf277f01591caeb7c4 on top of the [relative-boundary working tree](../continuation-notes/WHOLE_FORMALIZATION_AFTER_RELATIVE_BOUNDARY_20261201.md). The selected lead was GPT-6.2 Astra/ultra. The six bounded helper assignments requested GPT-6.2 Sol/ultra. Independent serving telemetry was unavailable. [Tasks](../research-progress/handoffs/PRIMITIVE_INTERFACE_REQUEST_20261201.md) · [Handoff](../continuation-notes/WHOLE_FORMALIZATION_AFTER_SMOOTH_PRIMITIVE_20261201.md)

## Build and source scope

The pinned default Lake build passed with 12,580 jobs. Lean v4.35.0-rc3 (470d5ce1400764999581fd26d5d72b00d990b0f4), mathlib c55e6e786f49471c72fbddbec5415808896aec1e and DifferentialGeometry 788efe97894474c032de6dfb1289d515f613d15a match the handoff. The Lake manifest SHA-256 is 839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239. [Build output](PRIMITIVE_INTERFACE_LAKE_BUILD_20261201.txt) · [Manifest](../../lake-manifest.json)

The new primitive detector takes a closed form and zero periods on all smooth real two-cycles of its own compact manifold. The smooth homotopy-sphere application requires just a *topological* homotopy equivalence for its topological argument. At the marked inverse, the single-weight, primal persistence and adjoint persistence arguments occur separately in the public signature. [Geometric proof reading](../reviews/COMPACT_PRIMITIVE_READING_20261201.md) · [Integrated theorem](../../SmoothPoincare/MasterTwo/CompactPeriodPrimitive.lean)

The signed application uses the original first-cap member $Lu_1$ and weight $-3/2$. The Lean statements cover the isometry from compact-test hypotheses, sign of its residual pairing, dual mismatch, both face nets, strict angular allowance and the angular coefficient in the actual positively oriented compact frame. The physical realization of the transfer, weak closure, Green formula, pole limit, uniqueness of continuation, and interpolation modulus have written derivations and a non-author reconstruction. The existing signed data leave the normalized pole component unmeasured. [Physical replay](../reviews/PHYSICAL_INTERFACE_REPLAY_20261201.md) · [Marked calculations](../03_signed_estimates_and_profile/notes/FIRST_CAP_INTERFACE_20261201.md)

## Public import and kernel replay

The two independent runs gave byte-identical outputs for all four clients. The public importer covered 67 declarations in twelve modules. All 67 report exactly `propext`, `Classical.choice` and `Quot.sound`. The traversal checked 159 loaded constants for forbidden transitive axioms, rejecting any new axiom declaration. It counted separately 150 compiler-only private implementation names without loaded kernel declarations. The new client applies 12 theorems, including smooth degree-two vanishing on the first-edition carrier, solvability at weight $-1$, the signed angular coefficient in the marked frame, and the different net charges at the common corner. The [review](../reviews/PRIMITIVE_INTERFACE_REPLAY_20261201.md) records the inherited applications and scientific controls.

| Replay output | SHA-256 |
| --- | --- |
| [New public types and axiom reports](PUBLIC_PRIMITIVE_INTERFACE_20261201.txt) | 05a99d220693ea5ebf686c14d866e4d1cf17ae2d173535ed501ddff26073bacf |
| [All loaded declarations in the twelve modules](KERNEL_PRIMITIVE_INTERFACE_20261201.txt) | 181fa81c5576cfdc5878fc886832d4c76737d8b1088397e10daa1968c8728e39 |
| [New application client](PRIMITIVE_INTERFACE_REPLAY_20261201.txt) | 573dd841e299f713f38872bfe2b598d69ae6c50d69138bf02f9be87b2c09aa68 |
| [Additional marked current and surface applications](PRIMITIVE_INTERFACE_INHERITED_APPLICATIONS_20261201.txt) | 1d0876d9a498bb98d527ba48529028324e8282406d37d9988bf4ecacd6b72395 |

## Blueprint statement and proof marks

Both PDFs and websites rebuilt and both PDFs passed Ghostscript's stop-on-error parse. Two independent runs of the source-to-render validator agreed on the following counts and the per-label status records.

| Edition | PDF and chapter labels | Graph statement/proof nodes | Rendered edges | Reachable declared dependencies | Distinct Lean links in each HTML view |
| --- | ---: | ---: | ---: | ---: | ---: |
| [First](PRIMITIVE_INTERFACE_FIRST_BLUEPRINT_20261201.json) | 280 | 265 | 299 | 371 | 975 |
| [Second](PRIMITIVE_INTERFACE_SECOND_BLUEPRINT_20261201.json) | 183 | 183 | 227 | 298 | 551 |

The compact detection, conditional inverse, transfer and pole coefficient carry checked proof marks. The full weighted theorem, given-member sign, fixed-boundary geometric inputs, actual-inside and relative-filling existence, A2 and the universal endpoint retain their stated scopes. The three E54 applications were rechecked at the unchanged entry, recognition and attainment scopes. The repository-wide link checker found six pre-existing line-number links in an archived partial conversation from investigation 09. All new record links resolved. The scoped Git whitespace check passed.

## Reproduction

Run from the shared formalization package with the pinned dependencies and blueprint environment.

~~~sh
lake build
lake env lean -j1 investigations-2/numerics/PUBLIC_PRIMITIVE_INTERFACE_20261201.lean
lake env lean -j1 investigations-2/numerics/KERNEL_PRIMITIVE_INTERFACE_20261201.lean
lake env lean -j1 investigations-2/reviews/PRIMITIVE_INTERFACE_REPLAY_20261201.lean
lake env lean -j1 investigations-2/reviews/PRIMITIVE_INTERFACE_INHERITED_APPLICATIONS_20261201.lean
make -C blueprint all
make -C blueprint-2 all
python3 investigations-2/numerics/PRIMITIVE_INTERFACE_BLUEPRINT_CHECK_20261201.py blueprint
python3 investigations-2/numerics/PRIMITIVE_INTERFACE_BLUEPRINT_CHECK_20261201.py blueprint-2
~~~

The [independent review](../reviews/PRIMITIVE_INTERFACE_REPLAY_20261201.md) gives the E54 and other inherited fixture paths, input versions, computational checks and geometric boundaries. The repository refresher and exact-thread app reader could not retrieve a verified source for this conversation. The [selected public text](../chat-histories/UNREGISTERED_PARTIAL_PRIMITIVE_INTERFACE_20261201.md) is unregistered.
