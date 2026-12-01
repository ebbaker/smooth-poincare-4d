# Radial return and signed action of the annular height change

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. E56 is the bounded calculation on the frozen R28 height and one fixed admissible R26 thickness. The repository base is `7c644bae2097`. The working-tree SHA-256 prefixes are `7f694ea04f68` for the R28 request and `451bf2fc03dc` for the R26 action input. The packet requests Sol 6.2/ultra. Actual serving model and effort are unavailable. The calculation uses the original exact real two-form and physical Riemannian metric on the oriented prepared puncture. E55 owns the full ambient extension and the signed strip comparison. [Frozen R28 input](../research-progress/handoffs/DLP_R28_ANNULAR_TWIST_20261201.md) · [R26 action and metric](DLP_B17_SECOND_FACE_ACTION_20261201.md) · [Original driven dynamics](DLP_R13_DRIVEN_FACE_ACTION_20261201.md)

The marked edge is a simple physical one-turn return with circulation \(C+\pi n h^2>\ell p_*\). The entire plateau band has that circulation. Counter-rotating transition circles give negative one-turn returns on the same face, and the untouched center and old core circles also give negative returns.

## Exact return on the changed face

Write \([v,w]=v_1w_2-v_2w_1\), \(J(v_1,v_2)=(-v_2,v_1)\), and \(y=R_{-\omega s}u\), where \(\omega=-2\mu/\delta^2\). Use \(Y=y/(b\delta)\), \(z=y-d\), \(I=|z|^2/2\) and the frozen \(k(I)\). The new height before the R26 transport is
\[
 F_k(s,u)=p_*-\mu|u|^2/\delta^2+\delta^4 H(Y)+k(I).
\]
Since \(R_{\omega\ell}=-\mathrm{Id}\), the twisted deck \((s,u)\mapsto(s+\ell,-u)\) becomes the ordinary period \(\ell\) in \((s,y)\). The frozen \(d=(27\delta/64)e_1\) and \(h=\delta/64\) give
\[
 B(d,2h)\subset\{25\delta/64<|y|<29\delta/64\}
 \subset\{3\delta/8<|y|<\delta/2\}.
\]
The support of \(k\) is within \(\sqrt{5/4}\,h\) of \(d\), avoids the center \(d\), and is separated from the taper and section wall. Also \(|k|\le\nu w\le p_*/128\). These bounds put this graph on the height plateau of the R26 maps on the full changed subannulus and at all intermediate translated heights. [R26 plateau and shear](DLP_B17_FOLDED_DISK_20261201.md#the-compact-side-and-the-fold)

The track has \(v=u+q(s)\), \(L=F_k+g-[q',u]\) and \(t=s+B(L)\). The terms from \(-[q',u]\) and from the transverse translation cancel in the pullback of \(\Omega=dt\wedge dL+dv_1\wedge dv_2\). The shear adds \(B'(L)dL\wedge dL=0\). Hence the pullback is \(ds\wedge d_uF_k+du_1\wedge du_2\). In \((s,y)\) coordinates the rotation term in \(du_1\wedge du_2\) cancels the quadratic part of \(ds\wedge d_uF_k\). The increasing-\(s\) generator of the kernel is consequently
\[
 X=\partial_s+J\nabla_y\big(\delta^4 H(y/(b\delta))+k(I)\big).
\]
On the undriven annulus \(3\delta/8\le |y|\le\delta/2\), \(I\) is constant and \(dz/ds=k'(I)Jz\). Every moving centered circle lies strictly within the annulus. The physical return follows decreasing \(s\), so its map is \(z\mapsto R_{-\ell k'(I)}z\). At \(I_0=h^2/2\) one has \(k=0\) and \(k'=-\nu\). The proposed edge \(y(s)=d+R_{-\nu s}he_1\) satisfies this equation and closes across the original deck. Since the material longitude is monotone and the track is embedded, the first return is simple and once covered, with one decreasing material longitude turn and \(n\) positive planar revolutions around \(d\). Even \(n\) gives \(y(\ell)=y(\ell/2)=y(0)=y_*\). The literal old curve with \(y(s)=y_*\) lies on the new physical trace because \(k(I_0)=0\). Its constant \(y\) violates the kernel equation, which requires \(y'=-\nu J(he_1)\) there. The proposed section relabeling carries the strip edge to the moving solution of the kernel equation.

Put \(x=(I-I_0)/w\) and \(Q_\chi(x)=\chi(x)+x\chi'(x)\). For moving radii the physical rotation number is \(\rho(I)=nQ_\chi(x)\). The following classification includes the endpoints of the smooth transition.

| Radial data | Physical behavior |
| --- | --- |
| \(I=0\) or \(Q_\chi(x)=0\) | Stationary in rotating coordinates, with a physical one-turn circle. This includes all points of the old annulus outside the height support. |
| \(|x|\le 1/2\) | Every phase closes after one turn with rotation number \(n\). |
| \(1/2<|x|<1\), \(\rho=m/j\ne0\) in lowest terms | Every phase closes after \(j>0\) material turns, with \(m\) signed revolutions. The exact radius criterion is \(n(\chi(x)+x\chi'(x))=m/j\). |
| \(1/2<|x|<1\), \(\rho\notin\mathbb Q\) | Aperiodic characteristic, with dense returns in phase on its invariant circle and dense flow on the resulting two-torus. |

The stationary transition radii solve \(Q_\chi(x)=0\) exactly. The even function \(Q_\chi\) takes values strictly below 1 in the positive transition and satisfies \(\int_{1/2}^1 Q_\chi(x)dx=-1/2\). Its average on that interval is \(-1\), with endpoint values 1 and 0, so its minimum is strictly below \(-1\). In particular it crosses both 0 and \(-1\), and its range contains rational and irrational rotation numbers after multiplication by \(n\). The criterion allows multiple solutions for a given rotation number. The assumption of a strictly decreasing \(\chi\) in the transition alone gives no count of those solutions.

## Physical clock and both leg integrals

Use the same original metric as in R26, with \(Q_{\rm ax}=\rho_{\rm ax}^2+4z_{\rm ax}^2\) and \(\rho_{\rm ax}^2=x_1^2+x_2^2\) evaluated at the new track. At fixed \((s,u)\), set \(M=L_s-\nabla_uL\cdot q'(s)\). The defining function \(L_{\rm ambient}-L(s,u)\), evaluated with \(s=t-B(L_{\rm ambient})\), \(u=v-q(s)\), has negative side inside. Its conormal is \((1+B'M)dL_{\rm ambient}-Mdt-L_{u_1}dv_1-L_{u_2}dv_2\). Taking its metric norm relative to ambient density \(Q_{\rm ax}^{-1}\) gives
\[
 D_k=\frac{\sqrt{M^2+Q_{\rm ax}(1+B'M)^2+L_{u_1}^2/\rho_{\rm ax}^2+
                              \rho_{\rm ax}^2Q_{\rm ax}L_{u_2}^2}}{Q_{\rm ax}}>0.
\]
The pullback of outward volume is \(-D_k\,ds\wedge du_1\wedge du_2\). The physical characteristic \(K\), defined by contraction of that volume against the trace, follows \(-X/D_k\) in the track coordinates. For any descending segment \(s_+\to s_-\) its time is
\[
 T_{+,-}=\int_{s_-}^{s_+}D_k(s,u(s))\,ds.
\]
The outward traversal uses \((s_+,s_-)=(\ell,\ell/2)\), and the return uses \((\ell/2,0)\). If a segment is subdivided by the physical projection, \(dt/ds=1+B'(L)XL\) along it. Where this is nonzero its time element is \(D_k|dt|/|1+B'(L)XL|\). The material formula includes the turning points and uses the density integrated separately on each leg.

Let \(\lambda(v)=[v,dv]/2\) and take the chart primitive \((a-L)dt+\lambda(v)\), in the original period class \(P=\ell a\). Write \(U_B'(L)=(a-L)B'(L)\), with \(U_B=0\) below the shear support. In the radial coordinates its pullback is
\[
 (a-p_*-\delta^4 H(Y)-k-g+[q,q']/2)\,ds+\lambda(z)+dE,
 \qquad E=[q,u]/2+U_B(L)+[d,z]/2.
\]
The annular height and rotation enter with this sign because \(\lambda(u)=\lambda(y)+\omega|y|^2ds/2\), and translating \(y=z+d\) changes \(\lambda\) by \(d([d,z]/2)\). A different boundary primitive has an additional exact term \(df\) on the track, since the chart primitive has the required longitude period and the marked boundary is a three-sphere. On a radial trajectory \(\lambda(z)(X)=Ik'(I)\). With \(E_f=E+f\) the action on either radial leg or any of its subsegments is therefore
\[
 A_{+,-}=\int_{s_-}^{s_+}\big(p_*-a+k-Ik'+g-[q,q']/2\big)\,ds
             +E_f(s_-,u(s_-))-E_f(s_+,u(s_+)).
\]
On either entire leg the integral part is \(\big[C+\ell(k-Ik')\big]/2\), since \(g\) contributes \(\ell p_*/16\) and \(-[q,q']/2\) contributes \(\pi\delta^2/2\) on each half. Their sum is the R26 gain \(\Gamma=\ell p_*/8+\pi\delta^2\). On the marked return the centered endpoints vanish in the chart gauge. Its outward leg has endpoint term \(+\delta u_{m,2}+U_B(L_m)\) and its return leg has the negative, with \(u_m=R_{\omega\ell/2}y_*\) and \(L_m=L(\ell/2,u_m)\). At the seams the heights are below the shear support and \(q=0\). At the midpoint the height is above the support, where integration by parts gives \(U_B(L_m)=\int B(L)\,dL\). The support in \((4p_*/3,8p_*/5)\) and \(\|B\|_\infty<\ell/128\) give \(|U_B(L_m)|<\ell p_*/480\). The transverse term has magnitude at most \(7\delta^2/16\le 7\ell p_*/(32\pi)\). Both marked leg actions in this chart gauge are therefore strictly positive, since the common integral part is greater than \(\ell p_*/2\). An arbitrary gauge adds its own endpoint differences. Each physical leg mean is its action divided by its own actual time.

## Closed and aperiodic signs, and the old leaves

A \(j\)-turn radial return has signed action \(j[C+\ell(k-Ik')]\), true time \(\int_0^{j\ell}D_k(s,u(s))\,ds\), and invariant physical mean equal to their quotient. Exact terms cancel over all \(j\) turns. On an irrational invariant torus the linear material flow preserves and has unique probability given by normalized \(ds\,d\arg z\), by irrational rotation on its section. With physical time the probability has density proportional to \(D_k\) against that measure, giving mean \((C/\ell+k-Ik')/\langle D_k\rangle\). The sign in both cases is exactly the sign of
\[
 C+\ell\nu\big(I_0\chi(x)+I x\chi'(x)\big).
\]
On the plateau this equals \(C+\ell\nu I_0=C+\pi n h^2>\ell p_*\). On stationary radii it is \(C+\ell k<0\), using \(C/\ell\le 13p_*/8-a\) and \(|k|\le p_*/128\). The same bound proves negativity when \(k'\ge0\). In particular a transition root of \(Q_\chi=-1\) gives a negative return with rotation number \(-n\) on both symmetric radii. The displayed sign formula decides the other transition actions radius by radius. Across the full annulus the unmodified center and every constant-\(y\) label where \(k=k'=0\) retain their R26 physical curve, time and negative action \(C\). The stationary transition labels have physical heights shifted by their value of \(k\).

The core and entire taper lie in a region where \(k\) vanishes on a neighborhood, so they retain the R26 physical trace, field and clock. In particular the three displaced core critical labels \(Y_i=(x_i,0)\) of \(H\), with \(12x_i^3-3x_i^2-8x_i+1=0\), still have exactly \(C+\ell\delta^4H(Y_i)<0\) and the same one-turn periods. On \(1<|Y|<3/2\) the taper field is \(dY/ds=(\delta^2/b^2)J\nabla H\). Its stationary labels satisfy \(\nabla H=0\), and on each regular compact level circle the first physical section return is the time-\(-\ell\) map of this displayed equation. A characteristic on that circle closes precisely when its material flow period is commensurate with \(\ell\). The action of any surviving core or taper trajectory on each physical leg is the R26 integral of \(p_*-a+\delta^4(H-Y\cdot\nabla H/2)+g-[q,q']/2\), with its original endpoint differences and physical time. The R26 smallness bound makes this integrand at most \(5p_*/2-a<0\). In particular, every closed core or taper trajectory has strictly negative action after cancellation of its endpoints. [Original taper and core](DLP_R13_DRIVEN_FACE_ACTION_20261201.md) · [R26 legs and surviving probabilities](DLP_B17_SECOND_FACE_ACTION_20261201.md)

The positive marked action tests the actual orbit required by the R27 strip comparison. The coexisting negative periodic probabilities exclude a positive primitive on this specific new boundary in every real gauge. This calculation concerns the frozen prepared input and its tracked face. [R27 comparison and fixed-ball criterion](../manuscript/quaternionic_boundary_potentials.tex)
