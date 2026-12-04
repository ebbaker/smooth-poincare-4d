# SP4-RTY-E02 · A two-sided orbit through the perfect round slice

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded request specifies `gpt-6.2-sol`/ultra. Actual serving variant and realized effort are unavailable. Input HEAD `515d7317ac2f`, B01 and E02 revision 1, the E01 Bianchi calculation at SHA-256 `ec0dbf53b9fcf07b521df42c6f949221cd8faec1a4926c98acedaa4eb29340a8` and its metric replay at SHA-256 `1704289048bf9708a0b88cce9a19f09169974458436e22302273eb7875aa8f09`. The Taylor input is the author-hosted revised text inspected on 4 December 2026. This is a local smooth Cauchy result on one marked round four-sphere. [B01 datum](../brainstorm/notes/01_B01_ROUND_ELECTRIC_DATUM.md) · [E02 request](../research-progress/handoffs/02_ISSUE_E02_ROUND_ORBIT.md) · [E01 calculation](01_E01_POLAR_MISMATCH.md) · [E01 replay](../reviews/01_E01_METRIC_REPLAY.md)

There is an \(\varepsilon>0\) and a smooth temporal-gauge solution through \((A_0^+,e)\) on \((-\varepsilon,\varepsilon)\). Each connection on this interval is definite in the prescribed round-compatible component. The slice at \(t=0\) is perfect, and for every \(0<|t|<\varepsilon\) the connection is nonperfect. In particular, for every \(0<\tau<\varepsilon\) the exact slice at \(t=-\tau\) serves as a smooth definite nonperfect initial state whose evolution reaches \((A_0^+,e)\) at positive elapsed time \(\tau\).

## Symmetric hyperbolic Cauchy system

Let \(M=S^4\) be the closed oriented Riemannian sphere of sectional curvature \(K>0\) with the frozen marking. Let \(P\) be its positive chiral \(SO(3)\) bundle with adjoint bundle \(\mathfrak p\) and invariant positive pairing. The spacetime metric is \(-dt^2+g_0\). Write \(A_0=A_0^+\), \(a=A-A_0\), and use the unknowns \(a,E,H\) in \(\Lambda^1\otimes\mathfrak p\), \(\Lambda^1\otimes\mathfrak p\) and \(\Lambda^2\otimes\mathfrak p\), respectively. The temporal-gauge first-order system is
\[
 \partial_t a=E,\qquad
 \partial_t E=-d_A^{*g_0}H,\qquad
 \partial_t H=d_A E,
 \qquad (a,E,H)|_{t=0}=(0,e,F_{A_0}).
\]
The connection coefficients of \(A_0\) and the terms involving \(a\) in \(d_A,d_A^{*g_0}\) contribute smooth terms of order zero. In a fixed local orthonormal frame of the unknown bundle the spatial derivative coefficient contracted with \(\xi\in T^*_xM\), with the convention \(\partial_j\mapsto \xi_j\), is
\[
 L(\xi)=
 \begin{pmatrix}
  0&0&0\\
  0&0&\iota_{\xi^\sharp}\\
  0&\xi\wedge&0
 \end{pmatrix}.
\]
Contraction is the adjoint of wedge for \(g_0\), so each spatial derivative matrix is symmetric and \(\|L(\xi)\|\le |\xi|_{g_0}\). The time derivative has coefficient \(I\). In particular, the zero symbol on the potential variable is permitted by symmetric hyperbolicity.

