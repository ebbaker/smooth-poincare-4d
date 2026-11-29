# NSV-E44 · Independent replay of the mixed compact response

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The fixed non-author packet uses base `7d7a0b949290`, with actual serving variant and effort unavailable. The [E44 request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) had SHA-256 prefix `7756b7259e42e194`, the [E33 masks](../notes/E33_CONNECTED_GRAM.md) `69e6d2feaf6d8f94`, and the [E38 comparison](../notes/E38_THREE_MODE_RESPONSE.md) `f5d5c92c9f87e93e`. The smooth oriented Riemannian geometry, both belt framings, reflected puncture, period-one longitude, outgoing mark \(o=3/16\), and original pole and residue \(u_1\) are fixed.

The three independent optimal amplitudes have signs \(+,+,-\) in north, bridge and south order. The compact correction yields a nonzero mixed self-dual curvature on the marked cradle \(W_o\). Its own trace passes the strict preliminary native cap test. Both nonzero couplings follow analytically. The computed center has \(L^2(W_o)\) curvature norm below \(2^{-100}\), while the available residual-based error bound is larger than one, so this strict pass provides no test of the true trace.

## Smooth compact modes and their source

Use the E33 functions \(P,V,\alpha,\beta,\gamma,Q\), with \(Q=|q|^2/4\), \(q=X+iY\), \(x=\cos\phi\), and \(\zeta=\tan(\phi/2)e^{i\vartheta}\). Set \(k=2^{20}\), \(\Psi=e^{k(q-3)}\zeta/k\), and
\[
 N=PQ\alpha,\qquad S=P\beta\,\operatorname{Re}\Psi,\qquad
 B=B_0+M,\quad B_0=VQ\gamma,\quad M=\chi\Delta^2S,\quad
 \chi=V\beta(1-\beta).
\]
Here \(\Delta\) is the nonnegative scalar Laplacian of the compact restored background. On the product face let \(\omega_-=(dX\wedge dY-\sin\phi\,d\phi\wedge d\vartheta)/\sqrt2\). The forms \(\sigma_f=f\omega_-\) are smoothly extended by zero, with \(\Delta\sigma_f=(\Delta f)\omega_-\) by parallelness.

On \(\rho^2=|q|^2+\phi^2\le(7/10)^2\), the hole-center distances exceed \(19/64\) and \(x>3/4\), so \(N=Q\) and \(B=S=0\) throughout a neighborhood of the B11 source support. In the first latitude band \(|\phi-\pi/3|\le5/64\), one has \(2/5<x<3/5\). There \(\alpha=\beta=0\) and the only mode that can remain is \(VQ\). Its window misses both thickened footprints since \(\sqrt{1+(13/20)^2}-1-3/50>5/64\). In particular \(\chi\) vanishes on a neighborhood of the altered metric and the removed first tube. For the whole restored second cradle including its outer mark, \(-3/5<x<-2/5\), \(P=\beta=1\) and \(V=\alpha=0\) on a neighborhood. Thus \(N=B=0\) there and \(S=\operatorname{Re}\Psi\). The planar mask clears the rounded faces, and \(\beta\) cuts off strictly before both spherical poles. These facts give smooth global modes, including the differentiated term \(M\). [Frozen masks and product-face clearances](../notes/E33_CONNECTED_GRAM.md)

For the compact residual \(R=P^-dA^0\) of the B11 seed, the source coupling of \(N\) is \(\langle R,\Delta\sigma_N\rangle\). Since \(\Delta Q=-1\) on a neighborhood of the support, its integrand times volume is \(dA^0\wedge\omega_-\). For compact normal coordinates \(y\) at \(p\), let \(L=y_1dy^2-y_2dy^1\), \(M_y=y_3dy^4-y_4dy^3\), and \(E=y\cdot\partial_y\). The original corrected seed has leading form \((L-M_y)/(2\sqrt2\,\rho^4)\), with error \(O(\rho^{-1})\) in coefficients. Wedging with \(\omega_-=(dy^{12}-dy^{34})/\sqrt2+O(\rho^2)\) gives leading term \(-\iota_Edy^{1234}/(4\rho^4)\). Its integral on the sphere outward from the compact ball is \(-\pi^2/2\), and the error tends to zero. Stokes uses the opposite orientation on the inner boundary of the punctured source and the primitive vanishes at the exterior boundary of that support. Hence the source vector is \((b,0,0)\), \(b=\pi^2/2\), after retaining the original residue and inner-boundary orientation. [Original seed](../notes/B11_WIDER_PHYSICAL_FACE.md) · [Pole pairing and normalization](../notes/E31_SOURCE_AND_RESPONSE.md)

