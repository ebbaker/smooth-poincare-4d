# QAF-E83 · Signed phase bounds and strict regional overlap

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded analytical E83 under B23. The [R34 request](REQUEST_R34_E83_E84_20261201.md), blob **bba3a7bff8c5**, designates GPT-6.2 Sol/ultra. Exact serving settings are unavailable. Scientific baseline **1580627342c6**. Inputs include [E59](RETURN_E59_INLET_FACTORIZATION_20261201.md) **80cc1450a497**, [E67](RETURN_E67_MOVING_CUT_20261201.md) **2b62d0b6fbf2**, [E70](RETURN_E70_ISOFLUX_PATH_20261201.md) **4b76a0d54311**, [E78](RETURN_E78_TERMINAL_INTERVAL_20261201.md) **383af7298dcb**, and [E79](RETURN_E79_COLLAR_CONTINUATION_20261201.md) **0114b97a5e5d**.

## Signed phase bounds on the original path

Keep the original smooth oriented twice-punctured minus Miller–Schupp specimen, the fixed E38 exterior \(A'\), one actual E57 comparison \(B_U\), and its unmodified E70 flat-normalized path \(A_v\) from \(B_U\) to \(A'\). Retain \(q\), \(s=1/128\), the whole rounded held set \(C\), the comparator center \(J\), the original end and both attachments and cap germs. In the original Cartesian radial marking write \(I=r^2/2\), \(I_0=s^2/2\), \(n\in S^3\), and use the compact band \(\mathcal K=[I_-,I_+]\times S^3\), \(0<I_-<I_0<I_+\), in the actual open path band. Put \(d_-=I_0-I_-\) and \(d_+=I_+-I_0\). The E59 free first box supports the path variation, including E70's correction, with uniform angular margins. The held angular complement, all original flat face and side germs, and the later slot outside this support are fixed. [E59 clearance and markings](RETURN_E59_INLET_FACTORIZATION_20261201.md#placement-and-complete-closed-germs) · [E70 actual correction](RETURN_E70_ISOFLUX_PATH_20261201.md#flat-cut-flux-correction)

