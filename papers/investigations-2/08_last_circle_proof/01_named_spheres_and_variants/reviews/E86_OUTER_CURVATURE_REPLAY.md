# NSV E86 · Independent replay of the outer curvature and intermediate cut

29 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded analytical E replay. Dispatch used
GPT-6.2 Sol/ultra. Independent serving telemetry was unavailable.
Base checkout 11a908aed71c3aba96fe299eae1ff10991d3ddf7. E86 is the
canonical ID for the originally issued E82 replay. This reader is distinct
from the E84 and B28 writers. The signed response and annular energy
were reconstructed from the original inputs before reading E84. The
B28 norm comparison was also replayed with a different rational series
cutoff. E57's integral enclosures and B11's \(F_o<22\) are shared inputs.
[Frozen request](../research-progress/handoffs/REQUEST_E80_E83_OUTER_AND_GENUS_20261129.md) ·
[Truncation addendum](../research-progress/handoffs/REQUEST_E82_ADDITIONAL_TRUNCATION_20261129.md) ·
[ID crosswalk](../research-progress/handoffs/CROSSWALK_OUTER_GENUS_E84_E87_20261129.md)

The five degree-one amplitudes give rank four on \(H,F,G,\psi\).
The same traces cannot match every degree-one test on the original
domain. The annular cost has an exact positive Dirichlet infimum for
nonzero outer data. A separate intermediate-cut estimate gives
\(e^2>\pi^4/33600>0.00289\) when the first and intermediate signed
contributions sum to zero and both inner tangential curvature traces
have angular order at most one. This estimate exceeds the required
restored-field tolerance.

## Marking and sign

