# Moving a negative closed return out of its forcing interval

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Lead thread configuration GPT-6.2 Astra/ultra. Base `ec51610caf74`. The [issued request](../research-progress/handoffs/REQUEST_INWARD_CUTOFF_20261130.md) fixes the input hashes, one geometric change and the independent replay. This calculation concerns each fixed smooth preparation meeting the [paired-fold hypotheses](PAIRED_FOLDS_20261130.md).

On the terminal paired-fold ball the first phase has a negative closed return in the scaled interval \([2,3]\). We move one angular cutoff inward. At the end every return on that interval in the first chart misses height closure, yet a simple negative orbit closes in \(1<s<3/2\). Its action exceeds the old terminal minimum on this sheet by more than \(L^3a_1\epsilon^2/3\) and less than \(P/512\). The initial deficit exceeds \(534P/512\). The mate gives a second negative orbit throughout.

## Geometry on the given ball

Keep the original smooth oriented Riemannian punctured homotopy four-sphere, pole and signed compact-frame coefficient in \(\Lambda^-_p\), exact self-dual form \(\Omega=d\alpha\), standard end, line, cap and attaching collar. The parametrized side contains the full zero circle \(Z\) and the spanning disk. In the exact lifted tube use \(f=\rho^2/2-z_{\rm ax}^2,\ h=z_{\rm ax}\rho^2,\ \alpha=(P/\ell-f)\,dt-h\,d\phi\), \(P=\int_Z\alpha>0\), with deck change \((t,\phi,h)\mapsto(t+\ell,-\phi,-h)\). The inside of each graph is the smaller-\(f\) side. At visits \(j=0,1,2\) write \(x=(h-h_*)/L^3,\ y=\phi-\pi/2+j\pi n,\ q=y-3r/2\). The entrance primitive is \(\beta=-(h_*+L^3x)dq\). [Taubes, (1.1)–(1.3), flat local model](https://arxiv.org/pdf/math/9901142#page=2) · [Disk, marking and primitive](SWEPT_TUBE_BALL_20261130.md)

Use the actual positive shift \(\sigma\), both retraced passages, the disjoint entrance rectangles, height plateaux, original cutoffs and fixed \(\epsilon\) of the paired-fold construction. Write \(\tau=5/4\) throughout. On the control before the two kicks let \(R_i=(X_i,Q_i)=T S_{d_i}T\), \(d_1=\sigma,\ d_2=0\), with \(T(x,q)=(u,q+G(u)),\ u=x-b\sin(2q)\) and \(S_d(x,q)=(x,q+d)\). The control's complete integral is \(\mathcal A_i(z)=j(z)+j(S_{d_i}Tz)-h_*d_i\) with the half-action \(j\) of the outgoing calculation. Let \(A_i\) be its value on the old saddle of phase \(i\). Define \(v_i(q)\) by \(Q_i(v_i(q),q)=q\), \(x_b(q)=X_i(v_i(q),q)\), and \(D_i=v_i-x_b\). Here \(Q_{i,x}<0,\ |Q_i-q|<\pi\). At the old saddle angle \(q_i\), \(D_i(q_i)=0,\ a_i=D'_i(q_i)>0\). Write \(s=(q-q_i)/\epsilon\), \(a_t=D_i(q_i+\epsilon t)/(\epsilon t)\) with the smooth value at zero, and \(U_i=L^3a_i\epsilon^2\). The chart index on \(a_t\) is understood. On \(0\le t\le3\), \(0.99a_i\le a_t\le1.01a_i\). [Control return and raw half-actions](OUTGOING_SCATTER_20261130.md) · [Twist, fixed width and action budget](PAIRED_FOLDS_20261130.md)

