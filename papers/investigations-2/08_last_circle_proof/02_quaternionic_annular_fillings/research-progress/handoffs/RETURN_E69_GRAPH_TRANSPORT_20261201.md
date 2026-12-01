# QAF-E69 · Relative transport of an isoflux moving cut

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded non-author E69 under B23, checkout **e44375e3bdc3**. The [R26 request](REQUEST_R26_E68_E69_20261201.md), blob **9d1a6b99de7c**, designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. Inputs include the [E64 genuine band path](RETURN_E64_BAND_PATH_20261201.md) **9df6b9b43784**, [E67 transport](RETURN_E67_MOVING_CUT_20261201.md) **2b62d0b6fbf2**, and [E60 inlet geometry](RETURN_E60_INVERSE_SLOT_REPLAY_20261201.md) **1918b0113171**. The following is a conditional test on a given calibrated graph family with its marked native endpoints.

## Signed normal motion and its relative equation

Use the genuine positive exact family \(F_v=d_x A_v\), \(v\in[0,1]\), on a common open radial band of the marked \(q\)-chart. Here \(d_x\) holds \(v\) fixed. The native E38 member \(A'\) is the terminal primitive and the E57 ball \(B_U\) is the initial primitive. Work on the original smooth oriented twice-punctured minus Miller–Schupp carrier with \(q=((0,3),e_3)\), physical \(s=1/128\) and \(I_0=s^2/2\), the full rounded \(C\), both native attachments and Cartesian cap germs, and the original chiral end normalization. The filled comparator has its original center \(J\). Let
\[
 j_v(y)=(R(v,y),y),\qquad j_0(y)=j_1(y)=(s,y)
\]
be the given smooth, stationary-end graph family of marked spheres with compact clearance in the band. The graph and band primitive are fixed on an open neighborhood of the angular complement of the residual inlet. Orient each graph outward. The graph's pulled-back data, characteristic, and ambient radial pairing are
\[
 a_v=j_v^*A_v,\quad b_v=d_y a_v,\quad
 \iota_{X_v}\nu=b_v,\quad
 p_v=j_v^*(\iota_{\partial_r}F_v),\quad
 \kappa_v=p_v(X_v)>0.
\]
Here \(\nu\) is a smooth positive angular volume equal to \(dt\wedge\omega\), \(\omega=dx\wedge dy\), in the inlet labels of the original cut. In these labels the ambient forms are evaluated on the actual graph, including its radial differential. In coordinates \((\rho,y)\), \(\rho=r-R(v,y)\) at fixed \(v\), the half-square along the graph is \(\kappa_v\,d\rho\wedge\nu\). This proves the sign and the fact that \(X_v\) is smooth and nowhere zero. Put \(n_v=\dot R\,\partial_r\) along \(j_v\), with a dot denoting differentiation in \(v\). The graph velocity and the positive characteristic time have distinct parameters.

Use the Moser convention \(\iota_{V_v}F_v=-\dot A_v+d_x f_v\). Define the scalar graph gauge \(q_v=j_v^* f_v+A_v(n_v)\circ j_v\), where the last term means evaluation along \(j_v\). The derivative of the pulled-back primitive is
\[
 \dot a_v=j_v^*\dot A_v+j_v^*(\iota_{n_v}F_v)+d_y(A_v(n_v)\circ j_v).
\]
Write \(V_v^{\rm ang}\) for the angular component of \(V_v\) in \((r,y)\). On the graph the exact forward normal mismatch is
\[
 dr(V_v)-d_y R(V_v^{\rm ang})-\dot R
   =\frac{X_v q_v-\dot a_v(X_v)}{\kappa_v}.
\]
In fact \(\iota_{V_v-n_v}F_v\) evaluated on \(j_{v*}X_v\) kills the graph-tangent part and tests its radial normal component against \(\kappa_v>0\). Thus the field follows the prescribed unparametrized graphs precisely when
\[
                       X_v q_v=g_v,\qquad g_v=\dot a_v(X_v).
\tag{1}
\]
The angular term \(d_y R(V_v^{\rm ang})\) is needed for a graph with slope. When the graphs are the fixed radius \(s\), this reduces to the E67 signed normal speed with numerator \(X_v f_v-\dot a_v(X_v)\). Reversing the direction of evolution reverses the rate of the mismatch. Using \(I\) in place of \(r\) multiplies the radial version of the mismatch by \(R>0\), with the reciprocal change in the normal pairing.

For a fixed relative support take a single slightly larger regular inlet box \(Z=[t_-,t_+]\times\overline B\) enclosing the residual disk, with room in the same literal native band and away from the whole \(C\). The residual graph motion and the relative variation of the path have a common compact angular support in \(\operatorname{int}Z\). On collars of the two faces and side the original cut stays flat, \(a_v=I_0dt+\eta\), \(b_v=\omega\), \(X_v=\partial_t\), \(\eta=(x\,dy-y\,dx)/2\), and \(g_v=0\). Seek \(q_v\) smooth jointly in \((v,y)\) with common compact angular support in \(\operatorname{int}Z\). A solution of (1) defines the boundary value \(f_v\circ j_v=q_v-A_v(n_v)\circ j_v\). A smooth extension constant in the graph normal coordinate near \(\rho=0\) and cut off radially gives an ambient relative gauge. Compact clearance and the fixed angular support allow one common normal-width margin for the cutoff. The actual choice of normal derivative of \(f_v\) may change the tangential velocity, while it leaves (1) and the normal mismatch unchanged. Conversely any such relative graph-following Moser field gives (1). If specified by the closed compensation one-form in the Moser equation, the compensation is exact on the spherical collar by \(H^1(S^3;\mathbb R)=0\). Its potential can be normalized on the connected fixed angular complement. The direct construction here fixes the larger inlet complement. To demand identical support in a smaller region one must also arrange that \(q_v\) vanishes on every part of its complement, including between distinct encounters of a characteristic with that region. [E67 conventions and cut transport](RETURN_E67_MOVING_CUT_20261201.md#signed-radial-motion) · [E60 actual inlet](RETURN_E60_INVERSE_SLOT_REPLAY_20261201.md#physical-inlet-signs-and-support)

## Exact chord test in a single straight inlet

Suppose for every \(v\) the field \(X_v\) has full boundary-relative traversal of \(Z\). Let \(\Phi^v_\ell\) be its characteristic flow in the positive physical normalization \(\iota_{X_v}(dt\wedge\omega)=b_v\) on the inlet. For each entrance label \(w\in\overline B\) let \(\tau_v(w)\) be the first upper-face time and \(\psi_v(w)\) its absolute label there. Hit times and the flow coordinates are smooth jointly in \(v,w\), since both face hits are transverse and the side is standard. Compactness over parameters and closed disk gives a common time bound. A necessary and sufficient condition for (1) with the stated relative support is
\[
       J_v(w):=\int_0^{\tau_v(w)}
                       g_v\bigl(\Phi^v_\ell(t_-,w)\bigr)\,d\ell=0
           \quad \text{for every }(v,w).
\tag{2}
\]
Necessity integrates (1) from the entrance, where \(q_v=0\), to the exit, where \(q_v=0\). For sufficiency put
\[
 q_v\bigl(\Phi^v_\ell(t_-,w)\bigr)
          =\int_0^\ell g_v\bigl(\Phi^v_\xi(t_-,w)\bigr)\,d\xi .
\]
The flow chart gives smoothness, including dependence on \(v\). The source vanishes on common face and side collars. The normalization at entry and the zero exit integral make the primitive zero on both face collars. It is zero on the full straight side rays. It extends smoothly by zero outside \(Z\) and is stationary with zero value on the parameter end intervals. The test uses physical \(X_v\)-time along actual flights. A flight can turn in the coordinate \(t\) in the interior. A sufficient way to certify the traversal premise is a uniform fixed-horizon entry test as in E43 on this **local** product, with validated field and flow enclosures. A positive margin on \(X_v^t\) throughout \(Z\) also suffices. [E43 relative traversal](RETURN_E43_CLOCK_AND_EXIT_20261201.md#finite-certificate-and-exit-derivative)

A weaker sufficient test starts from the joint compact support of \(g_v\) in \([0,1]\times\operatorname{int}Z\). Verify that every point of this support has finite backward entrance and forward exit hits in \(Z\), with their common literal collars and positive clearance from the transverse wall on the active trajectories. The open set with both finite transverse hits contains the compact support. In its joint through-flow coordinates the support projects to a compact subset of the open set of regular parameter-label pairs. Integrate on those through trajectories and require (2) on every loaded chord. All other through chords have zero integrand. On the transit region the same entrance formula is smooth and its support stays in the compact saturation of those loaded labels, with the face collars removed using the zero chord integrals. Hence it extends by zero across the boundary of the transit region, without solving on trajectories avoiding the source. Certified finite forward and backward hits of compact flow cells around the support give a direct version of this condition. An unsupported trapped component is harmless. A trapped trajectory meeting the source requires its own smooth solution. In particular a periodic orbit would require the integral of \(g_v\) over its period to vanish, and every invariant probability carried by the tested trajectories would require zero integral of \(g_v\). These necessary averages alone give no smooth relative primitive in a trapped region. All native trapping outside \(Z\) is irrelevant because both \(g_v\) and \(q_v\) are identically zero there.

## Absolute exit, action and the flux constraint

Under complete passage the marked exits preserve \(\omega\). Define the side-normalized flight action
\[
 S_v(w)=\int_{\gamma_{v,w}}a_v-I_0(t_+-t_-),
 \qquad d_w S_v=\psi_v^*\eta-\eta .
\]
The path derivative holding \(w\) fixed has no interior contribution from path motion because the flight tangent is in the kernel of \(b_v\). The first endpoint is fixed, and the last endpoint stays on the flat upper face with transverse velocity \(\dot\psi_v(w)\). Therefore
\[
 \dot S_v(w)=J_v(w)+\eta_{\psi_v(w)}\bigl(\dot\psi_v(w)\bigr),\qquad
 d_wJ_v=\psi_v^*(\iota_{Z_v}\omega),\quad
 Z_v=\dot\psi_v\circ\psi_v^{-1}.
\]
The second formula follows by differentiating the action differential and cancelling the exact term from the Lie derivative of \(\eta\). Thus (2) is equivalent to \(\dot\psi_v=0\) for all parameters, since the disk is connected and its outer collar has \(J_v=0\). The full absolute exit must be constant, and then the normalized action is constant as well. This gives a direct test on the physically marked exits without differentiating any time of flight at a fixed elapsed time. [E60 action in the physical marking](RETURN_E60_INVERSE_SLOT_REPLAY_20261201.md#physical-inlet-signs-and-support) · [E45 related endpoint variation](RETURN_E45_RADIAL_SCATTERING_20261201.md#variation-of-the-normalized-action)

There is an endpoint obstruction even without assuming traversal in advance. A relative graph-following Moser flow induces angular diffeomorphisms identity near the inlet boundary, pulling the graph curvatures back to their initial one. They preserve the oriented characteristic line fields, since they preserve orientation and pull back the rank-two forms. The terminal E38 graph is flat and its chosen inlet is completely straight. The conjugacy would therefore force full inlet traversal at every graph and the identity absolute inlet exit at every parameter. In particular, at a flat E57 initial graph either interior trapping or a nonidentity absolute inlet exit rules out this exact relative mechanism for that comparator. When the support-only test succeeds, the conjugacy also proves this full local traversal from the literal terminal endpoint. This conclusion leaves the original native trapped field farther along the gate outside the held inlet comparison.

For a closed graph the flux derivative is
\[
 \frac{d}{dv}\int_{S^3}a_v\wedge b_v
       =2\int_{S^3}\dot a_v\wedge b_v
       =2\int_{S^3}g_v\,\nu .
\]
The first equality is integration by parts and the second uses the positive characteristic normalization. Isoflux therefore imposes a single mean-zero equation. With full passage on the inlet and relative support, the flight coordinates pull \(\nu\) back to \(d\ell\wedge\omega\), since \(X_v\) preserves \(\nu\) and its entry flux is \(\omega\). The mean-zero condition becomes \(\int_{\overline B}J_v(w)\,\omega=0\), rather than (2). Equivalently \(\int\dot S_v\,\omega=2\int J_v\,\omega\), by area preservation and \(\int_{\overline B}\eta(Z_v)\omega=\int_{\overline B} (J_v\circ\psi_v^{-1})\omega\). The latter identity follows by integrating \(\eta(Z_v)\omega=H_v\omega-d_W(H_v\eta)\) for \(H_v=J_v\circ\psi_v^{-1}\), zero near the rim. Isoflux controls the mean action variation and leaves the absolute exit variation open.

For a test on the actual native straight inlet take a smooth compactly supported \(h(t)\) with \(\int h\,dt=1\) and a nonzero centered radial \(G(W)\) of compact support and zero disk mean. Put a small parameter pulse \(\beta(v)\), zero near the parameter ends, into a local path based at the actual \(A'\), with graph \(r=s\). In the literal product at \(q\) the modified primitive is
\[
 A'_v=A'+\beta(v)\chi(I)h(t)G(W)\,dt ,
\]
using ambient physical coordinates and a radial cutoff \(\chi=1\) near \(I_0\). The product support is chosen strictly inside the allowed inlet and a small enough band, and is disjoint from the held sets. In the modification the half-square coefficient relative to \(dI\wedge dt\wedge\omega\) is \(1+\beta\chi' hG>0\) for a sufficiently small pulse. All cut fields are \(\partial_t+\beta h X_G\) on the support and traverse the inlet, and \(G\) is constant along each such disk flight. Hence \(J_v(w)=\dot\beta(v)G(w)\) is nonzero for some \(v,w\). The graph flux is unchanged for all parameters by the zero disk mean, either from its variation or by direct integration on the cut. The entire native exterior off the inlet, including its original characteristic dynamics, is literal. This is a based loop of genuine positive germs on the actual native band, illustrating the obstruction for an arbitrarily chosen isoflux path. It does not evaluate the chosen E64 path or choose an E57 filling.

## Backward reconstruction and the full seam

If a smooth relative solution of (1) is verified, the compact graph track lies in the open band. Solve the ambient Moser equation with its extended gauge and multiply the velocity by a cutoff equal to one on a neighborhood of the track, supported in a slightly larger compact portion of the band. Off the inlet the uncut field is already zero. Equation (1) makes the field tangent to the moving graph in spacetime. Transverse uniqueness and compactness give the ambient flow carrying each graph to the next and a common collar of trajectories on which the cutoff is inactive. Let \(\Psi_{v,1}\) be the flow obtained by starting at the terminal marking at \(v=1\) and evolving back to \(v\). Then
\[
 \Psi_{0,1}^*F_0=F_1,\qquad
 A'-\Psi_{0,1}^*B_U
    =d_x\int_0^1\Psi_{v,1}^*(f_v+A_v(V_v))\,dv
\]
on a terminal open collar. The sign follows by integrating
\(\partial_v\Psi_{v,1}^*A_v=d_x\Psi_{v,1}^*(f_v+A_v(V_v))\) from zero to one. This gives curvature and primitive in the **original terminal marking**. The backward diffeomorphism maps the flat terminal ball to the flat initial ball and fixes the center, all held data outside the support, and a neighborhood of them. Its pullback of the filled comparator is positive on the whole ball. The endpoint gauge potential is zero off the buffered angular support. After radial cutoff its exact differential yields literal agreement of the full primitives on a smaller two-sided collar, including their normal components. Joining to the original exterior preserves the end, both cap germs, and the native carrier. The resulting flux on the marked cut is the original \(\pi^2s^4\) by literal agreement, and Stokes gives the same integral of the positive square over the comparison filling. [E67 backward pullback and exact gauge](RETURN_E67_MOVING_CUT_20261201.md#inverse-pullback-and-the-literal-seam)

**Disposition.** The fixed-support cohomological criterion, its local chord test, and the action formula pass. The localized calibrated graph, its actual physical inlet flights and a vanishing chord test on the selected path remain unverified. If the initial comparator has a nonidentity inlet exit, the endpoint obstruction already rules out this exact relative route on that comparator. E40 and E41 retain their full comparison and independent native-reconstruction prerequisites.
