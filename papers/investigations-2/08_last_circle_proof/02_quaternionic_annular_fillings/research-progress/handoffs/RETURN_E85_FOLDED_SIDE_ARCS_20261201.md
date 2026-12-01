# QAF-E85 · Reversing folded side arcs in the literal rim

1 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. Fixed analytical check under B23 at **1580627342c6** with the R33–R34 working inputs. The [R35 request](REQUEST_R35_E85_E86_20261201.md), blob **8c796f526621**, designates GPT-6.2 Sol/ultra. Exact serving settings are unavailable. Inputs include [E57](RETURN_E57_ONE_DISK_REPLAY_20261201.md), [E59](RETURN_E59_INLET_FACTORIZATION_20261201.md), [E60](RETURN_E60_INVERSE_SLOT_REPLAY_20261201.md), [E61](RETURN_E61_SLICE_TRANSPORT_20261201.md), [E66](RETURN_E66_COMPARISON_CONTROLS_20261201.md), [E73](RETURN_E73_COMPARATOR_SELECTION_20261201.md), [E76](RETURN_E76_DISPLACED_FIRST_BOX_20261201.md) and [E81](RETURN_E81_SIDE_SWEEP_20261201.md) (blob **45f9f6168d84**).

Replaying the actual side arcs backwards closes the cut in an upper literal rim without inverting the outgoing physical-time projection. The available rim width must strictly exceed one integrated negative area coefficient. A second signed column test suffices for the later absolute inverse. The whole folded cut is ambiently isotopic to the flat cut by the same planar flow. On separated literal labels, an admissible half-turn gives a folded upper exit with zero rim-width cost in the slice-sign test and identity longitudinal exit after closure. The actual side arcs and budgets on the residual labels are still unavailable.

## Core and reverse-rim trace

Keep the fixed E38 exterior on the oriented smooth twice-punctured minus Miller–Schupp specimen, its original marked pole, both framed attachments and cap germs, the whole rounded \(C\), and the center \(J\) of the same E57 comparison \(B\). In the free E59 first box use \(I=r^2/2\), \(I_0=s_0^2/2\) with \(s_0=1/128\), physical coordinates \((I,t,x,y)\), \(\omega=dx\wedge dy\) and \(\lambda=I\,dt+\eta\), \(\eta=(x\,dy-y\,dx)/2\). The positive volume is \(dI\wedge dt\wedge\omega\). Keep a compact physical product \([I_-,I_+]\times[t_0,t_1]\times[x_-,x_+]\times[y_-,y_+]\) inside the free band, with both radial margins positive at \(I_0\). The full primitive is literal on its time and transverse side collars. The product and its two-sided lifts miss the held region, center and native curved gate. The transverse rectangle fits strictly inside the fixed later literal slot. Reserve a literal lower collar, side-flight sections \(y_a,y_b\) with \(y_-<y_a<y_b<y_+\), and a genuinely literal upper rim extending from \(y_b\) towards \(y_+\). The support of every proposed replay is inside these physical time, side and cone clearances.

Write \(\Omega=dB=dI\wedge p+b\), \(q=b_{ty}\), and \(\Omega^2=2h\,dI\wedge dt\wedge\omega\), \(h>0\). The E81 field \(\iota_Z\Omega=-dx\) is \((q\partial_I-p_y\partial_t+p_t\partial_y)/h\). Assume the side-flow core has \(p_t>0\) and strict physical radial clearance on every trajectory starting at \((I_0,T,x,y_a)\), for all original labels \((T,x)\in[t_0,t_1]\times[x_-,x_+]\). In physical \(y\) the planar velocity is \((q/p_t,-p_y/p_t)\) in \((I,t)\). Let \(\Gamma(x,T,a)\) be the actual planar position at \(y=y_a+(y_b-y_a)a\), \(0\le a\le1\). Literal \(y\)-collars give stationary planar arcs near both endpoints of \(a\), and the planar arcs are \((I_0,T)\) on the time and \(x\) side collars. The half-square and positive \(p_t\) give finite actual \(Z\)-time for the compact sweep. E81's core formula with true elapsed \(Z\)-time \(\tau(T,x,Y)\) and physical \(y=Y\) is
\[
         b_{\rm core}=dx\wedge d\tau,\qquad
         \rho_{\rm core}=\tau_Y=h/p_t>0,qquad q_{\rm core}=0 .
\]
In particular, the actual planar time coordinate can turn or fold while the marked label \(T\) remains valid.

