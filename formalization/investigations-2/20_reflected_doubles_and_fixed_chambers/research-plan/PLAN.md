# Proof plan for reflected doubles and fixed chambers

Proposed declarations use `SmoothPoincare.MasterTwo`. Module names below are relative to `formalization/SmoothPoincare/MasterTwo/`. Each row gives the public type to freeze and its release or failure test.

| Task | Source → blueprint | Proposed output and check |
| --- | --- | --- |
| M2F-20-B01 | `prop:m2-reflection` → `m2:fixed-product` | Specify the commuting square for two smooth involutions and an oriented equivariant diffeomorphism. Fix the smooth structures on the fixed loci, the outer boundary identifications, collar and induced map. Compare a set-level restriction with the derivative charts needed for a smooth one. |
| M2F-20-E01 | Forward restriction in `prop:m2-reflection` → `m2:fixed-product` | `FixedLocusRestriction.lean`, `fixedEquiv_of_conjugacy`, then `fixedDiffeomorph_of_smoothConjugacy`. First prove inverse restrictions on subtypes of fixed points using both commutation equations. For the smooth conclusion use actual fixed-submanifold charts; check the inverse and oriented identification of the outer \(S^4\). |
| M2F-20-E02 | DCR `lem:fixed` → `m2:fixed-disk` | `FixedWhitneyDisk.lean`, `invariantDisk_fixed_of_boundaryFixed`. Restrict the involution to the connected embedded disk with pointwise boundary data. Audit smooth invariant metric, inward normal and collar, then isometry uniqueness. Track an independent height restriction before applying it to a four-level. |
| M2F-20-B02 | DCR `thm:equivalence` → `m2:fixed-product` | Starting from 17’s actual contractible filling, type the rounded interval product, equivariant ball and both germs. Freeze the Milnor five-ball implication with standard smooth boundary, and separately the ordinary six-ball statement. |
| M2F-20-E03 | `prop:m2-reflection` → `m2:fixed-product` | `ReflectedChamber.lean`, `standard_iff_equivariantPuncturedProduct` and `standard_iff_outerReflectionConjugate`. Use E01 in the restriction direction; in the converse carry the extending chart through a symmetric rounding and equivariant chart alignment. Check the outgoing map is the one induced by the constructed diffeomorphism. |
| M2F-20-E04 | §9 signed terminal-chamber test → `m2:terminal-chamber` | `TerminalChamberGluing.lean`, `standardFilling_of_terminalHandlebody`. Given both cap balls with product faces after the 21 mergers and the absolute genus-two decomposition, match the based longitudes and both parametrized normal tubes. Test the two independent mod-two corrections using rows \((0,-1),(-1,0)\). Conclude a diffeomorphism across both blocks. |

A restoration count changes E04 only with corresponding chamber topology. The first finite packet E01 can proceed from the involution action even when a smooth fixed-locus chart still needs construction. [DCR marked handle and restoration sources](../../../../papers/investigations-2/13_double_cobordisms_and_reflections/manuscript/double_cobordisms_and_reflections.tex)

Use the [edition’s pins and acceptance checks](../../research-plan/03_PLAN.md#parent-tasks-and-acceptance). The child lead records the actual elaborated type, correct geometric inputs, public-import build, `#print axioms` and independent replay in the [sole register](../research-progress/REGISTER.md) before updating the blueprint.

[Versioned master inputs](../../research-overview/03_OVERVIEW.md#source-versions) · [Blueprint statements](../../../blueprint-2/src/handle_recognition.tex) · 3 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance (GPT-6 family, exact serving variant and effort unavailable).
