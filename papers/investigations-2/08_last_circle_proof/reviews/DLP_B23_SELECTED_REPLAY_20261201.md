# E49 · Replay of the degree-two selected gauge on \(H_+\)

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving model variant and effort unavailable. Working base `4e6f07a49976`, [R25 request][r25], [numbered plan][plan], and [frozen R01 tensors and dyadic selection][inputs]. The Galerkin equations, raw moments and signed evaluation were reconstructed independently. The raw coefficients agree with the frozen E48 coefficients.

The minimizer of the stated functional on the affine Euclidean unit ball has strictly negative physical rate at the positive real \(Z\) point with \(W=-d/(4\lambda)\). With \(P=\kappa\epsilon^2\), \(c=\kappa\sqrt\epsilon\), and \(\rho=\sqrt{2+h_+}\), the rate is less than \(-Pc\lambda d^2/(108\rho)\) at the original displacement. The result concerns this selector through degree two. The separately certified degree-one positive trial uses the same physical data. [Physical positive trial and replay][affine]

## Galerkin equations

Use \(X=(x,t,u,v)\) in the scaled physical chart, with \(Z=x+it\) and \(W=u+iv\). The marking is \(X=\rho\xi+de_u\), \(|\xi|\le1\). Write \(P a\) for the marked pullback of the actual primitive and \(Pq\) for the real correction. The physical factor multiplies the functional by \(P^2\). Every real harmonic polynomial through degree two with zero spherical mean is uniquely
\[
q(\xi)=\ell\cdot\xi+\tfrac12\xi^T S\xi,
\qquad S=S^T,\quad\operatorname{tr}S=0.
\]
The Hessian trace is zero by harmonicity. Consequently the spherical mean of the quadratic part is zero and the constant coefficient vanishes. Take the constant triple on one-forms to be metric transport of the Euclidean self-dual triple of tangent matrices \(J_j\). An orthogonal basis change among the three members gives the same interior sum. Write \(\Pi=1-\xi\xi^T\) on the unit sphere, use angle brackets for its normalized mean, and use \(C:D=\operatorname{tr}(C^TD)\). [Cartesian conventions and physical pullback][projection]

For \(A=D a\) using row index for the one-form component, the two-form \(d(I_j a)\) is represented by \(J_j A+A^T J_j\). For symmetric trace-free \(G\), the algebraic two-form pairing with \(d(I_j d(\xi^TG\xi/2))\), summed over \(j\), is \(2 A:G\). Indeed diagonalize \(G\) in an oriented orthonormal basis. The three self-dual matrices can be chosen to pair the six index pairs once. For pair \(i<j\), the product in the two-form norm is \((A_{ii}+A_{jj})(G_{ii}+G_{jj})\). Summing gives \(2 A:G+\operatorname{tr}A\operatorname{tr}G\). The norm here is the sum over \(i<j\), or half the full matrix norm squared. The interior variation against \(G\), after dividing out the common factor two of quadratic variation, is therefore
\[
2\int_{B^4}(D a+S):G
=2\int_{S^3}a\cdot G\xi+2|B^4|S:G.
\]
The boundary variation against constant covectors has self-pairing \(3|S^3|/4\), and its mixed pairing with \(S\xi\) vanishes by parity. Against \(G\xi\) the quadratic boundary pairing is
\[
\big\langle \Pi S\xi\cdot\Pi G\xi\big\rangle
=\tfrac14 S:G-\tfrac{2}{24}S:G=\tfrac16 S:G.
\]
The unnormalized Euclidean measures satisfy \(|S^3|=2\pi^2\) and \(|B^4|=\pi^2/2\). Dividing the **whole** first variation by \(|S^3|\) yields
\[
\ell=-\tfrac43\langle\Pi a\rangle,
\qquad
\tfrac23 S:G=-3\langle a\cdot G\xi\rangle
+\big\langle(a\cdot\xi)(\xi^TG\xi)\big\rangle . \tag{1}
\]
The bulk Hessian term contributes \(1/2\) of the \(2/3\) coefficient, and the bulk forcing contributes \(-2\langle a\cdot G\xi\rangle\) of the \(-3\langle a\cdot G\xi\rangle\) term. Both diagonal blocks are strictly positive, so (1) determines the unique minimizer. This integration by parts applies to the actual cutoff term on the whole marked ball.

## Raw moments on the marked sphere

For the raw polynomial primitive, the coefficient vectors \(J_j X\), in increasing \(j\), are \((-t,x,-v,u)\), \((-u,v,x,-t)\), and \((-v,-u,t,x)\). Put
\[
 f_1=(x^2+t^2-u^2-v^2-2)/4,\quad
 f_2=-\lambda v/3-(xv+tu)/4,\quad
 f_3=-\lambda u/3+(xu-tv)/4 .
\]
The raw coefficient vector of \(a\) is \(a_0=\rho\sum_j f_jJ_j X\) after substitution of the marking. The following entries result by expansion and the spherical moment formula. For \(m_i\ge0\), the mean of \(\prod_i \xi_i^{2m_i}\) is \(\prod_i(2m_i-1)!!/[4\cdot6\cdots(2+2\sum_i m_i)]\), with empty products one. A monomial odd in any component has zero mean. Write \(V=\langle\operatorname{sym}(a_0\otimes\xi)\rangle\) and \(D=\langle(a_0\cdot\xi)\xi\otimes\xi\rangle\).

