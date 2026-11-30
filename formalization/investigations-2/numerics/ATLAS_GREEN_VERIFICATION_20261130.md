# Verification of the physical atlas, represented jet and Green transpose

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra, fixed E packets GPT-6.2 Sol/ultra, independent reviewer GPT-6.2 Astra/ultra. Actual backend settings unavailable. The input is the reviewed partition milestone at `5d8c849e721cbe22e072f231a914656b2cba41ae`. [B02 derivation](../01_pole_space_and_recognition/notes/B02_ATLAS_JETS_AND_GREEN_20261130.md) · [Packet inputs and returns](../01_pole_space_and_recognition/research-progress/handoffs/REQUEST_M2F_01_ATLAS_GREEN_20261130.md)

## Pinned package build

The full public package built successfully in the delivery worktree at the input revision, with 12,290 Lake jobs and no build diagnostics. The primary worktree passed the same full build. Lean is `v4.35.0-rc3`, mathlib is `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry is `788efe97894474c032de6dfb1289d515f613d15a`. The Lake configuration, manifest and toolchain match the input byte for byte. The new modules use the existing marked chart germ, orientation, end metric and test completions. [Delivery build log](ATLAS_GREEN_LAKE_BUILD_20261130.txt) · [Public package](../../SmoothPoincare.lean) · [Manifest](../../lake-manifest.json)

## Public types and axioms

The canonical probe imports only `SmoothPoincare`. The inventory reads the compiled constant tables for the sixteen new modules, including generated public structure fields, and includes three newly exported results in prior modules. They are the two physical sharp identities and the exterior integral whose geometric radius precedes the choice of pairing. All **199** distinct reports list exactly `propext`, `Classical.choice` and `Quot.sound`. The report contains 358,805 bytes, SHA-256 `1e53955ee979b944e1154945ce038bd411ba728b6eacdc6334ed90315c02e6f8`. The previous 183-name audit also replayed byte for byte, SHA-256 `34891be099325adff5bc614f065a9f920bd58e05cc57e3181a154665ba8e60cd`. Run either probe with `lake env lean` from the package directory. [Public probe](PUBLIC_ATLAS_GREEN_AUDIT_20261130.lean) · [Complete type and axiom output](PUBLIC_ATLAS_GREEN_AUDIT_20261130.txt) · [Previous public probe](PUBLIC_PARTITION_WEAK_AUDIT_20261130.lean)

## Mathematical scope

| Verified on the actual geometric objects | Remaining dependency |
| --- | --- |
| Weight-independent finite cover. Compact ordinary source jets with lower and upper bounds, including differentiated cutoffs. Smooth negative core frame, Gram readout and target bounds. Signed source and target cylinder integrals with a common exterior. Actual angular chart Haar density and uniform ordinary log/angular first-derivative comparison. | The paper's full complex operator and dual Sobolev realizations must be matched at the scope needed to import each analytic theorem. |
| Every completed potential admits a jointly unique physical value and weak covariant derivative modulo null sets. Integration by parts uses all smooth compact directions. Compact physical Stokes gives the mixed transpose $du+\sqrt2 d_h^*\gamma$ and the original real kernel criterion. | Interior and uniform annular elliptic regularity for the actual null fields, including the smooth primal representation in its weighted norm. |
| A smooth exact coclosed potential with the specified radial and angular primitive bounds vanishes on the puncture. A smooth adjoint scalar tending to zero vanishes there. On the compactification the pole-chart Jacobian, scaled cutoff, $s^{-1}$ integrability and shrinking-annulus bounds imply the uncut test from its local coefficient estimates. | Applying the primal localized energy estimate, punctured exactness, the scalar decay, identifying the compact wedge test and its coefficient, and compact elliptic regularity and $H^2$ exactness. |
| The complex radius-multiplied operator acts on both global test components. Its Fredholm predicate is equivalent to that for the complex intrinsic $rD$. The dual weight is $-3-\delta$, with multiplier $\rho r^3G_F$. | Lockhart–McOwen Theorem 6.2 and the two null-distribution stability conclusions of Lemma 7.1 are separate inputs. The weighted inverse and A1 remain conditional. |

[Exact public inverse criterion](../../SmoothPoincare/MasterTwo/WeightedAtlasApplication.lean) · [Primary analytic theorem and stability lemma, p. 434](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf#page=27)

## Independent review

All 25 independent examples passed through the sole public import. The reviewer independently reproduced the 199-name audit byte for byte and replayed the full Lake build. The examples exercise overlapping charts, common cutoffs and radii, compact smooth readout, signed full Green, joint weak-jet representation, source and target weights, ordinary link derivatives and the two midpoint manifolds. The signed disposition accepts this scope. [Review](../reviews/ATLAS_GREEN_REVIEW_20261130.md) · [Challenge source](ATLAS_GREEN_CHALLENGES_20261130.lean)

## Blueprint-2 rebuild

Both worktrees rebuilt blueprint-2. The delivery worktree generated the print edition from a fresh output directory, followed by the HTML chapters and dependency graph. The six new nodes link 28 declarations. The print edition has 24 pages and 91 theorem destinations. The web graph has 91 nodes, 110 rendered edges and paths for all 149 declared dependencies. The link check covers 970 local links and 229 distinct Lean targets. Visual inspection covered the complete print contact sheet and the changed pages at reading size. The weighted inverse and its downstream endpoints retain open proof status. The log below records the delivery build with trailing whitespace removed. [Build log](ATLAS_GREEN_BLUEPRINT_BUILD_20261130.txt) · [Artifact checks](ATLAS_GREEN_BLUEPRINT_CHECKS_20261130.json) · [Blueprint source](../../blueprint-2/src/pole_space.tex)

## Delivery provenance

While this work ran, concurrent commits `4ff25d1` and `3d3099c` on the shared main branch included intermediate formalization sources. The complete delivery occupies the detached worktree `smooth-poincare-4d-master-2-atlas-green` at the reviewed input `5d8c849`, with the milestone present as uncommitted edits. Its ignored build cache reuses the same pinned local dependencies. The public chat exporter returned `unsupported_public_content` for the paginated source containing structured assistant content. The canonical history safeguard was retained.