Taylor §5.1 treats smooth symmetric systems on a spatial torus. Theorem 5.1.B gives a solution on an interval about zero for \(H^s\) data with \(s>n/2+1\), initially in \(L^\infty_t H^s_x\cap\operatorname{Lip}_t H^{s-1}_x\). Propositions 5.1.C and 5.1.D give uniqueness in that class and strong \(H^s\) continuity. Proposition 5.1.E continues an \(H^s\) solution through a finite endpoint with bounded spatial \(C^1\) norm. The same continuation argument applies at a left endpoint after reversing time. Here \(n=4\), so \(s=4\) suffices for the starting interval. [Taylor, *Pseudodifferential Operators and Nonlinear PDE*, §5.1, printed pp. 107–114](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/NLIN.pdf#page=107)

For the bundle application choose finitely many coordinate patches \(U_i\Subset V_i\Subset W_i\) with the \(U_i\) covering \(M\) and fixed orthonormal frames over the \(W_i\). Embed each bounded coordinate region into a torus chart, multiply the local coefficient matrices, lower-order term and initial components by a smooth spatial cutoff equal to one on \(V_i\), and extend by zero. The torus coefficient matrices remain symmetric. Use Taylor on each extension and take a common two-sided interval compactly inside all the resulting \(H^4\) intervals. On the larger \(H^4\) intervals, higher \(H^s\) solutions from the same smooth data agree with the \(H^4\) solution by uniqueness. The latter's \(C^1\) norm is bounded on compact time subintervals by Sobolev embedding. Proposition 5.1.E then keeps each higher \(H^s\) solution on the chosen common interval, since a first endpoint there would have bounded \(C^1\) norm. Using the equations for time derivatives gives smoothness in space and time on that interval.

To glue, first regard both solutions on each \(V_i\cap V_j\) as sections of the same bundle. The transition functions are time independent, the equations are intrinsic, and the two sections have identical initial data there. Their difference \(w\) satisfies a linear symmetric system with the same derivative part \(L\) and smooth order-zero terms obtained by taking the difference of the original order-zero terms. There is a uniform \(\rho>0\), smaller than the injectivity radius, such that for each \(x\in U_i\cap U_j\) the ball \(B_{g_0}(x,\rho)\) has closure in \(V_i\cap V_j\). This follows from the positive distances from \(\overline U_i\) to the complements of \(V_i\) in the finite cover. On the shrinking ball \(B_{g_0}(x,\rho-t)\) for \(0\le t<\rho\), the time derivative of the integral of \(|w|^2\) is bounded by a constant times that integral. Integration by parts produces the outward flux \(\langle L(\nu^\flat)w,w\rangle\) for the spatial unit normal \(\nu\), and motion of the boundary contributes \(-|w|^2\). Their sum is nonpositive by the symbol norm bound. Smooth coefficients give a bounded volume term, and the initial integral is zero. Gronwall gives equality at \(x\) for small positive times. The same argument for reversed time uses \(-L\) with the same bound. Shrinking the common time interval gives a smooth bundle solution on the closed sphere. Uniqueness on a common interval of smooth bundle solutions with the same data also follows from the same difference energy on all of \(M\), with no boundary flux.

## Curvature and Gauss propagation

Since \(\partial_t F_A=d_A E\) for \(A_t=E\), the magnetic constraint has \(\partial_t(H-F_A)=0\), and \(H(0)=F_{A_0}\) forces \(H=F_A\). The spatial metric and local orthonormal tangent frame \(v_j\) are independent of time. The derivative of the codifferential applied to an adjoint-valued one-form \(V\) is
\[
 \partial_t(d_A^{*g_0} V)
 =d_A^{*g_0}\partial_t V-\sum_j [E(v_j),V(v_j)].
\]
For \(V=E\) the sum vanishes. Thus \(\partial_t(d_A^{*g_0}E)=-(d_A^{*g_0})^2F_A=0\). To check the last identity on the closed sphere, pair \((d_A^{*g_0})^2F_A\) with any smooth adjoint section \(z\) in \(L^2(g_0)\). Its pairing equals \(\langle F_A,d_A^2 z\rangle_{L^2}=\langle F_A,[F_A,z]\rangle_{L^2}=0\), since each curvature component is orthogonal to its bracket with \(z\) by invariance. Initial Gauss follows from the frozen E01 computation \(d_{A_0}^{*g_0}e=0\). Therefore the solution satisfies the actual constrained Yang–Mills equation for both signs of time. [E01 Gauss calculation](01_E01_POLAR_MISMATCH.md)

## Definiteness, mismatch and the time translation

At the round connection, \(F_{0,i}=-K\Sigma_i\) and the wedge matrix relative to \(dV_{g_0}\) is \(2K^2I\). Smooth continuation on the compact sphere keeps this matrix positive uniformly on a two-sided interval after shrinking. The continuous path lies in the round-compatible definite component. The reconstruction uses \(\mu=2K^2dV_{\widehat g}\), \(F_i\wedge F_j=Q_{ij}\mu\), \(\operatorname{tr}Q=3\) and \(\Sigma_A=-K^{-1}Q^{-1/2}F_A\). These operations and the resulting mismatch \(b(A)=A-\Gamma^+_{\widehat g(A)}\) vary smoothly along this smooth definite path. If \(Q=I\) on a slice, \(\Sigma_A=-K^{-1}F_A\) gives \(d_A\Sigma_A=0\) by Bianchi. In this polar identification \(A\) is metric, and the torsion-free metric characterization of the chiral Levi–Civita connection gives \(b(A)=0\). [Fine, arXiv:1111.5005v2, Proposition 2.3 and Lemma 2.2](https://arxiv.org/pdf/1111.5005v2#page=12) · [Series 1 compatibility identity](../../../../investigations-1/01_chiral_metric_evolution/manuscript/chiral_curvature_and_metric_evolution.tex)

At \(t=0\), \(b(A_0)=0\) and \(A_t(0)=e\). In the fixed frame at the marked point \(p\), E01 therefore gives
\[
 \big(b(A(t))(p)\big)_{1,2}=\frac{t}{3K}+o(t).
\]
The component has the sign of \(t\) at every sufficiently small nonzero \(t\), so each such slice is nonperfect. The mismatch at \(p\) detects the failure of the global identity \(Q=I\) through spatial derivatives of \(Q\). [E01 signed component](01_E01_POLAR_MISMATCH.md) · [Metric replay](../reviews/01_E01_METRIC_REPLAY.md)

For \(0<\tau<\varepsilon\) set \(\widetilde A(s)=A(s-\tau)\) and \(\widetilde E(s)=E(s-\tau)\). The fixed product metric and temporal-gauge system are independent of time, so the shifted fields solve the same constrained equations on an interval containing \([0,\tau]\). At \(s=0\) they give \((A(-\tau),E(-\tau))\), and at \(s=\tau\) they give the perfect connection \(A_0\) with the frozen nonzero electric datum \(e\). All slices use the original carrier, bundle and spatial marking. This is a passage through the perfect connection on a prescribed local orbit. The construction uses the supplied round endpoint to determine the earlier data. Independent initial-data selection on another marked case, long-time regularity and convergence remain open in this packet.
