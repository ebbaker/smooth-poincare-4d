# NSV-E24 · Independent reconstruction of the low-mode bound

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Exact serving variant and effort are unavailable. This fixed E review uses base `7d7a0b949290e23d1aeedcaeab9d703f263d0bf8` and the E24 part of the [R13 request](../research-progress/handoffs/REQUEST_R13_ANALYTIC_REPLAY_20261129.md), SHA-256 prefix `f9e0405c38d3ca7` before the separate E27 append. The shared inputs are the [restored solve](../notes/E11_RESTORED_CRADLE.md) (`76ca9452e6342b52`), the [nested-mark replay](E18_NESTED_MARKS_REPLAY.md) (`f1dfb67babf48a57`), the [common collar](../notes/E15B_COMMON_COLLAR.md) (`55b147e17abaa1db`) and the [marked atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) (`ea60a02278bd296a`).

**Verdict.** The R13 implication holds for the original restored field with residue \(u_1\). Failure of the strict preliminary filling-energy ratio forces \(I_{\rm low}/F\) above the exact threshold in (6), approximately \(4.44876\times10^{-10}\). An upper enclosure at or below that threshold would prove a strict preliminary pass. The spectral ratio of this field and the signed-shell bracket remain unevaluated.

## The physical collar and its normal

Use the smooth oriented Riemannian native cap \(U_o\) and restored cradle \(W_o\) at \(o=3/16\). The common annulus \(W_o\setminus\operatorname{int}W_i\), with \(i=1/8\), has width \(\ell=o-i=1/16\) and slices \(T_s=(\mathbb R/\mathbb Z)_t\times S^2\). On the one restored background take the E11 primitive \(A=A_Y\), smooth on the annulus, and its positively chiral curvature \(\Omega=dA=*\Omega\). The pole, its corrected primitive and the original residue \(u_1\) are those of E11. Let \(F_s=\int_{W_s}|\Omega|^2\,dV\), and write \(F=F_o\). The reviewed positive-flux input gives \(F_i>0\). The companion energy \(D_{\min}\) is the native infimum of \(\|dB\|_{L^2(U_o)}^2\) over the restored outer trace up to exact gauge and a free real multiple of \(dt\). [Restored primitive, flux and period](E12_CRADLE_RECONSTRUCTION.md) · [Common restriction of the field](E18_NESTED_MARKS_REPLAY.md)

