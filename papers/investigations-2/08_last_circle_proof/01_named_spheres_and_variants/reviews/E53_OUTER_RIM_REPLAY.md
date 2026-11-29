# NSV-E53 · Independent replay of the physical outer-rim correction

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed non-author E review on checkout 7d7a0b949290. Actual serving model and effort are unavailable. Both coordinate framings, the original outward-oriented smooth Riemannian metric, the reflected pole, \(u_1\) and period-one longitude are fixed. The source is the B11 primitive \(A^0\). The interface and residual estimates are on the singly restored \(Y\) at \(3/16\), and the same rim primitive is defined on the native \(M\). Inputs are the [R17/R18 freeze](../research-progress/handoffs/REQUEST_R17_R18_20261129.md), the [E52 producer return](../notes/E52_OUTER_RIM_MODE.md) (SHA-256 prefix c67be943eb74), the [E33 masks](../notes/E33_CONNECTED_GRAM.md) (69e6d2feaf6d), and the evaluated [E41 scalar Gram intervals](../notes/E41_SHIFTED_BRIDGE.md) (ff6c3426478a). The rim, its cross entries and the optimization were reconstructed separately. The scalar Gram itself is an input to this review.

## Smooth extension and signed period

Write \(r=|q|\) and \(d\arg q=(-Y\,dX+X\,dY)/r^2\). Take \(\eta=\chi(r)d\arg q\), where \(\chi\) is a flat smooth radial step from zero on \(r\le 209/100\) to one from some transition endpoint strictly below \(255/64\). Its nonzero set clears both attaching charts, since their planar radial bound is \(133/64<209/100\). The two hole rims, the tube cut and the entire pole neighborhood have zero trace. The ambient planar projection \(q\) is defined on the exterior of both specimens. Since \(r\) is positive near the outer rounded and vertical faces, that projection carries the formula \(d\arg q\) smoothly across both faces. It is closed there. All derivatives agree with zero in the neighborhoods of the attaching charts before extension by zero to the caps or cradle. This extension is a one-form on both closed backgrounds, smooth across all joins and the pole, with its curvature supported entirely on the unchanged product. Every transition used below ends before \(255/64\), so in particular before the rounded metric starts. [Physical face and charts](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Signed cuts](E51_INTERFACE_REPLAY.md)

On the outer cut the oriented planar circle is counterclockwise, contributing \(2\pi\) for \(d\arg q\). The test \(\omega_-=(dX\wedge dY-dA_{S^2})/\sqrt2\) restricts there to \(-dA_{S^2}/\sqrt2\), so the four-component total is
\[
 B_{\omega_-}(\eta)=-(2\pi)(4\pi)/\sqrt2=-4\sqrt2\,\pi^2 .
\]
At the B11 seed the total is zero. The scalar modes of E41 also have zero total, so the exact coefficient prescribing the true total \(-\pi^2/2\) is \(\lambda_0=1/(8\sqrt2)\). This coefficient is positive, and a global closed longitude shift cannot implement it.

## Independent energy and coupling calculation

