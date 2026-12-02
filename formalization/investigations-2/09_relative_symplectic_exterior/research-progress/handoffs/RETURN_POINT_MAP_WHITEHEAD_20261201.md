# QAF-F09-E02 · The marked point map and its low homotopy groups

1 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. Input `f6277bf5730eeefabcdf8b2edfdc438c9b0ff0f5`, scientific intake through R37. Selected lead GPT-6.2 Astra/ultra. A bounded GPT-6.2 Sol/ultra helper was assigned the generic component. The lead took over the same frozen files and completed the proof before any helper candidate was returned. Independent serving metadata unavailable. Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. [Issued type and suppliers](REQUEST_POINT_MAP_WHITEHEAD_20261201.md) · [B decision](../../../brainstorm/notes/02_POINT_MAP_WHITEHEAD_20261201.md) · [Primary-source index](../../references/README.md#point-map-whitehead-and-the-first-two-hurewicz-steps)

## What the packet proves

- For nonempty Y in `TopCat.{u}`, the map to `PUnit.{u+1}` induces an integral homology isomorphism in every natural degree if and only if Y is integrally acyclic. Acyclicity here means zero homology in all positive degrees and zero **reduced** degree-zero homology. The forward direction on the isomorphism side transports the point's vanishing, including the map of augmentation kernels. In the other direction cancel the point augmentation in degree zero and use zero source and target objects at each successor. [All-degree criterion](../../../../SmoothPoincare/QAF/PointMapHomology.lean) · [Augmentation proof](../../../../SmoothPoincare/QAF/CompactFrameTopology.lean)
- For simply connected Y satisfying that point-map criterion, at **every** y the actual homotopy groups indexed by `Fin 2` and `Fin 3` are subsingletons. The degree-three Hurewicz application uses the degree-two conclusion at y. The two singular homology presentations coincide definitionally at the original universe and integral coefficients. [Public replay](../../../reviews/02_QAF_POINT_MAP_WHITEHEAD_REPLAY_20261201.lean)
- In the marked specialization the split and j precede the tolerance. The small countable classical CW complex is the quotient of the chosen cellular endomorphism of the original stage. Both directions of e preserve **all** its bottom labels. On every compact-side label the inverse of j.trans e equals the original inclusion. After composing with the separate lift homeomorphism this same inverse equality holds pointwise in M. The lifted telescope supplies all hypotheses on Y in `HomologicalWhiteheadAtPoint.{u}`, including its map to a point. Neither the Whitehead implication nor a bundle trivialization occurs as a premise of this result. [Marked theorem](../../../../SmoothPoincare/QAF/PuncturePointMap.lean) · [Original telescope](../../../../SmoothPoincare/QAF/PunctureCountableCW.lean) · [Lifted CW structure](../../../../SmoothPoincare/QAF/CWModelTransport.lean)

## Verification


The full pinned `lake build` passed (12,970 jobs). The new public replay compiled with 18 axiom reports. Each reported exactly `propext`, `Classical.choice` and `Quot.sound`. It reads the constant map in ordinary degree zero and every successor from one tolerance's witness, evaluates both comparison directions and the inverse at the original compact-side labels, and applies a *supplied* Whitehead implication to the CW structure on precisely that lift. A separate empty-to-point control checks that all positive degrees can pass while degree zero fails. A second low-degree readback transported the point's zero positive homology objects back along the actual point-map isomorphisms and applied the pinned Hurewicz theorems directly. It used the same library and the same three axioms.

The inherited countable telescope, compact-frame, round/puncture and native/recognition replays passed with 28, 24, 41 and 8 axiom reports respectively. The continuous tangent trivialization and flattening, ordered lift and signed characteristic evaluations of the selected frame retain their own hypotheses. On the standard sphere the supplied positive compact-side frame is unflattened. [Countable telescope replay](../../../reviews/02_QAF_COUNTABLE_TELESCOPE_REPLAY_20261201.lean) · [Same-frame replay](../../../reviews/02_QAF_COMPACT_FRAME_SUPPLIERS_REPLAY_20261201.lean) · [Round and puncture](../../../reviews/02_QAF_PUNCTURE_CW_REPLAY_20261201.lean) · [Native and recognition](../../../reviews/02_QAF_NATIVE_AND_RECOGNITION_20261201.lean)

After the type and axiom checks, the statement and proof of `qaf:telescope-point-map` received blueprint marks. The full supplier `qaf:point-map-whitehead` remains open. The rebuilt 65-page PDF, HTML and declaration index passed the blueprint validator with 267 labelled vertices, 337 graph edges and 724 distinct Lean links. The repository hygiene scan reported the six previously recorded line-number links in the embedded-surface chat archive. The new work is unstaged and uncommitted. [Blueprint](../../../../blueprint-2/src/quaternionic_fillings.tex) · [Next B decision and marked cut conditions](../../../continuation-notes/02_AFTER_POINT_MAP_WHITEHEAD_20261201.md)

Reproduce from `formalization/` with

```sh
lake build
lake env lean investigations-2/reviews/02_QAF_POINT_MAP_WHITEHEAD_REPLAY_20261201.lean
lake env lean investigations-2/reviews/02_QAF_COUNTABLE_TELESCOPE_REPLAY_20261201.lean
lake env lean investigations-2/reviews/02_QAF_COMPACT_FRAME_SUPPLIERS_REPLAY_20261201.lean
lake env lean investigations-2/reviews/02_QAF_PUNCTURE_CW_REPLAY_20261201.lean
lake env lean investigations-2/reviews/02_QAF_NATIVE_AND_RECOGNITION_20261201.lean
make -C blueprint-2
python3 investigations-2/numerics/PRIMITIVE_INTERFACE_BLUEPRINT_CHECK_20261201.py blueprint-2
```
