# NSV-E54 · Exact ASD multipole bounds at the inner rims

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving model and effort are unavailable. Base 7d7a0b949290 plus the fixed E54 request and the original restored geometry. Inputs are the [frozen request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) (SHA-256 prefix 13c56c297acc), [B18](B18_PRODUCT_FACE_TRANSMISSION.md) (8184a86b5d75), and [E51](../reviews/E51_INTERFACE_REPLAY.md) (2ea17af54d24). The estimates use the original smooth outward-oriented Riemannian minus specimen with the second cradle restored in \(Y\), its two original coordinate framings, reflected puncture, unit pole coefficient \(u_1\), and period-one longitude. All energies are for two-forms on the same restored specimen in the compact metric or its original conformal blow-up.

## Test and pole normalization

Use the compact product domain \(D\) and its four outward boundary components from E51. Write \(\mu=dX\wedge dY\) and \(\nu=dA_{S^2}\) with product orientation \(\mu\wedge\nu\), and \(\omega_\pm=(\mu\pm\nu)/\sqrt2\). For either hole center \(c=(\pm1,0)\) put
\[
 a=17/64,\quad r=|q-c|,\quad x=\cos\phi,\quad
 Y_l=P_l(x),\quad \lambda=l(l+1),\quad k=\sqrt{\lambda},\quad
 f(r)=K_0(kr),\quad l\ge1 .
\]
The pole is \((0,N)\). The compact form \(u_1\) there is \(\omega_-(p)\). The Legendre equation with \(P_l(1)=1\) yields \(\Delta_{\mathrm{div},S^2}Y_l=-\lambda Y_l\), and \(\int_{S^2}Y_l^2\,\nu=4\pi/(2l+1)\). Here \(\Delta_{\mathrm{div}}=\operatorname{div}\nabla\). The unit round sphere and the full angular integrals are essential to these constants. [DLMF 18.3.1](https://dlmf.nist.gov/18.3.T1) · [DLMF 18.8.1](https://dlmf.nist.gov/18.8.T1) · [Original product pole coordinates](B11_WIDER_PHYSICAL_FACE.md)

For \(t>0\), \(K_j(t)=\int_0^\infty e^{-t\cosh u}\cosh(ju)\,du\) for \(j=0,1\). Differentiation gives \(K_0'=-K_1\). Integrating the derivative of \(e^{-t\cosh u}\sinh u\) gives \(K_0''+t^{-1}K_0'=K_0\), so the planar \(\Delta_{\mathrm{div}}\) sends \(f\) to \(\lambda f\). The integrals are positive and the derivatives are smooth for \(t>0\). [DLMF 10.32.9](https://dlmf.nist.gov/10.32.E9)

Define the smooth one-form and its exact derivative on a neighborhood of \(D\) by
\[
 \alpha_{c,l}=\frac{\iota_{\nabla(fY_l)}\omega_+}{\lambda f(1)}
 =\frac{Y_l *_P df+f *_S dY_l}{\sqrt2\,\lambda f(1)},
 \qquad \beta_{c,l}=d\alpha_{c,l}.
\]
The subscripts on the stars stand for the oriented planar and spherical factors. Direct differentiation gives
\[
 \sqrt2\,\lambda f(1)\,\beta_{c,l}
 =\lambda fY_l(\mu-\nu)+dY_l\wedge *_P df+df\wedge *_S dY_l .
 \tag{1}
\]
The product star exchanges \(\mu,\nu\) and sends \(df\wedge *_S dY_l\) to \(-dY_l\wedge *_P df\). Thus \(\beta_{c,l}\) is ASD. The two mixed summands are orthogonal to each other and to the area terms because the star on each oriented factor rotates one-forms by a quarter turn. In particular
\[
 |\beta_{c,l}|^2
 =\frac{\lambda^2 f^2Y_l^2+f'(r)^2|dY_l|^2}{\lambda^2 f(1)^2}.
 \tag{2}
\]
At the pole \(r=1\), \(Y_l(N)=1\) and \(dY_l(N)=0\), the latter because \(d(\cos\phi)(N)=0\). Consequently \(\beta_{c,l}(p)=u_1\) for both centers.

For each prescribed-end trial \(A\), put \(B_{c,l}(A)=\int_{\partial D}A\wedge\beta_{c,l}\). E51 gives
\[
 B_{c,l}(A_Y)=-\pi^2/2,\qquad
 \left|B_{c,l}(A)+\pi^2/2\right|
 \le \|\beta_{c,l}\|_{L^2(D)}\,e,\qquad
 e=\|P^-dA\|_{L^2(Y)} .
 \tag{3}
\]
Here the small sphere outward from the pole ball gives \(-\pi^2/2\) since \(u_1\wedge u_1=-dV\) at \(p\). Its sign at the excision boundary is opposite. On each of the four interfaces, \(d(A\wedge\alpha_{c,l})=dA\wedge\alpha_{c,l}-A\wedge\beta_{c,l}\), so the response can also be measured by \(\int dA\wedge\alpha_{c,l}\) on that component. A flat trace contributes zero regardless of its longitude. On its own inner rim, a trace \(h(x)\,d\theta_c\) contributes
\[
 \frac{2\pi f(a)}{\sqrt2 f(1)}\int_{S^2}hY_l\,\nu .
 \tag{4}
\]
Indeed the surviving sphere-area component of (1) is negative, and the physical inner rim orientation is \(-d\theta_c\wedge\nu\). The outer rim is oriented counterclockwise followed by the positive sphere orientation, and the first tube has the orientation opposite to its filling. Equation (3) uses the sum of all the physical interface responses. The B11 seed has zero trace on every cut, and the E52 rim mode has a flat trace on each cut. Both have \(B_{c,l}=0\) even if the E52 amplitude is chosen to meet the B18 constant period. [Signed residue and orientations](../reviews/E51_INTERFACE_REPLAY.md) · [Flat-period trial](E52_OUTER_RIM_MODE.md)

## Full exterior energy and a physical annulus

For a radius \(t>0\), let \(H_l(t)\) denote the squared norm of the same normalized test on the whole exterior \(\{r\ge t\}\times S^2\). The angular integral over the plane is \(2\pi\) and sphere integration by parts gives \(\int|dY_l|^2=\lambda\int Y_l^2\). Equation (2) therefore gives
\[
 \begin{aligned}
 H_l(t)
 &=\frac{8\pi^2}{(2l+1)\lambda f(1)^2}
       \int_t^\infty r\big(f'(r)^2+\lambda f(r)^2\big)\,dr\\
 &=\frac{8\pi^2\,kt\,K_0(kt)K_1(kt)}
         {(2l+1)\lambda K_0(k)^2}.
 \end{aligned}
 \tag{5}
\]
The radial integrand is \((rff')'\) by the planar radial equation, and \(rff'\) vanishes at infinity by the bounds below. In particular \(\|\beta_{c,l}\|_{L^2(D)}^2\le H_l(a)\). Also the entire annulus \(a\le r\le b=1/2\), times the full sphere, lies in \(D\). Its other-hole distance is at least \(3/2>a\), its outer radius about \(q=0\) is at most \(3/2<255/64\), and the first tube stays at distance at least \(1-5/64>1/2\) from the chosen center. Thus
\[
 H_l(a)-H_l(b)\le \|\beta_{c,l}\|_{L^2(D)}^2\le H_l(a).
 \tag{6}
\]
[First tube clearance](../reviews/E51_INTERFACE_REPLAY.md#product-domain-and-boundary-signs)

## Certified degree range

Use \(Q(t)=e^{-t}\sqrt{\pi/(2t)}\). Substituting \(v=\cosh u-1\) into the Bessel integrals expresses \(K_j(t)/Q(t)\) as averages against the probability measure proportional to \(e^{-tv}v^{-1/2}\,dv\). For \(j=0\) the factor averaged is \(g(v)=(1+v/2)^{-1/2}\). For \(j=1\) it is \((1+v)g(v)\). Taylor's bounds for \(v\ge0\) give \(1-v/4\le g(v)\le1-v/4+3v^2/32\), and \(g(v)\le1\). Squaring shows \(1\le (1+v)g(v)\le1+3v/4\). The first two moments of the measure are \(1/(2t)\), \(3/(4t^2)\), by integration by parts. Hence
\[
 1-\frac1{8t}\le \frac{K_0(t)}{Q(t)}
 \le \min\left(1,\ 1-\frac1{8t}+\frac9{128t^2}\right),
 \qquad 1\le \frac{K_1(t)}{Q(t)}\le1+\frac3{8t}.
 \tag{7}
\]
These estimates also give exponential decay of \(f,f'\) at infinity. In (5) the Gaussian factors cancel to \(k\exp(2(1-t)k)\) in \(kt Q(kt)^2/Q(k)^2\). Write
\[
 C_l(t)=\frac{8\pi^2 e^{2(1-t)k}}{(2l+1)k}.
\]
For \(t=a,b\) and \(l\ge1\) the positive denominator and (7) give
\[
 C_l(t)\left(1-\frac1{8tk}\right)\le H_l(t)\le
 C_l(t)\,
 \frac{\min\big(1,\ 1-(8tk)^{-1}+9/(128t^2 k^2)\big)
            \big(1+3/(8tk)\big)}{(1-(8k)^{-1})^2}.
 \tag{8}
\]

For a vanishing response, (3) implies \(e^2\ge\pi^4/(4\|\beta_{c,l}\|^2)\). Set \(E_*=22/44799\) and \(T_*=\pi^4/(4E_*)\). The following strict ceilings \(U_l\) on \(H_l(a)\) all satisfy \(U_l<T_*\). The last column gives the strict upper bound on \(B_{c,l}(A)\) for any trial with \(e^2<E_*\).

| \(l\) | \(U_l\) | Upper bound on \(B_{c,l}(A)\) |
|---:|---:|---:|
| 1 | 360 | \(-4.509\) |
| 2 | 405 | \(-4.483\) |
| 3 | 760 | \(-4.318\) |
| 4 | 1840 | \(-3.979\) |
| 5 | 5105 | \(-3.346\) |
| 6 | 15400 | \(-2.179\) |
| 7 | 49100 | \(-0.019\) |

The [rational checker](../numerics/e54_multipole_bounds.py) uses \(157/50<\pi<22/7\), square-root brackets via integer square roots at scale \(10^6\), and the exponential Taylor polynomial through degree 24. For an argument \(z\ge0\), its remainder is bounded by its first omitted term divided by \(1-z/26\) when \(z<26\). For each desired positive margin \(m_l\), the checker verifies \(E_*U_l<((157/50)^2/2-m_l)^2\) with \((157/50)^2/2>m_l\), which yields the indicated sign and margin by (3). A single zero response for either center and any degree 1 through 7 thus precludes \(e^2<E_*\), and in particular precludes the B11 target \(e^2<F_o/44799\).

For \(l\ge8\) one can check the scope of the individual test using the lower bound in (6). The lower function \(C_l(a)(1-1/(8ak))\), viewed as a function of \(k\) via \(2l+1=\sqrt{4k^2+1}\), increases for \(k\ge8\). Its logarithmic derivative is at least \(2(1-a)-2/k>0\), since the last factor increases. At \(l=8\) its value is greater than 125000 by the rational lower calculation. Dividing the upper bound for \(H_l(b)\) by this lower function gives at most
\[
 e^{-2(b-a)k}\,
 \frac{1+3/(8bk)}
      {(1-1/(8k))^2(1-1/(8ak))}.
\]
For \(k\ge8\) the rational factor is below \(5/4\) and \(e^{2(b-a)k}\ge e^{15/4}>20\), so the ratio is below \(1/16\). It follows that the actual norm squared on \(D\) exceeds 100000 for these degrees, whereas \(T_*<100000\). The one-test bound in (3) with a zero response therefore gives the target exclusion for precisely degrees 1 through 7. Joint tests with additional measured responses require their own Gram estimate. These bounds concern the restored end error at the prescribed pole. They supply neither a native cap ratio nor the values of the signed native field samples. [True restored flux bound](B11_WIDER_PHYSICAL_FACE.md)
