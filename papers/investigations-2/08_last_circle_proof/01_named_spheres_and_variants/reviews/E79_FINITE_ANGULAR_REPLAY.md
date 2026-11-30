# NSV-E79 · Finite angular response and a quantitative first-order obstruction

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded independent E reconstruction at `373588cbba38` plus E76, using the original outward coordinate-framed minus specimen, reflected puncture and unit coefficient \(u_1\), with only the second cradle restored at \(s=3/16\). Actual serving settings are unavailable. The four cuts, their orientations and the compact product metric are the same as in B18–B19. [Frozen question](../research-progress/handoffs/REQUEST_E78_E79_FINITE_ANGULAR_20261129.md) · [B18 domain](../notes/B18_PRODUCT_FACE_TRANSMISSION.md) · [B19 moments](../notes/B19_CURVATURE_MOMENTS_AND_RIMS.md) · [E76 fit](../notes/E76_FIRST_ANGULAR_MODE.md)

For each fixed finite intrinsic angular order \(N\), the full family of normalized directional plane waves rules out exact matching when both other cut curvatures vanish. The same argument gives a strictly positive error floor for each \(N\). A separate explicit quadrupole test gives the quantitative first-order floor \(e^2>0.000566\), which exceeds the target \(F_o/44799<22/44799\). This holds for every pair of first-order inner curvature traces, including independently chosen spherical polarizations on the two cuts. It coexists with the exact E76 fit of three particular readings.

## Directional tests on the actual cuts

Use planar \(q=(X,V)\), \(c_\pm=(\pm1,0)\), \(a=17/64\), \(k=\sqrt2\), and \(Z=\cos\phi\) on the sphere. Angular order is the order under circular rotations about the respective center, acting by pullback on two-forms on \(S^1_a(c_\pm)\times S^2\). In the coframe \(a\,d\theta_\pm\) and sphere forms it means all coefficients are trigonometric polynomials of degree at most \(N\) in \(\theta_\pm\), with arbitrary smooth spherical dependence. The order in a fixed ambient Cartesian coframe can differ after tangential restriction. The inner circle orientations are clockwise followed by positive sphere orientation. The outer and first-tube terms are set to zero when their tangential curvatures vanish.

For a real scalar solution \((\Delta_{\mathbb R^2,\mathrm{div}}-k^2)f=0\) on a neighborhood of the compact planar domain with \(f(0)\ne0\), B19 defines
\[
 \xi_f=\frac{Z*_P df+f *_S dZ}{\sqrt2\, k^2 f(0)},\qquad \beta_f=d\xi_f.
\]
The diagonal component of \(\beta_f\) is \(f Z\,\omega_-/f(0)\), and the mixed component is ASD in the oriented product coframe. At the pole \(Z=1\), \(dZ=0\), so \(\beta_f(p)=u_1\). On an inner circle the pullback is
\[
 j_\pm^*\xi_f
 =\frac{Z\,a\partial_{r_\pm}f\,d\theta_\pm+f *_S dZ}{\sqrt2\,k^2 f(0)}.
\]
The factor \(a\) and the radial derivative are necessary for the planar term. Stokes on each closed oriented cut permits pairing the tangential curvature \(T_\Gamma=j_\Gamma^*dA\) against this primitive. For any compatible trial on \(Y\), with \(e=\|P^-dA\|_Y\), B19 gives
\[
 \left|\sum_{\Gamma}\int_\Gamma T_\Gamma\wedge j_\Gamma^*\xi_f+\frac{\pi^2}{2}\right|
 \le e\,\|\beta_f\|_D.
\]
This is a single four-cut identity with the signed original residue. The compact metric and the conformally blown-up metric give the same two-form energy. [B19 residue and coframe](../notes/B19_CURVATURE_MOMENTS_AND_RIMS.md) · [E58 norm and curvature reconstruction](E58_FULL_AZIMUTH_REPLAY.md)

