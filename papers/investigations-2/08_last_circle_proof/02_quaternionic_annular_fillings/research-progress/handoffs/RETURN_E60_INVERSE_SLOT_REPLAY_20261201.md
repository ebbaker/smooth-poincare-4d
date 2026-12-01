# QAF-E60 · Independent replay of the inverse inlet slot

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded non-author E60 under B23, checkout **a87852fc3b6c**. The [R22 request](REQUEST_R22_E59_E60_20261201.md), blob **cf1c84963a4b**, designates gpt-6.2-sol/ultra. Exact serving variant and effort are unavailable. Inputs are [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) **472a0bb38806**, [E57](RETURN_E57_ONE_DISK_REPLAY_20261201.md) **12152287c43a**, [E32](RETURN_E32_EXIT_GENERATOR_20261201.md) **9efb743bc7fc**, [E44](RETURN_E44_ACTION_GENERATOR_20261201.md) **59b6760baf80**, [E49](RETURN_E49_ACTION_REPLAY_20261201.md) **b18b0656e30b**, [E51](RETURN_E51_CURVED_HELD_CAP_20261201.md) **1786ad219549**, [E52](RETURN_E52_CURVED_CAP_REPLAY_20261201.md) **e9a4297e098c**, and [E55](RETURN_E55_HELD_BUDGET_20261201.md) **f48a7b03f8af**. I reconstructed the signs and comparison from these inputs and checked the [lead's inlet subsection](../../manuscript/inlet_correction.tex) at blob **fda4fbecd975**.

The local inverse-slot proposition passes. Its one-sided dilation cost is the **maximum** of the forward centered action. The separate mixed path test uses the forward derivative and enjoys a budget of \(2R_\epsilon^2\) independent of the derivatives of the inverse. Both fill the same physical cut if the comparator completely traverses the first box and the respective strict slot test passes. Trapping deeper in the native gate is permitted.

## Physical inlet, signs and support

In the original smooth oriented minus Miller–Schupp marking use \(I=r^2/2,\ I_0=s^2/2,\ s=1/128\) and \(\lambda=I\,dt+\eta\) with \(\eta=(x\,dy-y\,dx)/2\), \(W=x+iy\), \(\omega=dx\wedge dy\) and cut orientation \(dt\wedge\omega\). Choose the first interval \([a,b]\) and a later slot of length \(2T_*\) in the common regular inlet before the lower curved face. Their union and the connector lie in the larger inlet product \(Z=[a,d_{\rm end}]\times\overline B_{R_0}(W_*)\) of the fixed chart. The native primitive there is literally \(\lambda\) through a two-sided band. The residual angular disk \(U_\epsilon\) is compactly inside the first box at the cut. The [one-disk comparison](../../manuscript/fixed_trace_comparison.tex) gives \(B_U=A'\) on the common radial band off \(U_\epsilon\), and in particular a full common neighborhood of the first box boundary and the later slot. All choices of the slot and its radial width may be made independent of sufficiently small \(\epsilon\).

Use a physical enclosing radius \(R_\epsilon<R_0\) of the cut projection of \(U_\epsilon\) about \(W_*\), with a strict side margin. Such radii can be chosen \(O(\epsilon)\) since \(n\mapsto W=s e^{-it}n_2\) is smooth on a fixed radial angular chart about the disk center. The physical lift of the time coordinate is also smooth there. On any first-box vertical line outside this projected disk the comparator field is \(\partial_t\), so its exit \(\gamma\) is the identity there by uniqueness. Complete boundary-relative passage gives its smooth full exit on the transverse disk and \(\gamma^*\omega=\omega\). The side fixes the normalization. The variable terminal-time derivative in the scattering derivative has zero transverse component because the terminal field is \(\partial_t\).

Set \(v=W-W_*,\ \eta_*=(v_1\,dv_2-v_2\,dv_1)/2\) and \(\ell(W)=(W_{*,1}y-W_{*,2}x)/2\), so \(\eta=\eta_*+d\ell\). If \(\gamma_w\) is the first flight from label \(w\), define
\[
 S_1(w)=\int_{\gamma_w}B_U-I_0(b-a),\qquad
 S_*(w)=S_1(w)-\ell(\gamma(w))+\ell(w).
\]
The path variation has only endpoint terms because the tangent of the flight lies in the kernel of the cut trace. On the two flat faces \(I_0dt\) restricts to zero, and the primitive restrictions are \(\eta\). Therefore \(dS_*=\gamma^*\eta_*-\eta_*\). The centered action is zero off the projected support disk, where the straight flight has action \(I_0(b-a)\) and the endpoints have the same \(W\). Pulling the action identity back by \(\gamma^{-1}\) proves that its uniquely side-zero inverse action is
\[
 S_{\rm inv}=-S_*\circ\gamma^{-1}.
\]
Its negative depth is \(\max S_*\) in the original centered marking.

Apply E44/E49 to \(\gamma^{-1}\) using dilations centered at \(W_*\) and the sign \(\iota_{X_H}\omega=d_WH\). The generator of the dilation part per unit scale squared is \(S_{\rm inv}\circ\gamma\circ D_{1/\sqrt u}\) in centered output coordinates. Its negative depth is \(\max S_*\), and its support lies in the disk of radius \(\sqrt u R_\epsilon\). The auxiliary smooth initialization at positive scale can fit any reserved positive time with arbitrarily small negative height and in the same support radius by scaling. Thus \(\max S_*<2T_*d_*\) gives a smoothly stationary Hamiltonian \(H(t,W)\) of the inverse in the later slot with \(-\min H<d_*\). All strict support radii may be slightly enlarged within \(R_0\).

Alternatively assume the forward mixed derivative \(P_y>0\) throughout the centered exit. Let \(F_v\) be E32's forward mixed path with \(F_0=\mathrm{id},F_1=\gamma\), positive-sign Hamiltonian \(K_v\) equal to the side-zero mixed function \(f\) evaluated in mixed coordinates, and \(|K_v|\le2R_\epsilon^2\). Its support stays in the enclosing disk. The reversed path \(G_v=F_{1-v}\circ F_1^{-1}\) has \(G_0=\mathrm{id},G_1=\gamma^{-1}\). Differentiating in Eulerian variables gives
\[
 \dot G_v\circ G_v^{-1}=-\dot F_{1-v}\circ F_{1-v}^{-1},
\]
so its normalized generator is \(-K_{1-v}\). This uses the forward projection only. The sufficient input is \(\max f<2T_*d_*\), and \(2R_\epsilon^2<2T_*d_*\) is a simple sufficient bound. The latter holds for sufficiently small \(\epsilon\) at the fixed slot. Choose the increasing time ramp with stationary endpoints and maximal slope arbitrarily close to \(1/(2T_*)\) from above.

## Strict width and the relative comparison

The support of the additive modification stays at fixed physical \((t,W)\) as \(I\) varies. For an explicit sufficient width, enclose the closed slot transversely by \(|W-W_*|\le R_0\), with \(M_W=|W_*|+R_0\), and put \(T_{\rm abs}=\max_{\rm slot}|t|\). By shrinking this fixed inlet product at setup its corner bound can be placed in one \(D_\beta\) with \(\beta<\theta_C\). Put \(q_\beta=1-(\cos\beta/\cos T_{\rm abs})^2>0\). Let \(e_0>0\) be smaller than the common E57 radial band and the native literal width over the slot. A usable choice is
\[
 0<d_*<\min\!\left(\Delta,\ I_0-\frac{(s-e_0)^2}{2},\
                     I_0-\frac{M_W^2}{2q_\beta}\right).
\]
Each term is positive by the strict cut margins. The last term is the E55 physical cone test \(\sqrt{1-|W|^2/(2I)}\cos t>\cos\beta\). The angular \(t\) is unchanged on physical radial rays, so the disjoint time intervals keep the entire radial slot away from the lifted \(U_\epsilon\). The earlier tail and literal germ persist by compactness in the uniform band. A small outward extension also fits. These strict choices keep the modification away from the entire \(C\) and the radial center \(J\).

Choose \(\chi(I)\) rising from zero to one inside that inward width, stationary near both ends, with \(\chi'\ge0,\ \int\chi'=1,\ (-\min H)\|\chi'\|_\infty<1\). On the support \(B_U=\lambda\), so the additive cap \(B^+=B_U+\chi H\,dt\) has
\[
 (dB^+)^2=2(1+\chi'H)\,dI\wedge dt\wedge\omega .
\]
The cutoff remains one on the needed outward strip. The cut characteristic on the slot is \(\partial_t+X_H\); the normalization is the contraction with \(dt\wedge\omega\). The purely additive change does not require translating any point by \(H\) in the radial coordinate.

On \(Z\), a forward flight crosses the first box smoothly, continues straight at the resulting label, crosses the later slot, and exits on its original label because the two maps compose to \(\gamma^{-1}\circ\gamma=\mathrm{id}\). The first box reverse traversal and the slot's reverse flow also give every point the unique incoming label. Both boxes have full standard side and face germs. A forward or backward exit through a transverse wall is excluded by wall invariance, and the common standard field at each adjoining slab face prevents recrossing there. The physical time in the first box can vary or have a nonmonotone physical \(t\) in the interior. The combined flight time is smooth and finite, and is \(d_{\rm end}-a\) near the side. The original native inlet has straight backwards paths from the lower face of \(Z\) to the original entry for these labels. After a flight exits \(Z\), a putative return before the original first boundary exit would contradict this backward uniqueness. An incoming ray can later be trapped deeper in the native gate. An orbit entirely confined to the original box in both time directions has no inlet passage. No claim is made about return from outside the original box after its first exit.

The combined centered action is \(S_*+S_{\rm inv}\circ\gamma=0\); upon undoing the centering the two endpoint terms telescope. This can also be read from its differential and identity exit with the standard side normalization. Independently, the first-box analytic identity \(\int S_1\omega=0\) follows by subtracting the common cut complement from the two equal signed E38/E57 fluxes and using full first-box flight coordinates. Centering leaves the integral unchanged since \(\gamma\) preserves area. The slot change of the cut primitive–curvature integral is \(2\int H\,dt\wedge\omega=\int S_{\rm inv}\omega=-\int S_*\omega\). The exact canonical sign of this equality follows from \(\eta_*(X_H)\omega=H\omega-d_W(H\eta_*)\). Thus the slot restores the local standard signed integral, and in the setting at hand leaves the total Hopf value unchanged.

For the full local trace comparison use the positive standard and corrected characteristic flows with entry \((a,w)\) and physical durations \(\tau_i(w)\). Pick \(c>0\) below the minima of both durations and a nondecreasing smooth \(G\) on \([0,1]\) equal to zero and one near the ends. In the relative flow charts \(\Xi_i(v,w)=\varphi^i_{cv+(\tau_i(w)-c)G(v)}(a,w)\), the \(\partial_v\) direction is positive, the map is bijective by traversal and its full derivative is invertible by transversality. Both pull the trace back to \(\omega\). Near entry the elapsed times are the same, near exit the backward times from the same label are the same, and near the side the full flight times agree. The relative map \(\Psi=\Xi_{\rm corrected}\Xi_{\rm standard}^{-1}\) therefore pulls the corrected trace back to the native one and is the identity on a full relative boundary collar, including corners. Its extension by identity on the cut is supported in a rounded three-ball compactly inside \(Z\). The boundary-relative smooth three-ball isotopy with one fixed collar from E32 and E52 applies. [Hatcher, Appendix (1), p. 604](https://pi.math.cornell.edu/~hatcher/Papers/SmaleConjecture.pdf#page=52)

Extend to \(\Gamma(r,n)=(r,\Psi_{\sigma(r)}(n))\) for a cutoff equal to one near \(s\) and zero away from a thin two-sided radial band. Its differential is \((\dot r,D_n\Psi_\sigma\dot n+\sigma'\dot r\,\partial_v\Psi_\sigma)\); this full derivative goes into the pullback. On the entire marked cut \(A_c=\Gamma^*B^+\) has tangential curvature equal to \(dA'\). Off the comparison support this follows from the E57 agreement, since both the first mismatch and later change were inside \(Z\). In a thin common band, where the two forms also agree literally outside a buffered angular three-ball, write \(F_i=du\wedge p_i+b_i\) with \(u=r-s\). The convex curvature path is positive at the cut because the common \(b_i\) there pairs positively with both \(p_i\), and compactness gives positivity on a thinner band. The radial integral \(\Theta(u)=\int_0^u(p_{A'}-p_{A_c})\,du\) has \(d\Theta=dA'-dA_c\). The cutoff Moser flow with contraction \(-\Theta\) vanishes at the cut and off the buffer. Its inverse endpoint pullback gives the full curvature of \(A'\) on a smaller band. The remaining primitive difference is exact since \(H^1(S^3)=0\); normalize its potential to zero on the connected matched angular complement and add a radial cutoff of that exact gauge. The entire \(C\), the center \(J\), and the original exterior germs remain literal. The glued positive exact filling is on the same marked ball and the retained original exterior. No traversal of the original curved gate was used.

## Control by the shrinking projection

Set \(K_\epsilon=\sup\|D\gamma\|\) in the physical \(W\)-frame. For \(w=W_*+\rho\widehat v\), \(\widehat v\) a unit vector, integrate \(dS_*\) along the transverse radial segment from \(\rho\) to \(R_\epsilon\), where the normalized action is zero. The input term \(\eta_*(\widehat v)\) vanishes along this segment. The image disk is invariant since \(\gamma\) is a diffeomorphism fixed outside it. Hence
\[
 |S_*(w)|\le\frac{R_\epsilon}{2}(R_\epsilon-\rho)K_\epsilon
              \le \frac{R_\epsilon^2}{2}K_\epsilon .
\]
At the disk center take any radial direction. The needed bound can therefore follow from \(R_\epsilon^2K_\epsilon\to0\) on any shrinking sequence of traversing comparators, regardless of their mixed projection signs.

One sufficient scaled derivative test also supplies local passage. Normalize the first-box field by \(\iota_X(dt\wedge\omega)=b_{B_U}\). Suppose \(X^t=(b_{B_U})_{xy}>0\) there and put \(Y=X^W/X^t\). Each compact first box has a positive minimum of \(X^t\) for its own comparator, so its trajectories are governed by \(dW/dt=Y\) across the entire time interval, with invariant fixed side and finite actual travel times. The variational equation in \(t\) has coefficient \(D_WY\), zero outside the \(t\)-projection of \(U_\epsilon\). This projection has length at most \(C_t\epsilon\) in the fixed chart. Grönwall's inequality gives
\[
 K_\epsilon\le \exp\!\left(C_t\epsilon\sup\|D_WY\|\right).
\]
A common bound on \(\epsilon\sup\|D_WY\|\) yields a uniform exit derivative and hence \(R_\epsilon^2K_\epsilon\to0\). No uniformly positive lower bound on \(X^t\) or uniform physical time is needed for this implication. The derivative bound permits mixed folds.

There is also a coefficient-only action test in the strict \(X^t>0\) case. Let \(\ell_\epsilon\) be the length of the smallest interval containing the \(t\)-projection of \(U_\epsilon\), so \(\ell_\epsilon\le C_t\epsilon\). For a through flight \(W(t)\) with label in \(B_{R_\epsilon}(W_*)\), choose a fixed rim point \(w_r\) at distance \(R_\epsilon\) from \(W_*\). The rim line is standard, and the flight and the straight transverse segments from the rim to \(W(t)\) stay in that disk by the invariant side and convexity. On the parametrized strip
\[
 (\sigma,t)\longmapsto \bigl(t,(1-\sigma)w_r+\sigma W(t)\bigr),
 \quad 0\le\sigma\le1,\quad a\le t\le b,
\]
use orientation \(d\sigma\wedge dt\). Stokes for the centered primitive \(j_s^*B_U-d_W\ell\) expresses \(S_*\) as the integral of the trace \(b_{B_U}\) on this strip minus the entry chord integral plus the exit chord integral. Both chords are oriented rim-to-flight for this formula. On a face the straight chord from \(w_r\) to \(W(t)\) has centered integral \(\tfrac12\omega(w_r-W_*,W(t)-W_*)\), of absolute value at most \(R_\epsilon^2/2\). The integral along the standard rim is \(I_0(b-a)\), the time constant in \(S_*\).

Outside the projected time interval every point on the strip has \(b_{B_U}=\omega\), and \(W'=0\), so the pulled-back trace vanishes there. In the positive coordinate frame its absolute strip coefficient is bounded by
\[
 |W(t)-w_r|\,\bigl(1+\sigma^2|W'(t)|^2\bigr)^{1/2}
                 |b_{B_U}|
 \le 2R_\epsilon(1+\sup|Y|^2)^{1/2}\sup|b_{B_U}|.
\]
Consequently the normalized action obeys
\[
 \|S_*\|_\infty
 \le R_\epsilon^2+2R_\epsilon\ell_\epsilon\,
                   \sup|b_{B_U}|\,\sqrt{1+\sup|Y|^2}.
\]
On shrinking comparison disks a uniform \(X^t\ge c>0\) and uniform cut \(\sup|b_{B_U}|\) therefore suffice for the fixed slot. Indeed \(|X^W|\le|b_{B_U}|\) by contraction in the product frame, so \(\sup|Y|\) stays bounded and the right side is \(O(\epsilon^2)\). This test needs no derivative bound for the exit or curvature. The scaled derivative, coefficient and longitudinal conditions are conditional on the new pocket, whose actual absolute exit action remains unmeasured. The construction preserves the native germ and leaves release status with the [sole register](../REGISTER.md).
