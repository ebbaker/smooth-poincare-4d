# NSV E92 · Independent replay of the source-coupled polynomial

29 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded GPT-6.2 Sol/ultra dispatch. Independent
serving telemetry was unavailable. Base checkout
85c17134fcae03c981d31955dcdd28e75a893079. The signed interface response
and the two-region residual estimate below were reconstructed before
reading the E90 derivation. Shared inputs are the marked geometry, the
B11 seed and flux ceiling, E46's source enclosures, and E57's outward
Bessel integral enclosures.
[Frozen packet](../research-progress/handoffs/REQUEST_E90_E93_TRANSMISSION_AND_ANNULUS_20261129.md) ·
[B30 decision](../brainstorm/notes/B30_SOURCE_COUPLED_POLYNOMIAL_AND_ANNULUS_20261129.md)

For \(A=A^0+a\chi P+c\chi S\), the choice \((a,c)=(-1,0)\)
has the exact enclosure \(-100<J_b(A)+J_1(A)<-8\).
For every real \(a,c\), the global restored squared residual
exceeds \(1/2000>22/44799>F_o/44799\). Both claims use the
original \(u_1\). The residual bound accounts for the component
of the polynomial that can cancel a mixed component of the seed
on the source annulus. A separate source-free product strip bounds
the coefficient available for that cancellation.

## Smooth forms on the original marked background

Use the original outward-oriented smooth Riemannian specimen,
with both coordinate framings, the reflected radius-\(1/16\) puncture,
prescribed pole, exact corrected end and unit residue \(u_1\).
The restored \(Y_{\rm rest}\) retains the first cap and has the
original second cradle filled through \(s=3/16\). Write
\(q=(X,V)\), \(r=|q|\), \(\alpha=\arg q\). On the unit sphere use
\((\phi,\vartheta)\) and \(Z=z_3=\cos\phi\).
The unchanged product has positive orientation
\(dX\wedge dV\wedge dA_S\). Smooth ambient forms are
\[
 P=z_3(X\,dV-V\,dX),\qquad S=z_2\,dz_1-z_1\,dz_2 .
\]
On the sphere face these are \(Zr^2d\alpha\) and
\(*_S dZ=-\sin^2\phi\,d\vartheta\), respectively. Their ambient
Cartesian formulas extend over both rounding graphs and the actual
vertical faces, including the center of each vertical ball.

