# B28 · The outer response must reach an intermediate circle

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead preserved; actual serving variant and effort unavailable. Working input `11a908aed71c`, [B27 decision](../brainstorm/notes/B27_OUTER_CURVATURE_AND_NATIVE_GENUS_20261129.md), and the [frozen replay addendum](../research-progress/handoffs/REQUEST_E82_ADDITIONAL_TRUNCATION_20261129.md). This is a working analytic bound pending E86; it imports the already replayed E79 quadrupole and E57 integral enclosures. The E84 producer independently identified the truncation argument; this note supplies a sharper constant and the necessary signed transmission measurement.

On the original singly restored smooth Riemannian specimen, keep both ordered coordinate-framed native belts, reflected radius-1/16 puncture, original pole and signed unit residue u1, exact corrected end, and restored cut o=3/16. No statement transports these marks or identifies the smooth sphere. The order-11 and order-17 opposite prism framings remain separate unresolved cases.

## A global residual bound from an inner subdomain

Put b=209/100 and let D_b be the product domain of B18 truncated by |q|<=b. Retain both inner circles of radius a=17/64 about (+/-1,0), and remove the original first tube through o=3/16. The enlarged tube footprints lie in |q|<=2+5/64<b, so this truncation has all four closed interfaces, with the new outer circle oriented counterclockwise. The physical product metric is unchanged near D_b and the pole is interior. [Original geometry](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Four-cut normalization](B18_PRODUCT_FACE_TRANSMISSION.md)

Use exactly E79's degree-one test. For k=sqrt(2), write f(r)=K0(kr), w=-f', B=f+w/r, Q_+/-=B(r_+/-)cos(2theta_+/-), and

