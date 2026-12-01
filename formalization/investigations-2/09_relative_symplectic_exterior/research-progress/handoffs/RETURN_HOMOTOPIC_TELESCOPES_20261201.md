# F09-E02 · Return on the homotopic-telescope comparison

1 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. Intake `87c61261cdf79fce14eef7ab87baf46b6eb21fa8`. Selected lead GPT-6.2 Astra/ultra, bounded helpers configured GPT-6.2 Sol/ultra, independent serving metadata unavailable. [Finite request and pins](REQUEST_HOMOTOPIC_TELESCOPES_20261201.md) · [B decision](../../../brainstorm/notes/02_TELESCOPE_COMPARISON_20261201.md) · [Primary passage](../../references/README.md#homotopic-attaching-maps)

The public comparison takes `d.Homotopic g` between self-maps of a locally compact space `P : Type u`. Its two maps preserve every bottom label. The comparison uses exactly the upper-rim label imposed by the source quotient even if the attaching map identifies points. The endpoint-relative cancellation on each cylinder descends to the two required global homotopies. [Descent](../../../../SmoothPoincare/QAF/TelescopeStagePaths.lean) · [Point-set maps](../../../../SmoothPoincare/QAF/TelescopeComparisonMap.lean) · [Inverse homotopies](../../../../SmoothPoincare/QAF/HomotopicTelescopes.lean)

`MarkedEnd.poleOpen_piecewiseAffineTelescope` fixes the strict split and the puncture equivalence first. It produces the piecewise-affine approximant, its strict error bound, its homotopy on the same carrier, and both directions of the telescope comparison. The inverse from the approximant's telescope, restricted to the labelled copy of the compact side on any bottom, equals the original inclusion as a continuous map. A separate transfer takes a small Hausdorff CW model of one representative's telescope to the universe of the original space. The common skeletal filtration and the cellular telescope construction are the next CW dependencies. [Marked specialization](../../../../SmoothPoincare/QAF/PunctureTelescopeComparison.lean) · [Dated continuation](../../../continuation-notes/02_AFTER_TELESCOPE_COMPARISON_20261201.md)

## Build and independent checks

The complete Lake build passed with 12,941 jobs. The new replay produced 14 axiom reports, and the inherited puncture and frame replays produced 41 and 24. All three exited successfully and used only `propext`, `Classical.choice` and `Quot.sound` where axioms were reported. The new replay checks both labelled maps at arbitrary universe, transports a supplied representative CW model to the original puncture, applies point-map Whitehead, and prints the remaining marked hypotheses on the very compact frame obtained from the global linear bundle supplier. A second reader also checked a noninjective upper rim by specializing the comparison to the constant-zero and identity maps on the real line. [New replay](../../../reviews/02_QAF_TELESCOPE_COMPARISON_REPLAY_20261201.lean) · [Puncture and round control](../../../reviews/02_QAF_PUNCTURE_CW_REPLAY_20261201.lean) · [Same-frame endpoint](../../../reviews/02_QAF_COMPACT_FRAME_SUPPLIERS_REPLAY_20261201.lean)

Run from `formalization/`.

```sh
lake build
lake env lean investigations-2/reviews/02_QAF_TELESCOPE_COMPARISON_REPLAY_20261201.lean
lake env lean investigations-2/reviews/02_QAF_PUNCTURE_CW_REPLAY_20261201.lean
lake env lean investigations-2/reviews/02_QAF_COMPACT_FRAME_SUPPLIERS_REPLAY_20261201.lean
make -C blueprint-2
python3 investigations-2/numerics/PRIMITIVE_INTERFACE_BLUEPRINT_CHECK_20261201.py blueprint-2
```

After the replays, the comparison received its statement and proof marks. The general puncture CW node is open. The rendered HTML, 64-page PDF and declaration-index check agreed on 263 labelled vertices, 334 edges and 708 distinct Lean links. [Blueprint source](../../../../blueprint-2/src/quaternionic_fillings.tex) · [Rendered checker](../../../numerics/PRIMITIVE_INTERFACE_BLUEPRINT_CHECK_20261201.py)

All 313 local file links in the changed investigation Markdown resolved. The repository-wide hygiene check still reports the six previously recorded line-number links in the embedded-surface chat archive.
