# SP4-CRV-E01 r1 · carving the ordered canonical Hopf cocores

2 December 2026, America/New_York (3 December UTC). For Edward B. Baker III, with OpenAI Codex assistance. The [frozen request](../research-progress/handoffs/REQUEST_E01_LOCAL.md) specifies lead gpt-6.2-astra/ultra and fixed E work gpt-6.2-sol/ultra. The lead launcher explicitly selected gpt-6.2-sol/ultra for this separate helper. Its actual model, effort, serving variant and tier are unavailable here. Input base `cf64966eb4d2a835fc98a1dacf6ff0387a61a717`, including [SHC E09](../../notes/E09_PUNCTURE.md). Gabai's arXiv:2212.02004v2, Definition 13.11, Remark 13.12 and Theorem 13.13 with proof, printed p. 64, were checked for the scope of inverse attachment. The following proof supplies explicit charts for the standard one-pair case of the cocore carve used there. [Primary passage](https://arxiv.org/pdf/2212.02004v2#page=64)

## Oriented attachments and disk neighborhoods

Let \(B=\{|p|\le 1\}\subset\mathbb C^2\) have complex orientation and give \(S^3=\partial B\) its outward-first orientation. Fix the extending collar \(c(x,s)=(1-s)x\) of the target ball for \(x\in S^3\) and \(|s|<1/64\). Let \(K_1=(e^{i\theta},0)\) and \(K_2=(0,e^{i\theta})\), in that order, each oriented by increasing \(\theta\). The two complex coordinate disks in \(B\) meet transversely once with sign \(+1\), so \(\operatorname{lk}(K_1,K_2)=+1\). For \(|w|<4\), put \(a=1/8\) and set

\[
A_1(\theta,w)=\big(e^{i\theta}\sqrt{1-a^2|w|^2},a\overline w\big),\qquad
A_2(\theta,w)=\big(a\overline w,e^{i\theta}\sqrt{1-a^2|w|^2}\big).
\]

Both are smooth embedded solid-torus charts. In the first image \(|p_2|<1/2\), and in the second \(|p_1|<1/2\), so the enlarged charts are disjoint. For \(i=1,2\), glue \(H_i=D^2_z\times D^2_w\) by \((e^{i\theta},w)\mapsto A_i(\theta,w)\) on its attaching face. The disk factors have complex orientations. At \(K_1\), before conjugating \(w\), the boundary frame \((\partial_\theta,\partial_{\Re w},\partial_{\Im w})\) has positive image in \(S^3\). Interchanging the two complex factors preserves orientation. Thus the conjugation makes both gluings orientation reversing on the attaching face, as required for an oriented \(B_1\). A push-off at constant real \(w<0\) is disjoint from the spanning hemisphere for \(K_i\) where the other complex coordinate is real and nonnegative. Its linking with \(K_i\) is zero. This gives the Seifert longitude at both attachments, with the handle normal coordinates given by the two real coordinates of \(w\).

The core and the ordered proper cocore of \(H_i\) are \(Q_i=D^2_z\times\{0\}\) and \(C_i=\{0\}\times D^2_w\). Orient each by its complex disk coordinate. At every point of each \(C_i\) use the oriented normal frame \((\partial_{\Re z},\partial_{\Im z})\) in its own handle. At \(\partial C_i\) both vectors are tangent to the boundary face \(|w|=1\). The push-off given by either frame direction keeps the \(w\) coordinate and shifts the center in the \(z\) disk. For both disks the framed carve neighborhood is \(N_i=D^2_z(1/2)\times D^2_w\), contained in the larger product \(D^2_z(3/4)\times D^2_w\). Here \(D^2_z(r)\) is the closed complex disk of radius \(r\). The rounding below leaves those larger products in the attached manifold unchanged.

## Two smooth shell charts

Before rounding, use coordinates \((\theta,w,t)\) at each attachment by setting

\[
p=(1+t)A_i(\theta,w)\quad(t\le 0),\qquad
(z,w)=\big((1-t)e^{i\theta},w\big)\quad(t\ge 0).
\]

The first expression is on the ball, and the second is on the annulus of the handle. Their common face is \(t=0\) for \(|w|\le1\). An auxiliary chart with the same coordinates and \(|w|<4\) allows rounding across the edges. Use the shear \(u=e^{-t}w\) on \(|u|<2\), \(-1/8<t<5/8\), which stays inside \(|w|<4\). In these coordinates put \(s_0(u)=-\log |u|\) for \(u\ne0\). The vertical side \(|w|=1\) has equation \(t=s_0(u)\). The unrounded union of the ball and handle in the chart is \(t\le \max(0,s_0(u))\), with the constraint inactive near \(u=0\) in the stated range of \(t\).

Take \(\delta=1/32\). For \(\varepsilon>0\), let \(k_\varepsilon(y)\) be \(\exp[-1/(1-(y/\varepsilon)^2)]\) for \(|y|<\varepsilon\), zero elsewhere, and normalized to integral one. Define

\[
m_\varepsilon(v)=\int_{\mathbb R}(v-y)_+k_\varepsilon(y)\,dy.
\]