\[
 C_X=-\frac{B'(2)}{k\sinh k},\quad C_V=-B(2)-C_X\cosh k,\quad
 \psi=Q_++Q_-+C_X\cosh(kX)+C_V\cosh(kV).
\]

The spherical harmonic is Y=z3. Let xi=iota_grad(psi Y) omega_+/(2psi(0)), beta=d xi, with omega_+=(dX wedge dV+dA_S)/sqrt(2). Then beta is smooth exact ASD on D_b and beta(p)=u1. Its intrinsic inner-circle Fourier components and radial derivatives in orders 0 and 1 vanish. Consequently it annihilates **all** inner tangential curvatures of planar order |m|<=1, with unrestricted spherical dependence and no reflection hypothesis. This includes E76's three amplitudes and all higher spherical zonal modes of E55. [Independent quadrupole construction](../reviews/E79_FINITE_ANGULAR_REPLAY.md#quantitative-test-at-angular-order-one)

For a globally admissible trial A with the same pole/end put e²=||P^-dA||²_Y. Define the signed curvature measurements

\[
 J_b(A)=\int_{|q|=b\times S^2}j^*dA\wedge\xi,
 \qquad J_1(A)=\int_{\Gamma_1}j^*dA\wedge\xi .
\]

The first-tube orientation is outward from D_b, opposite its filling orientation. The pole identity is valid on the smaller domain with the same residue. For inner curvatures in the above order class it gives

\[
 \left|J_b(A)+J_1(A)+\frac{\pi^2}{2}\right|
 \le\|\beta\|_{D_b}\,\|P^-dA\|_{D_b}
 \le\sqrt{8400}\, e. \tag{1}
\]

The strict norm bound used here is proved below. In particular if J_b+J_1=0, even with arbitrary curvature outside this circle and arbitrary interior corrections preserving these traces,

\[
 e^2>\frac{\pi^4}{33600}>0.00289>
 \frac{22}{44799}>\frac{F_o}{44799}. \tag{2}
\]

This is a bound on the **global** restored residual from a retained subdomain; no omission of rounded faces, caps or corrected-end errors can reduce it. A new outer mode beginning beyond b, with zero degree-one trace near b, cannot escape (2) while the first cut is flat and the inner class remains as above. The conclusion does not assume that its amplitudes are small, that its outer trace is flat, or that its global response is optimized. An additional correction already nonflat at b is a different class and must retain J_b in (1).

For the true-field accuracy target e²<F_o/44799, (1) instead requires

\[
 J_b(A)+J_1(A)<-\frac{\pi^2}{2}
       +\sqrt{\frac{8400\cdot22}{44799}}<-2.9. \tag{3}
\]

Thus the next first-tube or coupled outer trial has an explicit signed measurement to supply before its global residual can pass. For the true restored field, keep its own generally nonzero higher-angular inner contribution J_in: the exact equation is J_in+J_b+J_1=-pi²/2. No restriction of the true inner trace to order one has been asserted. The integrated measurement is neither a signed native shell sample nor the native cap energy.

## The sharper norm uses only rational comparisons

For the planar energy E_U(v)=integral_U(v²+|grad v|²/2), spherical integration gives

\[
 \|\beta\|_{D_b}^2\le\frac{4\pi}{3\psi(0)^2}E_{U_b}(\psi),
\]

where U_b is the disk of radius b with the two inner holes removed. Removing the first tube only decreases the norm. E79, using E57's explicit positive-integral enclosures, proves

\[
 \psi(0)>1.224=153/125,\quad |C_X|+|C_V|<1/4,
 \qquad E_{r\ge a}(Q_\pm)<612<25^2.
\]

These quantities do not depend on the outer radius. Each singular term may be bounded on its full one-hole exterior. The entire terms may instead be bounded on the radius-b disk. For either coordinate direction,

\[
 E_{|q|\le b}(\cosh(kX))
 =\int_{|q|\le b}\cosh(2kX)\,dX\,dV
 =\pi b^2\sum_{j=0}^{\infty}
       \frac{(2b^2)^j}{j!(j+1)!}<300<18^2. \tag{4}
\]

The first equality uses cosh²+sinh²=cosh(2kX); expanding the exponential and integrating the circle and radial powers proves the positive series. Equivalently it follows from the circular integral for I0 and termwise radial integration. [DLMF 10.32.1](https://dlmf.nist.gov/10.32.E1) · [DLMF 10.25.2](https://dlmf.nist.gov/10.25.E2)

For an explicit rational check let x=2b² and t_j=x^j/[j!(j+1)!]. Sum through j=30 and bound the tail by t_31/(1-x/(32*33)); every subsequent ratio is no larger than x/(32*33)<1. Replace pi by 22/7. This yields an upper bound below 263, hence proves the deliberately looser 300 in (4). The triangle inequality for sqrt(E), followed by rational arithmetic, now gives

\[
 \|\beta\|_{D_b}^2
 <\frac{4(22/7)}{3(153/125)^2}(2\cdot25+18/4)^2
 <8400.
\]

The elementary rational bounds 3.14159<pi<22/7 prove (2). For (3), let p=3.14159 and square the positive rational p²/2-29/10: its square exceeds 8400*22/44799. The [exact arithmetic record](../numerics/b28_intermediate_bound.py) checks these strict comparisons using Fraction, without floating-point decisions. The E57 interval integrals are shared inherited inputs, not newly independent Bessel quadrature. [Original enclosure](../reviews/E57_DIPOLE_REPLAY.md#numerical-enclosure)

## Decision and remaining geometric input

E84 supplies a real nonflat outer response and an actual physical extension; its four fitted readings alone cannot certify accuracy. Equation (2) excludes the separated outer repair with first-order inner curvature and zero intermediate/first contribution. Continue with a first-tube trace or a source-coupled field crossing b that supplies (3), or higher inner angular data whose contribution appears in the same equation. A successful signed reading is only a necessary test. The full original restored residual, native filling primal/dual or inverse-energy estimate, signed native moments, independent shell-net allowance and complete common-u1 223-piece cover remain required. No new joining word or strict genus saving follows.

## Input identity

SHA-256 identifies the inspected bytes, not their correctness.

| Input | SHA-256 |
| --- | --- |
| `research-progress/handoffs/REQUEST_E82_ADDITIONAL_TRUNCATION_20261129.md` | `83eb1250e0b04f038da05cfcdccb0c7d10dc7d3c2c94f99c1a84d39ae6eada3c` |
| `notes/B18_PRODUCT_FACE_TRANSMISSION.md` | `33d83807ffbfe849ad26bc0b511bd6d0bba58bd50b7b8471fc9daf3bddb95217` |
| `notes/B19_CURVATURE_MOMENTS_AND_RIMS.md` | `5a88a98db39eeed6529776fa587d843d234f6308eb11c385576ad9262e0791bd` |
| `reviews/E57_DIPOLE_REPLAY.md` | `0d6f082de1a085efc32516cb3e113228e3db64f11db6fdc578546179ba72b4b6` |
| `reviews/E79_FINITE_ANGULAR_REPLAY.md` | `4e752a1e8df7128b99ba6a2c5f77427f2c5ba559ff200255a06e54bf1cbc57bc` |
| `numerics/b28_intermediate_bound.py` | `619733a1a5431c7caa945e602201d289fb16589a45521f1a682757c59511d4ae` |
