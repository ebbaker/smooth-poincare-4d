# NSV-E46 · Independent replay of the source polarization floor

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. This bounded non-author E review uses the freeze at SHA-256 prefix 9019409058e664f8 and the B11 seed at 23692da5f610d70a on checkout 7d7a0b949290. Actual serving variant and effort were unavailable. The geometry is the original outward-oriented smooth Riemannian specimen, with the original \(u_1\) residue and the singly restored background \(Y\) at the \(3/16\) cut. [Frozen E46 request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [B11 seed](../notes/B11_WIDER_PHYSICAL_FACE.md)

One mixed anti-self-dual component of the B11 residual has squared energy greater than \(3/2000\) on the compact annulus \(1/2\le\rho\le69/100\). Any smooth compact ASD correction with zero mixed Laplacian projection there retains this residual floor, independently of its behavior elsewhere. This includes arbitrary scalar profiles multiplying the product area-difference form on an open neighborhood of the annulus.

## Compact coefficient and cutoff

On this annulus the compact metric is the unchanged flat-planar by unit-round-sphere product. Write \(u=|q|\), \(v=\phi^2\), \(t=\rho^2=u^2+v\), and \(J=\phi/\sin\phi\), extended at \(\phi=0\). On the complement of the polar axes use the oriented orthonormal coframe
\[
 (e^1,e^2,e^3,e^4)=(du,u\,d\alpha,d\phi,\sin\phi\,d\vartheta).
\]
The product orientation gives \(*e^{14}=e^{23}\). Thus \(\xi=(e^{14}-e^{23})/\sqrt2\) is a unit ASD form orthogonal to the parallel product form \(\omega_-=(e^{12}-e^{34})/\sqrt2\). The axes have measure zero. The physical two-form projection and energy agree with these compact-metric quantities by conformal invariance in dimension four. [Product support and orientation](E27_WIDER_FACE_REPLAY.md#physical-support-orientation-and-arithmetic) · [Pole prescription](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md)

In the inverted coordinates \(x=y/t\), each polar rotation form acquires the factor \(t^{-2}\) when pulled back to \(y\). Therefore the actual B11 primitive in the compact chart is
\[
 A^0=\frac{S}{2\sqrt2}\bigl(F_1 u^2d\alpha+G_1\phi^2d\vartheta\bigr),\qquad
 S(t)=\eta(1/\sqrt t)t^{-2},\quad F_1=1+(t+v)/12,\quad G_1=-1+v/12 .
\]
The subscripts distinguish these coefficient functions from the flux and the cutoff weight. Differentiation gives the \(e^{14}\) coefficient of \(dA^0\) as \(u\phi S'JG_1/\sqrt2\) and its \(e^{23}\) coefficient as \(-u\phi(S'F_1+S/6)/\sqrt2\). The sign in the latter follows from \(d\phi\wedge d\alpha=-d\alpha\wedge d\phi\), and \(\partial_\phi F_1=\phi/3\). Thus, with \(R=P^-dA^0\),
\[
 \langle R,\xi\rangle=\frac{u\phi}{2}\left[S'(F_1+JG_1)+S/6\right].
 \tag{1}
\]
[Original corrected primitive](../notes/E15A_RESTORED_SEED.md#projection-and-tail-in-the-original-chart)

Let \(a=10/7,\ b=16,\ \epsilon=10^{-6}\), \(G_{\rm step}\) be the B11 smooth cutoff weight, and \(D=\int_a^b z^{-5}G_{\rm step}(z)\,dz\). On the whole annulus \(r=1/\sqrt t\) ranges through \([100/69,2]\subset(a+\epsilon,b-\epsilon)\), so \(G_{\rm step}(r)=1\). In this range the actual step is \(\eta(r)=A-cr^{-4}\) with \(c=1/(4D)\), where
\[
 A=D^{-1}\left[\int_a^{a+\epsilon} z^{-5}G_{\rm step}(z)\,dz
                 +(a+\epsilon)^{-4}/4\right].
\]
Since \(0\le G_{\rm step}\le1\), \(0<A\le a^{-4}/(4D)\). The discarded endpoint integrals have total size at most \(2\epsilon\), since \(a>1\), \(b-\epsilon>1\). Hence
\[
 \frac{3}{50}<\frac{a^{-4}-b^{-4}}4-2\epsilon\ \le D
 \ \le\ \frac{a^{-4}-b^{-4}}4<\frac1{16}.
\]
It follows that \(c>4\) and \(A<2401/2400<101/100\). Here \(S=A/t^2-c\). Write \(U(v)=1+v/12-(1-v/12)J\) so that \(F_1+JG_1=t/12+U\). In (1) the \(A/(6t^2)\) terms cancel, leaving the exact bracket
\[
 S'(F_1+JG_1)+S/6=-c/6-2A\,U(v)/t^3.
\]

## Rational lower bound

Put \(s(v)=\operatorname{sinc}\sqrt v\). For \(0\le v\le(69/100)^2<1/2\), the alternating sine series gives \(s(v)=1-v/6+h(v)\) and
\[
 v^2/120-v^3/5040\ \le h(v)\le\ v^2/120 .
\]
The numerator of \(U\) with denominator \(s(v)\) is
\[
 (1+v/12)s(v)-(1-v/12)=-v^2/72+(1+v/12)h(v).
\]
The upper bound on \(h\) makes the numerator nonpositive, since \((1+v/12)/120\le(25/24)/120<1/72\). For the opposite bound use \(h(v)\ge0\), \(s(v)\ge11/12\), and \(v\le1/2\). These give
\[
 0\le -U(v)\le \frac{12}{11}
       \left(\frac1{180}+\frac1{10080}\right)v^2
       =\frac{19}{3080}v^2\le\frac{v^2}{160}.
\]
Since \(v\le t\) and \(t\ge1/4\), the only potentially cancelling term in the bracket is at most \(8(101/100)/160\). Consequently the bracket is strictly below
\[
 -\frac23+\frac{8(101/100)}{160}=-\frac{3697}{6000}.
\]

The compact volume density is \(s(v)\) times the Euclidean density in \(y\), and \(s(v)\ge1-(69/100)^2/6>91/100\). To integrate \(u^2\phi^2\) in the Euclidean density, set \(u=\rho\cos\chi,\ \phi=\rho\sin\chi\) and integrate both polar angles over their full circles. The remaining angular integral is \(\int_0^{\pi/2}\cos^3\chi\,\sin^3\chi\,d\chi=1/12\), and the radial integral is \(\int_{1/2}^{69/100}\rho^7\,d\rho\). Their product times \(4\pi^2\) is \((\pi^2/24)[(69/100)^8-(1/2)^8]\). Using \(\pi>3\) gives
\[
 \int_{1/2\le\rho\le69/100}|\langle R,\xi\rangle|^2\,dV_{g_Y}
 >
 \left(\frac{3697}{12000}\right)^2\frac{91}{100}\frac{9}{24}
       \left[(69/100)^8-(1/2)^8\right]
 =
 \frac{590462532399617087898779}{384000000000000000000000000}
 >\frac3{2000}>\frac{22}{44799} .
 \tag{2}
\]

## Scope of the obstruction

Let \(\sigma\) be a smooth ASD two-form on the compact \(Y\). For the nonnegative compact Hodge Laplacian, \(\Delta\sigma=2P^-dd^*\sigma\), since \(d^*\sigma=*d\sigma\) and \(d^*d\sigma=-*dd^*\sigma\). Thus \(\widetilde A=A^0-2d^*\sigma\) has residual \(R-\Delta\sigma\). If the projection of \(\Delta\sigma\) to the mixed ASD plane \(\omega_-^\perp\subset\Lambda^-\) vanishes on the annulus, its \(\xi\) component there is exactly the B11 component measured in (2). In particular, when \(\sigma=f\omega_-\) locally, parallelness of \(\omega_-\) makes the connection Laplacian differentiate only \(f\), and the Hodge curvature term annihilates \(\omega_-\) because the parallel form is harmonic. Hence \(\Delta(f\omega_-)=(\Delta f)\omega_-\) there for every smooth real profile \(f\), with no restriction on angular dependence or number of scalar modes. [Compact correction conventions](../notes/B12_RESTORED_SPECTRAL_CORRECTION.md#compact-correction-and-trace-radius)

For the true restored \(u_1\) field \(\Omega=dA_Y\), the squared global error \(\|\Omega-P^+d\widetilde A\|_2^2\) equals the squared trial residual. Indeed \(A_Y-\widetilde A=O_\infty(r^{-3/2})\), since its difference from \(A_Y-A^0\) is a smooth compact one-form with inverted rate \(O_\infty(r^{-2})\). Stokes gives zero integral of the wedge square of its derivative, with boundary term \(O(r^{-1})\), so the two chiral energies of that derivative agree. If exact end matching is imposed by cutting off the correction near the pole, a cutoff supported away from this annulus keeps (2) unchanged. Since the actual \(F=\|\Omega\|_{L^2(W)}^2\) lies in \((0,22)\), (2) puts the global squared error of the stated scalar class strictly above \(F/44799\). A certificate requiring that global error budget must use a correction with a mixed source contribution. The estimate leaves the local error on \(W\) and the native ratio \(D_{\min}/F\) undetermined. [Restored error and flux](E27_WIDER_FACE_REPLAY.md#restored-and-native-trace-consequences) · [Native ratio criterion](../notes/E11_RESTORED_CRADLE.md#fixed-trace-and-the-smooth-filling-infimum)
