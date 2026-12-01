# QAF-E17 · A positive ball filling from one Hopf boundary profile

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded request designates GPT-6.2 Sol/ultra. The exact serving variant and effort are unavailable. Baseline **ec84b4dcc674**, E17 request rev. 1 **2839734c65cf**, and E15 return **6baaa1596ffc**. This is a working conditional construction in one fixed positive smooth Cartesian ball, pending independent replay. [E17 request](REQUEST_E17_HOPF_BOUNDARY_20261201.md) · [Second puncture](REQUEST_E14_SECOND_POINT_20261201.md) · [Dyadic comparison](RETURN_E15_SHELL_20261201.md)

## One literal sphere and its trace test

Let \(x=0\) be the specified point \(q\) in a positive smooth Cartesian chart. Suppose \(A_e\) is the given smooth real primitive on the punctured neighborhood and \(F_e=dA_e\) has positive square for the physical orientation. Choose \(s>0\) with \(\overline B_s\) in the chart and \(A_e\) defined on a two-sided collar of its sphere. Write \(j_r(n)=rn\) for the fixed angular marking \(n\in S^3\), \(E=\sum x^i\partial_{x^i}\), and
\[
 \sigma=dx^1\wedge dx^2+dx^3\wedge dx^4,\qquad
 \lambda=\tfrac12\iota_E\sigma,\qquad
 \alpha=j_1^*\lambda,\qquad b=j_s^*F_e .
\]
The sphere uses the outward-first orientation, with unit area form \(dA\), so \(d^4x=r^3\,dr\wedge dA\). The identity \(\iota_E\sigma^2=4\lambda\wedge\sigma\) gives \(\alpha\wedge d\alpha=dA/2\), since \(\sigma^2=2d^4x\). Thus \(\xi=\ker\alpha\) is a contact plane, with \(d\alpha|_\xi\) nowhere zero. If \(J\) is the standard orthogonal complex structure with \(\sigma(v,w)=\langle Jv,w\rangle\), the Reeb vector is \(R_\alpha(n)=2Jn\).

The single candidate for the desired positive function is
\[
 h=\frac{\alpha\wedge b}{\alpha\wedge d\alpha}.
\]
Indeed, any \(b=d(h\alpha)\) restricts to \(h\,d\alpha\) on \(\xi\). This formula gives that restriction automatically. The remaining tests are \(h>0\) everywhere and
\[
 b(R_\alpha,Y)=-Y(h)\qquad(Y\in\xi).
\]
These test the other two components of \(d(h\alpha)=dh\wedge\alpha+h\,d\alpha\), using \(\alpha(R_\alpha)=1\) and \(\iota_{R_\alpha}d\alpha=0\). Together they are necessary and sufficient for this trace profile in the given angular mark. They are unchanged as a test under multiplication of \(b\) by a positive constant, which multiplies \(h\) by that same constant.

## The star-shaped cap

