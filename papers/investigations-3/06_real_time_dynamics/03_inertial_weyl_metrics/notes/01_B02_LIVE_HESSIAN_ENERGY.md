# B02 · What the live Hessian controls

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. The exact-thread settings record gpt-6.2-astra/ultra for the lead. The two E01 readers were configured as gpt-6.2-sol/ultra. Serving and realized effort are not independently verified. Input 515d7317ac2f plus the [B01 model](../brainstorm/notes/01_B01_MARKED_TT_CHART.md) and [E01 issue](../research-progress/handoffs/01_ISSUE_E01_SYMBOL_AND_PACKETS.md). This is an analytic comparison on the closed, identity-marked, standard sphere.

## The computed obstruction

Write \(A_h=DF(h)\) on fixed round TT tensors. The force has the positive-gradient sign in \(h_{tt}+h_t+F(h)=0\). At \(p=e_1\), in the tangent frame \((e_2,e_3,e_4,e_5)\), the marked data have \(g_\epsilon=\mathrm{diag}(1+\epsilon,1-\epsilon,1,1)\), \(\xi=\theta^1\) and \(a_{34}=a_{43}=1/\sqrt2\). The results are
\[
 \sigma_4(A_{\epsilon h_*})(p,N\xi)a=N^4c(\epsilon)a,\qquad
 c(\epsilon)=\frac{\sqrt{1-\epsilon^2}}{8(1+\epsilon)^2},\qquad
 c(0)=\tfrac18,\quad c'(0)=-\tfrac14 .
\]
Thus \(c(10^{-3})-1/8\) is strictly negative (about \(-0.000249687875\)). The exact expression is important because the frequency limit is taken **at fixed nonzero** \(\epsilon\). A unit-amplitude packet has an order-four residual. After normalizing the displacement in \(H^8\), its residual in \(H^6\) is of order \(N^2\). Differencing the proposed locally Lipschitz bound for \(F(h)-Hh\) on smooth data along any smooth TT line would give the contradicted derivative bound. This retires that particular treatment of the nonlinearity as a forcing term. [Chiral-block computation](../research-progress/handoffs/02_RETURN_E01a_SYMBOL.md) · [Ricci computation and exact TT packets](../research-progress/handoffs/03_RETURN_E01b_PACKETS.md)

## A positive principal form on the fixed slice

