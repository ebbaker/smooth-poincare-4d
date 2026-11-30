# E94 · A global obstruction to radial freedom at one spherical profile

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Root derivation at `85c17134fcae03c981d31955dcdd28e75a893079`; selected lead retained, actual serving variant/effort unavailable. Fixed E route chosen in [B32](../brainstorm/notes/B32_LATITUDE_PROFILE_SEPARATION_20261129.md), [frozen E94/E95 request](../research-progress/handoffs/REQUEST_E94_E95_LATITUDE_PROFILE_20261129.md). Working proof with separate E95 replay reserved; no Lean establishment. The E46 source estimate is an inherited replayed premise.

For every globally admissible trial in the profile class below, on the original singly restored smooth oriented Riemannian specimen,
\[
 e^2=\|P^-dA\|_Y^2>\frac9{7000}>\frac{22}{44799}>\frac{F_o}{44799}. \tag{1}
\]
This includes arbitrary smooth planar radial coefficients in the two physical degree-one polarizations, even when their first/intermediate reading meets the signed necessary threshold. The bound requires no restriction on the inner-circle planar Fourier order. It does not apply to an unrestricted true field or to a correction with a different latitude dependence.

## Physical regions and precise class

Use product polar coordinates \((r,\theta,\phi,\vartheta)\), \(q=(X,V)\), with positive orthonormal coframe \((dr,r\,d\theta,d\phi,\sin\phi\,d\vartheta)\). Let \(\xi=(e^{14}-e^{23})/\sqrt2\), the unit mixed ASD direction of E46. On the planar axes this frame is interpreted almost everywhere; those axes have measure zero. The compact and blown-up two-form energies agree by conformal invariance. Use the B11 seed \(A^0\) with its original signed residue \(u_1\) and exact corrected end. Put
\[
 S=\{1/2\le\rho=(r^2+\phi^2)^{1/2}\le69/100\},\qquad
 T=\{0\le r\le69/100,\ 5/4\le\phi\le7/4\},
\]
with both angular circles unrestricted. They are disjoint. On S the seed has the source mixed component \(g=\langle P^-dA^0,\xi\rangle\); E46 proves
\[
 \int_S |g|^2dV>3/2000. \tag{2}
\]
On T the seed vanishes identically, since \(\rho\ge5/4>7/10\). [E46, exact source and rational bound](../reviews/E46_SOURCE_POLARIZATION_REPLAY.md) · [B11 support](B11_WIDER_PHYSICAL_FACE.md).

Both sets lie in the actual retained product face. Their planar points have distance at least \(1-69/100=31/100\) from either hole center, exceeding the inner boundary radius plus its rounding allowance \(1/4+1/128\); the outer circle is much farther. The first enlarged tube's latitude band ends at \(\pi/3+5/64<5/4\), and the second begins at \(2\pi/3-5/64>7/4\). S lies below both bands. These are precisely the original chart bands, so T also misses both native metric transitions and attaching charts. No restored or native cap metric is substituted. [Original charts](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md#framed-handles-and-the-two-collar-identifications).

The tested class consists of globally admissible trials \(A=A^0+\eta\) for which a measurable real function \(h(r)\) satisfies
\[
 \langle P^-d\eta,\xi\rangle=h(r)\sin\phi\quad\hbox{on both }S\hbox{ and }T. \tag{3}
\]
Other ASD components are unrestricted, as is the correction outside these regions. Finite energy suffices for the fibrewise argument; smoothness is assumed for the actual trial. More generally the proof allows h to depend on either angular variable, provided it is the same function at the two latitude sets for each fixed remaining coordinate. This is a condition on one actual Hodge component, not a statement that arbitrary extra modes satisfy it.

