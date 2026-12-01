# F09-E02 · Return on the common skeletal filtration

1 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. Checkout `c273fe950b431077c1b51db2d06f3f54d5f303ce`, scientific intake through R37. Selected lead GPT-6.2 Astra/ultra. Three disjoint components of one finite E request configured GPT-6.2 Sol/ultra. Independent serving metadata unavailable. [Request and three verified pins](REQUEST_COMMON_SKELETA_20261201.md) · [Source decision](../../../brainstorm/notes/02_COMMON_SKELETA_20261201.md) · [Primary sources](../../references/README.md#one-triangulation-and-its-classical-skeleta)

## Classical skeleta and the marked specialization

| Checked declaration | Domain and conclusion |
| --- | --- |
| `simplexFaceChart_image_closedBall`, `_image_sphere`, `_image_ball` | For a nonempty face with k+1 vertices, a closed sup-norm k-ball maps onto its hull. The sphere maps onto the intersection with the costar, the subcomplex of faces which do not contain the chosen face. The open ball maps onto the complement of that intersection in the hull. This includes k=0. [Face charts](../../../../SmoothPoincare/QAF/SimplexFaceCharts.lean) |
| `cwComplex_simplicialCarrier_skeleton` | A finite geometric complex in a real normed space gives one finite classical CW structure on its whole subtype. For every k its classical k-skeleton equals the preimage of the geometric k-skeleton. [Finite CW construction](../../../../SmoothPoincare/QAF/SimplicialCarrierCW.lean) |
| `exists_skeletal_cubical_selfmap_homotopic`, `exists_cellularApproximation` | For every self-map d on the actual finite cubical carrier P and ε>0, the same g has the strict pointwise error bound, the homotopy in P and a piecewise-affine realization. One target triangulation on P, chosen for that tolerance, supplies all of the classical skeleta preserved by g. The underlying triangulation of the source is a face-compatible subdivision. [Dimension argument](../../../../SmoothPoincare/QAF/SkeletalApproximation.lean) · [CW data on P](../../../../SmoothPoincare/QAF/PunctureCellularTelescope.lean) |
| `MarkedEnd.poleOpen_cellularTelescope` | Fix the original marked inclusion, split i,b,R, d=iRb, the strict identity on K and the equivalence j from X to Tel(d) before ε. Both directions of the equivalence e between the actual Hausdorff quotients Tel(d) and Tel(g) preserve every bottom label. For every l the restriction of (j.trans e).invFun to the copy of K at level l equals the inclusion as a continuous map. [Public theorem](../../../../SmoothPoincare/QAF/PunctureCellularTelescope.lean) |

The older existential approximation hides its triangulations. Choosing a fine target first and subdividing that target on the source produces the witnesses for the shared filtration. The next CW proof needs countably many level and prism cells, attachment to both labelled rims, closure finiteness and weak topology on this quotient. The existing small-model universe change, point-case Whitehead and global continuous linear tangent trivialization have separate types. Flattening, ordered smooth lift, oriented degree-one comparison and the two signed characteristic equations refer to the same compact frame. The stereographic supplier gives an unflattened compact-side frame on the standard sphere. [Dated handoff and release conditions](../../../continuation-notes/02_AFTER_COMMON_SKELETA_20261201.md)

## Verification

The pinned full Lake build passed with 12,963 jobs. Before marking, the new public replay produced 18 axiom reports. The inherited comparison, puncture and compact-frame replays produced 14, 41 and 24 respectively. Every report used only `propext`, `Classical.choice` and `Quot.sound`. The new replay extracts the marked witness with the correct quantifier order, evaluates its inverse in M at arbitrary l and k, and transfers a separately supplied small CW model for the chosen representative's telescope. [New replay](../../../reviews/02_QAF_COMMON_SKELETA_REPLAY_20261201.lean) · [Comparison](../../../reviews/02_QAF_TELESCOPE_COMPARISON_REPLAY_20261201.lean) · [Puncture and round checks](../../../reviews/02_QAF_PUNCTURE_CW_REPLAY_20261201.lean) · [Same-frame endpoint](../../../reviews/02_QAF_COMPACT_FRAME_SUPPLIERS_REPLAY_20261201.lean)

A separate reader reconstructed a pinned application with both labelled equations, the inverse evaluated in M, and the zero-skeleton for the *same* witness in one conclusion. The face-chart component separately tested the empty parameter sphere in dimension zero and the approximation component tested a constant vertex assignment collapsing a face. These checks share the library and the new proofs. No noninjectivity restriction was used.

Run from `formalization/`.

```sh
lake build
lake env lean investigations-2/reviews/02_QAF_COMMON_SKELETA_REPLAY_20261201.lean
lake env lean investigations-2/reviews/02_QAF_TELESCOPE_COMPARISON_REPLAY_20261201.lean
lake env lean investigations-2/reviews/02_QAF_PUNCTURE_CW_REPLAY_20261201.lean
lake env lean investigations-2/reviews/02_QAF_COMPACT_FRAME_SUPPLIERS_REPLAY_20261201.lean
make -C blueprint-2
python3 investigations-2/numerics/PRIMITIVE_INTERFACE_BLUEPRINT_CHECK_20261201.py blueprint-2
```

The 64-page PDF, HTML and declaration index passed the rendered blueprint check with 264 labelled vertices, 335 graph edges and 712 distinct Lean links. The new finite-stage node carries both statement and proof marks. The general puncture CW node and full relative-frame node remain open. Repository hygiene reported its six previously recorded line-number links in the embedded-surface chat archive; all local Markdown targets in the changed formalization records resolved. [Blueprint chapter](../../../../blueprint-2/src/quaternionic_fillings.tex)

The shared checkout advanced concurrently to `9cef46384cd97bbeda5cc740b70125b9cf7c590f` for scientific manuscript work. That commit changed no formalization input. This packet and its handoff are uncommitted.
