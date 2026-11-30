# Transport of a null disk through the named 17-crossing knot

30 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Exact serving variant and effort unavailable. Input baseline `bcacf7aa9e3b`. The bounded execution checked six existing pairs and one simultaneous drilling. The result uses the signed green b from the second Dunfield–Gong Table 11 row, for which even s₊ is 2. Knot identities, surgery directions and disk framings enter the proof. [Mathematical review](../../../reviews/codex/GIRAUDIN_17NH0010647_20261130.md) · [Fresh green-knot computation](../friend_48/knotjob_even_diagram2.json)

Let K denote the signed blue seed, and Fᵢ the friend recorded at geodesic index i. Suppose the inverse image of the target's zero-framed meridian is represented in the source diagram by the unknot with framing −d for d ≥ 0. A source null disk in a punctured sum of p negative projective planes implies a target null disk in the sum of p+d negative planes. For d = 0 the auxiliary unknot disk lies in the standard ball. For d > 0, tube its interior to one line in each of d distinct positive planes to realize the required square +d, then apply Nakamura's Lemma 3.5. The output disk remains null-homologous. This makes the rule composable without changing the sign of the ambient definite sum. If the end knot is b, puncturing its disk would force even s₊ ≤ 0 by Ren. [Nakamura, Lemma 3.5](https://arxiv.org/pdf/2203.14270#page=8) · [Ren, Theorem 1](https://arxiv.org/html/2502.20728v1)

| From | To | Checked lift | Argument |
| --- | --- | --- | --- |
| K | b | Unknot, −1 | Signed Table 11 comparison and marked re-drill |
| F₂₀ | K | Unknot, 0 | Reverse of zero-trace control |
| F₁₀₁₉ | K | Unknot, −1 | Reverse of the marked two-cusp construction |
| F₁₁₂₇ | K | Unknot, −2 | Same reversal, checked against the 98-crossing PD |
| F₁₂ | b | Unknot, −3 | Separate simultaneous drilling and direct single-core replay |

Consequently K, F₂₀, F₁₀₁₉, F₁₁₂₇ and F₁₂ are excluded even as H-slice knots on these signed negative sums. The #13 reverse edge (−1) also gives this stronger obstruction for the first published nonslice friend. The terminal b is excluded already by its positive even coordinate. A direct #1019 → b computation gives a second route through a trefoil lift. The direct #1127 → b lift has a more complicated exterior; the two-step argument bypasses that disk question. [Three direct transfers](../transfer_to_b/README.md)

## Reverse slopes

In the original two-cusp exterior, use (μ,λ) for the source K cusp. The other cusp's recorded S³ slope fills to the exterior of the reverse core J. Filling the remaining cusp on λ produces the friend's S³. Thus the meridian of J is (0,1) and the old μ, up to sign, represents the attaching slope for the reverse map. All the reverse core groups simplify to a free group on one generator, the group of the unknot. If (μ,λ) map to (u,v) times the generator, |v|=1. Choose (0,1), (−1,0) as an oriented basis. The Seifert longitude is then (−1,u/v), the attaching slope is (−1,0), and its framing is −u/v. This computes the sign on the reverse side without assuming that it is the negative of the forward framing. As a handle check the original two-component surgery matrix has diagonal (0,k) and linking ℓ=±1. The dual matrix is its negative inverse, with the reverse core's diagonal entry k.

| Reverse source | Forward k | Measured reverse k |
| --- | ---: | ---: |
| F₁₂ | +2 | +2 |
| F₁₃ | −1 | −1 |
| F₂₀ | 0 | 0 |
| F₄₈ | −1 | −1 |
| F₁₀₁₉ | −1 | −1 |
| F₁₁₂₇ | −2 | −2 |

The +2 reverse edge at #12 does not lead into a negative definite sum. For that member we use the direct map to b. This also illustrates why the framing belongs to a directed comparison, and why different paths deserve separate tests.

## Checks and reproduction

[replay.py](replay.py) starts from the signed 17-crossing PD and obtains both Table 11 endpoints directly. It selects fresh drilling words through length five on a retriangulation, matches the ordered peripheral bases to each archived two-cusp manifold, verifies each signed friend against its own PD and reconstructs the reverse groups and slopes. It checks all six recorded hits. [Signed reverse-lift receipt](reverse_lifts.json)

[double_drill.py](double_drill.py) starts anew at the signed blue PD and locates the two distinct cores for #12 and b on its zero surgery. It drills them simultaneously at 120-bit precision and retains the two genuinely meridian-marked exterior matches. In the stored run the #12 and b exterior meridians are (−1,1) and (0,1) on the respective drilled cusps. Filling on the #12 meridian leaves the lift of b in the #12 three-sphere. It has group ⟨a | ⟩, boundary exponents (1,−3), null longitude (3,1) and attaching framing −3. A separately written [direct computation](../transfer_to_b/results.json) starts in the #12 exterior and recovers the same signed conclusion. [Simultaneous-drilling receipt](simultaneous_12_b.json)

Using SnapPy 3.1.1 and Spherogram 2.4.1, from this directory run

```sh
python -B replay.py --seed 3711
python -B double_drill.py --seed 3711
```

Both scripts were also run with seed 4617. The words and presentations can vary. All signed reverse framings, matching PD crossing counts and the direct −3 framing agreed. Complex lengths locate proposed curves. The endpoint checks use the actual fillings, triangulation isomorphisms and peripheral coordinates. SnapPy, its group simplifier and the signed PD inputs remain shared dependencies. Complete checked triangulation-move and Tietze-move certificates are outstanding. The length-five output is a finite list with no completeness claim about the zero-surgery class.
