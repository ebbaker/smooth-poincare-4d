# E02g return · Critical scalar weights and local spinor compactness

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. E02g revision 1, a fixed execution check under Master-3 B23 / SP4-NMS B02. Scientific input and checkout `4181028aab6d`. Issued helper configuration gpt-6.2-sol/ultra. Independently observed serving model and effort unavailable. [Issued check](16_ISSUE_E02_WEIGHTS_AND_P9_CAP.md) · [Sole register](../REGISTER.md) · [Conformal selection input](../../notes/04_B02_DIRICHLET_SELECTION.md)

The scalar lemma and local spinor transfer hold as issued. A positive volume overlap controls the additive constant in \(\log a_j\), supplying the initial inverse moment. With vanishing twistor defect, regular-region spinor mass gives a nonzero local twistor in the smooth representative.

## Critical scalar weights

Let \(M\) be closed, connected, oriented and smooth of dimension four, with smooth Riemannian \(b_j\to b\) in \(C^2(M)\) and \(b\) smooth positive definite. Let \(a_j>0\) be smooth, \(g_j=a_j^2b_j\), and write \(dV_j=dV_{b_j}\), \(R_j=R_{b_j}\) and \(\Delta_j=\operatorname{div}_{b_j}\nabla\). Assume
\[
 L_{b_j}=-6\Delta_j+R_j,\qquad
 q_j=L_{b_j}a_j/a_j,\qquad
 \int_M a_j^4\,dV_j=V=8\pi^2/3,\qquad
 \liminf_j\int_M a_j^2\,dV_j>0,\qquad
 \sup_j\|q_j\|_{L^2(b_j)}<\infty.
\]
Use \(\|\cdot\|_{p,j}\) for background \(L^p(b_j)\) norms. Along a subsequence \(q_j^2dV_j\rightharpoonup\mu\) and \(a_j^4dV_j\rightharpoonup\nu\) weakly as finite measures. There is a finite set \(S\) determined by atoms of \(\mu\), with
\[
 \sup_j\big(\|a_j\|_{L^{64}(K,b_j)}+\|a_j^{-1}\|_{L^{64}(K,b_j)}\big)<\infty
 \quad\text{for each compact } K\subset M\setminus S.
\]
All the background metrics have uniformly comparable densities, Poincaré inequalities and Sobolev inequalities by \(C^2\) convergence on the fixed compact manifold.

### Logarithmic estimate and the initial inverse moment

Write \(w_j=\log a_j\). The equation is
\[
 -6\Delta_jw_j=q_j-R_j+6|dw_j|_{b_j}^2 .
\]
For a smooth cutoff \(\eta\), multiply by \(\eta^2\), integrate and use \(2uv\le \tfrac12u^2+2v^2\) on the cutoff cross term. This gives
\[
 \int_M\eta^2|dw_j|^2\,dV_j
 \le 4\int_M|d\eta|^2\,dV_j+\tfrac13\int_M\eta^2|q_j-R_j|\,dV_j.
 \tag{1}
\]
Integration of the equation on the closed manifold also gives the exact identity \(6\int |dw_j|^2\,dV_j=\int(R_j-q_j)\,dV_j\). Thus \(\|dw_j\|_{2,j}\) is bounded. Connectedness and the uniform Poincaré inequality give \(\|w_j-\bar w_j\|_{2,j}\le C\), where \(\bar w_j\) is the \(dV_j\)-mean.

If \(W_j=\int_M dV_j\), Jensen gives \(\bar w_j\le\tfrac14\log(V/W_j)\). To bound it below, choose \(I>0\) with \(\int a_j^2\,dV_j\ge I\) for all large \(j\), and choose \(d>0\) with \(d^2\sup_jW_j\le I/2\). On \(E_j=\{a_j\ge d\}\),
\[
 I/2\le \int_{E_j}a_j^2\,dV_j\le V^{1/2}\operatorname{Vol}_{b_j}(E_j)^{1/2}.
\]
Since \(w_j\ge\log d\) on \(E_j\), the centered \(L^2\) bound and \(\operatorname{Vol}_{b_j}(E_j)\ge I^2/(4V)\) give
\[
 (\log d-\bar w_j)_+\le 2V^{1/2}C/I .
\]
Each fixed coordinate cube in a finite covering therefore has uniformly bounded Euclidean mean of \(w_j\), by comparison of densities and the global \(L^2\) bound on \(w_j\).

