# Curvature measurements for the true pole and a smooth simultaneous repair

29 November 2026, for Edward B. Baker III with Codex assistance. Selected lead retained, actual serving details unavailable. Base 7d7a0b949290. Use the oriented product domain \(D\), four marked cuts and compact pole normalization in [B18](B18_PRODUCT_FACE_TRANSMISSION.md). Both holes have cut radius \(a=17/64\) and centers \(c_\pm=(\pm1,0)\). All four boundary integrals have the outward orientation of \(D\).

For an integer \(l\ge1\) put \(\lambda=l(l+1),\ k=\sqrt{\lambda}\), and \(Y=P_l(\cos\phi)\) with \(Y(N)=1\). Take any real planar function with \(\Delta_{\rm div}f=\lambda f\) on the retained face and \(f(0)\ne0\). On \(D\), \(h=fY\) is harmonic. Define
\[
 \xi_f=\frac{\iota_{\nabla h}\omega_+}{\lambda f(0)},\qquad
 \beta_f=d\xi_f,\qquad
 \omega_\pm=(dX\wedge dY_{\rm pl}\ \pm dA_{S^2})/\sqrt2 ,
\]
where \(Y_{\rm pl}\) denotes the second planar coordinate. The diagonal part of \(\beta_f\) is \(fY\omega_-/f(0)\). In an oriented orthonormal product coframe the mixed part before division by \(\lambda f(0)\) is \((df\wedge *_S dY- *_P df\wedge dY)/\sqrt2\) with the convention \(\iota_{\nabla f}dA=*df\). It is ASD and its squared norm is \(|df|^2|dY|^2\). The two components are orthogonal and \(dY(N)=0\), giving \(\beta_f(p)=u_1\). The B18 residue paired with this exact form gives
\[
 \sum_{\Gamma\subset\partial D}\int_\Gamma j^*\Omega\wedge\xi_f=-\pi^2/2,\qquad
 \left|\sum_\Gamma\int_\Gamma j^*dA\wedge\xi_f+\pi^2/2\right|
 \le \|\beta_f\|_D\,\|P^-dA\|_D .
\]
Here \(\Omega=dA_Y\) is the true restored field. Integration of \(d(A\wedge\xi_f)\) on each closed interface turns the primitive trace into its curvature. Even the individual terms of this particular formula are invariant under closed shifts of \(A\). The signed native shell moments are different measurements on the original filling.

Choose \(f(q)=K_0(k|q-c_\pm|)\), and abbreviate \(f_l(r)=K_0(kr)\). The integral \(K_0(v)=\int_0^\infty e^{-v\cosh t}dt\) gives positivity, strict decrease and the radial equation by differentiation and integration by parts. On the entire plane exterior to this hole, times the unit sphere, the squared norm equals
\[
 \frac{8\pi^2s K_0(s)K_1(s)}{(2l+1)\lambda K_0(k)^2},\qquad s=ka .
\]
Indeed integration over the sphere gives \(4\pi[(f/f_l(1))^2+|\nabla f|^2/(\lambda f_l(1)^2)]/(2l+1)\). The planar integral is the radial Dirichlet boundary term. Restricting to \(D\) bounds the true test norm from above. For each of the two holes and every \(1\le l\le7\), a zero measured projection rules out a restored error \(e^2<22/44799\); higher modes still have their exact moment identities. [Norm enclosures](E54_MULTIPOLE_BOUNDS.md) · [Independent reconstruction](../reviews/E56_MULTIPOLE_RIM_REPLAY.md) · [Integral normalization, DLMF 10.32.9](https://dlmf.nist.gov/10.32.E9).

**Simultaneous realization on the marked metric.** On each physical inner rim and its rounded and vertical continuation take \(\chi_j(r_j)d\arg(q-c_j)\sum_{l\ge1} c_l H_l(z)\), where \(H_l\) is the solid zonal harmonic extending \(Y\) from the unit sphere to the three-ball. Use the flat cutoffs of [E55](E55_TWO_RIM_EXTENSION.md). On the cut \(\chi_j=1\), and each inner circle is oriented clockwise. The spherical component of \(\beta_f\) is \(-fY\,dA/(\sqrt2 f(0))\). Thus the two contributions at degree \(l\) have the same sign and sum to
\[
 c_l\frac{8\pi^2}{(2l+1)\sqrt2}\frac{f_l(a)+g_l}{f_l(1)},\qquad
 g_l=\frac1{2\pi}\int_0^{2\pi}f_l(|2+a e^{i\theta}|)\,d\theta>0.
\]
Reflection gives the identical equation about the other hole. With \(c_l=-(2l+1)\sqrt2\,f_l(1)/(16[f_l(a)+g_l])\) the moment is exact at both holes for every degree. Other degrees vanish by spherical orthogonality. The Bessel integral gives \(f_l(1)/f_l(a)\le e^{-k(1-a)}\). The averaged polynomial \((2\pi)^{-1}\int (z_3+i z_1\cos t+i z_2\sin t)^l\,dt\) is the regular solid zonal harmonic normalized at the north pole. Its derivatives of any fixed order grow at most polynomially on the closed unit ball. Hence the series defines one smooth physical primitive, including its rounded continuations. Its constant spherical mean vanishes. Add the outer flat longitude of B18 to realize also the constant period. All three additions vanish near the marked pole, first attaching tube and second cradle. They preserve any previous center whose four interface traces vanish. Matching these infinitely many exact boundary conditions leaves the true-field error to be evaluated. The [planar dipole](B20_AZIMUTHAL_TRANSMISSION.md) directly tests the remaining error.