## Exact Gram signs

Use \(G_{fg}=\int_Y(\Delta f)(\Delta g)\,dV\), for \(f,g\) among \(N,B,S\). Their Laplacians have disjoint supports for \(N,S\) and for \(N,M\), giving \(G_{NS}=0\) and \(G_{NB}=G_{NB_0}\), the E38 north–bridge entry. On \(V\)'s planar support, \(P=1\), \(\Delta_pQ=-1\) and \(\int\Delta_p(VQ)=0\). On the support of derivatives of \(\alpha\), \(\gamma=1-\alpha\). Integration by parts in the full product away from the altered tube therefore gives
\[
 G_{NB}=2\left(\int VQ\,dq\right)\|\nabla_{S^2}\alpha\|^2
  -\left(\int VQ^2\,dq\right)\|\Delta_{S^2}\alpha\|^2 .
\tag{1}
\]
The first term comes from the sum of the two crossed planar–spherical Laplacians. To see its sign relative to the second, write \(w=1-x^2\), \(g=w\alpha'\), and \(I=[3/5,3/4]\). With \(|I|=3/20\), \(w\ge7/16\) and \(g(3/5)=0\), Cauchy–Schwarz gives \(\int_I g^2\le |I|^2\int_I(g')^2/2\). Consequently
\[
 \|\Delta_{S^2}\alpha\|^2\ge (350/9)\|\nabla_{S^2}\alpha\|^2 .
\]
The window has \(|q|\ge59/100\), so \(Q\ge(59/100)^2/4\), and \((350/9)(59/100)^2/4>2\). Thus (1) is strictly negative without numerical integration. [Original north–bridge comparison](../notes/E38_THREE_MODE_RESPONSE.md)

The original \(B_0\) is axisymmetric, while \(S\) is a first angular mode in \(\vartheta\). Across the planar window the whole circle lies in the unaltered product region, giving \(G_{B_0S}=0\) by angular integration. Integration by parts on the compact \(Y\) gives
\[
 G_{BS}=\int_Y\chi|\Delta^2S|^2\,dV .
\]
On the planar window \(P=1\) and \(e^{k(q-3)}\) is planar harmonic. With \(T(x)=\sqrt{(1-x)/(1+x)}\), the scalar sphere Laplacian on the first angular mode is \(L_1=-\partial_x(w\partial_x)+1/w\) and \(L_1T=0\). Thus
\[
 \Delta^2 S=\operatorname{Re}\!\left(e^{k(q-3)}e^{i\vartheta}L_1^2(\beta T)/k\right)
\]
on that window. If \(L_1^2(\beta T)\) vanished throughout \((-2/5,2/5)\), then \((\beta-1)T\) would solve the regular fourth-order homogeneous equation with zero initial jets through order three at \(-2/5\). The leading coefficient is \(w^2>0\) there and along the entire transition. Uniqueness would force \(\beta=1\) throughout, whereas the smoothed cutoff strictly decreases to zero. The resulting nonzero open set overlaps \(\chi>0\) with positive measure after angular integration, so \(G_{BS}>0\).

The bridge support is connected as well. The base \(B_0\) is positive on the open window for \(-3/5<x<3/4\); adding a pure first angular mode there preserves this support because its angular mean is unchanged. On the extra southern interval \((-4/5,-3/5)\), the term \(M\) has full window support up to closure. To check density of nonzero latitudes there, use the exact smoothing in E33. The ascending step is analytic on each of its two small endpoint intervals in the rescaled variable and polynomial of degree five on the middle interval. Endpoint analyticity follows by integrating the polynomial integrand against the analytic mollifier up to the moving threshold \(z=u/\eta-1\), or by reflection at the other end. On an endpoint interval, vanishing of \(L_1^2(\beta T)\) identically would give by uniqueness the solution \(0\) or \(T\) from the corresponding flat jets, contrary to strict ascent. On the polynomial interval, conjugating \(L_1\) by \(T\) gives \(-w\partial_x^2+(2x+2)\partial_x\). It multiplies the leading coefficient of a polynomial of degree \(j>0\) by \(j(j+1)\), so its square cannot kill the degree-five polynomial. Analyticity on the three pieces rules out an open zero interval and the closures meet the base latitude support at \(-3/5\). The bridge connects the north and south support through the window while remaining zero on a neighborhood of the actual cradle.

