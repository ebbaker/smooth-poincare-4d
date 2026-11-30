# E return · Positive orthonormal frame at the marked pole

Prepared for Edward B. Baker III on 29 November 2026 (America/New_York) with
OpenAI Codex assistance. Serving model and effort are unavailable to the
packet worker. The [frozen request](REQUEST_M2F_01_POSITIVE_FRAME_EXISTENCE_20261129.md)
uses baseline `be008c4eaaf8a5f3951d28c637f783f69ef3fef0` and the
[marked exponential chart](RETURN_M2F_01_POSITIVE_NORMAL_CHART_20261129.md).
The chart module used for this check has SHA-256
`11d05a3947187b027e609caa952386a9d2fafc2367f1cebe593aa515cc30fba6`.

[PositivePoleFrame.lean](../../../../SmoothPoincare/MasterTwo/PositivePoleFrame.lean)
starts from the pinned `NormalCoordinates.normalBasis g p` for the
original metric. It reindexes using the given manifold orientation's
dimension equation and applies mathlib's `Basis.adjustToOrientation` to
`O.orientation p`. If needed the adjustment negates one basis vector.
Negation preserves the diagonal Gram entries and the off-diagonal zero
entries. Extensionality of the two bilinear pairings then gives the
metric identity on every pair of model vectors.

- `positivePoleFrame g O p` is a continuous linear equivalence from
  `PoleModel` to `TangentSpace I p`.
- `positivePoleFrame_inner g O p u v` identifies the pullback of
  `g.inner p` with `inner ℝ u v`.
- `positivePoleFrame_orientation g O p` identifies the orientation
  of the transported standard basis with `O.orientation p`.
- `exists_positivePoleFrame g O p` packages both properties on the
  same frame at the original pole.
- `RiemannianHodgeContract.poleTopFrameValue_positivePoleFrame_eq_one_iff`
  says the specified top form's value in this positive orthonormal
  frame is +1 exactly when its induced orientation is
  `O.orientation p`. The frame is chosen from `g` and `O` alone,
  so the orientation of the specified `ν` remains a signed test
  on the original Hodge contract.

The frame construction works on the smooth four-dimensional charted
manifold with the given smooth Riemannian metric and independent
manifold orientation. With the boundaryless model and Hausdorff tangent
bundle of the marked exponential chart, the frame can be passed to
`framedNormalPoleChart g p` to obtain a centered `SmoothPoleChart I M p`
with the stated inverse differential. This is a pointwise finite-dimensional
supply result and makes no assertion about smooth variation of the frame.

`lake build +SmoothPoincare.MasterTwo.PositivePoleFrame` passed with
4,133 jobs under Lean `4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. An isolated import
`#check`ed all five public declarations and applied the construction
and the inverse differential theorem to the resulting chart. Each
public declaration depends only on `propext`, `Classical.choice`
and `Quot.sound`. Independent acceptance belongs to the lead review.