There is a further reason to use \(A_h\) on the left side. At any smooth positive metric \(g=g_0+h\) on this chart and covector \(\eta\ne0\), put \(V=\ker\eta\). Let \(b^\circ_g\) denote the trace-free part of \(b|_{V\times V}\) using the induced three-metric. As a bilinear symbol in the fixed round pairing, on round-TT symbol vectors \(b,d\) the Hessian is
\[
 B_{g,\eta}(b,d)
 =\frac{dV_g}{dV_0}\frac{|\eta|_g^4}{8}
    \langle b^\circ_g,d^\circ_g\rangle_{g|_V}.
\]
To see the constant choose a positive \(g\)-orthonormal frame with first axis normal to \(V\). In the split of two-forms into normal-tangential and tangential pairs only the normal-tangential curvature block varies to second order in frequency, with symbol \(\pm|\eta|_g^2 b|_V/2\). Restriction to an orthonormal self-dual basis contributes \(1/2\) and removal of its trace gives the Weyl block. The two factors in the polarization of the square contribute \(2\). Terms in which both variations hit the same curvature have at most two derivatives in total, since curvature depends affinely on second metric derivatives. The same order bound applies to variations of the Hodge splitting and of the fiber inner product multiplying a background curvature. This calculation uses only \(g(p)\) at order four. The fixed \(L^2(g_0)\) Riesz map retains the volume ratio, and restriction of **both** slots implements the two fixed projections. At zero this recovers the principal part of \((L+2)(L+4)/8\). [Series 1 Hessian](../../../../investigations-1/01_chiral_metric_evolution/manuscript/chiral_curvature_and_metric_evolution.tex) · [Gursky–Viaclovsky, Theorem 3.10 and (3.41), Einstein TT specialization](https://arxiv.org/html/1105.4648v2#S3.SS3)

For a round-TT symbol vector, \(b(\eta^{\sharp_0},\cdot)=0\) and \(\operatorname{tr}_0 b=0\). Vanishing of \(b_g^\circ\) would give \(b|_V=\lambda g|_V\). Taking the round tangential trace gives \(0=\lambda\operatorname{tr}_{g_0|_V}(g|_V)\), so \(\lambda=0\), and then \(b=0\). The round unit cosphere is compact. For a fixed smooth positive \(g\), the resulting positive lower bound on this symbol subspace is uniform. It can depend on \(g\).

## Frozen and moving energies

At the fixed \(g=g_{10^{-3}}\), choose a constant \(\mu\) so that \(A=A_h+\mu I\ge I\) on round TT. Here is the analytic justification for the shift. In the second variation of the energy its order-four part is the square \(2(DW^+)^*DW^+\) with smooth positive density and fiber pairing. All remaining *quadratic forms* involve at most two derivatives in total, so after integration by parts they are bounded by \(C_g\|u\|_{H^1}^2\). Use \((DW^+,\nabla_0\delta_0,\nabla_0^2\operatorname{tr}_0)\) as an overdetermined second-order system. The preceding symbol calculation gives an injective symbol on every nonzero covector. Applying elliptic regularity to its normal operator, or an order-minus-two left parametrix, gives \(\|u\|_{H^2}\le C_g(\|DW^+u\|_2+\|u\|_2)\) on TT. Interpolation absorbs the \(H^1\) remainder after a shift. This yields a positive self-adjoint form realization of \(A\) with form domain \(H^2(T)\).

For smooth fixed coefficients the elliptic graph norms give \(D(A)=H^4(T)\), \(D(A^2)=H^8(T)\) and \(D(A^{3/2})=H^6(T)\). Indeed extend \(A\) by \((I-P_0)(1+\nabla_0^*\nabla_0)^2(I-P_0)\) on the orthogonal complement. The resulting order-four system has an invertible principal symbol on the whole tensor bundle. A parametrix gains four derivatives when its image lies in \(H^r\); iteration gives \(D(A^2)\), and the form domain applied to \(Au\) gives \(D(A^{3/2})\). The fixed projector is order zero by the trace removal and the elliptic vector inverse in the [packet calculation](../research-progress/handoffs/03_RETURN_E01b_PACKETS.md).

For the frozen equation \(u_{tt}+u_t+A_hu=f\), let \(w=u_t\). For smooth TT data,
\[
 {\cal E}_8=\tfrac12\{\|A^{3/2}w\|_0^2+\|A^2u\|_0^2\},\qquad
 \dot{\cal E}_8=-\|A^{3/2}w\|_0^2+
 (A^{3/2}w,A^{3/2}(f+\mu u))_0 .
\]
The fourth-order terms cancel by self-adjointness. This gives a finite-time Grönwall estimate at \(H^8\times H^6\) for this **frozen linearized** problem with \(f\in L^1_t H^6\). A fixed nonstationary state may be used to freeze a derivative; this operation supplies no trajectory through that state.

On a prescribed smooth path \(h(t)\), the base energy using \(A_h+\mu I\) instead has the additional term \(\tfrac12D^3 E_+(g)[h_t,u,u]\). The integrand of \(E_+\) depends smoothly on a positive metric and its first two jets. On a bounded \(C^2\) set with bounded inverse,
\[
 |D^3E_+(g)[v,u,u]|\le C\|v\|_{C^2}\|u\|_{H^2}^2 .
\]
This follows by differentiating the smooth jet integrand and putting the two \(u\) factors in \(L^2\). The bound controls the variation of the **base** form for such paths. Differentiating the \(H^8\) graph energy also differentiates the operator powers. A solution estimate needs these commutators and the differentiated nonlinear terms bounded with constants depending only on \(H^8\times H^6\) data and a positive metric margin, together with an approximation and uniqueness argument at the corresponding regularity. This is the first outstanding analytic dependency. The elementary dissipation identity controls only the undifferentiated energy.

## Bearing on the closed sphere

The round state with zero velocity is an exact stationary solution on its original carrier. Sufficiently \(C^2\)-small smooth perturbations of it already have positive scalar curvature and small Weyl energy by continuity. These controls cannot demonstrate dynamical entry from outside the recognizing set. For a smooth metric actually reached on a **given** closed oriented smooth homotopy sphere, \(\tau=0\) gives \(\int|W|_{\rm four\ index}^2=8E_+\). With \(\chi=2\), \(Y(M,[g])>0\) and \(E_+<4\pi^2\) imply the diffeomorphism to \(S^4\) by Theorem A and simple connectivity. An orientation-reversing identification can be composed with round reflection. For a proposed limiting slice, supply a smooth nondegenerate metric on the original type with marking-preserving comparison maps and convergence sufficient for the inequalities. No native positively entered metric, basin, or such limit was produced on an open spin closing. In particular the native \(P_9\) section, exterior and peripheral and spin markings have no identified transfer from this control. The spun Poincaré and Higman homology spheres have nontrivial fundamental group; the local symbol calculation does not use simple connectivity and gives neither carrier a recognizing slice. No case, level or class changes status. [Chang–Gursky–Yang, Theorem A and Remarks 1–2, p. 107](https://www.numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3) · [Master-3 named-case data](../../../../master-3/research-overview/02_OVERVIEW.md) · [Parent criterion](../../research-overview/OVERVIEW.md)