The Gram is positive definite. If a linear combination of the three scalar Laplacians is zero then the corresponding smooth scalar is constant on the connected compact \(Y\), by integration by parts. It vanishes on an open set off the supports, so the constant is zero. The north mode alone is nonzero at interior points of the source, the south mode alone is nonzero at points of \(W_o\), and the bridge alone is nonzero at points of the first band in the window. These facts force the three coefficients to vanish. Set \(a=G_{NN}\), \(c=G_{NB}<0\), \(d=G_{BB}\), \(e=G_{BS}>0\), \(f=G_{SS}>0\), \(\widetilde d=d-e^2/f>0\), and \(\widetilde a=a-c^2/\widetilde d>0\). The unique compact minimizer of \(\|R-\sum_j z_j\Delta\sigma_j\|^2\) satisfies
\[
 z_N=b/\widetilde a>0,\qquad
 z_B=-cz_N/\widetilde d>0,\qquad z_S=-ez_B/f<0.
\]
With the bridge deleted \(G_{NS}=0\) forces \(z_S=0\). The positive coupling \(G_{BS}\) and the three signs use no quadrature. The residual decreases by \(bz_N>0\) in the compact optimization. Near \(p\) only the smooth added north primitive remains. Multiplying it by the exact-end cutoff of E38 on a sufficiently small compact normal ball changes the residual norm by a quantity tending to zero, leaving all cradle data fixed and preserving strict improvement. The compact identity is \(P^-d(-2d^*\sigma_j)=-\Delta\sigma_j\), with the given ASD and nonnegative Laplacian conventions. [End-matching estimate](../notes/E38_THREE_MODE_RESPONSE.md)

## Mixed curvature and native strict pass

On \(W_o\) write \(d=d_P+d_S\) for the exterior differentials of the plane and sphere factors. For a holomorphic function, contraction of the gradient of its real part into the corresponding positive area form gives the differential of its imaginary part. Applying this separately to \(\Psi\) gives
\[
 -2d^*(S\omega_-)=\sqrt2(d_P-d_S)\operatorname{Im}\Psi,\qquad
 e_k=d(-2d^*(S\omega_-))=-2\sqrt2\operatorname{Im}(e^{k(q-3)}dq\wedge d\zeta).
\]
The outer orientation is the product complex orientation. The real and imaginary parts of \(dq\wedge d\zeta\) are orthogonal, equal-norm, self-dual forms. Since \(e^{k(q-3)}\) is never zero, their combination \(e_k\) is nowhere zero. A holomorphic primitive of this precise real curvature is
\[
 A_k=-2\sqrt2\operatorname{Im}\big(e^{k(q-3)}d\zeta/k\big).
\]
The scalar correction primitive differs from \(A_k\) by the single-valued exact \(\sqrt2\,d\operatorname{Im}\Psi\) on a neighborhood of \(W_o\), so its class matches the marked trace in the native variational problem. The induced curvature of the actual optimized center is \(z_S e_k\), which is nonzero.

