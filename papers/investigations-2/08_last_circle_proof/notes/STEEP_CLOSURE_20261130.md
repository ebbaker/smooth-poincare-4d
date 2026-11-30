# Steep angular changes on the marked second-gap annulus

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Lead chat GPT-6.2 Astra/ultra. Input checkout a3373c7d93f0, [B40](LATE_GAP_COST_20261130.md) SHA-256 prefix 35545f68a00d, [B39](JOINT_ANGULAR_STEP_20261130.md) 1bc56b2451aa, [inward cutoff](INWARD_CUTOFF_20261130.md) cf0c14554c8e. Analytic results on each fixed smooth marked preparation admitted by those inputs. [B41 request](../research-progress/handoffs/REQUEST_STEEP_CLOSURE_20261130.md)

Each of the two physical return charts contains a rectangle in angle and outgoing height. A pair of one-sided differences of the net graph integral on that rectangle suffices for a negative first-period orbit in the original lift. In particular a positive, input-dependent oscillation threshold works for both charts, without a bound on either angular change or its derivative. For the B40 outward bumps at the two selected minimizing launches, a second argument traces height closure through every intermediate winding. With sufficiently narrow supports the same graph has at least \(2(n+1)\) distinct negative first-period orbits on the two charts, even though both selected launches now have positive action. No slope has to be prescribed on the original disk for either result.

## The two physical exits and the primitive endpoint

Use the smooth oriented Riemannian puncture, signed compact-frame coefficient in \(\Lambda^-_p\), exact self-dual \(\Omega=d\alpha\), original marked pole, line, cap and attaching collar. The parametrized compact side contains the entire twisted zero circle \(Z\) and its spanning disk \(\Delta\). On the exact double cover use \(f=\rho^2/2-z^2,\ h=z\rho^2,\ \alpha=(P/\ell-f)dt-h\,d\phi,\ P=\int_Z\alpha>0\). The deck transformation is \((t,\phi,h)\mapsto(t+\ell,-\phi,-h)\). Forward base time is \(b=e-t\), smaller \(f\) is inside. On the same full-azimuth positive second-gap slab of length \(D=\ell/4\), take \(F_L+G(b,h)\), smooth with compact interior support for the change, extended by the deck map, \(\|G\|_\infty<c\le R^2\). B39's vertical collar realizes the changed parametrized ball with the protected sets in place. Write \(S(h)=\int G(b,h)\,db,\ S_\delta(h)=\delta(h-h_c)\) on the guarded core \(I\), and \(B=S-S_\delta\). These functions use physical \(h\). [Taubes, flat model (1.1)–(1.3)](https://arxiv.org/pdf/math/9901142#page=2) · [Original annulus and compact side](JOINT_ANGULAR_STEP_20261130.md#where-the-two-passages-meet)

