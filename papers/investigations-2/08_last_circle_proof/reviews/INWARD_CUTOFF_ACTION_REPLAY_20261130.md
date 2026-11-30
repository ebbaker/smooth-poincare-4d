# E2 inward-cutoff action replay

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E2 request specifies GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable to this reader. Checkout `ec51610caf74`. Input SHA-256 prefixes are `9d9f539d82ef` (request), `776caec0045e` (paired folds), `bcf3cae8ed2c` (outgoing scatter), `5e9c4a81bfde` (rounded joint) and `cea82047114a` (section disk). This analytical replay uses the prepared oriented smooth Riemannian puncture, its fixed self-dual form and primitive, and the physical passages, collar widths, marks and nonzero shift from the source construction. [Frozen request](../research-progress/handoffs/REQUEST_INWARD_CUTOFF_20261130.md) · [Paired folds](../notes/PAIRED_FOLDS_20261130.md) · [Outgoing scatter](../notes/OUTGOING_SCATTER_20261130.md) · [Rounded joint](../notes/ROUNDED_JOINT_PASSAGE_20261130.md) · [Section disk](../notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md)

On phase 1 the last closure in the old window
\([2,3]\) occurs at \(\lambda_*=1-4/(5\max_{[2,3]}(k_{\rm eff}/D))>9/25\). At equality the entire maximizing set closes. The minimum on phase 1 has already moved into \((1,3/2)\) by that parameter. At \(\lambda=1\) its action exceeds the old terminal minimum by more than \((1309/3840)L^3a_1\epsilon^2\), lies above its starting action, and remains below its action at the fold and below zero. The phase mate retains its strictly negative terminal minimum and has the smaller final action of the two sheets. The comparisons hold at the original fixed \(\epsilon\).

## Endpoint data from the two physical returns

