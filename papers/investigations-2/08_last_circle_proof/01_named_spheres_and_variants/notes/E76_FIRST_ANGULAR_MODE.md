# NSV E76 · Degree-one transmission on the two inner rims

29 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. E76 is the bounded analytical packet in
the frozen request at checkout 373588cbba38. The request designates
Sol 6.2/ultra. Actual serving variant and effort were unavailable.
The calculation uses the original coordinate-framed minus sphere, its
reflected puncture and unit pole coefficient \(u_1\), the fixed restored
second cradle at \(s=3/16\), and the product metric and orientation of
the four B18 cuts. [Frozen request](../research-progress/handoffs/REQUEST_E76_E77_INNER_MODE_20261129.md) ·
[B18 cuts](B18_PRODUCT_FACE_TRANSMISSION.md) ·
[B19 normalizations](B19_CURVATURE_MOMENTS_AND_RIMS.md) ·
[B20 tests](B20_AZIMUTHAL_TRANSMISSION.md) ·
[E55 physical extensions](E55_TWO_RIM_EXTENSION.md)

The first cosine mode produces nonzero signed \(L-\tau H\) and \(G\)
readings after refitting the zonal amplitude. With the outer and first-tube
curvature contributions zero, the two scalar amplitudes fit the radial
reading and either angular reading. Their predicted values for the other
angular reading miss the required \(-\pi^2/2\) on opposite sides. The
first cosine mode with spherical factor \(*_S dY_1\) gives full rank for
these three readings. All signs and ranks below follow from strict
inequalities for the modified Bessel functions.

## Oriented traces and their response

Use plane coordinates \((X,V)\), centers \(c_\pm=(\pm1,0)\), radii
\(r_\pm=|q-c_\pm|\) and ordinary counterclockwise angles
\(\theta_\pm=\arg(q-c_\pm)\). The test radius is \(a=17/64\). Each
inner cut has orientation clockwise in its circle followed by the
positive unit sphere orientation. Use \(Y_1=z_3\) on the unit sphere,
\(\lambda=2\) and \(k=\sqrt2\). Put
\[
 f(r)=K_0(kr),\quad f_\pm=f(r_\pm),\quad
 H=f_++f_-,\quad L=\partial_Xf_+-\partial_X f_-,\quad
 d=-f'(2)>0,\quad G=L-d\cosh(kV).
\]
Write \(U_0=U(0)\) for a planar pole value. The functions used as tests
are \(H,F=L-\tau H,G\), with \(\tau\) fixed below. They are even under
\(X\mapsto-X\). Reflection sends \(\theta_+\) to
\(\theta_-=\pi-\theta_+\). The first cosine coefficient on the right
is \(v_+=\cos\theta_+\), and the reflected scalar coefficient on
the left is \(v_-=-\cos\theta_-\).

Take the trial inner traces with the same real amplitudes on both rims,
\[
 A_\pm^\top=(b_0+b_1 v_\pm)Y_1\,d\theta_\pm+
                   b_2v_\pm *_S dY_1 .
\]
The zonal and cosine scalar traces extend with the E55 cutoff
\(\chi(r_\pm)\), using the solid linear harmonic \(Y_1=z_3\).
The polarization extends by the same cutoff and the ambient one-form
\(\iota_{e_3}\iota_z(dz_1\wedge dz_2\wedge dz_3)
=z_2\,dz_1-z_1\,dz_2\), whose spherical restriction is
\(*_S dY_1\). The angular functions and forms are smooth on those
supports because the actual inner rounded and vertical faces satisfy
\(r_\pm\ge1/4\). The E55 support clearances keep both extensions away
from the pole, the two belt charts, the removed first tube, the restored
cradle and the outer cut. They extend by zero on both fillings as in
E55. [E55 cutoffs and all-order rounding](E55_TWO_RIM_EXTENSION.md)