On the literal upper rim put \(C(x,T,s)=\Gamma(x,T,1-s)\), \(s\in[0,1]\), and set \(y=Y\), \(s=s(Y)\) increasing from zero to one. Write \(\omega_{It}=dI\wedge dt\), \(c_x=\omega_{It}(C_x,C_s)\), \(c_T=\omega_{It}(C_T,C_s)\). In the \((T,x,Y)\) labels the pulled-back trace is
\[
 b_{\rm rim}=(1+s' c_x)\,dx\wedge dY
      +\omega_{It}(C_T,C_x)\,dT\wedge dx+s'c_T\,dT\wedge dY .
 \tag{1}
\]
Thus only the negative sign of \(c_x\) spends the rim width. Put \(m(s)=\max_{T,x}[-c_x(T,x,s)]_+\). A sufficient and necessary condition for a smooth nondecreasing scalar schedule with stationary end collars and strict slice sign on a literal rim of available length \(L_{\rm r}\) is
\[
                     \int_0^1 m(s)\,ds<L_{\rm r}.                    \tag{2}
\]
Indeed a successful schedule gives \(s'm(s(Y))<1\) everywhere, and integration in physical \(Y\) proves necessity including schedules with flat portions. For sufficiency take a smooth strictly positive majorant \(m_0>m\) with \(M_0(1)<L_{\rm r}\), where \(M_0(s)=\int_0^s m_0\). Use \(s(Y)=M_0^{-1}(M_0(1)\beta_0(Y))\) for a smooth increasing ramp \(\beta_0\) from zero to one with stationary ends and \(M_0(1)\|\beta_0'\|_\infty<1\). The latter exists by using an almost constant nonnegative derivative of integral one in the rim. This reserves a margin at both joins and gives uniform positivity in (1). Equivalently one may first shorten the physical rim slightly, keeping (2) strict. The actual radial and time support of the replays is the range of the measured arcs themselves. The schedule uses \(y\)-width, and neither time scheduling nor the replay spends any new radial width. The required literal free rim must contain the whole compact replay at every tested \(Y\).

## Signed cost and an explicit relative ambient isotopy

The mixed coefficient of the whole closed piece is zero in the core and \(s'c_T\) on the replay. Let
\[
      K(T,x,s)=\int_0^s c_T(T,x,z),dz .
\]
The column primitive of the \(TY\)-coefficient is zero before the rim, equals \(K(T,x,s(Y))\) in it, and has final value \(K(T,x,1)\). Thus the signed E61–E73 inverse bound \(\int\max(-P)\,dT\), where \(P=K-\theta K(T,x,1)\) and \(0\le\theta\le1\) is the normalized column mass, is at most
\[
    \int_{t_0}^{t_1}\max_{x,s}\max\{-K(T,x,s),\ K(T,x,1)-K(T,x,s)\}\,dT .
 \tag{3}
\]
The formula includes the core and collars of the spatial \(Y\)-column by extending \(s=0\) below the replay and \(s=1\) above it. Formula (3) is independent of the schedule. The sharper signed bound involving \(\theta\) can depend on it. A strict bound by \(2T_*d_*\) gives a smooth stationary-end generator of the absolute inverse supported in the same fixed transverse rectangle and with negative height strictly less than the actual inward \(I\)-width \(d_*\) in the slot of duration \(2T_*\). This uses the E61 arbitrarily small edge support correction and time scheduling. The time variable in (3) is the original entrance label \(T\), which agrees with physical \(t\) on both outer time collars and is the reference time after the relative pullback. No physical monotonicity of \(t\) inside a planar arc is needed.

For the explicit isotopy choose one smooth arch \(A(Y)\in[0,1]\) that equals the actual affine \(a\) in the core except on its stationary end collars, equals \(1-s(Y)\) in the replay, and equals zero near the two exterior \(y\) edges. Paste with a plateau near the upper join. Flatten the affine core only where the whole family of planar arcs is stationary, so the closed cut at the final parameter has exactly the core used above. For \(0\le v\le1\) take the embeddings with planar component \(\Gamma(x,T,vA(Y))\), holding \(x,Y\) fixed. For fixed \(x,Y\) this is the image of the entire marked planar initial line under a smooth planar ODE diffeomorphism at a single common stage \(vA(Y)\). It is injective with nonzero derivative in \(T\). The independent coordinates \(x,Y\) prove the full embedding even through folds of the time projection. At all times the changing points stay inside the same actual compact range of the arcs, and all external collars are fixed in the original labels. The smooth arch also gives smooth joins for intermediate \(v\), even if the planar arc is changing at \(a=v\).

To extend this isotopy to both sides of the cut, cut off the planar \(a\)-dependent vector field in an open neighborhood of the compact range of the measured arcs where \(p_t>0\), with value one near the range and zero near the radial ends. The cutoff can depend on \(a\). In the scaled \(a\)-parameter the uncut field is \((y_b-y_a)(q/p_t,-p_y/p_t)\) evaluated at \(y=y_a+(y_b-y_a)a\). On the time and \(x\) side collars it already vanishes. Its cut-off planar flow \(\mathcal G_{x,a}\) is a smooth family of diffeomorphisms, agrees with the actual arc map on the initial line by uniqueness, and is the identity outside the buffered support. On the physical product use
\[
     (I,t,x,Y)\longmapsto\bigl(\mathcal G_{x,vA(Y)}(I,t),x,Y\bigr) .
\]
It is an orientation-preserving diffeomorphism, fixes all outer collars including corners and extends by identity to the auxiliary Cartesian ball. Compactness gives a two-sided neighborhood of the original cut on which the construction is smooth. This preserves \(C,J\), the later slot, both native attachments and every original held exterior germ. No appeal to an isotopy of an arbitrary folded hypersurface is needed here. The flux of the displaced cut may differ from the flat one, but for complete passage of the pulled-back piece its defect is the integral of its side-normalized action. The full marked absolute inverse corrects that defect with the opposite sign, just as in E76. Under the strict slot bound the E60 inward cutoff and full relative collar comparison give the native primitive on a smaller two-sided collar in the original mark. The curved face restrictions remain \(\eta-I_0\,da_b\) and \(\eta+I_0\,da_b\). This conclusion uses the whole first-box comparison data and gives no claim about traversal of the original native curved gate.

## Positive folded control on separate literal labels

As in E66 choose a genuine \(B_V\) for a smaller \(V\Subset U\) and a literal label cylinder with its \(x\)-projection strictly separated from \(\overline V\) through the tested band. Choose a compact time pocket about \(t_c\) and a first-box \(y\)-pulse inside the nominal \(U\) over these labels. Reserve the upper literal rim above it. Choose \(0\le\beta\le1\) smooth with compact support in the separated \(x\)-interval and a plateau equal to one, and choose \(g\ge0\) smooth supported strictly in the core with \(\int g(y)\,dy=1\). Let \(u=I-I_0\), \(v_t=t-t_c\), and add the real one-form
\[
                       \delta B=\beta(x)g(y)G(u,v_t)\,dy
\]
to \(B_V\) in this pocket. The compact support in \(I,t\) comes from \(G\) and fits strictly inside the positive physical band and time interval. The lifted cut support stays inside \(U\setminus\overline V\) with strict margins and keeps \(C,J\). On the support the underlying form is literal and direct differentiation gives
\[
 \begin{aligned}
 d(B_V+\delta B)&=du\wedge dt+(1+\beta'gG)\,dx\wedge dy
                +\beta g\,(G_u du+G_{v_t}dt)\wedge dy,\\
 p_t&=1,\qquad h=1+\beta'gG .
 \end{aligned}
\]
Take a compact radial \(G_0\) on the unit \((u,v_t)\)-disk with \(G_0'(r)/r=\pi\) near its center and smooth cutoff towards the exterior. In the actual pocket use \(G(u,v_t)=\epsilon_I\epsilon_t G_0(u/\epsilon_I,v_t/\epsilon_t)\). This is the symplectic planar scaling that conjugates the normalized Hamiltonian flow to that of \(G_0\) on the unit disk. Choose the positive physical scales so the closed scaled support has strict \(I,t\) clearance and \(\|\beta'\|\|g\|\epsilon_I\epsilon_t\|G_0\|<1\). The perturbed square is then positive throughout. The actual Hopf flux of the flat physical cut remains \(\pi^2s_0^4\) without a moment condition. Indeed the tangential \(\delta B\) contains \(dy\), as does its tangential differential, and the background cut curvature on the support is \(dx\wedge dy\). By Stokes the flux difference is \(2\int\delta B\wedge dB_V+\int\delta B\wedge d\delta B=0\) on the cut. The perturbed ball is a genuine admissible E57 comparison for the nominal \(U\), with no changes on the residual labels of \(V\).

In the convention \(\iota_{X_G}(du\wedge dt)=dG\), its planar \(y\)-flow is the time-\(\beta(x)\mathcal A(a)\) map of \(X_G\), where \(\mathcal A(a)=\int_{y_a}^{y_a+(y_b-y_a)a}g(y)\,dy\). The ellipse is invariant, so the actual return is compact, \(y\) is monotone and the true \(Z\)-time is finite. At an \(x\) on the unit plateau the upper return reverses \(T-t_c\) near zero by the half-turn, and fixes it outside the scaled support. An ordinary nondegenerate fold can also be arranged. In unscaled radius choose the rotation magnitude \(\alpha(r)=G_0'(r)/r\) with \(\alpha(r_0)=2\pi/3\), \(\alpha'(r_0)=\cot(2\pi/3)/r_0\) and \(\alpha''(r_0)=0\) at any selected transition point \(r_0\in(0,1)\). A local affine piece of this slope joins smoothly to the constant plateaus. Define \(G_0(r)=-\int_r^1 z\alpha(z)\,dz\) for \(r\le1\), zero outside. Then the physical time projection on the positive half-axis is the scaled version of \(r\cos\alpha(r)\), whose derivative vanishes and whose second derivative is positive at \(r_0\). The planar output arc is still an embedded arc at that point.

Put \(S(T)=G(0,T-t_c)\). In the reverse rim \(C_x\) and \(C_s\) are parallel to \(X_G\), so \(c_x=0\). The same contraction gives \(c_T=\beta(x)\mathcal A'(1-s)S'(T)\). Consequently
\[
 K(T,x,s)=\beta(x)S'(T)(1-\mathcal A(1-s)),
 \qquad
 \text{bound (3)}\ \le\ \|\beta\|_\infty\int|S'(T)|\,dT .
\]
The last bound scales by \(\epsilon_I\epsilon_t\) and fits any fixed positive strict slot budget for sufficiently small scales. The slice coefficient is exactly one on the reverse rim, so every positive reserved literal rim width allows its scalar schedule. Both statements concern this particular separated member and its tested labels.

In fact the absolute inverse on this closed control cylinder has cost zero. Let \(L(Y)\) be the arch of Hamiltonian time without \(\beta\), equal to \(\mathcal A(a(Y))\) on the core, \(\mathcal A(1-s(Y))\) on the rim and zero beyond. Extend \(g(Y)\) by zero outside the core and put \(r_{\rm rim}(Y)=L'(Y)-g(Y)\), supported in the rim. Since \(G\) is constant along its own flow, the true core time is \(\tau=Y-y_a+\beta'(x)\mathcal A(a(Y))S(T)\). Combining the core and rim formulas gives, in the fixed reference labels,
\[
 \rho=1+\beta'g S,qquad b_{Tx}=-\beta' L S',qquad b_{TY}=-\beta r_{\rm rim} S' .
\]
The transverse characteristic as a function of \(T\) solves
\[
 \frac{d(x,Y)}{dT}=S'(T)
       \frac{(\beta r_{\rm rim},-\beta' L)}{1+\beta'gS(T)} .
\]
Solve the same transverse equation with independent scalar \(z\), replacing \(S(T)\) in the denominator by \(z\) and dropping \(S'(T)\). It is a smooth relative ODE on the whole interval from the minimum to the maximum of \(S\), since the square margin makes the denominators positive there and the vector vanishes on common side collars. Its solution based at \(z=0\), evaluated at \(z=S(T)\), solves the displayed marked equation even when \(S\) turns. Because \(S=0\) near both temporal faces, the full absolute longitudinal exit on these separated labels is the identity. Its inverse is generated by zero. The associated side-zero action vanishes by the action differential, so the flux of the folded closed cut equals the required flux on this region too. E60's relative reconstruction needs no nonzero later-slot pulse on these labels. This is compatible with the genuine fold of the earlier *side* egress.

On the original residual labels no strict two-sided sweep or recorded planar side arcs and derivatives are available. E85 removes the oriented-output-graph premise when its two strict measured budgets and literal rim are available. Neither the coefficient enclosures nor those budgets have been evaluated for the whole original comparison. The analytically controlled folded label cylinder leaves \(V\) and its unknown data untouched. E40 and E41 retain the [sole register's](../REGISTER.md) full-data and compact-carrier prerequisites.
