# NSV-E56 · Exact interface tests and smooth two-rim repair

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Independent fixed E review. Actual serving variant and effort are unavailable. Base \(\mathtt{7d7a0b949290}\) plus the [R32/R33 freeze](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) (\(\mathtt{13c56c297acc}\)), [B18](../notes/B18_PRODUCT_FACE_TRANSMISSION.md) (\(\mathtt{81dd1479a48d}\) at intake) and [E51](E51_INTERFACE_REPLAY.md) (\(\mathtt{2ea17af54d24}\) at intake). This review uses the original smooth outward-oriented Riemannian minus specimen, both coordinate framings, the reflected puncture, its residue \(u_1\), and the longitude of period one. Only the second cradle is restored in \(Y\). Norms and pointwise pairings on the product are taken in the unblown metric. Chiral splitting and squared two-form energy are conformally invariant.

## Exact tests on the retained product

Write \(a_P=dX\wedge dY\), \(a_S=dA_{S^2}\), and \(\omega_\pm=(a_P\pm a_S)/\sqrt2\). Retain the domain \(D\) of E51 with inner cut radius \(a=17/64\), outer radius \(255/64\) and the first tube removed through \(o=3/16\). Set \(c_1=(-1,0)\), \(c_2=(1,0)\) and \(r_j=|q-c_j|\). For any integer \(l\ge1\), let \(Y_l=P_l(z_3)\) on the unit sphere with north pole \(N\), \(\lambda=l(l+1)\), \(k=\sqrt\lambda\), and \(f(r)=K_0(kr)\). Normalize \(P_l(1)=1\). The compact source pole is \(p=(0,N)\), with \(u_1=\omega_-(p)\) in its positive compact chart.

