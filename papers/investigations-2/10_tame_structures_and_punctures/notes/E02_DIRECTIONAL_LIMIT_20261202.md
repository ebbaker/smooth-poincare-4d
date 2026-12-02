# TAM-E02 · Equality of limiting line actions almost everywhere

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Non-author helper launched as `gpt-6.2-sol` at ultra effort. Serving metadata were unavailable. Input checkout `273b32711d0171b65d4b7fadfbbd292b512460f5`, the [frozen E02/E19 request](../research-progress/handoffs/REQUEST_E02_E19_DIRECTIONAL_LIMIT_20261202.md), [QAF Theorem 8.11 and Corollary 8.12](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex), and the [R01 mass normalization](../manuscript/removal_of_a_puncture.tex).

**Working project theorem.** Let \(\varphi\) be a smooth real closed two-form on the punctured standard complex two-ball, strictly taming \(J_0\) throughout. Then the actions \(\mathcal A_L(r)\) as \(r\downarrow0\) have the same limit for almost every \(L\in\mathbb{CP}^1\) with respect to the Hopf base area. The all-lines version is false even for a smooth exact Kähler form on that punctured ball.

## Reduction and conventions

Write \(P=\mathbb{CP}^1\) with its Hopf area form \(\omega_P\) satisfying \(\int_P\omega_P=2\pi\). We use the standard complex orientation, \(J\) on \(P\), and the Hermitian metric \(g_P\) of area \(\omega_P\). The Laplacian convention is \(\Delta=\operatorname{div}\nabla\). A smooth primitive \(\theta\) exists since the punctured ball retracts to \(S^3\); vanishing \(H^1\) makes each action independent of the primitive. Average \(\theta\) along the diagonal circle rotation. The rotation preserves \(J_0\) and each oriented circle \(L\cap S_r\). Thus \(d\theta\) after averaging still tames \(J_0\), and the average preserves all actions, including their pointwise limits.

Put \(s=\log r\) and use the invariant decomposition \(\theta=u\eta+\gamma\,ds+\pi^*\tau_s\), where \(R\) generates the circle and \(\eta(R)=1\), \(d\eta=\pi^*\omega_P\). The functions \(u,\gamma\) and the family of one-forms \(\tau_s\) live on \(P\). Suppress pullbacks and write \(d_P\) for the base derivative. Define
\[
 k\omega_P=u\omega_P+d_P\tau_s,\qquad
 e=\partial_s\tau_s-d_P\gamma-d_Pu\circ J.
\]
The action is \(2\pi u(s,L)\). To verify the mixed coefficient, write \(v=a\partial_s+bR+w\) with \(w\) horizontal. Here \(J_0\partial_s=R\) and \(J_0R=-\partial_s\). Differentiation gives
\[
 d\theta(v,J_0v)
 = u_s(a^2+b^2)+k|\pi_*w|_{g_P}^2
   +a\,e(J\pi_*w)+b\,e(\pi_*w).
\]
Minimizing over \(a,b\) gives \(u_s>0\), \(k>0\), and \(|e|^2<4u_s k\). Differentiating the definition of \(k\) and using \(d_P(d_Pu\circ J)=-(\Delta u)\omega_P\) gives
\[
 (k-u)_s=-\Delta u+\operatorname{curl}e,\qquad
 (\operatorname{curl}e)\omega_P=d_Pe.
\]
These agree with QAF's expressions in logarithmic time. QAF Theorem 8.11 supplies \(u>0\) everywhere. Stokes on \(P\) gives \(m(s):=\int_Pk\,\omega_P=\int_Pu\,\omega_P\).

## Logarithmic averages and the limiting distribution

