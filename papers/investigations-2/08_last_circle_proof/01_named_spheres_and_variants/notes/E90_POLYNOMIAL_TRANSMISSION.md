# E90 · The polynomial transmission test and its residual

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed analytical E execution at checkout 85c17134fcae03c981d31955dcdd28e75a893079, with GPT-6.2 Sol and ultra effort recorded for dispatch. Independent serving telemetry was unavailable. Working derivation pending the separate E92 replay. [Frozen request](../research-progress/handoffs/REQUEST_E90_E93_TRANSMISSION_AND_ANNULUS_20261129.md) · [B30 selection](../brainstorm/notes/B30_SOURCE_COUPLED_POLYNOMIAL_AND_ANNULUS_20261129.md) · [Input hashes](../research-progress/handoffs/RETURN_E90_20261129.md)

The explicit coefficients \((a,c)=(0,-1/2)\) give the actual signed reading \(J_b+J_1\in(-31/2,-17/5)\). Every real coefficient pair in this two-polynomial class has squared global restored residual \(e^2>1/2000>22/44799\). The signed witness passes the necessary B28 cut test and fails the residual criterion.

## Smooth global primitive and the four actual cuts

Keep the original outward-oriented smooth Riemannian minus Miller–Schupp specimen \(M\), the singly restored \(Y_{\rm rest}\) with restored second cut \(o=3/16\), both original coordinate framings, the reflected radius-\(1/16\) puncture and exact \(u_1\) end. Use planar coordinates \(q=(X,V)\), \(r=|q|\), their counterclockwise angle \(\theta\), and spherical polar coordinates \(\phi,\vartheta\) with sphere point \(z\). Set

\[
 Y_1=z_3=\cos\phi,\quad dA_S=\sin\phi\,d\phi\wedge d\vartheta,\quad
 P=Y_1(X\,dV-V\,dX),\qquad S=z_2\,dz_1-z_1\,dz_2.
\]