On a circle of polar radius \(r\) enclosing the right hole, write
\(\langle h\rangle=(2\pi)^{-1}\int_0^{2\pi}h\,d\theta_+\). Define
\(m_U=\langle U\rangle|_{r=a}\), \(j_U(r)=\langle U\cos\theta_+\rangle\)
and \(p_U=a j'_U(a)\). The right and left contributions agree by
reflection with the stated coefficients. The B19 test
\(\beta_U=d\xi_U\) has sphere component
\(-UY_1dA_{S^2}/(\sqrt2 U_0)\) and mixed component on a cut
\[
 \frac{(\partial_\theta U)\,d\theta\wedge *_S dY_1
             -a(\partial_rU)\,d\theta\wedge dY_1}
      {\sqrt2\,\lambda U_0}.
\]
For the scalar traces only the sphere component survives the wedge.
For the polarization only the second mixed term survives, with
\((*_S dY_1)\wedge d\theta\wedge dY_1
=d\theta\wedge |dY_1|^2dA_{S^2}\). In both cases the test's negative
sign is canceled by the clockwise orientation. The spherical
integrals are \(\int Y_1^2dA_{S^2}=4\pi/3\) and
\(\int |dY_1|^2dA_{S^2}=\lambda\,4\pi/3\). Thus
\[
 \begin{split}
 B_U^{\mathrm{in}}(A)
  &=C\,\frac{m_Ub_0+j_U(a)b_1+p_U b_2}{U_0},
   \qquad C=\frac{16\pi^2}{3\sqrt2},\\
 B_U(A)
  &= B_U^{\mathrm{in}}(A)+
       \int_{\Gamma_{\mathrm{out}}}d_\Gamma A\wedge \xi_U+
       \int_{\Gamma_{\mathrm{first}}}d_\Gamma A\wedge \xi_U .
 \end{split}
\]
The first line accounts for both inner interfaces. On each closed
cut \(\int A\wedge\beta_U=\int d_\Gamma A\wedge\xi_U\), so each term
is invariant under closed shifts of the trace. The true restored
field has \(B_U(A_Y)=-\pi^2/2\) for each normalized test, with its
own four terms retained. This calculation determines the response
of the stated trial amplitudes. [B19 curvature identity](B19_CURVATURE_MOMENTS_AND_RIMS.md)

For the symmetric traces the normalized radial reading for \(H\)
equals that for each of \(f_+\) and \(f_-\) on the two inner cuts.
Reflection exchanges the tests and the two rim integrals, including
for the polarization. Since \(H_0=2f(1)\), the sum in the test
numerator has the same normalized value. This assertion about the
inner pair leaves first-tube and outer integrals explicit for
nonflat traces.

## Exact circular means and first moments

Let \(I=I_0(ka)\) and \(J(r)=I_1(kr)/k\). For a regular solution of
\((\Delta_{\mathrm{div}}-k^2)U=0\) on a disk about \(c_+\), its zeroth
and first cosine moments at radius \(r\) are
\(U(c_+)I_0(kr)\) and \(\partial_XU(c_+)J(r)\). Angular integration
of the equation gives the two regular modified Bessel equations,
and the Taylor expansion at the center gives the constant and
linear coefficients, respectively. The right singular dipole is
\(f'(r)\cos\theta_+\), with first cosine moment \(f'(r)/2\).
The regular \(X\)-derivatives at \(c_+\) of \(f_-\) and
\(-\partial_X f_-\) are \(f'(2)\) and \(-f''(2)\). The function
\(\cosh(kV)\) has zero first cosine moment at every radius about
\(c_+\). With \(m=m_H=f(a)+f(2)I\) and \(\tau=dI/m\), this gives
\[
 \begin{array}{c|c|c|c|c}
 U & U_0 & m_U & j_U(r) & p_U=a j_U'(a)\\ \hline
 H & 2f(1) & m & -dJ(r) & -daJ'(a)\\
 F & -2f'(1)-\tau H_0 & 0 &
       f'(r)/2-f''(2)J(r)+\tau dJ(r) &
       a[f''(a)/2-f''(2)J'(a)+\tau dJ'(a)]\\
 G & -2f'(1)-d & 0 &
       f'(r)/2-f''(2)J(r) & a[f''(a)/2-f''(2)J'(a)] .
 \end{array}
\]
Here \(m_L=dI\) and \(m_{\cosh(kV)}=I\) give the two zero means
at the actual test radius. The reflected left rim has the same
coefficients. [Modified Bessel equation and normalization, DLMF 10.25](https://dlmf.nist.gov/10.25) ·
[Integral, DLMF 10.32.9](https://dlmf.nist.gov/10.32.E9)

The integral for \(f\) gives \(f>0,\ f'<0,\ f''>0\) and strict
log-convexity by Cauchy–Schwarz. It gives
\(f(a)\ge e^{k(1-a)}f(1)\). The \(I_0\) series gives
\(I\le e^{a^2/2}\), and \(k(1-a)-a^2/2>3/4\) follows from \(k>7/5\).
Since \(e^{3/4}>2\), \(f(a)>2I f(1)\) and hence \(m>I H_0\).
Thus \(F_0-G_0=d(1-IH_0/m)>0\), and \(G_0>0\) since \(-f'\)
decreases. Strict log-convexity gives
\(\tau d<d^2/f(2)<f''(2)\). It follows that
\[
 j_G(a)<j_F(a)<0,\qquad
 \frac{j_G(a)}{G_0}<\frac{j_F(a)}{F_0}<0,\qquad j_H(a)<0 .
\]
For the polarized column \(p_H<0\). The angular integral
\(I_0(t)=\langle e^{t\cos\theta}\rangle\) gives
\(0<I_1'(ka)\le e^{ka}/2\), and the integral for \(f''\) gives
\(f''(a)\ge e^{k(2-a)}f''(2)\). Since \(a<1\) and
\(J'(a)=I_1'(ka)\), \(0<p_G<p_F\).
[Circular integral, DLMF 10.32.1](https://dlmf.nist.gov/10.32.E1) ·
[Derivative, DLMF 10.29.3](https://dlmf.nist.gov/10.29.E3)

## Two scalar amplitudes and the missing direction

Put \(T=-\pi^2/2\), \(\kappa=3\sqrt2/32\), and
\(\rho=(j_G(a)/G_0)/(j_F(a)/F_0)>1\). With both other cut curvatures
zero and \(b_2=0\), the radial and \(F\) equations determine uniquely
\[
 b_1=-\kappa F_0/j_F(a),\qquad
 b_0=(-\kappa H_0-j_H(a)b_1)/m .
\]
They give \(B_G(A)=\rho T<T\). The radial and \(G\) equations
instead take \(b_1=-\kappa G_0/j_G(a)\) and the same radial
refit for \(b_0\), yielding \(B_F(A)=T/\rho>T\).
In each fit the angular amplitude is positive. The exact relation
\(B_G^{\mathrm{in}}=\rho B_F^{\mathrm{in}}\) precludes matching
the two required angular values simultaneously for any \(b_0\).

For arbitrary other cut contributions write \(E_U\) for the sum of
the outer and first-tube terms. The two scalar amplitudes fit all
three totals exactly if and only if
\[
                   E_G-\rho E_F=(1-\rho)T .
\]
When the equation holds, the \(F\) equation fixes \(b_1\) and the
radial one fixes \(b_0\), including the prescribed \(E_H\). The
two individual radial totals also agree when their respective
other-cut contributions agree. An antisymmetric contribution
between them cannot be refitted with the symmetric inner traces.
The combined test \(\beta_G-\rho\beta_F\) gives the residual lower bound
\[
 \|P^-dA\|_{L^2(D)}\,\|\beta_G-\rho\beta_F\|_{L^2(D)}
       \ \ge\ |E_G-\rho E_F-(1-\rho)T|
\]
for this trace class. In particular the flat-other-cut scalar class
has a strictly positive obstruction even after optimizing both
amplitudes. This bound is left in exact form here.

## Polarized real solution

For the three amplitudes use the raw coefficients displayed in the
table. Define \(\mathcal D=j_F(a)p_G-j_G(a)p_F\). The regular
distant-source terms cancel, giving
\[
 \mathcal D=\frac{\tau d a}{2}
             [J(a) f''(a)-J'(a)f'(a)]>0 .
\]
Thus the normalized three-by-three response has positive
determinant \(C^3 m\mathcal D/(H_0 F_0 G_0)\), and requires no
finite Bessel enclosure to decide rank. On the two rims with
the other cuts flat, the unique real amplitudes for all three
readings are
\[
 \begin{split}
 b_1&=\kappa\,(p_FG_0-p_GF_0)/\mathcal D,\\
 b_2&=\kappa\,(j_G(a)F_0-j_F(a)G_0)/\mathcal D,\\
 b_0&=(-\kappa H_0-j_H(a)b_1-p_Hb_2)/m.
 \end{split}
\]
In particular \(b_2<0\). For prescribed nonflat other-cut readings
the rank also solves the three adjusted targets \(T-E_U\).

The higher-degree E55 zonal amplitudes can be kept. The new scalar
traces give zero in degrees \(\ell\ne1\) by spherical orthogonality.
For the polarization the first mixed product has two proportional
zonal differential factors, while the second mixed product
integrates \(\langle dY_1,dY_\ell\rangle\) over the sphere, also
zero for \(\ell\ne1\). The constant ASD period is unchanged by all
three degree-one traces, and the previously fixed E55 closed outer
longitude remains available for that period. The real rank-three
fit decides these prescribed interface pairings on the marked
domain. The full restored residual, trace on the cradle and
signed native energy, ratio and cover are separate measurements.
