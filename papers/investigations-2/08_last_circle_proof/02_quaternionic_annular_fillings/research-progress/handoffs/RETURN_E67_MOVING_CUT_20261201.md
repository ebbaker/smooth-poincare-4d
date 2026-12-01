# QAF-E67 · Backward transport of the physical cut

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded non-author E67 under B23. The [R25 request](REQUEST_R25_E67_20261201.md), blob **f167624f44f4**, designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. Checkout **e44375e3bdc3** and the working [E64 return](RETURN_E64_BAND_PATH_20261201.md), blob **9df6b9b43784**. The native input is [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md), blob **472a0bb38806**, with the [E57 ball](RETURN_E57_ONE_DISK_REPLAY_20261201.md), blob **12152287c43a**, and the optional [E59 literal inlet](RETURN_E59_INLET_FACTORIZATION_20261201.md), blob **80cc1450a497**.

Backward continuation of the terminal cut through the whole genuine path, for one smooth relative gauge, suffices to produce a positive exact comparison ball matching the full native primitive at the original cut. A strict two-sided bound by the integrated positive and negative radial speeds suffices for continuation. Equal endpoint fluxes do not imply clearance. There are genuine based loops at the actual native endpoint with the same literal held data for which continuation must exit the band for every angular gauge.

## Signed radial motion