For a coordinate cube \(Q\) of side \(\ell\) with its double \(2Q\) inside a fixed relatively compact chart, take \(\eta=1\) on \(Q\), supported in \(2Q\), with \(|d\eta|=O(\ell^{-1})\). In dimension four the first term of (1) is \(O(\ell^2)\), and the second is \(O(\ell^2)\) by the uniform \(L^2\) bound. Euclidean cube Poincaré and Cauchy–Schwarz give
\[
 \fint_Q |w_j-(w_j)_Q|\,dx
 \le C\ell\left(\fint_Q|\partial w_j|^2\,dx\right)^{1/2}\le B .
\]
Take finitely many coordinate cubes \(Q_0\) covering \(M\) whose doubles lie in their charts. The doubles of all subcubes of each \(Q_0\) lie in \(2Q_0\). Fix a single finite \(B\ge1\) for this cover, all subcubes and every \(j\).

The John–Nirenberg exponential estimate on each \(Q_0\) gives a uniform integral of \(\exp(\alpha |w_j-(w_j)_{Q_0}|)\) for some \(\alpha>0\). The cube estimate needed here follows directly by stopping on maximal dyadic subcubes of a parent cube \(Q\) where the mean of \(|w_j-(w_j)_Q|\) exceeds \(2B\). The selected cubes have total measure at most \(|Q|/2\). The preceding dyadic scales bound the difference of the parent mean and each selected mean by \(2^4\cdot 2B=32B\). Repeat inside each selected cube with its own mean. Dyadic differentiation bounds the oscillation by \(2B\) where the procedure stops. After \(k\) stages, the set with oscillation relative to the initial mean exceeding \(32Bk\) has measure at most \(2^{-k}|Q_0|\). Summing the exponential moment works with \(\alpha=(\log 2)/(64B)\). The original reference is F. John and L. Nirenberg, *On functions of bounded mean oscillation*, Comm. Pure Appl. Math. 14 (1961), 415–426. The publisher record was verified on 4 December 2026. The full original text was unavailable through that record, and the argument above verifies the required cube estimate directly. [Original publication](https://doi.org/10.1002/cpa.3160140317)

The bounds on the fixed cube means and the finite cover now give \(\sup_j\int_M a_j^{-\alpha}\,dV_j<\infty\). Choose an integer \(m\ge0\) with \(2^{-m}\le\alpha\). The inverse iteration starts with the uniformly bounded moment \(\int a_j^{-2^{-m}}\,dV_j\).

### A finite two-sided iteration

Fix a uniform Sobolev constant \(T\) with
\[
 \|z\|_{4,j}^2\le T\left(\|dz\|_{2,j}^2+\|z\|_{2,j}^2\right)
\]
for smooth \(z\) on \(M\). Define \(\epsilon_*=(12T)^{-1}\) and
\[
 S=\{x\in M:\mu(\{x\})\ge(\epsilon_*/2)^2\}.
\]
This set is finite. For \(x\notin S\), take a relatively compact coordinate cube \(U\ni x\) small enough that \(\mu(\overline U)<(\epsilon_*/2)^2\) and \(\sup_j\|R_j\|_{L^2(U,b_j)}\le\epsilon_*/2\). The closed-set bound for measure convergence gives \(\|q_j-R_j\|_{L^2(U,b_j)}\le\epsilon_*\) for all large \(j\).

Test \(-6\Delta_j a_j=(q_j-R_j)a_j\) with \(\eta^2a_j^{p-1}\), where \(\eta\in C_c^\infty(U)\) and \(p\in\mathbb R\setminus\{0,1\}\). Set \(u=a_j^{p/2}\). Integration by parts gives
\[
 \frac{24(p-1)}{p^2}\int \eta^2 |du|^2\,dV_j+
 \frac{24}{p}\int \eta u\langle d\eta,du\rangle\,dV_j
 =\int(q_j-R_j)(\eta u)^2\,dV_j .
\]
Use the absolute value of the first coefficient, then Young's inequality on the cross term and \(|d(\eta u)|^2\le2\eta^2|du|^2+2u^2|d\eta|^2\). The result for either sign of \(p\) is
\[
 \|d(\eta u)\|_{2,j}^2
 \le
 \frac{p^2}{6|p-1|}\|q_j-R_j\|_{L^2(U,b_j)}\|\eta u\|_{4,j}^2
 +2\left(1+\frac{p^2}{(p-1)^2}\right)\int u^2 |d\eta|^2\,dV_j.
 \tag{2}
\]
The positive input exponents are \(4,8,16,32\). The negative input exponents are \(-2^{-m},-2^{-m+1},\ldots,-32\). In both lists \(p^2/(6|p-1|)<6\), so the first term in (2) costs at most one half of the left-hand Sobolev norm after multiplication by \(T\). If \(\eta=1\) on a smaller cube \(U'\Subset U\), absorption gives
\[
 \left(\int_{U'} a_j^{2p}\,dV_j\right)^{1/2}
 \le C_{p,\eta,T}\int_{U} a_j^p\,dV_j .
\]
Use a finite chain of nested cubes around \(x\). The fixed volume supplies the \(p=4\) input and the logarithmic estimate supplies the first negative input. For the last step \(p=\pm32\) gives the respective exponent \(\pm64\). A finite covering gives the claimed estimate on \(K\), with finitely many early \(j\) absorbed into its bound by smooth positivity.

Testing the scalar equation with \(a_j\) also gives \(6\|da_j\|_{2,j}^2\le\|q_j-R_j\|_{2,j}\|a_j\|_{4,j}^2\). Along a subsequence \(a_j\to a\) strongly in \(L^2(M,b)\) and almost everywhere. The local inverse bound and Fatou give \(a>0\) almost everywhere. The two local \(L^{64}\) bounds and almost-everywhere convergence give \(a_j^{\pm1}\to a^{\pm1}\) strongly in \(L^s_{\mathrm{loc}}\) for \(1\le s<64\). In particular \(\nu|_{M\setminus S}=a^4dV_b\), and \(a_j^5\to a^5\), \(a_j^3\to a^3\) strongly in \(L^5_{\mathrm{loc}}\), using \(s=25,15\), respectively.

## Spinor transfer

Fix a spin structure for this part and the NMS positive chirality, with self-dual two-forms acting on \(S^+\) and \(c(X)^2=-|X|^2\). Let \(\psi_j\) be smooth positive half-spinors with \(\|\psi_j\|_{2,g_j}=1\), and let \(F_j=\frac12\|P_{g_j}\psi_j\|_{2,g_j}^2\to0\). Put \(\psi_j=a_j^{1/2}\beta_{a_j}v_j\), with \(\beta_{a_j}\) the fiberwise unitary spin map induced by \(e_i\mapsto a_j^{-1}e_i\). The conformal spin connection in this rescaled frame has the scalar term \(-\tfrac12e_i(\log a_j)v_j\), canceled by differentiating \(a_j^{1/2}\). The other conformal connection term is a tuple proportional to \(c_{b_j}(e_i)c_{b_j}(\nabla\log a_j)v_j\), in the image of the adjoint of Clifford contraction. Projecting the derivative onto the kernel of contraction removes it. Thus in aligned orthonormal frames the projected derivative has factor \(a_j^{-1/2}\), whereas the spinor has factor \(a_j^{1/2}\). With \(dV_{g_j}=a_j^4dV_j\) this gives
\[
 \int_M a_j^5|v_j|^2\,dV_j=1,\qquad
 \int_M a_j^3|P_{b_j}v_j|^2\,dV_j=2F_j .
\]
[NMS conformal transport](../../manuscript/normalized_metric_spinor.tex#L107) · [Friedrich, §1, conformal covariance of the twistor kernel](https://dml.cz/bitstream/handle/10338.dmlcz/701462/WSGP_09-1989-1_7.pdf#page=3)

On each relatively compact region off \(S\), the identity \(1/(8/5)=1/2+1/8\) and Hölder give, with the unweighted norms on that region,
\[
 \|v_j\|_{8/5,j}\le \|a_j^{-1}\|_{20,j}^{5/2},\qquad
 \|P_{b_j}v_j\|_{8/5,j}\le (2F_j)^{1/2}\|a_j^{-1}\|_{12,j}^{3/2}.
\]
These bounds use the inverse moments at exponents \(20\) and \(12\). The second norm tends to zero.

Compare \(v_j\) with the \(b\)-spin bundle in aligned \(b,b_j\) orthonormal frames via \((b^{-1}b_j)^{-1/2}\), including the cotangent slot in the target. The compared operators tend to \(P_b\) in \(W^{1,8/5}\to L^{8/5}\) norm on fixed regions. Indeed the principal coefficients depend smoothly on the frame matrices and the remaining coefficients on their first derivatives and the background connections. The symbol of \(P_b\) is \(\Pi(\xi\otimes\cdot)\), where \(\Pi\) projects onto the kernel of Clifford contraction. Its squared norm on a spinor \(v\) is \(\tfrac34|\xi|^2|v|^2\), since Clifford contraction composed with its adjoint is \(4\,\mathrm{Id}\). The elliptic operator \(P_b^*P_b\) therefore gives a left parametrix of order \(-1\) for \(P_b\). Its \(L^p\) estimates give \(\|z\|_{W^{1,p}}\le C_p(\|P_bz\|_p+\|z\|_p)\) for \(1<p<\infty\). Apply this to a cutoff times \(v_j\) and absorb the compared operator difference. The commutator with a fixed cutoff is zeroth order with uniformly bounded coefficients. The local \(L^{8/5}\) bounds above now give a local \(W^{1,8/5}\) bound. [Taylor, §§0.4, 0.11–0.12, elliptic parametrices and \(L^p\) bounds](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/NLIN.pdf#page=14)

In four dimensions the Sobolev exponent for \(W^{1,8/5}\) is \(8/3\). Rellich compactness at \(5/2<8/3\) and diagonal extraction give a weak \(W^{1,8/5}_{\mathrm{loc}}\) and strong \(L^{5/2}_{\mathrm{loc}}\) limit \(v\) on \(M\setminus S\). The operator comparison and vanishing local residual give \(P_bv=0\) distributionally there, and smooth elliptic regularity for \(P_b^*P_b\) gives a smooth positive half-spinor there.

For \(k=3,5\), strong \(L^{5/2}_{\mathrm{loc}}\) of \(v_j\) gives strong \(L^{5/4}_{\mathrm{loc}}\) of \(|v_j|^2\), and strong \(L^5_{\mathrm{loc}}\) of \(a_j^k\) gives
\[
 a_j^k |v_j|^2\frac{dV_j}{dV_b}\longrightarrow a^k|v|^2
 \quad\text{in }L^1_{\mathrm{loc}}(M\setminus S,b).
\]
Thus physical spinor mass on any fixed compact subset of \(M\setminus S\), or tested against a bounded function supported there, converges to the corresponding integral of \(a^5|v|^2\). If a fixed smooth cutoff \(\zeta\) has \(d\zeta\) supported away from \(S\), its product-rule error is
\[
 \int_M|\Pi_{g_j}(d\zeta\otimes\psi_j)|^2\,dV_{g_j}
 =\tfrac34\int_M |d\zeta|_{b_j}^2a_j^3|v_j|^2\,dV_j
 \longrightarrow
 \tfrac34\int_M |d\zeta|_b^2a^3|v|^2\,dV_b .
\]
The integral on the right is over the regular region. Because \(\|\zeta P_{g_j}\psi_j\|_{2,g_j}\to0\), the squared twistor defect \(\|P_{g_j}(\zeta\psi_j)\|_{2,g_j}^2\) has the same limit. If the weak limit of the unit spinor mass measures is supported on \(S\), the last limit is zero for every such cutoff. If a fixed compact off \(S\) retains positive mass along the selected subsequence, \(v\) is nonzero there in the sense of positive \(a^5|v|^2\)-integral.

## Round dilation in the fixed marking

Take the unit round \(b\) on \(S^4\), its stereographic coordinate \(x\) centered at \(p\), and the pullback of \(b\) by \(x\mapsto x/r\), \(r\downarrow0\). Then
\[
 a_r(x)=\frac{r(1+|x|^2)}{r^2+|x|^2},\qquad
 q_r=12a_r^2,\qquad
 a_r^4dV_b\rightharpoonup V\delta_p.
\]
The volume identity is exact by pullback, and \(q_r^2dV_b\rightharpoonup144V\delta_p\). In the fixed chart the \(a_r^2\,dV_b\) radial integrand is a constant times
\[
 r^2\,\frac{\rho^3}{(r^2+\rho^2)^2(1+\rho^2)^2}\,d\rho .
\]
Integrating on \((0,r),(r,1),(1,\infty)\) gives \(\int a_r^2\,dV_b=O(r^2(1+|\log r|))\to0\). On every compact set away from \(p\), including in the chart at the opposite pole, \(a_r\le C_K r\). Hence the inverse moments diverge on each such compact of positive measure. The dilation satisfies the curvature budget and fixed volume while losing precisely the global overlap used to bound the log mean below. This test is in the fixed marking. [Native round test](15_RETURN_E02_RETENTION.md#tests-in-the-native-comparisons)

The return establishes the analytic estimates after a smooth limiting background and positive overlap are given. Selection of such a sequence and retention of regular-region spinor mass remain separate premises.
