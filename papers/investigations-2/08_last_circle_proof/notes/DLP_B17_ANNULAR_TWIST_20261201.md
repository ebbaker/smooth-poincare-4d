# Positive strip flux at the marked annular return

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Lead derivation E55/E59, selected lead retained, exact serving telemetry unavailable. Base `7c644bae2097` with working-tree R26–R27 and Appendix E. [Frozen marked trial](../research-progress/handoffs/DLP_R28_ANNULAR_TWIST_20261201.md) · [Frozen radial comparison](../research-progress/handoffs/DLP_R29_RADIAL_BAND_20261201.md) · [Original signed strip](DLP_B17_FOLDED_DISK_20261201.md#a-flux-constraint-on-attempts-with-larger-swept-area). This is a construction on the given smooth oriented Riemannian one-circle preparation. The [original native cut](../01_named_spheres_and_variants/notes/LCP_B21_NATIVE_BALL_INTAKE_20261129.md) is still an \(S^1\times S^2\) with a signed integrated helicity and an unmeasured compact exterior.

## The ball and the physical return

Use the R26 negative-axis Darboux chart and its original exact physical form. Write \([v,z]=\det(v,z)\), \(\lambda(v)=[v,dv]/2\), and use **physical transverse length** \(y=R_{-\omega s}u=b\delta Y\). The deck makes \(y\) periodic. Denote the old graph by \(F\), the old fold maps by \(\Psi\), the old material disk radius by \(R=\delta/2\), and the annular circulation on the folded boundary by
\[
 C=\ell(p_*-a)+\Gamma,\qquad \Gamma=\ell p_*/8+\pi\delta^2 .
\]
At \(y_*=(7\delta/16,0)\) put \(h=\delta/64\), \(d=y_*-h e_1\), \(I=|y-d|^2/2\), \(I_0=h^2/2\). Use the even \(n\), \(\nu=2\pi n/\ell\), width \(w\), and smooth even cutoff from E55. Replace \(F\) by \(F+k(I)\), where \(k=-\nu(I-I_0)\chi((I-I_0)/w)\). The displacement is at most \(p_*/128\). Both the support and the section reparametrization below are in \(B(d,2h)\), with \(25\delta/64\le |y|\le29\delta/64\) on its closure. This ball is strictly within the old undriven annulus. The transition width can be small at large \(n\) while remaining positive at every fixed member.

Here are complete markings. Start with the [original positive disk ball](DLP_R13_EXTENDED_DISK_AND_MOMENTS_20261201.md) before the R26 translations, with its two-sided extension. On the Darboux chart take the time-one map of the vector field \(k(I)\,c_p(p)\partial_p\), with \(c_p=1\) on \([7p_*/8,9p_*/8]\) and smooth compact support in \((3p_*/4,5p_*/4)\). The whole height path on the new support lies on the plateau since the unmodified height lies between \(15p_*/16\) and \(p_*\). The flow is smooth, periodic in the rotating frame, and extends by the identity. Compose with the **same full** cutoff translations and shear of [R26](DLP_B17_FOLDED_DISK_20261201.md#the-compact-side-and-the-fold). Even on the buffered disk \(|u|\le17\delta/32\), the bounds \(\mu(17/32)^2+\delta^4\|H\|_\infty+p_*/128<p_*/8\) and \((17\delta/32)\|q'\|_\infty<p_*/16\) leave all tracked height paths within the R26 plateau \([3p_*/4,9p_*/4]\), and the transverse paths have \(|v|<4\delta\). The original separation of the negative-axis chart, the compact inside, positive disk, line, frame, end, cap, sole twisted zero \(Z\) and both collar sides therefore persist. In particular the central parameter disk, including its attachment and original positive orientation, is physically the entire R26 disk. Its flux is
\[
 \Phi'=P-\ell(p_*+\delta^4)-\Gamma=-C-\ell\delta^4>0 .
\]
The same flows prescribe the changed rounding or are the identity off their support. The complete boundary data are the restriction of the pullback of the original \(\Omega\) by this smooth marking and the volume of the induced physical metric.

In these coordinates the restricted form on the folded track is
\[
 \eta=dy_1\wedge dy_2+ds\wedge d_y\{\delta^4 H(y/(b\delta))+k(I)\}.
 \tag{1}
\]
Indeed \(\omega|y|^2/2=-\mu |u|^2/\delta^2\); the transverse rotation cancels its radial derivative. The \(q'\) terms and \(dB\wedge dp\) cancel as in R26. At the launch \(H=0\) on its whole neighborhood. Write \(J(x_1,x_2)=(-x_2,x_1)\). The increasing-material characteristic satisfies \(y'=k'(I)J(y-d)\). At \(I_0\), \(k=0,\ k'=-\nu\), so its solution is \(y_\gamma(s)=d+R_{-\nu s}he_1\). Its base degree in the outward orientation is one turn in decreasing \(s\). It is an embedded simple closed curve since it is a graph of one material longitude in an embedded solid torus. The physical-time change cannot add or remove a return. The old stationary curve \(y=y_*\) still lies on the physical boundary, but its tangent fails (1).

To carry the marked strip as a strip on the new boundary, at each \(s\) take the time-one flow \(f_s\) in the section of the vector \((y_\gamma(s)-y_*)c(y)\), where \(c=1\) near \(\overline B(d,h)\) and is supported in \(B(d,2h)\). The segment followed from \(y_*\) stays in the plateau by convexity. The loop of section maps is periodic, is the identity at the seams and midpoint, and fixes a neighborhood of the central rim. Scaling its generating vector by \(\tau\in[0,1]\) contracts this loop relative to the seams and the fixed rim. To extend this change of marking into the compact ball, use the pre-fold graph collar \((s,y,l)\), \(l=p-F(s,R_{\omega s}y)-k(I)\). Apply the same vector field at fixed \(s,l\), multiplied by a smooth cutoff in \(l\) supported on the two-sided collar and equal to one near zero. Extend by identity and conjugate by the fold. This reparametrizes the ball, fixes its central disk, and leaves its physical image and metric unchanged. It carries the old strip parameter to \(y(s,r)=f_s(ry_*)\). The new positive full marking is the composition with this collar map. There is no change of the meridional frame at the central disk or longitude coefficient of the primitive.

## The strip and both outward legs

Orient the parameter strip by \(ds\wedge dr\), so its inner rim has increasing \(s\) and its outer orbit decreasing \(s\). Integrating the \(ds\wedge d_y\) term of (1) along \(r\) gives \(-\ell\delta^4\), from the two edge values; this includes the whole taper and both crossings of the local bump. Integrating the planar term by Stokes in the \(y\)-plane gives
\[
 -\int_0^\ell\lambda(y_\gamma)(y'_\gamma)\,ds=\pi n h^2 .
\]
The linear term from the displaced center integrates to zero. Consequently
\[
 e=\pi n h^2,\qquad
 A_\gamma=e-\ell\delta^4-\Phi'=C+\pi n h^2,\qquad
 \ell p_*< A_\gamma\le\ell p_*+2\pi h^2.                 \tag{2}
\]
The upper bound uses minimality among positive even integers and \(C<0\). On the unrelabelled radial parameter the new image still has strip integral \(-\ell\delta^4\), by (1). Its outer edge follows the old noncharacteristic tangent. Keeping the physical old strip itself would even leave the new graph at heights changed by \(k\). This distinguishes a measured sign on the same section launch and transported marking from evaluating a relabelled non-orbit.

For completeness let \(u=R_{\omega s}y_\gamma(s)\), \(L=F+k+g-[q',u]\), \(v=u+q\), \(t=s+B(L)\), and \(D\) be the positive physical Gram density in \((s,u_1,u_2)\) on the new graph. Write \(z=y_\gamma-d\) and \(E=[q,u]/2+C_B(L)\), \(C'_B(p)=(a-p)B'(p)\), normalized to zero below the shear support. In the matched chart primitive the time and signed action on *any* physical leg in decreasing \(s\) are
\[
 \begin{split}
 T_{+,-}&=\int_{s_-}^{s_+}D(s,u(s))\,ds,\\
 A_{+,-}&=(p_*-a+\nu I_0)(s_+-s_-)
 +\int_{s_-}^{s_+}\big(g-[q,q']/2\big)ds
 -[d,z(s_+)-z(s_-)]/2+E(s_-)-E(s_+).
 \end{split}                                                    \tag{3}
\]
This follows by integrating the physical primitive, including both translation endpoints and the shear. It applies to each component of the true outside set \(|v(s)|>R\) or of the high set \(L(s)>3p_*/2\), with endpoints at the corresponding crossings. Equivalently their total elapsed time is the first integral with the relevant indicator. All points of the disk leave the original footprint for \(|q|>2R\) and reenter; overlap at a material section has the R26 circular-lens area. At the high midpoint \(|v|\ge3\delta/2\) and \(L>3p_*/2\). The middle core still has its original reversal of projected physical base. Equation (3) is regular there as a material-clock formula. Each of the two material halves contributes \(A_\gamma/2\) before the primitive endpoints since \(n\) is even and each half has gain \(\Gamma/2\). In the chart gauge the endpoints are \(+E(\ell/2)\) on \(\ell\to\ell/2\), and its negative on \(\ell/2\to0\). Here \(|[q,u]/2|\le7\delta^2/16\), and the high midpoint is above the shear support, so \(|C_B(L)|=|\int B\,dp|\le\ell p_*/480\). The resonance bound \(\pi\delta^2/\ell\le p_*/2\) gives \(|E(\ell/2)|<\ell p_*/2\). Thus even the two chart-gauge half actions are positive in this normalization. Other smooth gauges add the actual difference of endpoint values to each open leg. The closed sign is intrinsic.

## Other returns and the full material disk

On a modified radius inside \(B(d,2h)\) the increasing-section return is rotation by \(\ell k'(I)\). For a rational rotation its orbit closes after the denominator-many turns. The outward action per turn averaged over this period, for \(k'\ne0\), equals \(C+\ell(k-Ik')\). For a stationary point the same expression is its one-turn action. In an irrational rotation this expression is the numerator of the torus mean per turn. The physical period or suspended density must be computed on that torus. Throughout the central plateau every radius has \(k'=-\nu\) and the same strictly positive action (2). On either flank the secant of \(k\) over a transition of length \(w/2\) has slope \(+\nu\), whereas at its endpoints the derivatives are \(-\nu\) and zero in the corresponding order. The derivative is strictly above \(+\nu\) somewhere in between, giving at least two interior radii on each flank with \(k'=+\nu\). The actual action at each of these opposite-winding one-turn returns is
\[
 C+\ell(k-I\nu)\le C+\ell\nu(2w-I_0)\le C-\ell\nu I_0/2<0.
\]
This bound holds around every phase on those four distinct radii. The [orbit calculation](DLP_B17_ANNULAR_TWIST_ACTION_20261201.md) locates *all* signs by the radius criterion, including stationary transition levels. Outside the support all the old undriven annulus and the three displaced core circles keep their trajectories, periods and adverse actions. Any other periodic components in the old driven core or its taper keep the original autonomous level-set return and physical rate. There is no assumption that these explicitly tracked components exhaust all dynamics on the attaching regions.

The full \(R\)-disk has the same transported area \(\pi R^2\), translating wall, and entering and leaving footprints, including partial overlap. On the actual disk at every \(s\),
\[
 \int k\,d^2y=2\pi\int_{I_0-w}^{I_0+w} k(I)\,dI=0,\qquad
 \int\left(k-\tfrac12 y\cdot\nabla k\right)d^2y=2\int k\,d^2y=0 .
\]
The boundary term vanishes by the strict interior support. The full normalized moving-wall term from R26 still contains \([q,q']/2\); it cannot be dropped in taking the physical mean. The disk probability weights material area-time by the **new** Gram density. Its mean equals the negative R26 numerator divided by the new mean density. The B15 noncircular material disk and its own moving wall and clock avoid the entire change. The [disk calculation](DLP_B17_ANNULAR_TWIST_MEASURE_20261201.md) also treats the off-center moving disks inside the altered annulus. Any one of these negative probabilities already excludes a positive primitive everywhere on this complete sphere, including all attachments and rounding.

## A whole radial band and one-turn returns

Consider a radial height \(k(s,I)\) on a compact annulus \(0<I_-<I_+\) inside the undriven part of the folded graph. It may vary smoothly in material time, and it may have any slopes compatible with the embedded graph. Use the same form, signed longitude period, material trace and fold there. Let \(U(I)=\int_0^\ell k(s,I)ds\). The increasing return rotates by \(U'(I)\). Indeed \(I\) is constant and the angular velocity about \(d\) is \(k_I\). The term from the offset \(d\) in the primitive is an exact angular-position endpoint, since \(\lambda(y)=I\,d\theta+d([d,y-d]/2)\). The exact fold term is periodic as well. The signed per-turn quantity
\[
 A(I)=C+U(I)-I U'(I)
\]
is the full angular mean of a turn, and the actual closed action at every phase of every integer-turn radius. At an individual nonreturning phase the open arc also has endpoint terms. If \(U'/(2\pi)=j/m\) in lowest terms, the closed action is \(m A(I)\).

The increasing field preserves \(I^{-2}|ds\,dI\,d\theta|\). Thus the physical density proportional to \(D I^{-2}|ds\,dI\,d\theta|\) defines an invariant probability on the band. Since the edges are tangent, extension by zero gives a Borel invariant measure on the complete boundary. Its numerator before normalization is
\[
 2\pi\int_{I_-}^{I_+}\frac{A(I)}{I^2}\,dI
 =2\pi\left[C\left(\frac1{I_-}-\frac1{I_+}\right)
      +\frac{U(I_-)}{I_-}-\frac{U(I_+)}{I_+}\right].                \tag{4}
\]
The physical denominator is \(\int D I^{-2}|ds\,dI\,d\theta|>0\). The offset endpoint and both physical legs enter before the angular/time integration. The identity uses \((U-IU')/I^2=-(U/I)'\). If both integrated edge heights vanish, (4) is strictly negative and its edge tori have probability zero. This holds even when the ordinary uniform-area average of the added height is large. If the edge heights are changed, (4) measures the signed boundary contribution their change must supply.

On a narrow annulus there is a sharper consequence. Suppose \(U(I_-)=U(I_+)=0\), and write \(M=\max U'\ge0\). If \(M=0\), then \(U'\equiv0\) and every radius returns in one turn with action \(C\). Otherwise take the largest nonnegative multiple \(m\) of \(2\pi\) **strictly below** \(M\). An interior Rolle zero and an interior point with derivative bigger than \(m\) yield an interior \(I\) with \(U'(I)=m\), also when \(m=0\) or the maximum is on an edge. Since \(U(I)\le M(I-I_-)\),
\[
 A(I)\le C-m I_-+(M-m)(I-I_-)\le C+2\pi(I_+-I_-).                  \tag{5}
\]
The last term added to \(C\) is the transverse symplectic area of the entire band. The resulting orbit is simple, has one material turn, and its outward periodic probability has mean \(A(I)/T\) with its genuine period. Here any full off-center circle in the tracked disk has radius at most \(R\); hence its band's area is at most \(\pi R^2=\pi\delta^2/4\le\ell p_*/8\). The right-hand side of (5) is at most \(\ell(7p_*/4-a)<0\). Thus *every* two-zero-edge radial edit of this kind leaves a strictly negative interior one-turn orbit. The reasoning is local to the specified invariant band and the known primitive period. It needs neither an unchanged orbit outside the band nor the odd bump's cancellation. The [radial replay](../reviews/DLP_B17_RADIAL_BAND_REPLAY_20261201.md) and [separate one-turn check](../reviews/DLP_B17_ONE_TURN_REPLAY_20261201.md) address these hypotheses.

This gives a test for the next boundary. If a surviving band has the same radial suspension, period and integrated edge heights, (4) and (5) bound what any increase of angular speed can accomplish there. A candidate with transverse exchange out of the band needs the physical return of the exchanged area and the original compact inside. The full-disk test still applies whenever the exchanged area remains in a larger returning disk.
