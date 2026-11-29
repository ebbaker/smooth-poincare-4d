# LCP-E54 · Sharp open width for the exact toric collar

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E54 request][request] specifies bounded Sol 6.2/ultra independent reconstruction. Actual serving model and effort are unavailable. Working input 7d7a0b949290 with the uncommitted [B32–B33 decisions][register] and [E48 exact collar][collar]. The phase inequalities and the radial comparison were recomputed on the fixed exact model. The cotangent intersection theorem was checked at its primary statement.

**Verdict.** For the stipulated open height walls and constant end germs, a smooth enclosing graph with an outward-positive primitive exists exactly when \(c>c_*\), with
\[
 c_*=\max_{a\le x\le y\le b}
 \left\{\frac{(5/4)x(1-x)}{s_y-x}+\frac14-\frac52 x-l(x)-\frac18\right\},
 \qquad s_y=\frac{G(y,l(y))}{(F+G)(y,l(y))}.
\]
Above the threshold a toric graph suffices and its contact and wall clearances can be certified uniformly in \(x\) for fixed \(c\). At and below it every admissible graph, with arbitrary angular dependence, fails even the nonnegative-evaluation condition for a smooth primitive. Equality uses the strict interior placement of the graph between both walls.

## Exact model and orientation

Use \(x=|W|^2\in[0,1]\) on the unit parameter sphere \((Z,W)\in S^3\) and angles \(\theta=\arg Z,\ \phi=\arg W\) of period \(2\pi\). Set \(\beta=5/4\), \(v=1+t\) and
\[
 F=(1-x)(v-\beta+\beta x),\qquad G=x(v+\beta x),\qquad
 \Lambda=F\,d\theta+G\,d\phi .
\]
These coefficients make \(\Lambda\) smooth at both axes. The volume \(\nu=d\theta\wedge dx\wedge d\phi\) on free tori extends to twice the outward unit round volume. Direct differentiation gives
\[
 F_tG_x-G_tF_x=v,\qquad
 \frac{(d\Lambda)^2}{2}=v\,dt\wedge\nu
\]
in the ambient radial parametrization \(\sqrt{2(1+t)}(Z,W)\). Thus outward orientation on every height graph is the one transported from \(\nu\). At fixed \(t>1/4\) the phase \(\Theta=\arg(F+iG)\) increases with \(x\), since
\[
 F G_x-G F_x=v(v-\beta)+2\beta(v-\beta)x+2\beta^2x^2>0.
\]
Both \(F,G\) are strictly positive off the axes in this range. In contrast the height derivative of the phase has numerator \(F G_t-G F_t=-\beta x(1-x)<0\).

The lower wall is \(l(x)=3/8+(13/8)\rho(x)\), where \(\rho(x)=\exp(1-1/(1-256(x-3/8)^2))\) on \(|x-3/8|<1/16\) and zero otherwise. The upper wall is \(u_c=l+1/8+c\), \(c\ge0\), and the graph satisfies \(l<h<u_c\) at every point. The middle is \([a,b]=[1/16,3/4]\), and the prescribed end height is \(t_*=7/16\) through both axes and on neighborhoods of the seams. Since the bump vanishes there, these germs satisfy \(3/8<t_*<1/2+c\). Their contact determinant is at least \((1+t_*)(1+t_*-\beta)=69/256\) in volume \(\nu\), also at the axes by smoothness. [Exact E48 data][collar]

## The ordered wall test and an upper certificate

For \(S=F+G=t-1/4+2\beta x\) put \(k_x=\beta x(1-x)\) and set
\[
 s(x,t)=\frac{G}{S}=x+\frac{k_x}{S}.
\]
The angle is \(\arctan(s/(1-s))\) on \([a,b]\). For \(x\le y\), one has \(s_y=s(y,l(y))>y\), so the denominator \(s_y-x\) is positive. The formal inverse is
\[
 t_{xy}=t(x;s_y)=\frac{k_x}{s_y-x}+\frac14-2\beta x.
\]
In particular the predicted compact maximum exists. The formula for \(s\) at the actual upper wall gives, algebraically,
\[
 L_c(x):=\Theta(x,u_c(x))<U(y):=\Theta(y,l(y))
 \quad\Longleftrightarrow\quad u_c(x)>t_{xy}.
\]
This equivalence still holds if \(t_{xy}\le1/4\), since it uses the positive denominators \(S(x,u_c(x))\) and \(s_y-x\). For such a pair the open inequality is automatic. The actual positive-quadrant ray geometry will only be needed for a maximizer with \(t_{xy}\ge u_c(x)\).

For \(x=y\) the threshold expression is \(-1/8\). For \(x<y\), fixed-height phase monotonicity gives \(s(x,l(y))<s_y\), so \(t_{xy}<l(y)\). Consequently \(c_*<3/2\), because \(l(y)\le2\), \(l(x)\ge3/8\), and the maximum is attained on the pair triangle. At \((x,y)=(1/4,3/8)\), the exact bump values are \(0,1\). One finds \(s_y=333/688\), \(S(x;t_{xy})=645/644\), and \(t_{xy}-l(x)-1/8=163/1288>0\). This certifies a positive threshold and already separates \(c=0\) from \(c=3/2\).

