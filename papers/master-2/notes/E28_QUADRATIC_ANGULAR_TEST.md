# DEC-E28 · One degree-two annihilator on the four physical cuts

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded producer launch requested GPT-6.2 Sol at ultra effort. Exact serving telemetry is unavailable. Checkout 11a908aed71c3. This is fixed E work on the original smooth outward-oriented Riemannian minus specimen with two coordinate framings, reflected pole chart, unit residue \(u_1\), and only the second cradle restored at \(s=3/16\). The compact product metric and four cuts are those of B18–B19. [Frozen calculation](../../investigations-2/08_last_circle_proof/01_named_spheres_and_variants/research-progress/handoffs/REQUEST_E80_E81_QUADRATIC_ANGULAR_20261129.md) · [Routing amendment](../research-progress/handoffs/AMENDMENT_DEC_E28_E29_OWNERSHIP_20261129.md) · [Input hashes](../research-progress/handoffs/INPUTS_DEC_RESTART_20261129.json)

If both inner tangential curvatures have intrinsic Fourier order at most two and the outer and first-tube tangential curvatures vanish, there is an exact obstruction to reproducing the restored response. The fixed annihilator certifies \(e^2>4\cdot10^{-10}\) for every compatible trial in this class. Even its exact norm gives a Cauchy–Schwarz floor less than \(1.7\cdot10^{-8}\), against the frozen comparison threshold \(22/44799\). The quantitative degree-two exclusion at the requested tolerance remains open. [Earlier finite-order exact exclusion](../../investigations-2/08_last_circle_proof/01_named_spheres_and_variants/notes/E78_FINITE_ANGULAR_OBSTRUCTION.md) · [Quantitative first-order exclusion](../../investigations-2/08_last_circle_proof/01_named_spheres_and_variants/reviews/E79_FINITE_ANGULAR_REPLAY.md)

## Kernel and disappearance of the first three modes