This function has \(0\le m_\delta'\le1\), equals \(v_+\) for \(|v|\ge\delta\), and majorizes \(v_+\) by convexity and evenness. Round the attaching edge of each handle by using \(t\le m_\delta(s_0(u))\) in the chart. This adds the reentrant rounding where \(|s_0(u)|<\delta\) and \(0\le t\le\delta\). Outside that region the manifold agrees with the original gluing. In particular the boundary near the cocores remains \(|w|=1\).

Carve by deleting the relative interior of \(N_i\), which includes its boundary-face points with \(|z|<1/2\). Write \(L=1-1/2=1/2\). The unrounded exterior while in this chart has \(t\le\min(L,m_\delta(s_0(u)))\). Round its convex edge inwards with the profile

\[
h(u)=m_\delta(s_0(u))-m_\delta\big(m_\delta(s_0(u))-L\big),\qquad h(0)=L.
\]

The exterior is \(t\le h(u)\). At the upper edge \(|s_0-L|<\delta\) one has \(m_\delta(s_0)=s_0\), and the formula replaces only the corner where \(t=L\) and \(|w|=1\) meet. The majorant property makes the rounded domain a subdomain of the unrounded exterior. The derivative of \(v-m_\delta(v-L)\) is nonnegative, and that expression at \(v=0\) is zero. Thus \(0\le h\le L\). It is smooth, constant \(L\) near \(u=0\), and vanishes for \(|u|\ge e^\delta\). The lower attachment rounding and upper carve rounding are disjoint. This construction fixes the same smoothing convention for the first exterior and the simultaneous exterior.

## Maps on the ball, shell and spectator

Use \(\chi(\tau)=m'_{\delta/2}(\tau+3/64)\), which is smooth, nondecreasing, zero for \(\tau\le-1/16\), and one for \(\tau\ge-1/32\). Define

\[
f_u(\tau)=\tau+\chi(\tau)h(u),\qquad \tau=f_u^{-1}(t).
\]

Here \(\partial_\tau f_u=1+\chi'(\tau)h(u)\ge1\) and \(f_u(0)=h(u)\). The unique inverse is smooth jointly in \(u,t\) and takes \(t\le h(u)\) to \(\tau\le0\). In either shell chart define the flattening map to the original ball by

\[
u=e^{-t}w,\qquad \tau=f_u^{-1}(t),\qquad
p'=(1+\tau)A_i(\theta,e^\tau u).
\]

On the original ball piece use its coordinates \(p=(1+t)A_i(\theta,w)\). On the retained annular piece of \(H_i\) use \(\theta=\arg z\) and \(t=1-|z|\). The same smooth formula applies to both pieces and to the rounding. Its inverse from the ball chart is given by \(u=e^{-\tau}w'\), \(t=f_u(\tau)\), \(w=e^tu\). It preserves orientation since shear, the strictly increasing change of collar coordinate, and inverse shear give a positive chart-to-chart Jacobian in the same coordinates. It is the identity for \(t\le-1/16\) or \(|u|\ge e^\delta\), so its support is contained in the corresponding one of the two disjoint charts. Extend by identity off that chart.

In the first inverse attachment carve \(C_1\) and apply the map only for \(i=1\). It gives an oriented diffeomorphism from the first rounded exterior to the ball with \(H_2\) attached via the original \(A_2\) and the same attachment rounding. On the whole spectator \(H_2\), its attaching chart, and its product neighborhood and normal frame along \(C_2\), this diffeomorphism is the identity. The geometric incidence removed is the single transverse \(Q_1\cap C_1\), with sign \(+1\) from the order \((z,w)\). Its intersection is contained in the deleted product, and the rest of \(H_1\) in the exterior is absorbed into the ball collar by the formula. The spectator core and cocore retain their own single intersection. The second chart effects the second inverse attachment. Since the two charts are disjoint, applying both maps gives the same full exterior identification \(\Phi:E_{12}\to B\) in either order or with both carves made at once.

## The exterior collar of the recovered ball

For \(s\ge0\) the fixed collar \(c\) is inside \(B\) and on the exterior side of the complementary coordinate ball in \(S^4=\mathbb R^4\cup\{\infty\}\). To see the extended coordinate description, let \(R\) conjugate the first complex coordinate and define \(b(v)=Rv/|v|^2\) for \(v\ne0\), \(b(0)=\infty\). Inversion and \(R\) each reverse orientation in the finite chart, so \(b\) is an orientation-preserving coordinate embedding extending past its unit ball. Then \(c(x,s)=b(Rx/(1-s))\) on both sides.

The marked collar of \(E_{12}\) is \(\Phi^{-1}c\). In a support chart write \(x=A_i(\theta,w_x)\). Its exact expression is

\[
\tau=-s,\qquad u=e^s w_x,\qquad t=-s+\chi(-s)h(u),\qquad w=e^tu.
\]

For \(s\ge0\) these points are in the rounded exterior, and \(\Phi\) has the prescribed value \((1-s)x\) on them. For negative \(s\) the same equations give a smooth extension through the boundary into the auxiliary chart. Away from the two support charts the collar map is the original radial collar. After the first inverse attachment these equations apply on the restored first patch. On the second patch the original sphere still passes through the spectator attachment, and the spectator's outer boundary and its rounding have their unchanged identifications. The whole original sphere supplies a boundary collar only after both inverse attachments.

Where \(h(u)>0\), the old gluing level \(t=0\) is inside the exterior and is sent to \(\tau<0\). The restored boundary is the graph \(t=h(u)\), which is sent to \(\tau=0\). Hence agreement with the marked collar uses the transported parameters above. Pointwise identity on the old attaching level there would send interior points to the ball boundary. The stabilized outer boundary has the attachment profile before the upper cut and includes \(|w|=1\) near both cocores. The boundary of the full carve has the profile \(h\), which also includes the new cut faces.

This proves the inverse-attachment and marking predictions for one positive ordered \(0,0\)-framed Hopf pair with its canonical product cocores. The marking is chosen in this standard model and followed by an explicit map in the sense of the collar comparison in [SHC E09](../../notes/E09_PUNCTURE.md). A placement or framed-band choice for a transported named pair remains a B01 input. The calculation gives no named move or global recognition result.