For the angle \(\gamma\) of a unit vector \(u_\gamma\), take \(f_\gamma(q)=e^{k u_\gamma\cdot q}\), so \(f_\gamma(0)=1\). At the respective centers its local angular template is
\[
 f_\gamma(c_\pm+r e^{i\theta_\pm})=
 e^{\pm k\cos\gamma}\,e^{kr\cos(\theta_\pm-\gamma)}.
\]
With the \(e^{-im\theta_\pm}\) projection the normalized circle integrals of \(f_\gamma\) and \(\partial_r f_\gamma\), respectively, are
\[
 e^{\pm k\cos\gamma}e^{-im\gamma}I_{|m|}(ka),\qquad
 e^{\pm k\cos\gamma}e^{-im\gamma} k I'_{|m|}(ka).
\]
The derivative follows by differentiation at fixed \(\theta_\pm,\gamma\). Integrating over the sphere leaves coefficients independent of \(\gamma\). Their signs from the two inner cut orientations are included in the coefficients. Equivalently, in \(z=e^{i\gamma}\) the response is
\[
 P_+(z)\exp\!\left[\frac{k}{2}(z+z^{-1})\right]
 +P_-(z)\exp\!\left[-\frac{k}{2}(z+z^{-1})\right],
\]
where each \(P_\pm\) is Laurent with orders in \([-N,N]\). This is an upper bound on the response space, allowing every spherical polarization and every choice of coefficients. [Integer-order circular integral, DLMF 10.32.3](https://dlmf.nist.gov/10.32.E3)

If the displayed response equals a constant on the unit circle, the equality extends holomorphically to \(\mathbb C^\times\). Divide by the growing exponential on the positive real ray \(z\to+\infty\). The resulting \(P_+(z)\) decays faster than every power, forcing \(P_+=0\). On the negative real ray \(z\to-\infty\) the other exponential grows, and the same argument forces \(P_-=0\) and then zero constant. In particular the nonzero target \(-\pi^2/2\) is outside this space. Testing all real directional waves is sufficient. Averaging the direction angles \(\gamma,-\gamma\) projects the two Laurent polynomials to polynomials in \(\cos\gamma\). This recovers E78’s real-variable argument, which I checked after the Laurent-polynomial derivation. [E78](../notes/E78_FINITE_ANGULAR_OBSTRUCTION.md)

Equip the real directional response space with the uniform norm on the unit circle and let \(\delta_N\) be the distance from the target constant to this finite-dimensional space. It is closed and \(\delta_N>0\). Choose any uniform bound \(M_D\) for \(\|\beta_{f_\gamma}\|_D\). One may take
\[
 M_D^2 = \frac{4\pi}{3}\, 2\pi R^2 e^{2kR},\qquad R=4,
\]
by the sphere-integrated energy and \(|\nabla f_\gamma|^2=k^2 f_\gamma^2\) on the enclosing planar disk. Consequently \(e\ge\delta_N/M_D>0\) for each fixed \(N\). This proof supplies no common size as \(N\) increases. The next estimate uses a different exact test to decide size at \(N=1\).

## Quantitative test at angular order one

Put \(b(r)=K_0(kr)\), \(w(r)=-b'(r)>0\), and \(B(r)=b(r)+w(r)/r\). From the radial equation \(b''=2b+w/r\) one obtains \(B'=-w-2B/r\). For either hole
\[
 Q_\pm(q)=B(r_\pm)\cos(2\theta_\pm)
     =\tfrac12(\partial_X^2-\partial_V^2)b(r_\pm)
\]
solves the modified Helmholtz equation off that hole center. The latter identity follows by differentiating a radial function and uses \(k^2=2\). Both singular centers are outside the closed physical domain. Define
\[
 C_X=-\frac{B'(2)}{k\sinh k},\qquad C_V=-B(2)-C_X\cosh k,\qquad
 \psi=Q_++Q_-+C_X\cosh(kX)+C_V\cosh(kV).
\]
At \(c_+\) the contribution from \(Q_-\) has value \(B(2)\), \(X\)-derivative \(B'(2)\), and zero \(V\)-derivative. Thus the regular cross and entire sum has zero value and first derivative in both planar directions. Reflection across \(X=0\) gives the same conclusion at \(c_-\). The local singular term is pure angular order two on every circle. For the remaining regular solution the modes of order zero and one solve
\[
 m''+m'/r-(k^2+j^2/r^2)m=0,\qquad j=0,1 ,
\]
and the respective leading datum \(m(0)\) or \(\lim_{r\to0}m(r)/r\) is zero. For either value of \(j\), divide by \(r^j\) and integrate the equation \((r^{2j+1}(m/r^j)')'=k^2r^{2j+1}(m/r^j)\) from zero. A supremum estimate near zero gives \(m=0\) there, and regular ODE uniqueness continues it through the circle of radius \(a<2\). This proves both the sector projections of \(\psi\) and those of \(\partial_r\psi\) vanish for \(|m|\le1\) about each actual inner cut. Hence \(j_\pm^*\xi_\psi\) annihilates every inner curvature in that order class. This holds without reflection assumptions on the trial and regardless of its spherical coefficients. [Radial integral for \(b\), DLMF 10.32.9](https://dlmf.nist.gov/10.32.E9)

For the planar energy \(E_U(v)=\int_U(v^2+|\nabla v|^2/k^2)\) on the retained face \(U\), spherical integration and enlargement from \(D\) give \(\|\beta_\psi\|_D^2\le 4\pi E_U(\psi)/(3\psi(0)^2)\). The single-quadrupole exterior energy is
\[
 E_a(Q_\pm)=\frac{\pi a}{2}B(a)(-B'(a)).
\]
Integration by parts in \(r\ge a\) uses the inward radial normal on its inner circle and \(\int_0^{2\pi}\cos^2(2\theta)\,d\theta=\pi\). The term at infinity vanishes by exponential decay of \(b,w\) and their radial derivatives. For either entire summand the energy on the radius-four disk is bounded by
\[
 E_{\rm disk}(\cosh(kX))=E_{\rm disk}(\cosh(kV))
 \le \frac{2\sqrt{2\pi}}{(2k)^{3/2}}e^{8k}+\frac4k<87000.
\]
For the growing exponential, the chord function obeys \(\sqrt{16-v^2}\le\sqrt{8(4-v)}\) on \([0,4]\). Extend the translated integral to the positive half-line. For the decreasing exponential bound the chord by \(4\) and extend its half-line integral. This gives the displayed inequality, as in the earlier disk estimate. [Single-hole and disk energy checks](E58_FULL_AZIMUTH_REPLAY.md)

The earlier exact interval quadrature for \(b,w\) gives the outward input bounds below. Only their displayed endpoints enter this check. [E57 quadrature](E57_DIPOLE_REPLAY.md#numerical-enclosure)

| Radius \(r\) | \(b(r)\) | \(w(r)\) |
| --- | ---: | ---: |
| \(a\) | \(\le1.17008310\) | \(\le3.33296397\) |
| \(1\) | \(\ge0.23902350\) | \(\ge0.44393743\) |
| \(2\) | \(\le0.04242064\) | \(\le0.06990345\) |

They imply \(B(a)<13.71772\), \(-B'(a)<106.61928\), \(B(2)\le0.077372365\), \(-B'(2)\le0.147275815\), and \(E_a(Q_\pm)<612\). Squaring the endpoints gives \(1.4142<k<1.4143\). The positive Taylor series give \(\sinh k>1.934\) and \(\cosh k<2.18\). For the first inequality sum the odd terms through degree nine at \(1.4142\), and for the second sum the even terms through degree ten at \(1.4143\) with the degree-twelve term divided by \(1-1.4143^2/(13\cdot14)\) as an upper tail. Therefore \(0<C_X<0.054\), \(|C_X|+|C_V|<1/4\), and
\[
 \psi(0)=2B(1)-B(2)-C_X(\cosh k-1)>1.224 .
\]
The disk comparison uses \(3.14159<\pi<22/7\) and \(e^{8k}<82000\), with the exponential upper bound verified by its degree-80 Taylor sum at \(8\cdot1.4143\) and a geometric tail beginning at degree 81. Finally the triangle inequality for \(\sqrt{E_U}\) gives
\[
 \|\beta_\psi\|_D^2<
 \frac{4(22/7)}{3(1.224)^2}\left(2\cdot25+\frac{295}{4}\right)^2<43000.
\]
With the outer and first-tube curvatures flat the measurement against \(\xi_\psi\) is zero. The B19 signed residue now implies
\[
 e^2>\frac{\pi^4}{4\cdot43000}>0.000566>
 \frac{22}{44799}>\frac{F_o}{44799}.
\]
The true flux inequality is inherited for this restored specimen. [B11 bound \(F_o<22\)](../notes/B11_WIDER_PHYSICAL_FACE.md)

At fixed \(N\ge2\) the directional argument still gives exact exclusion and a positive floor, with its size relative to tolerance unresolved. Orders above one on at least one inner cut, or nonflat curvature on the first-tube or outer cut, can enter the quadrupole measurement. Demonstrating a sufficiently accurate global trial through any such channel requires its own estimate on the actual marked geometry. The result concerns the restored-field error, and leaves the native ratio and common-coefficient cover open.
