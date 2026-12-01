# QAF-F10-E03g · Independent collar endpoint readback

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. The request selected GPT-6.2 Astra/ultra as lead
and GPT-6.2 Sol/ultra for bounded execution. Actual serving model and
reasoning effort are unavailable. Starting checkout
`e44375e3bdc378bc534a2daac6aba6292cf1b181`. The manuscript input is
`lem:ball-match`, Git blob `4a3643f7b428e49e70e662b4ac0bc6f01343a342`.
[Frozen request](REQUEST_INVERSE_COLLAR_CAP_20261201.md) · [Manuscript section](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex)

## Manuscript readback

- The local theorem fixes a marked ordinary chart, its given positive
  exterior `E`, a radius `s > 0`, and a positive smooth Cartesian cap on
  an open `U` containing the closed radius-`s` ball. The ball also lies
  in `C.freeChart`, which keeps it inside the chart target and away from
  the closed held neighborhood. `EqualCollarTrace` compares both tangent
  arguments of the actual pullback by `n ↦ s • n.val` for every unit
  `n`. The mixed components are free at the cut. [Endpoint source](../../../../SmoothPoincare/QAF/CollarMoserFilling.lean) · [Trace and common band](../../../../SmoothPoincare/QAF/CollarMatchingData.lean)
- The cap is pulled back by `timeDependentFlow … 1 0`, from terminal
  points back to the initial cap. The curvature identity is
  `F_e = (ψ₁⁻¹)^* F_c` in the full Cartesian slots. The determinant of
  the inverse map is positive by the sign theorem for a diffeomorphism
  equal to the identity off a compact set. The gauge adds the derivative
  of one real function on the collar and leaves this positive curvature
  intact. [Transport](../../../../SmoothPoincare/QAF/CollarCurvatureTransport.lean) · [Inverse cap](../../../../SmoothPoincare/QAF/CollarInverseCap.lean) · [Gauge](../../../../SmoothPoincare/QAF/CollarGauge.lean)
- The local result stays on `U` and returns exact cap agreement for a
  positive center radius, and exact equality to `C.chartExteriorPrimitive E`
  throughout `s-b < ‖x‖ < s+b` for some `0 < b < s`. The same exterior
  is carried through the marked pasting. Its open retained set contains
  the original held end, the whole rim at radius `s`, and every exterior
  point outside the open cut, including points outside the chart. The
  global theorem returns the exact original-chart pullback of the cap
  in a neighborhood of `q`. Pasting uses a retained radius strictly
  between `s-b` and `s` and needs clearance only for the closed
  radius-`s` ball. [Marked chart descent](../../../../SmoothPoincare/QAF/DyadicMarkedCap.lean) · [Outside-cut contract](../../../../SmoothPoincare/QAF/FillingApplication.lean)
- In the R09 application one may fix the disk and sufficiently small
  radius before choosing an exterior. The endpoint consumes the whole
  trace measured on that selected exterior and returns agreement with
  that same exterior. R09 supplies a scalar integral on one exterior;
  the existence of a full trace admitting a positive cap remains a
  separate premise. [R09 scalar conclusion](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/signed_flux.tex#L55)

## Independent import replay

The endpoint build `lake build SmoothPoincare.QAF.CollarMoserFilling`
succeeded. I ran `lake env lean /tmp/qaf_e03g_replay.lean` from
`formalization/`, importing only that module. The source SHA-256 was
`561700ff8caaca285c20c90e1db67257e877dca68078d54ab37dc587bba7b15f`.
Lean was `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`,
and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.

`#check`, `#print`, and `#print axioms` replayed each public declaration
in `SmoothPoincare.QAF.OrdinaryCut`.

| Declaration | Verified conclusion |
| --- | --- |
| `exists_matchedCartesianCap_of_tangential_eq` | Smooth positive corrected cap on the stated `U`, original center germ, actual exterior primitive on an open two-sided collar |
| `exists_positiveFilling_of_tangential_eq` | Marked filling and a `LocalBallReplacement C s E`, with both restrictions, chartwise germ and literal equality at all `OutsideCut` points |
| `nonempty_localBallReplacement_of_tangential_eq` | Cap replacement for that same `C`, `s`, and `E`, directly usable by the local filling applications |

All three auditable declarations depend on
`[propext, Classical.choice, Quot.sound]`. Two additional Lean examples
derived membership in the open retained set and literal equality of
primitives at every physical rim point, and the original-chart pullback
identity at `q` using `C.chart.pole_eq_zero`. The first also checks that
the retained set includes `T.neighborhood`.

The public endpoints match `lem:ball-match` at the stated conditional
scope, and the same-exterior order of quantifiers is preserved.
