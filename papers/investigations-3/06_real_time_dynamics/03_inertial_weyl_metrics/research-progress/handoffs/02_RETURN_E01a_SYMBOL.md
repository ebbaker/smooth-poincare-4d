# E01a · Principal symbol on the marked shear

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. SP4-RTW-E01a, bounded symbolic execution, configured \(\texttt{gpt-6.2-sol}\)/ultra. Actual serving variant and realized effort were unavailable. Input checkout \(\texttt{515d7317ac2f}\), issue revision 1 and working-tree B01 freeze with respective SHA-256 prefixes \(\texttt{76265ac5cd13}\) and \(\texttt{afa7ad72c292}\). [Issued packet](01_ISSUE_E01_SYMBOL_AND_PACKETS.md) · [B01 freeze](../../brainstorm/notes/01_B01_MARKED_TT_CHART.md)

On the smooth, closed, oriented unit standard \(S^4\) with identity marking and fixed round \(L^2\) pairing, the symbol on the prescribed shear \(a\) is
\[
 \sigma_4(DF(\epsilon h_*))(p,\xi)a=c(\epsilon)a,
 \qquad c(\epsilon)=\frac{\sqrt{1-\epsilon^2}}{8(1+\epsilon)^2}.
\]
This expression is exact on the frozen metric family and polarization at the prescribed cotangent point \((p,\xi)\). In particular, \(c(0)=1/8\), \(c'(0)=-1/4\), and the signed coefficient of \(DF(10^{-3}h_*)-H\) is \(c(10^{-3})-1/8<0\). The acceleration reverses these force signs.

## Curvature symbol and variational normalization

Let \(g=g_\epsilon=g_0+\epsilon h_*\), freeze at \(p=e_1\), and let
\[
 \eta^1=\sqrt{1+\epsilon}\,\theta^1,\quad
 \eta^2=\sqrt{1-\epsilon}\,\theta^2,\quad
 \eta^3=\theta^3,\quad \eta^4=\theta^4.
\]
These covectors form an oriented \(g\)-orthonormal coframe. Then \(\xi=\theta^1=q\eta^1\) with \(q=(1+\epsilon)^{-1/2}\), and \(a=(\eta^3\otimes\eta^4+\eta^4\otimes\eta^3)/\sqrt2\) is unit in both tensor norms. For a test variation \(b\), write \(B_b\) for its \(3\times3\) transverse block in the \(\eta\) coframe, indexed by \(2,3,4\), and \((B_b)_0=B_b-\tfrac13\operatorname{tr}(B_b)I\).

Use the symbol convention \(\partial_j\mapsto i\xi_j\) and curvature indices \(R_{ijkl}=\langle R(e_i,e_j)e_l,e_k\rangle_g\) with positive sectional curvature on the round sphere. The symbol obtained by differentiating the Christoffel formula is
\[
 \sigma_2(DR_g)(\xi)b{}_{ijkl}
 =\tfrac12(-\xi_i\xi_l b_{jk}-\xi_j\xi_k b_{il}
             +\xi_i\xi_k b_{jl}+\xi_j\xi_l b_{ik}).
\]
The components \(R_{1\alpha 1\beta}\) have symbol \(q^2b_{\alpha\beta}/2\), with all others determined by symmetry or zero. Thus in the orthonormal two-form bases \(E_\alpha=\eta^1\wedge\eta^\alpha\), \(M_\alpha=*_{g}E_\alpha\), the curvature endomorphism symbol has diagonal blocks \(q^2 B_b/2\) and zero and vanishing off-diagonal blocks. Compressing to \((E_\alpha+M_\alpha)/\sqrt2\) gives \(q^2B_b/4\). The scalar curvature symbol is \(q^2\operatorname{tr}(B_b)\). In the positive chiral compression the scalar term is \(s_g I/12\), and the trace-free Ricci curvature term is off-diagonal between the two chiralities. One can see the latter by diagonalizing its trace-free Schouten tensor. The induced eigenvalues on complementary two-planes are sums of disjoint pairs of its eigenvalues and hence are opposites. Subtracting the scalar term gives
\[
 C_g(\xi)b:=\sigma_2(DW_g^+)(\xi)b=\tfrac{q^2}{4}(B_b)_0 .
\]
This uses the endomorphism Hilbert–Schmidt norm, with the positive chiral basis normalized to unit length. Variation of the orthonormal frame or Hodge-star projection is algebraic in \(b\) and adds only order-zero terms to \(DW_g^+\). [Series 1, \(\texttt{metric:curvature-blocks}\) and preceding convention](../../../../../investigations-1/01_chiral_metric_evolution/manuscript/chiral_curvature_and_metric_evolution.tex) · [Chang–Gursky–Yang, p. 107, Remark 2 on curvature-operator norms](https://www.numdam.org/item/10.1007/s10240-003-0017-z.pdf#page=3)

Write \(A_g\) for the unprojected Hessian operator identified with the fixed round pairing, so \((A_g b,d)_0=D^2E_+(g)[b,d]\). Each local component of \(W_g^+\) is affine in second derivatives of \(g\), with leading coefficients depending on \(g\) pointwise. In the mixed second variation of \(E_+(g)=\int |W_g^+|_{\rm HS}^2\,dV_g\), only \(2\langle DW_g^+[b],DW_g^+[d]\rangle_{\rm HS}\,dV_g\) has four derivatives distributed between the variations. Terms differentiating the density or the pointwise pairing have at most two such derivatives, as does the term involving \(D^2W_g^+[b,d]\). The lower-order pieces of \(DW_g^+\) likewise give at most three derivatives in the product. Integration by parts thus gives the fourth-order symbol
\[
 \sigma_4(A_g)=2\mathcal R_g\, C_g(\xi)^{*g}C_g(\xi),\qquad
 (\mathcal R_g u)_{ij}
 =\rho (g_0)_{ik}(g_0)_{j\ell}g^{km}g^{\ell n}u_{mn},
 \quad \rho=\frac{dV_g}{dV_{g_0}} .
\]
Here \({}^{*g}\) uses the live pointwise \(g\)-pairings, and \(\mathcal R_g\) converts the live tensor and density pairings via \(\langle\mathcal R_g u,d\rangle_0\,dV_{g_0}=\langle u,d\rangle_g\,dV_g\). The adjoint composite at the frozen input sends \(a\) to \(q^4a/16\): for every \(b\), its pairing with \(b\) is \(q^4\langle B_a,(B_b)_0\rangle_{\rm HS}/16=q^4\langle a,b\rangle_g/16\). The fixed round Riesz map sends \(a\) to \(\rho a\) because the \(3,4\) metric entries remain one. In the round coframe \(\rho=\sqrt{(1+\epsilon)(1-\epsilon)}\).

## Both TT projections and the round check

The fixed projector \(P_0\) has order zero and symbol \(p_0\), the round orthogonal projection onto \(\{b:\operatorname{tr}_0b=0,\ b(\xi^{\sharp_0},\cdot)=0\}\). Indeed, on pointwise trace-free tensors, write \(K_0\) for the trace-free symmetrized round gradient on one-forms. Its adjoint is the round divergence up to sign. The symbol \(v\mapsto i(\xi\odot v)_0\) is injective for \(\xi\ne0\), as seen from the mixed and diagonal entries in a coframe with first covector proportional to \(\xi\). The inverse of \(K_0^*K_0\) on the orthogonal complement of its finite-dimensional kernel has order \(-2\). The formula \(I-K_0(K_0^*K_0)^\dagger K_0^*\) on trace-free tensors, composed on the right with pointwise trace removal, gives the stated projector and symbol.

Since the slice is affine and \(P_0\) is fixed, extension of \(DF\) by zero on the round orthogonal complement of \(T\) gives \(P_0 A_g P_0\). At \((p,\xi)\), the input projection yields \(p_0a=a\). After the live adjoint and fixed Riesz conversion the output is already proportional to \(a\), so the output projection also fixes it. The result is \(c(\epsilon)=\rho q^4/8\).

At zero, \(q=\rho=1\) and the coefficient is \(1/8\), agreeing with the principal part of the native \(H=(L+2)(L+4)/8\), \(L=\nabla^*\nabla\). As a separate normalization check, Gursky–Viaclovsky's Eq. (3.41) applies to TT variations at an Einstein background. For \(n=4\) the volume normalization in Eq. (1.3) is identically one. Substitution of \(\tau=-1/3\), \(R=12\), and \(\Delta_L=-L-8\) from their unit-sphere convention in §7.1 gives the Hessian \((L+2)(L+4)/2\) for \(\mathcal F_{-1/3}\). Their Gauss–Bonnet formula at Eq. (1.1) yields \(\mathcal W=2\mathcal F_{-1/3}+32\pi^2\chi(S^4)\), and the constant signature zero and four-index norm convention give \(\mathcal W=8E_+\). This recovers the factor \(1/8\). [Series 1, \(\texttt{thm:metric-Hessian-factorization}\)](../../../../../investigations-1/01_chiral_metric_evolution/manuscript/chiral_curvature_and_metric_evolution.tex) · [Gursky–Viaclovsky, arXiv:1105.4648v2, Eqs. (1.1)–(1.3), (3.41) and §7.1, passages checked remotely on 4 December 2026](https://arxiv.org/html/1105.4648v2)

## Residual order and open estimate

Differentiating \(c(\epsilon)\) at zero gives \(c'(0)=-1/4\), since \(\rho'(0)=0\). At the prescribed \(\epsilon=10^{-3}\), \(\sqrt{1-\epsilon^2}<1<(1+\epsilon)^2\) gives the strict sign of the exact residual. At frequency covector \(N\xi\), the residual symbol acts on the prescribed polarization by \(N^4(c(\epsilon)-1/8)\). Its spatial order is four, giving a predicted two-power excess for a localized test from \(H^8(T)\) to \(H^6(T)\). E01b owns the exactly TT packet construction and norm comparison.

The first nonlinear implication still open is a local positive-metric Cauchy theory in the same marked affine chart at \(H^8(T)\times H^6(T)\). An estimate using the live Hessian would need coercivity on the fixed TT variables together with control of the time variation, projection and commutator terms at that regularity. The computation here is one symbolic test on the standard marked sphere. [Branch plan](../../research-plan/PLAN.md)