For an explicit uniform wall certificate above the threshold, write \(S_*=S(x,t_{xy})\) and \(S_u=S(x,u_c(x))\). Then \(0<S_*\le29/8\), \(0<S_u\le15/4+c\), and \(k_x\ge75/1024\). Hence
\[
 s_y-s(x,u_c(x))
 =\frac{k_x(u_c(x)-t_{xy})}{S_*S_u}
 \ge \frac{(75/1024)(c-c_*)}{(29/8)(15/4+c)}.
\]
The derivative of \(\arctan(s/(1-s))\) is \(1/[(1-s)^2+s^2]\ge1\). The same positive number therefore bounds every \(U(y)-L_c(x)\) for \(x\le y\).

The other selection gaps are uniform for all \(c\ge0\). Let \(A=\Theta(a,t_*)\), \(B=\Theta(b,t_*)\). Then \(A<B\). For every \(x\), \(L_c(x)\le\Theta(b,1/2)<B\). For \(y\) outside the bump, \(U(y)\ge\Theta(a,3/8)>A\). On the bump \(U(y)\ge\Theta(5/16,2)>A\), with \(\tan\Theta(5/16,2)=1085/1507>97/255=\tan A\). At both seams the independent pointwise clearances follow from \(3/8<t_*<1/2+c\). Thus none of the seams sets the threshold. A lower bound for all required phase gaps can be taken as the minimum of the displayed pair bound and the positive endpoint and wall differences just proved.

For a toric graph, put \(P=F(x,h(x))\), \(Q=G(x,h(x))\). The boundary field in \(\nu\) is \(Q'\partial_\theta-P'\partial_\phi\), with inherited primitive evaluation \(P Q'-Q P'=(P^2+Q^2)\partial_x\Theta(x,h(x))\). E47's smooth selection with margins now produces a phase of strictly positive slope and clearance on the whole closed middle, agreeing as a function on open neighborhoods with the end phases. The unique smooth height inverse equals \(t_*\) there. This gives agreement of the actual graph, pulled-back primitive and two-form with the specified end germs, including all derivatives. The end sections extend this graph smoothly through both axes. It bounds the actual star-shaped ball with radial wall \(\sqrt{2(1+h)}\). An explicit smooth ball parametrization uses a radius \(r_0\) below the minimum of this wall and the map \(r\mapsto r+\chi(r)(\sqrt{2(1+h)}-r_0)\) on \(0\le r\le r_0\), with \(\chi\) nondecreasing, zero near the origin and one near \(r_0\). Its radial derivative is at least one. The construction takes place in the supplied exact collar, with the stated end germs unchanged. [Smooth selection and finite margin][selection]

## At equality and below, two separated full sections

Take \(0\le c\le c_*\) and use a maximizing pair \(x<y\), which is strict because the diagonal values are \(-1/8\). Now \(t_{xy}\ge u_c(x)\ge1/2\), so both \((x,t_{xy})\) and \((y,l(y))\) belong to the true action-coordinate range \(t>1/4\) off the axes. For the ray \(s=s_y\), the total action as a function of the horizontal coordinate \(z\) is
\[
 S(z;s)=\frac{\beta z(1-z)}{s-z},\qquad
 \partial_z S(z;s)=
  \frac{\beta[(s-z)^2+s(1-s)]}{(s-z)^2}>0 .
\]
There is no ray ambiguity: on \(z<s\), the interval condition for \(t(z;s)>1/4\) is \(z>2s-1\), and it holds at both endpoints. In particular the torus at \(x,t_{xy}\) is a strict contraction of the torus at \(y,l(y)\) by the ratio \(S(x;s_y)/S(y;s_y)\in(0,1)\) in both actions.

To locate the tori and graph in one comparison domain, use
\[
 \Psi(t,Z,W)=
 \bigl(\sqrt{2(v-\beta+\beta x)}\,Z,
       \sqrt{2(v+\beta x)}\,W\bigr).
\]
It pulls the standard Cartesian Liouville primitive back to \(\Lambda\) smoothly through both axes. The squared moduli divided by two are \(P=F,Q=G\). Recover \(x\) from \(Q=x(S+\beta-\beta x)\) at fixed \(S=P+Q\). Its derivative on the allowable \(x\)-interval \(v>\beta\) is \(v>0\), so \(x\) is uniquely determined and smooth. Then recover \(v=S+\beta-2\beta x\) and divide the Cartesian coordinates by the positive square-root factors. The same inverse works smoothly at the axes. Each constant-\(t\) image is star-shaped since its phase strictly traverses \(0\) to \(\pi/2\) and the action-Jacobian sign makes the radial Liouville field increase \(t\). In fact \(dt(P\partial_P+Q\partial_Q)=(F G_x-G F_x)/v>0\).

