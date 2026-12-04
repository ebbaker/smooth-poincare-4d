# SP4-RTF-E01b · The damped potential wave on the marked control

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Helper configuration `gpt-6.2-sol` / `ultra` (lead dispatch). Input checkout `515d7317ac2f`, [B01 freeze](../brainstorm/notes/01_B01_MARKED_CAUCHY_CONTROL.md) and [E01 issue, revision 1](../research-progress/handoffs/01_ISSUE_E01_20261204.md). Analytic calculation for the prescribed linear Cauchy problem on the standard smooth oriented carrier.

## Cauchy state and energy

Use \(M=S^4\), \(p=\infty\), \(q=0\), \(X=\mathbb H\) and \(V=X\setminus\{0\}\). The fixed positive spatial metric is Euclidean on \(X\), with orientation \((1,\mathbf i,\mathbf j,\mathbf k)\). In that orientation the constant self-dual forms satisfy \(\beta_i(v,w)=\langle L_{e_i}v,w\rangle\) and \(\beta_i\wedge\beta_j=2\delta_{ij}dV_0\). The primitive \(A_i^0=\tfrac12\iota_{x\cdot\partial_x}\beta_i\) has \(dA_i^0=\beta_i\).

Solve with unscaled data \(a_i(0)=a_i^0\) and \(\dot a_i(0)=0\), where \(a_1^0=d_0^*(\chi\beta_1)\) for the frozen bump and \(a_2^0=a_3^0=0\). The equation is
\[
 \ddot a_i+\dot a_i+\Delta_{H,0}a_i=0,\qquad
 \Delta_{H,0}=dd_0^*+d_0^*d=-\sum_{j=1}^4\partial_j^2.
\]
In spatial Fourier variables this is a damped oscillator for each coefficient. Smooth compact Cauchy data give the smooth finite-energy whole-space solution, including at \(q\). The commutator \([d_0^*,\Delta_{H,0}]=0\) on the Euclidean de Rham complex makes \(d_0^*a_i\) solve the scalar damped wave. Its two Cauchy data vanish by \((d_0^*)^2=0\) and the zero initial velocity, so energy uniqueness gives \(d_0^*a_i(t)=0\). The same uniqueness gives \(a_2(t)=a_3(t)=0\). Set \(a=a_1\), \(\eta=da\) and
\[
 A_i^\varepsilon(t)=A_i^0+\varepsilon a_i(t),\qquad
 \omega_i^\varepsilon(t)=dA_i^\varepsilon(t).
\]
This choice of primitives realizes the same initial position parameter \(\varepsilon\) as the freeze. Adding an exact one-form to a primitive leaves its curvature fixed.

For the perturbation, put \(E(t)=\tfrac12(\|\dot a\|_2^2+\|da\|_2^2)\). Pairing the wave with \(\dot a\), with \(d_0^*a=0\), yields
\[
 E(t)+\int_0^t\|\dot a(s)\|_2^2\,ds
 = E(0)=\tfrac12\|da_1^0\|_2^2.
\]
The integration by parts is over \(X\) and involves the perturbation's finite energy. The Fourier multiplier \((1+|\xi|^2)^{s/2}\) commutes with each operator in this calculation. Denote by \(H^s\) the corresponding inhomogeneous Euclidean Sobolev norm, summing over orthonormal form coefficients. The same identity in \(H^s\) gives \(\|\eta(t)\|_{H^s}\le\|da_1^0\|_{H^s}\) for \(t\ge0\).

## Support and the held cuts

