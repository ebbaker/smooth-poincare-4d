# Complex Sobolev and formal-adjoint verification

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Reviewed input `2369602547e459b0f671792466ac364995da1868`. Selected lead GPT-6.2 Astra/ultra, bounded proofs GPT-6.2 Sol/ultra and separate non-author review GPT-6.2 Astra/ultra as configured. Actual serving settings unavailable. [B02 derivation](../01_pole_space_and_recognition/notes/B02_COMPLEX_SOBOLEV_ADJOINT_20261130.md) · [Non-author review](../reviews/SOBOLEV_ADJOINT_REVIEW_20261130.md) · [Frozen work and returns](../01_pole_space_and_recognition/research-progress/handoffs/REQUEST_M2F_01_SOBOLEV_ADJOINT_20261130.md)

## Package and public declarations

The primary and detached delivery worktrees built the complete public `SmoothPoincare` package. The final build in each reported 12,308 jobs. Both used Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. The Lake configuration, manifest and toolchain match the input byte for byte. The detached worktree reuses the existing pinned dependency checkouts. [Build receipt](SOBOLEV_ADJOINT_LAKE_BUILD_20261130.txt) · [Public package](../../SmoothPoincare.lean)

The public environment contributed 111 distinct constants in 113 module-table entries from 17 new modules and the two new exports in earlier modules. The axiom-free compiler-generated simplification theorem `poleOpen.congr_simp` occurs in three tables. The audit calls `#check` and `#print axioms` for each entry. These three entries use no axioms. All remaining 110 distinct names report only `propext`, `Classical.choice` and `Quot.sound`. The public audit source has SHA-256 `e6592d4cae39ea13df245747bfa5b1391b5d62f72eac1e0f7592de4b9db7cf0f` and the 165,034-byte transcript has SHA-256 `88a7cd9963590d9ea3d406b10250de32c3d31a9a1dee69c51862bc2ae69369d2`. [Executable public audit](PUBLIC_SOBOLEV_ADJOINT_AUDIT_20261130.lean) · [Types and axiom output](PUBLIC_SOBOLEV_ADJOINT_AUDIT_20261130.txt)

The 113-entry audit replayed byte for byte in the detached package. The non-author reviewer also ran 20 public-import challenge examples and a private scalar-transfer lemma with no diagnostics. The challenges include a purely imaginary dual, the degenerate midpoint interval, almost-everywhere replacement, the global signed wedge equation and the pullback to physical volume.

## Status of the mathematical checks

| Dependence | Verified scope |
| --- | --- |
| Complex domains | Two-sided integrated ordinary-chart comparisons and finiteness on original tests. Real and imaginary ordinary energies characterize the Cauchy sequences on both sides. The radius-scaled operator is uniquely determined on the dense complex test pairs. |
| Formal adjoint | Arbitrary continuous target duals, the Hermitian signs, compact chart and inverse end densities, and explicit action of the continuous transpose on the original source tests. The output lives in the dual of the first-order space. |
| Analytic input | Theorem 6.2 enters at one weight. Lemma 7.1 enters as inclusion of the same primal and dual distributions across the closed exception-free segment. The new conditional inverse needs only midpoint geometric vanishing. |
| Primal midpoint | A smooth represented null value determines its classical derivative, approximation and finite weighted norm. Finite energy and the zero chiral row imply pointwise closedness on the puncture. With a punctured primitive, the radial and angular control, and value regularity, the actual completed kernel is zero. |
| Adjoint midpoint | Smooth scalar replacement, weighted Caccioppoli, exclusion of constants, chart removal, integrability and zero signed wedge integral for every smooth compact-manifold test. A smooth negative exact compact representative gives zero energy by testing with its primitive. The conditional range-orthogonal result returns to the physical volume. |

Interior and compact elliptic regularity, punctured exactness and primitive end estimates, and construction of the compact primitive from cohomology remain analytic or geometric suppliers. Formal statements of the two external Lockhart–McOwen results on the matched spaces are outstanding. The unqualified weighted inverse, A1, recognition and Z are open at their earlier scopes. [Independent challenge file](SOBOLEV_ADJOINT_CHALLENGES_20261130.lean) · [Current continuation](../continuation-notes/SOBOLEV_ADJOINT_MILESTONE_20261130.md)

## Print and web blueprint

Both editions of blueprint-2 were rebuilt. Seven new checked nodes connect the domain comparisons, real and imaginary dual currents, null regularity and signed geometric identities to the conditional inverse. The weighted inverse and downstream global assertions retain open status. Both graph checks verify 98 nodes, 124 rendered edges, paths for all 169 declared dependencies and 265 Lean source links. All 36 distinct declarations in the seven new nodes were separately checked. The 25-page print edition has 98 destinations. Pages 13 and 14 were rendered and visually inspected. [Print and web build](SOBOLEV_ADJOINT_BLUEPRINT_BUILD_20261130.txt) · [Rendered graph and link checks](SOBOLEV_ADJOINT_BLUEPRINT_CHECKS_20261130.json)

## Uncommitted delivery

During the session, shared-main commit `797cedb` captured intermediate files alongside other investigations. This session created no commit. The entire milestone is present as uncommitted changes in the detached sibling worktree `smooth-poincare-4d-master-2-sobolev-adjoint`, based on the reviewed input. The delivery has 48 unstaged milestone paths and an empty index against the reviewed input. The two public chat files follow the existing canonical registration in the primary worktree. [Delivery handoff](../continuation-notes/SOBOLEV_ADJOINT_MILESTONE_20261130.md)


## Repository checks

The milestone passed `git diff --check` and the file-by-file comparison of the two working copies. The repository-wide hygiene command reports six line-qualified links in a pre-existing investigation 09 chat record in the primary checkout. On the detached delivery it reports 117 link occurrences. A clean archive of the reviewed input reports the identical multiset of 117 (origin, link target) pairs, including references to absolute primary-worktree paths and generated or ignored dependencies. The link checker classifies some dependency links differently once the pinned package cache is present. No milestone file adds a failing link. The final TeX log retains a pre-existing 0.36-point overfull line on page 3 outside the edited nodes.
