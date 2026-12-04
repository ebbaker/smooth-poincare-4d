# SP4-RTY-E01b · Independent metric replay of the round electric datum

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E reader was configured as `gpt-6.2-sol`/ultra. Actual serving variant and realized effort were unavailable. The input checkout was `515d7317ac2f`. The [issued request](../research-progress/handoffs/01_ISSUE_E01_ROUND_JET.md) and [frozen B01 datum](../brainstorm/notes/01_B01_ROUND_ELECTRIC_DATUM.md) were both revision 1. The [Series 1 manuscript](../../../../investigations-1/01_chiral_metric_evolution/manuscript/chiral_curvature_and_metric_evolution.tex) matched SHA-256 `5e2d46c84518b77be5cd19a6bc02a4a9de78bf30073030a7650eaa0255f472fa` and supplied the reconstruction conventions in Section 4, equations `rec:form-bases`, `rec:metric-definition` and `rec:adapted-frame`. This check derives the metric and signed polar frame from the curvature plane and calibrated volume, then differentiates Cartan's torsion-free equation. E01a's derivation was unread at delivery.

On the smooth closed oriented round \(S^4\) with \(K>0\), the first nonzero component of \(Db_{A_0^+}[e]\!(p)\) in the frozen order is \(T_1,\theta^2\), with coefficient \(+1/(3K)\). The electric datum satisfies the exact Gauss constraint on the entire sphere.

## Exact Gauss projection and the marked two-jet

Write \(d_0^*=d_{A_0^+}^{*g_0}\), with the degree understood. In dimension four \(d_0^*=-*d_0*\) in degrees one and two. With the Hodge star of \(g_0\), the identity \(*^2=-1\) on three-forms gives
\[
 d_0^*d_0^* B=-*d_0^2(*B)=-*[F_{A_0^+},*B]=0.
\]
The last bracket vanishes component by component because every \(F_{A_0^+,i}\) is self-dual and \(B\) is anti-self-dual, including across the extension by zero. A \(d_0\)-parallel adjoint section commutes pointwise with the curvature values, which span the adjoint fiber because \(F_{A_0^+,i}=-K\Sigma_i\) and \(K>0\). The center of \(\mathfrak{so}(3)\) is zero, so \(\ker d_0=0\). Using \(a=d_0^*B+d_0u\) therefore gives \(Gd_0^*a=u\) and \(e=d_0^*B\) globally.

Put \(\xi=x^1\), and let \(O_m\) denote a smooth local remainder vanishing to order at least \(m\) in the frozen chart and frames. The bump equals one near \(p\). In normal coordinates the radial coframe is \(\theta^a=dx^a+O_2\), and both the background Levi–Civita and adjoint connection coefficients vanish to order one. The latter follows from radial parallel transport and smoothness. The order-three term of \(B\) is \(-\xi^3(dx^{12}-dx^{34})T_1/6\), with remainder \(O_5\). Contracting its derivative by \(-\iota_{\partial_1}\) gives the quadratic electric term below. Metric and contraction corrections are \(O_2\) times a quadratic derivative, and connection corrections are \(O_1\) times the cubic potential. Consequently
\[
 e=\tfrac12\xi^2\,dx^2\,T_1+O_4,\qquad
 f:=d_0e=\xi\,\theta^{12}T_1+O_3.
\]
In particular \(e(p)=0\), its first derivative vanishes, and the first jet of \(f\) is the curvature variation of the actual smooth projected datum.

## Metric and signed polar frame

