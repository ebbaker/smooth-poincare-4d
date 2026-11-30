# NSV E98 · Independent latitude cutoff and full residual accounting

29 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. GPT-6.2 Sol/ultra dispatch. Independent
serving telemetry was unavailable. Input checkout
e6c4d628cb148247432b0b9ee0932d7398b1365f. The following geometry,
signed response, source lower bound and global upper formula were
reconstructed before reading E96. Original charts, B11's pole
primitive and end bound, E46's source bound and E57/E79/E92's
quadrupole enclosures are shared inputs.
[Frozen request](../research-progress/handoffs/REQUEST_E96_E99_LATITUDE_AND_ALIGNMENT_20261129.md) ·
[B33 decision](../brainstorm/notes/B33_B34_LATITUDE_CUTOFF_AND_TUBE_ALIGNMENT_20261129.md)

For this gate and \(a=1/100\), the signed response can cross the
necessary threshold. The global residual is finite and its square is
strictly greater than \(3/2000>22/44799\) for every \(c\).
The trial's trace on the restored cradle is zero. Its data therefore
give an error enclosure around zero for the two native comparison
norms, with no decision of the true native ratio.

## Actual gate, cuts and source

Keep the original outward oriented smooth Riemannian minus specimen
with the second cradle alone restored at \(o=3/16\). Use both
coordinate framings, the reflected radius-\(1/16\) puncture, original
unit residue \(u_1\) and exact corrected end. In product coordinates
write \(q=(X,V)\), \(r=|q|\), \(\alpha=\arg q\) and
\(Z=z_3=\cos\phi\). The ambient polynomials are
\[
 P=Z(X\,dV-V\,dX),\qquad S=z_2dz_1-z_1dz_2 .
\]
The sphere restriction of \(S\) is \(*_S dZ=-\sin^2\phi\,d\vartheta\).
Write \(C=\chi g(Z)(aP+cS)\) for the addition to the B11 seed,
with \(g(Z)=H(3Z-1)\), \(\chi=H(16\rho-1)\) in the normal chart,
and \(\rho^2=r^2+\phi^2\). Extend \(\chi\) by one outside that
chart. It vanishes at \(\rho\le1/16\) and is one at
\(\rho\ge1/8\). Use \(H(8(\tau-3/4))\) times the ambient expression
pulled back by \(\Phi_1(t,\tau n)\) in the first cap, extended by
zero at \(\tau\le3/4\). The cutoff is one near its actual seam.
On the rounded and vertical faces and on the restored second
cradle use the same ambient formula. This gives a smooth correction
that vanishes on the entire prescribed end.
[E90 extension](../notes/E90_POLYNOMIAL_TRANSMISSION.md#smooth-global-primitive-and-the-four-actual-cuts) ·
[Atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

The gate has \(g=0\) for \(Z\le1/3\) and \(g=1\) for \(Z\ge2/3\).
On the E46 source annulus, \(\phi\le69/100\) gives
\(Z\ge1-\phi^2/2>2/3\). On the old source-free E94 belt,
\(\phi\ge5/4\), and the cosine upper Taylor polynomial at \(5/4\)
gives \(Z<1/3\). On the entire restored second cradle and a
neighborhood of its cut, \(\phi\ge2\pi/3-5/64>\pi/2\),
so the correction and the seed are zero. These support statements
use the actual enlarged charts, with \(\phi_i=\pi/3,2\pi/3\).
On either inner cut of radius \(h=17/64\), \(|q|\ge47/64\)
so the seed is zero, \(\chi=1\), and the trace is
\[
 g(Z)\big[aZ(h^2\pm h\cos\theta_\pm)\,d\theta_\pm+c*_S dZ\big].
\]
Its tangential curvature has intrinsic planar Fourier order at most
one and the E79 quadrupole kills it. Multiplication by this latitude
gate preserves that order and changes the actual spherical
profile.
[E94 latitude regions](../notes/E94_LATITUDE_PROFILE_BARRIER.md) ·
[B28 test](../notes/B28_INTERMEDIATE_CURVATURE_BARRIER.md) ·
[Exact \(\Phi_i\) maps](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications)

Use the positive orthonormal product coframe
\((dr,r\,d\alpha,d\phi,\sin\phi\,d\vartheta)\), and
\(\omega_-=(e^{12}-e^{34})/\sqrt2,\ \xi=(e^{14}-e^{23})/\sqrt2\).
Set \(G(Z)=Zg(Z)\), \(K(Z)=g'(Z)(1-Z^2)-2Zg(Z)\), with derivatives
in the scalar argument \(Z\). Then \(d(gS)=K\,e^{34}\) and
\(d(gP)=2G\,e^{12}+r\sin\phi\,G'\,e^{23}\).
Where \(\chi=1\), the ASD projection is
\[
 P^-dC=\frac{2aG-cK}{\sqrt2}\omega_-
                  -\frac{ar\sin\phi\,G'}{\sqrt2}\,\xi .
\]
On the source, \(\chi=1\), \(g=1\), and \(G'=1\).
The scalar seed component satisfies
\(\langle P^-dA^0,\xi\rangle<-3697r\phi/12000\) off the axes by
the E46 expression for the B11 cutoff. The additional coefficient
\(-ar\sin\phi/\sqrt2\) has the same sign and \(c\) contributes
only to the diagonal component. Thus the global squared residual
exceeds the E46 \(3/2000\) lower bound. This argument fixes
\(a=1/100>0\) and the B11 source. It is independent of cap cost
and of the signed witness choice of \(c\).
[E46 source and sign](E46_SOURCE_POLARIZATION_REPLAY.md)

## Signed intermediate and first-tube readings

Use the original normalized E79 exact test \(\beta_\psi=d\xi_\psi\)
with \(\psi_0=\psi(0)>0\) and \(\beta_\psi(p)=u_1\). On
\(r=b=209/100\) write \(m_\psi(r)\) for the planar circular mean.
On the counterclockwise cut, pairing the primitive with the test
gives
\[
 J_b(a,c)=-\frac{2\pi}{\sqrt2\psi_0}
       \left[ab^2m_\psi(b)\int_{S^2}gZ^2dA_S
       +\frac{cbm_\psi'(b)}{2}\int_{S^2}g(1-Z^2)dA_S\right].
\]
The minus sign in the scalar term comes from the sphere part of
\(\beta_\psi\). The spherical term uses the mixed component
\(-b\,\partial_r\psi\,d\alpha\wedge dZ/(2\sqrt2\psi_0)\).
On the closed cut, this primitive pairing equals the curvature
pairing against \(\xi_\psi\). The required circular mean is
\[
 m_\psi(r)=2 I_2(k)K_0(kr)+(C_X+C_V)I_0(kr),\qquad k=\sqrt2 .
\]
Here \(C_X,C_V\) are the E79 entire correction coefficients. The
mean follows by differentiating twice the translated monopole's
circular mean in its source coordinates.
[E79 normalization](E79_FINITE_ANGULAR_REPLAY.md#quantitative-test-at-angular-order-one) ·
[Radial mean replay](E86_OUTER_CURVATURE_REPLAY.md#rank-and-the-full-family-of-tests)

For the original first cut, let \(W^{\rm prod}_{1,o}\) be the
auxiliary product solid parameterized by the exact chart
\(\Phi_1(t,w)\), \(|w|\le19/16\). Put \(\epsilon=1/16\), so
\(q=c_1(t)+\epsilon(w_1,w_2)\), \(\phi=\pi/3+\epsilon w_3\).
Its product volume measure for positive integrals is
\(2\pi\epsilon^3\sin\phi\,dt\,d^3w\).
The actual boundary from the retained product domain is
\(-dt\wedge dA_n\) in the outward radial tube model. Since
\(dC\wedge\beta_\psi=-\langle P^-dC,\beta_\psi\rangle dV\),
Stokes gives
\[
 J_1(a,c)=\frac{1}{\psi_0}\int_{W^{\rm prod}_{1,o}}\!
 \left[\frac{(2aG-cK)Z\psi}{\sqrt2}
       +\frac{a\sin^2\phi\,G'}{2\sqrt2}\,q\cdot\nabla\psi\right] dV .
\]
The test's relevant components are \(Z\psi/\psi_0\) and
\(-\sin\phi\,\partial_r\psi/(2\psi_0)\).
This use of the solid fixes the first-cut reading, independently
of the actual interior metric. The energy estimate below uses
the actual first cap and its transition.
[First-cut sign and measure](E92_POLYNOMIAL_REPLAY.md#signed-response-at-the-actual-cuts)

For an independent sign bound, put \(B(r)=K_0(kr)-f'(r)/r\)
where \(f(r)=K_0(kr)\). E57 gives \(B(2)>77/1000\) and
\(-B'(2)>147/1000\) using \(-B'= -f'+2B/r\). Since
\(k<3/2\), \(\sinh k<2\) by E79's \(\cosh k<2.18\), and
\(\cosh k-1>1\), one obtains
\[
 -(C_X+C_V)=B(2)+\frac{-B'(2)}{k\sinh k}(\cosh k-1)>126/1000.
\]
Also \(kI_1(kb)\ge b+b^3/4+b^5/48>14/3\). Both terms of
\(m_\psi'(b)\) are negative. The half integral of \(g(1-Z^2)\)
is at least \(8\pi/81>3/10\), from its subinterval \(Z\ge2/3\).
The prefactor is \(>29/10\) using \(\psi_0<7/5\). Thus
\(J_b(0,1)>1\).

The independent E92 estimates on the same chart give
\(|\psi|<12\), \(|\nabla\psi|<46\), \(\psi_0>153/125\),
\(|q|<21/10\), and tube volume \(<11/1000\).
Also \(0<Z<3/5\) there, by \(|Z-1/2|\le19/256\).
The step derivative bound below gives \(|g'|\le15\),
\(|K|\le17\), and \(|G'|\le10\) on this tube.
Their product in the first-cut integral gives
\(|J_1(0,1)|<4/5\). The same integral and the outer bound
\(-5/4<m_\psi(b)<0\) give
\(|J_b(1/100,0)+J_1(1/100,0)|<1\).
For the upper bound in the \(c\) direction use
\(|C_X+C_V|<1/4\), \(I_1(kb)<4\), \(I_2(k)<3/10\),
\(-f'(b)<7/100\), and \(\int g(1-Z^2)/2\le4\pi/3\).
The common \(c\) slope consequently lies in \((1/5,56)\).
These give an exact interval criterion for a signed choice of
\(c\), with no sampled tube integration.
[E57 enclosures](E57_DIPOLE_REPLAY.md#numerical-enclosure) ·
[E92 tube bounds](E92_POLYNOMIAL_REPLAY.md#certified-interval-for-one-coefficient-pair) ·
[Rational checks](../numerics/e98_latitude_bounds.py)

## Full upper bound on the original Riemannian metric

For clarity, all energy comparisons here are in the compact
metric. In four dimensions the Hodge star and integrated norm
of two-forms are invariant under the prescribed conformal factor.
The \(H\) of CERT E06 satisfies \(0\le H'\le5\). On \([1/4,1/2]\),
differentiate its logistic form. The factor \(p/(1+p)^2\)
is at most \(1/4\), and the remaining sum of reciprocal squares
is at most 20. On \(0<x\le1/4\), put \(y=1/x\ge4\).
The derivative is bounded by \(e^{4/3}(y^2+16/9)e^{-y}\),
decreasing for \(y\ge4\), and its value at 4 is
\((160/9)e^{-8/3}<5\). Reflection gives the other half.
Thus \(|dg|\le15\) in the ambient Euclidean metric.
In longitude \(\vartheta=2\pi t\), the actual seven-slot path
has \(|dc_1/d\vartheta|\le35\) by the unit-generator speed
and the \(7H'\) factor, including the flat slot joins.
[CERT paths and step](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md#fourteen-strands-in-the-attaching-boundary)

Put \(M_1=4|a|+|c|\), \(M_2=66|a|+17|c|\).
On the ambient compact model the Euclidean norms of
\(g(aP+cS)\) and its derivative are bounded by \(M_1\) and
\(M_2\), respectively. In fact \(|q|\le4\), \(|z|\le1\) give
\(|P|\le4,\ |S|\le1,\ |dP|\le6,\ |dS|\le2\).
Induced-metric restriction preserves these upper bounds.

- The unchanged sphere face has volume less than \(64\pi^2<640\).
  The restored second cradle uses the same \(g_0\) and its
  correction vanishes. The three vertical faces have total
  volume at most \(12\pi^2<120\) using the actual circles of
  radii \(4,1/4,1/4\) and the unit Cartesian three-ball.
  On a rounded face the distance graph \((B,D)\) is monotone
  through a square of side \(\delta=1/128\). Its arc length is
  at most \(2\delta\). The tangent circle scale is at most its
  maximum planar radius and the sphere area scale is
  \((1-D)^2\le1\). Summing over circles with maximum radii
  summing to less than 5 gives rounded volume less than
  \(8\pi^2(2\delta)5<7\). The product, rounding and vertical
  correction energy away from the pole shell and first metric
  transition is therefore at most \(800M_2^2\).
- The pole shell lies in unchanged product, where \(|d\rho|=1\)
  and \(|d\chi|\le80\). The compact volume is at most the flat
  normal radius-\(1/8\) ball volume, below 1. The correction
  cost there is at most \((M_2+80M_1)^2\).
- For the first exterior collar \(0\le s\le1/8\), let
  \(g_*=ds^2+d\vartheta^2+g_{S^2}\).
  For a vector write \(p=nv_s+(1+s)v_n\).
  The pulled-back product metric evaluates as
  \(g_0(v,v)=|\epsilon p+(\dot c_1,0)v_\vartheta|^2+
  \sin^2\phi\,v_\vartheta^2\).
  Here \(1+s\le9/8\), \(|\dot c_1|\le35\), and
  \(\sin\phi>1/2\). Thus \(g_0\le1600g_*\). Conversely
  \(|v_\vartheta|\le2\sqrt{g_0(v,v)}\) and
  \(|p|\le16(1+2\cdot35)\sqrt{g_0(v,v)}\).
  Since \(|p|^2=v_s^2+(1+s)^2|v_n|^2\), this gives
  \(1200^{-2}g_*\le g_0\).
  The collar model \(g_1\) satisfies \(g_*/4\le g_1\le4g_*\)
  from \(1/2<\sinh(1-s)<2\). In particular \(g_1\ge g_0/6400\).
  The actual positive tensor blend then satisfies
  \(g\ge g_0/6400\) and \(g\le1600g_*\).
  Its corrected two-form norm is at most \(6400M_2\)
  and \(dV_g\le1600^2dV_*\). The reference collar volume is
  at most \(\pi^2<10\), so the cost is at most
  \(10\cdot1600^2(6400M_2)^2\).
- On the first cap support \(3/4\le\tau\le1\), the actual
  connection is zero and the warp is exactly \(\sinh(2-\tau)\).
  Its bounds 1 and 3 give \(g_*\le g\le9g_*\). The ambient
  chart continuation has operator norm below 40 by the same
  longitude speed bound, now with \(\tau\le1\).
  Its pulled-back gated polynomial has one-form norm at most
  \(40M_1\) and two-form derivative norm at most \(1600M_2\).
  The radial cap cutoff has derivative bounded by 40, giving
  \(1600(M_2+M_1)\) for the full derivative in \(g_*\).
  The reference volume is at most \(2\pi^2<20\), and
  \(dV_g\le81dV_*\). The cap cost is thus at most
  \(20\cdot81[1600(M_2+M_1)]^2\). Off this part the cap
  correction is zero, including the disk center and the
  region with nonzero connection.

The sum of the four bounds is \(U_C\). It bounds the squared ASD
correction norm because the squared full norm bounds its ASD part.
The sum uses a nonnegative overcount at possible common edges.
B11 gives \(\|P^-dA^0\|^2<22\) on the whole restored manifold
including its corrected tail. The correction is zero there, so
the infinite end contribution is the unchanged B11 tail, below
\(1.54\,10^{-8}\). Including the cross term by Cauchy–Schwarz
gives the finite explicit upper
\[
 e^2\le\big(\|P^-dA^0\|+\|P^-dC\|\big)^2<44+2U_C .
\]
This bounds the physical whole trial without treating the
first cap as a product solid. The separate source estimate
is decisive at the required tolerance.
[Actual connection and tensor blend](../../../../investigations-1/07_positive_subcritical_entry/notes/MARKED_CONNECTION_ASSEMBLY.md#one-whole-smooth-trial) ·
[Atlas volume charts](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#3-exterior-faces-and-rounded-charts) ·
[B11 end and residual](../notes/B11_WIDER_PHYSICAL_FACE.md)

Since the trial vanishes on \(W_o\), its center is zero in both
trace seminorms and its collar ASD cost is zero. For the actual
restored trace \(\alpha\), B10 gives
\(\sqrt{F_o}\le e\) and \(N_U([\alpha])\le274000e\).
These are the energy-norm error inequalities for this actual
center. The coarse new upper and inherited positive \(F_o<22\)
give no strict ratio decision for the true trace. Signed samples
and the full common-\(u_1\) cover remain separate.
[B10 same-trace estimate](../notes/B10_COLLAR_CURRENT_AND_TRACE_ENCLOSURE.md#both-energies-of-the-same-trace)

## Comparison with E96

The producer and independent derivations agree on the gate
support, inner cutoff order, two signed response formulas and
source lower bound. I checked the stronger step bound used in E96:
with \(v=2x-1\), its logistic derivative is
\[
 H'(x)=\frac{2(1+v^2)}{(1-v^2)^2}
             \operatorname{sech}^2\!\left(\frac{2v}{1-v^2}\right)
       \le\frac{2}{1+v^2}\le2,
\]
by \(\cosh^2 y\ge1+y^2\). This sharper bound controls
\(g'\) by 6. It also gives a speed \(|c_1'(t)|\le28\pi<88\)
in the period-one chart, consistent with the independent
longitude-speed calculation.

For E96's fixed choice \((a,c)=(1/100,-10)\), its two
weighted sphere integrals in the outer formula are normalized
against the ungated ones. On \(Z\ge1/2\), \(g\ge1/2\).
On \(Z\ge2/3\), \(g=1\). Integrating \(1-Z^2\) on these intervals
with the two lower weights gives the normalized spherical
coefficient \(>11/100\). Both normalized coefficients are
less than \(1/2\) by their positive hemisphere support.
The E90 outer coefficient bounds and the E96 first-cut norm
bounds then give the signed enclosure
\[
 -161<J_b+J_1<-81/25<-2.9 .
\]
The \(c\) slope exceeds \(7(11/100)-41/100=9/25\)
and is below 16. The \(a\) slope has absolute value below \(36\).
As a separate check at the same \(c=-10\), retaining the
independent \(J_b(0,1)>1\) and using \(|K|\le8\) now gives
\(|J_1(0,1)|<2/5\). The fixed \(a\) contribution has absolute
value below one by the earlier independent bound. This also
shows the signed response is below \(-5\).

The sharper E96 upper bound uses the period-one reference
metric \(ds^2+dt^2+g_{S^2}\), distinct from the longitude
reference metric used above. Its two-form pullback factor
is below \(96(9/128)<7\): the first singular value is
below 96 and the second is bounded by the operator norm
on the three-dimensional subspace \(dt=0\).
In the actual transition metric, write the spatial diagonal
block as \(D_h^2\) with diagonal entries \(d_j^2\) and
the Schur complement as \(\Delta_h\). With blend weight \(h\),
original transverse entries \(D_j\), longitudinal planar
velocity components \(V_j\), and the two longitude scales
\(L,L_0\), one has
\[
 \Delta_h=(1-h)L^2+hL_0^2+
    h\sum_j V_j^2\bigl(1-hD_j^2/d_j^2\bigr)>16.
\]
Every bracket is nonnegative since \(d_j^2=(1-h)+hD_j^2\),
and \(L,L_0>4\). We have \(d_{\min}\ge1/16\) and
\(d_{\max}/d_{\min}\le9/8\).
For the descending eigenvalues \(p_1,\ldots,p_4\) of the metric,
the same subspace gives \(p_2\le d_{\max}^2\) and the full
operator bound gives \(p_1<10^4\).
The worst squared two-form energy density factor is
\(p_1p_2/\sqrt{\det g}\), since the inverse metric weights the
smallest two eigenvalues. The Schur determinant then gives
\[
 \frac{p_1p_2}{\sqrt{\det g}}
  <\frac{10^4}{4d_{\min}}(d_{\max}/d_{\min})^2
  \le50625<51000 .
\]
On the first cap support in the same reference metric the actual
single longitude warping has squared two-form energy density factor
at most \(\max(L,1/L)<32\). The angular connection is zero on
that support. These are bounds in the physical metrics.
The actual reference volumes are below \(2\) and \(4\),
respectively. Together with the exterior and pole-shell
estimates this gives correction norm squared below \(205000^2\).
The triangle estimate with the complete B11 norm consequently
gives \(e<210000\), or \(e^2<44\,100\,000\,000\).
The independent coarser formula above is consistent and gives
\(e^2<10^{20}\) at these same coefficients.

Both estimates leave the original trial identically zero on
the restored cradle. In particular \(e^2\ge F_o>F_o/44799\).
By the exact restored error identity this applies more
generally to any admissible trial with \(P^+dA=0\) on \(W_o\)
and the prescribed end. This identifies a separate necessary
condition for future trials in addition to first-cut transmission.
The source lower bound, signed witness and complete upper bound
are consistent. No mathematical discrepancy was found.
The coarse error ball centered at the zero trace gives no
new estimate of the true native energy ratio, signed shell
margin or cover. Both opposite prism framings remain separate.
[E96 derivation](../notes/E96_LATITUDE_CUTOFF.md) ·
[Exact comparison arithmetic](../numerics/e98_latitude_bounds.py)
