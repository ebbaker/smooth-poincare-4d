# The transverse gap at the round twistor with one zero

4 December 2026, America/New_York. Working derivation for Edward B. Baker III with OpenAI Codex assistance. Lead configured as gpt-6.2-astra/ultra. Three bounded gpt-6.2-sol/ultra readers checked the residual, weak curvature compatibility, and full-kernel pairing. A fourth reader with the same configuration checked the joined proof. Input tree 0e15cd5bfefc, parent manuscript Git blob 6ed0090575a7 and child manuscript blob 152d23fa84b3. [Frozen RTD-B04/E04 test](../research-progress/handoffs/14_ISSUE_RTD_E04_QUADRATIC_WEYL_20261204.md) · [Parent finite-energy problem, §§2.2 and 9](../manuscript/real_time_geometric_evolution.tex) · [Child operator and spinor, §§2–6 and Appendix A](../05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex)

**Result.** At this particular rest pair, the transverse spectral infimum of the Friedrichs Hessian is \(c_*=0\). There are smooth constrained displacements \(u_L\) of unit kinetic norm exactly perpendicular to \(\ker\overline T\), with
\[
 \|\overline T u_L\|_2^2
 =\frac{\|b'\|_{L^2(\mathbb R)}^2}{32V\,\|b\|_{L^2(\mathbb R)}^2}
   \frac{1+O(e^{-2L})}{L^2},\qquad V=8\pi^2/3 .
\]
Here \(b\) is any one fixed nonzero real \(C_c^\infty((1,2))\) profile and \(L\to\infty\). The quadratic variation used below has constant linearized curvature of the chirality invisible to the flat positive spinor. The closed sphere enters the proof that this curvature direction survives projection.

## 1. Closed operator and flat representative

Take the outward oriented unit Riemannian \(S^4\), with its unique spin structure, skew Clifford multiplication \(c(X)^2=-|X|^2\), and self-dual two-forms acting on \(S^+\). Fix a unit \(s_N\in S_N^+\) and the Killing spinor with \(\nabla_X\Phi=\tfrac12c(X)\Phi\) and \(\Phi(N)=s_N\). The normalized positive projection \(\psi=\sqrt{2/V}\,\Phi^+\) obeys \(P_g\psi=0\) and \(|\psi|^2=(1+x_5)/V\), with a simple zero at the south pole \(p\). The radial expression is \(\Phi^+=\cos(d(N,\cdot)/2)s_N\) in radial parallel frames. [Bär, §2, equation (1) and Lemma 1](https://www.jstage.jst.go.jp/article/jmath1948/48/1/48_1_69/_pdf/-char/en#page=2) · [Child Appendix A](../05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex)

Fix the symmetric-frame comparison and its spin lift. A tangent is \((h,\eta)\) where \(\eta\) includes the half-density derivative \((\operatorname{tr}_g h)\psi/4\). The real Hilbert space \(\mathcal H\) has squared norm \(\int (|h|^2+|\eta|^2)dV_g\) and imposes \(\int\operatorname{tr}_g h\,dV_g=0\) and \(\operatorname{Re}\int\langle\eta,\psi\rangle\,dV_g=0\). The poles and the frame mark the chosen background. The graph core consists of all smooth tangents satisfying these two integral conditions. Write \(C_{\rm cl}(U)=\sum_i c_i U_i\), \(\Pi=I-C_{\rm cl}^* C_{\rm cl}/4\), and \(c_{jk}=[c_j,c_k]/2\). In moving orthonormal components the derivative of the residual is
\[
 T(h,\eta)=\Pi\left(
 \nabla_i\bigl(\eta-\tfrac14(\operatorname{tr}_g h)\psi\bigr)
 -\tfrac12 h_{ik}\nabla_k\psi
 +\tfrac14(\nabla_jh_{ik})c_{jk}\psi
 \right)_i .
 \tag{1}
\]
The frame derivative gives the second term and the differentiated spin connection gives the third. Comparing target densities contributes a multiple of \(P_g\psi=0\). Take the graph closure into \(L^2(\ker C_{\rm cl})\) and set \(A=\overline T^*\overline T\). Exact kernel directions include smooth spin pullbacks, fixed-metric twistors tangent to the unit sphere (including phase), and the normalized conformal variations. In particular \((2fg,\tfrac52(f-\int f|\psi|^2dV_g)\psi)\) lies in the closed kernel for every real mean-zero \(f\in L^2\), by approximation. Section 3 treats every vector of that kernel. [Child §§4–5](../05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex) · [Parent §2.2](../manuscript/real_time_geometric_evolution.tex)

In positively oriented stereographic coordinates from \(p\), set \(r=|x|\), \(\Omega=2/(1+r^2)=1+x_5\), \(g=\Omega^2\delta\). The spin isometry \(\beta\) gives \(\psi=\Omega^{1/2}\beta\phi\), where \(P_\delta\phi=0\) and \(|\phi|^2=1/V\). In flat space the twistor equation has \(\partial_i\phi=-c_i D\phi/4\) and the prolonged equation has \(\partial_iD\phi=0\). Thus \(\phi\) is affine and its constant length forces it to be parallel. These coordinates cover the north pole. [Friedrich, §§1–2, conformal law and (2.1)–(2.2)](https://dml.cz/bitstream/handle/10338.dmlcz/701462/WSGP_09-1989-1_7.pdf#page=2)

For a fixed \(\Omega\) and varying flat-side metric \(m\), compare \(m\) and \(\Omega^2m\) along the same path, transporting the spinor by \(\Omega^{1/2}\beta_m\). The relative metric endomorphism and relative volume ratio of the path coincide on both sides. Thus the tangent transport is \((q,\zeta)\mapsto(\Omega^2q,\Omega^{1/2}\beta\zeta)\) for the half-density velocities. Evaluation of the conformal twistor law on a moving orthonormal frame multiplies the residual by \(\Omega^{-1/2}\beta_m\). Differentiation at the exact pair then gives
\[
 T_g(\Omega^2q,\Omega^{1/2}\beta\zeta)=\Omega^{-1/2}\beta T_\delta(q,\zeta).
 \tag{2}
\]
Consequently the squared metric, spinor and residual norms on the flat chart have respective weights \(\Omega^4,\Omega^5,\Omega^3\) against \(dx\). We use (2) only locally or with compactly supported trials. All trial tangencies are also checked on the closed sphere.

## 2. A quadratic variation with only a cutoff residual

Let \(C\) be one nonzero real algebraic Weyl tensor supported in \(\Lambda^-\otimes\Lambda^-\) in the flat frame. For a concrete choice take its endomorphism on an orthonormal anti-self-dual basis to be \(\operatorname{diag}(1,-1,0)\), with all other blocks zero. Put \(k_{im}=C_{iamb}x^a x^b\). Pair symmetry, trace-freeness and skew-symmetry within each pair give \(k=k^t\), \(\operatorname{tr}k=0\) and \(kx=0\). Bianchi gives
\[
 \partial_j k_{im}-\partial_m k_{ij}=-3C_{ibjm}x^b,\qquad
 \sum_{jm}(\partial_j k_{im})\,c_{jm}=-\tfrac32 x^b\sum_{jm}C_{ibjm}c_{jm}.
 \tag{3}
\]
The two-form in the last pair acts trivially on \(S^+\). In (1) the density and frame terms also vanish because \(k\) is trace-free and \(\phi\) is parallel. Thus the uncut flat variation has zero residual at every \(x\). It grows quadratically at infinity.

Write \(t=\log r\), \(\theta=x/r\), \(k_i=\sum_j k_{ij}e_j\) and \(\chi_L(t)=b(t/L)\). Extend
\[
 v_L=(\Omega^2\chi_L k,0)
 \tag{4}
\]
by zero across \(p\). Each such tangent is smooth, supported in \(e^L<r<e^{2L}\), trace-free, and has zero spinor velocity. On the cutoff term, \(\theta\cdot k_i=0\) and
\[
 \sum_i c_i c(\theta)c(k_i)
 =-c(\theta)\sum_i c_i c(k_i)-2c(k\theta)=0 .
\]
The projection \(\Pi\) therefore preserves that term. Its exact flat components are \(\chi_L'(t)c(\theta)c(k_i)\phi/(4r)\) and its squared norm is \(|\phi|^2|\chi_L'|^2|k|^2/(16r^2)\).

Set \(J=\int_{S^3}\sum_{ij}|C_{iajb}\theta^a\theta^b|^2\,d\theta>0\). For example the fourth spherical moment gives \(J=|S^3||C|_{\rm four\text{-}index}^2/16\). The trace contraction vanishes and the crossed contraction equals \(|C|^2/2\) by Bianchi. Using (2), \(k(r\theta)=r^2 k(\theta)\) and \(r^3dr=r^4dt\) gives the two exact integrals
\[
 \begin{aligned}
 \|v_L\|_{\mathcal H}^2
   &=16J\int_{\mathbb R}(1+e^{-2t})^{-4}\chi_L(t)^2\,dt,\\
 \|T v_L\|_2^2
   &=\frac{J}{2V}\int_{\mathbb R}(1+e^{-2t})^{-3}|\chi_L'(t)|^2\,dt .
 \end{aligned}
 \tag{5}
\]
On this support both weights tend uniformly to one with relative error \(O(e^{-2L})\). The two squared norms are asymptotic to \(16JL\|b\|_2^2\) and \(J\|b'\|_2^2/(2VL)\).

## 3. The curvature of every closed-kernel metric variation

Let \((h,\eta)\in\ker\overline T\). We claim \(DW_g^+[h]=DW_g^-[h]=0\) as distributions on the closed sphere. Here \(DW_g^\pm\) is the metric derivative of the chiral Weyl tensor at the round metric. Since the base Weyl tensor vanishes, its linearization agrees in all the smooth bundle comparisons used here.

First derive a compatibility identity valid before imposing the twistor equation. For any smooth metric and positive spinor \(z\), write \(e=Pz\). Define
\[
 G(B)_{ij}=c_jB_i-c_iB_j,\qquad
 Q=\text{orthogonal projection onto }(\operatorname{im}G)^\perp
\]
in \(\Lambda^2T^*\otimes S^+\), with \(B\in T^*\otimes S^-\). These are smooth algebraic bundle maps. In normal frames
\[
 (d^\nabla e)_{ij}=R^S_{ij}z+\tfrac14 G(\nabla Dz)_{ij}.
\]
The spin-curvature contribution from the Schouten tensor \(S\) belongs to \(\operatorname{im}G\), as seen by expanding \(g\mathbin{\owedge} S\) in the spin action, a multiple of \(G((c(Se_i)z)_i)\). The Weyl spin term is orthogonal to this image, since \(\sum_j c_j W^S_{ij}=0\) by the Bianchi identity and zero Ricci trace. Hence \(Qd^\nabla(Pz)=W^S z\) with the curvature convention \([\nabla_i,\nabla_j]z=R^S_{ij}z\) at a commuting normal frame. This derivation supplies an identity for arbitrary variations. [Friedrich, §2, pp. 61–62, curvature of the prolonged twistor connection](https://dml.cz/bitstream/handle/10338.dmlcz/701462/WSGP_09-1989-1_7.pdf#page=5)

Differentiate at \((g,\psi)\), where both \(P\psi\) and \(W\) vanish. It follows on the core that
\[
 Q_g d^{\nabla^g} T(h,\eta)=(DW^S_g[h])\psi .
 \tag{6}
\]
For a graph-core approximating sequence the left side converges in \(H^{-1}\) and the right side in \(H^{-2}\), because \(DW_g\) has order two on the \(L^2\) metric component. Thus (6) holds distributionally and its left side vanishes on the closed kernel. On the complement of \(p\), the map \(\alpha\mapsto c(\alpha)\psi\) is real-injective on \(\Lambda^+\). Indeed a nonzero self-dual form acts on \(S^+\) by an invertible traceless skew-Hermitian two-by-two matrix. The map has a smooth left inverse locally where \(\psi\ne0\). Applying it row by row gives \(DW_g^+[h]=0\) there.

The remaining distribution lies in \(H^{-2}\) and is supported at \(p\). In four dimensions it must vanish. To see the critical exponent, take a smooth cutoff equal to one at distances \(r_p\le\epsilon^2\) and zero at \(r_p\ge\epsilon\), obtained from a fixed smooth transition in \(\log(\epsilon/r_p)/|\log\epsilon|\). Its \(j\)-th derivatives for \(j=1,2\) on the annulus are bounded by \(C_j/(r_p^j|\log\epsilon|)\). The squared \(L^2\) Hessian norm is \(O(1/|\log\epsilon|)\), and the lower norms tend to zero. Multiplication of any fixed smooth test by this cutoff tends to zero in \(H^2\) and preserves its pairing with a point-supported distribution. This proves \(DW_g^+[h]=0\) globally.

Smooth the **metric component** by averaging its pullbacks against a smooth approximate identity on \(SO(5)\). This produces smooth \(h_\epsilon\to h\) in \(L^2\). Differentiation along the generators transfers to the averaging kernel, and the rotation fields span the tangent space. Naturality at the rotation-invariant round metric gives \(DW_g^+[h_\epsilon]=0\). The argument uses equivariance of the *metric Weyl operator* only. For each smooth \(h_\epsilon\), \(g+a h_\epsilon\) is positive for sufficiently small \(|a|\). Its two integrated squared Weyl-block norms agree by the smooth signature identity on \(S^4\). Divide by \(a^2\) and let \(a\to0\). At the Weyl-flat background this gives \(\|DW_g^-[h_\epsilon]\|_2^2=\|DW_g^+[h_\epsilon]\|_2^2=0\). Passing to the distributional limit proves the claim. This step uses norm squares only for smooth tensors. [Atiyah–LeBrun, §2, (2.2) at smooth angle \(2\pi\)](https://arxiv.org/pdf/1203.6389#page=4)

## 4. Exact orthogonality

Write \(q=\Omega^{-2}h\) in the flat chart, using covariant metric components. Weyl covariance for covariant four-tensors gives \(DW_g[h]=\Omega^2 DW_\delta[q]\) there, first for smooth variations and then by distributional continuity on compact subdomains. In particular \(DW_\delta^-[q]=0\) on \(\mathbb R^4\).

To evaluate the kinetic pairing in (4), put \(s=r^2/2\),
\[
 B_L(s)=\Omega(r)^4\chi_L(\log r),\qquad
 f_L(s)=\int_s^\infty (y-s)B_L(y)\,dy .
\]
Extend \(B_L\) by zero near \(s=0\). The tensor \(f_L(s)C\) is a smooth compactly supported Weyl test on \(\mathbb R^4\), affine in \(s\) inside the inner radius and zero beyond the outer radius. Trace-freeness gives
\[
 C_{iajb}\partial_a\partial_b f_L(s)= B_L(s)k_{ij}.
\]
Using \(R_{iajb}=\langle R(e_i,e_a)e_j,e_b\rangle\) for the commutator above, the flat linearized four-tensor has components
\[
 R'_{iajb}(q)=\tfrac12(\partial_i\partial_jq_{ab}
  +\partial_a\partial_bq_{ij}-\partial_a\partial_jq_{ib}
  -\partial_i\partial_bq_{aj}).
\]
Contraction with \(f_L C\) discards its Ricci traces. Integrating the four terms by parts and using the pair symmetries gives
\[
 \langle DW_\delta^-[q], f_L C\rangle_{\rm four\text{-}index}
 =2\int_{\mathbb R^4} q_{ij} C_{iajb}\partial_a\partial_b f_L(s)\,dx
 =2\langle (h,\eta),v_L\rangle_{\mathcal H}.
 \tag{7}
\]
Changing the overall sign convention for \(R'\) reverses the sign of the pairing. The test has compact support for each \(L\), so the distributional pairing requires only local \(L^2\) in the chart. Its left side vanishes by Section 3. This gives exact orthogonality for each shell, regardless of the regularity or unclassified spinor component of the kernel vector.

## 5. Spectral and dynamical conclusions

Normalize \(u_L=v_L/\|v_L\|_{\mathcal H}\). Equations (5) and (7) give the stated squared quotient and \(c_*=0\) on the full transverse domain. One angular sector suffices for this upper bound because the closed Hessian is nonnegative. This is a sequence for the quadratic form of \(A\). The argument needs no estimate of \(\|Au_L\|_2\) and makes no claim that the trial functions are eigenvectors.

For fixed \(\gamma>0\), the finite-energy damped evolution still converges for each datum to \((\Pi_{\ker\overline T}(u(0)+u'(0)/\gamma),0)\) in the graph norm times \(\mathcal H\). Uniform decay on the transverse unit ball of \(D(\overline T)\times\mathcal H\), with graph norm on displacement, fails. Indeed, let \(w_L(0)=u_L,\ w_L'(0)=0\). The energy identity and Cauchy–Schwarz give
\[
 \|w_L(t)-u_L\|_{\mathcal H}
 \le \left(t\int_0^t\|w_L'(\tau)\|_{\mathcal H}^2d\tau\right)^{1/2}
 \le \sqrt{t/(2\gamma)}\,\|\overline T u_L\|_2 .
\]
The initial graph norms \((1+\|\overline T u_L\|_2^2)^{1/2}\) tend to one, so division by these norms places the data on the phase-space unit sphere and preserves the relative displacement bound. For any prescribed waiting time one can choose smooth data from the sequence whose displacement is still at least half its initial kinetic norm at that time. [Parent linear convergence proposition](../manuscript/real_time_geometric_evolution.tex)

The smooth nonlinear Cauchy problem still calls for an estimate or construction through moving spinor zeros in the original constrained equation. Late-time recognition requires a global classical damped orbit, one smooth marking-preserving spin pullback and one constant phase per late unit interval, relative spatial \(C^1\) compactness on those intervals, uniform positivity, and a smooth subsequential initial-time metric limit. Constructing a recognizing orbit on a smooth homotopy sphere of unknown type is a separate existence question. The countersequence uses only the calibrated standard sphere. [Child §5 and Theorem 6.2](../05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex)
