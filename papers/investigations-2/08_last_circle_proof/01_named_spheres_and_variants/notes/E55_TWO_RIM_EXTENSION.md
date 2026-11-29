# NSV-E55 · Two physical inner rims for all zonal tests

29 November 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E packet designates GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Base `7d7a0b949290`. Inputs are the [frozen request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) (`13c56c297acc`), [B18](B18_PRODUCT_FACE_TRANSMISSION.md) (`8184a86b5d75`), [E51](../reviews/E51_INTERFACE_REPLAY.md) (`2ea17af54d24`), [E52](E52_OUTER_RIM_MODE.md) (`c67be943eb74`), [B11 seed](B11_WIDER_PHYSICAL_FACE.md) (`23692da5f610`), and [E06 geometry](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) (`0718114604f5`). The smooth Riemannian specimen has the original outward orientation, both coordinate framings, reflected puncture, unit pole coefficient \(u_1\), and period-one belt longitude. In \(Y\) only the second cradle is restored, at \(o=3/16\).

Two smooth real one-forms extend through the actual inner rounded and vertical faces of both \(Y\) and the original \(M\). A single shared sequence of spherical coefficients on the two rims matches the complete zonal test family on the fixed product domain. A separate outer longitude supplies the constant test. At the B11 seed, this exact match gives a zero trial trace on the restored cradle and a squared ASD residual \(>0.117\), above \(F_o/44799\).

## Product tests and their boundary values

