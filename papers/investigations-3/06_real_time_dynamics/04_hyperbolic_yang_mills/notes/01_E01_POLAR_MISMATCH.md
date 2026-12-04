# SP4-RTY-E01a · Signed polar mismatch for the round datum

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded helper was configured as gpt-6.2-sol/ultra. Independently measured serving variant and realized effort are unavailable. Input HEAD 515d7317ac2f, B01 revision 1 (SHA-256 1a0c0ab08578a764abfb41017b6697ae5d1f7747eb5b84c82c6e8df0b728b4bb) and E01 request revision 1. The Series 1 source was checked at SHA-256 5e2d46c84518b77be5cd19a6bc02a4a9de78bf30073030a7650eaa0255f472fa. This is an exact calculation on the fixed closed control using the Gauss projection, the electric two-jet and Bianchi. [Frozen datum](../brainstorm/notes/01_B01_ROUND_ELECTRIC_DATUM.md) · [Issued request](../research-progress/handoffs/01_ISSUE_E01_ROUND_JET.md)

On the oriented round Riemannian \(S^4\) of sectional curvature \(K>0\), set \(A_0=A_0^+\) on its positive chiral \(SO(3)\) bundle, with \(F_{0,i}=-K\Sigma_i\) and \([T_i,T_j]=\epsilon_{ijk}T_k\). The spatial metric of the temporal-gauge Lorentzian product is \(g_0\). Write \(*_0\) for its oriented spatial star and \(d_0=d_{A_0}\). At the marked point \(p\), the signed polar mismatch has derivative
\[
 Db_{A_0}[e]\!(p)
 =\frac{1}{6K}\big(2\theta^2 T_1-\theta^3 T_2-\theta^4 T_3\big).
\]
Its first nonzero coefficient in the frozen internal and coframe order is \(+\frac{1}{3K}\) at \((1,2)\).

## Gauss projection on the closed sphere

The frozen two-form \(B=-\chi(x)(x^1)^3(\theta^{12}-\theta^{34})T_1/6\) is smooth and anti-self-dual in \(g_0\), including its extension by zero. For a metric bundle connection in four dimensions, \(d_0^*=-*_0 d_0 *_0\). The star squares to \(-I\) on three-forms, so
\[
 (d_0^*)^2B=-*_0 d_0^2(*_0 B)
            =-*_0[F_0,*_0 B]=0.
\]
The bracket here is the Lie bracket combined with exterior product. Every factor \(F_{0,i}\wedge (*_0 B)_j\) vanishes by orthogonality of the two dualities. For the prescribed \(u=\chi(x)x^1T_2\), the seed \(a=d_0^*B+d_0u\) therefore satisfies \(d_0^*a=\Delta_0u\) with \(\Delta_0=d_0^*d_0\). On the closed sphere, \(\ker\Delta_0=\ker d_0\) by integration by parts, and the frozen inverse satisfies \(G\Delta_0u=u-\Pi_{\ker d_0}u\). Thus
\[
 e=(I-d_0Gd_0^*)a=d_0^*B,\qquad d_0^*e=0
\]
globally. This identifies the projected electric datum with a smooth field supported in the chosen chart.

## Two-jet in the marked frames

Near \(p\), the bump is identically one. In the normal chart, \(g_{0,ab}=\delta_{ab}+O(|x|^2)\), \(\theta^a=dx^a+O(|x|^2)\), and the Christoffel symbols and radial adjoint connection coefficients are \(O(|x|)\). The coframe estimate follows from radial parallel transport and the vanishing Christoffel symbols at the origin. In \((d_0^*B)_j=-g_0^{ab}\nabla_a B_{bj}\), with \(\nabla\) the product covariant derivative, the only contribution to the ordinary divergence of the cubic leading term comes from \(B_{12}=-(x^1)^3T_1/6\). The coefficient of \(B_{34}\) depends only on \(x^1\). The frame corrections to \(B\) vanish to order five, while its metric and connection corrections in the divergence vanish to order four. With remainders in these smooth coordinate and adjoint frames, this gives
\[
 e=\tfrac12(x^1)^2 dx^2 T_1+O(|x|^4),\qquad
 W=d_0e=x^1 dx^{12}T_1+O(|x|^3).
\]
In particular \(e(p)=\nabla e(p)=W(p)=0\), and \(\nabla W(p)=\theta^1\otimes\theta^{12} T_1\).

## Bianchi derivative in the signed polar frame