In the physical metric \(|A_k|^2=|e_k|^2/(2k^2)\). On the common annulus, \(|ds|<300\) and the flat step \(\kappa(s)=H(16s-2)\) has \(|\kappa'|\le32\). The primitive \(\kappa A_k\) extends by zero through the inner endpoint and has the marked trace class at the outer endpoint, where their jets agree. The ASD part is contributed solely by \(d\kappa\wedge A_k\). This simple wedge has half its squared norm in the ASD part and \(|d\kappa|<9600\). It follows that the native ASD energy of this trial is at most \(9600^2\|e_k\|_W^2/(4k^2)\). Let \(F_{\rm center}=\|z_S e_k\|_W^2>0\) be the center flux. Stokes and the admissible native primitive scaled by \(z_S\) give
\[
 1\le\frac{D_{\min}}{F_{\rm center}}\le1+\frac{9600^2}{2k^2}
    <1+\frac{2}{44799}.
\]
The strict last comparison is \(44799\cdot9600^2=4\,128\,675\,840\,000<4k^2=4\,398\,046\,511\,104\). The R22 correction uses an axisymmetric south scalar and gives a nonzero multiple of the product trace. This is the trace independently shown to fail the native cap comparison. Here the mixed curvature changes the trace and passes on the same marked physical fillings. [Common metric and cutoff comparison](E23_COLLAR_CURRENT_REPLAY.md) · [R22 response](../notes/E41_SHIFTED_BRIDGE.md) · [Product-center obstruction](E40_NATIVE_CAP_REPLAY.md)

## Size of the passing center and error enclosure

Let \(f_{\rm opt}=z_NN+z_B B+z_SS\) and \(U=z_S S+z_B M\). The latter is entirely in the first spherical angular mode on its support within the original product. Its Laplacian is orthogonal to the Laplacian of the axisymmetric part \(z_NN+z_B B_0\), since the common support permits full longitude integration. The product norm gives \(\|U\|^2\le\|\nabla U\|^2=\langle U,\Delta U\rangle\) from \(\sin\phi\le1\) and \(\|\partial_\vartheta U\|=\|U\|\). Thus \(\|U\|\le\|\Delta U\|\le\|\Delta f_{\rm opt}\|<\sqrt{22}\), using \(\|\Delta f_{\rm opt}\|^2=bz_N\le\|R\|^2<21.886\).

In the product rectangle \(2.10\le X\le2.11,\ |Y|\le.01,\ -.55\le x\le-.45\), one has \(P=\beta=1\), \(V=0\), and \(T(x)>1\). Using \(dX\,dY\,dx\,d\vartheta\) as positive measure and integrating in \(\vartheta\), the squared norm of \(S\) on this rectangle times the longitude is greater than \((3/50000)e^{-1.8k}/k^2\). Hence \(|z_S|e^{-.9k}/k<606\). On \(W_o\), \(X\le 2+19/256\), \(1+x>2/5\), and the sphere metric in \(\zeta\) has length scale \(1+x\); thus \(|e_k|\le 10e^{-(1-19/256)k}\). Since \(\operatorname{Vol}(W_o)<1/100\),
\[
 \sqrt{F_{\rm center}}\le |z_S|\,\|e_k\|_W
 <606k\,e^{-k(1/10-19/256)}<2^{-100}.
\]
This is a bound on the realized curvature norm without evaluating any amplitude.

The inherited residual estimate gives \(\|\Omega-z_Se_k\|_W\le\|P^-dA_{\rm trial}\|_Y\). The available squared upper bound uses \(21.886-bz_N\), with the additional exact-end cutoff allowance. Its radius remains above one. Indeed on the product with \(|X|\le1/2,\ |Y|\le 1,\ x\ge3/4\), only \(N=Q\) contributes, \(\Delta N=-1\), and the volume is \(\pi\). Hence \(bz_N=\|\Delta f_{\rm opt}\|^2\ge\pi z_N^2\), giving \(bz_N\le\pi^3/4<8\). The certified radius therefore greatly exceeds the known center norm. This bounds the error enclosure, and the actual same-field error and native ratio require separate estimates. The mixed center and its explicit native extension give no conclusion for the true \(u_1\) trace, its signed shell, or smooth recognition. [Same-field residual identity](../notes/B10_COLLAR_CURRENT_AND_TRACE_ENCLOSURE.md) · [Physical cradle volume](E40_NATIVE_CAP_REPLAY.md)

## Exclusion of exact equality with either response

The center of the restored tube at \(t=0\) is \(q=0,\phi=2\pi/3,\vartheta=0\), since the first slot starts at the basepoint of its planar letter. Holding that latitude and longitude, take \(q\) along the imaginary axis to \(c_v=(0,13/20)\). At \(c_v\), move along a meridian to the north pole and then on the north face along the imaginary axis toward \(q=0\). The planar segments clear the holes and rounding. The meridian clears the modified first band by the same window clearance used above. This gives a connected open product neighborhood of the corridor from the interior of \(W_o\) to a punctured neighborhood of \(p\); the entire corridor has \(\phi<\pi\).

The product response \(e_0\) and both real phases of each fixed finite-\(k\) mixed response are smooth closed self-dual forms on this corridor and extend smoothly across \(p\), since the north stereographic coordinate is smooth there. The compact metric on the corridor is the product, and conformal blow-up preserves self-duality of two-forms. If \(\Omega\) equalled any constant multiple of either response on an open subset of the restored cradle, the difference would be closed and coclosed on the connected punctured corridor. Unique continuation for smooth harmonic differential forms would extend the equality to the compact pole neighborhood. The fixed nonzero \(u_1\) gives a singularity there, which excludes that equality. This argument excludes exact equality with each finite-\(k\) phase as well as with the product ray. It gives no numerical lower bound for the distance at \(k=2^{20}\). [Unique continuation used for the same pole and metric](E18_NESTED_MARKS_REPLAY.md) · [Original pole normalization](../notes/E11_RESTORED_CRADLE.md)