Use \(\tau=5/4,\ h=h_*+L^3x,\ q=q_i+\epsilon s\). Write \(u\) for the post-shear height label and \(k_i=-\bar H_i'/L^3\) for the final inward shear. The first pulse starts at \((u-\tau k_i(q),q)\). During the first-gap insertion the trajectory follows the running material label on the actual rounded hold, then takes its outgoing ramp from \((u,q)\). The two exits and the ensuing second-pulse inlets are as follows.

| Phase | Rounded exit at the changed label | Second inlet | Old map and complete integral at \(\zeta=(u,q)\) |
|---|---|---|---|
| 1 | \(P_S\Phi_{B_{\rm sh}}^\sigma i_1(\zeta)\) | \(S_\sigma^{\rm ang}T\zeta\) | \(T S_\sigma^{\rm ang}T,\ \mathcal A_1=j_0(\zeta)+j_0(S_\sigma^{\rm ang}T\zeta)-h_*\sigma\) |
| 2 | \(P_S i_2(\zeta)\) | \(T\zeta\) | \(T^2,\ \mathcal A_2=j_0(\zeta)+j_0(T\zeta)\) |

Here \(j_0\) is the old half-return integral. The material endpoint primitives cancel at the changed labels, adding \(\tau\bar H_i(q)\) on the height plateau. Output \(x=X_i(u,q)\) is constant through the late slab and round suffix. The slab adds angle \(S'(h)\) and raw integral \(S(h)-hS'(h)\). In the original lift the two residuals and the action are
\[
 r=u-x-\tau k_i(q),\qquad F=Q_i(u,q)-q+\delta+B'(h),\qquad
 V=\mathcal A_i(u,q)+\tau\bar H_i(q)+S(h)-hS'(h).                 \tag{1}
\]
A physical two-visit closure has \(r=0,\ F=2\pi j\), hence actual angular increment \(2\pi(j-n)\). The comparison against the pre-B39 equal-angle value on a cleared segment to \(Q_i(v_i(q),q)=q\) is
\[
 V-V_{i,0}(q)=S(h)-2\pi jh+\int_0^{q-Q_i(u,q)}[h(t)-h]\,dt,    \tag{2}
\]
where \(Q_i(u(t),q)=q-t,\ h(t)=h_*+L^3 X_i(u(t),q)\). It follows by integrating \(d\mathcal A_i=R_i^*\beta-\beta,\ \beta=-(h_*+L^3x)dq\). B40 gives \(S<2DR^2\le P/4,\ |S|<Dc\le P/8,\ |q-Q_i|<\pi,\ \pi h_{\max}/P\le\kappa/n,\ \kappa=729/(1664\sqrt3)\). For \(j\ge -n\) even the tube bound gives gain \(<(1/4+3\kappa)P\) on these segments. This is below both B39 deficits \(1065P/1024,\ 1069P/1024\), and the uniform sheet estimates \(V_{1,0}<-533P/512,\ V_{2,0}<-534P/512\) give strictly negative action at every such closure. [Inward raw endpoints](INWARD_CUTOFF_20261130.md#both-physical-exits-and-the-primitive-at-the-changed-endpoint) · [B40 budget and endpoints](LATE_GAP_COST_20261130.md#how-much-action-fits)

## Constructing rectangles in outgoing height

Write \(b_{\rm p}>0\) for the scaled original pulse amplitude, \(g\) for the decreasing scaled angular drift, and \(d_1=\sigma,\ d_2=0\). Both old maps have the following exact mixed-coordinate inverse on their original material rectangles:
\[
 p=u-b_{\rm p}\sin2q,\quad t=q+g(p)+d_i,\quad
 x=p-b_{\rm p}\sin2t,\quad Q_i=t+g(x),\qquad
 t-g(x+b_{\rm p}\sin2t)=q+d_i .
\]
Both original visit cosines are positive throughout the retained rectangles, chosen before \(\epsilon\); the plateau is one fixed interval in material height per rectangle. Put \(A=X_{i,u}=1-2b_{\rm p}\cos(2t)g'(p)>1\). The inverse is \(u=x+b_{\rm p}(\sin2t+\sin2q)\). With \(E=Q_i-q+\delta\) at fixed mixed coordinates one obtains
\[
 t_q=A^{-1},\quad t_x=g'(p)/A,\quad u_x=A^{-1},\quad
 u_q=2b_{\rm p}(\cos2q+\cos2t/A),\quad
 r_x=E_q=A^{-1}-1\in(-1,0),\quad E_x=g'(p)/A+g'(x)<-3\ell/L .   \tag{3}
\]
The last bound uses the guarded round drift. [Original fixed rectangle and height segment rule](PAIRED_FOLDS_20261130.md#a-finite-kick-prescribed-from-the-physical-twist) · [Cosines at both visits](../reviews/PAIRED_FOLD_ACTION_REPLAY_20261130.md#twist-in-the-two-original-charts) · [Retained twist](../reviews/INWARD_CUTOFF_ACTION_REPLAY_20261130.md) · [Drift bound](SECTION_DISK_AND_FINITE_RETURN_20261130.md)

Write \(x_\delta(q)=X_i(v_{i,\delta}(q),q)\) for the ridge \(E=0\), and \(x_b(q)=X_i(v_i(q),q)\) for its old equal-angle version. Both have derivative \((A-1)/(g'(p)+Ag'(x))\) on their respective curves, strictly between \(-2b_{\rm p}\) and zero. Set \(D_i(q)=v_i(q)-x_b(q),\ a_i=D_i'(q_i)>0\). Along the old ridge \(D_i'=u_q+(u_x-1)x_b'>2b_{\rm p}\cos 2q\), so \(a_1>\sqrt2 b_{\rm p}\) because \(|q_1|<\pi/8\), and \(a_2>2b_{\rm p}\) at \(q_2=\pi\). For \(1\le s\le3\), \(D_i=\epsilon s a_{i,s}\), \(0.99 a_i\le a_{i,s}\le1.01a_i\). The old twist has \(-Q_{i,u}\ge\gamma\) and \(|1-X_{i,u}|\le J\) on the B39 strip. Hence
\[
 0<v_{i,\delta}-v_i\le\delta/\gamma,\qquad
 0<x_\delta-x_b\le(1+J)\delta/\gamma<\epsilon a_i/16,\qquad
 x_b<x_\delta<v_i .
\]
The mismatch on the shifted ridge differs from its old value by less than \(\epsilon a_i/16\). These comparisons use only the original B39 strip.

For phase 1 take \(1\le s\le10/9\). For phase 2 take \(2\le s\le s_*\), where \(s_*\) is the first zero of the actual \(k_2\) after \(s=2\). It exists in \((2,3]\) by the old shear values. The first kick also stays nonnegative throughout the chosen window. Indeed the inward cutoff \(\theta\) has \(-\theta'\le5/2\), equals \(29/8-(5/2)s\) on \([11/10,7/5]\), and \(\theta(10/9)=61/72\). Its shear is
\[
 \frac{k_1}{\epsilon}
 =\theta(s)(1+s^2)a_{1,s}/2+
   \theta'(s)\int_1^s(1+t^2)a_{1,t}/2\,dt .
\]
Bounding \(a_{1,t}/a_1\) by \(0.99,1.01\) gives \(k_1/(\epsilon a_1)\ge948337/1749600>0\) throughout and \(k_1/(\epsilon a_1)\le775901/1166400\) at \(10/9\). The first term of the lower bound uses \((1+s^2)/2\ge1\), and the right endpoint uses the exact integral of \((1+t^2)/2\) from 1 to \(10/9\). [Actual inward cutoff](INWARD_CUTOFF_20261130.md#geometry-on-the-given-ball) · [Independent rectangle arithmetic](../reviews/STEEP_RECTANGLES_REPLAY_20261130.md)

Let \(q_L,q_R\) be the two ends in the current chart, \(z^-=x_\delta(q_R),\ z^+=x_\delta(q_L),\ W=z^+-z^-\). The table entries are in units of \(\epsilon a_i\). For example the mate uses the original left mismatch \(-9\epsilon a_{2,2}/8\) and right mismatch \(s_*\epsilon a_{2,s_*}\); the same ridge error applies to both.

| Phase | Lower bound for \(-r(q_L,x_\delta(q_L))\) | Lower bound for \(r(q_R,x_\delta(q_R))\) | Upper bound for \(W\) |
|---|---:|---:|---:|
| 1 | \(37/200\) | \(192211/933120\) | \(\sqrt2/9\) |
| 2 | \(841/800\) | \(767/400\) | \(1\) |

Define \(I_x=(I-h_*)/L^3\). In each chart one explicit scaled padding is
\[
 \lambda_i=\tfrac12\min\left\{\epsilon a_i/100,\
 z^--\min_{[q_L,q_R]}x_b,\ \max_{[q_L,q_R]}v_i-z^+,\
 \operatorname{dist}([z^-,z^+],\partial I_x)\right\}>0.           \tag{4}
\]
The inequalities on \(x_\delta\) and the B39 core clearance make all four terms positive. The mixed rectangle is **the full product**
\([q_L,q_R]\times[z^--\lambda_i,z^++\lambda_i]\). The very thin curvilinear B39 strips, viewed alone, can have an empty common height intersection.

To check the physical paths over this product, let \(K_i\) be the supremum of the absolute old effective shear in the original paired-fold rectangle. The final shear satisfies \(|k_i|\le K_i\), and \(\tau K_i\ge(99/32)\epsilon a_i\) by the original value at \(s=2\). The fixed plateau contains the interval hull of all \(v_i(q),x_b(q)\) padded by \(\tau K_i\) on both ends. For a fixed \(q\) the inputs \(v_{i,\delta}\pm(W+\lambda_i)\) lie in the original plateau because \(\delta/\gamma+W+\lambda_i<\tau K_i\). Their outputs bracket the full required interval by \(X_{i,u}>1\). Thus the inverse is physical and \(|u-v_{i,\delta}|\le W+\lambda_i\). Also \(u-x\ge D_i-J\delta/\gamma-(W+\lambda_i)>0\), by (3) and the table (\(D_i\ge1.98\epsilon a_i\) on the mate). Since \(k_i\ge0\) and the output \(x\) belongs to the unpadded interval hull, \(x-\tau K_i\le u-\tau k_i\le u\). The launch, the hold and the full shear segment therefore stay in the original plateau. On the post-shear interval from \(v_i(q)\) to \(u\), all launches are likewise on the plateau by convexity and the original segment rule at \(v_i\). The monotonicity of \(X_i\) keeps its intermediate late outputs between \(x_b(q)\) and \(x\) in \(I_x\). This verifies the physical comparison in (2), including the actual exits. Finally \(|r_x|<1\) and each margin in the table exceeds \(W+\lambda_i\) in the corresponding physical scale. Thus \(r<0\) on the whole left face and \(r>0\) on the whole right face.

## Both height-band margins and the net integral

On the lower and upper bands take scaled intervals \([l_-,u_-]=[z^--\lambda_i,z^--\lambda_i/2]\) and \([l_+,u_+]=[z^++\lambda_i/2,z^++\lambda_i]\). Write \(H(x)=h_*+L^3x,\ w_i=L^3\lambda_i/2\). The worst angle margins times physical width are
\[
 w_i E(q_R,u_-),\qquad -w_i E(q_L,l_+).
\]
Each is at least \(3\ell L^2\lambda_i^2/4\) by (3). Integrating instead of taking the worst height gives the following two margins to compare to the *actual* integral on each chart:
\[
\begin{array}{c|c|c}
 &\text{signed difference to test}&\text{exact margin}\\ \hline
 -&B(H(l_-))-B(H(u_-))&
 M_{i,-}=L^3\displaystyle\int_{l_-}^{u_-}E(q_R,x)\,dx\\
 +&B(H(u_+))-B(H(l_+))&
 M_{i,+}=-L^3\displaystyle\int_{l_+}^{u_+}E(q_L,x)\,dx .
\end{array}                                                       \tag{5}
\]
These are quadratures in the original scalar inverse \(t-g(x+b_{\rm p}\sin2t)=q+d_i\) with the endpoints (4). Equivalently let \(W_i=\mathcal A_i(u,q)+\tau\bar H_i(q)+H(x)(Q_i-q)\); the lower margin is the upper minus the lower endpoint value of \(W_i+S_\delta\) at \(q_R\), and the upper margin is the lower minus the upper value at \(q_L\). Indeed \(\partial_h(W_i+S_\delta)=E\). Both signed areas satisfy
\[
 M_{i,\pm}\ \ge\ (3\ell/L)L^3
       \int_{\lambda_i/2}^{\lambda_i}v\,dv
       =9\ell L^2\lambda_i^2/8>0.                                \tag{6}
\]
Thus (5) specifies all four margins in terms of the frozen input, including different shifts and scales in the two phases. The preparation specifies geometric parameters and cutoff rules rather than universal numerical dimensions.

Require each signed difference in (5) to be **strictly less** than its margin. On the lower band integration then gives a physical height with \(E(q_R,x)+B'(H(x))>0\). Since \(E_q<0\), this holds there for every \(q\). On the upper band the same argument at \(q_L\) gives a height with negative residual throughout. Between these two cuts the left and right sides have \(r<0,r>0\), respectively. The map \((r,F)\) on the boundary deforms to two signed affine coordinates by straight interpolation preserving the designated sign on each face. Its degree has absolute value one, so there is a simultaneous interior zero. By (1)–(2) this is a negative \(j=0\) first-period orbit on each chart passing both comparisons. In particular \(\operatorname{osc}_I(S-S_\delta)<\min_{i,\pm} M_{i,\pm}\) suffices for both charts, including multiple or degenerate extrema and folded angle projections.

For arbitrary signed graphs the collar gives an upper bound \(2Dc+\delta w_i\) on the lower difference, \(2Dc-\delta w_i\) on the upper difference. The tube alone gives only a one-sided ceiling on \(S\). Neither supplies the required four strict inequalities. For the padding (4) one can see failure of the uniform lower-band test directly. The old ridge strictly decreases, so \(\min x_b=x_b(q_R)\). Thus \(x_b(q_R)<l_-<u_-<x_\delta(q_R)\), and \(0<E(q_R,x)<\delta\) on this band. In particular \(M_{i,-}<\delta w_i\). Even the admitted round profile \(S=0\) has lower signed difference \(\delta w_i\); its old negative orbits are known separately. This locates the failure at the attempted common angular cut on these bands. It leaves open the existence of a negative orbit for every graph at the full collar width. [Independent product margins and optimization on a specified rectangle](../reviews/STEEP_RECTANGLES_REPLAY_20261130.md)

One can also test the **total** net integral \(S\) directly on the same two material plateaux. Use the unshifted angular ridge \(x_b(q)\) in each of the same angular windows, let \(z_0^-=x_b(q_R),\ z_0^+=x_b(q_L)\), and take
\[
 \lambda_{i,0}=\tfrac12\min\{\epsilon a_i/100,\
    \operatorname{dist}([z_0^-,z_0^+],\partial I_x)\}.
\]
Put \(W_0=z_0^+-z_0^-\). Its upper bound is the one in the table, and the unshifted endpoint signs satisfy the tabulated bounds before the \(\delta\)-error allowance. The inputs \(v_i\pm(W_0+\lambda_{i,0})\) lie in the plateau and bracket the padded outputs. On the inverse \(u-x\ge D_i-W_0-\lambda_{i,0}>\lambda_{i,0}\) in both windows. Consequently even at \(x=z_0^--\lambda_{i,0}\) the true launch \(u-\tau k_i\) lies above \(z_0^--\tau K_i\) and at most \(u\). This proves the required material clearance including the comparison segment to \(v_i\). Apply (5) with \(z_0^\pm,\lambda_{i,0}, E_0=Q_i-q,\ B_0=S\). Both total-integral margins \(M^{(0)}_{i,\pm}\) are at least \(9\ell L^2\lambda_{i,0}^2/8\). Thus \(\operatorname{osc}_I S<\min_{i,\pm}M^{(0)}_{i,\pm}\) alone forces a negative \(j=0\) orbit on each chart, even when \(S'\) is steep. More generally each signed difference of \(S\) may be tested against its own margin. A comparison \(2Dc\le\min_{i,\pm}M^{(0)}_{i,\pm}\) would make this certificate uniform over the signed collar class. No such inequality is measured by the original preparation.

## Following height closure through both winding corrections

Choose any attained B39 minimum on each of the two whole sheets. Denote its label by \(q_0\) in the chart under discussion, its scaled output by \(x_0=x_\delta(q_0)\), and its physical height by \(H_i=H(x_0)\). The full minimizing windows are \(1<s<3/2\) and \(2<s<3\). The following argument covers selections beyond the narrower degree rectangles and arbitrary smooth mate cutoffs.

On the original fixed plateau write the height equation in post-shear variables as \(u-X_i(u,q)-\tau k_i(q)=0\). Its \(u\) derivative is \(1-A<0\). A unique local smooth height-closing curve passes through the chosen minimum, whether or not that minimum is degenerate. We claim it reaches a different physical output height through the cleared region. Follow it to the right as long as the output stays \(x_0\). Then its launch height is \(x_0\) and its post-shear height must be \(x_0+\tau k_i(q)\). Because \(x_b(q_0)<x_0<v_i(q_0)\), the whole interval \(x_0\pm\tau K_i\) lies strictly inside the fixed plateau, for every \(q\) in the full window. This includes either sign of \(k_i\). As long as output stays fixed its late height lies in the interior of \(I\). At a putative endpoint before the right edge the explicit label has a limit inside the same rectangle, where \(1-A<0\) gives continuation. The whole shear segment, actual rounded hold and open late core remain available in a neighborhood.

If the height were still constant at the right endpoint \(s_R=3/2\) or \(3\), then \(k_i=0,\ u=x_0\) there. The mismatch on its shifted ridge is at least \((0.99s_R-1/16)\epsilon a_i\). The distance from that ridge output to \(x_0\) is at most \(b_{\rm p}\epsilon\) or \(2b_{\rm p}\epsilon\), respectively, by (3) over the full windows. Both distances are strictly smaller than the corresponding mismatch. The segment between the two post-shear labels lies in the same original plateau, hence \(|r_x|<1\) on the output interval between them. The mismatch at \(x_0\) would be positive, contrary to closure there. This proves the claim. After any initial interval of constant height take a short cleared subarc reaching a distinct height. Along the constant part and this short extension, the post-shear interval to \(v_i(q)\) and the corresponding launch interval are in the same plateau by convexity. Its intermediate outputs stay in \(I_x\) by monotonicity of \(X_i\), as in the rectangle argument. Therefore (2) applies all along each selected path. The distinct endpoint can be chosen away from **both** selected heights, by continuity. [Independent trace on the two physical plateaux](../reviews/STEEP_WINDING_REPLAY_20261130.md)

Fix an integer \(N>\max_i[-m_i(\delta)/(2\pi H_i)]\), where \(m_i(\delta)<0\) are the two selected B39 actions. The deficits and \(2\pi n h_{\max}\le2\kappa P\) imply \(N>n\). At each distinct center \(H_a\) use precisely the B40 outward bump
\[
 B_a(h)=\chi((h-H_a)/\eta_a)
       [(2\pi N+1)\eta_a-2\pi N(h-H_a)],\qquad
 G=G_\delta+w(b)\sum_a B_a(h).
\]
Here \(w\ge0\) is a smooth interior time bump of integral one and \(\chi\) is supported in \((-1,1)\), between zero and one, equal to one near zero. A common center uses one bump. Choose widths after the paths and slopes, disjoint in \(\operatorname{int} I\), missing both path endpoint heights. Since \(0\le B=\sum B_a\le(4\pi N+1)\max\eta_a\), widths can ensure (5), \(\|w\|_\infty\|B\|_\infty<c-\|G_\delta\|_\infty\), and the disk estimate below on this same graph. Each selected launch now closes at \(j=-N\) with action \(m_i(\delta)+B(H_i)+2\pi NH_i>0\).

Along its height-closing path \(F\) starts at \(-2\pi N\) and ends at \(E>-\pi+\delta\) outside both supports. The intermediate value theorem gives a physical closure for every \(j=-N+1,\ldots,-1\). In particular (2) proves negative action for each \(j=-n,\ldots,-1\) on each chart. The two band comparisons give \(j=0\) as well once the widths are small enough. A fixed launch has only one lifted increment, the two charts are disjoint on the original positive entrance section, and each first period meets that sheet there once. Thus these are at least \(2(n+1)\) distinct negative orbits, in addition to the two positive selections. All windings here use the changed endpoint in (1). No assumption of monotone residual, uniqueness of the minimum or local nonflatness of the mate cutoff enters the trace.

## The original disk

Keep the original \(D_r\) in \((x,y)\), and its pre-joint references \(R_0,\mathcal A_0\). The inward map \(R_{\rm in}=(X_D,Q_D)=U T^2 U^{-1}\), \(U(x,q)=(x,q+3r/2)\), yields on the entire physical disk
\[
 R_G=(X_D,Q_D+\delta+B'(h_D)),\qquad
 \mathcal A_G=\mathcal A_{\rm in}+S(h_D)-h_D S'(h_D),\quad h_D=H(X_D).
\]
For general profiles the reference tests remain the uniform edge comparison \(<3mr/4\) for \(|R_G-R_0|\), and the one-sided disk action comparison \(<519P/512\) for \(\mathcal A_G-\mathcal A_0\). In particular the old edge witness is at least \(19mr/16-\sup_{D_r}|S'|\) and the uniform absolute raw error is at most \(3P/64+\sup_{D_r}|S-h_DS'|\), with functions evaluated at \(h_D\). The collar does not control these derivative terms. [Original disk and degree estimates](LATE_GAP_COST_20261130.md#the-original-disk-on-the-same-graph)

For the two-correction graph there is an exact disk check. With \(q=y-3r/2,\ p=x-b_{\rm p}\sin2q\), the original disk bounds give \(|q|,|q+g(p)|<\pi/4\). In detail \(r\le1/8,\ \sup|g'|\,r\le1/16,\ |p|\le(1+5b_{\rm p})r,\ b_{\rm p}<1/20\). Height closure therefore requires the intermediate angle to be \(-q\). Its locus and angular residual are
\[
 x_D(q)=g^{-1}(-2q)+b_{\rm p}\sin2q,\qquad
 \xi(q)+\delta+B'(H(x_D(q))),\qquad \xi=-2q+g(x_D(q))>0 .
\]
For each \(y\in[-r,r]\) test the scalar equation \(g(x-b_{\rm p}\sin2q)=-2q\) at \(x=-r,0\). At \(-r\), \(p\le-(1-5b_{\rm p})r\) so \(g(p)>9(1-5b_{\rm p})r>5r\ge-2q\). At zero \(p>0,\ g(p)<0\). These trial arguments lie in the guarded round interval by the original \(2r\) height margin. Monotonicity gives the unique root, and only its portion in the disk is used as a physical orbit. Differentiation, \(-g'>9\), and \(g(0)=0\) give \(0<x_D'<1/3,\ x_D<0,\ |x_D|<|q|/3\). In \(y\in[-r,r]\) the squared radius \(x_D^2+y^2\) decreases up to \(y=0\), is below \(r^2\) on \([0,r/2]\), and increases on \([r/2,r]\), exceeding \(r^2\) at both extremes. The disk locus is a single compact arc with strictly increasing height image \(J_D\); there \(0<\xi\le5/8\).

If a selected height belongs to the closed \(J_D\), the residual is negative at that center and positive at a nearby point along the arc outside both sufficiently narrow supports. This also works one-sided at an arc endpoint. Consequently the disk contains a \(j=0\) orbit. With \(\|B\|_\infty<P/512\) its action is \(<-458P/512\) by the B40 disk bound. If both centers miss \(J_D\), sufficiently narrow supports miss it and the residual lies in \((0,1)\), giving no closure there in any lift. For sufficiently narrow supports the original-lift boundary winding is half the sign at the upper endpoint minus half the sign at the lower one. Indeed \(X_D-x\) increases strictly in \(x\) at height closure, and the angular residual on the two edge crossings gives the degree. Each endpoint sign is negative exactly when that endpoint height is a center. The frozen estimates used here do not order the selected heights relative to \(J_D\). The two-sheet conclusion holds in either case. [Independent disk classification and winding](../reviews/STEEP_CLOSURE_REPLAY_20261130.md)

## Physical periods, matched controls and the whole boundary

For the outward characteristic \(\iota_{K_G}\nu=\Omega|_{\partial V_G}\), the elapsed time is the actual inward time at launch plus the late-slab difference \(\int(J_{F_L+G}-J_{F_L})\,db\), evaluated on the respective graphs. It is finite and positive on each smooth admitted graph. Forward base time increases strictly and the one-visit deck map reverses positive height, so the two visits give the first period. The periodic probability of any negative closure above gives
\[
 \inf_{\mu\ {\rm invariant\ probability\ on}\ \partial V_G}
 \int\alpha(K_G)\,d\mu\ \le\ V(\gamma)/T_G(\gamma)<0 .
\]
This excludes whole-boundary positivity on the particular parametrized balls certified here. The recognition question still asks for a cap-free parametrized ball enclosing the entire zero set with a strictly positive lower bound on **all** invariant probability means, for **each** smooth type. [Clock on each complete itinerary](LATE_GAP_COST_20261130.md#when-a-negative-value-gives-a-closed-orbit) · [Whole-boundary criterion](ENCLOSING_BALL_AND_ACTION_20261129.md) · [McDuff, §5, Theorem 5.2 and Note 5.3](https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf#page=18)

The matched controls are the two parametrized affine insides \(|Z_G|^2+|W-d_G|^2\le2+h_\pm\) on a single completed standard Gerig puncture, \(h_+=(a_G+\delta_G)d_G^2,\ h_-=0\). On the boundary \(Q=2+h_\pm+2d_G\Re W-d_G^2\); retain \(db_G(Q)\wedge\alpha_0\), including its \(2d_G b'_G(Q)d\Re W\wedge\alpha_0\) term. At the same small \(d_G\), \(H_+\) has two consecutive negative raw steps and every invariant mean is at least \(3U/(8\tau_G)>0\); on \(H_-\) a simple orbit has action \(P_G[-\pi a_Gd_G^2+O(d_G^4)]<0\). Here \(P_G=\kappa_G\epsilon_G^2,\ U=P_G\delta_Gd_G^2,\ \tau_G=\pi\sqrt2/(\kappa_G\sqrt{\epsilon_G})\). The bounds are the project calculations on these matched insides in their own clocks. [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938v3#page=3) · [Taubes, matching (2.6)–(2.7)](https://archive.intlpress.com/site/pub/files/_fulltext/journals/mrl/2006/0013/0004/MRL-2006-0013-0004-a006.pdf#page=3) · [Matched control checks](../reviews/LATE_GAP_CONTROLS_REPLAY_20261130.md#two-matched-gerig-insides)

The named-spheres child owns the native Miller–Schupp minus \(n=2\) ball localization with its reflected pole, signed column and ordered belts. Master-2 DEC/B07 and LCP B37 own the determinant-\(5h\), meridian-\(+1\), same-current shell or exterior measurement with its full trace. Neither input was used to select the rectangles or to realize the two-correction graph. [Native marked intake](../01_named_spheres_and_variants/notes/LCP_B21_NATIVE_BALL_INTAKE_20261129.md) · [Actual DEC input](../../../master-2/reviews/DEC_ACTUAL_MEASUREMENT_INPUT_20261129.md) · [B37 audit](../research-progress/REGISTER.md#b37--actual-input-audit-on-the-same-remainder-29-november)