In the sign convention \(\Delta_{\rm div}=\operatorname{div}\nabla\), \(f''+r^{-1}f'=\lambda f\) and \(\Delta_S Y_l=-\lambda Y_l\). The radial equation follows by integrating the derivative of \(\sinh t\,e^{-kr\cosh t}\), and the spherical equation follows from the Legendre equation. Hence \(f(r_j)Y_l\) is harmonic on a product neighborhood of \(D\). [Bessel integral](https://dlmf.nist.gov/10.32.E9) · [Legendre equation](https://dlmf.nist.gov/18.8.T1)

The test and a specific primitive are
\[
 \gamma_{j,l}
 =\frac{\iota_{\nabla(f(r_j)Y_l)}\omega_+}{\lambda f(1)},\qquad
 \beta_{j,l}=d\gamma_{j,l}
 =\frac{fY_l}{f(1)}\omega_-
  +\frac{d_Pf\wedge *_S dY_l- *_P d_Pf\wedge dY_l}
        {\sqrt2\lambda f(1)} .
\]
The product two-dimensional stars satisfy \(\iota_{\nabla u}a=*du\). Differentiating the two components of the contraction gives the two traces of the planar and spherical Hessians and the two displayed mixed terms. The four-dimensional star interchanges the two mixed terms before their subtraction. This proves physical ASD as well as exactness. At \(p\), \(r_j=1\), \(Y_l(N)=1\) and \(dY_l(N)=0\) by rotational invariance. Consequently \(\beta_{j,l}(p)=u_1\) pointwise for both centers and every degree.

Let \(\Gamma_0,\Gamma_-,\Gamma_+,\Gamma_b\) denote the outer rim, the two inner rims and the first tube cut. The first parameter in each rim chart is the counterclockwise planar angle. In those charts the integration signs are \(+,-,-\), respectively. On \(\Gamma_b\) the parametrization \((t,n)\mapsto\Phi_1(t,(1+o)n)\) has sign \(-\) for \(dt\wedge dA_n\). The restored second mark is interior to \(D\). For every admissible \(A\) each of the four integrals is a signed curvature sample on its own closed three-manifold:
\[
 C_{\Gamma;j,l}(A)=\int_\Gamma \iota_\Gamma^*dA\wedge\iota_\Gamma^*\gamma_{j,l}
                 =\int_\Gamma \iota_\Gamma^*(A\wedge\beta_{j,l}).
\]
Here \(\iota_\Gamma\) is the inclusion and the orientation signs above apply to both expressions. The equality follows by integrating \(d(A\wedge\gamma_{j,l})\) on \(\Gamma\). Each exact-test sample is invariant under every closed shift of \(A\), including the allowed global longitude. For the parallel test \(\omega_-\), the total is invariant under that longitude and the individual rim periods can depend on its coefficient. A single-valued exact gauge preserves each rim period, so the choice of representative of the same global cohomology class has no effect.

Apply Stokes to \(D\setminus B_\rho(p)\) and use \(dA\wedge\beta_{j,l}=-\langle P^-dA,\beta_{j,l}\rangle dV\). In the positive compact chart the leading numerator of \(A\) is \(\iota_yu_1/(2|y|^4)\). The outward-from-the-ball integral against the constant value \(\beta_{j,l}(p)\) is \(-\pi^2/2\) by Euclidean Stokes. The test is smooth at \(p\), and E51's lower-order primitive estimates give vanishing errors. Thus
\[
 \langle P^-dA,\beta_{j,l}\rangle_{L^2(D)}
   =-\sum_{\Gamma=\Gamma_0,\Gamma_-,\Gamma_+,\Gamma_b}
                  C_{\Gamma;j,l}(A)-\frac{\pi^2}{2}.
\]
For \(A_Y\) the sum is \(-\pi^2/2\); the separate values on the four cuts of this true field are unspecified. A trial with zero tangential curvature at each cut has zero exact-test samples. In particular the E52 outer angular mode is flat on the outer cut and vanishes on the other three. It contributes no exact-test sample even when it repairs the parallel-test total.

## Norm bound and tested degrees

The mixed summands in \(\beta_{j,l}\) are orthogonal, as are the mixed and pure parts. Their squared norm is \(f'^2|dY_l|^2/(\lambda^2 f(1)^2)\), with the pure squared norm \(f^2Y_l^2/f(1)^2\). Over a full sphere, \(\int Y_l^2=4\pi/(2l+1)\) and \(\int|dY_l|^2=\lambda\int Y_l^2\). Integrating on the infinite exterior of the circle \(r_j=a\), times the full sphere, therefore gives the following ceiling for \(\|\beta_{j,l}\|_D^2\):
\[
 E_l=\frac{8\pi^2}{(2l+1) f(1)^2}
       \int_a^\infty r(f^2+f'^2/\lambda)\,dr
     =\frac{8\pi^2 a K_0(ka)K_1(ka)}
                   {(2l+1)\,kK_0(k)^2}.
\]
Indeed \((rff')'=r(f'^2+\lambda f^2)\), \(f'=-kK_1(kr)\), and the term at infinity vanishes by exponential decay. With zero total exact-test sample, Cauchy–Schwarz gives \(e^2=\|P^-dA\|_Y^2\ge\pi^4/(4\|\beta_{j,l}\|_D^2)\). The comparison for \(F_o<22\) is therefore to the squared norm threshold \(T=\pi^4\,44799/88\), which lies in \((49488,49669)\).

Here is an independent elementary enclosure. In the integral representations for \(K_0(x),K_1(x)\), substitute \(v=\cosh t-1\). After extracting \(e^{-x}\), the integrands become \(e^{-xv}(2v)^{-1/2}(1+v/2)^{-1/2}\) and the same expression times \(1+v\). Use
\[
 e^{-v/4}\le(1+v/2)^{-1/2}\le 1-v/4+3v^2/32.
\]
The lower inequality follows from the logarithm bound; the upper is Taylor's formula with a negative third derivative. In units \(e^{-x}\sqrt{\pi/(2x)}\), the upper multipliers for \(K_0,K_1\) are
\[
 U_0(x)=1-\frac1{8x}+\frac9{128x^2},\qquad
 U_1(x)=1+\frac3{8x}-\frac{15}{128x^2}+\frac{45}{256x^3}.
\]
The lower bound for \(K_0(k)\) is \(e^{-k}\sqrt{\pi/(2(k+1/4))}\). These give strict rational upper ceilings for \(E_l\) in degrees \(1,\ldots,7\), in order,
\[
 915,\quad 491,\quad 802,\quad 1866,\quad 5102,\quad 15295,\quad 48711.
\]
For reproducibility, enclose \(k\) between \(m/10^4\) and \((m+1)/10^4\), where \(m=\lfloor\sqrt{10^8 l(l+1)}\rfloor\). In \(U_i(ka)\) use the lower \(k\) for positive inverse-power terms and the upper \(k\) for negative ones. The remaining multiplied bound is \(8(22/7)^2(k_{\rm up}+1/4)e^{2k_{\rm up}(1-a)}/((2l+1)\lambda)\). Upper-bound the exponential by the sum through degree 60 and the positive term of degree 61 divided by \(1-2k_{\rm up}(1-a)/62\). The assignments and comparisons use rational arithmetic. Thus zero aggregate sample is excluded at the desired residual accuracy for each center and each degree one through seven.

For \(l\ge8\) the actual domain contains the full spherical product over \(a\le r_j\le h=1/2\): it clears the opposite hole, outer rim and enlarged belt footprints. Its squared norm is the difference of the two radial boundary expressions in \(E_l\), at \(a\) and \(h\). Use the \(K_0\) lower bound on both factors at \(a\) and \(K_1\ge K_0\). For the discarded tail at \(h\), use the cruder upper multipliers \(1\) and \(1+1/(2kh)\) obtained by replacing \((1+v/2)^{-1/2}\) by \(1\). The ratio of the tail upper bound to the inner lower bound, before the common denominator, is at most
\[
 e^{-2k(h-a)}(1+1/(2kh))(1+1/(4ka))<1/16
\]
for \(k\ge8\). Indeed \(2k(h-a)\ge15/4\) and the two rational factors are at most \((9/8)(19/17)\); the exponential series through degree four suffices. With \(K_0(k)\le e^{-k}\sqrt{\pi/(2k)}\) in the denominator, the resulting lower bound is
\[
 \|\beta_{j,l}\|_D^2>\frac{15}{16}
       \frac{8\pi^2}{\sqrt{4k^2+1}}\frac{a}{ka+1/4}
          e^{2k(1-a)}.
\]
The logarithmic derivative of the right side exceeds \(2(1-a)-2/k>0\). At \(k=8\) the rational substitutions \(\pi^2>9\), \(\sqrt{257}<17\), and \(e^{47/4}>(27/10)^{11}(1+3/4+(3/4)^2/2)\) give a value above \(50000\). Thus the individual zero-sample Cauchy bound for every degree \(l\ge8\) falls below \(22/44799\). A smaller tolerance from a sharper true flux bound, or information from a joint Gram test, would give a different comparison.

## Two actual rims and one flat outer correction

Use the E55 cutoff \(\chi=1-H((r-r_0)/(r_1-r_0))\) with \(r_0=69/256,\ r_1=71/256\), \(H(t)=b(t)/(b(t)+b(1-t))\) and \(b(t)=e^{-1/t}\) for \(t>0\), zero otherwise. Thus \(\chi=1\) on a neighborhood of the cut \(r=a\), and vanishes for \(r\ge r_1\). Let \(\theta_j=\arg(q-c_j)\) where \(d\theta_j\) has planar period \(2\pi\). For \(z\) in the actual ambient \(D^3\) define the zonal solid harmonic \(Z_l(z)=|z|^l P_l(z_3/|z|)\), interpreted as a homogeneous harmonic polynomial at the origin, and set
\[
 H_j(z)=\sum_{l\ge1}h_{j,l} Z_l(z),\qquad
 \eta_j=\chi(r_j)H_j(z)\,d\theta_j .
\]
The angular one-form is smooth wherever this formula is used because \(r_j\ge1/4\). Pull back from the ambient product to the retained boundary, including its complete rounded inner side and its old vertical face \(r_j=1/4,\ z\in D^3\). The latter has \(d\eta_j=dH_j\wedge d\theta_j\), which extends at \(z=0\) by the solid harmonics. The supports are disjoint and satisfy \(|q|\ge185/256>18/25\), so they clear the entire B11 seed and the E47 mixed correction. The planar distance from either center to either projected belt circle is at least \(1\), so the supports clear both enlarged marked charts of width \(5/64\). Extend by zero on the inserted caps and across these charts. This makes smooth actual forms both on \(Y\) and on the original \(M\). A cutoff going out to \(0.49\) could intersect the full B11 support, for example over \(q=(0.6,0)\) near the north pole of the sphere factor. [Original geometry and rounding](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) · [Rounded and vertical charts](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#3-exterior-faces-and-rounded-charts)

On \(\Gamma_i\) at \(r_i=a\), only \(\eta_i=H_i(N')d\theta_i\) is present, where \(N'\) denotes the sphere variable. Wedging with \(\beta_{j,l}\) kills the mixed and planar terms since the rim has only one planar tangent. Its sphere term is \(-f(r_j)Y_l a_S/(\sqrt2 f(1))\). The sign of the inner boundary also is negative. Thus the sample at \(\Gamma_i\) equals
\[
 C_{\Gamma_i;j,l}(\eta_i)
  =\frac{4\sqrt2\,\pi^2}{(2l+1)f(1)}
      \left(\frac1{2\pi}\int_0^{2\pi}f(r_j(\theta_i))\,d\theta_i\right)h_{i,l}.
\]
Equivalently the tangential curvature is \(d_S H_i\wedge d\theta_i\). In \(d\eta_i\wedge\gamma_{j,l}\) only the \(*_S dY_l\) term survives. Integrating \(d_S H_i\wedge *_S dY_l\) on the sphere recovers the factor \(\lambda \int H_iY_l\), including the same sign from the inner orientation. These are genuine nonflat traces.

The average is \(f(a)\) at the same center. For opposite centers, the circular mean \(m(s)\) of \(f(r_j)\) around \(c_i\) solves \(m''+m'/s=\lambda m\) for \(0<s<2\), with \(m(0)=f(2)\) and \(m'(0)=0\). This follows by averaging the planar equation, whose angular second derivative has zero integral. The regular solution is \(m(s)=I_0(ks)f(2)\), as also obtained from the even power series. Put \(B_l=I_0(ka)K_0(2k)\), so \(0<B_l\le f(2-a)<f(a)\) by the strict decrease of \(K_0\). For each \(l\), orthogonality of the spherical degrees gives the matrix
\[
 \begin{pmatrix}f(a)&B_l\\B_l&f(a)\end{pmatrix}
 \binom{h_{1,l}}{h_{2,l}}
    =-\frac{(2l+1) f(1)}{8\sqrt2}\binom1{1}.
\]
Its symmetric and antisymmetric eigenvalues \(f(a)\pm B_l\) are strictly positive. Hence the coefficients for equal targets are equal and negative:
\[
 h_{1,l}=h_{2,l}=-\frac{(2l+1)K_0(k)}
                          {8\sqrt2\,\big[K_0(ka)+I_0(ka)K_0(2k)\big]}.
\]
The simultaneous repair is symmetric under the planar half-turn exchanging the two holes and under sphere rotations preserving the polar axis. For either test, the same-center and crossed samples of the repair are \(-\pi^2/2\) times \(f(a)/(f(a)+B_l)\) and \(B_l/(f(a)+B_l)\), respectively. Its outer and first-tube exact-test samples vanish.

The \(K_0\) integral gives \(K_0(k)/K_0(ka)\le \exp[-k(1-a)]\). The same estimate gives \(B_l/f(a)\le\exp[-2k(1-a)]\). Since \(|P_l|\le1\) on \([-1,1]\), the series converge absolutely on every closed ball of radius smaller than \(e^{1-a}\). Their harmonic polynomial terms also converge with every derivative on each smaller ball. For example, represent a harmonic polynomial as its convolution with a fixed smooth radial unit-integral kernel supported in the gap between the two balls, by the spherical mean value identity. Differentiating this convolution bounds each derivative there by a fixed constant times the term's supremum on the larger ball. E55's integral construction provides the same solid harmonics, by the Laplace integral on the unit sphere and homogeneity. This proves smooth extension past the ambient unit ball, through the corner and across the vertical center. The curvature is nonzero on each vertical piece at \(z=0\) because \(dH_j(0)=h_{j,1}dz_3\) with \(h_{j,1}\ne0\). The resulting compact correction has finite energy. [Legendre integral](https://dlmf.nist.gov/18.10.E5)

The inner modes have zero sphere mean and contribute zero to the parallel test. Use the broad E52 ramp \(\eta_{\rm out}=\chi_{\rm out}(|q|)d\arg(q)\) with radial interval \([209/100,127/32]\) and coefficient \(1/(8\sqrt2)\). On the outer cut its period against \(\omega_-\) is \(-4\sqrt2\pi^2\) before multiplication, by the positive outer orientation. Its tangential curvature vanishes there, and it vanishes at all three other cuts. Consequently its parallel-test contribution is exactly \(-\pi^2/2\) and its exact-test contributions are zero in every degree. The original B11 seed is zero on all four cuts. The combined trial with the three rim forms therefore meets the constant test and all frozen two-center zonal tests simultaneously. [Outer physical ramp](../notes/E52_OUTER_RIM_MODE.md)

## Producer checks and the realized residual

The [E54 formulas and sign bounds](../notes/E54_MULTIPOLE_BOUNDS.md) agree with the reconstruction above. In its separate Bessel ceiling \(K_1(x)/Q(x)\le1+3/(8x)\), for \(Q(x)=e^{-x}\sqrt{\pi/(2x)}\), the pointwise comparison \((1+v)(1+v/2)^{-1/2}\le1+3v/4\) follows by squaring, multiplying by \(1+v/2\), and comparing polynomial coefficients. Its denominator bounds are positive on the stated range. The high-degree annulus comparison uses a decreasing tail factor, and its rational factor is bounded above by \(5/4\) already at \(k=8\). The supplied rational checker passed all the displayed finite norm and sign inequalities and the lower calculation at degree eight. The E54 working-note SHA-256 prefix at replay is \(\mathtt{bca1888b547f}\).

The [E55 coefficients and physical extension](../notes/E55_TWO_RIM_EXTENSION.md) agree with the reconstruction, with \(b_l=h_{j,l}\). On each of its actual product annuli \(a\le r\le r_1\), the curvature is \((\chi' H_j\,dr+\chi d_S H_j)\wedge d\theta_j\). It is decomposable, so its squared ASD norm is one half of the full squared norm. Since \(|d\theta_j|=1/r\) and \(dr\) is orthogonal to the sphere, the combined squared ASD energy of the two annuli is
\[
 8\pi^2\sum_{l\ge1}\frac{b_l^2}{2l+1}
     \int_a^{r_1}\frac{\chi'^2+\lambda\chi^2}{r}\,dr .
\]
For \(l=1\), restricting the \(K_0(\sqrt2)\) integral to \(0\le t\le1\) with \(\cosh 1<5/3\) gives \(f(1)>1/16\). The bound \(f(a)<3\) follows from \(ka>1/4\) and \(K_0(x)\le e^{-x}\sqrt{\pi/(2x)}\). Together with \(B_l<f(a)\), this yields \(|b_1|>\sqrt2/512\). Weighted Cauchy–Schwarz gives \(\int_a^{r_1}\chi'^2\,dr/r\ge2/(r_1^2-a^2)\), and \(r_1^2-a^2=417/65536\). The two annuli thus contribute \(>8\pi^2/1251\). The disjoint outer ramp contributes \(\ge \pi^2/[16((127/32)^2-(209/100)^2)]\), by the same weighted inequality and the outer coefficient. Their sum is \(>117/1000\) using \(\pi>157/50\). These supports clear the seed and one another on the regions of integration. This confirms E55's lower bound for the specified trial, without needing an energy estimate through the rounded metric. The E55 working-note SHA-256 prefix at replay is \(\mathtt{0b896f185d4d}\).

## Scope of the moment match

The total exact-test values of the exhibited trial coincide with those of \(A_Y\). The allocation between the cuts above applies to the exhibited trial. Each exact test has zero pairing with its ASD residual on \(D\), as does the constant test. These moment equalities admit nonzero residuals, including changes of a primitive compactly supported in the interior of \(D\). The tests are also distinct from the signed samples on the actual native shell. All three rim corrections are identically zero near \(W_o\) and its trace surface, so adding them to any prior trial leaves that trial's native trace and response identical. For the B11 seed plus just these three rim corrections, \(P^+dA=0\) on \(W_o\). B10's same-field identity yields \(e^2\ge F_o>0\) for this trial, despite its aggregate moment match. The strict test \(D_{\min}/F_o<1+2/44799\) concerns the true nonzero trace and still requires its energy comparison. [Restored same-field identity and native comparison](../notes/B10_COLLAR_CURRENT_AND_TRACE_ENCLOSURE.md)
