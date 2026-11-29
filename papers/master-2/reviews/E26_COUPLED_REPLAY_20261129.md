# M2-E26 · Independent replay of the coupled native-cap test

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance as an E-type non-author replay. Exact serving variant and effort are unavailable. Base 7088ed5 with the working inputs below. The category is smooth, oriented and Riemannian, with the original B04 marking, physical chirality and unit first coefficient \(u_1\). Two-forms have the norm that gives a unit wedge of two orthonormal covectors norm one. [Frozen request](../research-progress/handoffs/REQUEST_M2_COUPLED_JOIN_20261129.md) · [B04 metric and frames](../../investigations-2/01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md)

The frozen trial gives \(t_j=1\) on the entire prescribed grid. Its B08 bracket is strictly negative by the cap flux. The same estimator at \(\ell=1/50\) also fails for every admissible smooth trial retaining the outer tangential trace up to exact gauge and the differential on the exterior patch below, even with unrestricted changes to the signed shell moments. This is a replayed estimate for the specified trial and exterior-data class. The sign of the true A1 scalar and a positive norm margin on the whole marked cover remain open.

## Exact shell and grid

In the second cap the positively oriented coordinates \(Z=(\xi,bn)\) flatten the hyperbolic-disk–sphere product, with \(h=b^{-2}g_{\rm E}\) and the original seam at hyperbolic radius one. The domain \(D_a\) projects to the disk of radius \(\sinh a\) centered at \((0,\cosh a)\) in \((\xi,b)\). On the entire physical shell \(S_0=D_{17/16}\setminus\overline D_{15/16}\), the frozen trial equals \(C=F^*(\iota_Z\gamma/2)\), so \(Q=P_h^+dA=F^*\gamma\). The identity \(d(\iota_Z\gamma)=2\gamma\) follows from the radial dilation. Thus the scalar paired with \(\gamma\) is one everywhere on the shell. [Cayley and shell formulas](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_SIGNED_COLLAR_MOMENTS.md)

Projection to \((\xi,|Y|)\) is 1-Lipschitz. Subtracting the profile center separation from the difference of radii gives the clearance \(d=e^{-1}-e^{-17/16}\) as a lower bound to both shell boundaries. Indeed the inside gap \(e^{-15/16}-e^{-1}\) is greater. Using \(e<11/4\) and \(1-e^{-1/16}\ge31/512\) gives \(d>(4/11)(31/512)>1/50\). Every kernel ball about the seam is therefore contained in the shell.

For \(k_\ell=12(1-|Z|^2/\ell^2)_+^2/(\pi^2\ell^4)\), set \(x=|Z|^2/\ell^2\) in radial integrals. The beta integrals \(\int_0^1x(1-x)^2dx=1/12\), \(\int_0^1x(1-x)^4dx=1/30\) and \(\int_0^1x^2(1-x)^2dx=1/30\) give mass one, \(c_0^2=24/(5\pi^2\ell^4)\), and \(c_1^2=96/(5\pi^2\ell^6)\) for any unit directional derivative. The derivative calculation also uses the angular mean \(1/4\) of a squared coordinate on the unit three-sphere. It follows that every signed moment is exactly \(t_j=1\), with no grid enumeration.

Angular rounding in the profile-circle variable costs at most \(\pi\sinh(1)/N\). Colatitude and longitude at fixed profile radius cost at most \(\pi e/(2N)\) and \(\pi e/N\). At \(N=2\cdot10^{11}\) this gives \(\eta_0=\pi(\sinh(1)+3e/2)/N<10^{-10}\). Integrating \(4\pi b^2\,d\xi\,db\) on the profile disk gives
\[
 V(a)=4\pi^2\sinh^2 a\left(\cosh^2 a+\frac{\sinh^2 a}{4}\right),
 \qquad H^2=V(17/16)-V(15/16).
\]
Here the four-dimensional two-form energy equals its Euclidean counterpart. For example, \(80.56<H^2<80.57\) follows by using \(3.14159<\pi<3.14160\) and bounding \(e^a\) by its degree-14 Taylor sum plus a possible remainder between zero and \(a^{15}/[15!(1-a/16)]\) at the two positive arguments. The bounds give \(H<9\), \(1700<c_0<1750\), \(c_1=100c_0\), and \(\eta_0 c_1 H<0.00016\).

## Compact and tail bounds