With the flat step \(H\) of CERT E06, take
\(\chi(\rho)=H(16\rho-1)\) on the compact normal chart
\(\rho=(r^2+\phi^2)^{1/2}\) and extend it by one elsewhere.
It is zero for \(\rho\le1/16\), one for \(\rho\ge1/8\), and
smooth across both joins. In the restored second cradle one
uses the same ambient polynomial forms through the actual
\(\Phi_2\) identification. On the first cap, use the original
polar collar \((t,s,n)\mapsto((1+s)e^{2\pi it},n)\).
Pull back \(P,S\) using the continuation \(\Phi_1(t,(1+s)n)\),
multiply by \(H(16(s+1/8))\) for \(s\le0\), and set them
zero toward the disk center. The cutoff is one for \(s\ge-1/16\)
and zero for \(s\le-1/8\), so the prescribed seam has the
same jets and the disk center has a zero germ. The corrections
therefore change neither the exact corrected end nor the original
framing. The compact metric and its conformally blown-up version
give the same two-form projection and squared energy in dimension
four.
[B11 seed and original pole](../notes/B11_WIDER_PHYSICAL_FACE.md) ·
[CERT chart](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications) ·
[Original atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

## Signed response at the actual cuts

Put \(h=17/64\) and \(c_\pm=(\pm1,0)\). On the corresponding
inner cut \(q=c_\pm+h(\cos\theta_\pm,\sin\theta_\pm)\), the
primitive restricts to
\[
 a Z(h^2\pm h\cos\theta_\pm)\,d\theta_\pm+c *_S dZ .
\]
Indeed \(|q|\ge47/64>7/10\) there, so \(A^0=0\) and \(\chi=1\).
Both its trace and its curvature have intrinsic inner planar
angular order at most one. The inner quadrupole readings therefore
vanish by E79. Set \(b=209/100\), \(k=\sqrt2\) and
\(\psi_0=\psi(0)>0\) for the original E79 quadrupole. Its normalized
primitive and exact ASD test are
\(\xi_\psi=(Z *_P d\psi+\psi *_S dZ)/(2\sqrt2\,\psi_0)\) and
\(\beta_\psi=d\xi_\psi\). On either closed cut the signed
reading is \(\int_\Gamma d_\Gamma A\wedge\xi_\psi=\int_\Gamma A\wedge\beta_\psi\).

On \(r=b\) the data are \(u=ab^2\), \(v=c\) in the outer trace
\(u Z\,d\alpha+v*_S dZ\). The sphere component of \(\beta_\psi\)
is \(-\psi Z\,dA_S/(\sqrt2\psi_0)\). The spherical polarization
instead pairs with its mixed component
\(-b\partial_r\psi\,d\alpha\wedge dZ/(2\sqrt2\psi_0)\).
Using \(\int Z^2=4\pi/3\) and \(\int|dZ|^2=8\pi/3\)
with the counterclockwise circle gives
\[
 J_b(a,c)=-\frac{8\pi^2}{3\sqrt2\psi_0}
                       [ab^2 m_\psi(b)+cb m_\psi'(b)],\qquad
 m_\psi(r)=2I_2(k)K_0(kr)+(C_X+C_V)I_0(kr)\quad(r>1).
\]
The second identity follows by averaging the shifted monopoles
in the center variable and differentiating twice for the
quadrupoles, as in E86. The degree-one normalizations have the
same physical product signs.
[E79 quadrupole](E79_FINITE_ANGULAR_REPLAY.md#quantitative-test-at-angular-order-one) ·
[Outer response replay](E86_OUTER_CURVATURE_REPLAY.md#rank-and-the-full-family-of-tests)

For the first cut use the exact chart \(\Phi_1\) with
\(\epsilon_T=1/16\), \(\phi_1=\pi/3\), \(s=3/16\).
Let \(W_{1,\mathrm{prod}}\) denote the auxiliary product-coordinate
tube \(\Phi_1(t,w)\) with \(|w|\le19/16\). The actual cut equals its
boundary with **opposite** orientation. This is Stokes in the original
ambient product chart, which can be continued inward as an auxiliary
domain to evaluate the interface integral.
The statement makes no assumption about the cap's metric.
Using \(\beta_\psi\)'s closedness, and the physical ASD wedge sign,
\[
 J_1(a,c)=-\int_{W_{1,\mathrm{prod}}}d(aP+cS)\wedge\beta_\psi
 =\int_{W_{1,\mathrm{prod}}}
            \langle P^-d(aP+cS),\beta_\psi\rangle\,dV_{\mathrm{prod}}.
\]
All of this auxiliary tube has \(\phi\ge\pi/3-19/256>9/10\), so
it misses both the seed and the pole cutoff. In the positive coframe
\((dr,r\,d\alpha,d\phi,\sin\phi\,d\vartheta)\), use the unit ASD
forms \(\omega_-=(e^{12}-e^{34})/\sqrt2\) and
\(\xi=(e^{14}-e^{23})/\sqrt2\). Differentiation gives
\[
 P^-d(aP+cS)=\sqrt2(a+c)\cos\phi\,\omega_-
                 -\frac{ar\sin\phi}{\sqrt2}\xi .
\]
The corresponding coefficients of \(\beta_\psi\) are
\(\psi\cos\phi/\psi_0\) and
\(-\sin\phi\,\partial_r\psi/(2\psi_0)\). In the chart below put
\(q=c_1(t)+\epsilon_T(w_1,w_2)\), \(\phi=\phi_1+\epsilon_Tw_3\).
The radial and longitude Jacobian gives \(2\pi\epsilon_T^3\sin\phi\)
as the positive measure factor for \(dt\,d^3w\). Terms carrying
\(c_1'(t)\,dt\) make no contribution to that Jacobian. This yields
the actual first-cut formula
\[
 J_1(a,c)=\frac{2\pi\epsilon_T^3}{\psi_0}
 \int_0^1\int_{|w|\le19/16}
 \left[\sqrt2(a+c)\cos^2\phi\,\psi(q)
      +\frac{a\sin^2\phi}{2\sqrt2}\,q\cdot\nabla\psi(q)\right]
 \sin\phi\,d^3w\,dt .
\]
In particular the signed response is fixed by the original seam.
An alternative smooth extension in the same cap cannot change it.
[Original seam and sign](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams) ·
[B28 quadrupole readings](../notes/B28_INTERMEDIATE_CURVATURE_BARRIER.md)

## Certified interval for one coefficient pair

For \(f(r)=K_0(kr)\), \(w=-f'\) and \(B=f+w/r\), E57's
endpoints and E79's coefficients give
\(153/125<\psi_0<2B(1)<7/5\),
\(C_X+C_V=-B(2)-C_X(\cosh k-1)<-7/100\),
\(|C_X|+|C_V|<1/4\) and \(0<f(b)<f(2)<43/1000\).
The positive \(I_2(k)\) series starts at \(1/4\) with term
ratios at most \(1/6\), hence \(I_2(k)<3/10\).
For \(I_0(kb)\) put \(x=b^2/2\). Summing \(x^n/(n!)^2\)
through \(n=8\) and bounding the positive tail by its first
term times \(1/(1-x/100)\) gives \(3<I_0(kb)<5\).
Consequently \(-5/4<m_\psi(b)<-9/50\).
[E57 outward bounds](E57_DIPOLE_REPLAY.md#numerical-enclosure) ·
[DLMF positive series](https://dlmf.nist.gov/10.25.E2)

Throughout \(W_{1,\mathrm{prod}}\), the two hole distances are
at least \(1-19/256>9/10\) and \(|q|\le2+19/256<21/10\).
The positive real formula for \(K_0\) and
\(\cosh u\ge1+u^2/2\) give
\(f(r)\le e^{-kr}\sqrt{\pi/(2kr)}<1\) for \(r>9/10\).
Solving the elementary maximum of \(s\,e^{-(kr/2)s}\)
gives \(|f'(r)|\le (2/(er))f(r/2)<2\), since \(e>5/2\)
and \(f(r/2)<2\) by the same Gaussian bound. Thus
\(B<4\), \(-B'=w+2B/r<11\).
For each singular quadrupole,
\(|\nabla(B(r_\pm)\cos(2\theta_\pm))|\le -B'+2B/r<20\).
The entire terms have hyperbolic argument in absolute value
below \(16/5\). The positive exponential series through
order 16 with ratio-bounded tail gives \(e^{16/5}<27\),
so each hyperbolic sine or cosine has absolute value below 14.
These comparisons give \(|\psi|<12,\ |\nabla\psi|<46\) on the tube.
The diagonal and mixed components of the ASD test obey
\[
 |\beta_\psi|\le
       \frac{\max(|\psi|,|\nabla\psi|/2)}{\psi_0}<20,
\]
since \(\cos^2\phi+\sin^2\phi=1\). On the tube
\(|dP|\le\sqrt{4+r^2}<3\), and the product volume is below
\(8\pi^2(19/256)^3/3<11/1000\). Hence
\(|J_1(1,0)|<33/50\).
[DLMF positive integral](https://dlmf.nist.gov/10.32.E9)

The outer prefactor \(8\pi^2/(3\sqrt2)\) is between 17 and 19.
Together with \(4<b^2<22/5\) this bounds the first-column
combined reading:
\[
 8<
 \frac{17\cdot4\cdot(9/50)}{7/5}-\frac{33}{50}
 <J_b(1,0)+J_1(1,0)
 <\frac{19\cdot(22/5)\cdot(5/4)}{153/125}+\frac{33}{50}<100 .
\]
Linearity now gives the interval at \((-1,0)\).
It meets the necessary signed measurement below \(-2.9\).
Every comparison uses rational bounds apart from the inherited
outward integral endpoints. The local quadrature was not repeated.
[Exact arithmetic](../numerics/e92_polynomial_bounds.py)

## Uniform residual bound from two product regions

Let \(e=\|P^-dA\|_{L^2(Y_{\rm rest})}\).
Both regions below lie where \(\chi=1\), with the unchanged
product metric. Their interiors are disjoint.

**Source-free strip.** Take \(|q|\le1/2\) and
\(3/4\le\phi\le9/10\). The marked tube starts above this
latitude and the disk misses the planar holes and rounding.
Since \(\rho\ge3/4\), the B11 seed vanishes there.
The mixed component alone contributes
\[
 a^2\frac{\pi^2}{32}\int_{3/4}^{9/10}\sin^3\phi\,d\phi
 >a^2\frac{(157/50)^2}{32}\frac3{20}(679/1000)^3 .
\]
The integration uses the full planar and spherical longitude circles
and the planar moment \(\int_0^{1/2}r^3\,dr=1/64\).
Sine is increasing on this interval, and
\(\sin(3/4)\ge3/4-(3/4)^3/6>679/1000\).
The right-hand side for \(|a|\ge3/16\) exceeds \(1/2000\).

**Source annulus.** Take \(1/2\le\rho\le69/100\).
With \(t=\rho^2\), \(v=\phi^2\), and \(J=\phi/\sin\phi\),
the compact B11 primitive has planar and spherical rotation
coefficients proportional to \(S_0[1+(t+v)/12]\) and
\(S_0[-1+v/12]\), respectively, with \(S_0=A_*/t^2-c_*\)
on this annulus. Differentiating the mixed coefficient gives
\[
 \langle P^-dA^0,\xi\rangle
  =\frac{r\phi}{2}\left[-\frac{c_*}{6}
                    -\frac{2A_*}{t^3}U(v)\right],\qquad
 U(v)=1+v/12-(1-v/12)J .
\]
Here \(A_*,c_*\) denote the scalar B11 cutoff constants in E46.
The \(A_*/(6t^2)\) terms cancel when one differentiates
the planar mixed term and subtracts the spherical one.
The inherited exact comparisons \(c_*>4\), \(0<A_*<101/100\),
\(-v^2/160\le U(v)\le0\) yield an upper bound
\(-3697\,r\phi/12000\) for the seed component.
For \(|a|<3/16\), the absolute value of the total mixed
component divided by \(r\phi\) is at least
\(3697/12000-(3/16)(5/7)>0\).
This uses \(\sin\phi\le\phi\) and \(1/\sqrt2<5/7\).
The zero sets of the polar coordinates have measure zero.

The flat annular moment of \(r^2\phi^2\) is
\(\pi^2[(69/100)^8-(1/2)^8]/24\) by angular integration.
The product volume density relative to the flat normal chart
is \(\sin\phi/\phi>91/100\).
The resulting squared energy is greater than
\[
 \left(\frac{3697}{12000}-\frac3{16}\frac57\right)^2
       \frac{91}{100}\frac{(157/50)^2}{24}
       \left[(69/100)^8-(1/2)^8\right]>\frac1{2000}.
\]
Thus every real \(a\) has a strict lower bound from one of
the two regions. The coefficient \(c\) contributes no mixed
component in either region. Other curvature terms, including
the compact pole cutoff, rounding, caps and exact end, enter
the global squared residual by nonnegative integrals outside
the two regions. This proves a global lower bound for the
stated assembly and also for any smooth cap extension agreeing
with the prescribed product trial.
[E46 source reconstruction](E46_SOURCE_POLARIZATION_REPLAY.md) ·
[Exact arithmetic](../numerics/e92_polynomial_bounds.py)

## Comparison and evidence scope

The E90 note agrees with the independent inner traces, signed
first-cut integral and outer response. Its checker certifies the
producer's choice \((a,c)=(0,-1/2)\) in
\((-31/2,-17/5)\). The different E92 choice above supplies an
independent signed witness. E90 uses the source-free disk of
radius \(7/10\) with split \(|a|=1/10\). E92 uses radius \(1/2\)
with split \(3/16\). Both exact proofs give \(e^2>1/2000\).
The two first-cap cutoffs agree in a seam neighborhood, so their
different interior supports leave all stated cut readings and
product-region lower bounds intact. No mathematical discrepancy
was found at this scope.
[Frozen E90 derivation](../notes/E90_POLYNOMIAL_TRANSMISSION.md) ·
[Producer arithmetic](../numerics/e90_polynomial_bounds.py)

The two-coefficient class has an admissible nonzero signed
transmission across the intermediate and first cuts. Its mixed
source and source-free costs prevent a trial from reaching the
required global accuracy. The result uses the actual B11 source
and the original \(u_1\), pole and end. A true cradle trace,
full residual upper bound at the required threshold, native
filling ratio, signed samples and common-coefficient cover
remain open. Both opposite prism framings remain separate
marked inputs. This is a non-author analytical replay with
shared source enclosures and no Lean verification.
