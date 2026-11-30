# M2F-01-E03-C · Compact negative-form regularity

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input `c74de3a1b7e40846bdc36cdfca3a49886a755389` and the concurrent repair of the Green-transpose dependency. Configured bounded helper GPT-6.2 Sol/ultra. Actual serving settings unavailable. [Frozen request](REQUEST_M2F_01_INTERIOR_20261130.md) · [Module](../../../../SmoothPoincare/MasterTwo/WeightedCompactNegativeRegularity.lean)

## Checked transfer

`CompactPoleWeakNegative d F` uses the original metric volume $dV_g$, the prescribed orientation and its middle-degree star, and all smooth global one-form tests $a$. It asserts $*_gF=-F$ almost everywhere and integrability and vanishing of the signed coefficient of $da\wedge F$. `compactPoleWeakNegative_of_midpoint_adjoint` establishes the predicate for the actual `compactPoleExtendTwoForm β` of a scalar-free physical weak adjoint at $\delta=-3/2$. The conformal factor on the puncture is strictly positive, the middle-degree star is conformally invariant, the original puncture volume maps to the compact volume restricted to the puncture, and the zero extension satisfies the star identity at the pole. The global test uses the previously proved compact wedge transfer. [Reviewed wedge identity](../../../../SmoothPoincare/MasterTwo/WeightedCompactWedgeGlobal.lean)

`compactPoleBallVolume_integrable_midpoint_norm` proves that on a positive ball of the original marked chart, the compact-metric norm of that extension is integrable against the pulled-back compact metric volume. The two integrable quantities are the norm square times the compact chart radius and the inverse compact chart radius. The weighted square recovers a.e. measurability of the norm off the null pole.

`CompactPoleWeakNegative.coclosed` derives the tested codifferential equation, namely integrability and zero integral for $\langle da,F\rangle_g$. Star symmetry and negative chirality identify its coefficient almost everywhere with the negative signed wedge coefficient. `CompactPoleWeakNegative.smooth_wedge_tests` transfers the original global wedges to any smooth representative of the same field. `compactPole_smooth_negative_of_ae_eq` lifts negative chirality of that representative to every point, including the pole. The argument compares continuous coordinates of $*_g B$ and $-B$ in the actual two-form bundle using full support of the compact volume.

## Independent suppliers

`midpoint_adjoint_rangeOrthogonal_of_separate_compact_suppliers` keeps the reviewed compact Riemannian manifold, puncture, normal frame, end atlas and scalar regularity input. In addition, it consumes the following two premises, where `μM` denotes `riemannianVolumeMeasure I M g`.

```lean
(compactRegularity : ∀ F : M → PoleTwoForm, CompactPoleWeakNegative d F →
  ∃ B : DifferentialForm I M 2, (fun q => (B q : PoleTwoForm)) =ᵐ[μM] F ∧
    B.exteriorDerivative = 0)
(deRhamExactness : ∀ B : DifferentialForm I M 2, B.exteriorDerivative = 0 →
  ∃ a : DifferentialForm I M 1, a.exteriorDerivative = B)
```

The conclusion is `(markedGaugeRealization d e (-(3/2))).rangeᗮ = ⊥`. The compact analytic premise supplies a smooth closed representative of the given weak closed and weak coclosed field. The distributional Hodge equations on a smooth boundaryless manifold give this via local elliptic regularity and identification of the differentiated smooth representative with its distributional derivative. That elliptic step and the conversion of the smooth wedge tests to classical closedness are outside this return. The topological premise supplies the actual smooth primitive of a closed two-form from vanishing compact real de Rham cohomology in degree two. The signed-energy reduction then uses that primitive as one of the same compact tests. [Melrose, Lecture 22, local elliptic regularity for systems](https://math.mit.edu/~rbm/18-155-F17/L22.pdf) · [A1 derivation, §2](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md)

## Pinned verification

`lake build +SmoothPoincare.MasterTwo.WeightedCompactNegativeRegularity` succeeded in `formalization` on Lean `v4.35.0-rc3`. A standalone public import and `#print axioms` on the six theorems list only `propext`, `Classical.choice` and `Quot.sound`. Positions requiring elliptic or cohomological inputs are explicit theorem parameters.
