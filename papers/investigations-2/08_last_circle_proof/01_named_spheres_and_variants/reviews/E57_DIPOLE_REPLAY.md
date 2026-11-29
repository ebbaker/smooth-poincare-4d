# NSV-E57 · Independent replay of the degree-one dipole test

29 November 2026 UTC. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving model and effort were unavailable. Repository base `7d7a0b949290`. This bounded E replay uses the R34 freeze, the B18 product domain, the E51 pole normalization and signs, and the inherited true flux bound \(F_o<22\). I reconstructed the circular means, the ASD test, the exterior energy flux, and the numerical enclosures. [R34 freeze](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [B18 domain](../notes/B18_PRODUCT_FACE_TRANSMISSION.md) · [E51 sign and pole replay](E51_INTERFACE_REPLAY.md) · [True flux bound](../notes/B11_WIDER_PHYSICAL_FACE.md)

The normalized dipole test has squared \(L^2(D)\) norm below \(471\). Every compatible primitive with each inner trace of the form \(v_\pm(\xi)d\theta_\pm\) plus a closed form, and with closed trace on the outer rim and first tube, consequently has squared ASD residual above \(0.0517\). This precludes \(e^2<F_o/44799\) for that class even when each \(v_\pm\) is an arbitrary smooth function of \(\xi\in S^2\).

## Circular means and pole value

Use the product orientation \(dX\wedge dY\wedge dA_{S^2}\) on the compact metric. Write \(a=17/64\), \(c_\pm=(\pm1,0)\), \(\lambda=2\), \(k=\sqrt\lambda\), and \(f(r)=K_0(kr)\). Then \(f_\pm(q)=f(|q-c_\pm|)\). Put
\[
H=f_++f_-,\quad D_1=\partial_X f_+-\partial_X f_-,\quad \psi=D_1-\tau H.
\]
All the terms in \(\psi\) solve \((\Delta_{\mathrm{div},\mathbb R^2}-\lambda)u=0\) off the holes. For any smooth solution \(u\) near the right closed disk, its circular mean \(m(s)\) solves \(m''+m'/s=\lambda m\) with \(m(0)=u(c_+)\) and \(m'(0)=0\). The unique regular solution is \(m(s)=u(c_+)I_0(ks)\). The mean of the local derivative \(f'(a)\cos\theta_+\) is zero. Applying the regular mean formula to the distant \(f_-\) and its derivative yields, on the right rim,
\[
\overline{D_1}=-f'(2)I_0(ka),\qquad
\overline H=f(a)+f(2)I_0(ka),\qquad
\tau=\frac{-f'(2)I_0(ka)}{f(a)+f(2)I_0(ka)} .
\]
Both \(H\) and \(D_1\) are invariant under the reflection \(X\mapsto-X\). Hence the same \(\tau\) gives zero mean on each inner circle. At \(q=0\), the two derivatives enter \(D_1\) with the same positive sign, giving
\[
\psi(0)=2\bigl(-f'(1)-\tau f(1)\bigr)\in(0.85932,0.86105).
\]
The numerical enclosure is derived below. [Modified Bessel equation and regular solution](https://dlmf.nist.gov/10.25)

## Physical ASD form and energy

Let \(Z(\xi)=\cos\phi\), so \(\Delta_{\mathrm{div},S^2}Z=-\lambda Z\), \(Z=1\) and \(dZ=0\) at the pole's spherical point. Set
\[
\omega_\pm=\frac{dX\wedge dY\pm dA_{S^2}}{\sqrt2},\qquad
\gamma_\psi=\frac{\iota_{\nabla(\psi Z)}\omega_+}{\lambda\psi(0)},\qquad
\beta_\psi=d\gamma_\psi .
\]
The diagonal contribution to \(d\iota_{\nabla(\psi Z)}\omega_+\) is \(\lambda\psi Z\,\omega_-\). The mixed contribution is \((dZ\wedge *_P d\psi+d\psi\wedge *_S dZ)/\sqrt2\), where the two stars act on the indicated oriented surface. In a positive split coframe with \(d\psi\) and \(dZ\) along its first and third axes, the mixed contribution is a multiple of \(e^1\wedge e^4-e^2\wedge e^3\). Its pointwise squared norm is \(|\nabla\psi|^2|\nabla Z|^2\). This verifies anti-self-duality and the normalization \(\beta_\psi(p)=\omega_-(p)=u_1\). The form is exact and smooth across \(p\) and up to all four cuts.

Put \(U=\mathbb R^2\setminus(B_a(c_+)\cup B_a(c_-))\). The compact product domain \(D\) is contained in \(U\times S^2\). The squared two-form norm is conformally invariant, and \(\int_{S^2}|\nabla Z|^2=\lambda\int_{S^2}Z^2=\lambda\,4\pi/3\). Integration on the full product therefore gives
\[
\|\beta_\psi\|_{L^2(D)}^2
 \le \frac{4\pi/3}{\lambda\psi(0)^2}
       \mathcal E_U(\psi),
\qquad
\mathcal E_U(u)=\int_U\left(|\nabla u|^2+\lambda u^2\right)\,dX\,dY.
\]
Write \(\psi=(\partial_X f_+-\tau f_+)+(-\partial_X f_--\tau f_-)\). The squared norm of each sum of two terms is at most twice the sum of their squared norms. Enlarging both integration regions separately to the corresponding single-hole exterior gives \(\mathcal E_U(\psi)\le4E_a\), with \(E_a\) the exterior energy of \(f'(r)\cos\theta-\tau f(r)\) around either center. Integration by parts for the modified Helmholtz equation gives the boundary flux at \(a\), with exterior outward normal \(-\partial_r\). The outer flux tends to zero by exponential decay of \(f\) and its derivatives, which follows directly from their integral representations. The cross terms in the flux average to zero, and \(\int\cos^2\theta\,d\theta=\pi\), giving
\[
 E_a=\pi a\bigl(|f'(a)|f''(a)+2\tau^2 f(a)|f'(a)|\bigr).
\]
This gives the proposed bound \(4(4\pi/3)E_a/(2\psi(0)^2)\), in the compact product orientation with the unit residue at \(p\).

## Numerical enclosure

I bracketed the positive integrals \(f(r)=\int_0^\infty e^{-kr\cosh t}\,dt\) and \(|f'(r)|=k\int_0^\infty \cosh t\,e^{-kr\cosh t}\,dt\) for \(r=a,1,2\). On \([0,6]\), use cells of length \(1/1024\). Bounds for the decreasing exponential use the right endpoint below and left endpoint above. In the derivative integral multiply those bounds by the left and right \(\cosh\) endpoint bounds respectively. For \(t\ge6\), substitute \(u=\cosh t\). Since \(\cosh 6>100\) and \(u^j/\sqrt{u^2-1}<2\) for \(j=0,1\) there, the omitted tail of either integral before multiplication by \(k\) is below \(2e^{-100kr}/(kr)<10^{-14}\). The last inequality follows from \(kr>3/8\) and \(e>8/3\). [Integral representation, DLMF 10.32.9](https://dlmf.nist.gov/10.32.E9)

I used arithmetic on intervals of integers scaled by \(10^{30}\), rounding each arithmetic operation outward. For a nonnegative exponent, halve until the upper argument is at most 1. Sum the exponential through degree 24, add upper error \(2/25!\), and repeatedly square to undo the halvings. A reciprocal handles the negative exponent. I bracketed \(k\) by \(1.41421356237309504880\) and \(1.41421356237309504881\), which can be checked by squaring. For \(I_0(ka)\), sum \((a^2/2)^m/(m!)^2\) through \(m=5\). The remaining terms are bounded above by the fifth term divided by 24 because every subsequent ratio is below \(1/25\). I used \(3.14159<\pi<3.14160\) and \(f''(a)=2f(a)+|f'(a)|/a\). [Regular series, DLMF 10.25.2](https://dlmf.nist.gov/10.25.E2)

| Quantity | Outward enclosure |
| --- | ---: |
| \(f(a)\) | \([1.16941234,1.17008310]\) |
| \(|f'(a)|\) | \([3.32696507,3.33296397]\) |
| \(f(1)\) | \([0.23902350,0.23926093]\) |
| \(|f'(1)|\) | \([0.44393743,0.44474804]\) |
| \(f(2)\) | \([0.04236291,0.04242064]\) |
| \(|f'(2)|\) | \([0.06976409,0.06990345]\) |
| \(I_0(ka)\) | \([1.03559068,1.03559069]\) |
| \(\tau\) | \([0.05951090,0.05966569]\) |
| \(\psi(0)\) | \([0.85932354,0.86104706]\) |
| \(f''(a)\) | \([14.86386968,14.88779523]\) |
| \(E_a\) | \([41.28958,41.43085]\) |
| \(4(4\pi/3)E_a/(2\psi(0)^2)\) | \([466.55,470.04]\) |

The last interval encloses the *upper bound formula*. The resulting estimate of the actual norm is \(\|\beta_\psi\|^2<471\).

## Trace class, errors and scope

Let \(B_\psi(A)=\int_{\partial D} A\wedge\beta_\psi\), with all cuts oriented as the boundary of \(D\). On either inner circle use the usual positive polar angle \(\theta_\pm\), with the boundary orientation clockwise. The sphere component of \(\beta_\psi\) there is
\[
 -\frac{\psi(\theta_\pm)Z}{\sqrt2\,\psi(0)}\,dA_{S^2}.
\]
A trace \(v_\pm(\xi)d\theta_\pm\) integrates against it to zero by the zero planar mean. Every closed trace added on any of the four closed interfaces contributes zero by exactness of \(\beta_\psi\) and boundary Stokes. Zero tangential curvature on the outer rim and on the first tube makes those traces closed. Consequently \(B_\psi(A)=0\) for the stated class. This includes the E55 primitives that match both zonal sequences and the constant period. The two inner potentials have the required trace form, the outer longitude is closed on the outer cut, and all three corrections and the seed vanish on the first cut. [E55 traces and supports](../notes/E55_TWO_RIM_EXTENSION.md)

For any compatible trial and its squared global residual \(e^2=\|P^-dA\|_Y^2\), the E51 pole identity gives
\[
 |B_\psi(A)+\pi^2/2|\le\|\beta_\psi\|_{L^2(D)}\,e,\qquad
 B_\psi(A_Y)=-\pi^2/2 .
\]
When \(B_\psi(A)=0\), this gives \(e^2>\pi^4/(4\cdot471)>0.0517\). At the target \(e^2<F_o/44799\), the inequality instead requires \(|B_\psi(A)+\pi^2/2|<\sqrt{471\cdot22/44799}<0.481\), hence \(B_\psi(A)<-4.453\).

For a primitive trace differing by \(\eta_\Gamma\) from this class on each component \(\Gamma\), the same obstruction to the target holds whenever \(\sum_\Gamma\|\eta_\Gamma\|_{L^2(\Gamma)}\|\beta_\psi^\top\|_{L^2(\Gamma)}\le4.45\). Equivalently the error pairing itself may be bounded in absolute value by \(4.45\). If the deviations are measured in tangential curvature instead, put \(\kappa_\Gamma=d_\Gamma\eta_\Gamma\) and use
\[
 B_\psi(A)=\sum_\Gamma\int_\Gamma\kappa_\Gamma\wedge\gamma_\psi^\top .
\]
These are sufficient tolerances, while the signed condition on \(B_\psi(A)\) is necessary at the target. An inner trace with angular dependence can contribute a nonzero moment. For example the component \(u_\pm(\theta_\pm,\xi)d\theta_\pm\) contributes \(+\int u_\pm\psi Z\,d\theta_\pm dA_{S^2}/(\sqrt2\psi(0))\) in the clockwise boundary orientation. Tangential curvature on the outer rim or first tube can also contribute. The bound controls the restored \(L^2\) solve with the prescribed end. The unrestricted native cap comparison requires its own estimate.
