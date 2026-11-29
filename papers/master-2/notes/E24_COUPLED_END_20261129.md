# M2-E24 · Compact pole blend and corrected tail

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance, bounded E calculation on base `7088ed5`. The requested helper setting was `gpt-6.2-sol`/ultra. Exact serving variant and effort are unavailable. The input is the first marked unit coefficient \(u_1\) on the original smooth oriented Riemannian B04 pilot. The annular estimate below is for the frozen coupled trial.

| Input | SHA-256 prefix |
| --- | --- |
| [Frozen join request](../research-progress/handoffs/REQUEST_M2_COUPLED_JOIN_20261129.md) | `d7d14ec405bcdea34` |
| [B04 pole chart and metric](../../investigations-2/01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) | `d87dc4f71886074e` |
| [B08 first-column correction](B08_FIRST_COLUMN_TAIL_20261129.md) | `93d9960ab434dc30` |
| [E22 replay](../reviews/E22_FIRST_COLUMN_REPLAY_20261129.md) | `a51fa84629fddeb90` |

With \(E=\|P_h^-dA\|_{L^2(X,h)}\) as in the [B08 comparison](B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md), the compact annulus \(16\le r\le32\) contributes **less than \(31/500=0.062\)** to \(E^2\). The tail \(r\ge32\) contributes **at most \(49\pi^2/(20000\cdot32^4)<2.31\cdot10^{-8}\)**. The two squaring and integration operations are over disjoint interiors. The cap, band and other exterior contributions belong to the complementary compact region.

## Forms and physical projection

Put \(t=r^{-2}\), \(p=(x_3^2+x_4^2)/r^2\), \(w=pt\), and write
\[
U=x_1\,dx^2-x_2\,dx^1,\qquad V=x_3\,dx^4-x_4\,dx^3,\qquad
k(w)=\frac{2(1-\cos\sqrt{w})}{w},\quad
\sigma=\frac{\sin\sqrt w}{\sqrt w}.
\]
All expressions at \(w=0\) have their continuous extensions. The planar cutoff is one on the blend because \(|(X,Y)|\le r^{-1}\le1/16\). Product exponential coordinates give \(N_1\,dN_2-N_2\,dN_1=\sigma^2(y_3\,dy^4-y_4\,dy^3)\). Inversion \(y=x/r^2\) sends the angular numerators to \(r^{-4}U,r^{-4}V\), and \(D=r^{-2}[1+p(k(w)-1)]\). Consequently the actual chordal primitive is
\[
 B=\frac{L U-L\sigma^2 V}{2\sqrt2},\qquad
 L=[1+p(k(w)-1)]^{-2}.
\]
In the same chart the corrected primitive \(A_*=\lambda_{u_1}+a\) is
\[
 A_*=\frac{[1+t(1+p)/12]U+[-1+tp/12]V}{2\sqrt2}.
\]
Indeed \(d_0^*(fC)=-\iota_{\nabla f}C\), with \(f=-\log r/(24\sqrt2)+(p-1/2)/(48\sqrt2)\) and \(C=(dx^{12}+dx^{34})/\sqrt2\). Here \(\nabla p=2t((1-p)x_{34}-p x_{12})\) for the two planar projections of \(x\). This gives \(a=t[(1+p)U+pV]/(24\sqrt2)\) with the displayed signs. For \(\zeta(r)=S((r-16)/16)\) the frozen blend is \(A=(1-\zeta)B+\zeta A_*\), so
\[
dA=(1-\zeta)dB+\zeta dA_*+\zeta' dr\wedge(A_*-B).
\]
Both adjacent primitives and all their derivatives agree with the blend at the corresponding endpoints because \(S\) is flat there. The last term occurs once.

For the physical projection let \(x_{12}=r\cos\chi\,(\cos\alpha,\sin\alpha)\), \(x_{34}=r\sin\chi\,(\cos\psi,\sin\psi)\), with \(p=\sin^2\chi\). Put \(c=\cos\chi\), \(s=\sin\chi\) and \(J=\sigma^{-1}\). The coframe \((dr,r\,d\chi,rc\,d\alpha,\sigma rs\,d\psi)\) is orthonormal and positively oriented for the physical orientation, which is opposite to the raw inverted Cartesian orientation. In it \(*_h e^{02}=-e^{13}\) and \(*_h e^{03}=e^{12}\). Thus for a potential \((fU+gV)/(2\sqrt2)\), the two physical unit negative-chiral coefficients of its differential are
\[
 R_1=\frac c2\,[f+(r/2)\partial_r f+J(g+p\partial_p g)],\qquad
 R_2=\frac s2\,[J(g+(r/2)\partial_r g)+f-(1-p)\partial_p f].
\]
These formulas are on the dense open set \(0<p<1\), with the physical squared residual extending to both axes. The squared norm is \(R_1^2+R_2^2\). Angular integration after the two angle circles gives physical volume \(\sigma\,2\pi^2r^3\,dr\,dp\) for these invariant expressions.

