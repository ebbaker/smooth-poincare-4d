# NSV-E27 · Independent replay of the wider product-face cutoff

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The reviewer did not produce the wider-cut trial. Actual serving model and effort are unavailable. Input checkout 7d7a0b949290 with the [frozen E27 request](../research-progress/handoffs/REQUEST_R13_ANALYTIC_REPLAY_20261129.md) and [B11 trial](../notes/B11_WIDER_PHYSICAL_FACE.md). The calculation uses the original outward-oriented smooth Riemannian minus sphere \(M\), the same pole and residue \(u_1\), and the single restored background \(Y\).

The wider seed has squared negative-chiral residual \(<21.886<22\) on both manifolds. The restored energy and the optimized native filling energy obey the claimed enclosures. The signed samples of the true native pole field satisfy the claimed two-sided bounds, with zero trial interpolation allowance. The actual filling ratio and the signs of the native samples remain open.

## Physical support, orientation and arithmetic

Continue the product coordinates \(y=(q,\exp_N^{-1}n)\) from the original pole \(p=(0,N)\), with \(N\) the north pole. For \(|y|\le7/10\) one has \(|q|\le7/10\), so the distance to each hole boundary is at least \(1-1/4-7/10=1/20>1/128\), and the outside planar boundary is even farther. The spherical distance to \(N\) is at most \(7/10<\pi/3-5/64\), outside even the extended attaching charts of radial coordinate \(5/4\). In particular both altered cap bands and the native second-cap shell are disjoint from this ball. The strict distances give an open product neighborhood and the sphere exponential is injective there. The original conformal factor is kept on that neighborhood. The calculation may drop this factor from the two-form star and energy in dimension four. Inversion reverses the orientation and fixes the angular direction shortened by the product sphere metric. The support and metric thus give identical projections and energies on \(Y\) and \(M\). [Marked product face and rounding](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Original pole](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) · [Signed atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

Write \(a=10/7\), \(b=16\), \(\varepsilon=10^{-6}\), \(T=a^{-2}=49/100\) and \(J_*=(1-T/6)^{-1}\). Use the same E24 primitive \(A_*\) on the entire \(r\ge b\) end. For \(a<r<b\) multiply it by the step \(\eta\) with derivative proportional to \(r^{-5}G(r)\), where \(G(r)=H((r-a)/\varepsilon)H((b-r)/\varepsilon)\). The integration constant makes \(\eta(a)=0,\eta(b)=1\). Both jets are flat at the endpoints, allowing extension by zero across the outer support and by \(A_*\) on the end. In the inverted product coframe put \(w=r^{-2}v\), \(v=(x_3^2+x_4^2)/r^2\), \(\sigma=\operatorname{sinc}\sqrt w\), \(J=1/\sigma\). The two residual coordinates from E21a are
\[
 \frac{\sqrt{1-v}}2[1-J(1-w/6)],\qquad
 \frac{\sqrt v}2[1+w/6-J].
\]
The first bracket is \(J(\sigma-1+w/6)\) and the negative of the second is \(J[w^2/36-(1+w/6)(\sigma-1+w/6)]\). The alternating sine bounds on \(0\le w\le T\) give \(0\le\sigma-1+w/6\le w^2/120\). The two bracket magnitudes are at most \(J_*w^2/36\), since \(1+T/6<10/3\). Thus the uncut ASD norm is at most \(J_*r^{-4}/72\). The separate \(r\ge16\) contribution is at most \((22/7)^2/(9800\cdot16^4)<1.54\cdot10^{-8}\) by the tighter \(r^{-4}/70\) bound valid there. [E24 primitive](../../../../master-2/notes/E24_COUPLED_END_20261129.md) · [E21a projection replay](E21_TRACE_RECONSTRUCTION.md#pole-correction-and-squared-residual)

The cutoff derivative contributes with angular coefficient
\[
 \frac{\pi^2}{8}\int_0^1\!\left[
 \sigma(1-v)\big(1+r^{-2}(1+v)/12\big)^2+
 vJ\big(1-r^{-2}v/12\big)^2\right]dv.
\]
Bound the first term using \(\sigma\le1\). For the second use
\(J(1-w/12)^2\le1+w^2/[144(1-w/6)]\).
Integration and \(r^{-2}\le T\) give the bound \(\pi^2K/8\), where
\[
 K=1+T/9+\frac{T^2}{144}\left(\frac{11}{12}+\frac{J_*}{4}\right).
\]
Since \(G^2\le G\) and the omitted endpoint portions of \(\int_a^b r^{-5}dr\) cost at most \(\varepsilon(a^{-5}+(b-\varepsilon)^{-5})\), the radial energy \(\int_a^b r^5\eta'^2dr\) is at most \(1/d_-\), with
\[
 d_-=(a^{-4}-b^{-4})/4-\varepsilon\big(a^{-5}+(b-\varepsilon)^{-5}\big).
\]
Use \(\pi<22/7\) and let \(X=(22/7)^2K/(8d_-)\) bound the derivative contribution. The bulk and tail contribution before adding the derivative is at most \(Z=(22/7)^2J_*^2/(2\cdot 72^2a^4)\). Here \(Z\) integrates \(r^{-8}\) against the upper density \(2\pi^2 r^3\,dr\,dv\) from \(a\) to infinity. With Young parameter \(1/300\) this proves \(E^2\le(301/300)X+301Z\). In particular the separate small tail is part of this bound.

The rational bounds \(J_*<11/10\), \(K<53/50\), \(d_->3/50\) already give \(E^2\le398604540763/18144000000<22\). The inequality for \(d_-\) follows even with \((b-\varepsilon)^{-5}\) replaced by 1. Substituting the exact values gives \(X<21731783/10^6\) and \(Z<271236/10^9\). Their Young combination is \(32828796469/1500000000<21.886\).

## Restored and native trace consequences

On \(Y\), the exact restored field \(\Omega=dA_Y\) and the seed \(A^0\) have primitive difference \(O_\infty(r^{-3/2})\). Stokes at infinity gives equality of the squared positive and negative norms of the curvature difference. The positive part is \(\Omega-P^+dA^0\) and the negative part is \(-P^-dA^0\), so each squared norm is \(E^2\). The cradle and its common collar miss the support. There \(dA^0=0\), hence the energy of \(\Omega\) on the cradle is \(<22\) and the collar energy is at most that. Together with E19, this gives \(2^{-64\cdot5^{200000}}<F<22\) for the actual restored flux. [E11 restored field](../notes/E11_RESTORED_CRADLE.md) · [E19 and E21a propagation](E21_TRACE_RECONSTRUCTION.md#positive-propagation-on-the-untouched-face)

At the actual \(3/16\) trace \(\alpha\), Stokes gives \(F\) for \(\int dP\wedge dP\) for every extension \(P\) of the trace, including all longitudinal shifts. The extra boundary integral from \(dt\) vanishes because \(dt\) is closed and the boundary is closed. This gives \(D_{\min}(\alpha)\ge F\); the restored field is a self-dual competitor, so \(D_W(\alpha)=F\). The verified physical annulus extension gives \(\sqrt{D_{\min}(\alpha)}\le274000\|\Omega\|_{\rm collar}\le274000\sqrt F\). Thus \(F\le D_{\min}(\alpha)\le274000^2F<1651672000000\). The ratio interval \([1,274000^2]\) contains \(1+2/44799\), so it gives no strict ratio verdict. [Filling conventions and threshold](../notes/E11_RESTORED_CRADLE.md#fixed-trace-and-the-smooth-filling-infimum) · [Physical extension replay](E21_TRACE_RECONSTRUCTION.md#both-filling-norms-on-the-physical-annulus)

On \(M\), precisely the same seed extends smoothly by zero, has the same corrected end and the same compact and tail residuals \(E\). The native A1 inverse at weight \(-3/2\) gives a decaying primitive correction \(b\) with \(P^-db=-P^-dA^0\). Its derivative is \(O_\infty(r^{-5/2})\), so the same boundary term vanishes in Stokes. The uniqueness for the native residue \(u_1\) identifies the exact curvature with \(Lu_1\) and yields \(\|Lu_1-Q\|_2=E\), \(Q=P^+dA^0\). This is an identity on \(M\) using the native solution. [Native A1 inverse](../../../01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility) · [Native error and signed estimator](../../../../master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md)

On the literal native radius-one shell, \(Q=0\). For every admissible center and radius and every unit constant flat test two-form of the prescribed self-dual sign, Cauchy–Schwarz in the conformal shell coordinates gives
\[
 |m_j|=\left|\int_S k_\ell(z-z_j)\langle Lu_1-Q,\gamma\rangle_{\rm E}\,d^4z\right|
 \le c_0 E<c_0\sqrt{22}.
\]
The radial kernel has \(c_0^2=24/(5\pi^2\ell^4)\), since
\(\int_0^1 t^3(1-t^2)^4dt=1/60\) and \(|S^3|=2\pi^2\). The shell norm of \(Q\) and the trial sample values vanish identically, so the trial net allowance \(\eta c_1\|Q\|_{L^2(S)}\) is zero. The remaining interval contains zero at every center. A sign for a true sample, a signed minimum on the shell and a positive physical cap margin remain open.