In the physical tube write \(w=(1+s)n\), \(\epsilon=1/16\), \(V(t)=(c'_2(t),0)\) and \(b_0=2\pi\sin(2\pi/3+\epsilon w_3)\). The atlas and the flat-ended metric blend give
\[
g=|\epsilon\,dw+V\,dt|^2+b_0^2dt^2.
\]
This follows by substituting the tube map into \(dX^2+dY^2+d\phi^2+\sin^2\!\phi\,d\vartheta^2\). The annulus lies outside the conformal blow-up region. Each letter circle has speed \(2\pi\) in its own parameter and each slot has length \(1/7\) in \(t\). For the source step \(H(u)=j(u)/(j(u)+j(1-u))\), \(j(u)=e^{-1/u}\) on \(u>0\), put \(z=2u-1\). On its interior,
\[
H'(u)=\frac{2(1+z^2)}{(1-z^2)^2}\operatorname{sech}^2\!\left(\frac{2z}{1-z^2}\right)
\le\frac{2}{1+z^2}\le2.
\]
Here \(\cosh^2 x\ge 1+x^2\) and \((1-z^2)^2+4z^2=(1+z^2)^2\). Thus \(|V|\le28\pi\), with zero speed at the joins. Since \(|\epsilon w_3|\le19/256<1/12\) and \(\sin(2\pi/3)=\sqrt{3}/2>5/6\), the sine in \(b_0\) is greater than \(3/4\) by the Lipschitz bound for sine. Inverting the displayed coframe for \(ds=n\cdot dw\) gives the exact physical conormal norm
\[
\rho=|ds|_g=16\sqrt{1+(n\cdot V/b_0)^2}
 <16\sqrt{1+(56/3)^2}<300.
\tag{1}
\]
This retains the full longitudinal shear of the moving path. The chart orientation is \(+ds\wedge dt\wedge dA_n\), so the increasing unit normal \(\nu=\nabla s/\rho\) gives the common outward orientation on \(T_s\). [Framed tube and seven slots](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Metric transition and normalizations](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) · [Outward boundary replay](E18_NESTED_MARKS_REPLAY.md)

Let \(\beta_s=j_s^*\Omega\), where \(j_s:T_s\hookrightarrow W_o\), and let \(*_s\) be the Hodge star of the physical induced metric. Extending tangential forms to annihilate \(\nu\) gives \(\Omega=\beta_s+\nu^\flat\wedge *_s\beta_s\). Therefore \(|\Omega|^2=2|\beta_s|^2\). For a tangential one-form \(a\), the form \(ds\wedge a\) is orthogonal to its four-dimensional Hodge dual. Thus \(|P^-(ds\wedge a)|^2=\rho^2|a|^2/2\). The coarea density is \(dV=\rho^{-1}dS_s\,ds\), with \(dS_s\) the physical slice measure. In particular,
\[
\int_i^o\|\beta_s\|_{L^2(T_s)}^2,ds
 =\tfrac12\int_{W_o\setminus W_i}\rho\,|\Omega|^2\,dV
 \le\tfrac{300}{2}(F-F_i).
\tag{2}
\]

## The cutoff energy and the free longitude

Write \(A_T=j_s^*A\) and \(\theta=dt\). Define
\[
J(s)=\min_{f,m}\int_{T_s}\rho\,|A_T-d_{T_s}f-m\theta|^2\,dS_s,
\]
where \(f\) is a smooth single-valued scalar and \(m\in\mathbb R\). The minimizers can be chosen smoothly in \(s\). For each \(m\), the weighted scalar Euler equation is \(d_s^*(\rho d_{T_s}f)=d_s^*(\rho(A_T-m\theta))\). Constants are its kernel. The equation has a unique solution after fixing mean zero against a fixed smooth slice volume, by ellipticity, the zero integral of the right hand side against \(dS_s\), and the compact slice. The solution depends smoothly on \(s,m\) by the inverse of the weighted elliptic operator on functions modulo constants. The remaining quadratic in \(m\) has strictly positive coefficient, since \(\theta\) of period one has nonzero class modulo exact forms. Its minimizer is smooth in \(s\) as well.

Choose a smooth scalar ramp \(\chi\) equal to zero near \(i\) and one near \(o\). Set \(b(i)=0\), \(b'=-\chi'm\) and take \(B=\chi(A-df)+b\theta\) on the annulus, with \(df\) the full derivative of the smooth family of slice potentials. It extends by zero on the inner part of \(U_o\). Its curvature is
\[
dB=\chi\Omega+\chi' ds\wedge(A_T-d_{T_s}f-m\theta).
\]
At the outer cut the trace is \(A_T-d_{T_o}f+b(o)\theta\), an admissible gauge and longitude of the E11 primitive. The field agrees with \(\Omega\) near \(o\). The exact gauge extends into the exterior with support away from the pole. The closed longitudinal representative of E11 can be chosen equal to \(\theta\) on an outer collar by subtracting an exact correction there, since the restriction classes agree. It still vanishes near the pole. Consequently these primitive adjustments preserve the exterior field and the corrected end and use one allowed final longitude. The scalar \(m(s)\) entered only through \(b'\).

The trace flux is \(F\) by the common outward orientation, Stokes on \(W_o\), and self-duality. A closed or exact change to the trace pairs to zero with its exact boundary curvature. Stokes on \(U_o\) gives \(\|dB\|^2=F+2\|P^-dB\|^2\). Combining the conormal factors with coarea shows
\[
0\le D_{\min}-F\le 2\|P^-dB\|^2=\int_i^o J(s)|\chi'(s)|^2\,ds.
\tag{3}
\]
This is the weighted cutoff energy. The single power of \(\rho\) in \(J\) arises from \(\rho^2\) in the curvature norm and \(\rho^{-1}\) in the volume. [Smooth native infimum and closed exterior longitude](../notes/E11_RESTORED_CRADLE.md)

The infimum of the last integral in (3) is \((\int_i^o ds/J)^{-1}\), using \(1/0=+\infty\) in the integrand and reciprocal of \(+\infty\) equal to zero. If the integral is finite, weighted Cauchy–Schwarz and \(\int\chi'\,ds=1\) give the lower bound. For the upper bound take the positive profile \((J+\varepsilon)^{-1}\), flatten it near the endpoints by multiplying by smooth factors in \([0,1]\) converging pointwise to one on \((i,o)\), and normalize its integral to one. The ramps obtained by integration are smooth and constant on endpoint neighborhoods. At fixed \(\varepsilon>0\) their energies converge to at most \((\int ds/(J+\varepsilon))^{-1}\). Monotone convergence as \(\varepsilon\downarrow0\) includes the infinite-integral case. For this scalar cutoff family the value is exact because the smooth \(f,m\) chosen above minimize each slice cost. A further Cauchy–Schwarz bound, or the limiting linear ramp, gives
\[
D_{\min}-F\le\left(\int_i^o\frac{ds}{J(s)}\right)^{-1}
\le \ell^{-2}\int_i^o J(s)\,ds.
\tag{4}
\]

## The physical slice spectrum

Exactness gives \(\beta_s=d_{T_s}A_T\). Each closed compact slice has the nonnegative Hodge Laplacian \(\Delta_s=d_{T_s}d_s^*+d_s^*d_{T_s}\) on two-forms. Hodge decomposition makes the exact subspace reducing for \(\Delta_s\) because \(d_{T_s}\) and \(d_s^*\) commute with the Laplacian in the respective degrees. Compact resolvent gives an orthonormal eigenbasis of that exact subspace, with positive eigenvalues \(\mu\) of finite multiplicity. If \(G_s\) is the inverse off the harmonic forms and zero on them, \(p_s=d_s^*G_s\beta_s\) is the coclosed harmonic-orthogonal primitive. Indeed \(d_{T_s}G_s\beta_s=0\) and \(\Delta_s G_s\beta_s=\beta_s\) give \(d_{T_s}p_s=\beta_s\). Integration by parts gives
\[
\|p_s\|^2=\langle\beta_s,G_s\beta_s\rangle
 =\sum_{\mu>0}\frac{\|P_{s,\mu}\beta_s\|^2}{\mu},
\]
where \(P_{s,\mu}\) projects orthogonally onto the entire exact eigenspace. Since \(A_T-p_s\) is closed and \(H^1(T_s;\mathbb R)=\mathbb R[\theta]\), this primitive is an admissible residual one-form in \(J\). Hence \(J(s)\le300\|p_s\|^2\). The weighted minimizer used in (3) and the unweighted Hodge primitive used in this comparison can differ.

The whole inverse is smooth across eigenvalue crossings. To see this, identify the slices by the product coordinates and use a smooth positive fibrewise change of variables to put all \(L^2\) inner products in a single fixed Hilbert space. About each \(s\) a small contour around zero in the resolvent defines a smooth spectral projection by the elliptic estimate and the local inverse perturbation formula. Its rank is constant locally and equals the dimension of the harmonic forms, which is fixed by the topology. Thus the harmonic projection \(\Pi_s\) is smooth, and \(G_s=(\Delta_s+\Pi_s)^{-1}(1-\Pi_s)\) depends smoothly as an inverse on Sobolev spaces. The smooth \(p_s\) follows by regularity in all orders. Compactness of the parameter interval also gives a uniform gap above zero. For the low-frequency integral, use the spectral multiplier \(\mu^{-1}\mathbf 1_{(0,2^{40})}(\mu)\) with value zero at zero. It can be obtained on the spectra by bounded continuous multipliers vanishing near zero and tapering to zero immediately below \(2^{40}\), with taper width tending to zero. Continuous multipliers of compact support give continuous pairings by norm resolvent continuity. Their pointwise limit gives measurability of the low-frequency pairing. Thus no eigenvector needs to be followed in \(s\), and an eigenvalue equal to \(2^{40}\) belongs to the high part.

Put \(\Lambda=2^{40}\) and define \(I_{\rm low}\) and \(I_{\rm high}\) by integrating the displayed sum over \(s\), with \(0<\mu<\Lambda\) and \(\mu\ge\Lambda\), respectively. By (2) and (4),
\[
 I_{\rm high}\le\frac{300}{2\Lambda}(F-F_i)<\frac{300}{2\Lambda}F,
 \qquad D_{\min}-F\le \frac{300}{\ell^2}(I_{\rm low}+I_{\rm high}).
\tag{5}
\]

## Threshold and scope

Failure of the preliminary strict test means \(D_{\min}/F\ge1+2/44799\), including equality. Substitution in (5) yields
\[
\frac{I_{\rm low}}{F}
\ge \frac{2\ell^2}{300\cdot44799}-\frac{300}{2\cdot2^{40}}\left(1-\frac{F_i}{F}\right)
> \frac{2(1/16)^2}{300\cdot44799}-\frac{300}{2\cdot2^{40}}
= \frac{821747449}{1847138302977638400}
> \frac1{2500000000}.
\tag{6}
\]
The last comparison follows by integer cross-multiplication. The strictness of the middle comparison uses the positive inner restored flux. In particular, an enclosure of \(I_{\rm low}/F\) at or below the exact fraction in (6) proves a strict pass for the preliminary inequality \(F>44799E^2\) for some matched smooth trial, by the independently reviewed native infimum. The argument includes arbitrary high-mode tangential energy and accounts for all exact gauge and longitude changes. [Strict feasibility and equality case](E18_NESTED_MARKS_REPLAY.md#thresholds-on-the-whole-interval)

The cutoff infimum is exact within the stated scalar trial class. The spectral comparison uses upper bounds for the conormal, the spectral tail, and the optimized cutoff cost, so the numerical threshold is a conservative sufficient bound. Low-mode energy above it leaves the preliminary outcome open. Equations (3)–(5) apply to smooth exact self-dual fields with the same common collar and admissible gauge and longitude data. The numerical constants in (6) use this marked collar, positive flux on both restored solids, and the packing threshold on the original native shell. For the actual \(u_1\) the argument contains no evaluated low-frequency upper enclosure. Positive signed moments on the native shell, the compact and tail residual of an actual trial, and the charged finite-net allowance are separate inputs to the signed bracket. [Packing and signed-shell prerequisites](../../../../master-2/reviews/E27_ALL_RADII_REPLAY_20261129.md)