Write \(r=|x|\), \(g(r)=\chi'(r)/r\) for \(r>0\), and \(\ell=\iota_x\beta_1\) with \(x\) the radial vector. Then \(a_1^0=-g\ell\) and \(da_1^0=-g'\,dr\wedge\ell-2g\beta_1\). For \(2<r<3\) the frozen \(\chi'\) vanishes only at \(r=5/2\). At any point with \(g\ne0\), take a unit \(v\perp x,L_{e_1}x\) and evaluate \(da_1^0(v,L_{e_1}v)=-2g(r)\). Taking closures gives \(K=\{2\le r\le3\}\) as the support of each of \(a_1^0\) and \(da_1^0\).

For the local domain of dependence use \(e=\tfrac12(|\dot a|^2+|\nabla a|^2)\) and flux components \(f_j=\langle\dot a,\partial_ja\rangle\). The coordinate equation gives \(\partial_t e=\operatorname{div} f-|\dot a|^2\). In a ball shrinking at speed one the boundary contribution to its energy derivative is \(f\cdot n-e\le0\). A backward cone with initial ball disjoint from \(K\) therefore has zero energy, and the zero initial value there gives zero potential in the cone. Differentiation on the open region of vanishing gives
\[
 \operatorname{supp}a(t),\ \operatorname{supp}\eta(t)\subset
 K_t=\{x:\operatorname{dist}(x,K)\le t\}
 =\{\max(0,2-t)\le r\le3+t\}.
\]

| Held cut | Distance from \(K\) | First contact allowed by \(K_t\) |
| --- | --- | --- |
| \(0<r\le1\) at \(q\) | \(2-1\) | \(t_q=1\), at \(r=1\) |
| \(r\ge5\) at \(p\) | \(5-3\) | \(t_p=2\), at \(r=5\) |

At the respective contact times the perturbation and its exterior derivative still vanish on each cut by continuity from the open region of vanishing. The times measure the closed support bound. The smooth perturbation has empty microlocal wavefront set, and the bound leaves the onset of nonzero values past first possible contact undetermined. Throughout \([0,1/2]\) the perturbation is contained in \(3/2\le r\le7/2\), so the actual primitives and curvatures equal the calibrations at both held cuts.

## Positivity and the chart observer

Use the unitary Fourier transform with factor \((2\pi)^{-2}\) in four dimensions and the Euclidean norms of forms. Fourier inversion and Cauchy–Schwarz give
\[
 \|\eta(t)\|_\infty\le C_3\|\eta(t)\|_{H^3}\le C_3\|dd_0^*(\chi\beta_1)\|_{H^3},\qquad
 C_3=(2\pi)^{-2}\left(\int_{\mathbb R^4}(1+|\xi|^2)^{-3}d\xi\right)^{1/2}
 =\frac{1}{4\sqrt2\,\pi}.
\]
Here the radial integral is \(2\pi^2\int_0^\infty r^3(1+r^2)^{-3}dr=\pi^2/2\). An explicit sufficient small-amplitude condition on the comparison interval is \(\delta=|\varepsilon|C_3\|dd_0^*(\chi\beta_1)\|_{H^3}<1\). For unit \(u\in\operatorname{Im}\mathbb H\), write \(\omega_u^\varepsilon=\beta_u+\varepsilon u_1\eta\) and \(\eta=\eta^++\eta^-\) in the Euclidean splitting. With \(b_\pm=|\varepsilon u_1|\,|\eta^\pm|\) one has \(b_++b_-\le\sqrt2\delta\) and \(|\beta_u|=\sqrt2\). Consequently,
\[
 \frac{(\omega_u^\varepsilon)^2}{dV_0}
 =|\beta_u+\varepsilon u_1\eta^+|^2-|\varepsilon u_1\eta^-|^2
 \ge(\sqrt2-b_+)^2-b_-^2\ge 2(1-\delta)^2>0.
\]
Every nonzero combination has positive square by scaling. For unit \(u,v\), the vectors \(v,L_uv\) are orthonormal, so \(\beta_u(v,L_uv)=1\) and \(|\eta(v,L_uv)|\le|\eta|\). The chart test is therefore bounded below by \(1-\delta\) in these affine coordinates. On the held \(q\) chart the support calculation yields the exact value
\[
 m(t,z)=\min_{|u|=|v|=1}\omega_u^\varepsilon(t,z)(v,L_uv)=1,
 \qquad 0<|z|\le1,\quad 0\le t\le\tfrac12.
\]

TAM Theorem 7.6 takes closed forms and simultaneous taming by the constant \(J_u=L_u\) for every unit \(u\) throughout a punctured chart ball. TAM Theorem 7.10(2) adds the native exact positive triple on the twice-punctured homology sphere and its marked end calibration, giving relative filling equal to the original primitives outside the chosen neighborhood of \(q\). The frozen end has \(\kappa=1\) in TAM's convention. For Master-2's hypercomplex recognition theorem (3), use \(A_i^\varepsilon/\sqrt2\) to express the end in a Euclidean unit-norm basis of two-forms. This common positive factor preserves all the strict inequalities and the relative agreement, so recognition applies to the same smooth carrier. The observer above uses the frozen normalization. [TAM simultaneous removal](../../../../investigations-2/10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex#L333) · [TAM triples](../../../../investigations-2/10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex#L379) · [Master-2 recognition (3)](../../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex#L529) · [Parent finite-time criterion](../../research-overview/OVERVIEW.md#two-routes-to-recognition)

All those input conditions hold at \(t=0\) on the known sphere when \(\delta<1\). The displayed primitives already give the smooth positive extension across \(q\), with the fixed \(p\) end, and retain it on the comparison interval. The wave thus tests preservation of a recognizing state that was furnished in the initial data. For transfer, a marked Cauchy realization on the native carrier and control of its \(q\)-end chart data remain inputs to establish.