Use planar coordinates \(q=(X,V)\), \(a=17/64\), \(c_\pm=(\pm1,0)\), \(r_\pm=|q-c_\pm|\), and the standard polar angles \(\theta_\pm\). Write \(k=\sqrt{2}\), \(B_m(r)=K_m(kr)\), and \(D_m(r)=-B'_m(r)\). The modified Bessel equation and recurrences on the positive real axis yield
\[
 B_{m+1}(r)=B_{m-1}(r)+\frac{2m}{kr}B_m(r),\qquad
 D_m(r)=k B_{m-1}(r)+\frac{m}{r}B_m(r),\qquad
 B_m''(r)+r^{-1}B_m'(r)=(2+m^2/r^2)B_m(r).
\]
In the DLMF recurrence the cylinder function corresponding to \(K_m\) is \((-1)^mK_m\) at integer order. The real integral representation gives \(B_m>0\), \(D_m>0\) and \(B_{m-1}\le B_m\) for \(m\ge1\). The fixed-order large-argument decay and derivative recurrence give decay of \(B_m,B'_m\) sufficient for Green's identity on the exterior. [DLMF 10.25.1 and cylinder-function convention](https://dlmf.nist.gov/10.25) · [DLMF 10.29.1](https://dlmf.nist.gov/10.29.E1) · [DLMF 10.32.9](https://dlmf.nist.gov/10.32.E9) · [DLMF 10.40.2](https://dlmf.nist.gov/10.40.E2)

For \(m=3,4,5,6\), put \(Q_m^\pm=B_m(r_\pm)\cos(m\theta_\pm)\), \(S_m=Q_m^++(-1)^mQ_m^-\), and \(\Phi=\sum_m c_mS_m\). Each \(Q_m^\pm\) solves \((\Delta_{\mathrm{div},\mathbb R^2}-2)Q=0\) off its center. The regular cross part at \(c_+\) is \(\sum_m c_m(-1)^mQ_m^-\). At \(c_+\) the \(X,XX,VV\) derivatives of a single \(Q_m^-\) are \(B'_m(2),B_m''(2), B'_m(2)/2-m^2 B_m(2)/4\), by differentiation of the radial factor and the cosine at angle zero. The matrix \(J\) of the value, \(X\) derivative and \(XX-VV\) derivative thus has columns
\[
 J_m=(-1)^m\begin{pmatrix}
 B_m(2)\\ -D_m(2)\\ (2+m^2/2)B_m(2)+D_m(2)
 \end{pmatrix}.
\]
Let \(d_j=(-1)^j\det J_{\widehat j}\), where \(j=0,1,2,3\) is the zero-based column index and \(J_{\widehat j}\) deletes that column. Expansion of a determinant with a repeated row gives \(Jd=0\). The outward enclosures below give \(0.7515<d_0<0.7516\). Thus \(J\) has rank three and the unique kernel vector with \(c_3=1\) is \(c_{3+j}=d_j/d_0\). At \(q=0\), \(\theta_+=\pi,\theta_-=0\), giving
\[
 \Phi(0)=2\sum_{m=3}^6(-1)^m c_m B_m(1)>1.741,\qquad f=\Phi/\Phi(0).
\]
The kernel and normalization use the exact Bessel values. As floating diagnostics, the last three coefficients are approximately \(1.02623715,\,0.28796269,\,0.02282517\) and \(\Phi(0)\) is approximately \(1.74393017\). [Outward arithmetic checker](../numerics/dec_e28_angular_certificate.py)

The regular cross part is even in \(V\), so its sine coefficients about \(c_+\) vanish. Its cosine coefficients \(v_j(r)\), \(j=0,1,2\), obey \(v_j''+r^{-1}v_j'-(2+j^2/r^2)v_j=0\) for \(0<r<2\). Their leading \(r^j\) Taylor coefficients are respectively the value, the \(X\) derivative and one quarter of the \(XX-VV\) derivative. They vanish by \(Jc=0\). For \(g=r^{-j}v_j\), smoothness and angular projection give \(g(0)=0\) and \(g'(r)=O(r)\). Integrating \((r^{2j+1}g')'=2r^{2j+1}g\) twice gives
\[
 \sup_{[0,r]}|g|\le\frac{r^2}{2(j+1)}\sup_{[0,r]}|g|
\]
near zero. Regular ODE uniqueness continues \(g=0\) through \(0<r<2\). The self part has orders \(3\) through \(6\) on every circle. Reflection \(X\mapsto-X\) exchanges the centers, taking the angular cosine to \((-1)^m\) times the other one and preserving \(S_m\). The same projections vanish at \(c_-\). Both \(f\) and \(\partial_{r_\pm}f\) therefore have zero projections for every \(|j|\le2\) on the circles of radius \(a\).

## Four-cut pairing with the original signed pole

Write \(Z=\cos\phi\) on the unit sphere and take the product orientation \(dX\wedge dV\wedge dA_{S^2}\). The B19 primitive and its exact ASD form are
\[
 \xi_f=\frac{Z*_P df+f *_S dZ}{\sqrt2\,k^2},\qquad
 \beta_f=d\xi_f,\qquad
 \beta_f(p)=\frac{dX\wedge dV-dA_{S^2}}{\sqrt2}\bigg|_p=u_1 .
\]
Here \(f(0)=1\), \(Z(N)=1\) and \(dZ(N)=0\). Both centers lie outside the compact product domain \(D\), so this test is smooth on a neighborhood of \(D\), including the pole. The inner pullbacks are
\[
 j_\pm^*\xi_f
 =\frac{Z\,a\partial_{r_\pm}f\,d\theta_\pm+f *_S dZ}{\sqrt2\,k^2}.
\]
For any smooth compatible trial \(A\) with the prescribed pole primitive and corrected end, set \(T_\Gamma=j_\Gamma^*dA\) and \(e=\|P^-dA\|_{L^2(Y)}\). The curvature response is
\[
 \begin{aligned}
 \mathcal B_f(A)={}&\int_{\Gamma_+}T_+\wedge j_+^*\xi_f+
 \int_{\Gamma_-}T_-\wedge j_-^*\xi_f\\
 &+\int_{\Gamma_{\rm out}}T_{\rm out}\wedge j_{\rm out}^*\xi_f+
 \int_{\Gamma_1}T_1\wedge j_1^*\xi_f,\\
 \big|\mathcal B_f(A)+\pi^2/2\big|&\le e\,\|\beta_f\|_{L^2(D)} .
 \end{aligned}
\]
The two inner circle orientations are clockwise followed by the positive sphere orientation, the outer circle is counterclockwise followed by the positive sphere orientation, and the first tube cut has orientation opposite to its filling orientation. B18–B19 use \(\langle P^-dA,\beta_f\rangle d{\rm vol}=-d(A\wedge\beta_f)\) and the limiting pole-ball outward integral \(-\pi^2/2\). Stokes on each closed cut replaces \(A\wedge\beta_f\) with \(dA\wedge\xi_f\). The restored ASD residual vanishes exactly and the restored response equals \(-\pi^2/2\). Compact and conformally blown-up two-form energies agree. [B18 geometry and sign](../../investigations-2/08_last_circle_proof/01_named_spheres_and_variants/notes/B18_PRODUCT_FACE_TRANSMISSION.md) · [B19 curvature measurements](../../investigations-2/08_last_circle_proof/01_named_spheres_and_variants/notes/B19_CURVATURE_MOMENTS_AND_RIMS.md) · [Four-cut replay](../../investigations-2/08_last_circle_proof/01_named_spheres_and_variants/reviews/E51_INTERFACE_REPLAY.md)

Intrinsic order at most two means that the tangential curvature coefficients in \(a\,d\theta_\pm\) and sphere forms have Fourier orders \(|j|\le2\). Their spherical dependence is arbitrary and may differ between the two cuts. The scalar projection results make both inner integrals zero. The other two terms vanish when \(T_{\rm out}=T_1=0\), giving \(\mathcal B_f(A)=0\) and \(e^2\ge\pi^4/(4\|\beta_f\|_{L^2(D)}^2)\). A nonflat outer or first-tube curvature contributes its actual integral even if the inner traces retain order at most two.

## Exterior energy bound and comparison with the physical norm

For a planar region \(U\), let \(E_U(v)=\int_U(v^2+|\nabla v|^2/k^2)\). B19 gives this energy after integration on a full sphere, with factor \(4\pi/(3\Phi(0)^2)\), since \(\int_{S^2} Z^2=4\pi/3\) and \(\int_{S^2}|dZ|^2=k^2\,4\pi/3\). Enlarging \(D\) to the two-hole planar exterior times the sphere therefore bounds its squared test norm by this factor times the exterior energy of \(\Phi\). For \(\Phi_+=\sum_m c_m Q_m^+\) on the right single-hole exterior, Green's identity yields
\[
 E_{\rm self}=\frac{\pi a}{2}\sum_m c_m^2 B_m(a)D_m(a).
\]
The inward radial normal gives \(D_m(a)\), decay removes the term at infinity, and angular orthogonality removes the mixed orders. The left sum \(\Phi_-=\sum_m(-1)^m c_m Q_m^-\) has the same single-hole energy. In the two-hole exterior the energy norm of each summand is at most \(\sqrt{E_{\rm self}}\). The triangle inequality yields
\[
 \|\beta_f\|_{L^2(D)}^2\le U_*=\frac{16\pi}{3\Phi(0)^2}E_{\rm self}.
\]
The original floating diagnostics gave \(U_*\simeq 5.946\cdot10^{10}\) and \(\pi^4/(4U_*)\simeq4.096\cdot10^{-10}\). Outward arithmetic gives \(5.9\cdot10^{10}<U_*<6\cdot10^{10}\) and hence \(e^2>4\cdot10^{-10}\).

Let \(b_*=9/32\). The full annulus \(a\le r_+\le b_*\), times the sphere, lies in \(D\). Its distance from the other center is at least \(2-b_*>a\) and its reach about the origin is at most \(1+b_*<255/64\). The removed first tube has \(r_+\ge1-5/64\). Denote the order-six cosine coefficient of \(\Phi\) about \(c_+\) by \(A_6(r)=\pi^{-1}\int_0^{2\pi}\Phi\cos(6\theta_+)\,d\theta_+\). Its self coefficient is \(c_6 B_6(r)\), and the regular part has absolute coefficient at most \(2\sum_m |c_m|B_m(1)<100\), using \(r_->1\). By the recurrence \(D_6/B_6\le k+6/r\). Integration and \(e^{-x}\ge1-x\) give
\[
 B_6(r)\ge B_6(a)(a/b_*)^6 e^{-k(b_*-a)}
 >1{,}350{,}000\,(a/b_*)^6\big(1-\tfrac32(b_*-a)\big).
\]
With \(c_6>0.0228\), this yields \(A_6(r)>20{,}000\). The angular squared \(L^2\) norms of \(\Phi\) and \(\partial_\theta\Phi\) on each circle are bounded below by \(\pi A_6^2\) and \(36\pi A_6^2\). The second follows by testing the derivative against \(\sin(6\theta_+)\) and integrating by parts. Retain the annulus in the sphere-integrated energy and use \(r\le b_*\), \(r\,dr\ge a\,dr\), and \(\Phi(0)<7/4\). Then
\[
 \|\beta_f\|_{L^2(D)}^2>
 \frac{4\pi^2}{3(7/4)^2}\left(1+\frac{18}{b_*^2}\right)
 a(b_*-a)(20{,}000)^2>1.5\cdot10^9.
\]
The exact-norm quotient is less than \(1.7\cdot10^{-8}<22/44799\), and reaching \(22/44799\) by that quotient would require a squared norm less than \(50{,}000\). The annulus rules out this improvement within the fixed kernel, so no refined energy upper bound was attempted. The test gives no decision on degree-two feasibility at the actual tolerance \(F_o/44799\). The named joins and native signed comparison are independent, and pole recognition for this \(u_1\) still requires the complete compact cover and corrected tail. [Physical annulus clearance](../../investigations-2/08_last_circle_proof/01_named_spheres_and_variants/notes/E54_MULTIPOLE_BOUNDS.md) · [Inherited bound \(F_o<22\)](../../investigations-2/08_last_circle_proof/01_named_spheres_and_variants/notes/B11_WIDER_PHYSICAL_FACE.md)

## Arithmetic enclosure

The checker integrates \(e^{-x\cosh t}\cosh(jt)\) for \(j=0,1\) at \(x=ka,k,2k\) by composite Simpson on \([0,6]\) with mesh \(1/512\). Write \(u=\cosh t\), \(y=xu\), \(G_j(u)=u^j e^{-xu}\). The fourth \(t\) derivative is bounded in absolute value by
\[
 |G_j^{(4)}|u^4+6|G_j^{(3)}|u^3+7|G_j^{(2)}|u^2+|G_j'|u.
\]
Here \(|u^{(i)}|\le u\) and \(y^ie^{-y}\le i!\). For \(j=0\) this gives \(75\). For \(j=1\), \(|G_1^{(i)}|u^i\le ((i+1)!+i\cdot i!)/x\) gives \(541/x<1500\) because \(x>3/8\). Simpson's absolute error is at most \(6(1/512)^4 M_j/180\) for \(M_0=75,M_1=1500\). For the tail use \(u=\cosh t>100\) when \(t\ge6\) and \(u^j/\sqrt{u^2-1}<2\). The contribution is less than \(2e^{-100x}/x<(16/3)(3/8)^{37}<10^{-14}\).

Arithmetic uses integers scaled by \(10^{32}\) with outward rounding. The square-root bracket uses integer square root. The exponential uses halving to \([0,1]\), its Taylor polynomial through degree 24 with positive upper tail \(2/25!\), then squaring and reciprocals. The checker uses \(157/50<\pi<22/7\). Running it with Python 3.10.0 verifies the following open intervals.

| Quantity | Outward enclosure |
| --- | --- |
| \(K_0(ka),K_1(ka)\) | \((1.16974770,1.16974774),\ (2.35463935,2.35463940)\) |
| \(K_0(k),K_1(k)\) | \((0.23914219,0.23914224),\ (0.31419759,0.31419764)\) |
| \(K_0(2k),K_1(2k)\) | \((0.04239175,0.04239180),\ (0.04937988,0.04937994)\) |
| \(d_0\) | \((0.7515,0.7516)\) |
| \(c_4,c_5,c_6\) | \((1.0262,1.0263),\ (0.2879,0.2880),\ (0.0228,0.0229)\) |
| \(\Phi(0)\) | \((1.741,1.747)\) |
| \(U_*\) | \((5.9\cdot10^{10},6\cdot10^{10})\) |
