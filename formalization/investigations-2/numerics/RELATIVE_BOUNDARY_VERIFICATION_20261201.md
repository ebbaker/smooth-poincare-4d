# Verification of both editions after compact relative smoothing

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance, starting at 6945e9e9c890f5326ae83daf277f01591caeb7c4 with the earlier simplex Stokes working tree. Selected lead GPT-6.2 Astra/ultra. Six bounded GPT-6.2 Sol/ultra helpers worked on disjoint outputs, including a separate application reviewer. Exact serving settings unavailable. [Frozen tasks](../research-progress/handoffs/RELATIVE_BOUNDARY_REQUEST_20261201.md) · [Independent review](../reviews/RELATIVE_BOUNDARY_REPLAY_20261201.md) · [Two-edition handoff](../continuation-notes/WHOLE_FORMALIZATION_AFTER_RELATIVE_BOUNDARY_20261201.md)

## Builds and kernel evidence

The final default incremental build from the shared package succeeded with 12,568 jobs. Lean is v4.35.0-rc3, mathlib is c55e6e786f49471c72fbddbec5415808896aec1e and DifferentialGeometry is 788efe97894474c032de6dfb1289d515f613d15a. The manifest SHA-256 is 839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239. The original toolchain, manifest, package configuration and pinned checkouts were preserved. [Build](RELATIVE_BOUNDARY_LAKE_BUILD_20261201.txt) · [Manifest](../../lake-manifest.json)

| Check | Coverage and result | SHA-256 of output |
| --- | --- | --- |
| [Public importer](PUBLIC_RELATIVE_BOUNDARY_20261201.lean) | Every one of 204 public names in the 24 affected modules elaborated. All 204 transitive axiom reports gave exactly propext, Classical.choice and Quot.sound. [Full signatures](PUBLIC_RELATIVE_BOUNDARY_20261201.txt) | a57620c9839f6d69802ce21486f66eef42b391d5b34cf4b204a5320f1ff1ab97 |
| [Kernel traversal](KERNEL_RELATIVE_BOUNDARY_20261201.lean) | All 379 loaded constants passed. The audit rejects axiom declarations and any transitive axiom outside the same three. It separately counts 872 compiler-only private names without a loaded declaration. [Per-module counts](KERNEL_RELATIVE_BOUNDARY_20261201.txt) | dab77552cbf28cbd6ca98cf72fec324f335ed128453b142c627e66ff3db11c30 |
| [Independent application client](../reviews/RELATIVE_BOUNDARY_REPLAY_20261201.lean) | 24 applications, 30 public signature probes and 53 exact standard-axiom reports passed. [Client output](RELATIVE_BOUNDARY_REPLAY_20261201.txt) | 014b96a3fd6a6dd1f9c0f02b373b7fb6b1ff7bcb0736b700398e3188db86ffd4 |

The independent runs of the 204-name public importer and the 379-constant kernel traversal matched the two published outputs byte for byte.

The compact client applies relative filling directly to a given continuous three-chain and smooth two-chain in the first-edition homotopy-sphere carrier. It checks agreement of all four faces on a tetrahedron with a cusp in the interior, supported defect removal, the round-control retraction, compact degree-two de Rham vanishing conditional on smooth detection alone and unique solvability of the original operator at weight $-1$ under its remaining hypotheses. The signed clients check the actual product-coordinate derivative, strict unused-energy gap, both closed faces and their corner. Separate fixed-boundary examples test the physical clock. [Source comparison and controls](../reviews/RELATIVE_BOUNDARY_REPLAY_20261201.md)

The physical identification of the scalar derivative with the codifferential uses the original written metric computation. Compact Stokes, the kernel representation, support, bump sign and the unused-region bound enter with the owner's specified solution and normalization. The two readers independently recovered the angular derivative and the unused-energy estimate. The test leaves zero strictly inside its interval for the original mixed direction. [Physical derivation](../03_signed_estimates_and_profile/notes/EXTERIOR_COMPACT_DIRECTION_20261201.md) · [Signed application](../03_signed_estimates_and_profile/notes/EXTERIOR_COUPLED_OBSERVATION_20261201.md)

## Blueprints and first-edition applications

Both PDFs and both websites were rebuilt from their respective TeX sources. Ghostscript parsed both PDFs with stop-on-error. First edition verification matched 280 PDF and HTML labels, 975 distinct Lean declarations and 371 declared dependency relations. Second edition verification matched all 179 PDF theorem destinations, chapter labels and graph nodes, checked 527 Lean source links in each of the chapters and graph, and verified reachability for all 288 declared dependencies. The full second graph has 222 rendered edges. All 179 statement/proof status pairs were compared against the source, graph and chapters. The separate spot replay compared 30 statuses and 93 source anchors, including the open compact detection, weighted, recognition and universal nodes. [First-edition receipt](RELATIVE_BOUNDARY_FIRST_BLUEPRINT_CHECKS_20261201.json) · [Second-edition receipt](RELATIVE_BOUNDARY_BLUEPRINT_CHECKS_20261201.json)

The E54 importer rechecked 69 public names and 287 loaded constants, six marked-HMP applications, eight Euclidean-cap checks and the exact 64-cell widened switch. Its minimizing cell was 0, with both full signed costs above budget. Entry, recognition on the entered type and nonflat attainment retain their original hypotheses. [Four E54 output hashes and their sources](../reviews/RELATIVE_BOUNDARY_REPLAY_20261201.md)

## Reproduction

From the package directory run the following after installing the pinned dependencies.

```sh
lake build
lake env lean investigations-2/numerics/PUBLIC_RELATIVE_BOUNDARY_20261201.lean
lake env lean investigations-2/numerics/KERNEL_RELATIVE_BOUNDARY_20261201.lean
lake env lean investigations-2/reviews/RELATIVE_BOUNDARY_REPLAY_20261201.lean
make -C blueprint all
make -C blueprint-2 all
```

The repository-wide link check examined 44,136 links in 25 branches and reported six archived line-number links in investigation 09's earlier partial chat record. All six lie outside the files changed for this milestone. The scoped tracked diff passed its whitespace check.

The repository refresher found no exact local thread source. The exact-thread app reader also failed. Selected public messages are available in the [unregistered partial record](../chat-histories/UNREGISTERED_PARTIAL_RELATIVE_BOUNDARY_20261201.md).
