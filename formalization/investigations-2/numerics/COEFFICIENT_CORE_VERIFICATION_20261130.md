# Verification of the fixed-annulus supplier and the E03 trials

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Starting checkout `fa997b9bb68cafb27f677c09934a5c328163dd79` and the working native-chart milestone. Selected research lead GPT-6.2 Astra/ultra. Bounded writers and the independent application reviewer were configured GPT-6.2 Sol/ultra. Actual serving model and effort unavailable. First and second master manuscript SHA-256 values were `f9565d8e5a439f355521513cf78d55670b20e65850eb661e60bea1379737374e` and `c3a711382c41443eac808b2039d436ba9526364efec93a0c70b4725eab2cfa9e`. The B08 trial source SHA-256 was `dc1c39a9bd5575130585431fec23be03ff3d52c1d90044b8fd5f320c5c39b9c1`. [Two-edition handoff](../continuation-notes/WHOLE_FORMALIZATION_AFTER_COEFFICIENT_PRODUCT_20261130.md)

## Rebuild

The public package imports the reduced inverse and the signed core trial. Running `lake build` in the shared pinned package passed with 12,469 jobs. This was an incremental build. The toolchain is `leanprover/lean4:v4.35.0-rc3`, mathlib is `c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry is `788efe97894474c032de6dfb1289d515f613d15a`. Manifest SHA-256 is `839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239`. [Build output](COEFFICIENT_CORE_LAKE_BUILD_20261130.txt) · [Public import](../../SmoothPoincare.lean)

## Public types

A compiled-environment inventory enumerated all 85 public declarations of the six new modules, including structure projections and recursors. Through the public import, each elaborated type and its axiom report were printed and checked. Output SHA-256 was `4dca73afc76cb2a6230ebce3af58bf4403804c67e23657878544437c9d6c700b`. The 80-declaration native public fixture also reproduced its previous stdout, SHA-256 `e34911430175a6dbc0f789459afdb3c27cfa458c2dff5e7f021b7e1f7fb059fe`. [Public type commands](PUBLIC_COEFFICIENT_CORE_AUDIT_20261130.lean) · [Elaborated types](PUBLIC_COEFFICIENT_CORE_AUDIT_20261130.txt)

## Kernel axioms

The separate audit checked 164 loaded kernel constants across the six modules. It rejects new axiom declarations and any transitive dependency outside `propext`, `Classical.choice` and `Quot.sound`. It counted 26 compiler-only private names separately. Output SHA-256 was `889063d9f9a48429e9669fe07fb1e4227bc6b6d8a1f530b8ed75e1b27f79e1f1`. [Kernel audit](KERNEL_COEFFICIENT_CORE_AUDIT_20261130.lean) · [Per-module counts](KERNEL_COEFFICIENT_CORE_AUDIT_20261130.txt)

## Original coefficient-product application

The marked norm estimate uses the actual radius-$R$ coefficients through order two on the closed shell and a smooth four-column supported inside the open shell. One regularity floor works for every positive tolerance. For any chosen tolerance the actual full coefficient table is eventually that close. The new inverse consumes the estimate through the existing input structure, with positive floor at least the commutator floor, and half-budget absorption. It keeps the original Hodge contract, completed operator and weight interval. The independent client tests a non-axis chiral row, a mixed order-two derivative in the fourth output, the half-budget estimate with its radius quantifier, and the resulting inverse at the midpoint. [Coefficient return](../01_pole_space_and_recognition/research-progress/handoffs/COEFFICIENT_PRODUCT_RETURN_20261130.md) · [Independent client](../reviews/COEFFICIENT_CORE_REPLAY_20261130.lean)

## Compact-core applications

On the minus Miller–Schupp pilot the second-cap kernel moments are exactly one for the specified trial, while the oriented flux forces $E^2>191$. Lean checks that the resulting signed bracket at $\ell=1/50$ is below $-20000$. An open flat-disk times unit-sphere piece in the first cap has a nonzero horizontal Weyl component. Its geometry obstructs the required conformally Euclidean chart cover. Neither conclusion determines the zero set of this member. For the round chart the public Lean theorem obtains a finite boundary net, unit moments and the strict lower bound on the full closed ball by applying the harmonic signed estimate. The explicit grid, stereographic realization of the negative normal residue, union with the same member's marked end, and the nonflat geometric comparisons are written calculations with independent replay. [Trial and its inputs](../03_signed_estimates_and_profile/notes/COMPACT_CORE_TRIAL_20261130.md) · [Scoped kernel results](../03_signed_estimates_and_profile/research-progress/handoffs/COMPACT_CORE_TRIAL_RETURN_20261130.md)

## Independent public replay

The non-author client's sole project import is `SmoothPoincare`. Its 12 public type/axiom pairs and 12 application axiom reports passed. The lead reran the complete client and reproduced stdout SHA-256 `d6f6d45c5f1b1a6264d4ceb1f22d4b8ba8dfce533eec98020b5b0cbf882354a7`. The round fixture exercises the chart theorem on all points of the closed ball. The nonflat fixture derives the failed bracket directly from the squared lower bound. [Public client](../reviews/COEFFICIENT_CORE_REPLAY_20261130.lean) · [Independent return](../research-progress/handoffs/COEFFICIENT_CORE_REPLAY_RETURN_20261130.md)

## E54 and native applications

The independent reviewer reran all 69 E54 public type/axiom pairs, all 287 kernel constants, six marked HMP clients, eight physical cap clients, and the exact 64-cell long-cuff calculation. The contrast floor of the original width-$1/15$ switch lies strictly between 117 and 118. The native harmonic chart and same-member end-cover client reproduced its prior output. The independent application report records the source hashes, commands, original row signs, physical volumes, member identity and the three surviving E54 obligations. [Review](../reviews/COEFFICIENT_CORE_REPLAY_20261130.md) · [Direct replay receipts](../research-progress/handoffs/COEFFICIENT_CORE_REPLAY_RETURN_20261130.md)

## First blueprint

The 71-page PDF and HTML were rebuilt. The 280 source labels resolve in both outputs. The graph has 265 vertices, 299 edges and 371 reachable dependency occurrences. Its 975 distinct Lean links were checked. The three finite E54 results retain statement and proof marks. Universal entry, marked recognition of each entered type and nonflat fixed-type attainment retain open marks. [Rendered first-edition checks](COEFFICIENT_FIRST_BLUEPRINT_CHECKS_20261130.json)

## Second blueprint

The 38-page PDF and HTML were rebuilt and the PDF passed Ghostscript's stop-on-error check. Across all 149 source nodes the chapter and graph marks agree with the separate statement and proof states, including the special fill for a checked definition. The graph has 189 edges, all 247 declared dependencies are reachable, and its 398 distinct Lean source links resolve to compiled declaration lines. There are 97 statement and 96 proof marks. The new product, reduced inverse and scalar/chart trials have both marks. The unrestricted inverse, full pole space, marked recognition, fixed-boundary application, inside/filling applications, profile-A obligations and universal existence retain their open marks. [Second-edition checks](COEFFICIENT_CORE_BLUEPRINT_CHECKS_20261130.json)

## Repository checks

`git diff --check` passed. The repository-wide hygiene checker found six existing file-and-line links in the scientific 09 partial chat record. All its reported link errors belong to that record. [Existing partial record](../../../papers/investigations-2/09_embedded_surface_disproof/chat-histories/UNREGISTERED_PARTIAL_FRIENDS_AND_STABILIZATION_20261130.md)
