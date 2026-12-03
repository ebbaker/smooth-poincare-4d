# SP4-ACG E17 · Replay of the four-change exit test

2–3 December 2026, America/New_York (3 December UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance at checkout `fd274ac32958007de87788c1a8a3aaa609b6adc0`. The lead selected `gpt-6.2-astra`/ultra and the assigned bounded review specifies `gpt-6.2-sol`/ultra. The review ran as a separate Codex GPT-6 agent. Independently served variant, effort and tier are unavailable. Input SHA-256 prefixes are `8d7bbd89c166` (B07/E16), `f387c038e635` (freeze) and `aee4d0533711` (E14 with its final simplification). [Freeze](../research-progress/handoffs/B07_E16_E17_FOUR_CHANGES_20261202.md) · [B07/E16](../notes/B07_FOUR_CHANGES.md) · [E14](E14_CHANGE_COUNTS.md)

**Verdict.** The frozen four-change schedule has a formal quadratic first-slot value with zero final partner value. Its realization by based operations within \(J_k=\langle y,V_k\rangle\) is excluded for every \(k\ne0\), including arbitrary terminal conjugations and inversions. The remaining test is to solve the simultaneous based equations with ambient conjugators, at the prescribed signs and costs. The strengthened three-change estimate \(|f(k)|\le Dm\) also replays.

## Signed schedule and error columns

Use the literal exit \((y,V_k)\to(H,V_k)\), with $V_k=xW^k$, $H=xyxy^{-1}x^{-1}y^{-1}$ and $W=[H,y]$. In the row basis \((u,v)=(\operatorname{ab}(y),\operatorname{ab}(V_k))\) the source matrix is the identity. For \(U^z\) add \(z\) times row two to row one, and for \(L\) add row one to row two. Starting from \((u,v)\), direct additions through the chronological schedule give

| Through block | First row | Second row |
| --- | --- | --- |
| \(L\) | \(u\) | \(u+v\) |
| \(U^{-2}\) | \(-u-2v\) | \(u+v\) |
| \(L\) | \(-u-2v\) | \(-v\) |
| \(U^c\) | \(-u-(2+c)v\) | \(-v\) |
| \(L\) | \(-u-(2+c)v\) | \(-u-(3+c)v\) |
| \(U^{-2}\) | \(u+(4+c)v\) | \(-u-(3+c)v\) |
| \(L\) | \(u+(4+c)v\) | \(v\) |
| \(U^{-(5+c)}\) | \(u-v\) | \(v\) |

This is valid for all integer \(c\), including a zero net block. The ending first row is \(\operatorname{ab}(H^{-1})\), and the ending second row is \(\operatorname{ab}(V_k)\). Free terminal inversion on the first slot would restore its prescribed sign if the based first output has the class of \(H^{-1}\).

For \(f(k)=\phi(V_k)\) and \(D=D(\phi)\), use the normalized homogeneous witness \(\psi_k=\phi-f(k)\operatorname{exp}_x\). Its source values are zero and its required terminal oriented values are \((f(k),0)\). During a run of \(U\) moves the second value stays constant, so the signed first-slot errors sum without any within-block multiplier. An error \(e_A\) inserted at the first \(U^{-2}\) block exit is propagated by the suffix through the columns

$$
(1,0)^T\ \longmapsto\ (1,1)^T\ \longmapsto\ (1+c,1)^T
\ \longmapsto\ (1+c,2+c)^T\ \longmapsto\ (-3-c,2+c)^T
\ \longmapsto\ (-3-c,-1)^T\ \longmapsto\ (2,-1)^T.
$$

An error inserted at the second block exit propagates as \((1,0)^T\mapsto(1,1)^T\mapsto(-4-c,1)^T\). Thus first-slot errors with block sums \(\delta_1,\delta_2\) and every other error zero give \((2\delta_1-(4+c)\delta_2,-\delta_1+\delta_2)^T\). The restored partner value requires \(\delta_1=\delta_2\).

Take \(c=N\ge1\). Add \(N\) cancelling *row* pairs \(U,U^{-1}\) to each of the two \(-2\) blocks. With a unit same-sign scalar error on the first edge of each added pair, the block sums are both \(\delta=\pm N\), allowed by \(|e|\le D\). The total cost is \(4+2(2+2N)+N+(5+N)=6N+13\). For \(\delta=-N\) the resulting first value is \(N(N+2)\), equal to \(f(k)\) at \(k=N(N+2)\). For \(\delta=+N\) it is \(-N(N+2)\), equal to \(f(k)\) at \(k=-N(N+2)-2\). These errors are admissible for the relaxed value recurrence. For a pair of actual inverse products with matched basings the final first value equals its initial value, so the two errors would sum to zero. [Signed normalization](../notes/E02_RETURN.md) · [Witness values](../notes/E01_COUNT.md) · [Literal exit](../notes/B05_LITERAL_PARTNER.md)

## Folded graphs and the ambient conjugacy obstruction

Use \(X=x^{-1},Y=y^{-1}\). The cyclically reduced word \(w\) of \(W\) is `xyxYXyxyXYXY`. For \(k>0\), set \(c_k=V_k y\), which is an equivalent second generator of \(J_k\) in the presence of \(y\). Cancelling the final \(Yy\) leaves a reduced word of length \(12k\) with exterior letters \(x,X\). Stripping them gives a cyclically reduced cycle word \(B\) of length \(12k-2\), with exterior letters \(x,Y\). For \(k=-j<0\), use \(c_k=V_{-j}\) and strip its enclosing \(xyx,XYX\) from \(x(w^{-1})^j\). This gives a cyclically reduced \(B\) of length \(12j-5\) whose first and last letters are \(y\). Hence \(c_k=dBd^{-1}\) with stem \(d=x\) in the positive case and \(d=xyx\) in the negative case. [Reduced words and negative trim](../notes/E01_COUNT.md)

Attach a \(y\)-loop at the basepoint, a stem labelled \(d\) and a \(B\)-cycle at its end with fresh interior vertices. The incident outgoing labels at the basepoint are \(y,Y,x\). Those at the other end of the stem are \(X,x,y\) for positive \(k\) and \(X,y,Y\) for negative \(k\). All are distinct at each vertex. The remaining vertices have degree two and reduced adjacent labels. Thus the labelled graph is folded and the two basis loops read \(y\) and \(c_k\).

In this graph a reduced loop has a freely reduced label because a pair of adjacent inverse labels must backtrack on a folded edge. Cyclically reducing the loop yields an immersed closed circuit with an ambient cyclically reduced spelling. Such a circuit using any edge of the \(B\)-cycle traverses a whole cycle before it can leave it, as each interior vertex has degree two. When the circuit also uses the stem, read it from the stem endpoint to see this full traversal. A circuit avoiding the \(B\)-cycle can only read a power of \(y\). Therefore a conjugacy class meeting \(J_k\) either has cyclic length at least \(|B|\ge7\) or has a representative in \(\langle y\rangle\). The class of \(H^{\pm1}\) has cyclic length six and \(x\)-exponent \(\pm1\), excluding both alternatives. Consequently a based path with every intermediate rebase internal to \(J_k\) keeps both entries in \(J_k\) and cannot reach the required classes by any terminal free moves. The same conclusion applies to any schedule constrained to that subgroup. Any subgroup containing the three *literal* words \(y,V_k,H\) contains \(W\) and \(x=V_kW^{-k}\), hence equals \(F(x,y)\).

## Exact remaining word equations

At a given step write the two actual factors as conjugates of \(R^\alpha,D^\beta\), where \(\alpha,\beta\in\{1,-1\}\) and \(R,D\) are the oriented current receiver and donor. Choose the \(\alpha\)-power of the product as the new receiver orientation. If \(\alpha=1\), remove the receiver conjugation by overall conjugation. If \(\alpha=-1\), inversion reverses the order and then cyclic conjugation places the positive receiver first. In either case the new receiver class under ordinary conjugacy is represented by \(R\,{}^sD^{\alpha\beta}\) for some ambient \(s\). The donor can be restored freely. A run using the same donor class combines into an ordered product of signed conjugates by absorbing intermediate receiver rebasings into the later conjugators. This justifies the E16 system

$$
b_i\sim b_{i-1}\,{}^{t_i}a_{i-1},
\qquad a_i\sim a_{i-1}\prod_j {}^{s_{ij}}b_i^{e_{ij}},
\qquad b_4\sim V_k,\quad a_4\sim H^{-1},
$$

with \(a_0=y,b_0=V_k\), ordinary conjugacy in \(\sim\), and the four specified first-slot sign lists. Given such a solution, temporarily rebase each donor to the displayed multiplier, multiply on the right, and restore that donor. Apply the indicated receiver rebasing at the block boundary. For the inverse, undo the free rebasing, then multiply by the inverses of the same multipliers in reverse order, restoring each donor. Reversing the final free operations and all blocks gives literal restoration in the inverse direction as well.

The missing input is a collection of shared \(a_i,b_i\) with basings that solve all these equations for the prescribed signed lists, for an unbounded subsequence of either target sign. These basings must allow a path that leaves \(J_k\) during its intermediate operations. The folded graph excludes internal based paths even if their terminal rebasings are ambient. It supplies no obstruction to those intermediate ambient moves. [Frozen test and escalation](../research-progress/handoffs/B07_E16_E17_FOUR_CHANGES_20261202.md)

## E14 zero-value simplification

In the three-change notation of E14, \(N=-r\tau=\pm1\) and \(M+cN=\tau\). The second value immediately before the last partner product \(B_r\) is \(B_{\mathrm{pre}}=NE_0+(1+qb)d_1+qE_1+d_2\), unchanged by the preceding \(A_c\) run. Final partner value zero forces the first value at that product to equal \(-r(B_{\mathrm{pre}}+d_3)\). In the last first-slot run only its summed defect \(E_3\) contributes, since the partner value stays zero. Now \(1+qb=p(N-q)\) has magnitude at most two. With \(|E_j|\le D\ell_j\) and \(|d_i|\le D\) the result is

$$
|f(k)|\le D(\ell_0+\ell_1+\ell_3+4).
$$

Since \(M=(N-p)/q\) is even and \(\tau\) is odd, \(c=(\tau-M)/N\) is odd and \(\ell_2\ge1\). That run accounts for the extra unit, giving \(|f(k)|\le D(3+\ell_0+\ell_1+\ell_2+\ell_3)=Dm\). Both applications in E14 have the requisite initial zero values, returning partner value zero and terminal first magnitude \(|f(k)|\). [E14](E14_CHANGE_COUNTS.md#three-partner-products)
