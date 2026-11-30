# E2 paired-fold return and action replay

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E2 request specifies GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable to this reader. Checkout `801ea1905e83`. Input SHA-256 prefixes are `610545502123` (request), `bcf3cae8ed2c` (outgoing scatter), `5e9c4a81bfde` (rounded corridor) and `cea82047114a` (section disk). This analytical replay covers the two continued itineraries and their cutoffs on the fixed prepared smooth, oriented Riemannian puncture with its original self-dual form, cap, line and pole marking. The calculation uses the physical conjugated insertions and compact positive-height passages assigned to E1. [Frozen request](../research-progress/handoffs/REQUEST_PAIRED_FOLDS_20261130.md) · [Outgoing return and primitive](../notes/OUTGOING_SCATTER_20261130.md) · [Rounded passage and clock](../notes/ROUNDED_JOINT_PASSAGE_20261130.md)

## Twist in the two original charts

Let \(R=(X,Q)\) be the previous two-visit physical return with its outgoing shift \(\sigma\) fixed at the positive input value. Write \(x=(h-h_*)/L^3\) and use the original centered entrance angle \(q\) in the common lift. The transverse form and section primitive are
\[
 \omega=L^3\,dq\wedge dx,\qquad \beta=-(h_*+L^3x)\,dq.
\]
On the displaced chart \(R=T S_\sigma T\) and on the phase-mate chart \(R=T^2\), where \(T(x,q)=(u,q+G(u))\), \(u=x-b\sin(2q)\), and \(S_\sigma\) translates the angle. Shrink the charts so that both visit phases have positive cosine of twice their angles and both kicked heights have \(G'<0\). These conditions hold at the displaced saddle by the small phase bounds in the outgoing input and at the phase mate by its exact return. At a visit, put \(p_j=2b\cos(2q_j)>0\) and \(g_j=G'(u_j)<0\). Each derivative is
\[
 M_j=\begin{pmatrix}1&-p_j\\g_j&1-g_jp_j\end{pmatrix}.
\]
The derivative of \(R\) is \(M_2M_1\) in both charts. Its determinant is one, its lower left entry \(c=g_2+(1-g_2p_2)g_1\) is strictly negative, and its two diagonal entries \(1-p_2 g_1\) and \(-g_2p_1+(1-g_2p_2)(1-g_1p_1)\) both exceed one. This gives the required negative angular slope and trace greater than two on fixed compact subcharts. [Displaced itinerary (5)–(8) and phase mate](../notes/OUTGOING_SCATTER_20261130.md)