The regular compact calculation uses the physical convex tensor on the second strip. I checked the endpoint jets of the normalized step, the disjoint joins in the signed charts, the smooth Cartesian disk center in the Cayley map and the form coefficients at the nonzero overlap \(t=0,\ n=e_3\). On the product part the cutoff-free negative component has magnitude \(\chi(1-\cos\phi)|q|^2/(2D^3)\le1/(16D)\). The differentiated cutoff gives norm at most \(16D^{-3/2}\) on \(1/8\le |q|\le1/4\), using \(|\chi'|<64\). Their squared integral bounds are \((\pi^2/128)\log 96\) and \(6144\pi^2\). Taking the \(L^2\) triangle inequality gives the stated product bound \(<64{,}000\).

In the first transition the exact triangular coordinate density is \(\epsilon^3\sin\phi\,\rho^2 ds\,d\theta\,dA_n\), with \(\epsilon=1/16,\ \rho=1+s\). I obtain the volume bound \(25\pi^2/131072\), and the derivative allowance \(40+128\cdot1211<160{,}000\) from the background inverse metric. The squared integral is \(<5\cdot10^7\). On the original convex strip the completed square gives \(\epsilon^2 I\le M\le I\), \(|R|\le896\) and \(J\ge9/16\). The reference-transverse norm conversion for two-forms is \(<20{,}000\), and the strip volume bound is \(57\cdot25\pi^2/32\). The primitive and differential bounds in the product comparator and the background give \(20{,}000\cdot64+57{,}600+128\cdot20{,}000\cdot22<58\cdot10^6\) for the second-strip derivative. Its squared integral is \(<1.5\cdot10^{18}\). The exact product region through \(s=1/16\) has zero negative component of \(dC\). This verifies the combined regular compact bound \(<2\cdot10^{18}\). [E23](../notes/E23_COUPLED_COMPACT_20261129.md)

For the pole blend I checked the reflected physical coframe, both negative-chiral coefficients and the cancellation of the linear primitives in the differentiated interpolation term. The angular squares have coefficients \(1/480,\ 1/576,\ 31/69120\). A separate rational evaluation of the documented 1,024 cells gave \(I_-=392028877641422\), \(I_+=394030525591656\) and \(\sum u_j^2=297051818230605023030308784\). The scaled upper counts for \(J_0,J_2\) were \(349281569570,2968843551503\). These give leading and error norms \(<0.241\) and \(<0.0074\), hence squared blend integral \(<31/500\). Beyond \(32\), integrating \((7r^{-4}/100)^2\) against \(dV_h\le d^4x\) gives the separate bound \(49\pi^2/(20000\cdot32^4)<2.31\cdot10^{-8}\). The three upper bounds sum in squared norm before taking the square root in the estimator. [E24](../notes/E24_COUPLED_END_20261129.md) · [E22 tail replay](E22_FIRST_COLUMN_REPLAY_20261129.md)

## Flux and exterior residual lower bounds

Let \(U\) be the second cap through \(s=1/8\) and let \(W=\Phi_2(S^1\times\overline B^3_{9/8})\) be the restored solid in the ambient product sphere face. Orient both boundaries by the outward direction \(+\partial_s\). The marked map identifies the orientations \(dt\wedge dA_n\). Indeed the product orientation in the ambient attaching chart pulls back to \(-2\pi\epsilon^3\sin\phi\,dt\wedge dw_1\wedge dw_2\wedge dw_3\). After \(w=(1+s)n\) this has the positive \(ds\wedge dt\wedge dA_n\) sign. For \(A\) with the prescribed outer boundary trace,
\[
 \mathcal F=\int_U dA\wedge dA
     =\int_{\partial U}A\wedge dA=\int_W dB\wedge dB.
\]
The same identity holds when the tangential difference is \(d_\partial f\), since the resulting boundary integrand difference is \(d_\partial(f\,d_\partial B)\). [Original attaching map](../../investigations-2/05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications)

The product volume of \(W\) is at most \((8\pi^2/3)(9/128)^3<1/100\), by the same triangular Jacobian regardless of the planar curve speed. On the support of \(dB\) in \(W\), \(\phi>\pi/2\) gives \(D\ge2\), and \(|q|\le1/4\). With \(\alpha=X\,dY-Y\,dX-\sin^2\phi\,d\theta\), the product-metric bounds \(|\alpha|<5/4,\ |d\alpha|<3,\ |dD|\le5/2,\ |d\chi|<64\) give
\[
 |dB|<\frac{3+64(5/4)}8+\frac{(5/2)(5/4)}8<11.
\]
This proves \(|\mathcal F|<121/100<3\). The independent E25 estimates \(|dB|<4\) and \(|\mathcal F|<9\pi^2/32\) using the ambient latitude band also check out. For the frozen trial the energy of \(Q\) on \(D_{17/16}\) alone is \(V(17/16)>4\pi^2\). Consequently \(E^2\ge V(17/16)-|\mathcal F|>36\). The exact bracket \(1-c_0E-\eta_0 c_1H\) is strictly negative. [E25 flux](E25_CAP_FLUX_20261129.md)

On the retained face set \(\rho=|q|\), \(v=1-\cos\phi\), \(D=\rho^2+2v\), and work where \(\chi=1\). In the positive product coframe \(e=(d\rho,\rho\,d\alpha,d\phi,\sin\phi\,d\theta)\), the diagonal coefficients of \(dB\) are \((1-2\rho^2/D)/(\sqrt2 D^2)\) and \((-\cos\phi+2\sin^2\phi/D)/(\sqrt2 D^2)\). The two mixed coefficients of \(e^{14}\) and \(e^{23}\) coincide, so the negative component is entirely diagonal. Subtracting and dividing by \(\sqrt2\) gives
\[
 \big\langle dB,(e^{12}-e^{34})/\sqrt2\big\rangle
   =-\frac{v\rho^2}{2D^3}.
\]
The frozen patch at \(1/4\le\phi\le1/3\) has \(\rho\in[3/32,1/8]\). There \(D<1/7\), \(v\ge1/48\), the magnitude exceeds \(1/32\), and the volume is \(\ge7\pi^2/49152\). In particular \(c_0E>2\) on this patch alone, as used in E25's amplitude argument.

On the additional patch \(J=\{3/32\le\rho\le1/8,\ 1/12\le\phi\le1/8\}\) with both angles unrestricted, the same product metric applies and the patch misses both cap tubes and the pole blend. The cosine bounds \(x^2/2-x^4/24\le1-\cos x\le x^2/2\) give \(D<1/32\), \(|P^-dB|>49/100\) and \(\cos(1/12)-\cos(1/8)>1/250\). As \(\pi>3\), the product volume exceeds \(36(7/2048)(1/250)\). Retaining \(dA=dB\) on \(J\) implies, by conformal invariance,
\[
 E^2\ >\ (49/100)^2\frac{36\cdot7}{2048\cdot250}\ >\ 1/10000 .
\]

## Arbitrary interior changes at this estimator radius

Every finite vector of signed moments on distinct centers can be varied arbitrarily by smooth one-form changes compactly supported in the open shell. In fact the moments on a variation \(a\) pair \(a\) with \(d_{\rm E}^*(k_\ell(\cdot-z_j)\gamma)\), since \(\gamma\) is self-dual. A vanishing linear combination of these functionals would imply that the corresponding sum of translated kernels has zero gradient. Contraction by \(\gamma\) is injective and all kernels are supported compactly in the shell. The sum would vanish everywhere by its compact support. But each kernel has a nonzero jump in its second normal derivative at its ball boundary, at any point away from the other finitely many ball boundaries. Such points exist for distinct centers of equal-radius balls. This forces each coefficient to vanish, so the finite moment map is onto. Duplicate nodes give the identical functional and can be counted once. These variations preserve the fixed patch and outer trace.

Take seven profile-circle slices \(t=k\pi/12\) for \(3\le k\le9\). Here \(t\) is the flat profile angle, separate from the marked attaching longitude. Their \(b=\cosh 1+\sinh 1\sin t\) exceed two. On each \(S^2(b)\) a maximal chord-distance \(1/20\)-separated set covers by spherical caps of chord radius \(1/20\). Each cap has area \(\pi/400\), from \(2\pi b^2(1-\cos\vartheta)\) with chord length \(2b\sin(\vartheta/2)\). The total sphere area \(4\pi b^2\) forces at least \(6{,}400\) points. The profile chords between different slices are \(\ge2\sinh 1\sin(\pi/24)>1/5\). Move the selected \(44{,}800\) points to nearest distinct net centers. Their mutual distances are still at least \(1/20-2\cdot10^{-10}>2\ell\), so their kernel balls are disjoint within \(S_0\subset U\).

Positivity of (2) requires \(t_j>c_0E\) at every center. On each selected ball Cauchy–Schwarz and the kernel norm \(c_0\) then give \(\int |Q|^2>E^2\). Summing and subtracting the negative-chiral energy on \(U\), which is at most \(E^2\), implies
\[
 \mathcal F=\int_U (|Q|^2-|P_h^-dA|^2)\,dV_h
   >44{,}799E^2>4.4799>3.
\]
This contradicts the fixed-trace flux bound for every smooth trial retaining both exterior inputs, at the prescribed radius and with covering radius at most \(10^{-10}\). The argument uses only that the flat test form has unit norm in the moment estimate. A candidate with different exterior trace, different exterior residual, or another estimator radius requires its own comparison. Even a positive native-shell test would cover only the second cap and would need compatible positive margins for the same pole coefficient throughout the remaining cover. [B08 signed comparison, (1)–(2)](../notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md) · [Coupled trial and scope](../notes/B08_COUPLED_NATIVE_CAP_20261129.md)

## Input fingerprints

| Input | SHA-256 prefix |
| --- | --- |
| Frozen request | `d7d14ec405bcdea34` |
| B08 signed comparison | `79989fb63cebb03f` |
| E08 signed shell | `46e7747882aab77f` |
| E06 attaching map | `0718114604f51a00` |
| E23 regular compact | `3314467d341cf932` |
| E24 pole blend and tail | `2647d9e3928d43c6` |
| E25 flux | `e4ca02254d4f831b` |