| Raw moment | Entries, with matrix entries understood symmetrically |
| --- | --- |
| \(\langle\Pi a_0\rangle\) | \(t:\ \rho\lambda d^2/4\), \(v:\ -3\rho d/8-3\rho d^3/16\) |
| \(V\) | \(xv,tu:\ \rho^2\lambda d/24\), \(uv:\ -\rho^2 d^2/16\) |
| \(D\) | \(xv,tu:\ \rho^2\lambda d/72\), \(uv:\ -\rho^2 d^2/48\) |

All unlisted entries vanish. Substituting gives
\[
 (\ell_0)_t=-\rho\lambda d^2/3,\quad
 (\ell_0)_v=\rho(d/2+d^3/4),\qquad
 (S_0)_{xv}=(S_0)_{tu}=-\rho^2\lambda d/6,\quad
 (S_0)_{uv}=\rho^2d^2/4.
\]
These are unit-marking coefficients. Differentiation in the scaled physical chart uses \(d\xi=dX/\rho\). At \(t=v=0\), the only two ambient components of \(d(q_0\circ\xi)\) are
\[
 -\tfrac{d\lambda}{6}(u+d)\,dt
 +\bigl(d/2+d^2u/4-d\lambda x/6\bigr)\,dv . \tag{2}
\]

## Strict sign with the complete matching

At \(u=-d/(4\lambda)\), take \(x=\sqrt{\rho^2-(u-d)^2}>0\) on the actual sphere. Write \(h_+=(1+\eta)d^2\), with \(0<\eta<1/(16\lambda)\) from the fixed positive-member coefficient and \(\lambda=2^{80}\). Then \(Q=2+(\eta-1/(2\lambda))d^2<2\), so the actual \(b\) and \(b'\) vanish at the test point. The R01 dyadic convention implies \(d<1/256\), and in particular \(1<x<3/2\). Set \(f=x^2-u^2-1\), \(m=(\lambda-x)u\), and \(g=-(\lambda/3-x/4)u\). The physical characteristic is \(K=(c/\rho)F\), with
\[
 F_t=fx+m(u-d),\qquad F_v=f(u-d)-mx,
\]
and other components zero. This follows by applying the skew endomorphism of the raw self-dual two-form to the outward normal \((x,0,u-d,0)/\rho\). The factor \(c=\kappa\sqrt\epsilon\) comes from the physical surface volume \(\epsilon^{3/2}\) times the scaled Euclidean volume, while the physical form has factor \(P\). [Outward field and time][inputs]

Here \(7/8<f<1\), \(-d/4<m<-d/8\), and \(d/16<g<d/12\). The raw primitive in normalized ambient units has \(t,v\) components \(f_1x-gu\) and \(f_1u+gx\). Since \(f_1<-7d^2/(64\lambda)\), these are strictly negative and strictly positive respectively. The field obeys \(F_t>0\) and \(F_v<-d/2\). Hence the raw primitive contribution and the \((d/2+d^2u/4)\,dv\) contribution from (2) are both negative. The remaining contribution in (2), evaluated on \(F\), is
\[
 -\frac{d\lambda}{6}\left[2fxu+m(u^2-d^2-x^2)\right]
 <-\frac{\lambda d^2}{54}.
\]
Indeed the bracket exceeds \(d/8-3d/(4\lambda)>d/9\). This estimate keeps the cancellation between the two large components in (2).

The cutoff can change the minimizer through moments away from this point. On the full marked ball, \(Q\le(\rho+d)^2<2+6d\). If \(Q>2\), put \(s=(Q-2)/2\), so \(0<s<3d<1\). The defining bump integral satisfies \(I\ge e^{-16/3}/2\), giving \(\beta(1+s)\le 2^{10}e^{-1/(3d)}\). With \(\epsilon^{-1}=2^{60}\) and \(e^{-1/(3d)}\le 12!(3d)^{12}\), this bounds \(B=\sup|b|\) by \(2^{120}d^{12}\). The added marked primitive is \(e=a-a_0=\rho b(Q)J_1 X/2\), so \(\|e\|_\infty\le2B\). In (1), \(|\ell-\ell_0|\le(4/3)\|e\|_\infty\) and \(\|S-S_0\|_{\mathrm F}\le6\|e\|_\infty\). The latter bound follows using \(G\) of unit Frobenius norm, \(|G\xi|\le1\), and \(|\xi^TG\xi|\le1\). Thus the change of the ambient gradient has norm less than \(15B\). Since \(|F|<4\) and the physical cutoff leaves both the pointwise primitive and the field unchanged at the witness, the error in the rate divided by \(Pc/\rho\) is at most \(60B<\lambda d^2/108\). For the last inequality, \(60\cdot2^{120}d^{12}/(\lambda d^2)<60\cdot2^{-40}\) already follows from \(d<1/256\). Therefore the strict negative bound applies to the actual selected minimizer on the original positive member.

[r25]: ../research-progress/handoffs/DLP_R25_PRESELECTED_GAUGE_20261201.md
[plan]: ../research-plan/02_DIRAC_LIOUVILLE_PRIMITIVES.md#quaternionic-potentials-on-a-supplied-ball
[inputs]: ../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres
[projection]: DLP_WIDDOWS_THREE_POTENTIALS_REPLAY_20261201.md#signed-projection-and-cutoff
[affine]: DLP_B22_AFFINE_REPLAY_20261201.md