With \(x=(h-h_*)/L^3\) and the original centered angle \(q\), keep \(\alpha=(P/\ell-f)dt-h\,d\phi\), \(\beta=-(h_*+L^3x)dq\) and \(d\beta=L^3dq\wedge dx\). Here the positive-lift coordinates use \(f=\rho^2/2-z^2\), \(h=z\rho^2\) and deck map \((t,\phi,h)\mapsto(t+\ell,-\phi,-h)\). The decreasing \(t\) corresponds to the outward field on these graphs. [Taubes, flat product metric and local form, (1.1)–(1.3)](https://arxiv.org/pdf/math/9901142#page=2) · [Fixed primitive and lifts](../notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md#the-section-and-its-lift)

On each chart put \(d=\sigma>0\) for phase 1 and \(d=0\) for phase 2. For material input \((x,q)\), the old two-visit return and raw integral are
\[
\begin{split}
 u&=x-b\sin(2q),\qquad q^{(1)}=q+G(u)+d,\\
 X&=u-b\sin(2q^{(1)}),\qquad Q=q^{(1)}+G(X),\\
 \mathcal A_R(x,q)&=-2P+\mathscr E(u)+\mathscr E(X)
   +\tfrac{k}{2}(6-\cos(2q)-\cos(2q^{(1)}))-h_*d.
\end{split}
\]
In particular the shift contributes \(-h_*\sigma\) once. The branch centers are \((x_1,G(x_1)/2)\) and \((0,\pi)\). The old closing actions there are respectively
\[
 A_1=-2P+\mathscr E(u_1)+\mathscr E(x_1)+k(3-\cos G(x_1))-h_*\sigma,
 \qquad A_2=-2P+2\mathscr E(0)+2k,
 \qquad u_1=x_1-b\sin G(x_1).
\]
The outgoing comparison gives \(A_2<-535P/512\), \(A_1<-534P/512\), and \(A_1-A_2=\int_0^\sigma L^3u_1(\varsigma)\,d\varsigma>0\), where \(u_1(\varsigma)\) is the first kicked height on the continued saddle for shift \(\varsigma\). The second chart follows from disjoint supports and its own complete passage. [Shift, full raw integral and closed response (5)–(9)](../notes/OUTGOING_SCATTER_20261130.md)

In each chart the negative \(Q_x\) of the old return gives the angular closure graph \(x=v_i(q)\) with \(Q(v_i(q),q)=q\). Write \(x_{b,i}(q)=X(v_i(q),q)\), \(D_i=v_i-x_{b,i}\), and let \(a_i=D_i'(q_i)>0\). The derivatives of the two visits have the form \(\left(\begin{smallmatrix}1&-p_j\\g_j&1-g_jp_j\end{smallmatrix}\right)\). On the selected charts \(p_j\) is twice \(b\) times the cosine of twice the incoming phase of visit \(j\), so \(p_j>0\), and \(g_j=G'\) at the kicked height is negative. Their product has lower left entry \(g_2+(1-g_2p_2)g_1<0\), trace greater than two and determinant one. Differentiating angular closure gives \(D_i'=(2-\operatorname{tr}DR)/Q_x\) there. Use the original scaled coordinate \(s=(q-q_i)/\epsilon\), and write
\[
 a_i(t)=\frac{D_i(q_i+\epsilon t)}{\epsilon t},\qquad a_i(0)=a_i,
 \qquad \frac{99}{100}a_i\le a_i(t)\le\frac{101}{100}a_i\quad(0\le t\le3).
\]
The same symbol with argument denotes the smooth quotient, while \(a_i\) without argument is its center value. Use \(M\) from the original width choice, bounding these quotients in both charts. [Paired-fold twist and frozen width](../notes/PAIRED_FOLDS_20261130.md#a-finite-kick-prescribed-from-the-physical-twist)

## Fixed width and the raw action on the full angular sheet

Put \(\tau=5/4\) and extend the inward cutoff by its constant germs \(1\) and \(0\) on the left and right. Set \(b_{1,\lambda}(s)=1-\lambda+\lambda\theta(s)\), \(b_{2,\lambda}=1\). Write \(\bar H_i\) for the old Hamiltonian on the height plateau, including \(\chi(s)\), and \(\bar H_{i,\lambda}=b_{i,\lambda}\bar H_i\). Use \(k_i^{\rm old}=-\partial_q\bar H_i/L^3\) and \(k_i^{\lambda}=-\partial_q\bar H_{i,\lambda}/L^3\). For phase 1 on \([1,3/2]\), the formula
\[
 k_1^{\lambda}=b_{1,\lambda} k_1^{\rm old}
                -\frac{\lambda\theta'(s)\bar H_1}{L^3\epsilon}
\]
is a difference of nonnegative terms because \(\bar H_1\le0\) here. Their respective upper bounds are \((101/100)a_1\epsilon(13/8)\) and \((101/100)a_1\epsilon(31/16)\). For the second, use \(|\theta'|\le3\) and \(\int_1^{3/2}(1+t^2)/2\,dt=31/48\). Both bounds lie below \(k_1^{\rm old}(q_1+2\epsilon)\ge(99/40)a_1\epsilon\). Off the inward transition, the effective kick is either the old one or its constant multiple in \([0,1]\). Thus the original maximum speed bound still holds, and \(\|H_{1,\lambda}\|_\infty\le\|H_1\|_\infty\) preserves the original vertical collar allowance. In particular, for every \(s\in[1,3]\) the full shear from \(x=v_i(q)-\tau k_i^\lambda(q)\) to \(v_i(q)\) lies on the original plateau. These are the angles for the replay, including both endpoints. [Physical graph insertion and plateau rule](../notes/PAIRED_FOLDS_20261130.md#the-full-outgoing-paths-and-the-common-primitive)

In the moving entrance coordinates of the actual control, the primitive is \(\beta+dL\), where \(L\) includes the old prefix and its dependence on the material endpoint. With increasing base length \(s_b=e-t\), the graph insertion adds \(+\tau l_i'(s_b)H_{i,\lambda}\,ds_b\). The new material track is the Hamiltonian flow up to time \(\tau l_i(s_b)\). Because \(\iota_{X_H}d\beta=dH\), its plateau tangent is \(k_i^\lambda\partial_x\), so the integral of \(\beta\) on the moving part is zero. Integrating \(dL\) gives the prefix evaluated at the changed material endpoint, and the suffix from that endpoint cancels that prefix term when combined with the full old raw integral. Thus for every shear contained in the plateau the modified exit and raw integral are
\[
 RK_i^\lambda(x,q)=R(x+\tau k_i^\lambda(q),q),\qquad
 \mathcal A_{i,\lambda}(x,q)=\mathcal A_R(x+\tau k_i^\lambda(q),q)+\tau\bar H_{i,\lambda}(q).
\]
In particular the same-angle sheet starts at \((v_i-\tau k_i^\lambda,q)\) and ends at \((x_{b,i},q)\). This includes the change in the outgoing ramp and in the subsequent drift and visit through the full old return at the new material input. The output height minus the input height is \(\tau k_i^\lambda-D_i\). Along the old angular graph, endpoint variation gives \(d\mathcal A_R=R^*\beta-\beta\) and \(d(\mathcal A_R(v_i(q),q))=L^3D_i(q)\,dq\). Define
\[
 B_i(s)=\int_0^s t a_i(t)\,dt,\qquad
 C_i(s)=\chi(s)\int_1^s \frac{1+t^2}{2}a_i(t)\,dt.
\]
The exact raw value on the full same-angle sheet and its derivative are
\[
 \begin{split}
 V_{i,\lambda}(s)&= A_i+L^3\epsilon^2\big[B_i(s)-\tau b_{i,\lambda}(s)C_i(s)\big],\\
 \partial_s V_{i,\lambda}(s)&=L^3\epsilon(D_i(q)-\tau k_i^\lambda(q)).
 \end{split}
\]
The raw value is the closed action exactly at its critical points. The absolute change from \(A_i\) everywhere on the sheet is at most \((67/6)L^3M\epsilon^2<P/512\), using \(B_i\le9M/2\) and \(C_i\le16M/3\). All its raw integrals are negative in the specified primitive. For an old right-window closing launch \((x_{b,1}(q),q)\) held fixed while \(\lambda\) changes, the changed material height is \(v_1(q)-\lambda D_1(q)\). If \(\lambda>0\), the angular exit is now strictly above \(q\) by \(Q_x<0\), and the chart bound \(|Q-q|<\pi\) excludes a different closing lift. The derivative \(\partial_x\mathcal A_R=-(h_*+L^3X)Q_x>0\) and \(\bar H_{1,\lambda}\le0\) bound the open integral at the same launch by \(\mathcal A_R(v_1(q),q)<A_1+P/512<0\). [Old prefix and exact raw-action identities (3)–(6)](../notes/OUTGOING_SCATTER_20261130.md)

## Exact last closure in the old window

On phase 1 and \(2\le s\le3\) put \(r(s)=k_1^{\rm old}(q_1+\epsilon s)/D_1(q_1+\epsilon s)=C_1'(s)/(s a_1(s))\) and \(r_* =\max r\). Its denominator is positive. Smooth matching of \(\chi\) at \(s=2\) gives \(r(2)=5/4\), \(r'(2)=3/8\) from the core expression \((1+s^2)/(2s)\). At \(s=3\) both cutoff jets in the kick vanish, so \(r(3)=0\). Thus \(r_*>5/4\) and every maximizer lies in \((2,3)\). Since the new kick on this window is \((1-\lambda)k_1^{\rm old}\), its residual is \(D_1[1-\tau(1-\lambda)r(s)]\). Continuity, the maximum and the endpoint value at 3 give a closing point precisely when \(0\le\lambda\le\lambda_*\), where
\[
 \lambda_* = 1-\frac{4}{5r_*}\in(9/25,1).
\]
The value \(9/25\) is when the left endpoint itself closes. At \(\lambda_*\) the fixed-angle residual is nonnegative throughout the window, with zeros precisely at the maximizers. Its derivative vanishes at each of those interior points, so the full fixed-point equation there is degenerate by its nonzero angular-height derivative. The formula covers multiple maximizers and flat maxima. The mate keeps its old residual, which is strictly negative at \(s=2\) and strictly positive at \(s=3\) for every \(\lambda\).

## Exact minimum and deficit comparisons

Define \(m_i(\lambda)=\min_{1\le s\le3}V_{i,\lambda}(s)\). On both charts the derivative is strictly negative at \(s=1\) and strictly positive at \(s=3\), independent of \(\lambda\). Thus every minimizer is interior and gives a closed orbit. At \(\lambda=0\) the residual is strictly negative throughout \([1,2]\), since \(s-(5/8)(1+s^2)<0\). Every initial minimizer lies in \((2,3)\). At \(\lambda\ge\lambda_*\) the phase-1 potential is nondecreasing on \([2,3]\) and strictly increasing on \([3/2,2]\), since \(\tau(1-\lambda)<4/5\) and \((1+s^2)/(2s)\le5/4\) there. Its derivative at \(3/2\) is strictly positive, so every minimum is then in \((1,3/2)\).

The pointwise minimum of these affine functions of \(\lambda\) makes \(m_1\) continuous and concave. At a minimizing \(s>1\), \((1-\theta(s))C_1(s)>0\). If \(C_1(s)=0\) there, then \(\chi=\chi'=0\) and the positive \(D_1\) gives a positive derivative. If \(\theta(s)=1\), its derivative vanishes there and the old core gives a negative derivative. Both contradict stationarity. For distinct ordered parameters, evaluating the smaller-parameter potential at any minimizer of the larger-parameter one proves strict increase even in case of ties. The phase-2 minimum is constant.

Put \(S_i=L^3a_i\epsilon^2>0\). The bounds at \(s=2\) give
\[
 \frac{m_i(0)-A_i}{S_i}<\frac{101}{100}\,2-\frac{5}{4}\frac{99}{100}\frac53=-\frac{17}{400}.
\]
At \(\lambda=1\), minimize on \((1,3/2)\). Because \(0\le\theta\le1\) and \(\chi=1\) on this interval, the normalized increment is bounded below by
\[
 \frac{99}{200}s^2-\frac{101}{160}\int_1^s(1+t^2)\,dt
 \ \,\ge\,\frac{5729}{19200}.
\]
The comparison function is strictly decreasing there, by \(1+s^2\ge2s\), so its lower bound is its value at \(3/2\). For the pre-terminal fold action write \(A_{i,\mathrm{fold}}=A_i+L^3\epsilon^2 B_i(1)\), with \(99/200\le B_i(1)/a_i\le101/200\). On the original incoming branch this action is approached strictly increasingly, since its derivative with respect to the old insertion amplitude \(\tau\) is \(\bar H_i>0\) until the fold. Compare the inward minimum with the fold by taking \(s=1+1/30\), so that \(\theta(s)\ge9/10\) by the fixed derivative bound. Since \(t\le(1+t^2)/2\),
\[
 m_1(1)-A_{1,\mathrm{fold}}
 \le L^3\epsilon^2(1-\tfrac54\theta(s))C_1(s)
 \le -\frac{33}{8000}S_1.
\]
If \(B=-A>0\) denotes an action deficit, the exact deficit change from old to new phase-1 minimum is \(B_{1,\mathrm{old}}-B_{1,\mathrm{in}}=m_1(1)-m_1(0)\). The preceding bounds and evaluation at any old minimizer give
\[
 \begin{split}
 \frac{1309}{3840}S_1 &<B_{1,\mathrm{old}}-B_{1,\mathrm{in}}
   \le \tfrac{20}{3}L^3 M\epsilon^2<\frac{40}{67}\frac{P}{512},\\
 B_{1,\mathrm{start}}-B_{1,\mathrm{in}}&\ge \frac{5729}{19200}S_1,\\
 \frac{33}{8000}S_1&\le B_{1,\mathrm{in}}-B_{1,\mathrm{fold}}
      \le\frac{3967}{19200}S_1.
 \end{split}
\]
The mate satisfies \(m_2(\lambda)=m_2(0)<A_2-(17/400)S_2\). In deficit units its terminal value exceeds its starting deficit by more than \((17/400)S_2\) and its fold deficit by more than \((43/80)S_2\). All minimum actions stay negative, with \(m_1(1)<-533P/512\) and \(m_2(1)<-535P/512\). Because \(m_1(1)>A_1>A_2>m_2(1)\), the minimum across the two final sheets is \(m_2(0)\). The exact gain across the pair is \(\max\{0,m_2(0)-m_1(0)\}\), whose strict sign would require an ordering of the two old terminal minima. [Original fold gains and terminal comparison (9)–(10)](../notes/PAIRED_FOLDS_20261130.md#what-closes-after-the-fold)

Every closing point used in these comparisons has physical increments \((-2\ell,-2\pi n)\) in the retained lift. Positive section heights exclude the one-base deck identification, and strictly decreasing base coordinate gives the first period. With the actual outward metric volume the physical period is the integral of the original positive clock density \(J_F\,|dt|\) along each resulting graph itinerary. The periods can differ between graphs and phases, so these quantitative differences are comparisons of raw closed actions. Each negative action divided by its positive physical period gives a negative invariant mean for its own orbit on the corresponding enclosing ball. The two tested height-plateau sheets and their first returns are the scope of this replay. [Physical clock (5)](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#passage-dwell-and-raw-action-on-a-slab)
