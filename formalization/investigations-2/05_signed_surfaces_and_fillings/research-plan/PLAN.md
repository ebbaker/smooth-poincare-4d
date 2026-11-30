# Formalization plan for signed surfaces and fillings

29 November 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving configuration unavailable. The namespace is `SmoothPoincare.MasterTwo`. Proposed module paths below are relative to `formalization/SmoothPoincare/MasterTwo/`. [Source version and imports](../research-overview/OVERVIEW.md) · [Blueprint](../../../blueprint-2/src/signed_surfaces.tex) · [Register](../research-progress/REGISTER.md)

**M2F-05-B01.** Freeze the smooth coordinate-puncture API, the reflection at its boundary, knot isotopy, proper collared embeddings and integer genus. Identify the exact transport needed under orientation-preserving diffeomorphisms, including on $S^3$. Reuse Route 02's form, ball and boundary-action types.

**M2F-05-B02.** Freeze the signed zero-surgery identification, dual attachment and signed companion's nonsliceness. Give separate types to an ordinary smooth disk and a ribbon disk with its movie. Identify the shared filling and tightness inputs with Route 02 and the additional fact that Stein fillability implies tightness. An unresolved geometric input stays an explicit premise of the weaker statement.

| Task | Master locus and supporting label in 09 | Blueprint | Intended declaration and module | Result to verify |
| --- | --- | --- | --- | --- |
| M2F-05-E01 | First paragraph after `cor:ball-measures`, 09 `prop:puncture` | `m2:surf-puncture` | `punctureGenusComparison` in `SignedSurfaces.lean` | Prove $g_W(K)\leq g_4(K)$ for each signed knot and equality if $M$ is standard. Supply the shell and the smooth transport relative to the outward marking. |
| M2F-05-E02 | Same paragraph and `prop:puncture` | `m2:surf-genus` | `genusSaving_exotic` in `SignedSurfaces.lean` | From an actual embedded $F$ and independent integer bound $g(F)<b\leq g_4(K)$, rule out a diffeomorphism with $S^4$. |
| M2F-05-E03 | Same paragraph and `cor:ball-measures` | `m2:surf-action` | `genusSaving_nonpositiveAction` in `SignedSurfaceAction.lean` | For each actual form and enclosing ball produce an invariant probability on that boundary with action $\leq 0$. Use E02 and Route 02 E06. |
| M2F-05-E04 | Second paragraph after `cor:ball-measures`, 09 `crit:dg` | `m2:surf-trace` | `companionTrace_homotopyBall` in `RibbonFilling.lean` | Construct the dual attachment from a supplied disk and the signed surgery identification. Verify acyclicity, simple connectivity, outgoing sphere and proper signed companion disk. |
| M2F-05-E05 | Same paragraph and 09 `prop:ribbon-filling` | `m2:surf-ribbon` | `ribbonCompanion_balancedNonStein` in `RibbonFilling.lean` | Add ribbon movie data with $m$ minima. Obtain the full handle counts and exclude every compact Stein domain structure in the given orientation from companion nonsliceness and minimal filling. |

Keep the signed pair, smooth category and embeddings visible in every elaborated type. A handle count without the marked trace yields only the count. The K6 candidate need not instantiate E02 to prove the conditional implication. The [09 manuscript](../../../../papers/investigations-2/09_embedded_surface_disproof/manuscript/embedded_surfaces_and_exotic_spheres.tex) and [DEC plan](../../../../papers/master-2/research-plan/claude/PLAN.md) own the missing surfaces.

Accept each future implementation under Lean `v4.35.0-rc3`, DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a` and mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`. Run the shared `lake build`, check the actual declaration and `#print axioms`, review all geometric premises and replay independently. Report the strongest type justified by those receipts. Return any changed marking, missing transport or filling premise to B01/B02.