Work on the original outward smooth Riemannian minus specimen \(M\)
with the two ordered coordinate framings, reflected radius-\(1/16\)
puncture, prescribed pole and signed unit coefficient \(u_1\), and
exact corrected end. Write \(Y_{\rm rest}\) for the background with
only the second cradle restored at \(o=3/16\).
Use \(q=(X,V)\), \(c_\pm=(\pm1,0)\), \(a=17/64\), \(b=209/100\),
\(R=255/64\). The planar radius-\(R\) disk with both radius-\(a\)
holes, times \(S^2\) with the first tube removed, is the B18 domain \(D\).
Use \(a_P\wedge a_S>0\) for the orientation, with \(a_P=dX\wedge dV\)
and \(a_S\) the positive sphere area. The outer circle is
counterclockwise and the inner circles clockwise, each followed by
the sphere orientation. The first cut has orientation opposite the
first filling. Put \(Z=z_3\), \(k=\sqrt2\), and
\(\omega_\pm=(a_P\pm a_S)/\sqrt2\).
[B18](../notes/B18_PRODUCT_FACE_TRANSMISSION.md) ·
[Original construction](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) ·
[Atlas and inversion](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

For a real \(\Delta_{\rm div}U=2U\) smooth near the retained face
and \(U_0=U(0)\ne0\), set
\[
 \xi_U=(Z*_P dU+U*_S dZ)/(2\sqrt2 U_0),\qquad \beta_U=d\xi_U .
\]
The diagonal term is \(UZ\omega_-/U_0\). In a positive coframe aligned
with the two gradients, the mixed term
\((dU\wedge*_S dZ-*_P dU\wedge dZ)/(2\sqrt2 U_0)\) lies along
\(e^{14}-e^{23}\). Thus \(\beta_U\) is physically ASD with
\(\beta_U(p)=u_1\). The signed pole constant is \(T=-\pi^2/2\):
the small sphere oriented out of the pole ball gives \(T\), and
\(d(A\wedge\beta_U)=-\langle P^-dA,\beta_U\rangle dV_4\).
For \(S=D\) or a smaller retained product region containing the pole
and with the same residue, it follows that
\[
 T-\sum_{\Gamma\subset\partial S}\int_\Gamma j^*dA\wedge\xi_U
   =\int_S\langle P^-dA,\beta_U\rangle dV_4 .
\]
Each cut integral also equals \(\int_\Gamma j^*A\wedge\beta_U\)
by Stokes. The compact and blown-up metrics give the same two-form
projection and squared energy. Omitting \(U_0\) in the definitions
defines the raw linear version for any \(U\) in this class, with target
\(TU_0\), including zero when \(U_0=0\).
[B19](../notes/B19_CURVATURE_MOMENTS_AND_RIMS.md)

## Rank and the full family of tests

On a counterclockwise outer circle \(r=\text{constant}\), let the
trace be \(uZ\,d\theta+v*_S dZ\) and \(m_U(r)\) be the circular mean
of \(U\). The scalar polarization wedges with
\(-UZ\,a_S/(\sqrt2 U_0)\). The spherical polarization wedges with
\(-rU_r d\theta\wedge dZ/(2\sqrt2 U_0)\), using
\((*_S dZ)\wedge d\theta\wedge dZ=|dZ|^2d\theta\wedge a_S\).
The respective sphere integrals of \(Z^2,|dZ|^2\) are \(4\pi/3,8\pi/3\).
Consequently
\[
 B_U^{\rm out}=-\frac{8\pi^2}{3\sqrt2}
                \frac{u\,m_U(r)+v r\,m_U'(r)}{U_0}.
\]
At the two inner circles the clockwise sign reverses this sign.
In the E76 reflected trace class, the even tests then have total
inner response \(16\pi^2(m_U^{\rm in}b_0+j_U b_1+p_U b_2)/
(3\sqrt2 U_0)\), where the entries are the right-circle mean, cosine
mean and radius times the latter's derivative.
[E76](../notes/E76_FIRST_ANGULAR_MODE.md)

Write \(f(r)=K_0(kr)\), \(i(r)=I_0(kr)\), \(d=-f'(2)\),
\(H=f_++f_-\), \(L=\partial_Xf_+-\partial_Xf_-\),
\(F=L-\tau H\) and \(G=L-d\cosh(kV)\). The circular average of
\(f(|q-c|)\) for \(r>|c|\) is \(I_0(k|c|)f(r)\), since it solves
the regular radial equation in \(c\) with value \(f(r)\) at zero.
Source derivatives are negatives of the corresponding first
derivatives in \(q\). For a half difference of second derivatives
about \((\pm1,0)\), applying the source operator to the
circle representation of \(I_0(k|c|)\) multiplies its integrand
by \((k^2/2)\cos(2\theta)\), giving \(I_2(k)\) per source.
This gives the outer mean table.

| Test | Coefficient of \(f(r)\) | Coefficient of \(i(r)\) |
| --- | --- | --- |
| \(H\) | \(2I_0(k)\) | \(0\) |
| \(F\) | \(-2[kI_1(k)+\tau I_0(k)]\) | \(0\) |
| \(G\) | \(-2kI_1(k)\) | \(-d\) |
| \(\psi\) | \(2I_2(k)\) | \(C_X+C_V\) |

For E79's quadrupole put \(B=f-f'/r\) and
\(Q_\pm=B(r_\pm)\cos(2\theta_\pm)
=(\partial_X^2-\partial_V^2)f_\pm/2\).
Then \(B'=f'-2B/r<0\) by the radial equation. Set
\[
 C_X=-B'(2)/(k\sinh k),\qquad C_V=-B(2)-C_X\cosh k,\qquad
 \psi=Q_++Q_-+C_X\cosh(kX)+C_V\cosh(kV).
\]
The regular sum near \(c_+\) has value \(B(2)+C_X\cosh k+C_V=0\),
\(X\)-derivative \(B'(2)+k C_X\sinh k=0\), and zero
\(V\)-derivative by parity. Reflection gives the same at \(c_-\).
The regular radial equations for Fourier orders zero and one are
determined by the value and first derivative at the center,
respectively. Those Fourier modes and their radial derivatives
vanish at both cuts. The singular term is itself pure order two.
On the cuts \(j^*\xi_\psi\) is built from
\(Z a\partial_{r_\pm}\psi\,d\theta_\pm\) and \(\psi *_S dZ\).
Thus \(\psi\) kills all intrinsic inner curvature of planar
angular order \(|m|\le1\), with arbitrary spherical dependence.
[E79 quadrupole](E79_FINITE_ANGULAR_REPLAY.md#quantitative-test-at-angular-order-one) ·
[DLMF Bessel integrals](https://dlmf.nist.gov/10.32#i)

For the inner block, \(m_H^{\rm in}=m=f(a)+f(2)I_0(ka)>0\),
and \(m_F^{\rm in}=m_G^{\rm in}=0\) with \(\tau=dI_0(ka)/m\).
Set \(J(r)=I_1(kr)/k\). The regular other-center dipole gives
\(j_G=f'/2-f''(2)J\) while \(j_F=j_G+\tau dJ\). It follows that
\[
 j_F(a)p_G-j_G(a)p_F
   =\frac{\tau d a}{2}\,[J(a) f''(a)-J'(a) f'(a)]>0.
\]
The pole values for \(H,F,G\) are positive, using the E76 comparison
\(f(a)/f(1)\ge e^{k(1-a)}>2e^{a^2/2}\ge2I_0(ka)\) for \(F_0>G_0\).
Thus the inner block on \(H,F,G\) is invertible. The fourth inner row
vanishes, and the fourth outer row is nonzero: \(I_2(k)>0\) and
\(f,i>0\), \(f'<0<i'\) give independent value-and-derivative vectors
at \(R\). Rank four follows. Choose the outer pair on the affine
line for the quadrupole reading and refit the three inner values
uniquely. The two individual radial readings for \(f_\pm\) also
agree with the normalized \(H\) reading by symmetry.

To test the full family use \(e^{k(X\cos\gamma+V\sin\gamma)}\),
with \(x=\cos\gamma\). The outer mean is \(i(r)\) independent of
\(\gamma\). Apart from the common factor \(8\pi^2/(3\sqrt2)\),
the inner response is \(e^{kx}(A+Dx)+e^{-kx}(A-Dx)\), where
\(A=b_0 I_0(ka)\) and \(D=b_1 I_1(ka)+b_2ak I_1'(ka)\).
The signs use the reflected first cosine on the left.
If this equals a constant for \(x\in[-1,1]\), analyticity extends
the equality to the real line. Divide by \(e^{kx}\) at
\(x\to+\infty\) to force \(A=D=0\). The inner \(H\) response then
vanishes: its local singular monopole is multiplied by \(b_0=0\),
and the distant regular moments lie in the canceled combinations.
Let \(\mathcal L\) be the unnormalized outer radial functional.
Matching the directional family and \(H\) would give
\(\mathcal L(i)=T\) and \(\mathcal L(f)=Tf(1)/I_0(k)\).
The quadrupole equation would require
\(B(1)=I_2(k)f(1)/I_0(k)\), since \(\psi(0)=2B(1)+C_X+C_V\).
But \(B(1)>f(1)>0\) and \(I_2(k)<I_0(k)\) by the
\(\cos(2\theta)\) factor in the circular integral.
This exact obstruction uses the symmetric E76 inner amplitudes,
the two axisymmetric outer polarizations and a flat first cut.
The directional tests alone can be fitted by the outer channel.
[E79 directional waves](E79_FINITE_ANGULAR_REPLAY.md#directional-tests-on-the-actual-cuts) ·
[DLMF integer-order integral](https://dlmf.nist.gov/10.32.E3)

Both degree-one polarizations have zero constant spherical period.
The separate constant longitude at outer value \(1/(8\sqrt2)\)
times \(d\theta\) gives \(T\) against \(\omega_-\) and pairs to zero
with all exact tests by closedness on the cut. Spherical orthogonality
of functions and of their derivatives preserves the higher-degree
two-center B19 zonal readings when combined with the E55 traces.
[E52](../notes/E52_OUTER_RIM_MODE.md) · [E55](../notes/E55_TWO_RIM_EXTENSION.md)

## Annular energy and physical extension

Take smooth real profiles \(u,v\) on \(b\le r\le R\) with both zero
near \(b\). In the positive coframe \(e^1=dr,e^2=r\,d\theta\) with
\(dZ=|dZ|e^3\), the two ASD coefficients of \(dA\) are
\(Z(u'/r+2v)/\sqrt2\) and \(|dZ|(v'+u/r)/\sqrt2\),
along \((e^{12}-e^{34})/\sqrt2\) and
\((e^{14}-e^{23})/\sqrt2\), respectively. Thus with
\(\kappa=4\pi^2/3\) the cost is
\[
 E_{\mathcal A}(u,v)=\kappa\int_b^R
        r[(u'/r+2v)^2+2(v'+u/r)^2]\,dr .
\]
The cross integrand after expansion is \(4(uv)'\),
giving \(4u_Rv_R\) inside the factor \(\kappa\). Let \(s,t\) solve
\((s'/r)'=2s/r\), \((rt')'=2rt\) with both zero at \(b\) and
one at \(R\). These are the regular Dirichlet solutions built from
\(rI_1(kr),rK_1(kr)\) and \(I_0(kr),K_0(kr)\), respectively.
Write \(x=(u_R,v_R)\). Green's identity applied to
\(u-u_Rs,v-v_Rt\) gives the exact infimum
\[
 \inf E_{\mathcal A}=\kappa x^{\mathsf T}Mx,\qquad
 M=\begin{pmatrix}s'(R)/R&2\\2&2Rt'(R)\end{pmatrix}.
\]
The two remainder energies are nonnegative. The matrix is positive
definite because zero cost for the relaxed minimizer would solve
\(u'=-2rv,\ v'=-u/r\) with both initial values zero at \(b>0\).
The smooth-start infimum is sharp. Flattening the relaxed profiles
to their endpoint values over layers of width \(\varepsilon\)
changes them by \(O(\varepsilon)\) with bounded derivative error
on the layers, hence tends to zero in \(H^1\). With
\(\ell^{\mathsf T}x=B_\psi^{\rm out}\), the sharp cost at
\(\ell^{\mathsf T}x=T\) is \(\kappa T^2/(\ell^{\mathsf T}M^{-1}\ell)\),
by Cauchy–Schwarz in the positive \(M\) inner product. Constant
longitude and other spherical degrees are orthogonal on the annulus.
The constant channel also has squared cost at least
\(8\pi^2 c(R)^2/(R^2-b^2)\) for trace \(c(R)d\theta\), by
weighted Cauchy–Schwarz on its energy \(4\pi^2\int_b^R(c')^2/r\).

The annulus stays in the exact product: both enlarged attaching
charts lie in \(|q|\le2+5/64<b\), and the outer rounding starts at
\(4-1/128>R\). The outer modes extend through the physical rounding
and vertical face by restricting the smooth ambient expression
\[
 \widetilde u(|q|) z_3\,d\arg q+
 \widetilde v(|q|)(z_2\,dz_1-z_1\,dz_2).
\]
The Cartesian term equals \(*_S dZ\) on \(S^2\) and is smooth at
the center of the vertical ball. The angular term is smooth on the
support, since \(r>0\) there. Continuing the profiles to constants
beyond \(R\) gives vertical curvature
\(u_R dz_3\wedge d\theta-2v_R dz_1\wedge dz_2\), generally nonzero.
The outer and inner additions vanish near both chart seams and
extend by zero through both original caps and through the common
first cap and restored second cradle on \(Y_{\rm rest}\). They
preserve the B11 exact end and the reflected puncture. The annular
part supplied by these profiles is a global lower bound on these
assemblies, since the B11 and E55/E76 inner contributions are
disjoint from it and the separate spherical degrees are orthogonal.
The nonproduct pieces and the portion beyond \(R\) enter any global
upper bound.
[E52 clearance](../notes/E52_OUTER_RIM_MODE.md#geometry-sign-and-cost) ·
[CERT attachment](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) ·
[Atlas rounding](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#3-exterior-faces-and-rounded-charts)

## Intermediate-cut estimate

Set \(D_b=D\cap\{|q|\le b\}\). The entire first cut fits inside
\(b\) by the chart bound. With its original sign and the new
counterclockwise cut, let \(J_1,J_b\) denote the corresponding
\(\xi_\psi\) curvature readings. Retaining the original pole and
using the inner annihilation gives, for every admissible trial
with inner orders \(|m|\le1\),
\[
 |J_b(A)+J_1(A)+\pi^2/2|\le\|\beta_\psi\|_{D_b}e,\qquad
 e=\|P^-dA\|_{Y_{\rm rest}} .
\]
The order condition is in the planar circle angle, so it allows
arbitrary spherical dependence at those orders. In particular it
includes the E55 higher zonal degrees.

For \(E_U(w)=\int_U(w^2+|\nabla w|^2/2)\), spherical integration
and enlargement past the first tube give
\(\|\beta_\psi\|_{D_b}^2\le4\pi E_{U_b}(\psi)/(3\psi(0)^2)\),
where \(U_b\) is the disk with both holes removed.
Green's identity with the exterior inward radial normal gives
\(E_{r\ge a}(Q_\pm)=\pi a B(a)[-B'(a)]/2\). Exponential decay
eliminates the boundary term at infinity. Using E57's rational
endpoints for \(f,-f'\) at \(a,1,2\), I verified
\(E_{r\ge a}(Q_\pm)<612\), \(\psi(0)>153/125\) and
\(|C_X|+|C_V|<1/4\) by exact rational arithmetic.
For the hyperbolic functions the positive hyperbolic sine series through
degree nine at \(1.4142\) gives \(\sinh k>1.934\).
The hyperbolic cosine series through degree ten at \(1.4143\), plus its
degree-twelve term divided by \(1-1.4143^2/(13\cdot14)\), gives
\(\cosh k<2.18\). The integral quadrature remains an inherited input.
[E57 outward enclosures](E57_DIPOLE_REPLAY.md#numerical-enclosure)

For either entire term, its disk energy is the integral of
\(\cosh(2kX)\) after rotation if needed. Expanding the positive
even powers, averaging over the angle and integrating the radius
gives, with \(x=2b^2\),
\[
 E_{|q|\le b}(\cosh(kX))=\pi b^2\sum_{j\ge0}
                  \frac{x^j}{j!(j+1)!}.
\]
Let \(t_j=x^j/[j!(j+1)!]\). The sum through \(j=12\) plus
\(t_{13}/[1-x/(14\cdot15)]\) bounds the positive series since all
subsequent ratios are at most \(x/(14\cdot15)<1\).
With \(\pi<22/7\) this gives energy \(<263<18^2\).
The triangle inequality for \(E^{1/2}\) gives
\[
 \|\beta_\psi\|_{D_b}^2
  <\frac{4(22/7)}{3(153/125)^2}(50+18/4)^2<8308<8400 .
\]
I checked these inequalities using exact rational fractions and
also ran B28's order-30 checker.
[B28](../notes/B28_INTERMEDIATE_CURVATURE_BARRIER.md) ·
[Exact checker](../numerics/b28_intermediate_bound.py)

The rational lower bound \(p_0=3.14159<\pi\) gives
\(p_0^4/33600>289/100000>22/44799\). Thus \(J_b+J_1=0\)
forces \(e^2>\pi^4/33600>0.00289\).
In the separated E84 trial the outer correction is zero near
\(b\), the first cut is flat, and the other contributions have
zero \(\psi\) reading at \(b\). This floor remains valid for
arbitrary outer amplitudes and profiles, and their disjoint
annular cost adds to it. More generally, under the inner order
restriction and \(e^2<F_o/44799\), one must have
\[
 J_b(A)+J_1(A)<-\pi^2/2+\sqrt{8400\cdot22/44799}<-2.9 .
\]
Indeed \(p_0^2/2-29/10>0\) and its square exceeds \(8400\cdot22/44799\).
For the true restored field the exact equation is
\(J_{\rm in}+J_b+J_1=-\pi^2/2\), with its actual higher-angular
inner curvature retained in \(J_{\rm in}\).
[B11 flux ceiling](../notes/B11_WIDER_PHYSICAL_FACE.md)

## Comparison and evidence scope

No mathematical discrepancy was found. The frozen E84 sign,
rank, full-family contradiction, Dirichlet and dual lower bounds,
and smooth physical extension agree with the reconstruction.
B28 sharpens the E84 subdomain estimate using the same test and
cut. The rank-four fit supplies the four stated readings, and the
trial based on B11 with just these additions has zero cradle trace.
The complete global residual upper bound, true cradle trace,
native filling infimum and its ratio to \(F_o\), signed native shell
samples, finite-net allowance, and common-\(u_1\) 223-piece cover
remain open. No smooth recognition, mark transport, signed genus
saving, or conclusion for the distinct opposite prism framings
at orders 11 and 17 follows. This is a non-author internal
reconstruction using shared inputs and no external specialist or
Lean verification.
[E84 frozen derivation](../notes/E84_OUTER_CURVATURE_RESPONSE.md) ·
[E84 return](../research-progress/handoffs/RETURN_E84_20261129.md)