On the transition annulus \(d\eta=(\chi'/r)dX\wedge dY\). Thus \(R_\eta=P^-d\eta=(\chi'/(\sqrt2 r))\omega_-\) and
\[
 G=\|R_\eta\|_Y^2=4\pi^2\int \frac{(\chi')^2}{r}\,dr,\qquad \langle R_\eta,P^-dA^0\rangle_Y=0.
\]
Take \(t=r^2\), \(W=b^2-a^2\), \(v=(t-a^2)/W\), and \(\chi=h_\delta(v)\), where \(h_\delta\) is the E33 smoothed quintic with \(\delta=2^{-90}\). Then \(G=(8\pi^2/W)\int_0^1(h_\delta')^2\,dv\). For \(h(v)=10v^3-15v^4+6v^5\), the integral of the squared derivative is \(10/7\), by integrating \(900v^4(1-v)^4\). The error bound \(\left|\int((h_\delta')^2-(h')^2)\right|\le640\delta\) uses \(|h_\delta'-h'|\le128\delta\), \(|h'|\le2\) and \(|h_\delta'|\le3\).

In the E41 scalar basis write \(N=PQ\alpha\), \(S=P\beta(Q+\log(1+x))\), where \(Q=r^2/4\), \(x=\cos\phi\) and \(\beta\) in this paragraph is the latitude mask. The bridge has planar support in the small E33 window and thus has zero pairing with \(R_\eta\). Define \(K_j=\langle\Delta f_j\,\omega_-,R_\eta\rangle_Y\), with the nonnegative Laplacian. Whole-sphere integration eliminates the spherical Laplacian term. The E33 smoothed step satisfies \(h_\delta(1-v)=1-h_\delta(v)\). Integrating the north cutoff and the two south cutoff edges by this symmetry gives \(\int_{-1}^1\alpha\,dx=13/40\), \(\int_{-1}^1\beta\,dx=7/10\). Write \(L_\beta=\int_{-1}^1\beta\log(1+x)\,dx\), and denote the averages \(\int\chi'\Delta_p(PQ)\,dr\) and \(\int\chi'\Delta_pP\,dr\) by \(M_A,M_P\), respectively. Then
\[
 (K_N,K_B,K_S)=\frac{4\pi^2}{\sqrt2}
       \big((13/40)M_A,\ 0,\ (7/10)M_A+L_\beta M_P\big).
\]
The factor here uses \(2\pi\) for each of the planar angle and spherical longitude.

On the narrow interval \([209/100,53/25]\), \(P=1\) on the full annulus, including all planar angles. Indeed it is below \(17/8\), and \(|q-c_\pm|\ge r-1>19/64\). Hence \(M_A=-1,\ M_P=0\) exactly. On the taper interval \([5/2,11/4]\), all hole masks are also one. Put \(u=(t-(17/8)^2)/(21/2)\), \(m=t/(21/2)\). Using \(\Delta_p=-4\partial_t(t\partial_t)\) for radial functions of \(t\) gives
\[
 \Delta_p(PQ)=-1+h_\delta(u)+3m h_\delta'(u)+m^2h_\delta''(u),
 \qquad
 \Delta_pP=\frac4{21/2}\bigl(h_\delta'(u)+m h_\delta''(u)\bigr).
\]
Here \(4/25<u<3/10\), \(m\ge25/42\). The quintic estimates give \(h_\delta'>3/8\), \(h_\delta''>5/2\), including smoothing errors \(128\delta,1200\delta\). With \(h_\delta\ge0\) this gives \(\Delta_p(PQ)>1/2\) throughout, proving the opposite coupling sign analytically.

For an independent arithmetic check, use the moments of the unsmoothed density \(h'(v)\,dv\), namely \(60/((j+3)(j+4)(j+5))\) in degree \(j\). Expanding the tapered expressions in \(v\) gives
\[
 M_A^{\rm poly}=\frac{2862780719413}{845924007936},\qquad
 M_P^{\rm poly}=\frac{5876755375}{3304390656}.
\]
The errors are at most \(4408\delta\) and \(1402\delta\), respectively. For the first, the unsubscripted expression has absolute bound \(22\) since \(m<1\); the perturbation at fixed \(u\) is at most \(1592\delta\), and the step derivative in the average changes by at most \(128\delta\). For the second, the corresponding bounds are \(6.8\) and \(531.2\delta\), giving \(1402\delta\) after the same density allowance. For the angular log, use the polynomial mask and \(y=1+x\) on the intervals with endpoints \(1/5,2/5,3/5,7/5\). Integrate each \(y^j\log y\) by the antiderivative \(y^{j+1}[\log y/(j+1)-1/(j+1)^2]\). At each endpoint, bound the log by the first 100 terms of \(2\sum_{i\ge0}[(y-1)/(y+1)]^{2i+1}/(2i+1)\) and its geometric remainder. The resulting interval, enlarged by \(20\delta\) for smoothing the mask, gives \(L_\beta\in(-.329670856000,-.329670855998)\). For the numerical solve the unreduced rational intervals were used, enclosing \(\pi\) with the Machin arctangent series and \(\sqrt2\) by squaring rational endpoints.

| Profile | \(G\) | \(K_N\) | \(K_S\) |
| --- | ---: | ---: | ---: |
| Narrow | \((893.0758421978,893.0758421980)\) | \((-9.0725234596,-9.0725234594)\) | \((-19.5408197591,-19.5408197589)\) |
| Taper | \((85.9394124720,85.9394124722)\) | \((30.7032842107,30.7032842109)\) | \((49.7630586516,49.7630586518)\) |

## Free and prescribed amplitudes

The scalar correction is \(-2d^*(f_j\omega_-)\), whose ASD curvature is \(-\Delta f_j\omega_-\). With \(H\) the scalar Gram, \(c=(\pi^2/2,0,0)\) the scalar source before end flattening, and \(z\) the scalar amplitudes, the residual squared minus the B11 squared residual is
\[
 z^\mathsf T H z-2(c+\lambda K)^\mathsf T z+\lambda^2 G .
\]
The north-only case uses the same formula with one scalar entry. Exact end matching changes the north unit curvature in \(L^2\) by at most \(80\cdot2^{-160}\) using E38's cutoff at \(\rho=2^{-80}\). The changes in \(H_{NN}\) and \(c_N\) are below \(10^{-42}\), since the input \(\sqrt{H_{NN}}<881\) and the seed residual norm is less than \(5\). All other entries are unchanged by the disjoint support near \(p\). This gives the same formulas with the exact end source and Gram in those error intervals. [North end flattening](../notes/E38_THREE_MODE_RESPONSE.md) · [Shifted scalar basis](../notes/E41_SHIFTED_BRIDGE.md)

For any fixed \(\lambda\), \(z=H^{-1}(c+\lambda K)\). The signed free coefficient is \(\lambda_{\rm free}=K^\mathsf T H^{-1}c/(G-K^\mathsf T H^{-1}K)\), with positive denominator in both profiles and both optimizations. To replay the shifted basis independently, solve for the bridge entry after eliminating the north and south rows. If the input is \((l,0,m)\), the bridge coefficient is
\[
 \frac{-H_{NB}l/H_{NN}-H_{BS}m/H_{SS}}
 {H_{BB}-H_{NB}^{\,2}/H_{NN}-H_{BS}^{\,2}/H_{SS}} .
\]
The values below are enclosed by substituting the E41 Gram intervals and the independently calculated rim intervals. The relative change at fixed period compares with the same B11 seed squared residual.

| Scalar span and profile | Free \(\lambda\) | Period at the free optimum | Squared-residual gain at the free optimum | Increment at \(\lambda_0\) |
| --- | ---: | ---: | ---: | ---: |
| North, narrow | \(-6.47091817\cdot10^{-8}\) | \(+3.61277273\cdot10^{-6}\) | \(3.1433728620\cdot10^{-5}\) | \(6.97713297\) |
| North, taper | \(+2.27575078\cdot10^{-6}\) | \(-1.27057245\cdot10^{-4}\) | \(3.1434169958\cdot10^{-5}\) | \(0.67132615\) |
| E41, narrow | \(-6.47092023\cdot10^{-8}\) | \(+3.61277388\cdot10^{-6}\) | \(3.1433728621\cdot10^{-5}\) | \(6.97713075\) |
| E41, taper | \(+2.27579958\cdot10^{-6}\) | \(-1.27059970\cdot10^{-4}\) | \(3.1434169969\cdot10^{-5}\) | \(0.67131175\) |

The table displays rounded values. For example, the E41 free \(\lambda\)'s are in \((-6.47092024,-6.47092021)\cdot10^{-8}\) and \((2.27579957,2.27579959)\cdot10^{-6}\), with gains in \((3.14337286211,3.14337286214)\cdot10^{-5}\) and \((3.14341699686,3.14341699689)\cdot10^{-5}\). Before any scalar adjustment the exact-period cost is \(G/128\), between \(6.97715\) and \(6.97716\) for the narrow profile and between \(.67140\) and \(.67141\) for the taper. A coefficient meeting E51's necessary period tolerance has \(3/40<\lambda<1/10\). In that range the E41 Gram has smallest eigenvalue greater than \(12000\), by row diagonal dominance of the stated intervals. Thus even after scalar minimization the increment is bounded below by \(85(3/40)^2-[(5+31/10)^2+5^2]/12000>.46\) for both profiles. This uses \(G>85,\ |K_N|<31,\ |K_S|<50\). The same estimate applies for the north scalar alone.

The rim mode and the north mode vanish on a neighborhood of \(W_o\). In the two-variable fit the center there is zero, and \(F_o\le e^2\) by the restored global error identity. In the shifted three-scalar fit plus rim the center remains \(2z_S\omega_+\), with the coefficient changed through the optimization. The free \(z_S\) is in \((9.41000661,9.41000662)\cdot10^{-13}\) for the narrow profile and \((8.42755647,8.42755648)\cdot10^{-11}\) for the taper. Its flux \(F_c=4z_S^2\operatorname{Vol}(W_o)\) also equals its outward boundary helicity. With \(4\operatorname{Vol}(W_o)<.037253\) and the squared residual ceiling \(21.886\) minus the evaluated gain, the inequality \(\sqrt{F_o}\le\sqrt{F_c}+e\) gives \(F_o<21.885968566274\) and \(F_o<21.885968565983\), respectively. These estimates concern the original restored field and leave the precise native filling ratio and the signed native margins open. [Restored flux transfer](../notes/B10_COLLAR_CURRENT_AND_TRACE_ENCLOSURE.md) · [Center flux evaluation](../notes/E31_SOURCE_AND_RESPONSE.md)

## Broad radial profile and a residual floor

For \([a,b]=[209/100,127/32]\), the E52 broad ramp uses \(\chi'_v=w/(99/100)\) with \(w=h_\delta(100v)h_\delta(100(1-v))\). The two edge intervals are disjoint, and symmetry gives \(\int_0^1 w=99/100\). Cauchy–Schwarz and \(w^2\le w\) give \(1\le\int_0^1(\chi'_v)^2\le100/99\). The exact-period raw cost, \(\pi^2\int_0^1(\chi'_v)^2/[16(b^2-a^2)]\), lies in \((.05419,.05474)\). The cost nearly attains the radial lower bound for this support interval while retaining smooth flat endpoints.

For a curvature bound after scalar fitting, restrict to the sphere region \(x<-4/5\), which accounts for one tenth of the spherical area. Every E41 scalar correction vanishes there and the B11 seed and E47 mixed correction miss the outer annulus. Let \(m(r)d\arg q\) be any combination of the tested radial primitives, or a smooth radial profile with \(m=0\) at \(r=a=209/100\). The interface total sets \(m(255/64)=\lambda_0\) for exact transfer; the necessary period tolerance for high accuracy instead sets \(m(255/64)>3/40\). The squared ASD residual on just that latitude region and \(a\le r\le255/64\) is bounded below by
\[
 \frac{4\pi^2}{10}\int_a^{255/64}\frac{(m')^2}{r}\,dr
 \ \ge\ \frac{8\pi^2\,m(255/64)^2}{10((255/64)^2-a^2)} .
\]
The bound is greater than \(.0053\) at exact transfer, and greater than \(.0038\) anywhere in the necessary period band, using \(255/64<4\) and \(\pi>3.14159\). Both exceed \(22/44799\). This obstruction covers the broad ramp and radial combinations with the stated scalar modes, including the compact mixed trial near the source. It uses neither the optimized coefficients nor monotonicity of the total ramp. Corrections with a more general dependence on latitude, planar angle or the other interfaces require their own tests.