Freeze a single smooth profile \(\theta=1-\int_{-\infty}^s g(t)\,dt\). Take \(g\) to be the convolution of the normalized interval indicator on \([21/20,29/20]\) with the unit-mass bump proportional to \(\exp[-1/(1-(20t)^2)]\) on \(|t|<1/20\), zero outside. Thus \(\theta=1\) through 1, \(\theta=0\) from \(3/2\), and \(0\le-\theta'\le5/2\). Retain the original angular cutoff \(\chi\), including its unknown shape on \(2<s<3\). Set
\[
 B_i(s)=L^3\epsilon^2\int_0^s t a_t\,dt,\qquad
 C_i(s)=\frac{L^3\epsilon^2}{2}\int_1^s(1+t^2)a_t\,dt,\qquad
 m_\lambda(s)=1-\lambda+\lambda\theta(s),\quad 0\le\lambda\le1.
\]
With the original height cutoff \(\eta_i\), the inserted Hamiltonian is
\[
 H_{i,\lambda}(x,q)=-\eta_i(x)m_{i,\lambda}(s)\chi(s)C_i(s),
 \qquad m_{1,\lambda}=m_\lambda,\quad m_{2,\lambda}=1.                 \tag{1}
\]
It is extended by zero just as on the terminal ball. Only phase 1 varies. Keep \(u_{\rm base}=e-t\), the full control transport \(\Psi_u\) from the common entrance, and each old increasing profile \(l_i\). In the corresponding open rounded hold the graph is \(F_{\rm ctl}+\tau l_i'(u)H_{i,\lambda}(\Psi_u^{-1}w)\), \(w=(\phi,h)\). At \(\lambda=0\) this is the given terminal graph. Each vertical displacement about the control is pointwise bounded by its old absolute size, strictly inside the same signed collar. The original vertical cutoff isotopies, composed with the known ball parametrization, give every compact side and protect the marked interior. The change is supported over the first rounded hold and its deck copy.

On the height plateau write \(\bar H=H_{i,\lambda}\), \(k_\lambda=-\partial_q\bar H/L^3\), \(k_0\) for the inherited terminal shear before multiplication by \(\tau\). For phase 1 on \(1\le s\le3/2\), \(\chi=1\), and
\[
 k_\lambda/\epsilon
 =m_\lambda(1+s^2)a_s/2+
   \lambda\theta'(s)\int_1^s(1+t^2)a_t/2\,dt .                         \tag{2}
\]
The two summands have opposite weak signs. Each absolute value is bounded by \(1.01a_1\max(13/8,3\cdot31/48)<0.99a_1(5/2)\le k_0(q_1+2\epsilon)/\epsilon\). Elsewhere the shear equals the old one or its multiple \(1-\lambda\). The inherited guard for segments of length \(\tau\sup|k_0|\) from \(v_i,x_b\) suffices at the **same** \(\epsilon\). No change of the input ball or of the angular lift is needed to take this bound. At every old replacement with \(2<s<3\), \(k_0=D_i/\tau>0\) and \(\chi>0\), since at an interior zero of a smooth nonnegative cutoff its derivative vanishes. Also \(C_i>0\) there. On phase 1 both the graph height and its transverse characteristic vector change at the old orbit’s projected points during the active ramp.

## Both physical exits and the primitive at the changed endpoint

Let \(z\) denote an entrance label and \(z'=\Phi_{H_{i,\lambda}}^\tau z\). In order, the track is the control at \(z\), then \(\Psi_u\Phi_{H_{i,\lambda}}^{\tau l_i(u)}z\) across the insertion, then the control at \(z'\). Differentiating gives \((\dot\phi,\dot h)=(F_h,-F_\phi)\) in increasing \(u\). The formula with the full Hamiltonian flow also covers the height taper where the angle can move. Both ramps retain intervals of positive length on the true rounding on either side of the insertion. Injectivity of the material transport keeps the two supports disjoint. Their deck partners are at negative height on the next positive visit.

* In phase 1 let \(\xi'=i(z')\) be the inlet of the old steering slab evaluated using the full control prefix. On its outgoing ramp the track is \(P_b\Phi_A^{v_{\rm old}(b)}\Phi_{B_{\rm sh}}^\sigma\xi'\), where \(P_b\) is the underlying slab drift and \(B_{\rm sh}\) is its old shift Hamiltonian. Its actual lifted exit is \(P_S\Phi_{B_{\rm sh}}^\sigma\xi'\). The first pulse was entered at \(z\). The post-insertion suffix, including the remaining drift, reaches \(S_\sigma Tz'\) at the second entrance.
* In phase 2 the earlier mate slab has outgoing ramp \(P_b\Phi_C^{v(b)}i_3(z')\), where \(C\) steers its separate retrace. Its exit is \(P_S i_3(z')\). Any later retraced slab met by this trajectory takes its own inlet back to its drift exit. The mate misses the old nonzero shift and reaches \(Tz'\) at the second entrance. Its entire path and clock agree with those on the paired-fold terminal ball.

In either case the second pulse and second gap start at the stated new label and use their own post-pulse height. Their final endpoint is \(R_i z'\). This follows the outgoing ramp in the actual section coordinates through to \(e-2\ell\). [Both rounded passages](../reviews/PAIRED_FOLD_PASSAGE_REPLAY_20261130.md) · [Outgoing slab and lift](OUTGOING_SCATTER_20261130.md)

Let \(L(u,z)\) be the raw control prefix integral from the original entrance. Its pulled-back primitive on the time strip is \(\beta+dL\). For insertion endpoints \(u_a,u_b\), the raw integral between them equals
\[
 L(u_b,z')-L(u_a,z)+I_H^\tau(z),\qquad
 I_H^\tau(z)=\int_0^\tau [\,\beta(X_H)+H\,](\Phi_H^w z)\,dw .           \tag{3}
\]
The plus sign on \(H\) follows from \(dt=-du\). The upstream prefix supplies \(L(u_a,z)\), and the suffix supplies \(\mathcal A_i(z')-L(u_b,z')\). Thus the full raw integral is \(\mathcal A_i(z')+I_H^\tau(z)\). In the old shifted slab the corresponding old endpoint term is \(L_0(S,\xi_{\rm sh})-L_0(S,\xi)\); on its translation core both drift heights agree, and \(I_{B_{\rm sh}}^\sigma=-h_*\sigma\). This term occurs once in \(\mathcal A_1\). The mate's retraced slab has zero net steering integral. On the height plateau \(\beta(X_H)=0\) and \(I_H^\tau=\tau\bar H\); off it (3) retains the full term.

The physical time on a segment is \(\int J_F\,|dt|\), \(J_F=\sqrt{D_N+F_t^2+F_\phi^2/\rho^2+\rho^2D_N F_h^2}/D_N,\ D_N=\rho^2+4z_{\rm ax}^2\), for the outward field defined by \(\iota_K\nu=\Omega|_{\partial V}\) and the induced oriented volume. Each compact passage has positive finite time. Base time decreases strictly. At a closing point the lift increments are \((-2\ell,-2\pi n)\). The two positive entrance heights exclude identification in one turn by the twisted deck map, so the two visits give the first physical period. [Metric clock and graph orientation](ROUNDED_JOINT_PASSAGE_20261130.md)

## The complete sheet and its endpoint measurements

On the connected equal-angle sheet, the post-insertion label is \(z'=(v_i(q),q)\). At **every** \(s\in[1,3]\) and \(\lambda\in[0,1]\), the launch and arrival heights in section units are \(v_i(q)-\tau k_\lambda(q)\) and \(x_b(q)\). The strict guard in (2) covers the whole segment. The angular derivative in launch height stays \(Q_{i,x}(v_i(q),q)<0\), so the sheet projects regularly all the way across. These same formulas extend along the inherited plateau wherever its segment guard holds, in particular over the original angular window \(-2\le s\le3\) with the bounds prescribed there. On all other inputs of the two physical rectangles the full flow and (3) describe the return. The scalar reduction below concerns the tracked sheet.

In particular fix an actual old phase-1 replacement, with angle \(q\) in the old transition, and hold its **physical entrance** \((x_b(q),q)\) fixed. Its new post-insertion height is \(v_1(q)-\lambda D_1(q)\). Since \(D_1>0\) and \(Q_{1,x}<0\), its outgoing angle exceeds \(q\) for every \(\lambda>0\). The lift bound excludes another integer winding. Its open integral is exactly \(\mathcal A_1(v_1-\lambda D_1,q)-\tau(1-\lambda)\chi C_1\). The old minimizing launch therefore loses closure immediately, even while closures from other launches are still present in the same interval.

Let \(r_{i,\lambda}\) be launch minus exit in \(x\)-units. The physical height mismatch is \(L^3r_{i,\lambda}\). Endpoint variation of the control action gives \(d\mathcal A_i=R_i^*\beta-\beta\), hence \(d\mathcal A_i(v_i(q),q)/dq=L^3D_i(q)\). The complete raw integral and height mismatch are
\[
 V_{i,\lambda}(s)=A_i+B_i(s)-\tau m_{i,\lambda}(s)\chi(s)C_i(s),
 \qquad r_{i,\lambda}=D_i-\tau k_\lambda
                    ={1\over L^3\epsilon}{dV_{i,\lambda}\over ds}.       \tag{4}
\]
Thus (4) gives all the closed actions on this sheet by evaluating at its stationary points, including multiple and degenerate ones. On the starting terminal ball and on the final ball the raw endpoint values for phase 1 are as follows. The two columns of mismatches are divided by \(\epsilon a_s\), which is positive. In the action columns \(B,C\) denote \(B_1(s),C_1(s)\) at the row indicated.

| \(s\) | Terminal raw action, \(\lambda=0\) | Terminal mismatch | Final raw action, \(\lambda=1\) | Final mismatch |
|---|---|---:|---|---:|
| \(1\) | \(A_1+B\) | \(-1/4\) | \(A_1+B\) | \(-1/4\) |
| \(3/2\) | \(A_1+B-\tau C\) | \(-17/32\) | \(A_1+B\) | \(3/2\) |
| \(2\) | \(A_1+B-\tau C\) | \(-9/8\) | \(A_1+B\) | \(2\) |
| \(3\) | \(A_1+B\) | \(3\) | \(A_1+B\) | \(3\) |

All four raw endpoint integrals are negative on each ball. For scale, the terminal increments from \(A_1\) at 2 and 3 belong respectively to \([-149/1200,-51/1200]U_1\) and \([4.455,4.545]U_1\). The final increment at 2 belongs to \([1.98,2.02]U_1\). These follow by integrating the original one-percent bound in \(B,C\). The old budget \((67/6)L^3M\epsilon^2<P/512\), with \(M\) bounding \(|a_t|\) in both charts, bounds \(|V_{i,\lambda}-A_i|\) on the tracked intervals. This distinguishes an open negative integral at an endpoint from an orbit which realizes a negative invariant mean.

Between the terminal and final balls, the four raw values and mismatches interpolate affinely by (4). In the same units, the mismatches at \(3/2\) and 2 are \((-17+65\lambda)/32\) and \((-9+25\lambda)/8\), respectively. At \(\lambda=9/25\) the endpoint at 2 itself closes. Its actual action is \(A_1+B_1(2)-(4/5)C_1(2)\), between \(A_1+(19/30)U_1\) and \(A_1+(7/10)U_1\). The bounds follow by applying the one-percent allowance separately to \(B_1(2)\) and \(C_1(2)\). The endpoint orbit still has a deficit exceeding \(533P/512\). The larger interval \([1,3]\) always has strict signs \((-,+)\), hence an interior minimum. On the old interval \([2,3]\) put
\[
 M_*=\max_{2\le s\le3}\frac{\tau k_0(q_1+\epsilon s)}{D_1(q_1+\epsilon s)},
 \qquad \lambda_* =1-\frac1{M_*}.                                       \tag{5}
\]
The smooth ratio is \(25/16\) at 2, its derivative in \(s\) there is \(15/32>0\) by flatness of \(\chi\), and it vanishes at 3. Every maximizer is interior. The range from a maximizer to 3 contains \([0,M_*]\). For \(\lambda<1\) the exact old-window closing condition is that the ratio equal \(1/(1-\lambda)\). Therefore a closure on the tracked sheet exists in that window precisely for \(0\le\lambda\le\lambda_*\), with \(9/25<\lambda_*<1\). At the last parameter each maximizer closes with actual action \(A_1+B_1(s)-\tau\chi(s)C_1(s)/M_*\); its deficit exceeds \(533P/512\) by the same budget. Its height residual has zero first derivative there. The inherited cutoff allows several maximizers or flat contact. At \(\lambda=1\) the kick vanishes on the whole height range for \(s\in[2,3]\), so even off the plateau any closing point in this chart would have to lie on the control graph \(x=v_1(q)\) and satisfy \(D_1(q)=0\), which is impossible there. Formula (5) needs the actual cutoff to yield a numerical parameter. It describes loss of height closure while angular projection stays regular.

## How much action the closed orbit recovers

Write \(m(\lambda)=\min_{1\le s\le3} V_{1,\lambda}(s)\). By the strict endpoint signs this is an actual closed action for every parameter. It is continuous and concave as a minimum of affine functions of the parameter. It increases strictly. Indeed (4) is affine in \(\lambda\) with slope \(\tau(1-\theta)\chi C_1\ge0\) on this compact interval. At a minimizer the slope is positive. In the interior, a zero of the nonnegative smooth cutoff has zero derivative and gives positive height mismatch. On the region where \(\theta=1\) the core mismatch is negative, and the two endpoints were already excluded. Comparing at a minimizer of the later parameter proves strict increase even if the minimizing label switches. At \(\lambda_*\) the action is strictly increasing on \([3/2,2]\), since the core shear ratio there is at most \(25/16<M_*\), and is nondecreasing on \([2,3]\). Its slope at \(3/2\) is positive. The global minimum on this sheet has therefore already moved into \((1,3/2)\) when the last old-window closure occurs. At \(\lambda=0\), (4) decreases strictly from 1 to 2 because \(s-\tfrac58(1+s^2)<0\). Hence its minimum is one of the terminal replacements in \(2<s<3\), and \(m(0)<V_{1,0}(2)\le A_1-17U_1/400\).

At \(\lambda=1\), \(V_{1,1}\) increases strictly on \([3/2,3]\), and its endpoint slopes on \([1,3/2]\) put every minimizer strictly inside that interval. For \(1\le s\le3/2\), the raw action increment divided by \(U_1\) is bounded below by
\[
 \frac{99}{100}\frac{s^2}{2}
 -\frac{101}{100}\frac58(s+s^3/3-4/3).
\]
This polynomial decreases there by \(1+s^2\ge2s\). Its value at \(3/2\) is \(5729/19200\). The minimum is strictly below the raw value at 1, which equals the first phase’s original fold action at \(\tau=1\). Comparing actual closed minima gives
\[
 \frac{5729}{19200}U_1\le m(1)-A_1<\frac{101}{200}U_1,\qquad
 \frac{U_1}{3}<m(1)-m(0)
 \le \frac{20}{3}L^3M\epsilon^2 < \frac{40}{67}\frac{P}{512}.           \tag{6}
\]
For the lower comparison \(5729/19200+17/400=1309/3840>1/3\). The upper comparison uses \(\max(V_{1,1}-V_{1,0})\le(5/4)\max C_1\le(20/3)L^3 M\epsilon^2\). Thus the gain is less than \(1/534\) of the old terminal orbit's deficit. The final first-phase deficit still exceeds \(533P/512\). Every intermediate deficit is at least as large. This comparison uses the closed actions at their respective minimizing points and allows them to have different physical periods.

For the other phase (4) retains exactly its terminal values. At \(s=2,3\) its open raw integrals are \(A_2+B_2(2)-\tau C_2(2)\) and \(A_2+B_2(3)\), with normalized height signs \(-9/8\) and \(3\). Its minimum \(m_2\) on \([2,3]\) is attained in the interior with \(A_2-P/512<m_2<A_2-17U_2/400<-535P/512\). The earlier nonzero shift gave \(A_1>A_2\) by the positive integral in equation (9) of the outgoing calculation. Thus the mate has the lower of these two final raw actions. Ordering the two physical-time rates requires their periods. The mate’s inlet, rounded exit, primitive and elapsed time are the same for every \(\lambda\).

## The original section disk and the boundary criterion

Transported material supports miss the entire original \(D_r\) modulo \(2\pi\). Its retraces recover both the old drift exit and the old full-transit integral on the cutoffs. Relative to the original disk reference \(R_0,\mathcal A_0\), for the new family,
\[
 7mr/16\le |R_\lambda(z)-z|\le5/8,\quad
 |R_\lambda(0,r)-R_0(0,r)|\ge19mr/16>3mr/4,\quad
 \sup_{D_r}|\mathcal A_\lambda-\mathcal A_0|\le3P/64<519P/512,\quad
 \sup_{D_r}\mathcal A_\lambda<-495P/512 .
\]
The two-visit displacement has winding zero and is nowhere zero on the disk in any lift. The first bound and the upper angular displacement give the exclusion directly. [Original disk and thresholds](SECTION_DISK_AND_FINITE_RETURN_20261130.md) · [Changed disk displacement](OUTGOING_SCATTER_20261130.md)

For each ball the normalized elapsed-time measures on the two closed orbits give
\[
 \inf_{\mu\ {\rm invariant\ probability\ on}\ \partial V_\lambda}
 \int\alpha(K_\lambda)\,d\mu
 \ \le\ \min\!\left\{\frac{m(\lambda)}{T_1(\lambda)},\frac{m_2}{T_2}\right\}<0 ,
\]
where \(T_1(\lambda)>0\) is the actual period of the chosen minimum and \(T_2>0\) that of the chosen mate. Closed integrals are exact-gauge invariant. These two measures suffice to reject each tested ball. The universal route still requires, on each marked smooth type, a parametrized enclosing ball on whose **entire boundary every invariant probability** has strictly positive action. The matched Gerig controls and the distinct native and same-current input obligations are retained in the [owner handoff](../continuation-notes/INWARD_CUTOFF_20261130.md). [Oriented whole-boundary criterion](ENCLOSING_BALL_AND_ACTION_20261129.md) · [McDuff, §5, Theorem 5.2 and Note 5.3](https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf)