Use the bounded side of the star-shaped image at \(t_0=5/16<\min l\) with the standard primitive, then append the image of the annular region \(t_0\le t\le h(x,\theta,\phi)\). This is a compact smooth domain \(D_h\) whose only boundary is the image of the given graph. The standard primitive supplies both sides of the inner seam with equality on an open neighborhood. The chart can be taken up to any fixed \(t_1>17/8+c\) using the explicit model. The excluded comparison torus may lie beyond the permitted graph wall. It is defined in this standard coordinate comparison, whose only required attachment to the given graph is the exact \(\Psi\) identification. [Earlier exact action-chart construction][radial]

The full torus \(L_{\rm in}\) at \(y,l(y)\) is strictly inside \(D_h\) at every angular pair, while \(L_{\rm out}\) at \(x,t_{xy}\) misses the closed domain. At equality \(t_{xy}=u_c(x)\) for a maximizing pair, but the second assertion still follows from \(h(x,\theta,\phi)<u_c(x)\) at every angle. The first uses \(h(y,\theta,\phi)>l(y)\). Both comparisons have a positive gap for each given admissible graph by compactness of the angular tori. Their sizes need not be common to all admissible graphs.

## Obstruction for an unrestricted gauge

Suppose the boundary admits a primitive with nonnegative evaluation on its positive field \(K\). On this \(S^3\) it is \(\lambda_{\rm st}|_{\partial D_h}+df\). Choose a smooth cutoff \(\chi_0(x)\) which is zero near both axes and one outside the constant end germs, with transitions in those germs. In the transitions \(K\chi_0=0\) since the height is constant there and the characteristic preserves \(x\). The evaluation of \(\lambda_{\rm st}+d(\chi_0 f)\) is the convex combination of the two evaluations there and is still nonnegative, with the positive canonical evaluation at the axes. Extend \(\chi_0 f\) by a smooth compactly supported ambient function \(g\) away from both axes using a tubular projection and cutoff.

Write \(\iota_Yd\lambda_{\rm st}=\lambda_{\rm st}+dg\). In the outward orientation \(Y\) is outward or tangent on \(\partial D_h\): its contraction into the symplectic volume restricts to \((\lambda_{\rm st}+dg)\wedge d\lambda_{\rm st}\), which has nonnegative coefficient. Hence the complete forward flow \(\Phi_\tau\) of \(-Y\) traps the closed domain. For the weak sign take a smooth defining function \(r\) positive outside in a collar. There \((-Y)r\le C r\) for small \(r\ge0\) by the boundary sign and smoothness. The positive part of \(r\) along a trajectory starting at or within the boundary stays zero by Grönwall. This is sufficient because \(L_{\rm out}\) misses the closed domain. The field is linear radial outside a compact set, so finite-time evolution is complete.

In the positive action quadrant of \(T^*T^2\), set \(R=P\partial_P+Q\partial_Q\) and use \(\iota_{X_g}\Omega=-dg\), \(\Omega=dP\wedge d\theta+dQ\wedge d\phi\). Then \(-Y=-R+X_g\) and \(g\) extends by zero to a compactly supported Hamiltonian on the full cotangent bundle. The flow stays in the positive quadrant when started there, as \(X_g\) vanishes near both fibre-axis hypersurfaces and \(-R\) cannot reach either from a positive starting action in finite time. With \(D_\tau\) the fibre dilation by \(e^\tau\), \(D_\tau\circ\Phi_\tau\) is Hamiltonian with generator \((D_\tau)_*X_g\) and Hamiltonian \(e^\tau g\circ D_{-\tau}\). For \(T=\log(S(y;s_y)/S(x;s_y))>0\), the isotopy
\[
 B_\tau=D_{-T}\circ(D_\tau\circ\Phi_\tau)\circ D_T,\qquad 0\le\tau\le T,
\]
starts at the identity and has a common compact support over this finite interval. Its endpoint sends \(L_{\rm out}\) to \(\Phi_T(L_{\rm in})\subset D_h\).

Fibre translation by the negative constant one-form of \(L_{\rm out}\) is symplectic and conjugates this to a compactly supported Hamiltonian isotopy of \(T^*T^2\) applied to the zero section. Hofer's Theorem 2 for compact connected base and a smooth compactly supported time-dependent Hamiltonian gives a trajectory with both endpoints on the zero section. The finite interval rescales to the theorem's \([0,1]\); changing the sign of the Hamiltonian changes to its convention. Undoing the translation yields \(B_T(L_{\rm out})\cap L_{\rm out}\ne\varnothing\). This contradicts the closed-domain separation, including at \(c=c_*\). The conclusion concerns every smooth graph for the exact stipulated collar and axis germs. [Hofer, §I.1, Theorem 2, p. 409][hofer]

[request]: ../research-progress/handoffs/REQUEST_E54_E55_WIDTH_THRESHOLD_20261129.md
[register]: ../research-progress/REGISTER.md
[collar]: E48_PHASE_REPLAY_20261129.md#explicit-reversed-pair-on-an-actual-collar
[selection]: E47_PHASE_SELECTION_20261129.md#exact-criterion-and-interpolation-with-margins
[radial]: E51_LAGRANGIAN_RADIAL_GAP_20261129.md#exact-action-coordinates-and-the-compact-filling
[hofer]: https://www.numdam.org/item/AIHPC_1985__2_6_407_0.pdf#page=4