## First-order cancellation and explicit errors

For \(B\), set \(f_B=L\), \(g_B=-L\sigma^2\). Their first-order expansions are
\[
 f_B=1+tp^2/6+\delta_f,\qquad
 g_B=-1+t(2p-p^2)/6+\delta_g .
\]
The following bounds hold throughout \(0\le p\le1,\ 0\le t\le16^{-2}\). Entries bound the indicated quantity in units of \(t^2\).
\[
\begin{array}{c|ccc}
 &|\delta| & |t\partial_t\delta| &|\partial_p\delta|\\\hline
 \delta_f &1/30&1/15&23/180\\
 \delta_g &29/180&29/90&7/15
\end{array}
\]
To derive them, write \(u=p(1-k(w))\), so \(L=(1-u)^{-2}\). The cosine series gives
\[
 |k-1+w/12|\le w^2/360,\quad
 |\partial_w(k-1+w/12)|\le w/180,\quad |k'|\le1/12,\quad 0\le1-k\le w/12 .
\]
Hence \(u\le t/12,\ |tu_t|\le t/12,\ |u_p|\le t/6\). For \(u-tp^2/12\), the bounds in the table's three columns are \(1/360,1/180,1/120\) in units of \(t^2\). Over this range the nonlinear remainder \(L-1-2u\) has absolute value at most \(4u^2\) and derivative in \(u\) at most \(8u\). Also \(L-1\le3u\) and \(|dL|\le3|du|\) componentwise. This proves the first row. Using \(\sigma^2=(1-\cos(2\sqrt w))/(2w)\), its remainder after \(1-w/3\) is bounded by \(2w^2/45\) and its \(w\)-derivative by \(4w/45\), while \(|\sigma^2-1|\le w/3\) and \(|\partial_w\sigma^2|\le1/3\). The second row follows from
\(\delta_g=-\delta_f-(\sigma^2-1+w/3)-(L-1)(\sigma^2-1)\), including the product derivatives.

The projection formula and the [E22 star bounds](../reviews/E22_FIRST_COLUMN_REPLAY_20261129.md) \(J\le6/5,\ |J-1|\le t/5,\ |J-1-w/6|\le t^2/20\) now give
\[
 (R_1,R_2)_B=\frac{tp(1-p)}4(c,-s)+\varepsilon_B,\qquad
 |\varepsilon_B|\le t^2/2 .
\]
For the first bracket the error is at most
\[
 t^2\left[\tfrac1{10}+\tfrac65(\tfrac{29}{180}+\tfrac7{15})+
                  \tfrac1{20}+\tfrac15\tfrac29\right]<t^2 .
\]
Here \(g_B+p(g_B)_p=-1+t(4p-3p^2)/6+O(t^2)\) and \((4p-3p^2)/6\le2/9\). For the second bracket it is at most \(t^2[(6/5)(29/60)+1/20+29/180]<t^2\). The factors \(c/2,s/2\) then give the vector bound. From [E22](../reviews/E22_FIRST_COLUMN_REPLAY_20261129.md), the physical residual of \(A_*\) has norm at most \(7t^2/100\).

