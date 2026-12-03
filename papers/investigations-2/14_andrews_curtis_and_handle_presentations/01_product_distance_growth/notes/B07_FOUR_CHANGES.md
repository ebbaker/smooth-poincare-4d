# Four changes of \(V_k\) on the actual exit

2 December 2026, New York. For Edward B. Baker III with OpenAI Codex. Lead selected gpt-6.2-astra/ultra, independent service metadata unavailable. Working [B07 freeze](../research-progress/handoffs/B07_E16_E17_FOUR_CHANGES_20261202.md) and [B05](B05_LITERAL_PARTNER.md) on checkout fd274ac32958007de87788c1a8a3aaa609b6adc0. The second reader proposed the following signed schedule during its impasse review.

## Quadratic capacity in the error inequalities

Use \(u=\operatorname{ab}(y)\), \(v=\operatorname{ab}(V_k)=\operatorname{ab}(x)\) as ordered row coordinates, and the signed-error convention of [E02](E02_RETURN.md). With \(U\) acting on slot one and \(L\) on slot two, the successive pairs of rows in the four-change schedule are
\[
\begin{array}{c|cc}
 & A&B\\ \hline
 0 &(1,0)&(0,1)\\
 L &(1,0)&(1,1)\\
 U^{-2}&(-1,-2)&(1,1)\\
 L &(-1,-2)&(0,-1)\\
 U^c &(-1,-2-c)&(0,-1)\\
 L &(-1,-2-c)&(-1,-3-c)\\
 U^{-2}&(1,4+c)&(-1,-3-c)\\
 L &(1,4+c)&(0,1)\\
 U^{-5-c}&(1,-1)&(0,1)
\end{array}
\]
Since \(u-v=-\operatorname{ab}(H)\), the signed terminal first class must be that of \(H^{-1}\); we can invert it for free. Insert a scalar total error \(\delta_1\) into the first \(U^{-2}\) block, and \(\delta_2\) into the second. The suffix matrices send these to \((2,-1)^T\delta_1\) and \((-4-c,1)^T\delta_2\). Thus \(\delta_1=\delta_2=\delta\) gives \((-(c+2)\delta,0)\). For \(c=N\ge1\), pad each of those two blocks with \(N\) copies of the pair \(U,U^{-1}\). Take the same error of magnitude one in the first edge of each padding pair and zero elsewhere. This is admissible in the scalar defect relaxation since \(D\ge2\). It uses \(6N+13\) products. The two signs intersect the actual terminal quasimorphism values \(f(k)\) at \(k=N(N+2)\) and \(k=-N(N+2)-2\). The quasimorphism normalization here is \(\psi_k\) of B05, with terminal oriented value \(\psi_k(H^{-1})=f(k)\). Nothing ensures that an edge of an actual path realizes the requested scalar error. In particular a pair of literally inverse based moves cancels its errors.

## What a based realization must change

For \(k\ne0\), \(H\) is not conjugate, even up to inversion, into \(J_k=\langle y,V_k\rangle\). Here is a direct folded graph. For \(k>0\), multiply \(V_k\) on the right by \(y\) to remove the final \(y^{-1}\). This changes the second generator of the subgroup without changing the subgroup. The new word \(c=V_k y\) has reduced length \(12k\), starts in \(x\), and ends in \(x^{-1}\). Removing that first and last letter leaves a cyclically reduced core starting with \(x\) and ending with \(y^{-1}\), of length \(12k-2\). For \(k=-j<0\), use \(c=V_{-j}\) directly. Stripping \(xyx\) and its inverse leaves a cyclically reduced core of length \(12j-5\) starting and ending in \(y\), as [E01](E01_COUNT.md) checks. In both cases \(c=d B d^{-1}\) in reduced form, with \(d=x\) or \(xyx\).

Attach a directed \(y\)-loop at the basepoint, run the path \(d\) from that point, and attach a cycle with cyclic word \(B\) at its end using fresh interior vertices. The graph is folded: the stem starts in \(x\), the word \(d B d^{-1}\) is reduced, and \(B\) is cyclically reduced. Its based fundamental group reads exactly \(\langle y,c\rangle=J_k\). Any immersed circuit using an edge of the long cycle must traverse all its edges before leaving it. Every conjugacy class in this subgroup therefore either has a representative that is a power of \(y\), or has cyclically reduced length at least \(|B|\). Here \(|B|\ge7\) whereas \(H^{\pm1}\) has cyclic length six and nonzero \(x\)-exponent. This proves the assertion. It excludes all schedules with products and intermediate rebasings internal to \(J_k\), even allowing arbitrary final free rebasings. More generally any subgroup of \(F\) containing \(y,V_k,H\) is \(F\), since it contains \(W=[H,y]\) and \(x=V_kW^{-k}\). This last observation concerns literally based words.

The remaining four-change test has exact simultaneous equations. Let \(b_0=V_k,a_0=y\); for \(i=1,\ldots,4\), require
\[
 b_i\ \sim\ b_{i-1}\,{}^{t_i}a_{i-1},\qquad
 a_i\ \sim\ a_{i-1}\prod_j {}^{s_{ij}} b_i^{e_{ij}},\qquad
 b_4\sim V_k,\quad a_4\sim H^{-1}.
\]
Here \(\sim\) is ordinary conjugacy in \(F\), all displayed basings are unrestricted, and the four ordered sign lists have net sums \((-2,c,-2,-5-c)\). For the quadratic test choose the two padded lists and the two monotone lists just specified. At a product one may rebase both factors, then restore the donor. The signed normalization used for a receiver inverse gives the same positive receiver followed by a conjugate of the signed donor (reverse the multiplication order by cyclic conjugation). These facts prove necessity of the displayed equations and give a based forward construction and exact inverse *if solutions are supplied*. The same intermediate \(a_i,b_i\) must serve both neighboring equations. The graph calculation proves that solving inside \(J_k\) fails. A solution using ambient basings with the stated \(O(N)\) costs would give genuine sublinear compression on its specified subsequence. An exclusion for this one schedule would leave the unrestricted exit open.
