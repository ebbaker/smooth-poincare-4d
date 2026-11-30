# Height closure through the late winding corrections

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. B41-E2 of the frozen request at checkout `a3373c7d93f0`. The request specifies bounded GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable to this reader. Input SHA-256 prefixes are `35545f68a00d` (B40 graph and budget), `0bdd4ab4c96d` (B40 closure replay), `1bc56b2451aa` (B39 step), `cf0c14554c8e` (inward cutoff), `776caec0045e` (paired folds), `5801e6d2a43b` (paired-fold action replay) and `c034ce9cb9aa` (inward-cutoff action replay). [Request](../research-progress/handoffs/REQUEST_STEEP_CLOSURE_20261130.md) · [B40](../notes/LATE_GAP_COST_20261130.md) · [B39](../notes/JOINT_ANGULAR_STEP_20261130.md)

On every fixed B39 preparation, both phases give negative closed returns on B40’s two-correction graph, with widths sufficiently small after the slopes are fixed. The height-closing arcs each carry an intermediate winding. For any admitted graph with sufficiently small oscillation of the added height integral, two local subarcs of the phase-1 locus also force a negative original-lift return.

## The physical height-closing curve

Use the fixed smooth oriented Riemannian puncture, the exact self-dual form \(\Omega=d\alpha\), the pole and signed compact-frame coefficient in \(\Lambda^-_p\), and the same cap, line, attaching collar and parametrized compact side. The full twisted zero circle \(Z\) and spanning disk \(\Delta\) stay inside. On the positive lift, \(f=\rho^2/2-z_{\rm ax}^2\), \(h=z_{\rm ax}\rho^2>0\), \(\alpha=(P/\ell-f)dt-h\,d\phi\), \(P=\int_Z\alpha>0\), and forward base time is \(b=e-t\). The deck identification reverses \(h,\phi\) and shifts \(t\) by \(\ell\). The slab is all-azimuth and has length \(D=\ell/4\). The angular change from the round slab is \(S'(h)\), with raw integral change \(S-hS'\), where \(S=\int G(b,h)\,db\) for the total displacement from the round graph. The remainder of the second gap is round. The argument applies to smooth graphs in the original cleared collar of half-width \(c\le R^2\), with the original \(D_r\) and both upstream passages. [Taubes, (1.1)–(1.3)](https://arxiv.org/pdf/math/9901142#page=2) · [Slab and collar](../notes/JOINT_ANGULAR_STEP_20261130.md#where-the-two-passages-meet)

Use \(q=q_i+\epsilon s\) and the post-insertion scaled height \(u\). Write \(K_i(q)=\tau k_i(q)\) for the final inward-cutoff kick with \(\tau=5/4\). The actual launch is \((u-K_i(q),q)\). Let \(b_{\rm p}>0\) be the scaled pulse size, \(g\) the scaled round drift of \(T\), and \(d_1=\sigma,\ d_2=0\). Put

\[
 p=u-b_{\rm p}\sin 2q,\qquad \vartheta=q+g(p)+d_i,\qquad
 X_i=p-b_{\rm p}\sin 2\vartheta,\qquad Q_i=\vartheta+g(X_i).
\]

This uses the actual rounded exits \(P_S\Phi_{B_{\rm sh}}^\sigma i_1(u,q)\) and \(P_Si_2(u,q)\). Their second inlets are \(S^{\rm ang}_\sigma T(u,q)\) and \(T(u,q)\). On the guarded plateau the complete height and angular residuals are

\[
 r_i=u-X_i-K_i(q),\qquad F_{i,S}=Q_i-q+S'(h_i),\qquad
 h_i=h_*+L^3X_i.
\]

A first-period return requires \(r_i=0\) and \(F_{i,S}=2\pi j\), with physical angle increment \(2\pi(j-n)\). The reference \(S_\delta=\delta(h-h_c)\) on the core gives \(F_{i,\delta}=Q_i-q+\delta\) there. Its matched sheet is \(u=v_{i,\delta}(q)\). The old strip includes the segment to \(u=v_i(q)\), where \(Q_i=q\), and gives \(|Q_i-q|<\pi\). The first-slab action includes \(-h_*\sigma\) once in phase 1. [Actual endpoints](../notes/INWARD_CUTOFF_20261130.md#both-physical-exits-and-the-primitive-at-the-changed-endpoint) · [Late primitive and closing lift](../notes/LATE_GAP_COST_20261130.md#a-scalar-integral-its-derivative-and-the-winding)

The frozen charts have \(\cos 2\vartheta>0\) and \(g'(p)<0\). Thus \(X_{i,u}=1-2b_{\rm p}\cos(2\vartheta)g'(p)>1\), \(r_{i,u}<0\) and \(Q_{i,u}<0\). At any chosen B39 minimum, \(r_i=0\), and the implicit function theorem gives a unique local height-closing graph \(u=U_i(q)\). It lies inside the physical strip after restricting to a neighborhood of the minimum. The strict upstream guards and positive core margin hold throughout a compact subarc of this neighborhood. Differentiation along it gives

\[
 \frac{d}{dq}\,h_i(U_i(q),q)=L^3\frac{X_{i,q}+X_{i,u}K_i'(q)}{1-X_{i,u}}.
\]

This calculation permits a zero derivative or a constant-height subarc. At any fixed output height in the mixed chart the derivative of \(F_{i,\delta}\) with respect to \(q\) is \(1/X_{i,u}-1<0\), by \(X_{i,u}Q_{i,q}-X_{i,q}Q_{i,u}=1\). In particular the B39 angle-matched height \(h_i(v_{i,\delta}(q),q)\) is strictly decreasing in \(q\), since the derivative of \(F_{i,\delta}\) with respect to height is \(Q_{i,u}/(L^3 X_{i,u})<0\). This monotonicity concerns the angle-matched sheet. The height-closing graph has the derivative displayed above. [Fixed-chart derivative signs](PAIRED_FOLD_ACTION_REPLAY_20261130.md#twist-in-the-two-original-charts) · [B39 regular sheet and endpoint calculations](../notes/JOINT_ANGULAR_STEP_20261130.md#both-angular-sheets-and-their-endpoint-signs)

## Both height-closing curves leave a constant-height slice

Use the windows \([1,3/2]\) and \([2,3]\) and the original fixed material rectangles and height plateaux of the paired-fold construction. At a selected minimum with angle \(q_0\), let \(x_0=X_i(v_{i,\delta}(q_0),q_0)\), \(x_b(q)=X_i(v_i(q),q)\), and \(x_\delta(q)=X_i(v_{i,\delta}(q),q)\). In the B39 strip \(0\le v_{i,\delta}-v_i\le\delta/\gamma\) and \(X_{i,u}>1\), so

\[
 0\le x_0-x_b(q_0)\le (1+J)\delta/\gamma
 <\epsilon\min_i a_i/16 < v_i(q_0)-x_b(q_0).
\]

The last inequality uses \(D_i(q_0)=\epsilon s_0 a_{i,s_0}\ge0.99\epsilon a_i\). The whole interval between \(x_b(q_0)\) and \(v_i(q_0)\), enlarged by \(\tau\sup |k_{i,\mathrm{old}}|\) at either end, lies in the fixed height plateau. Here the supremum is from the paired-fold kick before the inward cutoff, and the final kick on each angular window is bounded by it after multiplication by \(\tau\). The fixed material rectangle is a product in height and angle, with complete control itineraries. Thus, at every angle of the selected window, the hypothetical constant-height branch with launch height \(x_0\) uses the physical post-shear label \(x_0+K_i(q)\) and retains its entire shear segment. Wherever this label satisfies \(r_i=0\), its late output height is the original \(h_*+L^3x_0\in\operatorname{int} I\). This supplies a physical open neighborhood of any limiting point of the constant-height branch inside the angular window, including a point at the edge of the thinner auxiliary B39 strip. [Fixed product rectangles and plateau guard](../notes/PAIRED_FOLDS_20261130.md#a-finite-kick-prescribed-from-the-physical-twist) · [Final kick bound](../notes/INWARD_CUTOFF_20261130.md#geometry-on-the-given-ball)

The sign at the right end excludes a constant continuation across the whole remaining window. To see the needed quantitative comparison, let \(p_j=2b_{\rm p}\cos(2q^{(j)})\) and \(c_j=-g'\) at the successive visits. The product of the two shear derivatives gives

\[
 X_{i,u}-1=p_2c_1,\quad -Q_{i,u}=c_1+c_2(1+p_2c_1),\quad
 x_\delta'(q)=-\frac{p_2c_1}{c_1+c_2(1+p_2c_1)} .
\]

Here \(|x_\delta'|<2b_{\rm p}\). At the old saddle center \(a_i=(\operatorname{tr}DR_i-2)/(-Q_{i,u})=p_1+p_2(c_1+c_2)/(-Q_{i,u})\), so \(a_1>\sqrt2 b_{\rm p}\) using \(|2q_1|<\pi/4\), and \(a_2>2b_{\rm p}\) at \(q_2=\pi\). On the right end \(q_R\), B39 gives \(r_i(v_{i,\delta}(q_R),q_R)\) greater than \(1.42\epsilon a_1\) in phase 1 and \(2.90\epsilon a_2\) in phase 2. If the constant branch reached \(q_R\), the two post-shear labels there would be \(x_0+K_i(q_R)\) and \(v_{i,\delta}(q_R)\). The segment between them stays in the fixed plateau. In mixed coordinates at fixed \(q_R\) the scaled derivative in the output height is \(\partial_X r_i=1/X_{i,u}-1\in(-1,0)\). The change in mismatch from the angle-matched endpoint to the hypothetical constant-height endpoint would be bounded by

\[
 |x_0-x_\delta(q_R)| < 2b_{\rm p}\epsilon(s_R-s_0)
 \le \begin{cases} b_{\rm p}\epsilon & i=1,\\ 2b_{\rm p}\epsilon & i=2 .\end{cases}
\]

These errors are smaller than the strict right mismatch bounds, contradicting height closure at the constant height. The rightward height-closing graph through the minimum must therefore attain a distinct height. More explicitly, if it is initially constant, continue it to the last point up to which it is constant. The height and angle limit before \(q_R\) is the guarded label just described, so the implicit function theorem extends the physical graph there. Its output varies on arbitrarily short extensions beyond that point. This yields a compact physical bridge from the selected point to a different height, with the entire bridge in the fixed material rectangle and late core. For every point on the bridge the straight \(u\)-segment back to the old twist sheet stays in the fixed plateau. Its output heights stay in \(I\) by monotonicity of \(X_i\) in \(u\). The action comparison therefore applies along the bridge. This argument permits a flat or degenerate B39 minimum and a locally constant output height in either chart. [Saddle phase bound](../notes/OUTGOING_SCATTER_20261130.md#a-different-lifted-return-and-a-different-closed-orbit) · [B39 endpoint margins](../notes/JOINT_ANGULAR_STEP_20261130.md#both-angular-sheets-and-their-endpoint-signs)

## Phase 1 excludes constant output height

In this paragraph use the normalized inward-cutoff mismatch \(r_{1,0}/(\epsilon a_{1,s})\) on \(u=v_1(q)\). Set \(A(s)=(1+s^2)/2\). For \(1\le s\le3/2\) that mismatch is

\[
 s-\tau\theta(s)A(s)-\tau\theta'(s)\int_1^s A(t)a_{1,t}/a_{1,s}\,dt.
\]

The convolution defining \(-\theta'\) makes it equal to \(5/2\) on \([11/10,7/5]\), and symmetry of the unit-mass kernel gives \(\theta(11/10)=7/8\), \(\theta(7/5)=1/8\). On this interval \(\theta A\) decreases. The normalized mismatch is at least \(11/10-(5/4)(7/8)(221/200)+(5/4)(5/2)(99/101)/10>5/32\). On \([7/5,3/2]\) it is at least \(7/5-(5/4)(1/8)(13/8)>1\). The B39 change is bounded in the normalized units by \(1/(16\cdot0.99)\). The phase-1 mismatch is negative at \(s=1\) and positive from \(11/10\) through \(3\). Hence every B39 minimizing label of phase 1 lies in \(1<s<11/10\). On this interval \(\theta\) is analytic, as follows by integrating the positive analytic part of the frozen kernel. The control maps, their raw action, and the B39 angle-matched graph are analytic there. Thus the B39 reduced action is analytic and nonconstant there, by the endpoint signs. Each of its minima is isolated and its derivative changes strictly from negative to positive upon crossing it in a sufficiently small interval. This includes minima of higher even order. [Frozen convolution and shear](../notes/INWARD_CUTOFF_20261130.md#geometry-on-the-given-ball) · [B39 uniform mismatch bound](../notes/JOINT_ANGULAR_STEP_20261130.md#both-angular-sheets-and-their-endpoint-signs)

Suppose some open subarc of the phase-1 height-closing graph in \(1<s<11/10\) had constant scaled output height \(x_0\). Then \(u=x_0+K_1(q)\) and the two kicks require

\[
 \mathcal F(q,K_1(q))=0,\qquad
 \mathcal F(q,K)=K-b_{\rm p}\sin 2q
 -b_{\rm p}\sin\big(2[q+g(x_0+K-b_{\rm p}\sin 2q)+\sigma]\big).      \tag{1}
\]

This analytic identity extends toward \(q_b=q_1+\epsilon\). To see that its analytic drift argument cannot fail before or at \(q_b\), use the algebraic round expression \(g(p)=C-3\ell v/[L(1-3v^2)]\), with \(v-v^3=(h_*+L^3p)/L^3\). Here \(C\) is independent of \(p\). The inverse branch \(|v|<1/\sqrt3\) defines an analytic drift on \(-h_{\max}<h_*+L^3p<h_{\max}\), \(h_{\max}=2L^3/(3\sqrt3)\). In (1), \(p=x_0+K_1(q)-b_{\rm p}\sin2q\) is smooth through \(q_b\). At a first end of that analytic drift range, \(g(p)\) would diverge with a definite sign. The sine of its continuous lifted angle then has no limit, whereas (1) equates that sine to the continuous \((K_1-b_{\rm p}\sin 2q)/b_{\rm p}\). This rules out such an end. The analytical extension is an identity test on the round formula. All orbit segments below lie in the original physical strip. [Round drift and pulse map](../notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md#the-section-and-its-lift)

Let \(K_c(q)=\tau\epsilon a_{1,s} A(s)\) be the analytic core expression near \(q_b\). Since \(\theta=1\) through \(s=1\), \(K_1-K_c\) is flat at \(q_b\). It is strictly negative for \(1<s<11/10\), where \(\theta<1\), \(\theta'<0\) and \(a_{1,s}>0\). By (1), \(\mathcal F(q,K_c(q))\) is analytic and flat at \(q_b\), so it vanishes there as an analytic germ. Analytic division in the coordinates \((q,K-K_c(q))\) factors \(K-K_c(q)\) from \(\mathcal F\). The quotient still vanishes at \(K_1(q)\) for \(q>q_b\) sufficiently close. Repeating the argument makes every coefficient in the convergent expansion in \(K-K_c(q)\) vanish as a germ. This would make \(\mathcal F\) identically zero near \((q_b,K_c(q_b))\). But \(\mathcal F_K=0\) on an open patch would give \(2b_{\rm p}\cos(2\vartheta)g'(p)=1\) there. Substitution into \(\mathcal F_q\) gives \(-2b_{\rm p}\cos(2\vartheta)\ne0\) on that patch. This contradiction excludes every constant-height open subarc in the specified phase-1 interval. A zero of the height derivative at the minimum has no bearing on this argument.

## Winding and value-only forcing

At a selected B39 minimum of either phase the B40 correction has derivative \(-2\pi N_0\) relative to \(S_\delta\), so \(F_{i,S}=-2\pi N_0\). The deficit bounds and \(\pi h_{\max}/P\le \kappa/n\), \(\kappa=729/(1664\sqrt3)\), imply \(N_0>n\) for the choice of \(N_0\) in B40. Follow each height-closing graph from its chosen minimum along the compact bridge. Its output-height image contains a nontrivial interval, so on each graph choose a point at a height \(\widetilde h_i\) different from both correction heights. Choose each bump half-width below its distances from both \(\widetilde h_i\), below the disjoint-support bound when the two heights differ, and small enough for the original collar. Coincident correction heights carry one bump. At \(\widetilde h_i\), \(F_{i,S}=F_{i,\delta}>-\pi+\delta>-2\pi n\). Continuity on the physical subarc gives a simultaneous closure for each integer \(-n\le j\le-1\) in each chart. Its physical angle increment is \(2\pi(j-n)\). The sign comparison below applies to each of these windings. This proof keeps the slopes fixed before choosing the widths and uses only the one or two B40 bumps at the chosen phase heights. [Outward bumps and width choice](../notes/LATE_GAP_COST_20261130.md#recovering-both-selected-deficits-on-an-outward-graph)

For arbitrary smooth \(S\) admitted by the collar, use the strict derivative signs of the phase-1 reduced action on either side of its minimum. On the old angle-matched sheet they give \(r_1(v_{1,\delta}(q),q)<0\) to the left and \(>0\) to the right. Since \(r_{1,u}<0\) and \(Q_{1,u}<0\), on the corresponding local height-closing arc \(F_{1,\delta}>0\) to the left and \(<0\) to the right. Choose compact nontrivial subarcs in these open halves, with the full bridge between them inside the physical strip. Let \(\nu_l=\min F_{1,\delta}>0\) on the left subarc and \(\nu_r=\min(-F_{1,\delta})>0\) on the right. Their output-height images are intervals with lengths \(w_l,w_r>0\) by the phase-1 calculation. If \(\operatorname{osc}(S-S_\delta)<\min(\nu_l w_l,\nu_r w_r)\) on the core, the mean value theorem gives a height in the left interval with \((S-S_\delta)'>-\nu_l\) and a height in the right interval with \((S-S_\delta)'<\nu_r\). Take the preimage of each height on its subarc. The residuals \(F_{1,S}\) have opposite signs. The bridge therefore contains an original-lift closure. This test permits arbitrarily large slopes and second derivatives. Its positive oscillation margin depends on the fixed input and the selected subarcs.

For either winding, the action comparison at fixed \(q\) uses the old twist segment from \(v_i(q)\) to the new label \(u\) at angle displacement \(a=q-Q_i(u,q)\). On that segment, \(d\mathcal A_i/da=h(a)\), by \(d\mathcal A_i=R_i^*\beta-\beta\) with \(\beta=-(h_*+L^3u)dq\). Subtracting the same-launch endpoint contribution \(hS'\) leaves the difference relative to the inward-cutoff matched value

\[
 S(h)-2\pi jh+\int_0^a (h(t)-h)\,dt .
\]

Since \(|a|<\pi\), \(|S|<Dc\le P/8\), and the connecting heights are positive and below \(h_{\max}\), the gain for \(j\ge -n\) is below \([1/8+(2+1/n)\kappa]P<533P/512\). Both inward-cutoff matched values are below \(-533P/512\) throughout their original measured windows. This proves strictly negative closed action in both tests. The two base visits give the first period because the deck identification reverses the strictly positive intervening height. The two phases have disjoint positive entrance markers and yield distinct orbits. Each smooth graph has finite positive elapsed time through its true ramps and slab. Dividing the closed integral by that time gives a negative invariant probability for the outward field \(\iota_K\nu=\Omega|_{\partial V}\). [B40 action comparison and period](../notes/LATE_GAP_COST_20261130.md#how-much-action-fits) · [B39 clock](../notes/JOINT_ANGULAR_STEP_20261130.md#lift-primitive-and-the-physical-clock)

## Flat subarcs, strip edges and full width

On a flat phase-2 subarc at the corrected height \(h_2\), \(F_{2,S}=F_{2,\delta}-2\pi N_0\). The mixed derivative makes \(F_{2,\delta}\) strictly decrease along that subarc. The bound \(|F_{2,\delta}|<\pi+\delta\) leaves winding \(-N_0\) as the sole candidate on the flat portion. The phase-2 cutoff is specified as smooth on \(2<s<3\). Its conditions permit the local constant-height identity \(K_2(q)=u(q,h_2)-(h_2-h_*)/L^3\) at an interior transition point. On a short interval where \(C_2>0\) the identity can be encoded by integrating \((\chi C_2)'=L^3K_2/\tau\) in \(q\) and choosing the initial \(\chi\) in \((0,1)\). Thus the phase-1 local nonflat argument uses additional structure. The guard and endpoint argument for the two-bump graph continues beyond such a flat portion on phase 2. [Inherited unknown cutoff](../notes/INWARD_CUTOFF_20261130.md#geometry-on-the-given-ball)

At the boundaries \(u=v_i(q)\pm\eta\) of the B39 auxiliary strip, \(F_{i,\delta}\) has signs \((+,-)\) in order of increasing \(u\), since \(\delta<\gamma\eta/2\). At a reached edge the actual winding test uses the shifted residual there. An edge still in the correction supports need not furnish the winding threshold. The two-correction test accounts for an auxiliary-strip exit by the clearance of the original larger material plateau at the constant height. The small-oscillation test uses a compact phase-1 neighborhood inside the auxiliary strip. The B40 mixed-coordinate degree test provides another criterion when its two bands fit. The direct trace uses two sign subarcs without requiring a common rectangular height band. [B39 strip guard](../notes/JOINT_ANGULAR_STEP_20261130.md#one-outward-angular-change) · [B40 degree and band tests](LATE_GAP_CLOSURE_REPLAY_20261130.md#a-conditional-argument-using-a-bound-on-s)

For the unrestricted collar the first missing bound in the phase-1 value test is a comparison of the accessible subarc margins to the full permitted oscillation. Width supplies \(\|S\|_\infty<Dc\), hence \(\operatorname{osc}(S-S_\delta)<2Dc+\operatorname{osc}S_\delta\), with no lower estimate on \(\min(\nu_l w_l,\nu_r w_r)\) of that size. The derivative on a physical edge can also be prescribed by a small support. These arguments decide the localized two-correction graph and a small-oscillation class. This argument uses neither a third bump nor a closure assumption on the original \(D_r\). The whole disk remains in its original physical section with the B40 return formula applied at its own output heights. Its return can change if those heights meet a correction support. The disk-specific closure and full-width tests retain their separate frozen checks. The matched standard Gerig controls, native named input and actual pointed remainder retain their existing evidence and owners. The universal existence of a qualifying enclosing ball on an arbitrary smooth type remains open. [B40 controls and scope](../notes/LATE_GAP_COST_20261130.md#the-matched-controls-and-the-global-quantifier) · [Owner handoff](../continuation-notes/LATE_GAP_COST_20261130.md)
