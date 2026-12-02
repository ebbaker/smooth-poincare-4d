# QAF-F-E06 / M2F-02-E13 · Round unit entry, bounded E return

2 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra, bounded helpers configured as GPT-6.2 Sol/ultra. The final scientific acceptance was assigned explicitly to GPT-6.2 Astra at ultra effort. Independent serving telemetry unavailable. Base `a01ba9d4aada79b052999ff6af50ab017ec79233`, Lean `v4.35.0-rc3`, mathlib `c55e6e78`, DifferentialGeometry `788efe97`. [Manifest](../../../../lake-manifest.json) · [Prior request](E13_OUTER_CONTACT_20261202.md#next-implication) · [New handoff](../../continuation-notes/E13_ROUND_UNIT_ENTRY_20261202.md)

## Request and return

Use the supplied ball chart, previous outer coefficient and canonical summand on the original two-ball complement. Compute the mod-two entry from \(a_0\) to \(b_0\), project to check and identify the remaining comparison. One helper owned the marked inner boundary, one owned the degree-zero count and projection, and one checked the primary statements and replayed their combined application. The lead integrated the result in the owner register, plan and blueprint. The [derivation](../../notes/E13_ROUND_UNIT_ENTRY_20261202.md) records the geometric hypotheses and perturbation comparisons.

## Inner marking

`innerNegativeSphere_normalFirst_volume_sign` checks the sign against the given ambient volume and inward radial normal. `innerNegativeRay_mem_interior_iff` identifies the interior side within the original chart. `innerNegativeSphereSpectrum_classAt` tracks the full gauge class, and `innerNegativeStableLevelEquiv_first` identifies its first stable generator in absolute degree zero. These statements use the supplied regular round equations, spectral data and index normalization. The [marking module](../../../../SmoothPoincare/QAF/MonopoleNegativeInnerMarking.lean) built with SHA-256 `15890a216a9aba5358ba3f8e1de767faa2a5025455f957a366257ff9205441d4`.

## Bar entry

`round_cyclesMap_bar_firstStable` and `round_barMap_firstStable` expand the stable source image in terms of the isolated finite space `redSS.moduli 0` between the two marked lines. The analytic input from KMOS Proposition 2.7 is nonvanishing of this degree-zero image. `roundFirstStableModuli_count_eq_one_of_image_ne_zero` proves parity one. `round_multiplier_eq_one_of_count` gives the Laurent multiplier with both bar coordinates normalized on the marked units. The [entry module](../../../../SmoothPoincare/QAF/MonopoleRoundCobordismEntry.lean) built with SHA-256 `c23415016a16c6fe8ad5e1de1531e0822f8f24fe15af92b66abef7d06d5301ae`.

## Check projection

`round_checkMap_firstStable` applies the projection homotopy to the trajectory map. The stable unit on either rim survives in check homology. The [application replay](../../../reviews/02_QAF_ROUND_UNIT_ENTRY_REPLAY_20261202.lean) uses the outer contact normalization on the actual marked end. The image is the inner round basis cycle. Its identification with the independent inner contact cycle uses Echeverria's strong-cobordism naturality theorem and the comparison fields named in the [handoff](../../continuation-notes/E13_ROUND_UNIT_ENTRY_20261202.md#first-remaining-implication).

## Verification

- The joined theorem `actualRoundUnitAndOuterContactImage` passed with `lake env lean -DwarningAsError=true investigations-2/reviews/02_QAF_ROUND_UNIT_ENTRY_REPLAY_20261202.lean` from `formalization/`. It uses the family of finite spaces assigned to \(\mathfrak s_\omega\) and the two marked gauge lines on the original cut. Identifying this family with geometric moduli on \(K^\dagger\) is an analytic input. The replay SHA-256 is `c98bfddc09de0af1c8d57dbeef2fe599a3164c1efb815c94cb83ab744f955d8f`.
- The nine joined axiom probes, the seven marking probes and the ten count/projection probes reported only `propext`, `Classical.choice` and `Quot.sound`. The frozen E13 type, the previous outer-contact replay, and the critical-counts relative-filling replay passed with warnings treated as errors.
- `make -C formalization/blueprint-2` passed, including the full pinned package build (12,998 jobs), PDF and web editions. The round entry is [blueprint lemma `m2:second-round-unit-entry`](../../../../blueprint-2/src/second_puncture.tex), numbered 8.12 on printed page 67, and appears in the web dependency graph.
- The project link check resolved all local targets in the edited Markdown. Repository-wide hygiene still reports the same 46 broken links previously recorded in the ESD chat archive and `Claude outputs/`.