For each center \(z_i=(x_i,q_i)\) there is one local graph \(Q(v(q),q)=q\). Set \(x_b(q)=X(v(q),q)\), \(D(q)=v(q)-x_b(q)\). If the entries of \(DR\) at \((v(q),q)\) are \(A,B,c,E\) in row order, then
\[
 v'=\frac{1-E}{c},\qquad
 D'=(1-A)v'-B=\frac{2-\operatorname{tr}DR}{c}>0.
\]
Here \(AE-Bc=1\). The zero of \(D\) is \(q_i\), and \(a_i(q)=D(q)/(q-q_i)\) extends smoothly through \(a_i(q_i)=D'(q_i)>0\). Use separate graphs and quotients in the two charts. Choose compact rectangles with positive clearance, disjoint from the frozen disk, with \(|Q-q|<\pi\) and with the positive-height physical traversal specified in the input. Keep all new legs in the same lift by reducing the kick scale inside these rectangles. [Frozen reference chart and lift](../notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md)

## Closing and the first loss

Use the prescribed core Hamiltonian \(H_c=L^3\int_q^{q_i+\epsilon}k(a)\,da\), with \(s=(q-q_i)/\epsilon\) and \(k=\epsilon(1+s^2)a_i(q)/2\). The convention \(\iota_{X_H}\omega=dH\) gives \(X_{H_c}=k\partial_x\). In the height plateau the full return is \(R K^\tau\) with \(K^\tau(x,q)=(x+\tau k(q),q)\) in the angular core. The endpoint conditions are precisely \(x=x_b(q)\) and \(D(q)=\tau k(q)\). Their scalar residual is
\[
 F(q,\tau)=\epsilon a_i(q)\left(s-\frac{\tau}{2}(1+s^2)\right).
\]
The original orbit continues at \(s=\tau/(1+\sqrt{1-\tau^2})\) for \(0\le\tau\le1\). The companion core branch is \(s=(1+\sqrt{1-\tau^2})/\tau\) for \(4/5\le\tau\le1\), entering at \(s=2\). This interval lies entirely in the prescribed angular plateau. Along the original branch at \(0\le\tau<1\), \(F_q=a_i(q)(1-\tau s)>0\). The determinant of the linearized closing equation \(d(RK^\tau)-I\) is \(cF_q<0\), so this branch stays a nondegenerate saddle up to the fold. At \(s=\tau=1\), \(F=F_s=0\), \(F_{ss}=-\epsilon a_i(q_i+\epsilon)<0\) and \(F_\tau=-\epsilon a_i(q_i+\epsilon)<0\). Angular closure retains \(Q_x=c\ne0\), so this is a generic fold of the full fixed-point equation. For \(1<\tau\le5/4\) there is no core solution. This occurs on each of the two old branches at the same parameter because the multiplicative quotient \(a_i(q)\) cancels. The degenerate fixed point is present at the fold itself.

The section lifts give physical increments \((-2\ell,-2\pi n)\) with no other angle integer in these charts. The passages in the fixed physical input, with the new continuations in the compact cleared corridors, have strictly decreasing base time and positive height throughout. A return after one base turn would require the deck height sign to reverse. Each fixed point thus gives a simple geometric orbit, including at the fold even though that fixed-point equation is degenerate. The original outward metric clock has finite positive elapsed time on each of these paths. [Rounded passage and outward clock](../notes/ROUNDED_JOINT_PASSAGE_20261130.md)

## Exact action and finite errors

Use the single ambient primitive normalized on the tube in the outgoing input. Let \(A_R\) be the entire old raw two-visit integral. Endpoint variation gives \(dA_R=R^*\beta-\beta\), since on each original graph \(d\alpha\) has the oriented trajectory in its kernel. If a physical insertion uses the prefix map \(J\) from the entrance to its material coordinates, the prefix integral \(A_J\) has \(J^*\beta_{\rm mat}=\beta+dA_J\). Thus conjugating the insertion back to the entrance gives the full open action
\[
 A_\tau(z)=A_R(K^\tau z)+\int_0^\tau[\beta(X_H)+H](K^u z)\,du.
\]
Indeed the transported primitive contributes \(A_J(K^\tau z)-A_J(z)\) along the inserted flow, which combines the actual prefix integral at \(z\) with its endpoint value at \(K^\tau z\). This retains the prefix endpoint term even though the insertion occurs inside the full itinerary. [Outgoing slab action identity (3)–(4)](../notes/OUTGOING_SCATTER_20261130.md)

For a closing point in the height plateau the inserted flow is vertical at fixed angle, so \(\beta(X_H)=0\) and \(H=\bar H(q)=\chi(s)H_c(q)\), where \(\chi=1\) on \([-1,2]\), vanishes off \((-2,3)\), and \(0\le\chi\le1\). The scalar \(V_\tau(q)=A_R(v(q),q)+\tau\bar H(q)\) agrees with the closed action at such fixed points. The action derivative on the old closing-angle graph is
\[
 dA_R(v(q),q)=L^3D(q)\,dq,
 \qquad V_\tau'(q)=L^3\left(D(q)-\tau\bar k(q)\right),
 \qquad \bar k=-\bar H'/L^3.
\]
In particular \(V_\tau\) is stationary on the incoming branch and \(dV_\tau(q(\tau))/d\tau=H_c(q(\tau))>0\) for \(0<\tau<1\). The equality has a continuous integral limit at the fold, where \(H_c=0\). At all fixed points in the height plateau the exact change from the respective starting orbit is
\[
 V_\tau(q)-V_0(q_i)=L^3\int_{q_i}^{q}D(a)\,da+\tau\bar H(q).
\]
Thus the original branch gains strictly positive action for \(0<\tau\le1\), with maximal gain at the fold \(L^3\int_{q_i}^{q_i+\epsilon}D(a)\,da\le L^3M\epsilon^2/2\). Here \(M\) is the maximum of the two positive quotients on fixed compact angular intervals containing all tested scaled intervals. On \(-2\le s\le3\), \(|H_c|\le (16/3)L^3M\epsilon^2\), from the larger of the integrals of \((1+s^2)/2\) from \(1\) to each endpoint. On the same interval the first term in the change has absolute value at most \((9/2)L^3M\epsilon^2\). For every \(0\le\tau\le5/4\) and every closing point in this height plateau, the absolute change is at most \((67/6)L^3M\epsilon^2\). Strictly imposing this last bound below \(P/512\) controls the action on the original and companion branches, as well as the cutoff replacements.

For the same-start open integrals one can impose the requested \(P/512\) bound separately. Write \(H(x,q)=\eta_i(x)\bar H(q)\) with a fixed smooth height cutoff equal to one on a smaller rectangle around \(x_i\). Put \(B_H=(16/3)L^3M\), \(B_x=M(5+(16/3)\|\chi'\|_\infty)\) and \(B_q=(16/3)M\max_i\|\eta_i'\|_\infty\). Then \(|H|\le B_H\epsilon^2\), \(|X_H^x|\le B_x\epsilon\), and \(|X_H^q|\le B_q\epsilon^2\), with derivatives of the angular cutoff taken in \(s\). Fixed compact chart clearance puts the entire shear from \(x_b(q)\) to \(v(q)\), as well as the indicated plateau solutions, in the height plateau for small enough \(\epsilon\). Let \(C_A\) bound \(\|dA_R\|\) on the compact rectangles containing the straight comparisons from \(z\) to \(K^\tau z\), and let \(h_{\max}\) bound physical \(|h|\) there. The same-start action difference is bounded by
\[
 \frac54\left[C_A(B_x\epsilon+B_q\epsilon^2)
       +(B_H+h_{\max} B_q)\epsilon^2\right].
\]
The first term controls the changed input for the old full return and the second controls the complete inserted integral, including at the height transition. The required bounds are finite on fixed smooth compact chart domains. This bound tends to zero with \(\epsilon\), so also impose it below \(P/512\) after clearing the physical collars and matching the charts. Also reserve a smaller open rectangle about each center whose closure is in its height plateau. On the complement of that rectangle in the fixed tested compact chart, the old closing displacement has positive minimum norm. The bound on \(K^\tau z-z\) and smoothness of \(R\) give uniform convergence of the deformed closing displacement there. By further reducing \(\epsilon\), that complement stays free of fixed points for the whole family. The frozen disk misses both material supports by the prescribed separation and retains its already measured open integrals and return. [Outgoing disk bounds (10)](../notes/OUTGOING_SCATTER_20261130.md)

## Cutoff replacement and boundary consequence

At \(\tau=5/4\), the residual \(D-\tau\bar k\) at \(s=2\) is \(-9\epsilon a_i(q_i+2\epsilon)/8\). At \(s=3\) it is \(3\epsilon a_i(q_i+3\epsilon)>0\), since the smooth cutoff and its derivative vanish there. Thus there is a replacement fixed point in each right transition. A connected set of cutoff solutions also follows by using \(\tau(s)=D(q_i+\epsilon s)/\bar k(q_i+\epsilon s)\) from \(s=2\) up to the first zero of \(\bar k\). This ratio starts at \(4/5\) and tends to \(+\infty\). Its first crossing of \(5/4\) occurs within the frozen parameter range even if the ratio is nonmonotone. Neither regularity of a terminal root nor uniqueness of the cutoff branch is needed for the sign argument.

There is a terminal replacement with strictly worse action than its own starting orbit in each chart. Shrink \(\epsilon\) further so that \(|a_i(q_i+\epsilon s)/a_i(q_i)-1|\le1/100\) for \(0\le s\le3\), using smoothness and \(a_i(q_i)>0\). At \(s=2\) the exact action potential increment divided by \(L^3\epsilon^2\) equals
\[
 \int_0^2 t\,a_i(q_i+\epsilon t)\,dt
 -\frac58\int_1^2 (1+t^2)a_i(q_i+\epsilon t)\,dt.
\]
Freezing the quotient gives \((2-25/12)a_i(q_i)=-a_i(q_i)/12\), and the variable-quotient error is at most \(49a_i(q_i)/1200\). The increment is therefore strictly less than \(-a_i(q_i)/24\). The opposite strict endpoint slopes of \(V_{5/4}\) imply an interior minimum on \([q_i+2\epsilon,q_i+3\epsilon]\) with strictly lower potential than at its left endpoint. This minimum is a fixed point and its closed action lies strictly below \(V_0(q_i)-L^3\epsilon^2 a_i(q_i)/24\). The first residual zero in that interval also has the strict action decrease, since the potential decreases up to that zero. Other possible roots still obey the absolute \(P/512\) bound.

The displaced and phase-mate starting actions are \(<-534P/512\) and \(<-535P/512\), respectively. The uniform closed action error therefore leaves every verified orbit below \(-533P/512\). Along the incoming branches this applies through \(\tau=1\). For each \(1<\tau\le5/4\), the residual still has opposite signs at \(s=2,3\), supplying negative replacement orbits throughout that interval. At the endpoint the selected replacements are strictly more negative than their starting actions. Normalized physical elapsed time on any of these simple closed characteristics is an invariant probability with strictly negative mean. Its closed action is independent of the boundary primitive because the boundary is a smooth three-sphere. The fold family therefore obstructs outward positivity on these tested enclosing balls. The boundary existence problem over other enclosing balls and smooth types is open. [Whole-boundary criterion](../notes/ENCLOSING_BALL_AND_ACTION_20261129.md)

## Readback of the integrated calculation

The integrated note, SHA-256 prefix ba247fa62589 as read, agrees with the replay. Its equation (2) is the lower left entry of \(M_2M_1\), and its determinant ratio in (3) has the same positive sign. The full action in (6) agrees with the prefix calculation above, with the original \(-h_*\sigma\) contribution included once in \(\mathcal A(K_i^\tau z)\) on the displaced chart. Its exact fold gain (9) has the bounds \(99/200\) and \(101/200\) because under the one-percent variation the integrand after scaling is \(t\,a_i(q_i+\epsilon t)\) on \(0\le t\le1\). Dividing the uniform \(P/512\) gain allowance by the two starting deficits gives the claimed strict fractions \(1/534\) and \(1/535\). The arithmetic and endpoint signs of (10) agree with the terminal minimum calculation above. That interior minimum gives a closed physical orbit. The estimate uses the open integral at \(s=2\) as its upper bound. [Integrated paired-fold calculation](../notes/PAIRED_FOLDS_20261130.md)
