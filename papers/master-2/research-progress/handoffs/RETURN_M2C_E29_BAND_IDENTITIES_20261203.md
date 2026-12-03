# E29 · Two exact meridian and band identities

3 December 2026 for Edward B. Baker III with OpenAI Codex assistance. Bounded lead replay on the selected gpt-6.2-astra/ultra configuration. Realized service settings unavailable. Compiled at ef772fc2f015, against mathlib c55e6e786f49 and Lean 4.35.0-rc3 (470d5ce14007). The Lean source hash is 51182541f6822b9f84594b06dc03fb6b38fec3a6a1e1833d86696bc8fd6a35a0. [Kernel input](../../numerics/M2CThreeDotBand.lean) · [Source diagram words](../../numerics/m2c_rim/three_dots.json) · [Based cut, prefix and two whiskers](../../numerics/m2c_rim/exact_band.json)

Starting in the repository's formalization directory, the following completed with exit 0.

```sh
lake env lean -DwarningAsError=true ../papers/master-2/numerics/M2CThreeDotBand.lean
```

```text
'M2CThreeDotBand.positiveMeridian' does not depend on any axioms
'M2CThreeDotBand.twoDetours' does not depend on any axioms
```

The first identity checks the unrearranged product of the based trefoil word and the conjugated lower parallel against the specified conjugate of the positive generator in any group. The second checks the ordered product of the positive old-dot turn and negative rim turn against the adjusted forward basing in that same group. No assertion about recognizing meridians from the diagram, minimizing intersections, ambient isotopy of the bands, disk existence or smooth closed type enters the Lean statements.