Take the affine path \(A(t)=A_0^++te\) for differentiating the observable. Its curvature stays definite for small \(|t|\) by compactness and openness, and \(\dot F=f\). The reconstructed Riemannian metric \(\widehat g(A(t))\) has the span of the curvatures as its self-dual plane and \(dV_{\widehat g}=\mu/(2K^2)\) at fixed \(K\). Put \(h=\dot{\widehat g}\) and \(\widetilde\Sigma_1=\theta^{12}-\theta^{34}\). The first spatial jet of \(f\) is \((\xi/2)(\Sigma_1+\widetilde\Sigma_1)T_1\). Since \(F_{0,i}=-K\Sigma_i\), the graph slope of the moving self-dual plane takes \(\Sigma_1\) to \(-\xi\widetilde\Sigma_1/(2K)\) through the first spatial jet, and takes \(\Sigma_2,\Sigma_3\) to zero. For the trace, writing \(\nu=dV_{g_0}\) gives
\[
 \mu_0=2K^2\nu,\qquad
 \dot\mu=\tfrac23\sum_iF_{0,i}\wedge f_i
     =-\tfrac{2K}{3}\xi\,\nu+O_3,\qquad
 \operatorname{tr}_{g_0} h=-\tfrac{2}{3K}\xi+O_3 .
\]

To solve for \(h\), use the oriented orthonormal coframe for \(\widehat g(A(t))\) with symmetric velocity \(\dot\vartheta^a=\tfrac12 h_{ab}\theta^b\) in the background frame. An infinitesimal diagonal stretch \(\operatorname{diag}(d,d,-d,-d)\) of the metric changes the graph by \(d\widetilde\Sigma_1\) in the first entry and zero in the other two. The graph detects the entire trace-free stretch. Indeed, after diagonalizing a trace-free symmetric stretch in an oriented basis, zero graph variation implies \(\lambda_1+\lambda_b=0\) for \(b=2,3,4\), by comparing the two complementary wedge pairs in each self-dual basis element. The zero trace then forces every \(\lambda_b=0\). Taking \(d=-\xi/(2K)\) and adding the trace contribution gives the metric velocity through its first jet:
\[
 (h_{ab})=\frac{\xi}{3K}\operatorname{diag}(-2,-2,1,1)+O_3.
\]

The induced self-dual triple \(\Sigma^{\mathrm{sym}}\) of \(\vartheta\) has variation \(-\xi\Sigma/(6K)-(\xi/(2K))(\widetilde\Sigma_1,0,0)+O_3\), obtained by differentiating the wedges of \(\vartheta\). To identify the connection frame, differentiate \(F_i\wedge F_j=Q_{ij}\mu\) at \(Q_0=I\):
\[
 \dot Q=\frac{\xi}{3K}\operatorname{diag}(-2,1,1)+O_3.
\]
The signed polar rule then gives
\[
 \dot\Sigma_A=-K^{-1}f-\tfrac12\dot Q\,\Sigma
     =-\tfrac{\xi}{6K}\Sigma
      -\tfrac{\xi}{2K}(\widetilde\Sigma_1,0,0)+O_3,
\]
where \(f\) is read as its internal triple. At \(t=0\) the two frames agree, and their infinitesimal relative rotation and its first spatial derivative both vanish at \(p\). Thus the chiral connection computed using \(\vartheta\) has the same derivative at \(p\) as the connection pulled back by the signed polar map.

## Torsion-free connection and the signed component

Use \(d\vartheta^a+\omega_{ab}\wedge\vartheta^b=0\) and \(\omega_{ab}=-\omega_{ba}\). At \(p\) the background coefficients, \(h(p)\), and the relative frame rotation terms vanish. With \(\partial_a\) the normal-coordinate derivatives, the differentiated structure equation in the symmetric coframe gives
\[
 \dot\omega_{ab}(p)=\tfrac12(\partial_b h_{ac}-\partial_a h_{bc})(p)\,\theta^c(p).
\]
Skew symmetry and substitution into the differentiated Cartan equation fix this formula. The only nonzero entries with \(a<b\) are
\[
 \dot\omega_{12}=\frac{1}{3K}\theta^2,\qquad
 \dot\omega_{13}=-\frac{1}{6K}\theta^3,\qquad
 \dot\omega_{14}=-\frac{1}{6K}\theta^4
 \quad\text{at }p .
\]
In the frozen order, the positive chiral projection is
\[
 \Gamma^+
 =-(\omega_{12}+\omega_{34})T_1
  -(\omega_{13}-\omega_{24})T_2
  -(\omega_{14}+\omega_{23})T_3 .
\]
For example, an \(\omega_{12}\) term acts on the second positive form by \(-\omega_{12}\Sigma_3\), which agrees with \([-\omega_{12}T_1,T_2]\). This projection uses the normalization giving \(F_{0,i}=-K\Sigma_i\) in the Series 1 curvature convention. [Series 1 manuscript, equations `eq:round-cartan-conventions`, `eq:round-spin-projection` and `rec:form-bases`](../../../../investigations-1/01_chiral_metric_evolution/manuscript/chiral_curvature_and_metric_evolution.tex)

