# 21 · E02j return on two Weyl spikes and conformal re-marking

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. Bounded E replay of Master-3 B23 / SP4-NMS B02 on checkout `4181028aab6d`, with [frozen E02j revision 1](19_ISSUE_E02_ATOM_AND_GAUGE_REPLAY.md), blob `0400114b7419`, and [note 05](../../notes/05_B02_SHARP_SPINOR_MASS_PRICE.md), blob `47a1e1bbe813`. The issue specifies a gpt-6.2-sol/ultra reader. Actual serving model and effort are unavailable for independent verification.

On the outward-oriented standard smooth Riemannian four-sphere of volume \(V=8\pi^2/3\), the frozen construction gives smooth normalized pairs with \(F=O(r^5)\), \(C=O(r^3)\) and two fixed centers where \(|W|\asymp r^{-1/2}\). With \(r=\varepsilon\), these are unrestricted \(o(\varepsilon)\)-minimizers. For every sequence \(r_j\downarrow0\), they admit no subsequence converging in \(C^2\) to a smooth positive metric after any smooth diffeomorphisms and smooth positive conformal rescalings. The given metrics themselves converge in \(C^1\) to the round metric. In particular this test still meets the weaker metric convergence in the [twistor retention criterion](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L194).

## Metric and spinor estimates

Let \(g_0\) be the unit round metric. Fix two disjoint \(g_0\)-normal charts with centers \(p_1,p_2\), and a smooth cutoff \(\chi\) supported in the unit Euclidean ball and equal to one near zero. In each chart add to \(g_0\) the tensor with sole nonzero entry

\[
(h_r)_{11}(x)=r^{3/2}\chi(x/r)(x^2/r)^2 ,
\]

where \(x^2\) denotes the second coordinate. Extend by zero and call the resulting metric \(\bar g_r\). The zeroth, first and second derivatives of the added tensor are respectively \(O(r^{3/2})\), \(O(r^{1/2})\) and \(O(r^{-1/2})\). Uniform positivity holds for small \(r\), and the union of the supports has volume \(O(r^4)\). Thus \(\operatorname{Vol}_{\bar g_r}=V+O(r^{11/2})\). Set \(g_r=\kappa_r^2\bar g_r\), where \(\kappa_r=(V/\operatorname{Vol}_{\bar g_r})^{1/4}=1+O(r^{11/2})\).

In normal coordinates the added tensor and its first derivatives vanish at either center. Use the curvature convention \(R_{ijij}=1\) for orthonormal coordinate vectors at the round center. The curvature change there is the exact second-jet term \(\delta R_{1212}=-\frac12\partial_2^2(h_r)_{11}=-r^{-1/2}\), with all other independent curvature-operator entries unchanged. The Ricci changes in entries \(11,22\) are each \(-r^{-1/2}\) and the scalar change is \(-2r^{-1/2}\). Since the round Weyl tensor vanishes, the Weyl decomposition gives \((W_{\bar g_r})_{1212}=-r^{-1/2}/3\). Constant rescaling multiplies the Weyl norm by \(\kappa_r^{-2}\). On the entire support, both Weyl and trace-free Ricci are \(O(r^{-1/2})\), and both vanish off it. It follows that \(C(g_r)=O(r^3)\) and \(\int |W_{g_r}|_{g_r}^2\,dV_{g_r}=O(r^3)\). Also,

\[
\|R_{g_r}-12\|_{L^4(g_r)}
=O(r^{1/2}).
\tag{1}
\]

Indeed the pointwise difference on the support is \(O(r^{-1/2})\) and the rescaled round scalar off the support differs from 12 by \(O(r^{11/2})\). In particular the negative scalar parts have bounded \(L^4\) norms and their squared measures have no limiting atoms.