Assume the trace passes. Choose \(0<c<\min_{S^3}\sqrt h/s\) and a smooth nondecreasing cutoff \(\chi(r)\in[0,1]\) equal to zero for \(r\le s/4\) and one for \(r\ge 3s/4\). Put
\[
 k(r,n)=r\big[c+\chi(r)(\sqrt{h(n)}/s-c)\big],\qquad K(rn)=k(r,n)n .
\]
Use the same smooth radial formula slightly beyond \(s\). The derivative
\[
 k_r=c+\big(\chi+r\chi'\big)(\sqrt h/s-c)\ \ge c
\]
and the bound \(k/r\ge c\) give an orientation-preserving embedding with
\[
 K^*d^4x=k^3k_r\,dr\wedge dA .
\]
The angular derivative of \(k\) drops out of \(dk\wedge dA\). Each ray is carried strictly increasingly onto the corresponding ray of the star-shaped region bounded by \(\sqrt{h(n)}\,n\). Its inverse is smooth away from the center by \(k_r>0\), and \(K(x)=cx\) near the center in Cartesian coordinates.

Set \(A_c=K^*\lambda\), \(F_c=dA_c=K^*\sigma\). In polar coordinates \(A_c=k^2\alpha\), including when \(k\) depends on \(n\), since \(\lambda\) vanishes on the radial vector. Therefore \(j_s^*A_c=h\alpha\) and \(j_s^*F_c=b\). On the full cap its square satisfies
\[
 F_c^2=2(k/r)^3 k_r\,d^4x\ \ge 2c^4\,d^4x .
\]
At the center \(A_c=c^2\lambda\) and \(F_c=c^2\sigma\). This verifies strict square positivity in the physical orientation through the Cartesian center.

## Full collar matching by an inverse flow

Work on the actual two-sided collar \((r,n)\) of the same sphere. Decompose \(F_i=dr\wedge\eta_i(r)+b_i(r)\), \(i=c,e\), with angular forms on the unit sphere. Their common tangential form at \(r=s\) is \(b\). Each full square has the sign of \(\eta_i(s)\wedge b\) in the outward sphere orientation, since \(F_i^2=2dr\wedge\eta_i(s)\wedge b\) there. For this \(b\), the allowed \(\eta\) form a convex open half-space at each point. It follows that
\[
 F_\tau=(1-\tau)F_c+\tau F_e,\qquad 0\le\tau\le1,
\]
has positive square on the cut. By compactness of \([0,1]\times S^3\) and continuity, choose \(\delta>0\) such that this is true on the whole common closed band \(|r-s|\le2\delta\), with a uniform lower bound in \(dr\wedge dA\). Choose \(2\delta<s\) and stay strictly inside the coordinate ball.

Write \(F_e-F_c=dr\wedge\eta(r)+\gamma(r)\). Since \(\gamma(s)=0\) and closedness implies \(\partial_r\gamma=d_{S^3}\eta\), the angular one-form
\[
 \Theta(r,n)=\int_s^r\eta(u,n)\,du,\qquad \Theta(\partial_r)=0 ,
\]
satisfies \(d\Theta=F_e-F_c\). It vanishes as a full covector at the cut. Define the local time-dependent vector field \(Y_\tau\) by \(\iota_{Y_\tau}F_\tau=-\Theta\). On the closed band the inverse of \(F_\tau\) as a map from vectors to covectors is uniformly bounded. Integration in \(r\) gives \(|dr(Y_\tau)|\le C|r-s|\) for a finite constant \(C\) independent of \(\tau,n\). In particular \(Y_\tau=0\) at \(r=s\).

Multiply \(Y_\tau\) by a smooth radial cutoff in \([0,1]\) equal to one on \(|r-s|\le\delta\) with support in \(|r-s|<2\delta\), and extend the result by zero to the whole coordinate ball. Let \(\psi_\tau\) be its flow from the identity. The supported smooth velocity gives diffeomorphisms through time one, with inverse given by the backward flow. They fix the cut pointwise and preserve the inside of the cut by uniqueness of solutions. They are the identity near the center and away from the support.

For \(a=\delta e^{-C}/2\), a trajectory ending at \(|r-s|<a\) at time one cannot exit \(|r-s|<\delta\) when traced backward to time zero. Indeed the same bound on the radial speed holds in either direction and gives \(|r(\tau)-s|\le |r(1)-s| e^{C(1-\tau)}\) up to any first exit. Along those trajectories the cutoff is identically one. The pullback derivative there is
\[
 \frac{d}{d\tau}\psi_\tau^* F_\tau
   =\psi_\tau^*\big(d\Theta+d\iota_{Y_\tau}F_\tau\big)=0.
\]
Consequently for \(\Phi=\psi_1^{-1}\) one has \(\Phi^*F_c=F_e\) throughout the actual open collar \(|r-s|<a\), in the full tensor including normal components. The diffeomorphism \(\Phi\) is orientation preserving because it belongs to a smooth isotopy from the identity, and restricts to a diffeomorphism of the cap. The cap primitive \(A_*=\Phi^*A_c\) therefore has positive square throughout the cap and agrees in curvature with the exterior on an open collar. The same assertions hold on its small outward extension, using the corresponding extension of \(K\).

On \(|r-s|<a\), \(A_e-A_*\) is closed. This collar retracts to \(S^3\), hence there is a single-valued smooth \(f\) with \(A_e-A_*=df\), for example the integral of this closed form from a fixed base point. Choose a smooth radial cutoff \(\zeta\) equal to one on \(|r-s|\le a/2\) with support in \(|r-s|<a\). The smooth function \(\zeta f\) extends by zero to the cap and its outward extension. There set
\[
 A_{\rm in}=A_*+d(\zeta f).
\]
Its curvature stays \(\Phi^*F_c\), and \(A_{\rm in}=A_e\) on \(|r-s|<a/2\). Define the replacement by using \(A_{\rm in}\) on \(r<s+a/4\) and the original \(A_e\) on the complement of the closed smaller ball \(r\le s-a/4\). The entire open overlap has literal primitive equality, so all exterior at \(r\ge s\), including any original held region there, keeps its prescribed primitive. The construction uses the same smooth point and the same angular identification. In particular the time-one flow provides the required normal matching within the fixed ball.

## Radial-collapse control and scope

For \(Q(x)=|x|^2x=r^3n\), the original punctured primitive is \(A_e=Q^*\lambda=r^6\alpha\), with \(F_e^2=6r^8d^4x>0\) for \(r>0\). The literal trace is \(b=s^6d\alpha\), and the test gives \(h=s^6>0\) on every admissible cut. For example take \(c=s^2/2\), giving \(K(x)=cx\) near zero and \(k=s^2r\) near the cut. In that collar the uncut interpolation is \(F_\tau=d(g_\tau(r)\alpha)\), where \(g_\tau(r)=(1-\tau)s^4r^2+\tau r^6\). Here \(\Theta=(\partial_\tau g_\tau)\alpha\), so the Moser field is \(-(\partial_\tau g_\tau/\partial_r g_\tau)\partial_r\). Its trajectories keep \(g_\tau(r(\tau))\) constant. Thus on a sufficiently thin collar the inverse map is \(r\mapsto r^3/s^2\), fixing the cut with radial derivative three at \(s\), and \(\Phi^*A_c=r^6\alpha\) there.

On every dyadic shell \(s\le r\le2s\), along \(x=re_1\) one has
\[
 F_e(re_1)=r^4(3dx^1\wedge dx^2+dx^3\wedge dx^4).
\]
The endpoint difference in operator norm is \(45s^4\), so any constant \(F_0\) and uniform shell bound \(\|F_e-F_0\|_{\rm op}\le\varepsilon\) require \(\varepsilon\ge45s^4/2\). Also \(s_{\min}(F_0)\le\|F_0\|_{\rm op}\le3s^4+\varepsilon\) by evaluation at the inner endpoint. The dyadic criterion \((1+2\pi)\varepsilon<s_{\min}(F_0)\) would give \(2\pi\varepsilon<3s^4\), a contradiction. The one-cut criterion therefore gives a positive filling for a control outside the dyadic sufficient condition, even with \(F_0\) free on each shell. [Dyadic norm and sign conventions](RETURN_E15_SHELL_20261201.md)

For each smooth positive punctured primitive on a specified positively oriented coordinate ball, the implication holds whenever one literal sphere has the displayed Hopf profile. For the second-puncture existence route, the remaining premise is to arrange such a sphere, or some other verified cap condition, while holding the prescribed original exterior. The calculation only tests this profile in the given angular mark.
