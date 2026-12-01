# QAF-E54 · Filled comparison through the first and last cut discrepancies

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded analytical E54 at checkout **a87852fc3b6c**. [R19 request](REQUEST_R19_E53_E56_20261201.md), blob **7f2733e435ca**, designates GPT‑6.2 Sol/ultra. Exact serving variant and effort were unavailable to this writer. Fixed inputs are [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) **472a0bb38806**, its [E39 replay](RETURN_E39_MATCHED_REPLAY_20261201.md) **2b947eed319f**, the [radial passage](../../manuscript/radial_passage.tex) **134463d93dc5** and [action and arcs](../../manuscript/action_and_native_arcs.tex) **e9678c985583** subsections (E42–E50), and the [E51](RETURN_E51_CURVED_HELD_CAP_20261201.md) **1786ad219549** and [E52](RETURN_E52_CURVED_CAP_REPLAY_20261201.md) **e9a4297e098c** held-set checks. The construction below is for the frozen E38 member and uses its actual smooth primitive throughout.

If the tangential curvature differs from the old comparator somewhere on the gate, there is one smooth positive exact filled comparator matching the native primitive from each fixed box face through its first encounter with the discrepancy. Each match is on a four-dimensional neighborhood of a strip across the **entire original closed transverse disk**, with a uniform nonzero physical radial interval. Both strips contain points of nonstandard native tangential curvature. The exact Hopf flux and every E38 held germ survive. If the tangential curvature is already standard throughout the box, the equal-trace collar construction instead matches the whole cut. The packet does not determine which case holds for the unmeasured native realization.

## The physical box and the simultaneous domains

Use the original minus Miller–Schupp specimen, with its oriented coordinate \(q\)-ball, \(r=s=1/128\), \(I_0=s^2/2\), positive transverse area \(\omega=dx\wedge dy\), physical coordinate \(W=x+iy\), and positive cut orientation \(dt\wedge\omega\). The full E38 prism is \(|I-I_0|\le\Delta,\ (t,W)\in Q=[-T,T]\times\overline B_L\). In its literal germ the old positive filled comparator is \(\widehat A=\lambda=I\,dt+\eta\), \(\eta=(x\,dy-y\,dx)/2\). Write
\[
 a=j_s^*A',\qquad a_0=I_0\,dt+\eta,\qquad
 b=da,\qquad \delta a=a-a_0,\qquad B=b-\omega
\]
on the cut prism. All forms are real and smooth. The symplectic orientation in the physical prism is \(dI\wedge dt\wedge\omega\), with \((d\lambda)^2=2\,dI\wedge dt\wedge\omega\). The transverse disk in the result is the E38 \(\overline B_L\); its radius does not depend on the choice of any trajectories.