In particular put \(Y=z_3=\cos\phi\), \(\eta_S=*_{S^2}dY=-\sin^2\phi\,d\vartheta\). On S and T let
\[
 \eta=u(r)Y\,d\theta+v(r)\eta_S.
\]
Direct differentiation gives the \(e^{14}\) coefficient \(-v'(r)\sin\phi\), and the \(e^{23}\) coefficient \(u(r)\sin\phi/r\). Hence (3) holds with \(h=-(v'+u/r)/\sqrt2\). Smoothness at \(r=0\) requires the usual regular Cartesian extension (in particular \(u=O(r^2)\)); this adds no restriction relevant to the lower bound. A cutoff vanishing on the prescribed pole/end neighborhood and equal to one on S and T leaves (3) intact. Arbitrary smooth global extensions over the original caps, rounded faces and corrected end contribute only nonnegative energy outside these regions. The polynomial class E90 corresponds to u=a r², v=c. [Physical polarization](E84_OUTER_CURVATURE_RESPONSE.md#product-annulus-asd-energy-and-its-sharp-lower-bound).

## Fibrewise projection inequality

For fixed r in [0,69/100], let \(I_r=\{\phi\ge0:1/4\le r^2+\phi^2\le(69/100)^2\}\), with an empty interval allowed at an endpoint. Work with the latitude measure \(\sin\phi\,d\phi\). Let \(s(\phi)=\sin\phi\),
\[
 a_r=\|s\|_{I_r}^2,\quad b=\|s\|_{[5/4,7/4]}^2,\quad
 L_r=\langle g(r,\cdot),s\rangle_{I_r}.
\]
Since \(\sin\phi\le\phi\) for the source latitudes,
\[
 a_r\le\int_0^{69/100}\phi^3d\phi
 =\frac{(69/100)^4}{4}<3/50. \tag{4}
\]
For \(5/4\le\phi\le7/4\), the elementary bounds \(3<\pi<22/7\) imply \(|\phi-\pi/2|<1/3\). Thus \(\sin\phi=\cos(\phi-\pi/2)>1-(1/3)^2/2=17/18>9/10\), and
\[
 b>\frac12(9/10)^3=729/2000>6(3/50)>6a_r. \tag{5}
\]
For every real h the mixed energy on the two fibres is
\[
 \|g+hs\|_{I_r}^2+b h^2
 =\|g\|_{I_r}^2-\frac{L_r^2}{a_r+b}
       +(a_r+b)\left(h+\frac{L_r}{a_r+b}\right)^2
 \ge\frac{b}{a_r+b}\|g\|_{I_r}^2
 \ge\frac67\|g\|_{I_r}^2. \tag{6}
\]
The first inequality uses Cauchy–Schwarz \(L_r^2\le a_r\|g\|^2\), and (5) proves the last. It also covers a zero source fibre. Integrating over r and both angular circles with the remaining measure \(r\,dr\,d\theta\,d\vartheta\), and retaining only this one unit ASD component, gives
\[
 e^2\ge\int_{S\cup T}|\langle P^-dA,\xi\rangle|^2dV
 \ge\frac67\int_S|g|^2dV>\frac67\frac3{2000}=\frac9{7000}.
\]
Finally \(9\cdot44799=403191>154000=22\cdot7000\). This proves (1) by exact comparisons. The accompanying Fraction check records the rational constants; the geometry and projection proof are separate premises.

## Consequence and boundary of the result

The signed first/intermediate reading is a necessary test; satisfying it cannot overcome (1) for this profile class. Adding unlimited planar radial resolution to these two spherical degree-one polarizations therefore cannot meet the global original-field error budget. The next correction must change its mixed latitude profile between the source and the source-free belt (or add another component whose total mixed projection does so), while retaining the actual transmission measurements. This can be achieved at the level of local profiles by higher spherical modes or a genuine latitude-dependent source-to-tube extension; neither their global estimate nor a native energy comparison is supplied here. The theorem leaves the actual native ratio, signed samples, independent shell net and full common-u1 223-piece cover open. Both original framed belts, reflected puncture, end and residue, and both opposite prism framings are retained.

## Frozen derivation inputs

[Exact rational checker](../numerics/e94_profile_constants.py). Source identities are byte provenance rather than proof.

- `research-progress/handoffs/REQUEST_E94_E95_LATITUDE_PROFILE_20261129.md` SHA-256 `d1f1b22839b935253c51e678ad065522e26dd68a39af57c8060b0362fe3582ba`
- `reviews/E46_SOURCE_POLARIZATION_REPLAY.md` SHA-256 `9e80d8a56bd9f4adddf92e6f5dd026f770fc8e707b75542924f8cd21f6b3e830`
- `notes/B11_WIDER_PHYSICAL_FACE.md` SHA-256 `23692da5f610d70a29fecf0065719f96a71ae946553ab74fd9e7e54b9ab0beb8`
- `notes/E84_OUTER_CURVATURE_RESPONSE.md` SHA-256 `3a5686ef153904feb4efa0f051a2512320fd8cda4c0792614789faa9b0d34213`
- `numerics/e94_profile_constants.py` SHA-256 `78cd185bbfb7f3cf2c41484c8e7d89c02eca252c65428398a49b0e3125cc4123`
