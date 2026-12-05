# The slope of the unrestricted twistor infimum

4 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex. Actual serving model and reasoning effort unavailable. The SHA-256 prefixes identify the working sources at checkout `d47e08f55576`. The proposition and its source proof were read for planning. The [register](../research-progress/REGISTER.md) owns formal verification status.

| Source | SHA-256 prefix | Passage |
| --- | --- | --- |
| [Master manuscript](../../../../papers/master-3/manuscript/homotopy_four_spheres_by_cases.tex) and [included §7.2](../../../../papers/master-3/manuscript/normalized_twistor_selection.tex) | `5a0d34a1f39b7bd4`, `73a417a0d260ec46` | `sec:metric-spinor`, `prop:case-slope` and its use in `cor:case-compact-selection` |
| [Normalized metric–spinor paper](../../../../papers/investigations-3/07_normalized_metric_spinor/manuscript/normalized_metric_spinor.tex) and [selection chapter](../../../../papers/investigations-3/07_normalized_metric_spinor/manuscript/selection.tex) | `c05940f7b62f70f7`, `ab5f0c1a6138e7cb` | `eq:costs`, `eq:infima`, `thm:slope`, `eq:slope` |
| [Concentration chapter](../../../../papers/investigations-3/07_normalized_metric_spinor/manuscript/concentration.tex) | `d6ce7a8f398994e5` | `prop:wide` supplies recovery at every fixed smooth background. `thm:chart` addresses the restricted flat-ball family. |

## The statement to formalize

Fix any closed, connected, oriented smooth spin four-manifold \(M\) with a specified spin structure. Let \(\mathcal A(M)\) contain **all** smooth Riemannian metrics \(g\) of volume \(V_0=8\pi^2/3\) paired with a smooth untwisted positive half-spinor of unit \(L^2(g)\) norm. Use self-dual two-forms acting on \(S^+\), Clifford squares \(c(X)^2=-|X|^2\), and \(P_{g,X}\psi=\nabla_X\psi+\tfrac14c(X)D_g^+\psi\). Define

\[
 F(g,\psi)=\tfrac12\int_M |P_g\psi|^2\,dV_g,\qquad
 C(g)=\int_M |\operatorname{Ric}_g-\tfrac14R_g g|_g^2\,dV_g .
\]

Write \(c=\inf_g C(g)\) over the volume-normalized metrics. For each \(s>0\) write \(m_s=\inf\{C(g):(g,\psi)\in\mathcal A(M),\ F(g,\psi)\le s\}\), and set \(m=\sup_{s>0}m_s\). For \(\varepsilon>0\), let \(I(\varepsilon)=\inf_{\mathcal A(M)}(F+\varepsilon C)\). The targets are

1. Each positive sublevel is inhabited. The real numbers \(m_s\) increase as \(s\) decreases to zero and converge to the finite \(m\), with \(c\le m\le c+32\pi^2\).
2. \(I(\varepsilon)/\varepsilon\to m\) as \(\varepsilon\to0^+\).
3. For every sequence \(\varepsilon_j>0\) tending to zero and all normalized pairs \(q_j\) with \(F(q_j)+\varepsilon_j C(q_j)\le I(\varepsilon_j)+e_j\) eventually, where \(e_j/\varepsilon_j\to0\), one has \(C(q_j)\to m\) and \(F(q_j)/\varepsilon_j\to0\). For any such parameter sequence, such approximants exist. A tolerance \(e_j=\varepsilon_j^2\) suffices for existence. [Source theorem and proof](../../../../papers/investigations-3/07_normalized_metric_spinor/manuscript/selection.tex)

## Where the geometry enters

For every smooth normalized background \(b\), the wide-neck construction gives normalized pairs on the given carrier whose defect tends to zero and whose cost tends to \(C(b)+32\pi^2\). Every positive sublevel consequently has cost infimum at most \(C(b)+32\pi^2\). Taking the infimum over \(b\) gives the unrestricted upper bound, even when no metric realizes \(c\). Equality for a restricted family requires the flat chart and trivial background kernel of the separate sharp-cost theorem. On the round sphere a normalized twistor with its Einstein metric gives \(c=m=I(\varepsilon)=0\). [Recovery owner](../../12_conformal_chart_inflation/README.md) · [Sharp chart theorem](../../../../papers/investigations-3/07_normalized_metric_spinor/manuscript/concentration.tex) · [Round comparison](../../../../papers/investigations-3/07_normalized_metric_spinor/manuscript/selection.tex)

The infimum argument also applies on the two homology-sphere controls. Existence of smooth positive same-carrier metric limits is the additional selection question. For the sign of a fixed-parameter stationary force, use the separate conformal variation in `eq:penalized-trace`. [Compact selection and force](../../../../papers/investigations-3/07_normalized_metric_spinor/manuscript/selection.tex) · [Paper assessment](../../../../papers/investigations-3/07_normalized_metric_spinor/reviews/01_SET04_ATTAINMENT.md)
