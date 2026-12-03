# SP4-ACG E14 · Replay of product frequency and three changes of the partner

2 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. Checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The [E14 request](../research-progress/handoffs/B06_E13_E14_CHANGE_COUNTS_20261202.md) has Git blob `f27902924e09d3fdef54e5d55e0c5cd5da003b5e` and [B06 schedules](../notes/B06_SCHEDULES.md) has blob `c3dce0f1aff30e9c74e29621869a99d48d8fa440`. The lead selected Astra/ultra and the request specifies Sol/ultra for bounded helpers. This helper inherits the session configuration. The independently served variant, effort and tier are unavailable.

The fixed inputs are the [ordered graph](../research-overview/OVERVIEW.md), the [normalized E01 witness](../notes/E01_COUNT.md), the [signed move model in E02](../notes/E02_RETURN.md), and the [literal exit endpoints in B05](../notes/B05_LITERAL_PARTNER.md). This replay uses their stated conventions and derives the frequency counting, spacing inequality, and three-partner-change equations directly. The [E13 return](E12_IMPASSE.md#e13--exactly-three-partner-products-still-force-linear-cost) at blob `8a5985174d580375fe1efece25652373f112d2ec` was compared after that derivation.

**Verdict.** Both B06 schedule bounds and the E13 linear obstruction replay. Using the restored partner's zero quasimorphism value in the last partner product gives \(|f(k)|\le Dm\) for the three-change class. This applies also when the original path multiplies \(H\) exactly three times and restores it. In the unrestricted reduced exit, \(r(k)\ge\log_2(1+|f(k)|/D)\), so the original distance and the unrestricted reduced exit distance have the same order as \(|k|\to\infty\).

## Product frequency

Write \(W=[H,y]\), \(V_k=xW^k\), and \(f(k)=\phi(V_k)\), with \(D=D(\phi)\in[2,4]\). The E01 values are \(\phi(x)=\phi(y)=\phi(H)=0\) and

\[
 f(k)=
 \begin{cases}
 k & k\ge0,\\
 -\max(-k-2,0) & k<0 .
 \end{cases}
\]

Use \(\eta=\phi\) on a path \((H,x)\to(H,V_k)\) and \(\eta=\phi-f(k)\operatorname{exp}_x\) on a path \((y,V_k)\to(H,V_k)\). In the latter case the \(x\)-exponents of \(y,V_k,H\) are \(0,1,1\), so the two starting values are zero and the terminal first value is \(-f(k)\). In both cases the defect remains \(D\), and the terminal maximum absolute value is \(|f(k)|\).

For the current words put \(p_i=1+|\eta(r_i)|/D\). Each free move preserves these quantities by homogeneity and conjugacy invariance. An updated coordinate satisfies \(p'_i\le p_i+p_j\) because the absolute product value is at most \(|\eta(r_i)|+|\eta(r_j)|+D\). This includes every donor sign and basing. Fix a slot changed exactly \(t\) times along a path of cost \(m\). The \(t\) isolated changes of this slot separate \(t+1\) runs of other-slot products of lengths \(\ell_0,\ldots,\ell_t\), with \(\sum\ell_j=m-t\). During a run the fixed coordinate stays constant, so the maximum of the two coordinates grows by at most a factor \(1+\ell_j\). Each separating change contributes a factor at most two. Starting with the two coordinates equal to one gives

\[
 1+\frac{|f(k)|}{D}
 \le 2^t\prod_{j=0}^t(1+\ell_j)
 \le 2^t\left(\frac{m+1}{t+1}\right)^{t+1}.
\]

The second inequality uses \(\sum(1+\ell_j)=m+1\). Empty runs contribute one. At \((m,t)=(0,0)\) the right side is one, at \(t=0\) it is \(m+1\), and at \(t=m\) it is \(2^m\). This gives the stated count without a shift at either end. A cap \(t\le t_0\) gives the weaker upper bound \(2^{t_0}(m+1)^{t_0+1}\) on the right, hence \(m=\Omega((1+|k|)^{1/(t_0+1)})\) for both signs at infinity.

Taking either \(t=m\) or the direct per-product factor of two on the exit gives

\[
 r(k)\ge\log_2\left(1+\frac{|f(k)|}{D}\right).
\]

In particular \(r(k)=\Omega(\log(1+|k|))\) as \(|k|\to\infty\) in either sign. The replayed B05 comparison \(d(k)=\Theta(r(k)+\log(1+|k|))\) therefore gives \(d(k)=\Theta(r(k))\) in this limit. [B05 comparison replay](E11_LITERAL.md#comparison-and-small-controls)

For the logarithmic regime put \(L=\log(1+|k|)\). If \(m\le A L+B\), then \((m+1)/L\) is bounded above by a constant \(C>0\) for large \(|k|\). For any sequence along which \(t/L\to0\), set \(s=(t+1)/L\). After taking logs and dividing by \(L\), the right side of the frequency bound is bounded by \((t/L)\log 2+s\log(C/s)\), which tends to zero, since \(s\log(1/s)\to0\). The left-side log divided by \(L\) tends to one as \(|f(k)|/|k|\to1\) in either sign. If there were no uniform positive lower bound on \(t/L\) for the given \(A,B\) at sufficiently large \(|k|\), such a sequence would exist. This proves the \(\Omega_{A,B}(\log(1+|k|))\) assertion separately for either slot, including when the paths are reduced exits.

## Spacing of the literal restored tuples

For a path \((H,V_i)\to(H,V_j)\), use \(\theta=\phi-f(i)(\operatorname{exp}_x+\operatorname{exp}_y)\). The homomorphism in parentheses is zero on \(H\) and one on each \(V_\ell\), since \(W\) is a commutator. The initial maximum absolute \(\theta\)-value is zero and the terminal value is \(|f(j)-f(i)|\). Iterating the one-product inequality with \(M_{a+1}\le2M_a+D\), and allowing arbitrary free moves, gives

\[
 \log_2\left(1+\frac{|f(j)-f(i)|}{D}\right)\le s(i,j)\le2|j-i|.
\]

Here \(s(i,j)\) is the minimum product count, and the upper bound appends the held-\(H\) factors \(H\) and \(yH^{-1}y^{-1}\) for \(W\) or their inverses in reverse order for \(W^{-1}\). At \(j=2i\), \(f(2i)-f(i)=i\) for \(i>0\) and for \(i\le-2\). The bound grows with \(|i|\), ruling out a uniform finite number of products even with freely varying conjugators and word choices for each input. The exceptional negative input \(i=-1\) has zero witness gap. Any path visiting all literal tuples at \(1,2,4,\ldots,2^n\) in that order has cost at least \(\sum_{a=0}^{n-1}\log_2(1+2^a/D)=\Omega(n^2)\). The same estimate starts at \(-2\) on the negative dyadic sequence. The estimate concerns the stipulated visits to restored tuples.

## Three partner products

Read exponent rows in the ordered basis \((u,v)=(\operatorname{ab}(y),\operatorname{ab}(V_k))\). The literal target rows for the exit are \((v-u,v)\). Normalize orientations at all charged moves as in E02, so each product acts on rows by one signed addition of determinant one. The final signed rows have the form \((\tau(u-v),\tau v)\), \(\tau=\pm1\), since the two literal target rows have determinant \(-1\) in the source basis. Write the chronological schedule using \(A_z\colon A\leftarrow A+zB\) for the net addition in a first-slot block and \(B_\epsilon\colon B\leftarrow B+\epsilon A\) for a second-slot product. Its form is

\[
 A_\alpha,\quad B_p,\quad A_b,\quad B_q,\quad A_c,\quad B_r,\quad A_\delta,
 \qquad p,q,r\in\{1,-1\}.
\]

The four \(A\)-blocks are allowed to be empty. Let their actual lengths be \(\ell_0,\ldots,\ell_3\). Put \(M=1+pb\) and \(N=p+qM\). The \(u\)-coefficients of the two rows evolve from \((1,0)\) to \((1,p)\) after \(B_p\), then to \((M,N)\) after \(B_q\), then to \((M+cN,N+r(M+cN))\) after \(B_r\). The last \(A\)-run cannot change the second row, whose terminal \(u\)-coefficient is zero. Hence \(M+cN=\tau\), \(N=-r\tau\), and

\[
 |b|\le3,\qquad 1+qc=\frac{p+q\tau}{N},\qquad |1+qc|\le2,\qquad |c|\le3.
\]

For \(G=b+c(1+qb)\), expanding \(M+cN\) gives \(\tau=1+pG+qc\), whence \(|G|\le3\). Before the final block the first row is \(\tau u+(\alpha\tau+G)v\). The second row is \(\tau v\) by its prescribed terminal row, so the full first-row condition is \(\alpha+\delta=-1-G/\tau\). The exterior net coefficients may individually be large.

Continue with \(\eta=\phi-f(k)\operatorname{exp}_x\). With the signs normalized as for the rows, its column evolves by the same additions with one scalar error of magnitude at most \(D\) in the edited coordinate at each step. Denote the three errors of the second-slot products by \(d_1,d_2,d_3\). Let \(E_j\) be the sum of first-slot scalar errors in block \(j\), where \(|E_j|\le D\ell_j\). The error sum in a block needs no intermediate amplification because all additions in it preserve the other coordinate, regardless of their signs. The initial column is zero. Direct propagation through \(A_c\) gives the first-slot value

\[
 \tau E_0+Gd_1+(1+qc)E_1+cd_2+E_2.
\]

Indeed the coefficients before \(A_c\) of \(d_1,E_1\) in the two slots are \((b,1+qb)\) and \((1,q)\), respectively. After \(B_r\), the second-slot value is zero since that slot already has its final signed conjugacy class. The last block therefore adds just \(E_3\) to the first-slot value. This removes any dependence on the possibly large \(\delta\), and \(d_3\) does not enter the resulting first-slot formula. Taking absolute values yields

\[
 |f(k)|\le
 D(\ell_0+2\ell_1+\ell_2+\ell_3+6)
 \le 3Dm,
 \qquad m=3+\sum_{j=0}^3\ell_j.
\]

This coefficient calculation verifies the \(3Dm\) variant, as well as the \(128Dm\) bound obtained by E13 using maximum norms. One can sharpen the bound by eliminating the first-slot value immediately before \(B_r\). In that product the final second-slot value is zero, so the first-slot value before and after the product equals \(-r\) times the sum of the previous second-slot value and \(d_3\). The second-slot value before \(B_r\) equals its value immediately after \(B_q\), namely

\[
 N E_0+(1+qb)d_1+qE_1+d_2.
\]

The identity \(1+qb=p(N-q)\) bounds the coefficient of \(d_1\) by two. Also \(M=(N-p)/q\) is even, and \(c=(\tau-M)/N\) is odd. In particular the corresponding block has length \(\ell_2\ge1\). Adding the final error \(E_3\) gives

\[
 |f(k)|\le D(\ell_0+\ell_1+\ell_3+4)\le Dm .
\]

This proof uses the prescribed signed rows and the restored zero \(\eta\)-value on the second slot. It allows arbitrary based intermediate words and both choices of sign in each of the three products. For the exit \((y,V_k)\to(H,V_k)\) the bound is at least \(k/4\) on the cost when \(k\ge0\) and at least \(\max(-k-2,0)/4\) when \(k<0\). Together with the zero- and two-change bounds and the impossibility of one change, it forces a sublinear family of exits to change the partner at least four times eventually. [Zero, one and two partner changes](E11_LITERAL.md#bounds-on-restricted-exits)

For the original path \((H,x)\to(H,V_k)\), suppose \(H\) is multiplied exactly three times. Use \(A\) for the power slot and \(B\) for the \(H\)-slot in the proof. In the ordered source row basis \((u,v)=(\operatorname{ab}(x),\operatorname{ab}(H))\) the signed terminal rows are \((\tau u,\tau v)\). This gives the same equations \(M+cN=\tau,\ N=-r\tau\). The first-row constraint becomes \(\alpha+\delta=-G/\tau\). The error estimates depend only on the unchanged middle equations and the quasimorphism values. With \(\eta=\phi\), the two starting values and the restored \(H\)-value vanish, and the terminal power value has absolute value \(|f(k)|\). Hence the same \(Dm\) bound holds. The slot labels change within the calculation. The path retains the fixed slot order.

## Controls

For \(0,\pm1,\pm2,\pm3,+4\) the exact original distances are \(2|k|\). The frequency right-hand side is at least \(m+1\) for every \(0\le t\le m\), since \(2^t\ge t+1\) and \((m+1)/(t+1)\ge1\). At the exact distances \(m=2|k|\) this is at least \(1+|f(k)|/D\). The spacing bound with \(i=0\) is also consistent, since \(|f(k)|\le |k|\le (2^m-1)D\), with equality at zero. The exact distances are for the original graph. In both applications of the three-change lower bound the left side vanishes at zero and is at most four at the other controls. Every path in either three-change class has \(Dm\ge6\), so the estimates are compatible with all eight controls. [ACP controls](../../continuation-notes/CLOSING_SIX_PRODUCTS_20261202.md) · [ACS fourth-power handoff](../../02_six_product_paths/research-progress/handoffs/TO_ACP_FOURTH_POWER_20261202.md)