Use the unique spin structure, \(c(X)^2=-|X|^2\), and the chirality convention that self-dual forms act on \(S^+\). Take a round real Killing spinor and project to positive chirality, with initial value chosen to give a nonzero positive component. Projection gives a positive twistor because \(P_{g_0}\) preserves chirality and a Killing spinor lies in its kernel. Normalize this component to \(L^2(g_0)\) norm one. Transport by the pointwise unitary identification induced by the symmetric orthonormal-frame comparison to \(\bar g_r\). The coefficients of the first-order twistor operator in that comparison depend smoothly on the metric and its first derivatives. The twistor residual of the transported round spinor is \(O(r^{1/2})\) on the support and vanishes off it. The transported spinor’s squared \(L^2\) norm changes by \(O(r^{11/2})\) before normalization, since the pointwise spinor length is preserved and the density changes only on the supports. For constant rescaling by \(\kappa_r^2\), a unit spinor gets the additional normalization factor \(\kappa_r^{-2}\), and its normalized \(F\) is multiplied by \(\kappa_r^{-2}\). Thus \(F(g_r,\psi_r)=O(r^5)\). For all \(\varepsilon>0\) the unrestricted infimum on this carrier equals zero, attained by the round pair. With \(r=\varepsilon\) the constructed deficit is \(O(\varepsilon^5+\varepsilon^4)=o(\varepsilon)\). [Bär, published §2, (1) and Lemma 1](https://www.jstage.jst.go.jp/article/jmath1948/48/1/48_1_69/_pdf/-char/en#page=2) · [NMS functional and normalization](../../manuscript/normalized_metric_spinor.tex#L50)

## Scalar budget in the original marking

Suppose smooth positive conformal multiples \(b_j\) of \(f_j^*g_{r_j}\), for smooth diffeomorphisms \(f_j\), converge in \(C^2\) to a smooth positive metric \(b\). The integrated full Weyl square is conformally and diffeomorphically invariant in dimension four, so \(W_b=0\). By smooth conformal development a compact, simply connected, locally conformally flat four-manifold has a conformal local diffeomorphism to the round sphere. Compactness makes it a covering onto the sphere, and simple connectivity of the sphere makes it a diffeomorphism. Multiplying every \(b_j\) by the same smooth positive square on the marked sphere, assume that \(b\) equals the pullback of the unit round metric under this diffeomorphism. [Schoen–Yau, published §1, pp. 49–50](https://math.jhu.edu/~js/Math646/schoen-yau.conformal.pdf#page=3)

Pull back by \(f_j^{-1}\) and define \(u_j>0\) on the original sphere by \((f_j^{-1})^*b_j=u_j^2g_{r_j}\). Put \(g_j=g_{r_j}\), \(S_j=R_{b_j}\circ f_j^{-1}\), and \(q_j=S_j u_j^2\). Convergence of \(b_j\) now gives \(S_j\to12\) uniformly, \(\int u_j^4\,dV_{g_j}\to V\), and

\[
\int q_j^2\,dV_{g_j}
=\int R_{b_j}^2\,dV_{b_j}\longrightarrow 144V=Y_0^2 ,
\qquad Y_0=12\sqrt V .
\tag{2}
\]

Uniform pointwise Weyl bounds for \(b_j\) give a fixed \(B>0\) with \(u_j^{-2}|W_{g_j}|_{g_j}\le B\). In particular \(u_j(p_i)\ge c r_j^{-1/4}\) for \(i=1,2\). These are the two original fixed points for all \(j\). The diffeomorphisms may move the points in the convergent marking arbitrarily.

With \(\Delta=\operatorname{div}\nabla\), the scalar equation is \((-6\Delta_{g_j}+R_{g_j})u_j=q_j u_j=S_j u_j^3\). Test with \(u_j\) to get \(6\|\nabla u_j\|_2^2\le (\|q_j\|_2+\|R_{g_j}\|_2)\|u_j\|_4^2\). Equations (1), (2) and the upper bound on \(\operatorname{Vol}_{b_j}\) bound the three norms on the right, giving a uniform \(H^1\) bound. Take a weak limit \(\nu\) of \(q_j^2\,dV_{g_j}\) on the original compact sphere. Its mass is \(Y_0^2\), so one of \(p_1,p_2\), denoted \(p\), has \(\nu(\{p\})\le Y_0^2/2\). [Conformal scalar law, Lee–Parker, published (1.1), p. 38](https://users.math.msu.edu/users/parker/YamabeProblem.pdf#page=2)

## Local comparison and the pointwise endpoint

Take a sufficiently small fixed round normal ball \(B_D\) centered at \(p\), with \(\nu(\partial B_D)=0\), and a smooth nonnegative cutoff \(\eta\) equal to one on a smaller ball. Write \(J_j=\sqrt{\det g_j}\), \(A_j=J_jg_j^{-1}\ge\lambda I\). The uniform \(C^1\) bounds and \(C^0\) convergence to \(g_0\) give uniform coefficient bounds and allow \(\lambda\) and \(\sup J_j\) arbitrarily close to one by first shrinking the ball and then taking large \(j\). For \(h_j=\eta u_j\), the scalar equation gives

\[
-\operatorname{div}(A_j\nabla h_j)\le\lambda(z_j h_j+E_j),
\qquad z_j=\frac{J_j(q_j-R_{g_j})_+}{6\lambda}.
\tag{3}
\]

Here \(E_j\ge0\) is bounded in Euclidean \(L^2\) because the commutator terms are bounded by fixed constants times \(|\nabla u_j|+u_j\). By (1) the local negative scalar part is uniformly small in \(L^2\) on small balls. Also \(\|q_{j,+}\|_{L^2(B_D,g_j)}^2\le\int_{B_D}q_j^2\,dV_{g_j}\to\nu(B_D)\). Consequently \(\|z_j\|_{2,dx}\le Y_0/6-\delta\) for a fixed \(\delta>0\) and large \(j\). The multiplier comparing local norms is \(\sqrt{\sup J_j}/\lambda\) before division by 6. This verifies the ingredients of [note 05's cutoff comparison](../../notes/05_B02_SHARP_SPINOR_MASS_PRICE.md#the-sharp-local-estimate) on this varying background using uniform first derivatives and (1).

For the sharp comparison, the maximum principle majorizes \(h_j\) by the zero-Dirichlet solution for coefficient \(A_j/\lambda\) and source \(z_jh_j+E_j\). The coefficients are uniformly elliptic with lower bound one and no zeroth-order term. The nonnegative source is bounded for each \(j\) on the ball, so it lies in Talenti's required \(L^{4/3}\). The rearranged comparison solution is dominated by the radial Newton potential of \(z_j^*h_j^*+E_j^*\) on \(B_D\), extended by zero as a source off the ball, plus a positive constant \(L\). Indeed the layer-cake inequality compares the cumulative integral of \((z_jh_j+E_j)^*\) on every concentric ball to that of \(z_j^*h_j^*+E_j^*\), and radial integration compares the potentials. Denote the positive majorant by \(U_j\). Since \(U_j\ge h_j^*\) and \(U_j\ge L\), take \(L\) independent of \(j\) large enough that \(\|\Delta U_j/U_j\|_2\le Y_0/6-\delta/2\). [Talenti, published §2, Theorem 1(iv), pp. 702–703](https://www.numdam.org/item/ASNSP_1976_4_3_4_697_0.pdf#page=7)

Writing \(t=\log(\rho/D)\), the slope \(v=(\log U_j)'\) is nonpositive and tends to zero at both ends. Boundedness of the individual source gives this decay at the origin, and outside \(B_D\) one has \(U_j=L+k_j/\rho^2\). Radial integration gives \(3\|\Delta U_j/U_j\|_2^2=3|S^3|\int(v'^2+v^2(v+2)^2)\,dt\), since the cross term is an endpoint term. A complete excursion to \(-z\), \(0\le z\le2\), costs at least \(12|S^3|(z^2-z^3/3)\) by bounding the integrand below by \(2|v'v(v+2)|\) on the outward and return legs. At \(z=2\) this equals \(3(Y_0/6)^2=32\pi^2\). The strict gap gives \(v+2\ge c>0\) and \(\|v\|_2\le C\). At \(\rho=D\) the exterior expression gives \(v+2=2L/U_j(D)\), hence \(U_j(D)\le2L/c\) uniformly even though \(k_j\) was initially uncontrolled. For \(t<0\) integration gives \(U_j(De^t)\le (2L/c)\exp(C\sqrt{-t})\). Its finite powers are integrable uniformly against the volume weight \(e^{4t}\). This yields the local \(L^8\) bound on \(u_j\).

There is also a direct \(L^8\) check for these two centers. The half-budget bound allows choosing \(B_D\) with \(\|z_j\|_2<\frac34(Y_0/6)\) by a fixed margin since \(1/\sqrt2<3/4\). Testing (3) by \(h_j^3\) and applying the sharp Euclidean Sobolev inequality to \(h_j^2\) gives

\[
\left(\frac34\frac{Y_0}{6}-\|z_j\|_2\right)\|h_j\|_8^4
\le \|E_j\|_2\|h_j\|_6^3 .
\]

On the fixed finite-volume ball, \(\|h_j\|_6\le |B_D|^{1/24}\|h_j\|_8\), giving the same uniform \(L^8\) bound. [Lee–Parker, published Theorem 3.3, p. 50](https://users.math.msu.edu/users/parker/YamabeProblem.pdf#page=14)

On a smaller fixed ball, \(R_{g_j}u_j\) lies uniformly in \(L^{8/3}\) by (1) and the local \(L^8\) bound. So does \(q_j u_j=S_j u_j^3\), because \(S_j\) is bounded. The interior \(W^{2,8/3}\) estimate applies with uniform constants. In these coordinates the principal coefficients of \(\Delta_{g_j}\) are uniformly elliptic and uniformly Lipschitz, and the first-order coefficients are uniformly bounded. The local estimate follows by freezing the principal coefficients on sufficiently small balls of a common radius and absorbing the gradient term by interpolation. Since \(8/3>4/2\), Sobolev embedding bounds \(u_j(p)\). This contradicts \(u_j(p)\ge c r_j^{-1/4}\). [Lee–Parker, published Theorem 2.4(a), p. 46](https://users.math.msu.edu/users/parker/YamabeProblem.pdf#page=10)