The \(A\)-variation at \(p\) contributes \(e(p)=0\), and the difference is
\[
 Db_{A_0^+}[e]\!(p)
 =e(p)-\dot\Gamma^+(p)
 =\frac{\theta^2(p)T_1}{3K}
  -\frac{\theta^3(p)T_2+\theta^4(p)T_3}{6K}.
\]
The \(T_1,\theta^1\) entry vanishes. This is an exact infinitesimal incompatibility for the one smooth Gauss-admissible datum. Any smooth temporal-gauge trajectory with these initial data has this derivative of \(b\) because \(\partial_t A(0)=e\). The first open hypothesis for a recognition route is that the proposed dynamics reaches a smooth positive perfect slice or limit with the prescribed identification on the original marked carrier. The conditional geometric correspondence at a supplied perfect slice is the one in [Fine, arXiv:1111.5005v2, Theorem 2.1 and Lemma 2.2](https://arxiv.org/html/1111.5005v2#S2). The flat, equivariant concentration results are background comparisons. [Branch source record](../references/README.md)

## Post-delivery comparison with the Bianchi derivation

4 December 2026, America/New_York. The delivered E01b metric replay was complete before this comparison. The inspected E01a note was at SHA-256 `ec0dbf53b9fcf07b521df42c6f949221cd8faec1a4926c98acedaa4eb29340a8`. The integrated E01a note at SHA-256 `c2a0b8b95803df7aba61881fee6b790b94deefc71a69086ff69eafc32d3827b1` changes only the TeX spacing at point evaluation. Both derivations give the same exact Gauss projection, curvature first jet, \(D_0 q(p)=\theta^1(p)\operatorname{diag}(-2,1,1)/(3K)\) with \(q=\dot Q(0)\), and all twelve signed components of the mismatch at \(p\). [E01a derivation](../notes/01_E01_POLAR_MISMATCH.md)

The global inversion also replays in the frozen conventions. With \(J_i=*_0(\,\cdot\,\wedge\Sigma_i)\), direct action on the oriented coframe gives \(J_iJ_j=-\delta_{ij}I+\epsilon_{ijk}J_k\). Contracting the two epsilon tensors in \((\mathscr C^2v)_i=\epsilon_{ijk}\epsilon_{j\ell m}J_kJ_m v_\ell\) gives \(\mathscr C^2=2I-\mathscr C\) and hence \(\mathscr C^{-1}=(I+\mathscr C)/2\). For \(z_i=\sum_j J_j H_{ij}\), the same contraction gives
\[
 (\mathscr C z)_i
 =-\sum_{j,k}\epsilon_{ijk}H_{jk}+\sum_jJ_j H_{ji}
    -J_i\operatorname{tr}H .
\]
The right side equals \(z_i\) for symmetric trace-free \(H\). The induced metric connection preserves these symmetries, so \(H=-D_0q/2\) lies in this class at every point. When differentiating the Bianchi identity for the signed frame, \(b(A_0^+)=0\) and \(D_0I=0\) eliminate the frame and curvature product terms, and the variation of the induced derivative on \(I\) is zero. The remaining term has sign \(-K^{-1}(-1/2)(-K)=-1/2\). Thus the pointwise inversion recovers the global round identity \(Db_{A_0^+}[e]=-\tfrac12 *_0((D_0q)\wedge\Sigma)\). At the marked point it yields \(+1/(3K)\) in the \(T_1,\theta^2\) entry, in agreement with Cartan's equation above. The result concerns the initial derivative on this closed round background.
