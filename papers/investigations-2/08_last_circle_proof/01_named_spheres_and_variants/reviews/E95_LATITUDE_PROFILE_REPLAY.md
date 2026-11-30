# NSV E95 · Independent latitude-profile separation

29 November 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. GPT-6.2 Sol/ultra dispatch. Independent
serving telemetry was unavailable. Base checkout
85c17134fcae03c981d31955dcdd28e75a893079. This is a non-author
analytical replay. The original geometry and E46's strict mixed
source-energy bound are shared inputs.
[Frozen request](../research-progress/handoffs/REQUEST_E94_E95_LATITUDE_PROFILE_20261129.md) ·
[B32 choice](../brainstorm/notes/B32_LATITUDE_PROFILE_SEPARATION_20261129.md)

With the B11 seed and the profile condition specified below, the
global squared residual satisfies \(e^2>9/7000>22/44799\).
The condition holds for all smooth radial degree-one profiles
\(u(r)z_3d\theta+v(r)*_S d(z_3)\) with cutoff equal to one on
the two test regions. Other curvature components can be arbitrary
because the proof uses a single orthogonal component on those
subdomains.

## Original physical regions and the fixed profile

Use the smooth oriented singly restored \(Y_{\rm rest}\), the
original outward product orientation \(dX\wedge dV\wedge dA_S\),
both ordered coordinate framings, the reflected radius-\(1/16\)
puncture, the prescribed pole and unit residue \(u_1\), and the
exact corrected end. Write \(r=|q|\) for \(q=(X,V)\),
\(\theta=\arg q\), \((\phi,\vartheta)\) for the spherical angles,
and \(Z=z_3=\cos\phi\). The two test regions are
\[
 \mathcal S=\{1/2\le\rho=(r^2+\phi^2)^{1/2}\le69/100\},
 \qquad
 \mathcal B=\{0\le r\le69/100,\ 5/4\le\phi\le7/4\}.
\]
Both contain the complete planar and spherical angle circles
except at coordinate axes of measure zero. Where \(r\le69/100\),
both hole distances are at least \(31/100>17/64\), which clears
the physical inner rounding and both original inner cuts.
The outer rounding is farther away. The enlarged chart bands
about \(\pi/3,2\pi/3\) have half-width \(5/64\), and
\[
 69/100<\pi/3-5/64,\qquad
 \pi/3+5/64<5/4<7/4<2\pi/3-5/64 .
\]
Thus the two regions use the unchanged product and miss both
marked charts and metric transitions. Their interiors are disjoint.
On \(\mathcal B\), the B11 seed is identically zero because
\(\rho\ge5/4>7/10\). The two-form projection and integrated
squared norm on these regions are conformally invariant.
[B11 seed and compact metric](../notes/B11_WIDER_PHYSICAL_FACE.md) ·
[CERT marked charts](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications) ·
[Atlas product, cap and rounding regimes](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

In the positively oriented coframe
\(e=(dr,r\,d\theta,d\phi,\sin\phi\,d\vartheta)\), the unit mixed
ASD form is \(\xi=(e^{14}-e^{23})/\sqrt2\), using
\(*e^{14}=e^{23}\). Write \(\omega_-=(e^{12}-e^{34})/\sqrt2\).
For \(Z u(r)d\theta+v(r)*_S dZ\) with the cutoff identically one,
the curvature is
\[
 \frac{u'}{r}Z e^{12}+\frac{u}{r}\sin\phi\,e^{23}
        -v'\sin\phi\,e^{14}-2v Z e^{34}.
\]
The sign of the \(e^{23}\) term comes from swapping \(d\phi\)
and \(d\theta\), and \(*_S dZ=-\sin^2\phi\,d\vartheta\).
Its ASD projection is
\[
 \frac{u'/r+2v}{\sqrt2}\,Z\omega_-
       -\frac{v'+u/r}{\sqrt2}\sin\phi\,\xi .
\]
Here and below the forms at \(r=0\) are interpreted by smooth
extension. More generally, the proof applies to any admissible
smooth trial addition \(C\) with prescribed end whose
\(\xi\)-coefficient of \(P^-dC\) equals the same
\(h(r)\sin\phi\) on \(\mathcal S\) and \(\mathcal B\).
All other negative-chirality components, and the behavior
outside these regions, are unrestricted. Higher spherical or
latitude-dependent profiles enter this class only if their actual
mixed coefficient obeys that condition.
[E84 radial curvature setup](../notes/E84_OUTER_CURVATURE_RESPONSE.md#product-annulus-asd-energy-and-its-sharp-lower-bound)

## Fibrewise energy

For fixed \(r\in[0,69/100]\), let \(I_r\) be the interval of
source latitudes
\[
 \left[\sqrt{\max(0,1/4-r^2)},\,\sqrt{(69/100)^2-r^2}\right].
\]
Let \(L=[5/4,7/4]\) be the belt interval
and \(w(\phi)=\sin\phi\). The product fibre measure is
\(d\mu=\sin\phi\,d\phi\). Denote the squared norms of \(w\) in
the two fibres by \(A_r,B\). Then
\[
 A_r=\int_{I_r}\sin^3\phi\,d\phi\le\frac{(69/100)^4}{4}<3/50.
\]
For the belt, \(|\phi-\pi/2|<1/3\) by
\(157/50<\pi<22/7\), so
\(\sin\phi\ge1-(\phi-\pi/2)^2/2>9/10\). Hence
\[
 B=\int_L\sin^3\phi\,d\phi>
       \tfrac12(9/10)^3>6(3/50)>6 A_r.
\]
These geometric clearance and size comparisons hold using
exact rational arithmetic and the elementary sine and cosine
bounds. The conformal factor needs no estimate.

Let \(F\) be the \(\xi\)-coefficient of \(P^-dA^0\) on
\(\mathcal S\), regarded as a source function of \(\phi\) in a
fixed fibre. The same argument works separately at each pair
of angular coordinates even if the source has angle dependence.
The seed coefficient is zero on the belt. The total mixed energy
on the two fibres with a real correction amplitude \(h\) is
\[
 \|F+h w\|_{I_r}^2+B h^2
   =\|F\|_{I_r}^2+2h\langle F,w\rangle_{I_r}+(A_r+B)h^2.
\]
Completing the square and applying Cauchy–Schwarz gives
\[
 \begin{aligned}
 \|F+h w\|_{I_r}^2+B h^2
 &\ge \|F\|_{I_r}^2
       -\frac{\langle F,w\rangle_{I_r}^2}{A_r+B}\\
 &\ge \frac{B}{A_r+B}\|F\|_{I_r}^2
 \ \ge\ \frac67\|F\|_{I_r}^2 .
 \end{aligned}
\]
The last coefficient is strictly greater than \(6/7\) because
\(B>6A_r\). The inequality includes degenerate source intervals,
where the source norm is zero.

Now integrate with the remaining product measure
\(r\,dr\,d\theta\,d\vartheta\). Orthogonal projections give lower
bounds in each region. E46 on precisely \(\mathcal S\) gives
\(\|F\|_{\mathcal S}^2>3/2000\) for the unchanged B11 seed, so
\[
 e^2\ge\frac67\|F\|_{\mathcal S}^2>
       \frac9{7000}>\frac{22}{44799}>\frac{F_o}{44799}.
\]
All comparisons after the E46 input are exact. Cutoff transitions,
the cap and rounding, and the tail can contribute only additional
squared energy outside the two comparison regions. No trial
regularity assertion outside them is needed beyond admissibility
of the global primitive and its stated pole and end.
[E46 mixed source energy](E46_SOURCE_POLARIZATION_REPLAY.md#rational-lower-bound) ·
[B11 flux bound](../notes/B11_WIDER_PHYSICAL_FACE.md)

## Comparison and boundary of the result

The curvature coefficient, physical clearance, quadratic bound
and strict global floor agree with E94. I also checked its
conditional extension to a shared amplitude depending on
\(r,\theta,\vartheta\), since the minimization is pointwise in
those variables. The amplitude has to be common to both latitude
sets for each such fibre. No discrepancy was found. I verified
the rational constants independently and ran E94's checker
after comparing the derivations.
[E94 derivation](../notes/E94_LATITUDE_PROFILE_BARRIER.md) ·
[Producer arithmetic](../numerics/e94_profile_constants.py)

There is no inner-rim order restriction in this estimate.
Meeting a signed first/intermediate measurement still leaves
this lower bound in force for the shared latitude profile.
A trial from the same B11 seed below the target must depart
from that total mixed profile on the two tested regions.
The actual true field profile, global upper bound, native
ratio, signed samples, independent shell net and complete
cover remain open. Both opposite prism framings remain separate
marked inputs.