Write \(q=(X,Y_{\rm pl})\) for the planar point, \(z\in S^2\) for the unit spherical factor, and \(c_\pm=(\pm1,0)\) for the two hole centers. Put \(r_i=|q-c_i|\), \(\theta_i=\arg(q-c_i)\), \(a=17/64\), and \(a_P=dX\wedge dY_{\rm pl}\), \(a_S=dA_{S^2}\). Work on
\[
 D=(F_{1/64}\times S^2)\setminus\operatorname{int} W_{1,o},\qquad
 F_{1/64}=\{|q|\le255/64,\ r_\pm\ge a\}.
\]
Here \(W_{1,o}\) is the full first chart tube through the cut. The compact metric is product on a neighborhood of \(D\). The outward orientation makes \(a_P\wedge a_S\) positive, the inner circle orientations clockwise and the outer circle orientation counterclockwise, each followed by the positive base-sphere orientation. The first tube cut has orientation opposite the filling orientation. The compact and blown-up metrics have the same two-form projection and squared energy. [Signed product and pole conventions](../reviews/E51_INTERFACE_REPLAY.md#product-domain-and-boundary-signs)

Use \(\omega_\pm=(a_P\pm a_S)/\sqrt2\) and the nonnegative scalar Laplacian. For every integer \(\ell\ge1\) set \(\lambda_\ell=\ell(\ell+1)\), \(k_\ell=\sqrt{\lambda_\ell}\), \(Y_\ell(z)=P_\ell(z_3)\) with \(Y_\ell(N)=1\), and \(f_\ell(r)=K_0(k_\ell r)\). Define the smooth exact test on \(D\) as
\[
 \beta_{i,\ell}=
 \frac{ d(\iota_{\nabla (f_\ell(r_i)Y_\ell)}\omega_+) }
 {\lambda_\ell f_\ell(1)}.
\]
The radial equation \(f_\ell''+f_\ell'/r=\lambda_\ell f_\ell\) follows from the integral formula for \(K_0\) by differentiating and integrating the derivative of \(\sinh t\,e^{-k_\ell r\cosh t}\). The spherical equation is \(\Delta_S Y_\ell=\lambda_\ell Y_\ell\). Writing \(f=f_\ell(r_i)\) and \(Y_\ell\) for the angular function, product differentiation gives
\[
 d(\iota_{\nabla(fY_\ell)}\omega_+)
 =\lambda_\ell fY_\ell\,\omega_-
 +\frac{df\wedge *_S dY_\ell-(*_P df)\wedge dY_\ell}{\sqrt2}.
\]
In a positive orthonormal coframe with \(df\) along \(e^1\) and \(dY_\ell\) along \(e^3\), the mixed term has the direction \(e^{14}-e^{23}\). Thus \(\beta_{i,\ell}\) is physically ASD, with \(\langle u_1,\beta_{i,\ell}(p)\rangle=1\) since \(r_i(p)=1\) and \(u_1=\omega_-(p)\). The pure sphere part of \(\beta_{i,\ell}\) is \(-f_\ell(r_i)Y_\ell\,a_S/(\sqrt2 f_\ell(1))\). For \(\beta=\omega_-\) and every \(\beta=\beta_{i,\ell}\), the pole identity therefore requires \(B_\beta(A)=-\pi^2/2\) to make the residual orthogonal to that test, where \(B_\beta(A)=\int_{\partial D}A\wedge\beta\). The B11 seed vanishes on all four cuts. [Bessel integral, DLMF 10.32.9](https://dlmf.nist.gov/10.32.E9) · [Signed pole identity](../reviews/E51_INTERFACE_REPLAY.md#pole-residue-and-stokes-identity)

## Circle average and the shared sequence

On each inner cut use \(C_j=S(z)d\theta_j\), where \(S(z)=\sum_{\ell\ge1}b_\ell Y_\ell(z)\), with the coefficients below. The other inner-rim correction is zero there. In \(C_j\wedge\beta_{i,\ell}\) only the pure sphere part survives. The negative sign in that part cancels the clockwise orientation, so the contribution from the \(j\)-rim is
\[
 \frac{8\pi^2 b_\ell}{\sqrt2(2\ell+1) f_\ell(1)}
 \begin{cases}
 f_\ell(a),&i=j,\\
 g_\ell,&i\ne j,
 \end{cases}
 \qquad
 g_\ell=\frac1{2\pi}\int_0^{2\pi}
 K_0\!\left(k_\ell\sqrt{4+a^2-4a\cos\theta}\right)d\theta .
\]
This uses \(\int_{S^2}Y_nY_\ell\,a_S=4\pi\,\delta_{n\ell}/(2\ell+1)\). The sign inside the cosine switches between the two centers by a rotation, which preserves the average. Equivalently
\[
 g_\ell=I_0(k_\ell a)K_0(2k_\ell).
\]
Indeed the average at radius \(r<2\) is the circular mean, about one center, of a solution of \((\partial_X^2+\partial_{Y_{\rm pl}}^2-k_\ell^2)v=0\) with its source at the other center. Its smooth radial equation and value \(K_0(2k_\ell)\) at \(r=0\) determine the solution \(K_0(2k_\ell)I_0(k_\ell r)\). Uniqueness of the regular radial solution with assigned value follows by integrating \((rv')'=k_\ell^2rv\) twice from zero. In particular \(0<g_\ell<f_\ell(a)\) since the cross distances are at least \(2-a>a\) and \(K_0\) is positive and decreasing by its integral. [Regular solution and normalization, DLMF 10.32.1](https://dlmf.nist.gov/10.32.E1)

For each degree the two-center linear system has eigenvalues \(f_\ell(a)\pm g_\ell>0\) after removing the scalar prefactor. Its right-hand sides agree. Thus both rims have the same coefficient
\[
 \boxed{\, b_\ell=-\frac{(2\ell+1)\sqrt2\, f_\ell(1)}
                         {16(f_\ell(a)+g_\ell)} \,}.
\]
Substitution gives \(-\pi^2/2\) for each center and every degree. The integral for \(K_0\) also gives
\[
 \frac{f_\ell(1)}{f_\ell(a)}\le e^{-k_\ell(1-a)},\qquad
 \frac{g_\ell}{f_\ell(a)}\le e^{-2k_\ell(1-a)}.
\]
In both comparisons one may factor the exponential from the integrand since \(\cosh t\ge1\). Orthogonality to constants ensures zero contribution from these two corrections to \(B_{\omega_-}\).

## All-order extension through the physical faces

Use the smooth step \(H\) of E06, extended by zero and one to the two half-lines. Set \(r_0=69/256\), \(r_1=71/256\), and
\[
 \chi(r)=1-H\!\left(\frac{r-r_0}{r_1-r_0}\right),\qquad
 C_j=\chi(r_j)\mathcal S(z)\,d\theta_j .
\]
The cutoff \(\chi\) equals one near the physical inner rim and on a neighborhood of the test cut. It equals zero for \(r_j\ge r_1<49/100\). In the ambient \((q,z)\) used to round \(F\times D^3\), take
\[
 Z_\ell(z)=\frac1{2\pi}\int_0^{2\pi}
     \big[z_3+i(z_1\cos t+z_2\sin t)\big]^\ell dt,\qquad
 \mathcal S(z)=\sum_{\ell\ge1}b_\ell Z_\ell(z).
\]
The polynomials are real by conjugation with \(t\mapsto t+\pi\). The linear form in the integral has null complex coefficient vector, so \(Z_\ell\) is harmonic, and on the unit sphere it restricts to \(P_\ell(z_3)\) by the Laplace representation. Its integrand has linear factor of modulus at most \(|z|\). Every Cartesian derivative of order \(m\) for \(\ell\ge m\) is bounded in modulus by \(\ell^m(3/2)^{\ell-m}\) on \(|z|\le3/2\), since the absolute value of each coefficient of the linear form is at most one. Using \(k_\ell\ge\ell\), the coefficient bound is
\[
 |b_\ell|\le\frac{\sqrt2(2\ell+1)}{16}e^{-47\ell/64}.
\]
The sum and all its derivative series converge uniformly on \(|z|\le3/2\) by \(\log(3/2)<1/2\). This proves smoothness on an open ambient neighborhood of the actual \(z\)-ball. It also justifies using orthogonality of the \(Y_\ell\) under the boundary integral. [Legendre integral, DLMF 18.10.5](https://dlmf.nist.gov/18.10.E5)

The angular factor \(d\theta_j\) is the smooth planar one-form \(\big[-Y_{\rm pl}\,dX+(X-c_j^X)\,dY_{\rm pl}\big]/r_j^2\) away from \(q=c_j\). All actual inner rounded and vertical faces have \(r_j\ge1/4\). The entire rounding for that rim has \(r_j\le1/4+1/128<r_0\). Restricting the ambient formula therefore gives a smooth one-form through the whole rounded transition and on the vertical \(S^1\times D^3\), where \(\chi=1\). The curvature there is \(d\mathcal S\wedge d\theta_j\), which is nonzero, for example at \(z=0\) where \(d\mathcal S=b_1\,dz_3\). No boundary matching of the compact metric in two different coordinate systems is needed for this restriction.

The two supports are disjoint. Every enlarged belt chart has \(r_j\ge1-5/64>r_1\) and \(|q|\le2+5/64\). Thus the inner modes vanish on neighborhoods of both attaching charts, the removed first tube and \(W=W_{2,o}\). They extend by zero over both original caps on \(M\) and the common first cap and restored cradle on \(Y\). They also vanish on a neighborhood of the B11 source support and the E47 mixed source region: where \(C_j\) can be nonzero, \(|q|\ge1-r_1=185/256>18/25\), and the product pole radius \(\rho\) is at least \(|q|\). The whole inner radial transition from \(r_0\) to \(r_1\) lies in unchanged product, with full circles and spheres and clearance from the rounding. [Marked charts and rounded faces](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Compact mixed support](E47_MIXED_SOURCE_CORRECTION.md#compact-support-and-hodge-laplacian)

## Outer period and squared residual

Take the broad E52 ramp \(\eta=\chi_o(|q|)\,d\arg(q)\) with transition endpoints \(a_o=209/100\), \(b_o=127/32\), zero below \(a_o\), one in the scalar factor above \(b_o\), and coefficient \(\mu=1/(8\sqrt2)\). It vanishes near both belt charts, the pole support and both inner modes. The only cut where \(\eta\) is nonzero is the outer cut, where its restriction is closed. There \(\beta_{i,\ell}=d\alpha_{i,\ell}\) with \(\alpha_{i,\ell}\) globally defined on the cut, so \(\int\eta\wedge d\alpha_{i,\ell}=0\) by Stokes. The same outer cut contributes \(-4\sqrt2\pi^2\) to \(B_{\omega_-}(\eta)\), since it is counterclockwise and the planar-area restriction vanishes. For the trial
\[
 A=A^0+C_++C_-+\mu\eta
\]
this proves \(B_{\omega_-}(A)=B_{\beta_{i,\ell}}(A)=-\pi^2/2\) for both centers and every positive degree. The trial has the exact B11 pole primitive on the end. Its finite ASD residual is orthogonal in \(L^2(D)\) to every indicated test by E51, and hence to their closed linear span. [E52 broad ramp and constant period](E52_OUTER_RIM_MODE.md#geometry-sign-and-cost)

There is an explicit residual lower bound for these supports at the B11 baseline. On each full product annulus \(a\le r_j\le r_1\),
\(dC_j\) is decomposable with a factor \(d\theta_j\), so \(|P^-dC_j|^2=|dC_j|^2/2\). Integrating around the circle and over the sphere, the sum of the squared residuals of the two modes on these annuli is exactly
\[
 8\pi^2\sum_{\ell\ge1}\frac{b_\ell^2}{2\ell+1}
 \int_a^{r_1}\frac{\chi'(r)^2+\lambda_\ell\chi(r)^2}{r}\,dr .
\]
The degree-one term alone gives a strict lower bound. Indeed, \(f_1(1)>\exp(-5/2)>1/16\) by restricting the \(K_0\) integral to \(0\le t\le1\), using \(\cosh1<5/3\) and \(k_1<3/2\). The upper bound \(K_0(x)\le e^{-x}\sqrt{\pi/(2x)}\), from \(\cosh t\ge1+t^2/2\), gives \(f_1(a)<3\) since \(k_1a>1/4\). Together with \(g_1<f_1(a)\), these imply \(|b_1|>\sqrt2/512\). Weighted Cauchy–Schwarz using \(\chi(a)=1\) and \(\chi(r_1)=0\) gives \(\int_a^{r_1}\chi'^2\,dr/r\ge2/(r_1^2-a^2)\). Thus the inner annuli contribute more than \(8\pi^2/1251\). The outer transition, disjoint from these annuli and the seed support, contributes at least \(\pi^2/[16(b_o^2-a_o^2)]\) by the same weighted inequality applied to \(\chi_o\). Their sum is \(>117/1000\) using \(157/50<\pi\). The estimate need not evaluate the additional curvature on the inner rounded and vertical pieces.

This fixed trial satisfies the whole zonal family and the constant period despite \(e^2>0.117>22/44799\). Its tangential trace and curvature on \(W\) vanish, whereas the true restored field has \(F_o>0\). The moments tested here are integrated interface pairings. The actual true normalized trace, the signed samples in the native shell, and the native cap ratio are left undetermined by these pairings. The squared residual bound pertains to the stated correction of the B11 seed with these supports. [True trace and native comparison](E11_RESTORED_CRADLE.md#exact-end-matching-and-the-positive-restored-flux)
