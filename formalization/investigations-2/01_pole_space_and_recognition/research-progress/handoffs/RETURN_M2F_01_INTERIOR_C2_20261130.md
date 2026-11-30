# M2F-01-E03-C2 · Global compact integrability and weak Hodge tests

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input `c74de3a1b7e40846bdc36cdfca3a49886a755389`, the checked E03-C module, and its Green-transpose dependency repair. Configured bounded helper GPT-6.2 Sol/ultra. Actual serving settings unavailable. [Frozen request](REQUEST_M2F_01_INTERIOR_20261130.md) · [Module](../../../../SmoothPoincare/MasterTwo/WeightedCompactDistribution.lean)

## Checked compact field

For the same real scalar-free physical weak adjoint at $\delta=-3/2$, let $F$ be `compactPoleExtendTwoForm β` on the original compact smooth boundaryless manifold $M$. The existing compact-ball $L^1$ estimate is pushed to the image $U$ of that ball by the marked chart and its inverse, using precisely the original compact metric volume. Since the pole lies in $U$, its complement in $M$ lifts to a compact subset of the puncture. There the positive marked radius $r$ is smooth and integrable for the restricted original metric volume. Write $v=|\beta|_g$ and $w=r^{-1}|\beta|_g^2$ on the puncture. The physical midpoint theorem already accounts for both conformal factors and gives integrable $w$ for that volume. Recover a.e. measurability of $v$ from $v=\sqrt{rw}$ and use $2v\le w+r$, which follows from $(v-r)^2\ge0$. The inclusion of the puncture pushes its restricted volume to the corresponding compact-volume restriction on $M\setminus U$. Gluing the two integrable restrictions gives global integrability of $|F|_g$. [Original marked-ball norm](RETURN_M2F_01_INTERIOR_C_20261130.md) · [Physical midpoint mass comparison](../../../../SmoothPoincare/MasterTwo/WeightedMidpointGeometry.lean)

`compactPoleExtendTwoForm_integrable_midpoint_norm` is the global norm theorem. `compactPoleL1WeakNegative_of_midpoint_adjoint` supplies `CompactPoleL1WeakNegative d F`, which packages global compact norm integrability and `CompactPoleWeakNegative d F`. `CompactPoleL1WeakNegative.hodgeTests` gives, for every smooth one-form $a$ on $M$, integrability and zero integral separately for the signed coefficient of $da\wedge F$ and for $\langle da,F\rangle_g$. The orientation and all the tested coefficients come from the original Hodge contract. [Global compact wedge identity](../../../../SmoothPoincare/MasterTwo/WeightedCompactWedgeGlobal.lean)

## Narrowed independent suppliers

`midpoint_adjoint_rangeOrthogonal_of_L1_compact_suppliers` keeps the previous scalar regularity, normal frame and atlas hypotheses. In addition it consumes the following premises, where `μM` denotes `riemannianVolumeMeasure I M g`.

```lean
(compactRegularity : ∀ F : M → PoleTwoForm, CompactPoleL1WeakNegative d F →
  ∃ B : DifferentialForm I M 2, (fun q => (B q : PoleTwoForm)) =ᵐ[μM] F ∧
    B.exteriorDerivative = 0)
(deRhamExactness : ∀ B : DifferentialForm I M 2, B.exteriorDerivative = 0 →
  ∃ a : DifferentialForm I M 1, a.exteriorDerivative = B)
```

Its conclusion remains `(markedGaugeRealization d e (-(3/2))).rangeᗮ = ⊥`. The regularity theorem still has to construct the smooth representative of the compact tested equation and identify classical closedness. The independent cohomological input supplies a smooth primitive in degree two.

## Pinned verification

`lake build +SmoothPoincare.MasterTwo.WeightedCompactDistribution` succeeded in `formalization` on Lean `v4.35.0-rc3`. The public import replay and `#print axioms` on the four new theorems list only `propext`, `Classical.choice` and `Quot.sound`.
