# B45-E2 · The two exchange lobes and the enlarged annular mean

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed analytic replay, with GPT-6.2 Sol/ultra requested and actual serving variant and effort unavailable. Input `fa997b9bb68c`, B45 request SHA-256 prefix `5bc913f68d61`, clearance decision `662b2adff65d`, B44 derivation `1d19339b7242`, original pulse `45bb2a172600`, and rounded passage `5e9c4a81bfde`. The geometry and marked exclusions are inputs to this area calculation. [Issued request](../research-progress/handoffs/REQUEST_SCALAR_INTERFACE_20261130.md) · [Lead's geometric clearance](../brainstorm/notes/B45_SCALAR_INTERFACE_20261130.md) · [B44 (1)–(7)](../notes/LOWER_ANNULUS_20261130.md)

The full section return exchanges two lobes of area \(2\varepsilon\) across the old lower edge \(u\). On the larger invariant annulus the normalized raw numerator is less than \(-943P/960\). A narrow radial slope at its lower endpoint can make both outer endpoints have positive physical-time mean, with the same negative annular bound.

## The complete two-visit return

Use the fixed oriented smooth Riemannian puncture and marked enclosing ball, with the original exact self-dual \(\Omega=d\alpha\), signed pole coefficient in \(\Lambda^-_p\), cap, line, and attaching collar. In the prepared tube let \(h=z\rho^2\), \(f=\rho^2/2-z^2\), \(a=P/\ell\), \(P=\int_Z\alpha>0\), and use \(\alpha=(a-f)dt-h\,d\phi\). On the positive lift smaller \(f\) is inside, \(b=e-t\) increases in the forward direction, and the deck shift by \(\ell\) reverses \((\phi,h)\). The local equations come from the exact model \(dt\wedge df+d\phi\wedge dh\). [Tube, pulse and outward clock](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md#passage-and-return-in-physical-coordinates) · [Original tube normalization and marks](../notes/SWEPT_TUBE_BALL_20261130.md)

Write \(s<u<v\) for the true lower scalar interface and the old B44 endpoints. Use the geometric clearance on \(\mathcal C=S^1\times[s,v]\), including its limiting circle at \(s>0\). The reference is the pulse-modified physical graph before the first-gap insertions. Its scalar formula on this family is

\[
 W(b,h)=F_R(h)+(\epsilon_B+3\lambda)B(e-b)(1+h/L^3),\qquad
 h=R^3x(1-x^2),\qquad F_R(h)=\tfrac12R^2(1-3x^2).
\]

For \(i\le j\) define \(d_{ij}(h)=\int_i^j W_h(b,h)\,db\), the lifted shear \(D_{ij}(\phi,h)=(\phi+d_{ij}(h),h)\), and \(U_{ij}(h)=\int_i^j(W-a-hW_h)(b,h)\,db\). At each earlier rounded passage a pure retrace, when encountered, restores the actual drift endpoint, angle lift and raw integral. Its Hamiltonian and primitive integrals cancel along the reversed material path. The non-retraced shift and both rounded kicks pull back to radius-\(L\) entrance sets disjoint from this positive lower family. The late B43 graph stays above the family's positive second-gap heights. Each negative-height deck copy misses the positive flights. These exclusions use the material inlets even for a path that moves temporarily in height on a retrace. [Complete material passes and the old scalar action](TWO_GUARD_COMPLEMENT_20261130.md#complete-material-return) · [True rounded hold, ramp and primitive](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#passage-dwell-and-raw-action-on-a-slab)

Let the two positive first-gap slabs begin at \(b_1<b_2<\ell\) and be disjoint. Use \(H^{(1)}\) for the actual B44 generator (7), with its original compact taper and both endpoint slopes. It vanishes near \(s\), since its entire support lies in the old exact germ with a scalar interval below it. It preserves \(s,u,v\) as height circles. Use on the fresh slab

\[
 H^{(2)}(\psi,h)=C\chi_2(h)+\varepsilon p(h)\cos\psi+J_s(h),\qquad
 J_s(h)=\gamma(h-s)\eta_s((h-s)/\delta_s).
\]

Here \(\chi_2=1\) on a neighborhood of \([s,v]\) and tapers smoothly inside the cleared collar. The smooth \(p\) has \(0\le p\le1\), equals one on a band \([u-\sigma,u+\sigma]\) strictly inside \((s,v)\), and vanishes near \(s,v\). The nonnegative smooth even bump \(\eta_s\) is one near zero and compactly supported in \((-1,1)\). Choose its support inside \(\chi_2=1\), away from the band about \(u\) and the endpoint \(v\). Allow \(\gamma=0\), or fix any finite slope first. The choice of \(\delta_s\) after \(\gamma\) gives \(\|J_s\|_\infty\le |\gamma|\delta_s\). Take \(C>0\) sufficiently small and then choose \(\varepsilon,\delta_s\) so that \(\varepsilon+\|J_s\|_\infty<C/2\) and \(2\varepsilon<\sigma\). The change is strictly outward at all heights in \([s,v]\) during the positive time bump of the fresh slab. Its full sup norm can meet any fixed positive amplitude allowance.

For each slab use its own nonnegative smooth time bump \(w_i\) of integral one and its own local round drift \(P_{i,\tau}(\psi,h)=(\psi+\tau F'_R(h),h)\), with \(\tau=b-b_i\). The graph displacement there is \(w_i(\tau)H^{(i)}\circ P_{i,\tau}^{-1}\). The signed collar is fixed first, and \(\|w_2\|_\infty\|H^{(2)}\|_\infty\) can be made smaller than its clearance. The physical path is \(P_{i,\tau}\Phi_i^{\int_0^\tau w_i}\) of the true inlet, where \(\Phi_i\) is the flow of \((H^{(i)}_h,-H^{(i)}_\psi)\) in \((\psi,h)\). Use the ODE lift for each \(\Phi_i\). Let \(x_0=(\phi,h_0)\), \(x_1=D_{0b_1}x_0\), \(y_1=\Phi_1^1x_1\), \(x_2=D_{b_1b_2}y_1\), and \(y_2=\Phi_2^1x_2\). Put \(h_i=\operatorname{pr}_h y_i\). The actual second pulse inlet is \(D_{b_2\ell}y_2\); the full lifted two-visit return is

\[
 \mathcal R=D_{b_2,2\ell}\Phi_2^1D_{b_1b_2}\Phi_1^1D_{0b_1}.
\]

Both corrected flights finish their pulses at their own heights. The return stays on the positive representative and crosses two entrances, since a single-visit deck identification would require negative entrance height. Both Hamiltonians have \(H_\psi=0\) at \(s,v\). Uniqueness preserves both circles and the open annulus throughout the insertions. The shears and Hamiltonian flows preserve the positive area \(d\phi\,dh\), as does their full composition. In particular the incoming factor \(\mathcal P=D_{b_1b_2}\Phi_1^1D_{0b_1}\) maps each side of \(u\) onto itself.

## Exact lobe areas for the complete return

In the material coordinates of the fresh slab, a trajectory moves by at most \(\varepsilon\) in height. Any strict crossing of \(u\) must start within \(\varepsilon\) of \(u\). Such a path stays throughout the band where \(p=1\), \(\chi_2=1\) and \(J_s=0\). There \(\dot\psi=0\) and \(\dot h=\varepsilon\sin\psi\) in unit Hamiltonian time, giving exactly \(h_{\rm out}=h_{\rm in}+\varepsilon\sin\psi\). Thus the strict upward and downward crossing sets in these inlet coordinates are

\[
 \begin{aligned}
 L_{\uparrow}&=\{0<\psi<\pi,\ u-\varepsilon\sin\psi<h<u\},\\
 L_{\downarrow}&=\{\pi<\psi<2\pi,\ u<h<u-\varepsilon\sin\psi\}.
 \end{aligned}
\]

At the original section the corresponding lobes are exactly \(\mathcal P^{-1}L_{\uparrow}\) and \(\mathcal P^{-1}L_{\downarrow}\), since the suffix preserves height. Each has area \(2\varepsilon\) by integration in \(\psi\), and each has normalized area \(\varepsilon/[\pi(v-s)]\) on \(\mathcal C\). The equal fluxes coexist with genuine leakage from the old \([u,v]\) annulus. Its normalized area gives its outgoing lobe positive mass \(\varepsilon/[\pi(v-u)]\) on the next section below \(u\), where it originally gave zero mass. The old annular suspension therefore loses return invariance; the enlarged annulus retains it.

## Raw action, edge terms and physical time

On slab \(i\), pulling the tube primitive back by \(P_{i,\tau}\) gives

\[
 -h\,d\psi+w_iH^{(i)}\,d\tau + d\left[\tau(F_R-a-hF_R')\right].
\]

The last term is evaluated at the actual slab endpoints. If \(I_i(x_i)=\int_0^1(H^{(i)}-hH^{(i)}_h)(\Phi_i^t x_i)\,dt\), the full raw integral is

\[
 A(x_0)= U_{0b_1}(h_0)+I_1(x_1)+U_{b_1b_2}(h_1)+I_2(x_2)+U_{b_2,2\ell}(h_2).
\]

In particular the two slab reference contributions are at \(h_1\) and \(h_2\). Equivalently, in comparison with \(A_0(h_2)=U_{0,2\ell}(h_2)\), add the two insertion integrals and both endpoint corrections \(U_{0b_1}(h_0)-U_{0b_1}(h_1)\) and \(U_{0b_2}(h_1)-U_{0b_2}(h_2)\). On either exchange lobe the second insertion integral is explicitly \(C+\varepsilon\cos\psi\) at the fresh inlet, with the changed height still required in the reference suffix. An exact primitive correction adds the potential at the true terminal point minus its value at the true start. [Underlying one-slab identity](LOWER_ANNULUS_AREA_20261130.md#complete-action-in-the-original-primitive)

Let \(\Delta=v-s\), \(dm=d\phi\,dh/(2\pi\Delta)\), and use \(\bar H\) for angular average. The height marginals of \(h_0,h_1,h_2\) are the same under \(m\). Each Hamiltonian flow preserves \(m\) at all intermediate times. Changing variables in the insertion integrals and integrating \(-h\partial_h\bar H\) by parts gives

\[
 \int_{\mathcal C} A\,dm
 =\frac1\Delta\int_s^v A_0(h)\,dh+\mathcal E(H^{(1)})+\mathcal E(H^{(2)}),\qquad
 \mathcal E(H)=\frac{2\int_s^v\bar H(h)\,dh-v\bar H(v)+s\bar H(s)}{\Delta}.
\]

For the actual B44 generator the edge term here is \(-v d(v-c_0)/\Delta\), because its value at \(s\) vanishes and \(J^{(1)}(v)=0\). If \(J^{(1)}\) has B44's common width \(\delta_1\) and slope \(-2\pi k_*\), its integral over \([s,v]\) is \(2\pi k_*\delta_1^2\int_0^1 t\eta_1(t)\,dt\). The entire \(u\) bump integrates to zero by oddness, and the left half of the \(v\) bump remains. For the fresh generator, both outer edge values equal \(C\) and the cosine has zero angular average. Its exact correction is

\[
 \mathcal E(H^{(2)})=C+\frac{2\gamma\delta_s^2}{\Delta}\int_0^1 t\eta_s(t)\,dt.
\]

For the estimate put \(M_s=2+(s+v)/(v-s)\). The absolute contribution from each physical graph is bounded by \(M_s\int\|w_iH^{(i)}\|_\infty\,db\). Since \(M_s\le 2+(u+v)/(v-u)\), the original duration-width inequality B44 (1) and its displacement bound give \(|\mathcal E(H^{(1)})|<P/4\) on the larger annulus. Make \(M_s\|H^{(2)}\|_\infty<P/8\) after fixing the second collar and time bump. On \([s,v]\), \(0<x\le 7/50\) and the reference calculation gives

\[
 -2P<A_0(h)=-2P+\ell R^2\frac{1+3x^4}{1-3x^2}+\epsilon_B I_B+3\lambda I_B<-1303P/960,
 \qquad I_B=\int_0^{2\ell}B(e-b)\,db .
\]

Indeed the rational function increases with \(x\) and at \(7/50\) is less than \(16/15\). Use \(\ell R^2\le P/2\), \(\epsilon_BI_B\le P/16\), \(4\lambda I_B\le P/16\). The resulting numerator satisfies

\[
 \int_{\mathcal C}A\,dm < -1303P/960+P/4+P/8=-943P/960 .
\]

On the actual graph \(f=F(t,\phi,h)\) the outward characteristic is \(K=J_F^{-1}(\partial_b+F_h\partial_\phi-F_\phi\partial_h)\) with

\[
 J_F=\frac{\sqrt{D_N+F_t^2+F_\phi^2/\rho^2+\rho^2D_NF_h^2}}{D_N},\qquad D_N=\rho^2+4z^2.
\]

The graph formula follows by taking the outward conormal \(df-dF\) in the prepared flat metric. The actual flight time \(T(x_0)=\int_0^{2\ell}J_F\,db\) uses every encountered rounded passage with its own inlet, the ramps and holds, both edits, and the scalar visits at their actual heights. Compactness of the cleared smooth regular paths gives \(0<T<\infty\). Area preservation of the section return makes normalized integration along those flights in physical time an invariant probability. Integration of a flow derivative along a flight is its endpoint difference, which averages to zero by return invariance. Its mean is \(\int A\,dm/\int T\,dm<0\), so the least invariant mean on the actual boundary is strictly negative. The bound is on the numerator, with the clock belonging to each graph. The suspended outer circles have zero mass, and exact primitive changes average to zero. [Outward time and mean in the marked ball](../notes/LOWER_ANNULUS_20261130.md#a-negative-annular-mean-even-with-positive-endpoint-circles)

## Both outer endpoints in the real lift

Let \(2\pi r(h)=d_{0,2\ell}(h)\). At \(s\) the old insertion vanishes; the fresh one has value \(C\) and slope \(\gamma\). Its two-visit angle and action are \(2\pi r(s)+\gamma\) and \(A_0(s)+C-s\gamma\). Taking \(\gamma=-2\pi N\) for an integer \(N>0\) with \(2\pi Ns>2P\) makes this action positive while preserving the projected old rotation. A small bounded offset in \(\gamma=d_s-2\pi N\) can set any sufficiently nearby projected rotation, including a rational one. Positivity then holds for \(2\pi Ns>2P+s|d_s|\). Without the integer slope, sufficiently small \(C,|d_s|\) keep the endpoint action negative by the reference estimate. The narrow support makes either finite slope compatible with the same amplitude bound.

At \(v\) the fresh insertion has value \(C\) and zero slope. The two-visit angle stays \(2\pi r(v)+d-2\pi k_*\), the B44 irrational projected rotation, and its B44 positive raw action increases by \(C\). Normalized angular measure on either endpoint suspends with the actual corresponding clock. For a rational projected rotation \(m/q\) in lowest terms at \(s\), each orbit first closes after \(q\) double traversals with lift \((-2q\ell,q[2\pi r(s)+\gamma])\) in \((t,\phi)\). Its period is the sum of those actual roofs, and its closed action is \(q[A_0(s)+C-s\gamma]\). This endpoint calculation and the annular sign apply to the specified B44/B45 ball and stop at the lower invariant circle of this annulus.
