# F09-E02 · Countable CW structure on the actual cellular telescope

1 December 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex. Checkout `71ed31c1c44cb1d9598e925921a4a77ecea7accc`, scientific intake through R37. Selected B lead GPT-6.2 Astra/ultra, three disjoint components of one E request configured GPT-6.2 Sol/ultra. Independent serving metadata unavailable. Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. [B decision](../../../brainstorm/notes/02_COUNTABLE_TELESCOPE_CELLS_20261201.md) · [Frozen request](REQUEST_COUNTABLE_TELESCOPE_CELLS_20261201.md) · [Primary passages and canonical record](../../references/README.md#countable-telescope-cells)

## Public declarations and suppliers

| Declaration | Inputs and result |
| --- | --- |
| `MappingTelescope.stage_eq_stage_iff`, `isEmbedding_level`, `isOpenEmbedding_interiorStage` | At times strictly below 1 the stage, point and time coordinates are unique. Each bottom, including level zero, embeds for compact Hausdorff P. Saturation gives an open embedding of each interior strip for any topological P. [Quotient embeddings](../../../../SmoothPoincare/QAF/TelescopeCellEmbedding.lean) |
| `levelCellMap`, `prismCellMap`, `prismCellMap_image_sphere_subset` | The stage chart gives a level characteristic map. The first prism coordinate gives time and the remaining k coordinates give the stage chart. Both partial equivalences have the open parameter ball as source, a continuous inverse on its image and continuous characteristic map on the closed ball. The upper rim is evaluated by g, and the side lies over the original cell frontier. [Charts and images](../../../../SmoothPoincare/QAF/TelescopePrismCharts.lean) |
| `isClosed_iff_stage_preimage`, `isClosed_of_isClosed_inter_prisms` | For any bonding map, pull back the closedness test to each whole cylinder. For a finite Hausdorff CW stage, finitely many products of a closed stage cell with the full interval cover that cylinder. Their intersections with the pullback of the test set are closed by the closed prism image tests. [Weak topology](../../../../SmoothPoincare/QAF/TelescopeWeakTopology.lean) |
| `MappingTelescope.cwComplex`, `countable_cells` | For compact Hausdorff finite CW P and g preserving each of its classical skeleta, construct a classical CW structure on all of Tel(g). The finite attaching families use the labels l and l+1. The total cell type injects into the product of a two-element type, the stage label and the finite type of all base cells. [Assembly](../../../../SmoothPoincare/QAF/TelescopeCW.lean) |
| `CellularApproximation.countable_telescope`, `MarkedEnd.poleOpen_countableCellularTelescope`, `MarkedEnd.poleOpen_hasCWHomotopyType` | The finite structure, finiteness and cellularity are the fields of the chosen A. In the marked application, the original compact-side split and the equivalence j precede ε. At each tolerance the same A.map supplies the actual small Hausdorff CW telescope and the specific comparison e, with both bottom equations. Its composite inverse sends [l,i(z),0] to the inclusion of z for every l and z in the original K. The independent small-model lift of j.trans e proves CW homotopy type in M's universe. [Marked applications](../../../../SmoothPoincare/QAF/PunctureCountableCW.lean) · [Lift](../../../../SmoothPoincare/QAF/CWModelTransport.lean) |

## Replay and marks

The pinned full build passed with 12,968 jobs. Before changing blueprint marks, the new replay checked the public types and 28 axiom reports, including the downstream signatures. A concrete finite two-point constant map has distinct labelled bottoms and an identified top, and the CW/countability constructor applies to it. In dimension zero the side of the characteristic prism is empty. The marked replay evaluates the inverse at arbitrary l and z in M and specializes the contraction theorem under the single remaining point-map input. The same-frame replay term retains both the Whitehead and global linear bundle suppliers. The inherited finite-stage, quotient-comparison, puncture/round and compact-frame replays returned 18, 14, 41 and 24 axiom reports respectively. Every report used only `propext`, `Classical.choice` and `Quot.sound`. [New replay](../../../reviews/02_QAF_COUNTABLE_TELESCOPE_REPLAY_20261201.lean) · [Common skeleta](../../../reviews/02_QAF_COMMON_SKELETA_REPLAY_20261201.lean) · [Quotient comparison](../../../reviews/02_QAF_TELESCOPE_COMPARISON_REPLAY_20261201.lean) · [Round control](../../../reviews/02_QAF_PUNCTURE_CW_REPLAY_20261201.lean) · [Same-frame replay](../../../reviews/02_QAF_COMPACT_FRAME_SUPPLIERS_REPLAY_20261201.lean)

A separate reader compiled a consumer of the pinned declarations. In one witness it checked countability, both level equations, the inverse in M for all original labels, and the same equality after explicitly composing with the universe-lift homeomorphism. It also tested a constant map to a point of the zero-skeleton, with distinct bottoms and equal tops. The two consumer proofs and the three checked production declarations used only the standard three axioms. The durable replay also checks the two comparison directions and the explicitly lifted label together; its final rerun passed with the same 28 axiom reports. Both readbacks use the same Lean proofs and library.

From `formalization/` the replay is reproducible with

```sh
lake build
lake env lean investigations-2/reviews/02_QAF_COUNTABLE_TELESCOPE_REPLAY_20261201.lean
lake env lean investigations-2/reviews/02_QAF_COMMON_SKELETA_REPLAY_20261201.lean
lake env lean investigations-2/reviews/02_QAF_TELESCOPE_COMPARISON_REPLAY_20261201.lean
lake env lean investigations-2/reviews/02_QAF_PUNCTURE_CW_REPLAY_20261201.lean
lake env lean investigations-2/reviews/02_QAF_COMPACT_FRAME_SUPPLIERS_REPLAY_20261201.lean
make -C blueprint-2
python3 investigations-2/numerics/PRIMITIVE_INTERFACE_BLUEPRINT_CHECK_20261201.py blueprint-2
```

The rendered 64-page PDF, HTML chapter and declaration index passed validation with 265 labelled vertices, 336 graph edges and 720 distinct Lean links. The generic cellular telescope and original puncture CW type both carry checked statement and proof marks. QAF-F09-E02 remains partial. The next B decision is the homological Whitehead implication for the map to a point. The general puncture's global continuous linear tangent trivialization, flattening and ordered signed clutch data on the chosen frame require separate suppliers. The standard sphere result yields its unflattened frame. [Blueprint](../../../../blueprint-2/src/quaternionic_fillings.tex) · [Dated uncommitted handoff, scientific release conditions and continuation prompt](../../../continuation-notes/02_AFTER_COUNTABLE_TELESCOPE_20261201.md)

All 515 local Markdown link targets examined in the changed reference and investigation records resolved. The repository-wide hygiene check reports the six previously recorded line-number links in the embedded-surface chat archive. The research changes remain unstaged and uncommitted.
