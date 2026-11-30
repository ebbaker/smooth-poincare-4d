# The marked first jet and the global overlap norm

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The selected lead was retained. Exact serving model and effort are unavailable. The starting source was `4e46d2c58e5fdded6d50076cd8091a3a7510e998`. This note continues the [B02 physical realization](B02_PHYSICAL_REALIZATION_20261130.md) at base Sobolev order for the Riemannian puncture of the actual smooth marked manifold. [Scientific A1, §§1–2](../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md) · [Frozen packets](../research-progress/handoffs/REQUEST_M2F_01_MARKED_JET_20261130.md)

## Frame and physical jet

Use the supplied smooth positive radius, physical metric $h=r^4g$, pole $p$, chart $C$, signed top form and scale of the original Riemannian Hodge contract. On $|x|>R$ let $\Phi(x)=C^{-1}(x/|x|^2)$ with values in $X=M\setminus\{p\}$. Its inverse is inversion composed with $C$. Shrinking the punctured neighborhood at any larger cut leaves a compact core in $X$. For $E_i=d\Phi(e_i)$ the physical Gram $h(E_i,E_j)$ equals the reviewed matrix $H_{ij}$ on an open neighborhood of each such point. This neighborhood equality permits differentiating the entries. The chart and the jet computation use only the original marked radius germ. The far coefficient bounds additionally use the orthonormal normal germ, and the physical projection formula uses its sign. [Atlas](../../../SmoothPoincare/MasterTwo/WeightedMarkedAtlas.lean)

For a genuine smooth one-form $a$, write $v_j=a(E_j)$ and $w_{ij}=r\partial_i v_j$. The pushed fields commute. The Koszul formula, followed by raising the last index with $H^{-1}$, computes $\Gamma^l_{ij}$. Metric compatibility gives
\[
 b_{ij}=r\langle\nabla^h_{E_i}a^{\sharp_h},E_j\rangle_h
       =w_{ij}-r\Gamma^l_{ij}v_l .
\]
Symmetry in $i,j$ gives $r\,da(E_i,E_j)=w_{ij}-w_{ji}$. From Voss–Weyl, with $\rho=\sqrt{\det H}$, the scalar row is
\[
 r d_h^*a=-H^{ij}w_{ij}-\frac r\rho\partial_i(\rho H^{ij})v_j .
\]
The constant relating the pinned chart-model Haar basis to the standard Euclidean basis cancels in the divergence. In the original positive normal frame inversion reverses the sign of the top form. The chiral output in the six increasing slots is $\sqrt2 P(H)(w_{ij}-w_{ji})_{i<j}$ for $P(H)=(1+\rho J\Lambda^2H^{-1})/2$. This uses the physical negative fibre. The six slots provide a redundant Cartesian description of that fibre. The previously reviewed projected three-frame gives independent fibre coordinates. [Jet](../../../SmoothPoincare/MasterTwo/WeightedParametricJet.lean) · [Divergence](../../../SmoothPoincare/MasterTwo/WeightedParametricDivergence.lean) · [Signed rows](../../../SmoothPoincare/MasterTwo/WeightedMarkedDifferential.lean)

## Core and end

In any tangent basis the value norm contracts two lowered entries with one inverse Gram. The Hilbert–Schmidt norm contracts the lowered derivative entries with two inverse Grams. One proof writes the frame change as $S$ in an orthonormal basis and uses $(S^tS)^{-1}=S^{-1}(S^{-1})^t$. It applies to a nonsymmetric first derivative. In cylinder coordinates $z=\log r$, $\theta=x/r$, the derivative $r\partial_i$ acts in the direction $(\theta_i,e_i-\theta_i\theta)$. The angular derivative is tangential, so applying it to the smooth radial extension $v(e^z\theta)$ gives the derivative of the restricted cylinder section. [Frame contraction](../../../SmoothPoincare/MasterTwo/WeightedFrameEnergy.lean) · [Marked source](../../../SmoothPoincare/MasterTwo/WeightedMarkedSourceNorm.lean)

Work on the entire original compactly supported smooth test spaces. On the far end the two squared test energies against $dS\,dz$ are
\[
 e^{-2\delta z}\big(\textstyle\sum_j v_j^2+\sum_{ij}w_{ij}^2\big),
 \qquad e^{-2\delta z}\big((rf)^2+\textstyle\sum_{i<j}(r(\Phi^*\beta)_{ij})^2\big)
\]
for a scalar and a physically negative two-form $(f,\beta)$. Relative to $dV_h$ each expression inside parentheses needs the factor $r^{-4}r^{-2\delta}/\rho$. The extra $r$ on both target slots realizes the target weight $\delta-1$. Both directions of comparison hold for the squared source energies with constant 132 and the squared target energies with constant 4. [Marked target](../../../SmoothPoincare/MasterTwo/WeightedMarkedTargetNorm.lean) · [Exact change of measure](../../../SmoothPoincare/MasterTwo/WeightedMarkedCylinderIntegral.lean)

To patch, bound the given radius on the compact complement of the chosen exterior. Take a smooth transition of that radius past the bound, with $0\leq\chi\leq1$ and $\chi=1$ on a farther exterior. For each pairing use $(1-\chi)P_{\rm phys}+\chi P_{\rm end}$ on the same global test. Thus a one-form crossing the overlap contributes its whole first jet at every point. Local comparison gives a positive definite global integrated pairing, two bounds on the norm, and mutually inverse bounded extensions of the identity on the tests. For every $\delta$, conjugation by the two extensions gives the unique bounded operator with the original differential on global tests. The source and target cutoffs may be chosen separately. On any cut past their two thresholds the global squared norm is the compact-core contribution plus the displayed product integral. On the end the target coordinates of this operator are those of $rD$. [Overlap](../../../SmoothPoincare/MasterTwo/WeightedMarkedOverlap.lean) · [Completed operator](../../../SmoothPoincare/MasterTwo/WeightedMarkedRealization.lean)

## Analytic hypotheses

The conditional inverse theorem uses the actual bounded map at each weight. The exceptional set is expressed in the Euclidean weight $t$; under the norm convention of the primary reference its logarithmic weight is $-t$. With mode $e^{i\lambda z}$ one has $q=i\lambda$ and $t=\operatorname{Re}q=-\operatorname{Im}\lambda$. To use the flat-strip theorem it suffices to associate to every claimed exceptional weight a nonzero $C^2$ homogeneous null field of that degree. The identification of the smooth separated pencil, including weak-domain regularity when necessary, remains a supplier. [Conditional Lean theorem](../../../SmoothPoincare/MasterTwo/WeightedMarkedFredholm.lean)

Lockhart–McOwen Theorem 6.2 uses a globally elliptic map and an elliptic comparison that is translation invariant on the end, subject to the asymptotic coefficient conditions of §6. Lemma 7.1 propagates primal and complementary adjoint nullspaces on closed intervals disjoint from the exceptional set. Applying these passages to the smooth bundle realization, and identifying its dual nullspace with the physical weak adjoint, remain explicit obligations. The conditional proof tests the whole closed segment between $-3/2$ and the chosen interior weight. Vanishing of the actual kernel and of the target range annihilator at the midpoint enter separately. Neither midpoint assertion follows from the end calculation. These passages were checked in the journal text on 30 November 2026. [Lockhart–McOwen, pp. 432–435](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf#page=25) · [Canonical import ledger](../../../../papers/investigations-2/05_certificates/notes/IMPORT_LEDGER.md)
