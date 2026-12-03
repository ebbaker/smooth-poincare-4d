# M2F-17 · Point characterization and descent replay

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded worker launch requested GPT-6.2 Sol at ultra effort. Effective serving variant, effort and tier are unavailable. Input checkout `fbe7858f6ab0ffae56e127fa352df0d6d0fecf6b`. SHA-256 prefixes are follow-on request `18c260c063a1`, checked `HandleExcess.lean` `23f10681eace`, and checked `HandleDescent.lean` `bfc1ecfede65`. [Follow-on request](REQUEST_17_E01_POINT_CHARACTERIZATION_20261203.md) · [Frozen descent request](REQUEST_17_RETURN_AND_TRANSPORT_20261203.md)

## E01 point characterization

The same universe-polymorphic `D : SignedIncidence A B positive` now has a public theorem `SmoothPoincare.MasterTwo.normalizedExcess_eq_zero_iff_points` at the exact frozen type.

```lean
D.excess = 0 ↔
  (∀ i, ∃ x : ↥(A i ∩ B i), positive i i x = true ∧ ∀ y, y = x) ∧
  (∀ i j, i ≠ j → IsEmpty ↥(A i ∩ B j))
```

The forward implication transports the singleton and empty cells through the given equivalences. In the reverse implication any negative slot would give an impossible point. Its image in a diagonal singleton has sign true, and an off-diagonal image would belong to an empty intersection. Normalization then determines the positive counts. The quantifier on each diagonal ranges over the full intersection subtype. [HandleExcess.lean](../../../../SmoothPoincare/MasterTwo/HandleExcess.lean)

## E02 independent public replay

`existsZeroExcess_of_returnDescent` has independent universes for the state type and level carriers. The assumption quantifies over reachable positive states from the fixed start, and requires a single supplied return to a state of strictly smaller excess. Each excess uses the rank and signed diagram attached to its own state. The strong induction starts at the given state by reflexivity. Its recursive step extends the current path by the supplied return and applies the induction hypothesis at the strictly smaller natural excess. The conclusion supplies an existential reachable zero under the successor hypothesis. Interpreting states and returns on the marked smooth cobordism requires the geometric supplier. [HandleDescent.lean](../../../../SmoothPoincare/MasterTwo/HandleDescent.lean)

A separate temporary file imported `SmoothPoincare` after the lead's public rebuild. It used a rank-one common intersection of three signed points, with two positive and one negative, and an empty rank-zero level with a different carrier. The sole return takes the rank-one starting state of excess two to the rank-zero state. A third state has excess two, is proved unreachable from the start, and has no outgoing return. The application yields reachable zero in this system. A second application starts at the rank-zero state and checks the reflexive case. The lead's saved replay has its own rank-three to rank-zero return and an isolated positive rank-two state. [Saved public replay](../../numerics/SignedHandleReplay.lean)

## Verification

`lake env lean SmoothPoincare/MasterTwo/HandleExcess.lean`, the saved public replay and the independent public-import file all passed in `formalization/`. The independent public import checked the exact point-characterization type, the elaborated varying-rank descent type and both axiom lists. Each theorem depends on `propext`, `Classical.choice` and `Quot.sound`. The pinned Lean was `v4.35.0-rc3` at `470d5ce1400764999581fd26d5d72b00d990b0f4` with mathlib at `c55e6e786f49471c72fbddbec5415808896aec1e`.