Fix \(s_0<\log r_0\). For \(s\le s_0\),
\[
 0<u(s,\cdot)\le u(s_0,\cdot),\qquad
 u_-(L):=\lim_{s\to-\infty}u(s,L)\in[0,u(s_0,L)].
\]
Dominated convergence gives \(u(s,\cdot)\to u_-\) in \(L^1(P)\) and \(m(s)\to m_-:=\int_Pu_-\,\omega_P\). Write \(m_0=m(s_0)\) and \(T=s_0-S>0\). For any fixed real smooth \(\psi\) on \(P\), set \(I_\psi(s)=\int_P(k-u)\psi\,\omega_P\). Positivity of \(k,u\) gives \(|I_\psi(s)|\le2m_0\|\psi\|_\infty\), regardless of angular concentration in \(k\). Self-adjointness of \(\Delta\) gives
\[
 I_\psi'(s)=-\int_Pu\,\Delta\psi\,\omega_P+\int_P\psi\,d_Pe.
\]
The last term has absolute value at most \(\|d_P\psi\|_\infty\int_P|e|\,\omega_P\), by Stokes and the norm inequality for wedge products in real dimension two. Cauchy–Schwarz on \(P\), followed by Cauchy–Schwarz in time, yields
\[
 \begin{aligned}
 \int_S^{s_0}\!\!\int_P |e|\,\omega_P\,ds
 &\le 2\int_S^{s_0}\sqrt{m'(s)m(s)}\,ds\\
 &\le 2\sqrt{(m_0-m(S))\,m_0\,T}
 \le 2\sqrt{(m_0-m_-)\,m_0\,T}.
 \end{aligned}
\]
Integrating the signed evolution therefore gives the explicit bound
\[
 \left|\frac1T\int_S^{s_0}\!\!\int_P u\,\Delta\psi\,\omega_P\,ds\right|
 \le \frac{4m_0\|\psi\|_\infty}{T}
      +2\|d_P\psi\|_\infty\sqrt{\frac{m_0(m_0-m_-)}{T}}.
\]
Since \(u(s,\cdot)\to u_-\) in \(L^1\), its logarithmic time average converges to \(u_-\) in \(L^1\). This follows by splitting off a fixed finite interval near \(s_0\), whose relative length tends to zero. Thus \(\int_Pu_-\Delta\psi\,\omega_P=0\) for each test. The Laplacian on the connected compact sphere has constants as its kernel and maps smooth functions onto the smooth mean-zero functions. Testing with a smooth solution of \(\Delta\psi=f-\operatorname{avg}(f)\) for each smooth \(f\) gives \(u_-=m_-/(2\pi)\) almost everywhere. Consequently the common limiting action is \(m_-\) with the stated normalization. In particular the R01 mass identity gives
\[
 \lim_{r\downarrow0}\frac{1}{r^2}\int_{0<|z|<r}\varphi\wedge\omega_0
  =\pi\,m_- .
\]
The pointwise \(u_-\) is an infimum of continuous functions, so it is upper semicontinuous. Full support of \(\omega_P\) then gives \(u_-\ge m_-/(2\pi)\) on every line. The proof leaves room for larger exceptional values.

## Explicit exceptional line

Fix \(d^cf=-df\circ J_0\), so \(dd^c=2i\partial\bar\partial\). Take
\[
 \varphi=\omega_0+dd^c\log(|z_1|^2+|z_2|^4),\qquad
 \omega_0=dx_1\wedge dy_1+dx_2\wedge dy_2 .
\]
For \(F(z)=(z_1,z_2^2)\), the complex Hessian of \(\log |F|^2\) on a complex tangent vector is
\[
 \frac{|F|^2|dF(v)|^2-|\langle dF(v),F\rangle|^2}{|F|^4}\ge0
\]
by Cauchy–Schwarz. Thus the specified form is smooth, exact and strictly \(J_0\)-tame wherever \(z\ne0\), with primitive \(\tfrac12\sum_j(x_jdy_j-y_jdx_j)+d^c\log|F|^2\).

Parametrize the positive circle in \(L\) by \(z=re^{it}a\) for a unit \(a=(a_1,a_2)\in L\). Since \(J_0R=-r\partial_r\), evaluation of \(d^c\) on the circle generator is \(r\partial_r\). Set \(A=|a_1|^2\), \(B=|a_2|^4\). Then
\[
 \mathcal A_L(r)
   =\pi r^2+2\pi\,r\partial_r\log(Ar^2+Br^4)
   =\pi r^2+2\pi\frac{2A+4Br^2}{A+Br^2}.
\]
The limit is \(4\pi\) if \(a_1\ne0\) and \(8\pi\) on \(L=\{z_1=0\}\). The latter line is one point in \(P\), consistent with the almost-everywhere conclusion.

The proof uses only the local tame and closed hypotheses, the QAF puncture identities, and the Laplacian on \(P\). It applies in an integrable chart of either prescribed control, the spin of the Poincaré sphere or a homology sphere with Higman's group. It supplies no global existence input. The immediate dependency is E19's independent replay.
