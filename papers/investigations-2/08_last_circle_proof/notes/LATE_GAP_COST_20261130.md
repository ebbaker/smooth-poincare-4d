# The action budget for a general graph on the second-gap annulus

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The lead chat records GPT-6.2 Astra/ultra. Input checkout `55f7b9737ede`, [B39 endpoint](JOINT_ANGULAR_STEP_20261130.md) SHA-256 prefix `1bc56b2451aa`, [inward cutoff](INWARD_CUTOFF_20261130.md) `cf0c14554c8e`. The [issued B40 request](../research-progress/handoffs/REQUEST_LATE_GAP_COST_20261130.md) fixes the two charts, one slab and one physical disk. The estimates below are analytic on each fixed marked preparation admitted by B39.

The collar limits the integral of a graph height. It also limits action recovery on the original angular lift. It gives no bound on the number of extra negative turns of a characteristic. One smooth outward addition of arbitrarily small amplitude makes the two *selected* B39 minimizing launches close with positive first-period actions. We can prescribe a third height on that same graph so that the original section disk contains a negative first-period orbit. Its normalized time measure rules out outward positivity on the constructed boundary.

## The two physical passages

Use the original smooth oriented Riemannian puncture, fixed pole and signed compact-frame coefficient in \(\Lambda^-_p\), exact self-dual form \(\Omega=d\alpha\), standard end, line, cap and attaching collar. The known parametrized ball contains the whole twisted zero circle \(Z\) and its spanning disk \(\Delta\). In the prepared flat double cover \(f=\rho^2/2-z_{\rm ax}^2,\ h=z_{\rm ax}\rho^2,\ N^2=\rho^2+z_{\rm ax}^2\). Increasing \(b=e-t\) follows the outward characteristic. Fix the ambient primitive \(\alpha=(P/\ell-f)dt-h\,d\phi\), \(P=\int_Z\alpha>0\). The deck map sends \((t,\phi,h)\) to \((t+\ell,-\phi,-h)\). This is the primitive for all open integrals below. [Taubes, flat form (1.1)–(1.3)](https://arxiv.org/pdf/math/9901142#page=2) · [Marked tube and compact side](SWEPT_TUBE_BALL_20261130.md)

On the middle third of the positive second gap use the full angle circle, \(h\in I^+\), and the embedded signed vertical collar of B39, with half-width \(c\le R^2\). The base length is \(D=(3\ell/4)/3=\ell/4\). Write the new graph as \(F=F_L(h)+G(b,h)\), where \(G\) is smooth, flat at the support boundary, zero outside this slab and height interval, and \(\|G\|_\infty<c\). It is the **total** height above the round face. Denote the B39 height by \(G_\delta=\delta l'(b)H(h)\) and its integral by \(S_\delta=\delta H\). On the core \(I\), \(H(h)=h-h_c>0\). Thus an addition starting from B39 is \(G-G_\delta\). Extend by the deck map. For each fixed graph choose a vertical cutoff equal to one on the compact range swept from zero to \(G\), supported in the open collar. Translation by its cutoff field maps the old compact side to the new one and fixes the protected sets. Interpolation between \(G_\delta\) and \(G\) stays inside the same collar. The whole circle in each slice is needed for paths with many turns. [Clearance, including the full disk and the other sheets](JOINT_ANGULAR_STEP_20261130.md#where-the-two-passages-meet)

Use \(x=(h-h_*)/L^3\) and the original lifted angular coordinate \(q\), with \(\pi n\) added per visit. In chart \(i\), \(q=q_i+\epsilon s,\ 1\le s\le3\). At post-shear height \(u\) the actual launch is \((u-\tau k_i(q),q)\), where \(\tau=5/4,\ k_i=-\bar H_i'/L^3\) at the final inward cutoff. Assume the whole shear segment is on its height plateau and the complete paths lie in the certified physical strips. They include positive time on the first-gap rounding. With \(z'=(u,q)\), let \(T\) be the old pulse and drift, and let \(S_d^{\rm ang}\) be translation in angle.

| Chart | Actual outgoing rounded endpoint | Second inlet | Complete control map and raw primitive |
|---|---|---|---|
| 1 | \(P_S\Phi_{B_{\rm sh}}^\sigma i_1(z')\) | \(S_\sigma^{\rm ang}Tz'\) | \(R_1=T S_\sigma^{\rm ang}T=(X_1,Q_1)\), \(\mathcal A_1=j_0(z')+j_0(S_\sigma^{\rm ang}Tz')-h_*\sigma\) |
| 2 | \(P_S i_2(z')\) | \(Tz'\) | \(R_2=T^2=(X_2,Q_2)\), \(\mathcal A_2=j_0(z')+j_0(Tz')\) |

Here \(j_0\) is the complete old half-return integral. The first pulse starts at the actual launch. On the first-gap insertion the trajectory follows the control at its running material label, then takes the outgoing ramp from \(z'\). The two control endpoint primitives cancel at their respective labels, and the insertion contributes \(\tau\bar H_i(q)\). The first chart retains \(-h_*\sigma\) once. The mate's retraces recover their own exits. The second pulse sets \(h=h_*+L^3 X_i(u,q)>0\). Every such height stays constant on the late slab and the round suffix. [Two true ramps and endpoint primitives](INWARD_CUTOFF_20261130.md#both-physical-exits-and-the-primitive-at-the-changed-endpoint)

## A scalar integral, its derivative and the winding

Put \(S(h)=\int G(b,h)\,db\). Along the slab \(\dot h=0,\ \dot\phi=F'_L+G_h\) in base time. The additional angle is \(S'(h)\). The pulled-back primitive is \((F-P/\ell)db-h\,d\phi\). Its extra integral is \(S(h)-hS'(h)\), including the changed angular endpoint. The remaining round drift has equal duration and raw integral at equal height. Thus the full action at a physical launch, with its two closure tests, is
\[
\begin{aligned}
 V&=\mathcal A_i(u,q)+\tau\bar H_i(q)+S(h)-hS'(h),\\
 Q_i(u,q)+S'(h)&=q+2\pi j,\qquad
 r_i(u,q):=u-X_i(u,q)-\tau k_i(q)=0.                         \tag{1}
\end{aligned}
\]
Only the first equation of closure is used to speak of an angle-matched value. The physical angular increment of a closed two-visit orbit is \(2\pi(j-n)\). In particular the original clockwise orbit has \(j=0\). A continuous family of matched points has constant integer \(j\).

On the old twist chart \(Q_{i,u}<0,\ |Q_i-q|<\pi\). At fixed \(q\) let \(u(t)\) solve \(Q_i(u(t),q)=q-t\), and write \(h(t)=h_*+L^3X_i(u(t),q)\). The auxiliary \(t\) here is an angular displacement. At a matched point put \(a=q-Q_i(u,q)\), so \(S'(h)=a+2\pi j,\ h=h(a)\). Require the segment between \(u(0)\) and \(u(a)\) to stay in the same physical twist strip, with guarded output heights and cleared upstream plateaux. Write \(V_{i,0}(q)\) for the inward-cutoff equal-angle value before B39. From \(d\mathcal A_i=R_i^*\beta-\beta,\ \beta=-(h_*+L^3x)dq\), the derivative of the old raw action at fixed \(q\) with respect to \(t\) is \(h(t)\). Integrating and using (1) gives
\[
 V-V_{i,0}(q)
 =S(h)-2\pi jh+\int_0^a [h(t)-h]\,dt.                         \tag{2}
\]
The subtraction of \(h\,a\) is essential for either sign of \(a\). For comparison directly against the B39 endpoint the right side becomes
\[
 V-V_{i,\delta}(q)
 =(S-S_\delta)(h)-2\pi jh+\int_\delta^a [h(t)-h]\,dt,           \tag{3}
\]
on its common core, assuming the segment to \(u(\delta)\) is cleared. Equivalently \(V_{i,\delta}-V_{i,0}=\int_0^\delta(h(t)-h_c)\,dt>0\). The latter identity allows use of the slightly shorter bound in (2) also against B39.

For a finer comparison, interpolate \(S_\lambda=S_\delta+\lambda(S-S_\delta)\). On any differentiable continuation at fixed \(q,j\),
\[
 \partial_\lambda V_\lambda=(S-S_\delta)(h_\lambda).            \tag{4}
\]
Indeed the old action contributes \(-h_\lambda Q_{i,u}\dot u\). Differentiating the new endpoint term contributes \((S-S_\delta)-h_\lambda[(S-S_\delta)'+S_\lambda''\dot h]\). The angle equation makes the bracket plus \(Q_{i,u}\dot u\) zero. On a smooth family of fully closed orbits a varying \(q\) adds \(L^3r_i\dot q=0\). If whole sheets over the same interval continue through the interpolation, the pointwise width bound from (4) passes to compact minima without differentiating a minimizing label. Attainment by closed orbits still needs a closure argument.

## How much action fits

On \(N<2R\), \(f=(N^2-3z_{\rm ax}^2)/2<2R^2\), while \(F_L=L^2(1-3v^2)/2>0\) on the old guard \(0<v<1/\sqrt3\). The upper bounds on \(S\) from the exact tube and the cleared collar are respectively
\[
 S(h)< 2DR^2\le P/4,\qquad |S(h)|< Dc\le P/8.                  \tag{5}
\]
The tube gives a one-sided bound. The collar supplies the two-sided bound and the embedded compact side. We used \(P\ge2\ell R^2\). Formula (4), since \(S_\delta\ge0\), gives the sharper upper bound \(Dc\) on the gain along a regular straight continuation from the B39 endpoint.

Let \(w_h\) bound the oscillation of the intermediate heights, so \(w_h\le h_{\max}=2L^3/(3\sqrt3)\). With \(R=12\ell/(13\pi n),\ L\le9R/8\),
\[
 \pi h_{\max}/P\le \kappa/n,\qquad
 \kappa=729/(1664\sqrt3)<33/128<1/3 .
\]
For **any matched point in the stipulated strip**, (2) bounds its gain over the old value at that \(q\) by
\[
 V-V_{i,0}(q)\le S(h)+\pi w_h+2\pi(-j)_+h_{\max}.              \tag{6}
\]
For \(j\ge0\) this is below \((1/8+1/(3n))P\) in the collar, or \((1/4+1/(3n))P\) from the exact-tube ceiling alone. The same estimates apply for \(j=0\) with either sign of \(S'\). The direction \(S'\ge0\) at a matched height suffices for \(j\ge0\). An outward graph \(G\ge0\) carries no such sign condition on \(S'\). Even \(-n\le j<0\) costs at most \((1/4+3\kappa)P<131P/128\) by the tube ceiling alone. A bound for arbitrary negative integers would have to control the last term of (6).

For scale, all pre-step sheet values satisfy \(V_{i,0}<A_i+P/512\), with \(A_1<-534P/512,\ A_2<-535P/512\). Consequently **every** return that actually closes in the compared region with \(j\ge -n\) is negative. If a whole new matched sheet with \(j\ge-n\) covers the old minimizing labels and its minimum closes, evaluate (6) at an old minimizer and then minimize. The gain in attained closed action is below both B39 deficit bounds, \(1065P/1024\) and \(1069P/1024\) in phases 1 and 2. At other labels the pointwise bound applies directly. [B38 uniform bound](INWARD_CUTOFF_20261130.md#the-complete-sheet-and-its-endpoint-measurements) · [B39 minimum deficits](JOINT_ANGULAR_STEP_20261130.md#attained-actions-against-the-two-deficits) · [Independent budget replay](../reviews/LATE_GAP_BUDGET_REPLAY_20261130.md)

## When a negative value gives a closed orbit

In a smooth projected sheet of (1) at fixed \(j\), restrict the full action to \(q\). Its derivative is \(L^3r_i\), by the primitive at the actual outgoing and incoming endpoints. Thus an interior extremum closes in height as well. It suffices to bracket the angle equation at the two sides of a physical \(u\)-strip, keep \(Q_{i,u}+S''(h)L^3X_{i,u}<0\) there, and have \(r_i<0\) at the left \(q\)-endpoint and \(r_i>0\) at the right. Then the sheet is single valued and a minimum is interior. More generally a continuous matched path with opposite height mismatches at its ends contains a closed orbit.

There is also a two-dimensional test that allows folds. Use the inherited uniform \(-Q_{i,u}\ge\gamma>0\), and take the curved rectangle \(u=v_i(q)\pm\eta_0\) about \(Q_i(v_i(q),q)=q\) inside the certified strip. For phase 1 use \(1\le s\le3/2\), for phase 2 use \(2\le s\le3\). On their center lines the endpoint mismatches, in units \(\epsilon a_{i,s}\), are \((-1/4,3/2)\) and \((-9/8,3)\), where \(a_{i,s}\ge0.99a_i>0\). Take \(J=\max |1-X_{i,u}|\) and \(J\eta_0<\epsilon\min_i a_i/8\), retaining both strict signs on the full end faces. If on the two height sides
\[
 |S'(h)-2\pi j|<\gamma\eta_0,                                   \tag{7}
\]
the angular residual \(Q_i-q+S'-2\pi j\) is positive on the lower \(u\) side and negative on the upper one. The pair of residuals is homotopic on the boundary, without a zero, to the two signed affine coordinates of the straightened rectangle. That boundary map has absolute degree one, so the two residuals vanish simultaneously in the interior. This gives an actual negative two-visit orbit on each chart with the tested sign and winding budget, even when the new angle equation fails to project regularly. It also suffices to check these four signs directly. Neither (5) nor the old twist bounds \(S'\) or \(S''\). An open negative primitive or a stationary value in a parametrization with \(dq=0\) does not certify height closure. [Independent closure and degree replay](../reviews/LATE_GAP_CLOSURE_REPLAY_20261130.md)

A sufficient test using only the oscillation of \(S\) is available if one can verify a common rectangle in *physical* \((q,h)\) coordinates. Where \(X_{i,u}\ne0\), use \(u=u(q,h)\) and set
\[
 W_i(q,h)=\mathcal A_i(u,q)+\tau\bar H_i(q)+h(Q_i(u,q)-q).
\]
Its differential is \(L^3r_i\,dq+(Q_i-q)\,dh\). Thus a critical point of \(W_i+S-2\pi jh\) closes and its critical value is the actual action. If \(X_{i,u}>0\) on a connecting strip then \(W_{i,hh}=Q_{i,u}/(L^3X_{i,u})<0\). Maximizing the old \(W_i\) at fixed \(q\) improves (6) to \(S(h)-2\pi jh\).

For existence at \(j=0\), suppose the two \(q\) sides have the strict mismatch signs above. Require a lower height band of width \(w_-\) with \(Q_i-q\ge\nu_->0\) for every \(q\), and a disjoint upper band of width \(w_+\) with \(Q_i-q\le-\nu_+<0\). If \(\operatorname{osc}S<\min(\nu_-w_-,\nu_+w_+)\), the mean value theorem supplies a common lower height with \(S'>-\nu_-\) and a common upper height with \(S'<\nu_+\). The rectangle between them has the four degree signs. To cover every graph in the collar using this argument, compare the actual band margins with \(2Dc\). B39 establishes curved strips in the old input labels. A pair of common output-height bands with the required product margins remains to be verified. [Mixed-coordinate test and fold construction](../reviews/LATE_GAP_CLOSURE_REPLAY_20261130.md)

For each closure, \(b\) increases strictly and the one-base visit has positive height, whereas the deck map reverses it. Therefore the two-base period is the first. Let \(T_{\rm in}(z)\) be the actual inward-cutoff time at that launch, including both ramps, pulses and gaps. The new period is
\[
 T_G(z)=T_{\rm in}(z)+\int_{\rm slab}(J_{F_L+G}-J_{F_L})\,db,\qquad
 J_F=\frac{\sqrt{D_N+F_t^2+F_\phi^2/\rho^2+\rho^2D_NF_h^2}}{D_N},
 \quad D_N=\rho^2+4z_{\rm ax}^2 .
\]
Evaluate the metric variables on their respective graphs. The suffix is round and azimuth-independent. Every smooth graph in its compact collar has finite positive traversal time. The widths impose no uniform upper bound on derivatives in this formula. Each periodic probability has mean \(V/T_G\).

## Recovering both selected deficits on an outward graph

Take one *attained* closed B39 minimum in each chart and let their physical output heights be \(h_1,h_2\in\operatorname{int}I\). Their complete old actions \(m_i(\delta)\) are finite. At each distinct height prescribe the added slope \(d_i=-2\pi N_0\), where \(N_0\) is any integer larger than \(\max_i[-m_i(\delta)/(2\pi h_i)]\). Coincident heights use a single prescription. For any finite list of distinct target heights \(h_a\) and slopes \(d_a\), choose disjoint core intervals of half-width \(\eta_a\) and a nonnegative smooth cutoff \(\chi\le1\), compactly supported in \((-1,1)\), equal to one near zero. Put
\[
 B_a(h)=\chi((h-h_a)/\eta_a)
       \big[(|d_a|+1)\eta_a+d_a(h-h_a)\big],
 \qquad G=G_\delta+w(b)\sum_a B_a(h),                            \tag{8}
\]
where \(w\ge0\) is a smooth interior time bump of integral one. These additions are nonnegative and can have arbitrarily small supremum norm by choosing the widths *after* the slopes. They fit strictly in the original collar for every fixed \(N_0\). The translation isotopy therefore realizes an outward family on the original marked puncture.

At either selected launch the new angle differs by exactly \(-2\pi N_0\) in the lift. The second-gap exit modulo \(2\pi\), the height and the physical suffix agree at the section. The actual late paths make the extra turns. Their new first-period actions are
\[
 m_i(\delta)+ B_a(h_i)+2\pi N_0 h_i>0 .                          \tag{9}
\]
Taking \(N_0\) arbitrarily large disproves a winding-independent upper bound even for outward additions. In particular it is the signed winding that costs action in (6). The integer changes between the compared closed orbits because the fixed launches open during the interpolation. Formula (4) continues to hold wherever a fixed-integer sheet persists. Equation (9) concerns two specified launches on the new ball, with no claim about all its minima.

## The original disk on the same graph

Write \(R_{\rm in}=(X_D,Q_D),\ \mathcal A_{\rm in}\) for the inward-cutoff return from the original \(D_r\) in its \((x,y)\) lift, and \(h_D=h_*+L^3X_D\). Every launch reaches the core. On the whole disk
\[
 R_G=(X_D,Q_D+S'(h_D)),\qquad
 \mathcal A_G=\mathcal A_{\rm in}+S(h_D)-h_D S'(h_D).            \tag{10}
\]
With \(E=\sup_{D_r}|S'(h_D)|,\ B=\sup_{D_r}|S(h_D)-h_DS'(h_D)|\), the original pre-joint reference \(R_0,\mathcal A_0\) gives
\[
\begin{split}
 7mr/16-E\ \le&\ |R_G(z)-z|\ \le 5/8+E,\\
 |R_G(0,r)-R_0(0,r)|&\ge19mr/16-E,\qquad
 \sup_{D_r}|\mathcal A_G-\mathcal A_0|\le3P/64+B,\qquad
 \sup_{D_r}\mathcal A_G<-495P/512+B .
\end{split}
\]
For example \(E<7mr/16\) preserves the zero winding of the disk displacement by straight interpolation and excludes fixed points in every lift (\(mr\le1/4\)). The edge witness still exceeds \(3mr/4\). At \(G_\delta\), \(E=\delta<mr/32,\ B=h_c\delta<P/(1024n)\), giving the B39 edge witness \(>37mr/32\) and raw error \(<3P/64+P/(1024n)<519P/512\). For a general graph the original degree test requires both \(\sup_{\partial D_r}|R_G-R_0|<3mr/4\) and the one-sided \(\sup_{D_r}(\mathcal A_G-\mathcal A_0)<519P/512\). Width alone allows arbitrarily large \(E,B\) in (10). For a disk closure of index \(j\ge0\), however, \(S'(h_D)=2\pi j-(Q_D-y)\) and \(|Q_D-y|\le5/8\). Its action is strictly below \(-495P/512+P/8+(5/8)h_{\max}<0\). [Original degree test](SECTION_DISK_AND_FINITE_RETURN_20261130.md#raw-action-through-both-visits) · [Shifted physical disk map](ROUNDED_JOINT_PASSAGE_20261130.md#complete-return-and-comparison-with-both-thresholds)

Here is a **negative orbit in that disk on the same outward graph as (9)**. The upstream map there is \(U T^2 U^{-1}\), \(U(x,y)=(x,y+3r/2)\). Write \(q=y-3r/2,\ p=x-b_{\rm p}\sin(2q)\), and denote the old decreasing angular drift in \(T\) by \(g(p)\), \(g(0)=0\). To make the two height kicks cancel take \(g(p)=-2q\). At \(y=0\), \(q=-3r/2\) and \(p=x+b_{\rm p}\sin(3r)\). The guard has \(8b_{\rm p}<h_{\max}/L^3=2/(3\sqrt3)\), since it contains the full two-sided four-kick margin. There \(-g'\ge3\ell/L\ge26\pi n/9>9\). At \(x=-r\) one has \(g(p)>3r\), since \(p\le-(1-3b_{\rm p})r\); at \(x=0\) one has \(g(p)<0\). Hence a unique \(x\in(-r,0)\) gives \(p=g^{-1}(-2q)\). The old first leg then ends at angle \(-q\), the second restores height \(x\), and its residual angle is \(\xi=-2q+g(x)>0\), bounded by \(5/8\). Nearby \(y\) stay in the disk interior and
\[
 x(q)=g^{-1}(-2q)+b_{\rm p}\sin(2q),\qquad
 x'(q)=-2/g'(p)+2b_{\rm p}\cos(2q)>0.
\]
Thus choose such a disk launch with \(h_D=h_*+L^3x\) distinct from both selected \(h_i\). In (8) take the third slope \(d_D=-\xi-\delta\). The earlier two slopes remain unchanged. The total angle addition at this disk height is now \(-\xi\), so the original lift \(j=0\) closes. We may also choose \(B_D(h_D)<P/512\). Relative to the inward cutoff the gain is \(\delta(h_D-h_c)+B_D(h_D)+h_D\xi<P/512+(1/128+5/8)h_{\max}<37P/512\). Thus the disk action is \(<-458P/512\) while both phase actions satisfy (9). The new disk displacement now vanishes at an interior point. Its boundary degree would need its own boundary computation. [Independent disk construction and same-graph check](../reviews/LATE_GAP_CONTROLS_REPLAY_20261130.md)

## The matched controls and the global quantifier

On the same completed standard Gerig puncture take the two affine **compact sides** \(|Z_G|^2+|W-d_G|^2\le2+h_\pm\), \(h_+=(a_G+\delta_G)d_G^2,\ h_-=0\). Each is a parametrized ball containing the single small twisted zero. On a translated boundary the radial variable is \(Q=2+h_\pm+2d_G\Re W-d_G^2\), so \(d(b_G(Q)\alpha_0)\) includes \(2d_G b_G'(Q)d\Re W\wedge\alpha_0\) tangentially. Use the completed matching and its own units \(P_G=\kappa_G\epsilon_G^2,\ U=P_G\delta_G d_G^2,\ \tau_G=\pi\sqrt2/(\kappa_G\sqrt{\epsilon_G})\). At sufficiently small common \(d_G>0\) one trajectory on \(H_+\) has two consecutive negative raw steps. All invariant probabilities there nevertheless have mean \(\ge3U/(8\tau_G)>0\). On \(H_-\) one simple orbit has action \(P_G[-\pi a_Gd_G^2+O(d_G^4)]<0\). Gerig supplies the completed one-circle example and Taubes supplies the matching. The quantitative signs are the project's estimates on these particular insides. [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938v3#page=3) · [Taubes, §2, (2.6)–(2.7)](https://archive.intlpress.com/site/pub/files/_fulltext/journals/mrl/2006/0013/0004/MRL-2006-0013-0004-a006.pdf#page=3) · [Whole-sphere graph and signed controls](TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md)

On the actual example (8) with its disk prescription, let \(\gamma_D\) be the simple disk return. Its normalized physical-time measure yields
\[
 \inf_{\mu\ {\rm invariant\ probability\ on}\ \partial V_G}
        \int\alpha(K_G)\,d\mu
 \ \le\ \frac{\oint_{\gamma_D}\alpha}{T_G(\gamma_D)}<0 .
\]
All boundary primitives differ by an exact form on this three-sphere. The recognition route requires on **each** smooth type a marked cap-free known ball enclosing the entire zero set with a strictly positive lower bound on **every** invariant probability of its **whole** boundary. This one ball fails that test. The width, the two positive actions and the two-sheet degree test do not settle the general existence question. The [dated handoff](../continuation-notes/LATE_GAP_COST_20261130.md) identifies the outstanding native and same-current measurements with their owners. [Oriented whole-boundary criterion](ENCLOSING_BALL_AND_ACTION_20261129.md) · [McDuff, §5, Theorem 5.2 and Note 5.3](https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf)