Use any smooth path with \(A(0)=A_0\), \(\dot A(0)=e\), for instance \(A_0+t e\) in the definite neighborhood. Write \(q=\dot Q(0)\), let \(D_0\) be the induced covariant derivative on adjoint endomorphisms, and set \(W_i^+=\sum_j U_{ij}\Sigma_j\) in \(g_0\). At the base \(Q=I\), \(\mu_0=2K^2dV_{g_0}\), and \(\dot F=W\). Using \(\Sigma_i\wedge\Sigma_j=2\delta_{ij}dV_{g_0}\), differentiation of \(F_i\wedge F_j=Q_{ij}\mu\) and of \(\operatorname{tr}Q=3\) gives
\[
 q_{ij}+\frac{\dot\mu}{\mu_0}\delta_{ij}
 =-\frac{1}{K}(U_{ij}+U_{ji}),\qquad
 \frac{\dot\mu}{\mu_0}=-\frac{2}{3K}\operatorname{tr}U,\qquad
 q=-\frac{2}{K}(\operatorname{sym}U)_0 .
\]
The subscript \(0\) on \((\operatorname{sym}U)_0\) means trace-free part. The calculation agrees with the Series 1 reconstruction velocity identity labelled \(\mathrm{rec:velocity\text{-}Q}\). [Series 1 reconstruction](../../../../investigations-1/01_chiral_metric_evolution/manuscript/chiral_curvature_and_metric_evolution.tex)

Set \(\Sigma_A=-K^{-1}Q^{-1/2}F_A\) as prescribed. The torsion-free identity for the transported positive chiral Levi–Civita connection is \(d_{\Gamma^+_{\widehat g(A)}}\Sigma_A=0\). In the signed normalization of Series 1, its compatibility identity and the curvature Bianchi identity give
\[
 [b(A),\Sigma_A]=d_A\Sigma_A=-K^{-1}(D_A Q^{-1/2})\wedge F_A ,
 \qquad (H\wedge\Sigma)_i=\sum_j H_{ij}\wedge\Sigma_j.
\]
Fine's Proposition 2.3 characterizes the induced Levi–Civita connection on \(\Lambda^+\) of an oriented Riemannian four-manifold by the torsion-free metric condition. The identity above uses that condition and the signed polar frame of the frozen datum. [Fine, arXiv:1111.5005v2, Proposition 2.3 and Lemma 2.4](https://arxiv.org/pdf/1111.5005v2#page=12) · [Series 1 compatibility identity](../../../../investigations-1/01_chiral_metric_evolution/manuscript/chiral_curvature_and_metric_evolution.tex)

At the round base \(b(A_0)=0\) and \(D_0I=0\). The variation of \(D_A\) applied to \(I\) is a commutator with \(I\) and vanishes. Since the derivative of \(Q^{-1/2}\) at \(I\) in direction \(q\) is \(-q/2\), differentiation gives
\[
 [\dot b,\Sigma]=-\tfrac12(D_0q)\wedge\Sigma .
\]
The \(Q^{-1/2}\) variation accounts for the varying polar identification. The differentiated \(F_A\) term is multiplied by \(D_0I\), and the differentiated \(\Sigma_A\) in the bracket is multiplied by \(b(A_0)\).

For one-forms let \(J_i\alpha=*_0(\alpha\wedge\Sigma_i)\) and \(\mathscr C v=*_0[v,\Sigma]\), so \((\mathscr Cv)_i=\sum_{j,k}\epsilon_{ijk}J_k v_j\). The ordered \(\Sigma_i\) give \(J_1\theta^1=\theta^2\), \(J_2\theta^1=\theta^3\), \(J_3\theta^1=\theta^4\), and \(J_iJ_j=-\delta_{ij}I+\epsilon_{ijk}J_k\). This yields \(\mathscr C^2=2I-\mathscr C\) and \(\mathscr C^{-1}=(I+\mathscr C)/2\). If \(H\) is a symmetric trace-free endomorphism-valued one-form and \(z_i=\sum_j J_j H_{ij}\), then \((\mathscr Cz)_i=\sum_j J_j H_{ji}-J_i\operatorname{tr}H=z_i\). Here \(H=-D_0q/2\) has those symmetries because \(D_0\) is metric. The global linearization on this round background is therefore
\[
 Db_{A_0}[e]=-\tfrac12 *_0\big((D_0q)\wedge\Sigma\big)
 =\frac1K *_0\big(D_0(\operatorname{sym}U)_0\wedge\Sigma\big).
\]

Now \(dx^{12}=(\Sigma_1+\theta^{12}-\theta^{34})/2+O(|x|^2)\) in the radial frames. Thus \(U=(x^1/2)\operatorname{diag}(1,0,0)+O(|x|^3)\). At \(p\), \(q(p)=0\) and
\[
 D_0q(p)=\frac{\theta^1}{3K}\operatorname{diag}(-2,1,1).
\]
The three \(J_i\theta^1\) above give the claimed signed coefficients. This fixes all twelve ordered components at \(p\), including the zero \((1,1)\) component.

## Scope

The ordinary Gauss law admits this one transverse initial velocity at the round compatible connection. Any smooth temporal-gauge solution with this datum has the displayed initial derivative and leaves the compatibility locus for sufficiently small positive time. A perfect-slice recognition argument still needs a mechanism that supplies a smooth positive perfect slice at the required later time on the original marked closed carrier. This packet computes only the initial derivative on the standard closed sphere.
