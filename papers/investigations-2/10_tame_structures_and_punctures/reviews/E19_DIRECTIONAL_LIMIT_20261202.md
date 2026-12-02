# TAM-E19 · Independent replay of directional line-action limits

2 December 2026. Prepared for Edward B. Baker III. Independent non-author reader with OpenAI Codex, launched as gpt-6.2-sol at ultra effort, with no separate runtime telemetry. Checkout `273b32711d0171b65d4b7fadfbbd292b512460f5`. Inputs were the [frozen request](../research-progress/handoffs/REQUEST_E02_E19_DIRECTIONAL_LIMIT_20261202.md), SHA-256 prefix `74642d53517cb873`, and the [E02 return](../notes/E02_DIRECTIONAL_LIMIT_20261202.md), prefix `3986430b39f24398`. The inherited identities are in [QAF Theorem 8.11 and Corollary 8.12](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex) and [R01 Proposition 3.1](../manuscript/removal_of_a_puncture.tex), previously replayed in [E01](E01_SECTION_EIGHT_20261202.md) and [E09](E09_REMOVAL_20261202.md).

**Verdict.** The limiting action is constant almost everywhere for every smooth real closed form strictly taming the standard integrable structure on a punctured complex two-ball. The exceptional values can only be larger than the common action. The fixed Kähler example has one exceptional line, with action limit $8\pi$ there and $4\pi$ elsewhere. The common action determines the radius-normalized trace mass, which is $4\pi^2$ for the example.

| E02 result | Disposition |
| --- | --- |
| Circle reduction and log-radius evolution, lines 9–27 | **Confirmed.** The circle average preserves the actions on every line and strict taming. The mixed term sign, Schur complement factor four, and Laplacian sign check. |
| Existence and almost-everywhere equality of limits, lines 31–55 | **Confirmed.** The R01/QAF strict action positivity is the input to domination. The averaged signed equation yields a distributional harmonic limit on the compact connected base. |
| Exceptional values and mass coefficient, lines 55–60 | **Confirmed.** The pointwise limit is upper semicontinuous. A lower exceptional value would force an open set of lower values, contrary to full support. The R01 radial mass coefficient is $\pi$ times the common action in this normalization. |
| All-lines counterexample, lines 64–81 | **Confirmed.** The potential is plurisubharmonic off zero, the standard summand gives strictness, and the loop primitive gives the two stated limits. An independent Euclidean flux calculation checks the mass coefficient. |

## Distributional replay

On the ball take the standard complex orientation and $\omega_0=\sum_j dx_j\wedge dy_j$. The Hopf generator $R=J_0(r\partial_r)$ has period $2\pi$, and its angular connection satisfies $\eta(R)=1$ and $d\eta=\pi^*\omega_P$, with $\int_P\omega_P=2\pi$ on $P=\mathbb{CP}^1$. The punctured ball retracts to $S^3$, so choose a smooth primitive of the given closed real form and average it over the diagonal circle action. The action on each oriented circle remains unchanged because the action rotates that circle. Positivity on each complex plane is a strict linear inequality and is preserved under the average.

Writing $s=\log r$, decompose the averaged primitive as $\theta=u\eta+\gamma\,ds+\tau_s$, suppressing base pullbacks. In the order dictated by $ds$, $\eta$ and horizontal degree,

$$
d\theta=u_s\,ds\wedge\eta+k\omega_P+d_Pu\wedge\eta+
  ds\wedge(\partial_s\tau_s-d_P\gamma),\qquad
k\omega_P=u\omega_P+d_P\tau_s .
$$

Since $J_0\partial_s=R$, the $d_Pu\wedge\eta$ term evaluated on $v=a\partial_s+bR+w$ and $J_0v$ contributes $a\,d_Pu(w)-b\,d_Pu(Jw)$. The total mixed contribution is $a\,e(Jw)+b\,e(w)$ for $e=\partial_s\tau_s-d_P\gamma-d_Pu\circ J$. Minimizing the resulting quadratic form over $a,b$ gives $u_s>0$, $k>0$ and $|e|^2<4u_sk$, with the norm on the base of area form $\omega_P$. With $\Delta=\operatorname{div}\nabla$, the sign $d_P(d_Pu\circ J)=-(\Delta u)\omega_P$ follows in conformal coordinates. Differentiating $k\omega_P$ gives $(k-u)_s=-\Delta u+\operatorname{curl}e$, where $(\operatorname{curl}e)\omega_P=d_Pe$.

Use the replayed strict action positivity to get $u=\mathcal A_L/(2\pi)>0$. On $(-\infty,s_0]$, the functions satisfy $0<u(s,\cdot)\le u(s_0,\cdot)$. Thus the pointwise monotone limit $u_-$ exists, is finite everywhere and is reached in $L^1(P,\omega_P)$. By base Stokes, $m(s)=\int_P u\omega_P=\int_P k\omega_P$ increases and converges at negative infinity to $m_-=\int_Pu_-\omega_P$. Also $m'(s)=\int_Pu_s\omega_P$.