Let \(u=1-v\) and let \(\Xi(u,\cdot)=-X_{1-u}^0\), where \(\iota_{X_v^0}d_x A_v=-\partial_v A_v\). Let \(b(u,z)=dI(\Xi(u,z))\) and \(S(u,z)=\int_0^u b(w,z)\,dw\) at the *same physical point* \(z\). For any trajectory \(z(u)\) starting on \(S_s\), the chain rule gives, up to any first radial escape,
\[
 I(z(u))-I_0
   =S(u,z(u))-\int_0^u (\Xi(w,\cdot)S(w,\cdot))(z(w))\,dw .
\]
For a collar starting at \(I(z(0))\), replace \(I_0\) on the left by that starting value. Thus the exact signs for sufficient elapsed-time bounds are
\[
 \begin{aligned}
 C_-(u)&=\max_{\mathcal K}[-S(u,\cdot)]_+
       +\int_0^u \max_{\mathcal K}[\Xi(w,\cdot)S(w,\cdot)]_+\,dw,\\
 C_+(u)&=\max_{\mathcal K}[S(u,\cdot)]_+
       +\int_0^u \max_{\mathcal K}[-\Xi(w,\cdot)S(w,\cdot)]_+\,dw .
 \end{aligned}
\]
At each \(u\) the displacement is bounded below by \(-C_-(u)\) and above by \(C_+(u)\). If \(\sup_u C_\pm(u)<d_\pm\), a first exit is impossible and the full terminal sphere and a sufficiently thin closed terminal collar continue compactly through the original path. For a start at \(u=a\), use the phase \(S(u,z)-S(a,z)\) throughout. If the maxima are taken on a smaller set, one must also enclose the trajectories in it or impose a verified entrance into a separately admitted region. In general \(\Xi S\) contains a radial as well as angular derivative. The integral of \(b\) at fixed position alone is insufficient unless this derivative term is controlled. The formula can account for repeated use of the same width, as on the exact local model below. No numerical bound on the two whole-band expressions is supplied by the original E70 path construction. [E67 signed radial motion](RETURN_E67_MOVING_CUT_20261201.md#signed-radial-motion) · [E78 repeated-pulse check](RETURN_E78_TERMINAL_INTERVAL_20261201.md#compact-exact-sweep-with-arbitrarily-large-required-wall-width)

## A true two-sided regional overlap at every parameter

Use the original radial angular mark \(n\). Let \(K\) be the set of \(n\) for which \(\Xi(u,I,n)=0\) for every tested \(u,I\). It is closed and contains the literal held angular complement, with open margin wherever the fixed E70 agreement has such margin. It is stationarity of the *full* zero-gauge field, equivalent to \(\partial_v A_v=0\) at all points of those columns. Put \(d_K(n)=\operatorname{dist}(n,K)\) in the round angular metric. In the splitting \(\Xi=b\partial_I+\Xi^{\rm ang}\) there exist finite nonnegative constants \(L,B_-,B_+\) such that
\[
 |\Xi^{\rm ang}(u,I,n)|\le Ld_K(n),\qquad
 [-b(u,I,n)]_+\le B_-d_K(n),\quad
 [b(u,I,n)]_+\le B_+d_K(n).
\]
For the angular field, integrate its covariant derivative along a shortest angular geodesic to a closest point of \(K\) at the same \(u,I\), with parallel transport. A compact bound on the angular covariant derivative gives \(L\). The same argument for the scalar \(b\) gives the finite quotients for both signs. These bounds require smoothness of the actual path and inverse curvature on a compact neighborhood. They do not require differentiability of the set \(K\) or any passage hypothesis.

Along a true trajectory started at time \(a\) with \(d_K(n(a))\le r_0\), the distance function is Lipschitz and has one-sided increase bounded by \(|\Xi^{\rm ang}|\). Grönwall in either time direction gives \(d_K(n(u))\le G r_0\), with \(G=e^L\) for the parameter interval of length one. Up to any first radial exit, forward motion in \(u\) uses at most \(G B_-r_0\) inward and \(G B_+r_0\) outward. Reversing \(u\) interchanges the signed constants. Set \(M=G\max(B_-,B_+)\) for a uniform two-direction estimate. These are bounds on the actual trajectories. For all starts in a centered collar whose initial directional width plus \(M r_0\) fits strictly in each \(d_\pm\), they prevent first radial escape. Compactness and smooth continuation then give the stated flows on an open neighborhood of each such closed tube.

Here are explicit nested tubes. Write
\[
 T(r,a_-,a_+)=\{d_K(n)\le r,\ I_0-a_-\le I\le I_0+a_+\},\qquad
 m=\min(d_-,d_+).
\]
Choose \(\epsilon>0\) with \(2G\epsilon M<m/8\), taking any sufficiently small positive angular radius if \(M=0\). At the native and comparison endpoints respectively take genuine closed tubes
\[
 T_{\rm N}=T(\epsilon/(2G),d_-/4,d_+/4),\qquad
 T_{\rm B}=T(2G\epsilon,3d_-/4,3d_+/4).
\]
On both tubes the required true flow exists through the entire parameter interval. For \(T_{\rm B}\) the radial widths along the backwards-in-\(u\) flow stay below \(3d_\pm/4+m/8\le7d_\pm/8\); for \(T_{\rm N}\) they are smaller. Denote the same zero-gauge flow by \(\Phi_{b,a}\) from \(a\) to \(b\) in \(u\). Set \(T_{\rm mid}=T(\epsilon,d_-/2,d_+/2)\). For every \(u\in[0,1]\),
\[
       \Phi_{u,0}(T_{\rm N})\ \Subset\ \operatorname{int}T_{\rm mid},
       \qquad
       T_{\rm mid}\ \Subset\ \Phi_{u,1}(\operatorname{int}T_{\rm B}) .
\]
For the first inclusion, the arrived angles have \(d_K\le\epsilon/2\), and the arrived widths are at most \(d_\pm/4+m/8\le3d_\pm/8\). For the second inclusion, flow each point of \(T_{\rm mid}\) to \(u=1\). Its angle has \(d_K\le G\epsilon<2G\epsilon\) and its widths are below \(d_\pm/2+m/8\le5d_\pm/8<3d_\pm/4\). Uniqueness and invertibility of the actual terminated flow then give the inclusion into the *image* from the comparison endpoint. The angular cutoff distances describe compact neighborhoods and play no role as differentiable coordinates. This explicit containment, including spare radial and angular margins, holds at every candidate join and concerns the one fixed E57 ball. The regional transported curvature and primitive comparison are the E67 pullback and relative exact correction on the overlapping open tubes. The flow on the literal held part is stationary. If \(K=S^3\), the field vanishes on the whole tested band and the full sweep is the identity. [E79 strict image overlap and primitive comparison](RETURN_E79_COLLAR_CONTINUATION_20261201.md#full-primitive-on-the-recovered-collar)

## The actual normalization column and the angular mark

In E70's reserved literal column, use *its* auxiliary unitary physical coordinates \((I,t,W)\), where the flat normalization gives \(A_v=I\,dt+\eta+c(v)\beta(t,W)\,dt\), \(c(0)=c(1)=0\). The prenormalization path is literally fixed there across the tested band. Contraction with \(F_v=dI\wedge dt+\omega+c(v)d_W\beta\wedge dt\) gives
\[
 \Xi=c'(v)\beta\,\partial_I\big|_{t,W},\qquad
 b=c'(v)\beta,\qquad S=-c(v)\beta,\qquad \Xi S=0,\qquad v=1-u .
\]
Consequently a terminal label there follows \(I(u)=I(0)-c(1-u)\beta(t,W)\) with its physical \(t,W\) fixed, as long as the actual width fits. With \(\beta\ge0\) the inward and outward phase costs from either stationary endpoint are respectively \(\beta\max_v[c(v)]_+\) and \(\beta\max_v[-c(v)]_+\). For a collar these must fit strictly after its starting widths are also included. Each sign is bounded on a sufficiently small neighborhood of the zero set of \(\beta\) in the true physical column by continuity. No total variation in \(c\) enters this calculation. The interior where \(\beta>0\) still needs its actual amplitudes and widths. [E70 correction amplitude](RETURN_E70_ISOFLUX_PATH_20261201.md#flat-cut-flux-correction)

The angular coordinates derived from this local chart are \((t,\widehat W)\) with \(\widehat W=W/\sqrt{2I}\). In them
\[
 \partial_I\big|_{t,W}
   =\partial_I\big|_{t,\widehat W}
      -\frac{1}{2I}\big(\widehat x\partial_{\widehat x}
                          +\widehat y\partial_{\widehat y}\big).
\]
Thus the same physical translation can have nonzero angular motion. Its radial and angular terms cancel when applied to \(S=-c(v)\beta(t,\sqrt{2I}\widehat W)\) at fixed \(v\). One cannot declare it a pure radial field in the original angular mark or another physical inlet chart. Within the reserved rim, if \(c\) is nonconstant, a direction there is in \(K\) exactly when \(\beta(t,\sqrt{2I}\widehat W)=0\) on all its tested radii, using zero extension at the column boundary. If \(c\equiv0\) there is no added variation in this rim. This identifies the normalization column's contribution to the stationary set in the true marking. The regional proof above uses the original global angular mark and the full field.

## Active directions and a compact residual test

The complement of \(K\) is the open angular projection of the actual nonzero primitive variation within the tested band and parameter interval. Indeed invertibility of \(F_v\) identifies nonzero \(\Xi\) with nonzero \(\partial_v A_v\). If \(K\) is proper, its frontier in the connected angular sphere meets the closure of the active projection. Every positive uniform neighborhood of \(K\) therefore includes some directions of genuine variation beyond the stationary set. This concerns the projection over the full tested band, and does not assert variation at the specific radius \(I_0\) or on a particular arriving orbit. The size of the covered active region beyond that frontier has not been measured.

The residual terminal labels \(\{d_K(n)\ge\epsilon/(4G)\}\) form a compact subset of the active projection. They overlap the known terminal region from \(T_{\rm N}\). One sufficient remaining test is a compact cleared sweep on the **same** zero-gauge field from this entire residual terminal set, either to the comparison endpoint or to strict entry into \(\operatorname{int}T_{\rm mid}\) at a certified parameter. Direct signed phase enclosures or bounds on true finite trajectories can supply that test, with positive radial margin along the residual segment. A strict entry into the larger comparison-reachable tube gives the rest of its continuation. Joining with the regional sweep then covers the whole terminal sphere, and compactness provides a true open collar for E67. A test using a different gauge on the residual labels requires a single compatible ambient transport or a strict join that can be smoothed as in E79. Separate gauges on overlapping labels alone supply no such construction. Neither the residual clearance nor a whole-band signed phase bound has been established on the original E70 path. E40 and E41 retain the [sole register's requirements](../REGISTER.md#r28r32--displaced-cuts-and-continuation-from-the-same-ball).
