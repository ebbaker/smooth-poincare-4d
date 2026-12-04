# Six finite groups in the first tetrahedral and icosahedral fillings

4 December 2026, for Edward B. Baker III. OpenAI Codex, gpt-6.2-astra/ultra. Baseline 2eb438a31d7d; input is the seven-generator presentation from the E05 coordinate diagram before any Tietze elimination. The numerical data and the following check are independent of the search for a finite filling, conditional on the signed diagram and its three peripheral insertions. [Diagram code](../numerics/e05/diagram.py) · [Signed actions](../numerics/e05/terminal_actions.json) · [Independent reader](../numerics/e05/verify_terminals.py)

**Certificate.** For each row the permutations give a transitive right action satisfying every input relator. Collapse a spanning tree in the resulting covering presentation complex. The directed positive edges off the tree are generators of the vertex stabilizer; reverse traversals read their inverses. For every relator at every vertex, read the remaining edges around the lifted boundary. This presents the stabilizer by the path-lifting construction. Each elimination uses a relator containing one occurrence of the removed generator or its inverse, substitutes that word in every other relator, and cyclically and freely reduces. The finite reader eliminates all stabilizer generators. Hence the action is regular and its size is an upper as well as a lower bound on the group order. In each group of order 2p>2 the reader finds two actual involutions whose product has odd order p, with the first involution outside the rotation subgroup. They generate the whole dihedral group.

| Marked input | Slope pλ+qμ | Exact group |
| --- | --- | --- |
| T₂,₁ | λ−μ | C₂ |
| T₂,₁ | 2λ−μ | D₁₈ |
| T₁,₅ | λ−μ | C₂ |
| I₃ at I*×C₇ | λ−μ | D₃₀ |
| I₅′ at I*×C₇ | λ−μ | C₂ |
| I₅′ at I*×C₇ | 2λ−μ | D₁₄ |

Run `python3 -B papers/master-3/numerics/e05/verify_terminals.py` from the repository root. The first case is a six-point D₆ control. The JSON SHA-256 is a3ef677d57ca75a5f87f8a69e9cf43bf16f19ee556cc0a07128a70ffa46ea1e8. Every target uses the original six singular meridians and the ordinary meridian. The rose presentation and the signed relators are part of the finite input. The check of the geometric source of those relators is separate.

**Peripheral sign check, working project argument.** In an oriented Hopf chart the seam half-turns have lifts bᵢ=(vᵢ,exp(iθᵢ)j). With the left-right convention q↦lqr⁻¹, a physical positive Hopf turn q↦q exp(iP) is represented by f=(1,exp(−iP)). Choose the mate cᵢ=f bᵢ. The corner translation d=bᵢ bⱼ has left component vᵢvⱼ=exp(uπ/a) at the oriented corner u. Its a-th power has left component −1 and, modulo the common sign, right component (−1)^(a+1) exp(ia(θᵢ−θⱼ)). Thus dᵃ=fᵏ imposes a(θᵢ−θⱼ)=−kP−(a+1)π modulo 2π. For the three corners in cyclic order the following are simultaneous differences in units of π:

| Input | P/π | (θ₁−θ₂, θ₂−θ₃, θ₃−θ₁)/π |
| --- | --- | --- |
| T₂,₁ | 1/3 | (−1/9,4/9,−1/3) |
| T₁,₅ | 1/5 | (−4/5,−4/5,−2/5) |
| I*×C₇ | 1/7 | (−5/7,−6/7,−3/7) |

The sums are zero modulo 2π. In the twisted T case the right components of b₁b₂ and b₂b₃ have exponents 8π/9 and 13π/9. These reduce to +2π/9 and −2π/9 modulo the pure right period π/3 with the central signs accounted for. Thus the two 3-corners have their required opposite twist cosets. A first calculation giving **+**kP on the right chose the inverse fibre translation. It tests a reversed chart and does not verify the stated positive physical turn. The table above corrects that check. In the triangular chamber choose the 3-corner at the positive (1,1,1) tetrahedral vertex for the generator with matching twist. The quaternionic projection class of a word in the bᵢ is determined up to common sign by its product of normals. The identification of the quotient paths, charges and slope starts is given in the [E05 geometric return](../research-progress/handoffs/RETURN_E05.md).