For smooth real $\psi$ define $I_\psi(s)=\int_P(k-u)\psi\,\omega_P$. The equal means and positivity bound it in absolute value by $2m_0\|\psi\|_\infty$, where $m_0=m(s_0)$. The derivative is $-\int_P u\Delta\psi\,\omega_P+\int_P\psi\,d_Pe$. Stokes bounds the latter term by $\|d_P\psi\|_\infty\int_P|e|\omega_P$. For $T=s_0-S$, base and time Cauchy–Schwarz give

$$
\int_S^{s_0}\!\int_P |e|\,\omega_P\,ds
\le 2\int_S^{s_0}\sqrt{m'(s)m(s)}\,ds
\le 2\sqrt{m_0(m_0-m_-)\,T}.
$$

The integrated derivative contributes at most $4m_0\|\psi\|_\infty/T$ to the averaged equation. The curl term contributes at most $2\|d_P\psi\|_\infty\sqrt{m_0(m_0-m_-)/T}$. Both tend to zero. The logarithmic averages of $u$ converge in $L^1$ to $u_-$ by Cesàro averaging of its $L^1$ convergence. Hence $\int_Pu_-\Delta\psi\,\omega_P=0$. On the connected compact base, solve the smooth Poisson equation with arbitrary smooth mean-zero right-hand side. It follows by testing that $u_-=m_-/(2\pi)$ almost everywhere, making $m_-$ the common action limit.

The infimum in $s$ of the continuous $u(s,\cdot)$ is upper semicontinuous. A point strictly below the almost-everywhere value would have a neighborhood strictly below that value. Thus every pointwise limit is at least the common one. The set of larger values is a countable union of closed null sets of the form $\{u_-\ge m_-/(2\pi)+1/j\}$. The distributional equality permits these pointwise exceptions. For the trace mass, R01 gives

$$
\frac{1}{r^2}\int_{B_r^*}\varphi\wedge\omega_0
=\frac12\int_P\mathcal A_L(r)\,\omega_P=\pi m(\log r)
\ \longrightarrow\ \pi m_-.
$$

## Fixed exceptional-line test

Use $d^cf=-df\circ J_0$ and $dd^c=2i\partial\bar\partial$. Put $f=\log(|z_1|^2+|z_2|^4)$. For $H(z)=(z_1,z_2^2)$, the Hermitian Hessian of $\log|H|^2$ in a complex direction has numerator $|H|^2|dH(v)|^2-|\langle dH(v),H\rangle|^2$ over $|H|^4$. This is nonnegative by Cauchy–Schwarz, and $H$ has only the one zero at the puncture. Thus $\varphi=\omega_0+dd^cf$ is smooth, exact and Kähler on the punctured ball.

On $z=re^{it}a$, with $a$ a unit vector spanning $L$, write $A=|a_1|^2$ and $B=|a_2|^4$. The primitive $\lambda_0+d^cf$, with $\lambda_0=\iota_{r\partial_r}\omega_0/2$, evaluates on the positive generator as $r^2/2+r\partial_r f$. The latter derivative is $(2A+4Br^2)/(A+Br^2)$. Integrating over the period gives

$$
\mathcal A_L(r)=\pi r^2+2\pi\frac{2A+4Br^2}{A+Br^2}.
$$

This tends to $4\pi$ for $A>0$ and to $8\pi$ at $L=\{z_1=0\}$. For a separate mass check, $dd^cf\wedge\omega_0=(\Delta_{\mathbb R^4}f)dV$ in these conventions. On a shell the Euclidean divergence theorem gives outer minus inner flux. The inner flux is $O(r^2)$ at inner radius $r$ because $2\le r\partial_r f\le4$ on every sphere. The outer flux divided by the square of its radius is the integral of $r\partial_r f$ over the unit $S^3$, of volume $2\pi^2$. Dominated convergence gives $4\pi^2$. The flat contribution is $\int_{B_r}\omega_0^2=\pi^2r^4$ and vanishes in this normalization. This reproduces the value from the line-action formula.

## Scope and negative controls

No premise failed in the almost-everywhere proof. The implication from distributional constancy to equality on every line fails, as the prescribed example shows. The proof and example are local to an integrable chart, so they hold on both the spin of the Poincaré sphere and the integral homology sphere with Higman's group. On either control, the global standard-ended twice-punctured solution that tames the structure of such a chart over a full punctured neighborhood is excluded by R01 removal and marked recognition. This local replay settles the remaining E02 clause and supplies no existence step on an unknown smooth type.

**Signed:** OpenAI Codex, independent reader for TAM-E19, 2 December 2026.
