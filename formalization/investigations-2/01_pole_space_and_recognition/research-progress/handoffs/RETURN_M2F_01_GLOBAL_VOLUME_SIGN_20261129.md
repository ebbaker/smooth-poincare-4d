# E return · The global sign of the specified volume

Prepared for Edward B. Baker III on 29 November 2026 (America/New_York) with
OpenAI Codex assistance. Serving model and effort are unavailable to the packet
worker. Input baseline `be008c4eaaf8a5f3951d28c637f783f69ef3fef0` and the
[frozen global sign request](REQUEST_M2F_01_GLOBAL_VOLUME_SIGN_20261129.md).
This packet uses the existing [marked chart](RETURN_M2F_01_POSITIVE_NORMAL_CHART_20261129.md),
[positive frame](RETURN_M2F_01_POSITIVE_FRAME_EXISTENCE_20261129.md) and
[conformal contract](../../../../SmoothPoincare/MasterTwo/ConformalHodgeContract.lean).

[OrientedHodgeVolume.lean](../../../../SmoothPoincare/MasterTwo/OrientedHodgeVolume.lean)
constructs a `ManifoldOrientation I M 4` from the originally specified smooth
nowhere-zero top form in the given `RiemannianHodgeContract I g ν p s`. In
each actual tangent fibre it takes the ray of `(ν x).toAlternatingMap`
and reindexes by the degree equation. In each bundle chart the
representative of the form is its pullback by the inverse of the tangent
chart equivalence. Its evaluation on a fixed model basis is continuous
and nonzero at the chart point. In a neighborhood the ratio to the
value at that point is positive, in both sign cases. The chart
representatives are therefore positive scalar multiples of one another,
by the alternating determinant formula. This proves the local
constancy required by `ManifoldOrientation`.

- `RiemannianHodgeContract.volumeOrientation` is the constructed global
  orientation.
- `RiemannianHodgeContract.volumeOrientation_at_pole` identifies its value
  at the original `p` with `d.poleTopOrientation`.
- `RiemannianHodgeContract.volumeOrientation_eq_iff_of_frame` applies on a
  preconnected manifold with any given independent orientation `O`. For
  any `O`-positive `g)-orthonormal frame `F` at the original pole,
  `d.volumeOrientation = O` if and only if `poleTopFrameValue ν F = 1`.
  The earlier signed test supplies equality at the pole and the pinned
  `ManifoldOrientation.eq_of_eq_at` propagates it to every fibre.
- `RiemannianHodgeContract.volumeOrientation_eq_iff` applies that
  criterion using the previously constructed `positivePoleFrame g O p`.
- `RiemannianHodgeContract.conformal_volumeOrientation` identifies the
  orientation of the rescaled contract with the original one. Its
  proof compares rays pointwise using `Real.exp_pos (4 * f x)`, so
  this comparison holds on the entire manifold without preconnectedness.

This verifies global agreement for the specified orientation and top
form under the signed test. The comparison uses the original scale and
the original pole of the contract.

`lake build +SmoothPoincare.MasterTwo.OrientedHodgeVolume` passed
with 4,138 jobs under Lean `4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. An isolated import
`#check`ed all five public declarations. Each `#print axioms` lists
only `propext`, `Classical.choice` and `Quot.sound`. Independent
acceptance belongs to the lead review.