For the joining term the large linear pieces cancel exactly:
\[
 A_*-B=\frac{(tm-\delta_f)U+(-tn-\delta_g)V}{2\sqrt2},\qquad
 m=\frac{(1-p)(1+2p)}{12},\quad n=\frac{p(3-2p)}{12}.
\]
Its physical negative coefficients are \(r\zeta'(c(tm-\delta_f),\,sJ(-tn-\delta_g))/4\). In the second coordinate the deviation from \(-tn\), inside the factor \(s\), is at most \(t^2[(6/5)(29/180)+(1/5)(3/32)]<t^2/4\). The first coordinate has \(|\delta_f|\le t^2/30\). Combining the three terms in \(dA\) yields the physical vector
\[
 (R_1,R_2)=t\left(c\left[(1-\zeta)\frac{p(1-p)}4+\frac{r\zeta'm}4\right],
             -s\left[(1-\zeta)\frac{p(1-p)}4+\frac{r\zeta'n}4\right]\right)
       +\varepsilon,\qquad
 |\varepsilon|\le (1/2+r\zeta'/16)t^2 .
\]

## Squared integration on the two regions

Let \(L_{\rm ann}\) be the two-vector on the preceding line before the remainder. Using \(\sigma\le1\) and integrating squares of polynomials in \(p\) gives
\[
 \|L_{\rm ann}\|_2^2\le 2\pi^2\int_{16}^{32}
 \left[\frac{(1-\zeta)^2}{480}+
       \frac{(1-\zeta)r\zeta'}{576}+
       \frac{31(r\zeta')^2}{69120}\right]\frac{dr}{r}.
\]
For example the square of the last term has angular coefficient
\(\int_0^1[(1-p)m^2+p n^2]\,dp/16=(1/1152)\int_0^1(1-p)^3(1+2p)^2\,dp=31/69120\).
The first and cross coefficients follow from the same integrals and \(m(p)=n(1-p)\). Substituting \(q=(r-16)/16\), the three radial integrals are
\[
 J_0=\int_0^1\frac{(1-S(q))^2}{1+q}\,dq,\qquad
 \int_0^1(1-S(q))S'(q)\,dq=\tfrac12,\qquad
 J_2=\int_0^1(1+q)S'(q)^2\,dq .
\]
The integer enclosure below gives \(J_0\le0.349281569570\), \(J_2\le2.968843551503\) and \(S'<3\). Thus \(r\zeta'\le6\), and using \(\pi<22/7\),
\[
 \|L_{\rm ann}\|_2<0.241,\qquad
 \|\varepsilon\|_2\le\tfrac78\sqrt{\tfrac{\pi^2}{2}(16^{-4}-32^{-4})}<0.0074 .
\]
The triangle inequality gives compact squared norm \(<(0.241+0.0074)^2<31/500\).
On the tail \(A=A_*\) and \(|P_h^-dA_*|_h\le(7/100)r^{-4}\), so with \(dV_h\le d^4x\) the squared integral there is at most
\(2\pi^2(7/100)^2\int_{32}^{\infty}r^{-5}\,dr=49\pi^2/(20000\cdot32^4)\).

## Integer enclosure of the cutoff

Set \(F(q)=\exp(4-1/[q(1-q)])\) on \((0,1)\) and zero at the endpoints. Then \(S'=F/\int F\) and \(0\le F\le1\). Use \(N=1024\) cells and \(M=10^{12}\) density units. At \(q_j=j/N\) with \(0<j<N\), put \(z_j=[N^2-4j(N-j)]/[j(N-j)]\). For \(z_j\ge16\) use lower unit count zero and upper count \(\lceil M/2^{16}\rceil\). For \(z_j<16\), put \(P_k(y)=\sum_{i=0}^k(-y)^i/i!\) and use
\[
 \ell_j=\lfloor M P_{13}(z_j/16)^{16}\rfloor,\qquad
 h_j=\lceil M P_{14}(z_j/16)^{16}\rceil .
\]
These are rational operations using positive alternating-series bounds on \(e^{-z_j/16}\). Use zero for both counts at the endpoints. By monotonicity outward from \(q=1/2\), use the lower count from the farther endpoint and the upper count from the nearer endpoint of each cell. Call the resulting counts \(l_j,u_j\) on \([j/N,(j+1)/N]\), with \(j=0,\ldots,N-1\), and put \(I_-=\sum l_j\), \(I_+=\sum u_j\), \(C_j=\sum_{i<j}l_i\). The integer sums give
\[
 I_-=392028877641422,\quad I_+=394030525591656,\quad
 \sum u_j^2=297051818230605023030308784 .
\]
On cell \(j\), \(S(q)\ge C_j/I_+\) and \(1/(1+q)\le N/(N+j)\). Symmetry in \(q\) gives \(J_2=(3/2)\int F^2/(\int F)^2\). With ceilings taken before decimal conversion, the two upper counts are
\[
 \sum_{j=0}^{N-1}\left\lceil\frac{M(I_+-C_j)^2}{I_+^2(N+j)}\right\rceil=349281569570,\qquad
 \left\lceil\frac{3MN\sum u_j^2}{2I_-^2}\right\rceil=2968843551503 .
\]
Dividing these by \(M\) proves the claimed radial bounds. The derivative is bounded above by \(NM/I_-<3\).