Use the smooth genuine path \(A_v\), \(0\le v\le1\), on an open band about \(r=s=1/128\) from \(A_0=B\) to \(A_1=A'\) in the original positive \(q\)-marking. Fix a tested closed band \([a,b]=[s-e_-,s+e_+]\) compactly inside the open band with \(e_-,e_+>0\). The ball is the ordinary auxiliary comparison and the exterior is on the original smooth oriented twice-punctured minus Miller–Schupp specimen. On an open angular collar off \(U\), the full primitive is independent of \(v\) and literal. All changes inside the cone over \(U\) miss the full rounded held set \(C\). The positive center neighborhood \(J\) is below the open band.

Write \(A_v=q_v\,dr+a_v\), \(F_v=d_xA_v=dr\wedge p_v+b_v\), with \(x=(r,u)\) and the derivative \(d_x\) at fixed \(v\). In the positive angular frame \(\nu\), take \(\iota_{Y_v}\nu=b_v\), \(h_v=p_v(Y_v)>0\). For a smooth real relative gauge \(f_v(r,u)\) supported in a compact subset of \(U\) and constant zero near the parameter endpoints if desired, define \(X_v\) by
\[
 \iota_{X_v}F_v=-\partial_v A_v+d_x f_v .
\]
Since \(Y_v\) lies in the kernel of \(b_v\), evaluating this identity on \(Y_v\) gives the exact radial speed
\[
 x_v:=dr(X_v)=
       \frac{-\,(\partial_v a_v)(Y_v)+Y_v f_v}{h_v}.
 \tag{1}
\]
The definition solves all angular and radial components of the vector by invertibility of \(F_v\). In particular the radial derivative of \(f_v\) can affect the angular motion. The vector is identically zero wherever the common literal germ holds and the gauge vanishes. Along a backward trajectory \(z(v)\) starting at \(z(1)\in S_s\) one has
\[
 r(z(v))=s-\int_v^1 x_\tau(z(\tau))\,d\tau .
 \tag{2}
\]
Positive forward radial speed spends the inward backward allowance. Negative forward radial speed spends the outward backward allowance.

For example, take the maxima over the whole tested band and angular sphere. The strict bounds
\[
 \int_0^1 \max_{[a,b]\times S^3}[x_v]_+\,dv<e_-,
 \qquad
 \int_0^1 \max_{[a,b]\times S^3}[-x_v]_+\,dv<e_+
 \tag{3}
\]
give uniform positive clearance. Integrate (2) up to any putative first exit. Each signed partial integral is bounded by its corresponding total nonnegative integral in (3), so the trajectory remains a uniform positive distance from both faces. Smoothness on the surrounding band and compactness then give the full backward flow. One can also work with direct continuation of the cut inside the open band. If each terminal point continues there on the whole closed parameter interval, continuous dependence of the smooth flow makes the sweep of the compact sphere a compact subset of the open band. This yields positive clearance from its omitted faces and backward continuation for an open neighborhood of the terminal cut. Equation (3) is sufficient for this conclusion, and the trajectory-wise condition gives its direct version.

## Inverse pullback and the literal seam

With a compact sweep in the open band, cut off \(X_v\) radially using a plateau on a neighborhood of its whole radial projection. Extend the cut-off field by zero to the full auxiliary comparison space. Its support lies in the free cone, outside \(J\), and away from the original attachments. Its time-dependent flow \(\Psi_{v,1}\), based at the identity at \(v=1\), agrees with the uncut backward flow on a terminal open collar by continuous dependence and the clearance. Since
\[
 \partial_v F_v+\mathcal L_{X_v}F_v
      =d_x\bigl(\partial_v A_v+\iota_{X_v}F_v\bigr)=0
\]
on that sweep, integration gives \(\Psi_{0,1}^*F_0=F_1\) on the **original** terminal collar. This is the backward flow pullback of the comparator to the terminal marking. Set \(B^*=\Psi_{0,1}^*B\) on the whole comparison ball and its outer collar. It is smooth with positive exact curvature because the ambient flow is orientation preserving.

The full primitive matches by the same time integration. On the terminal collar,
\[
 \begin{aligned}
 \partial_v(\Psi_{v,1}^*A_v)
   &=d_x\!\left(\Psi_{v,1}^*(f_v+A_v(X_v))\right),\\
 A'- B^*&=d_x G,\qquad
 G=\int_0^1\Psi_{v,1}^*(f_v+A_v(X_v))\,dv .
 \end{aligned}
 \tag{4}
\]
On the fixed angular complement and its rim collar, the flow is the identity, \(X_v=0\), and \(f_v=0\). Thus \(G=0\) there. With a radial cutoff \(\zeta\) supported inside the terminal collar and one on a smaller collar, the smooth primitive \(B^*+d_x(\zeta G)\) is literally \(A'\) near the whole original cut, including its normal component. It equals the original comparator near \(J\), \(C\), and the held side germs. In particular the cut flux and enclosed squared-curvature integral are \(\pi^2s^4\) by equality to the native trace and Stokes. Attaching the original exterior at that seam uses the unchanged \(q\)-marking, original end, and both native attachments and cap germs. This conditional construction yields a positive real exact field across the given ordinary hole once clearance has been verified on one actual comparator.

## Flux and a smooth adverse control

Let \(H_v(r)=\int_{S_r} A_v\wedge F_v\) with the outward orientation. Differentiate the tangential expression on the closed sphere and integrate by parts. For a positive angular volume \(\nu\) extended over the sphere,
\[
 \partial_v H_v(r)
    =2\int_{S_r}(\partial_v a_v)(Y_v)\,\nu
    =-2\int_{S_r}h_v x_v\,\nu.
 \tag{5}
\]
Indeed \(d_u b_v=0\) gives \(\int Y_v f_v\,\nu=0\). Endpoint equality at \(s\) makes the integral of (5) over \(v\) vanish. Clearance concerns partial time integrals along trajectories, with both signs controlled.

A stronger necessary condition on a chosen path follows from a cut assumed to continue in the tested open band \((a,b)\). Its intermediate sphere \(\Sigma_v=\Psi_{v,1}(S_s)\) has the original orientation and flux \(H_1(s)\) by (4), applied with starting parameter \(v\). Use the ambient cutoff furnished by the compact sweep with support strictly between \(a\) and \(b\). Then \(D_v=\Psi_{v,1}(\overline B_s)\) contains \(B_a\) and lies in \(B_b\) because the cutoff flow is the identity near and beyond these two radial faces. Stokes on \(D_v\setminus B_a\) and \(B_b\setminus D_v\), where \(F_v^2\) is positive, implies
\[
                 H_v(a)<H_1(s)<H_v(b).
 \tag{6}
\]
This uses the actual embedded sphere and allows angular overhangs. The necessary inequalities depend only on the path at the band faces and are independent of the choice of gauge.

To violate the lower inequality while retaining the actual endpoint germs, choose the E59 placement in the straight literal inlet and a common band strictly within its radial clearance. Choose \(\ell\ge0\), a nonzero smooth function supported in a small angular subdisk of \(U\) with closure in this literal cone on the entire band. Use \(I=r^2/2\) and the fixed angular coordinates \(t,\hat W=W/r=(\hat x,\hat y)\) from the positive inlet chart. The actual native primitive there is
\[
 A'=I\vartheta,\qquad
 \vartheta=dt+\hat x\,d\hat y-\hat y\,d\hat x,\qquad
 \vartheta\wedge d_u\vartheta>0.
\]
Take a smooth nonnegative parameter pulse \(T_v\), identically zero near both ends of an added parameter segment. On this segment insert the loop based at \(A'\) which equals \((I+T_v\ell)\vartheta\) where it changes and equals \(A'\) everywhere else. Smoothness and exact support follow from the literal chart and the compact support of \(\ell\). The half-square in the support is
\[
   (I+T_v\ell)\,dI\wedge\vartheta\wedge d_u\vartheta>0 .
\]
The terms involving \(d_u\ell\wedge\vartheta\) vanish in this square. The first part of the path is the E64 path, with stationary joins. On a fixed slice \(I_a=a^2/2\), the increase in flux during the loop is
\[
 \int_{U}\left((I_a+T_v\ell)^2-I_a^2\right)\vartheta\wedge d_u\vartheta .
\]
It is unbounded as the pulse height grows. Choose height so that \(H_v(a)>H_1(s)\) at one inner parameter. This violates the necessary Stokes inequality for every gauge simultaneously. For the zero gauge, the loop has \(X_v=-T_v'\ell\,\partial_I\) in the literal chart, giving the same adverse inward sign by (2). The path and its loop preserve the exact literal endpoint primitives and endpoint flux for the chosen actual E57 ball and fixed A'.

An outward adverse version is possible on a sufficiently thin collar with the same literal support. Replace the inserted local primitive by \(e^{-T_v\ell}I\vartheta\) in the loop. Its positive half-square coefficient relative to \(dI\wedge\vartheta\wedge d_u\vartheta\) is \(e^{-2T_v\ell}I\). At a fixed positive pulse height the flux deficit on the outer face is \(I_b^2\int_U(1-e^{-2T_v\ell})\vartheta\wedge d_u\vartheta>0\). Its limit as \(b\downarrow s\) is strictly positive, whereas \(H_1(b)-H_1(s)\to0\). Taking \(b>s\) sufficiently close to \(s\) violates the upper inequality in (6). Both controls use genuine smooth changes of path in the actual inlet and preserve the held germ. They leave open clearance for another path on the same band.

The remaining input is a gauged path with a verified compact backward sweep, or sufficient signed drift bounds for one actual comparator. The [sole register](../REGISTER.md) owns E40 and E41 release, including the independent full trace and compact native reconstruction.