On \(S^2\) the last form equals \(*_S dY_1=-\sin^2\phi\,d\vartheta\). The product orientation is \(dX\wedge dV\wedge dA_S>0\); compact and conformal two-form energies and chirality agree. Write \(H\) for the E06 smooth step, extended by zero below zero and one above one. With compact pole radius \(\rho=(r^2+\phi^2)^{1/2}\) in the normal chart, take \(\chi=H(16\rho-1)\) there and extend by one beyond the chart. The constant end pieces give smoothness on each axis and at the pole. The trial is \(A=A^0+\chi(aP+cS)\) in the product region, where \(A^0\) is the B11 seed. It equals the original corrected primitive on \(\rho\le1/16\). [B11 exact end and support](B11_WIDER_PHYSICAL_FACE.md) · [Original normal chart](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#4-marked-chart-and-compact-cover)

Off the product sphere face, restrict the same Cartesian polynomials to the exact rounded faces and vertical faces of the ambient rounded boundary, with \(\chi=1\) there. These forms are smooth in \(z\), including at \(z=0\). On the second restored cradle the restriction is the pullback by the original \(\Phi_2(t,w)\) across the seam. For the first cap use its given signed chart \((\zeta,n)=(\tau m(t),n)\), \(\tau=1+s\), \(m(t)=(\cos 2\pi t,\sin 2\pi t)\). For \(\tau>3/4\) take

\[
 H\big(8(\tau-3/4)\big)\,
       \big[(t,\tau,n)\longmapsto\Phi_1(t,\tau n)\big]^*(aP+cS).
\]

Extend this form by zero at \(\tau\le3/4\). The polynomial evaluation is a smooth use of the original formula up to the cap side. The cutoff is identically one for \(\tau\ge7/8\), so all derivatives glue to the exterior in the original signed collar. The cutoff is flat at \(3/4\), away from the possible angular degeneracy at the disk center. The B11 seed is zero near both tubes and on these filled pieces. This gives a fixed smooth cap extension with the prescribed trace. All of its energy is part of the trial's global residual. [CERT E06 charts and rounding](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Original cap and signed chart](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams)

Let \(b=209/100\) be the intermediate circle radius of B28 and \(d=17/64\) the two inner radii. On every B28 cut, \(\chi=1\) and \(A^0=0\). On the inner circle about \((\sigma,0)\), \(\sigma=\pm1\), use its positive local angle \(\theta_\sigma\). A direct pullback gives

\[
 A^\top_\sigma=aY_1(d^2+\sigma d\cos\theta_\sigma)d\theta_\sigma+cS,\qquad
 (dA)^\top_\sigma
   =a(d^2+\sigma d\cos\theta_\sigma)dY_1\wedge d\theta_\sigma
       -2cY_1\,dA_S .
\]

The inner cut orientation is clockwise followed by positive sphere orientation. All intrinsic angular orders lie in \(\{0,\pm1\}\), so E79's quadrupole annihilates both inner curvature readings with their actual orientations. [B28 and its replay](B28_INTERMEDIATE_CURVATURE_BARRIER.md) · [E79 annihilator](../reviews/E79_FINITE_ANGULAR_REPLAY.md#quantitative-test-at-angular-order-one) · [E86 truncation replay](../reviews/E86_OUTER_CURVATURE_REPLAY.md)

## Actual value and derivative readings

Write \(k=\sqrt2\), \(f(r)=K_0(kr)\), \(w(r)=-f'(r)\) and \(B(r)=f(r)+w(r)/r\). Let \(\psi\) be E79's planar quadrupole with \(\psi_0=\psi(0)\). Its entire summands are \(C_X\cosh(kX)+C_V\cosh(kV)\), with \(C_X=-B'(2)/(k\sinh k)\) and \(C_V=-B(2)-C_X\cosh k\). Put \(\alpha_0=C_X+C_V\). Let \(\omega_\pm=(dX\wedge dV\pm dA_S)/\sqrt2\), \(\xi_\psi=\iota_{\nabla(\psi Y_1)}\omega_+/(2\psi_0)\), and \(\beta_\psi=d\xi_\psi\), an ASD form with \(\beta_\psi(p)=u_1\). The first cut \(\Gamma_1\) uses the original tube's full sphere at \(s=o\).

On \(r=b\) the trace is \(ab^2Y_1\,d\theta+cS\). The positive outer orientation gives E84's signed formula

\[
 J_b(a,c)=-\frac{8\pi^2}{3\sqrt2\,\psi_0}
          \big[ab^2m(b)+cbm'(b)\big],
 \qquad
 m(r)=\alpha_0I_0(kr)+2I_2(k)K_0(kr),
 \quad r>1 .
\tag{1}
\]

Here \(m(r)\) averages \(\psi\) over the centered circle. The first term comes from the entire hyperbolic cosines and the second from differentiating the translated \(K_0\) mean twice in its source coordinates. The two equal singular contributions are \(I_2(k)K_0(kr)\) apiece. [E84 signed and radial response](E84_OUTER_CURVATURE_RESPONSE.md#signed-outer-response)

For the first cut use its exact marked chart. In the **product model**, let \(W^{\rm prod}_{1,o}\) be the image of \(t\in\mathbb R/\mathbb Z,\ |v|\le19/16\) under \(\Phi_1(t,v)\), with

\[
 q=c_1(t)+(v_1,v_2)/16,\qquad
 \phi=\pi/3+v_3/16,\qquad \vartheta=2\pi t .
\]

This solid is used only to evaluate the boundary integral by Stokes. The inward orientation of \(\Gamma_1\) from \(D_b\) is the negative of its boundary orientation. In product coordinates the positive orientation uses the volume density \(2\pi\,16^{-3}\sin\phi\,d^3v\,dt\) for integration. The determinant in raw ordered coordinates \((t,v_1,v_2,v_3)\) has a minus sign because the longitude differential moves past three transverse factors. After passing to \((s,t,n)\) the volume is positive in the order \(ds\wedge dt\wedge dA_n\), so the first cut from \(D_b\) is \(-dt\wedge dA_n\). Using \(d\beta_\psi=0\) and \(dA\wedge\beta_\psi=-\langle P^-dA,\beta_\psi\rangle dV\) gives

\[
 \begin{aligned}
 J_1(a,c)
 &= -\int_{\partial W^{\rm prod}_{1,o}}(aP+cS)\wedge\beta_\psi\\
 &= \frac1{\psi_0}\int_{W^{\rm prod}_{1,o}}
       \left[\sqrt2(a+c)\,\psi(q)\cos^2\phi+
          \frac{a}{2\sqrt2}\sin^2\phi\,q\cdot\nabla\psi(q)\right]dV .
 \end{aligned}
\tag{2}
\]

For the second equality, the diagonal coefficient of \(P^-d(aP+cS)\) in \(\omega_-\) is \(\sqrt2(a+c)\cos\phi\). Its coefficient in \(\Xi=(e^{14}-e^{23})/\sqrt2\) is \(-a r\sin\phi/\sqrt2\), for the positive orthonormal coframe \(e=(dr,r\,d\theta,d\phi,\sin\phi\,d\vartheta)\). The corresponding coefficients of \(\beta_\psi\) are \(\psi(q)\cos\phi/\psi_0\) and \(-\sin\phi\,\partial_r\psi/(2\psi_0)\). The factor \(r\partial_r\psi=q\cdot\nabla\psi\) extends smoothly through \(r=0\). Equations (1)–(2) give the actual linear reading for both coefficients. The product solid computes the oriented trace, irrespective of the metric or extension in the actual first cap. [First-tube orientation and clearance](../reviews/E51_INTERFACE_REPLAY.md) · [Exact \(\Phi_1\) map](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications)

### An interval-certified signed witness

For \(a=0\) the derivative term in (2) drops out. From E57's intervals at \(1,2\) and E79's bounds,

\[
 \frac65<\psi_0<\frac75,\qquad
 0<\frac{77}{1000}<-\alpha_0<\frac3{20},\qquad
 0<w(b)<\frac7{100},\qquad |C_X|+|C_V|<\frac14 .
\tag{3}
\]

In fact \(-\alpha_0=B(2)+C_X(\cosh k-1)\), with \(B(2)>77/1000\), \(C_X<0.054\) and \(\cosh k<2.18\). The upper bound on \(\psi_0=2B(1)+\alpha_0\) follows from \(2B(1)<7/5\). The bound on \(w(b)\) follows by monotonicity from \(w(2)\). [E57 published intervals](../reviews/E57_DIPOLE_REPLAY.md#numerical-enclosure) · [E79 coefficient bounds](../reviews/E79_FINITE_ANGULAR_REPLAY.md#quantitative-test-at-angular-order-one)

By the positive series, \(kI_1(kb)\ge b+b^3/4>4\), \(kb<3\), \(I_1(kb)<4\), and \(I_2(k)<3/10\). For \(I_1\), use the terms through \(j=4\) in \((3/2)\sum_{j\ge0}(9/4)^j/[j!(j+1)!]\) and bound the tail by the next term divided by \(1-(9/4)/(6\cdot7)\). For \(I_2(k)\), the first term is \(1/4\) and the ratio is at most \(1/6\), decreasing thereafter. The two terms of \(m'(b)=\alpha_0 k I_1(kb)-2I_2(k)w(b)\) are both negative. Since \(16<8\pi^2/(3\sqrt2)\) and \(8\pi^2/(3\sqrt2\,\psi_0)<16\), these bounds give

\[
 7< J_b(0,1)<16\big[(3/20)\,3\cdot4
                                  +2(3/10)b(7/100)\big]<152/5 .
\tag{4}
\]

The lower estimate uses \(16(5/7)\,2(77/1000)\,4>7\). [DLMF 10.25.2](https://dlmf.nist.gov/10.25.E2)

On the whole product \(\Phi_1\) solid every planar strand \(c_1(t)\) has distance at least one to each center, so \(r_\pm\ge1-19/256>9/10\). There also \(k|q|<3\) since \(k<10/7\) and \(|q|\le2+19/256\). The integral \(K_0(x)=\int_0^\infty e^{-x\cosh t}\,dt\) gives \(K_0(x)\le e^{-x}\sqrt{\pi/(2x)}\) by \(\cosh t\ge1+t^2/2\). In the derivative integral use \(\sup_{u\ge0}u e^{-kr u/2}=2/(e kr)\), giving \(w(r)\le 2f(r/2)/(e r)\). For \(r\ge9/10\), \(kr/2>63/100\), and hence \(f(r),f(r/2)<2\), \(w(r)<20/9\), and \(B(r)<9/2\). With (3) and \(\cosh3<16\) this yields \(|\psi(q)|<13\) on the product solid. Its compact volume is at most \((8\pi^2/3)(19/256)^3<11/1000\). Equation (2) therefore gives \(|J_1(0,1)|<(5/4)\cdot13(11/1000)<1/5\). Applying (4) in the negative coefficient direction proves

\[
 (a,c)=(0,-1/2)\ :\quad
 -31/2<J_b+J_1<-17/5<-29/10 .
\tag{5}
\]

This is a rational enclosure of the actual sum with the exact first-cut coordinates. It uses the bounds on \(K_0\) and its derivative rather than sampled integration on the cap. [DLMF 10.32.9](https://dlmf.nist.gov/10.32.E9) · [Exact arithmetic check](../numerics/e90_polynomial_bounds.py)

## Whole-class squared-residual lower bound

Only two unchanged product regions enter the residual proof. Both have \(\chi=1\). In either, the negative-chiral polynomial curvature is

\[
 P^-d(aP+cS)=
   \sqrt2(a+c)\cos\phi\,\omega_-
   -\frac{a r\sin\phi}{\sqrt2}\,\Xi .
\tag{6}
\]

Indeed \(dP=2Y_1e^{12}+r\sin\phi\,e^{23}\) and \(dS=-2Y_1e^{34}\), with \(*e^{14}=e^{23}\). The diagonal coefficient can change through \(c\), but the mixed component is fixed by \(a\).

**Source-free region.** Use \(|q|\le7/10,\ 3/4\le\phi\le9/10\). The disk lies at distance at least \(3/10\) from either removed center, so it clears both inner cuts and all rounding. The maximum latitude is below the first enlarged band \(\pi/3-5/64\), hence also below the second band. Its \(\rho\ge3/4\) leaves it outside the entire B11 support. On the region \(\sin\phi>2/3\) by the cubic Taylor lower bound at \(3/4\) and monotonicity. The two product angles each integrate to \(2\pi\). By the mixed coefficient of (6), the actual squared ASD energy on this region is bounded below by

\[
 2\pi^2 a^2\,\frac{(7/10)^4}{4}\frac3{20}\left(\frac23\right)^3 .
\tag{7}
\]

For \(|a|\ge1/10\), the right side exceeds \(1/2000\) using \(\pi>31/10\).

**Source annulus.** Use the exact E46 B11 source annulus \(1/2\le\rho\le69/100\), entirely in the product region. E46's mixed coefficient of \(P^-dA^0\) is \(r\phi\,L(\rho^2,\phi^2)/2\), where

\[
 L=-c_{\rm seed}/6-2A_{\rm seed}U/\rho^6<-3697/6000 .
\]

The constants are the actual radial B11 step's \(c_{\rm seed}>4\), \(A_{\rm seed}<101/100\), and \(-\phi^4/160\le U\le0\). Equation (6) changes the bracket to \(L-\sqrt2 a\sin\phi/\phi\). For \(|a|<1/10\) it is strictly less than \(-3697/6000+3/20<-23/50\). Hence the corrected mixed coefficient has absolute value \(>(23/100)r\phi\) off the axes. The compact volume density differs from the Euclidean normal-coordinate density by \(\sin\phi/\phi>91/100\). The Euclidean integral of \(r^2\phi^2\) on this annulus is \(\pi^2[(69/100)^8-(1/2)^8]/24\), by the two full circles and the radial angular integral \(\int_0^{\pi/2}\cos^3 t\sin^3 t\,dt=1/12\). Using \(\pi>3\) gives

\[
 e^2>
 \left(\frac{23}{100}\right)^2\frac{91}{100}\frac9{24}
 \left[(69/100)^8-(1/2)^8\right]>\frac1{2000}.
\tag{8}
\]

[B17 source polarization](B17_SOURCE_POLARIZATION.md) · [E46 exact coefficient and compact measure](../reviews/E46_SOURCE_POLARIZATION_REPLAY.md) · [Rational comparison](../numerics/e90_polynomial_bounds.py)

The regions in (7)–(8) are disjoint. Each lower bound works independently in its amplitude range. The pole cutoff, first cap, nonproduct regions and corrected end have nonnegative contributions to the global norm. Since the true \(F_o<22\) by B11, every pair satisfies \(e^2>1/2000>22/44799>F_o/44799\). The same lower bound holds for any smooth extension with the prescribed product data.

The exclusion applies to the stated two-polynomial class with this B11 source and the fixed cutoff. It shows that the necessary signed measurement alone leaves the mixed source and source-free cost uncontrolled. The actual native ratio, signed shell samples and common-coefficient cover remain unresolved. Both original marks and the two opposite prism framings remain distinct. A different source or new mode is a B30 decision. [Frozen completion scope](../research-progress/handoffs/REQUEST_E90_E93_TRANSMISSION_AND_ANNULUS_20261129.md)
