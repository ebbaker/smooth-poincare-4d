# Chart-interior and annular verification

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Reviewed baseline c74de3a1b7e40846bdc36cdfca3a49886a755389. The selected lead was GPT-6.2 Astra/ultra, bounded E proofs configured GPT-6.2 Sol/ultra and the independent reviewer configured GPT-6.2 Astra/ultra. Actual serving configuration unavailable. [B02 derivation](../01_pole_space_and_recognition/notes/B02_CHART_INTERIOR_AND_ANNULI_20261130.md) · [Frozen interfaces](../01_pole_space_and_recognition/research-progress/handoffs/REQUEST_M2F_01_INTERIOR_20261130.md) · [Independent review](../reviews/CHART_INTERIOR_REVIEW_20261130.md)

## Package and public declaration audit

The pinned full Lake build completed with 12,356 jobs. The toolchain is Lean v4.35.0-rc3, mathlib c55e6e786f49471c72fbddbec5415808896aec1e and DifferentialGeometry 788efe97894474c032de6dfb1289d515f613d15a. The package configuration, manifest and toolchain match the input revision. Among existing MasterTwo modules only WeightedFullGreen changed, adding the support inclusion for its existing transpose. The new modules are exported by the public package. [Build receipt](CHART_INTERIOR_LAKE_BUILD_20261130.txt) · [Public package](../../SmoothPoincare.lean)

The compiled module tables yield 112 public constants from eleven new modules and one new declaration in WeightedFullGreen, including compiler-generated entries. The public audit imports only SmoothPoincare and runs #check and #print axioms for every entry. All 112 report precisely propext, Classical.choice and Quot.sound. A scoped auxiliary-name linter exemption allows inspection of the compiler-generated annular matcher itself. The non-author independently read the compiled module tables, rebuilt the baseline transpose module to compare its public names and matched both command lists and the full output byte for byte. The output contains 217,422 bytes, SHA-256 85f4ec4c0012e1eb32fcf1509f76439633f5c998ccc1217b945c91bf00d6c117. [Runnable queries](PUBLIC_CHART_INTERIOR_AUDIT_20261130.lean) · [Exact types and axiom output](PUBLIC_CHART_INTERIOR_AUDIT_20261130.txt)

## Previous milestone regression

The entire previous public audit replayed against the new umbrella. The 113 query pairs reproduced its 165,034-byte output exactly, SHA-256 88a7cd9963590d9ea3d406b10250de32c3d31a9a1dee69c51862bc2ae69369d2. [Prior audit](PUBLIC_SOBOLEV_ADJOINT_AUDIT_20261130.lean) · [Prior verification](SOBOLEV_ADJOINT_VERIFICATION_20261130.md)

## Independent mathematical challenges

Ten independent examples pass from the sole public import. They cover the Jacobian and Gram factors, integrability of the chart tests, the finite cutoff absorption, radial decay, the negative sign in the compact energy and actual marked midpoint solvability under the stated premises. The review documents why the outer annular mass must be finite and why a coefficient error needs its own multiplier and a uniform radius floor. The corrections are in the final theorem types. [Challenge source](CHART_INTERIOR_CHALLENGES_20261130.lean) · [Review and exact scope](../reviews/CHART_INTERIOR_REVIEW_20261130.md)

## Mathematical scope of the inverse

The two checked midpoint conclusions concern the kernel and orthogonal complement of the range of the original real completion. The final inverse requires primal smooth coefficient germs from the represented chart equation, first-order scalar weak entry, concrete finite-order Euclidean estimates, compact Hodge regularity for an integrable tested negative field and the two zero de Rham objects. Fredholmness of the actual complex atlas operator is a separate premise at one weight. The second premise transports the same primal and formal-adjoint distributions to the midpoint over the entire closed interval. The manuscript gives the elliptic and topological arguments. The unconditional weighted inverse, full A1 and full A2 remain open in Lean. A1 and conditional recognition A2 retain their independently replayed manuscript status. Universal existence remains open. [Integrated theorem](../../SmoothPoincare/MasterTwo/WeightedInteriorInverse.lean) · [Continuation](../continuation-notes/CHART_INTERIOR_MILESTONE_20261130.md)

## Blueprint and repository checks

The native print and web targets rebuilt. Six new nodes have checked statements and proofs with explicit premises. Automated verification checked all 104 graph nodes, 136 displayed dependency edges, paths for all 185 declared dependencies, 288 Lean source links against compiled declaration lines and all theorem destinations in the 27-page PDF. The unconditional weighted inverse, global pole space, relative splitting, recognition and universal problem retain open markings. Pages 14–16 were rasterized and visually inspected, including the annular formula, the compact signs and the transition to the global propositions. [Build receipt](CHART_INTERIOR_BLUEPRINT_BUILD_20261130.txt) · [Graph and source checks](CHART_INTERIOR_BLUEPRINT_CHECKS_20261130.json)

The repository-wide link checker reports six pre-existing file-and-line links in a separate route-09 partial public archive. These paths are outside this milestone. The scoped changes were left uncommitted in the requested workspace.

## Reviewed source identities

| Source | SHA-256 |
| --- | --- |
| B02_COMPLEX_SOBOLEV_ADJOINT_20261130.md | 8d873bfff48e0bf738d6b41e7f7765dd1c29600933cf64e0e8f50c6d93318fcb |
| SOBOLEV_ADJOINT_REVIEW_20261130.md | 7796bce6c713563a0d5f2c7ff331a92bcc51a01a20c5d83bcf2aa7d7f14bda96 |
| PUBLIC_SOBOLEV_ADJOINT_AUDIT_20261130.lean | e6592d4cae39ea13df245747bfa5b1391b5d62f72eac1e0f7592de4b9db7cf0f |
| SOBOLEV_ADJOINT_VERIFICATION_20261130.md | 9e61694f0ecda2162dadf1ff0b2007a72e02098fd3045c70a9cabe843fd5f793 |
| self_dual_pole_forms_and_smooth_poincare.tex | 2de7257290118dd06e46adeb9870212f0db063b7de881a47fe8ac6c27f69699a |
| lake-manifest.json | 839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239 |