Let \(D_\theta\) be the angular ball about the gate center as in E38. All of the closed rounded held set \(C\) projects into the complement of \(D_{\theta_C}\), and its cut section is that complement, for \(\theta_C=\pi-L_+c_0^{1/(2m_C)}\) with \(\theta_0/2<\theta_C<\theta_0\). Here \(m_C\) is the E38 rounded-sublevel exponent. This follows by discarding its nonnegative radial term. Equality near the compact section of \(C\) yields \(0<\theta_a<\theta_b<\theta_c<\theta_C\) and a thin two-sided band in which \(A'=\widehat A\) outside the physical angular \(D_{\theta_a}\). Choose \(\theta_a\) with strict slack, so \(\delta a\) is compactly supported in \(D_{\theta_a}\) on the cut. Write \(n_I(t,W)\) for the physical unit angle at \((I,t,W)\). After shrinking the band, compactness of \(Q\) and continuity of \(n_I\) ensure that all points with \(n_{I_0}(t,W)\notin D_{\theta_b}\) lie outside the physical \(D_{\theta_a}\), and all points with \(n_{I_0}(t,W)\in\overline D_{\theta_b}\) lie inside the physical \(D_{\theta_c}\). Use this physical band for all radial supports below. Its angular projection on the latter set misses \(C\) at every radius with strict slack. The cut disks of these angular radii lie compactly inside \(Q\). This is the literal held-set clearance from [E52](RETURN_E52_CURVED_CAP_REPLAY_20261201.md#the-angular-and-radial-clearances).

Suppose \(B\) is nonzero and put
\[
 m=\min_{\operatorname{supp}B} t,\qquad M=\max_{\operatorname{supp}B} t .
\]
The support is compactly inside \(D_{\theta_a}\), so \(-\theta_a<m<M<\theta_a\). The strict middle gap follows because a nonzero smooth form is nonzero on an open set. For sufficiently small \(h>0\), the simultaneous matching domains on the cut are
\[
 P_-=[-T,m+h/2]\times\overline B_L,\qquad
 P_+=[M-h/2,T]\times\overline B_L .
\]
They will have one common, possibly \(h\)-dependent, positive radial half-width. Reserve a closed patch with interior centered at \((t,W)=((m+M)/2,0)\) and an associated thin physical radial product. Choose its closure at positive distance from \(t=m,M\), inside \(D_{\theta_b}\) in the cut and away from \(C\) throughout its radial product. Fix this patch before taking small \(h\) and require that its cut times lie strictly between \(m+2h\) and \(M-2h\).

## Entry and exit normalization of the tangential primitive

Use the two real functions and transverse one-forms
\[
 \begin{aligned}
 g_-(t,W)&=\int_{-T}^{t}\delta a(\partial_t)(u,W)\,du,&
 k_-&=\delta a-d_Qg_-=\int_{-T}^{t}\iota_{\partial_t}B(u,W)\,du,\\
 g_+(t,W)&=-\int_{t}^{T}\delta a(\partial_t)(u,W)\,du,&
 k_+&=\delta a-d_Qg_+=-\int_{t}^{T}\iota_{\partial_t}B(u,W)\,du .
 \end{aligned}
\]
The last identities use \(B=d_Q\delta a\) and \(\delta a=0\) near both original faces. In components, if \(\delta a=f\,dt+\alpha\) with \(\alpha\) transverse, then \(\iota_{\partial_t}B=\partial_t\alpha-d_W f\) and \(\partial_tg_\pm=f\). In particular \(k_\pm\) have only \(dx,dy\) components. The first is identically zero for \(t\le m\), the second for \(t\ge M\). Smoothness makes every derivative vanish at the corresponding onset, uniformly on the compact transverse disk. Taylor estimates give \(\|k_\pm\|=O(h^2)\) and \(\|Dk_\pm\|=O(h)\) in their respective length-\(2h\) transition strips on the cut. The constants can depend on the actual smooth native form.

The functions \(g_\pm\) can be large, so their angular support also needs a check. For \(t\le m\), \(d_Qg_-=\delta a\), so \(g_-=0\) outside \(D_{\theta_a}\). Indeed at each such fixed \(t\), an outward radial path in the \(W\)-disk from any point outside the \(t\)-section of \(D_{\theta_a}\) to its side stays outside the section. The section is either a centered disk or empty, by the angular cosine \(\sqrt{1-|W|^2/s^2}\cos t\). Along the path \(d_Qg_-=0\), and on the side the integral defining \(g_-\) is zero. For \(m\le t\le m+2h\) and \(n_{I_0}(t,W)\notin D_{\theta_b}\), the angular motion at fixed \(W\) has unit speed. If \(2h<\theta_b-\theta_a\), each point on the segment from \((m,W)\) to \((t,W)\) lies outside \(D_{\theta_a}\). Thus \(g_-(m,W)=0\) and its defining integral has zero increment. For \(g_+\), the same argument starts on \(t\ge M\) and uses the segment from \(M\) back to \(t\ge M-2h\). The same angular support then holds for \(k_\pm=\delta a-d_Qg_\pm\) on the corresponding open time regions. These checks include transverse and time boundaries. Both \(g_-,k_-\) vanish on the original incoming face collar, and \(g_+,k_+\) vanish on the original outgoing face collar.

Take smooth cutoffs \(\tau_-=1\) for \(t\le m+h\), \(\tau_-=0\) for \(t\ge m+2h\) and \(\tau_+=1\) for \(t\ge M-h\), \(\tau_+=0\) for \(t\le M-2h\). Use fixed smooth ramp profiles rescaled so their first derivatives are \(O(1/h)\). Let \(\rho(I)\) be a fixed compactly supported smooth radial bump in the chosen physical band with value one near \(I_0\). On the full auxiliary ball and its collar, define
\[
 A_1=\widehat A+\rho(\tau_-k_-+\tau_+k_+)
              +d\bigl[\rho(\tau_-g_-+\tau_+g_+)\bigr],
\]
extending the added terms by zero. The angular and original-face clearances make this extension smooth, compactly supported inside the physical prism and zero on a neighborhood of all of \(C\). The curvature difference from \(d\widehat A\) is the derivative of the single term involving \(k_\pm\). Its norm is \(O(h)\) since \(\rho\) is fixed and the transition derivatives are \(O(1/h)\). Thus \(dA_1\) has positive square for small \(h\) by uniform openness near \(d\lambda\) on the support, and agrees with the already positive curvature elsewhere. The exact gauge term has no smallness requirement. On \(I=I_0\), the **literal tangential primitive** equals \(a\) through \(t=m+h\) from the incoming face and back through \(t=M-h\) from the outgoing face. This follows from \(k_\pm+d_Qg_\pm=\delta a\) on each plateau.

## Full four-dimensional equality on both strips

On each plateau write \(u=I-I_0\) and \(F_i=du\wedge p_i+B_i\) for \(F_1=dA_1\) and \(F_e=dA'\), with \(p_i,B_i\) tangential. On the cut \(B_1=B_e=b\), so the convex interpolation \(F_v=(1-v)F_1+vF_e\) is positive there. Indeed both \(p_i\wedge b\) are positive multiples of the cut orientation. By compactness \(F_v\) remains positive on a thin full radial band over the two slightly larger strips ending at \(m+3h/4\) and starting at \(M-3h/4\), for all \(v\in[0,1]\). The two strips and their neighborhoods are disjoint. Closedness gives
\[
 \Theta(u,t,W)=\int_0^u(p_e-p_1)(z,t,W)\,dz,
 \qquad d\Theta=F_e-F_1
\]
throughout each plateau band. It vanishes on the cut, off the free angular buffer in cut projection, and near the original standard faces and side where both forms agree.

Solve \(\iota_{Y_v}F_v=-\Theta\) there. Cut off this field radially and in \(t\), with plateaus containing a larger neighborhood of \(P_-\) and \(P_+\) than the intended match and supports inside the two slightly larger strips. Near the original faces and side there is no gluing issue because the field is already zero in the common standard neighborhoods. The fields can be integrated simultaneously by their disjoint supports. Their flow \(J_v\) fixes the cut pointwise and is identity off the free physical support. There is a smaller open two-sided radial band over \(P_-\) and \(P_+\) whose complete flow stays on both cutoff plateaus. For example, smoothness and vanishing on the cut bound \(|du(Y_v)|+|dt(Y_v)|\) by \(K|u|\) on the support. The time displacement and radial growth in unit flow time are then bounded by \(Ke^K|u(0)|\) and \(e^K|u(0)|\), respectively. Choose \(|u(0)|\) small compared with both fixed plateau margins for this \(h\). For the inverse matching take a further thin band, using the same backward-flow bounds. The Moser identity on these bands is \(J_1^*F_e=F_1\). Hence
\[
 A_2=(J_1^{-1})^*A_1
\]
has \(dA_2=F_e\) on a common open neighborhood of both strips and their narrow radial bands. This is a full physical pullback, using \(D J_1^{-1}\) on all arguments, including normal arguments. The global pullback preserves positivity and has no support at the comparator center or near \(C\). Since \(J_1\) fixes the cut pointwise, it preserves every tangential restriction of \(A_1\) there, including in the transition strips.

On each matching band let \(D=A'-A_2\). It is closed and its tangential restriction to \(u=0\) is zero. The explicit radial integral
\[
 f(u,t,W)=\int_0^u D(\partial_I)(z,t,W)\,dz
\]
satisfies \(df=D\) by closedness and vanishes off the free buffer and near the common standard faces and side. Cut \(f\) off within the equality band, with a plateau over \(P_-,P_+\) and a smaller uniform nonzero two-sided radial interval. Add its exact differential to \(A_2\), extending by zero. The resulting primitive \(A_3\) equals \(A'\) on an open four-dimensional neighborhood of both \(P_\pm\) and that common radial interval. There is no unresolved primitive constant at either original face because \(f\) is zero there. Both the cut and the ambient Cartesian marking stayed fixed. The signed flux is unchanged by these exact adjustments.

## Hopf flux and the actual partial characteristic maps

On the cut the flux of \(A_3\) is the flux of \(A_1\). By Stokes, adding an exact one-form there has no effect on \(\int a\wedge da\), and the cut-fixing Moser map left the tangential trace unchanged. Up to an exact one-form the cut addition to \(j_s^*\widehat A\) is \(c=\tau_-k_-+\tau_+k_+\). The flux error is
\[
 \delta\Phi=2\int_{S_s}c\wedge d(j_s^*\widehat A)+\int_{S_s}c\wedge dc
            =\int_{S_s}c\wedge dc .
\]
The linear term vanishes since \(c\) is transverse and \(d(j_s^*\widehat A)=\omega\) on its support. The bound \(\|c\|=O(h^2)\), \(\|dc\|=O(h)\) on the compact cut gives \(\delta\Phi\to0\). In the fixed middle patch the primitive is still literally \(\lambda\). Choose a nonnegative, nonzero compact cut bump \(q(t,W)\) there and a smooth compact radial cutoff \(p(I)=1\) near \(I_0\) in its product. Add \(\varepsilon p(I)q(t,W)\,dt\). On the product the curvature square is
\[
 2\bigl(1+\varepsilon p'(I)q(t,W)\bigr)\,dI\wedge dt\wedge\omega .
\]
The signed flux shifts by \(2\varepsilon\int q\,dt\wedge\omega\), since the quadratic term of the cut addition has two \(dt\)'s. Thus \(\varepsilon=-\delta\Phi/(2\int q\,dt\wedge\omega)\) gives the prescribed \(\pi^2s^4\) exactly and retains positivity for all sufficiently small \(h\). The support is disjoint from both matching strips and their open neighborhoods after shrinking the latter. It is also disjoint from \(C\), including its rounded excess, from its thick complement data and protected first adverse tube, and from the comparator center. The native form itself was never altered, so its original radial end and both native Cartesian attachment-cap primitives retain their literal data. The scalar repair is the signed local correction checked in [E50](RETURN_E50_ARC_AND_CLOCK_REPLAY_20261201.md#exact-round-flux-with-a-disjoint-local-correction).

On \(P_\pm\) the cut coefficient \(b_{xy}\) is uniformly positive for small \(h\). It is one before \(m\) and after \(M\), and differs uniformly little from one in the short extensions by smoothness and flatness of \(B\). By compactness, the same strict sign holds on all nearby physical \(I\)-cuts of a common narrower nonzero band. The cut characteristic given by \(\iota_X(dt\wedge\omega)=b\) therefore normalizes to \(dt=1\), with an invariant standard side. For each \(I\) in this band all transverse labels participate in an incoming partial flight from \(-T\) to \(m+h/2\) and in the outgoing partial flight from \(M-h/2\) to \(T\) with the original physical label coordinates. The filled comparator and the native form have identical marked section maps and literal primitive integrals on every such segment, with the integrals oriented by positive \(t\). Existence and uniqueness follow from the smooth disk ODE with invariant side. The endpoint slices can also be chosen anywhere within the respective matched strip.

Both extensions contain nonzero \(B\) points, by the definition of support and its extreme times. They therefore give genuine cut curvature agreement beyond the old comparator and literal agreement on a four-dimensional neighborhood of every such point. Some intermediate section map in each strip differs from that of \(\widehat A\). If every section map coincided with the old identity transport there, the characteristic would be vertical throughout that strip. Closedness would then force \(b=f(W)\omega\) independent of \(t\), hence \(b=\omega\) there by the standard face germ. The same reasoning uses backward maps starting at \(T\) for the outgoing strip. The endpoint maps at the particular displayed times may be identity, since a motion can cancel before that endpoint.

## Whole-cut case and boundary of the result

If \(B=0\) everywhere on \(Q\), the standard angular complement gives equal trace on all of \(S_s\). The two-sided spherical collar match from [E19](RETURN_E19_ONE_CUT_REPLAY_20261201.md#two-sided-matching-inverse-direction-and-gauge) applies directly to \(\widehat A,A'\). The normal-integral Moser field has support inside the same strict angular buffer. The remaining closed primitive difference on the spherical band is exact because it retracts to \(S^3\). Its potential normalizes to zero on the connected fixed angular complement of the buffer, so the exact cutoff gauge preserves an open neighborhood of \(C\). This yields a ball matching the entire native collar in this exact hypothesis, with flux unchanged by the collar match.

In the nonstandard case, \(m,M,h\) and the final radial width depend on the realized \(A'\); the E38 construction gives no numerical values for them. The matching domains use complete fixed transverse disks at both faces and require no full-gate traversal, fold inequality or action-height budget, unlike the whole-cut criterion. The proof of smallness is local to the two flat onsets of the actual tangential discrepancy. It gives no bound in the intervening middle, where the exact-flux correction need not agree with the native form. Thus one cannot concatenate the two partial section maps into the original marked exit or use the cap to glue that middle on the original smooth type. There is no full-gate energy or shorter-window action estimate here, and E40/E41 remain reserved. A further continuation of this method needs actual positive interpolation control on the middle or a different comparison construction established on that region.
