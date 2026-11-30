# Continue after the represented primal chart theorem

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input 2fe7e3148bd4. Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable. [Formal parent](../research-progress/REGISTER.md) · [Pole owner](../01_pole_space_and_recognition/research-progress/REGISTER.md) · [Proof](../01_pole_space_and_recognition/notes/B02_PRIMAL_CHART_SYSTEM_20261130.md) · [Public audit](../numerics/PUBLIC_PRIMAL_CHART_SYSTEM_AUDIT_20261130.txt) · [Independent review](../reviews/PRIMAL_CHART_SYSTEM_REVIEW_20261130.md)

The represented primal chart theorem applies at any real weight on the original puncture. The compactly supported mixed Green tests give a coupled scalar-principal system for $h(V,\partial_j)$; weighted mass gives its outer-ball norm. Its smooth local representatives reconstruct the same lowered value. The updated marked inverse uses this result and the preceding scalar transposition. [Public physical theorems](../../SmoothPoincare/MasterTwo/WeightedPrimalInteriorRegularity.lean)

## Next geometric implication

At the compact pole the given negative form has an integrable norm. Both compact Hodge tests are available. Establish smooth closed representation of the **same field** across that pole, with equality almost everywhere for $dV_g$. The type retained by the public inverse is

~~~lean
∀ F : M → PoleTwoForm, CompactPoleL1WeakNegative d F →
  ∃ B : DifferentialForm I M 2,
    (fun q => (B q : PoleTwoForm)) =ᵐ[riemannianVolumeMeasure I M g] F ∧
      B.exteriorDerivative = 0
~~~

The primal theorem needs outer-ball square integrability; an application at the compact pole would need an independent argument for that stronger bound or a distributional proof starting at $L^1$. The fixed annular inequalities and zero smooth de Rham objects of degrees one on $X$ and two on $M$ are additional inputs. Theorem 6.2 acts at the single weight and Lemma 7.1 on the closed segment for the same distributions. [Compact tests](../../SmoothPoincare/MasterTwo/WeightedCompactDistribution.lean) · [Exact inverse type](../../SmoothPoincare/MasterTwo/WeightedPrimalInteriorRegularity.lean)

## Scientific returns

On investigation 08's specified ball the continued simple orbit's closed action rises but stays below $-534P/512$. Its disjoint phase mate stays below $-535P/512$. Positive mean action for all invariant probabilities remains open. On 09's fixed marked diagrams the no-birth search cycles through two charts. A bounded search with births gives a 56-crossing restart. The ninth pure move, the framed common placement and ordinary sliceness remain open. [08 outgoing passage](../../../papers/investigations-2/08_last_circle_proof/research-progress/handoffs/RETURN_OUTGOING_SCATTER_20261130.md) · [09 move-9 return](../../../papers/investigations-2/09_embedded_surface_disproof/research-progress/handoffs/RETURN_SSR_E03_MOVE9_20261130.md)

## Continuation prompt

> Continue the activated master-2 formalization from the represented primal chart milestone. Read both formal registers, the public theorem audit, independent hypothesis review and newer scientific owner returns. Preserve the selected lead, package pins, original signed chart and radius and the global tests. Start with the compact integrable weak negative two-form. Prove a smooth closed representative of that same field across the pole at the available integrability and in the original compact volume, or record the exact missing implication and advance ready dependencies. Keep the fixed annular inequalities, the two smooth de Rham objects, one-weight Theorem 6.2 and closed-segment Lemma 7.1 explicit until supplied. Audit and independently review new types and update the owning blueprint. Full A1 and A2 have independently replayed manuscript proofs and remain open in Lean. Universal zero-free existence remains open.
