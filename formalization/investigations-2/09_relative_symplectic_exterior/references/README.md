# References for relative framing and the twice-punctured exterior

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December
2026 (America/New_York). Actual serving model and effort are unavailable.
The passages below were checked online on that date. The linked canonical
records identify the editions and one-based PDF page numbers.
[Canonical records](../../../../references/README.md#sources-for-the-quaternionic-annular-fillings-manuscript)
· [Shared bibliography](../../../../references/references.bib)

## Compact-frame suppliers

- `Milnor1959CWType`, Corollary 1, supplies a countable CW model of the actual
  open puncture \(X\) as a separable metrizable manifold. The smooth puncture
  is Hausdorff and second-countable.
- `Hatcher2002AlgebraicTopology`, Corollary 4.33, applies to the map from the
  simply connected, integrally acyclic CW model to a point. Transport the
  resulting contractibility to \(X\), then use the homotopy equivalence of
  the actual compact-side inclusion \(K \hookrightarrow X\).
- `Hatcher2017VectorBundles`, Theorem 1.6 and Corollary 1.8, give a continuous
  fiberwise linear trivialization of the underlying real tangent bundle over
  the contractible paracompact \(X\). Positivity with respect to the pulled-back
  marked volume and smoothness are supplied by the separate Lean constructions.

[Consuming compact-frame review](../../brainstorm/notes/02_COMPACT_FRAME_SUPPLIERS_20261201.md)
· [Formalization scope](../research-progress/02_REGISTER.md)

## Characteristic-number inputs

- `MilnorStasheff1974CharacteristicClasses`, Corollary 11.12, identifies the
  tangent Euler number on the closed oriented smooth homotopy four-sphere
  with its Euler characteristic, \(2\). Corollary 15.5 gives the Pontryagin
  class of the underlying real bundle of a complex bundle, used to evaluate
  the left clutch generator in the signed calculation.
- `Hirzebruch1953Signature`, Theorem 3.1, gives the tangent first Pontryagin
  number as three times the signature, which is zero on the homotopy sphere.
  These evaluations enter the supplier for the characteristic equations
  of the ordered clutch lift.

[Signed framing calculation](../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/research-progress/handoffs/RETURN_E12_FORMAL_EXTERIOR_20261201.md)
· [Scientific references for the relative framing and jets](../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/references/README.md#relative-extension-away-from-a-second-ordinary-point)
