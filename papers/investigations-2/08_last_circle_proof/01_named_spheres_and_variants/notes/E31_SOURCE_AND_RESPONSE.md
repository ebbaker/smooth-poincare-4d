# NSV-E31 · Source pairing and marked cradle response

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. This bounded E calculation was designated for GPT-6.2 Sol at ultra effort. The serving variant and effort were unavailable. Checkout base 7d7a0b949290. Inputs are the [R17/R18 freeze](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) (SHA-256 prefix 2789769d10331a65), the [B11 wider seed](B11_WIDER_PHYSICAL_FACE.md) (23692da5f610d70a), the [E24 corrected primitive](../../../../master-2/notes/E24_COUPLED_END_20261129.md) (2647d9e3928d43c6), and the [E06 marked attachment](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md) (0718114604f51a00). The calculation uses the original oriented smooth Riemannian product face, both coordinate framings, the period-one longitude, and the original pole and first residue. This is a producer derivation of the pairing and local response.

## Source pairing

Use the compact metric \(g_Y\) on the singly restored closed \(Y\) and its Hodge Laplacian \(\Delta=dd^*+d^*d\ge0\). On the product face put \(a_P=dX\wedge dY\), \(a_S=\sin\phi\,d\phi\wedge d\vartheta\), and \(\omega_\pm=(a_P\pm a_S)/\sqrt2\). The orientation is \(a_P\wedge a_S>0\). Both \(\omega_\pm\) are parallel, and \(*\omega_\pm=\pm\omega_\pm\). On an open neighborhood of the support of \(A^0\) the specified \(\sigma=f\omega_-\) has \(f=(X^2+Y^2)/4\). The product Hodge Laplacian there satisfies \(\Delta(f\omega_-)=(\Delta f)\omega_-=-\omega_-\). Indeed the parallel form is harmonic and the product rule for the connection Laplacian gives only the scalar second derivative term. Here \(R=P^-dA^0\) has finite \(L^2\) norm. The support remains in B11's unchanged product region also on the original closed sphere. [Residual regularity](B12_RESTORED_SPECTRAL_CORRECTION.md#compact-correction-and-trace-radius) · [Original pole and conformal factor](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md)

For a punctured source ball \(\{e<\rho<\rho_*\}\) with \(\rho_*>7/10\) in that product region, the compact star sign gives
\[
 -\langle P^-dA^0,\omega_-\rangle\,dV_{g_Y}=dA^0\wedge\omega_-.
\]
Because \(\omega_-\) is closed and \(A^0\) vanishes near the outer sphere, Stokes gives \(b=\langle R,\Delta\sigma\rangle\) as the limit of the integral of \(A^0\wedge\omega_-\) on the inner sphere with the punctured-region orientation. This use of Stokes is on smooth annuli. The limit exists also on the bulk side by the \(L^2\) bound for \(R\) and boundedness of \(\Delta\sigma\).

In positive compact normal coordinates \(y\), let \(L_y=y_1dy^2-y_2dy^1\), \(M_y=y_3dy^4-y_4dy^3\), \(E=\sum_i y_i\partial_{y_i}\), and \(dy^{1234}\) denote their Euclidean volume form. The B11 seed equals \(A_*\) on sufficiently small spheres. Inverting the E24 expression via \(x=y/\rho^2\) gives
\[
 A^0=\frac{L_y-M_y}{2\sqrt2\,\rho^4}+O(\rho^{-1}),\qquad
 \omega_-=\frac{dy^{12}-dy^{34}}{\sqrt2}+O(\rho^2),
\]
where the orders are Euclidean coefficient bounds. The \(O(\rho^{-1})\) includes the corrected tail since its relative coefficients are \(O(\rho^2)\). Thus
\[
 A^0\wedge\omega_-=-\frac{\iota_Edy^{1234}}{4\rho^4}+O(\rho^{-1}).
\]
On the sphere oriented outward from the compact ball, the leading integral is \(-2\pi^2/4\), since \(\iota_Edy^{1234}=\rho\,dS_{\mathrm E}\) there. The error is \(O(\rho^2)\). The inner boundary of the punctured ball carries the opposite orientation. Consequently
\[
 \boxed{b=\langle R,\Delta\sigma\rangle=\pi^2/2.}
\]
The pairing uses only the frozen local source jet over the B11 support. In particular the calculation applies to every smooth continuation of the profile with the prescribed source neighborhood.

## Unit-amplitude response and energy

On a neighborhood of the restored \(W=W_o\) at \(o=3/16\), the profile is \(f=(X^2+Y^2)/4+\log(1+\cos\phi)\). For any local scalar \(f\), parallelness gives \(d^*(f\omega_-)=-\iota_{\nabla f}\omega_-\). Here \(\partial_\phi f=-\tan(\phi/2)\), so the contraction with the negative spherical part of \(\omega_-\) gives \(+\sin\phi\,\tan(\phi/2)d\vartheta=+(1-\cos\phi)d\vartheta\) before multiplication by \(2/\sqrt2\). Hence
\[
 C=-2d^*\sigma
 =\frac{X\,dY-Y\,dX+2(1-\cos\phi)d\vartheta}{\sqrt2},\qquad
 dC=\sqrt2(a_P+a_S)=2\omega_+.
\]
The angular derivative has positive sign. The two scalar Laplacians here are \(\Delta_P[(X^2+Y^2)/4]=-1\) and
\(\Delta_S\log(1+\cos\phi)=-(\sin\phi)^{-1}\partial_\phi[-(1-\cos\phi)]=1\).
Thus \(\Delta\sigma=0\) throughout this neighborhood. An additive constant in either local profile leaves \(C,dC,\Delta\sigma\) unchanged there. For a globally smooth continuation supported in the product face, set \(G=\|\Delta\sigma\|_{L^2(Y,g_Y)}^2\). It is finite and strictly positive by the source neighborhood. Since \(*\sigma=-\sigma\), one has \(d^*\sigma=*d\sigma\) and \(d^*d\sigma=-*dd^*\sigma\), giving \(P^-dC=-\Delta\sigma\). The coefficient \(b/G\) then uniquely minimizes \(\|R-\lambda\Delta\sigma\|_{L^2(Y,g_Y)}^2\) over real \(\lambda\), reducing the squared residual by \(b^2/G\). The trial curvature on \(W\) is \((\pi^2/G)\omega_+\) since \(A^0=0\) there. Its component along \(\omega_+\) is strictly positive at every point of \(W\).

Use the exact E06 map \(\Phi_2\) at scale \(\epsilon=1/16\). In physical transverse coordinates \(z=\epsilon w\) put \(a=19/256\) and \(\phi_0=2\pi/3\). The map on \(W\) has \(q=c_2(t)+(z_1,z_2)\), \(\phi=\phi_0+z_3\), \(\vartheta=2\pi t\), \(|z|\le a\). Pullback of oriented volume gives \(-2\pi\sin(\phi_0+z_3)\,dt\wedge d^3z\). The terms containing \(c_2'(t)\) drop out of the determinant. With \(z=r n\) the sign is \(+dr\wedge dt\wedge dA_n\), where \(dA_n\) is the ordinary outward area form on the unit sphere. The volume, using period one and then symmetry in \(z_3\), is
\[
 V=2\pi^2\sin\phi_0\int_{-a}^{a}(a^2-v^2)\cos v\,dv
   =4\sqrt3\,\pi^2(\sin a-a\cos a).
\]
The true \(T=T_o\) is outward oriented by \(dt\wedge dA_n\) for both the restored and native fillings. Consequently
\[
 \|dC\|_{L^2(W)}=2\sqrt V,\qquad
 \operatorname{Hel}_{T}(j^*C)
 =\int_T j^*C\wedge d_T(j^*C)
 =\int_W dC\wedge dC=4V .
\]
Here \(j\) is the boundary inclusion with the actual mark. In particular the unit-amplitude response has \(0.00931323946218<V<0.00931323946219\), \(0.1930102532217<\|dC\|_{L^2(W)}<0.1930102532219\), and \(0.03725295784872<\operatorname{Hel}_T(j^*C)<0.03725295784876\). For the minimizing coefficient \(b/G\), the norm is multiplied by \(b/G\), and the helicity by \((b/G)^2\).

For reproducible bounds, define \(S_n(x)=\sum_{k=0}^n(-1)^kx^{2k+1}/(2k+1)\) and \(M_n(a)=\sum_{k=0}^n(-1)^ka^{2k+3}/[(2k+1)!(2k+3)]\). Machin's arctangent identity and the alternating series place \(\pi\) between \(16S_{13}(1/5)-4S_4(1/239)\) and \(16S_{14}(1/5)-4S_3(1/239)\), within the rational interval \((3.141592653589793,3.141592653589794)\). Squaring places \(\sqrt3\) in \((1.732050807568877,1.732050807568878)\). Integrating \(x\sin x\) from zero to \(a\) bounds \(\sin a-a\cos a\) between \(M_3(a)\) and \(M_4(a)\). Multiplication of these positive endpoints gives the displayed volume estimates, and squaring the proposed norm endpoints against four times the corresponding product endpoints gives the norm enclosure.

## Restriction to the actual marked boundary

Write \(Q=(Q_1,Q_2)=c_2(t)+a(n_1,n_2)\) and \(\Phi=\phi_0+a n_3\) for the \(j(t,n)=\Phi_2(t,(1+o)n)\) parametrization, \(n\in S^2\). Then
\[
 \alpha=j^*C
 =\frac{Q_1dQ_2-Q_2dQ_1+4\pi(1-\cos\Phi)\,dt}{\sqrt2},\qquad
 d_T\alpha=\sqrt2\bigl(dQ_1\wedge dQ_2+2\pi a\sin\Phi\,dn_3\wedge dt\bigr),
\]
where \(dQ_i=c_{2,i}'(t)dt+a\,dn_i\). The same boundary expressions on the native cap follow from its marked collar. The product metric is exact at this cut. Self-duality and an oriented orthonormal frame with outward normal give \(|d_T\alpha|^2=|dC|^2/2=2\) over all of \(T\). In a fixed-\(n\) longitude, the translation \(a(n_1,n_2)\) integrates to zero in the planar term. Each positively oriented planar letter gives \(\int(X\,dY-Y\,dX)=2\pi\) by its unit radius, and the second native row has total signed exponent \(-1\). Thus \(\int_{S^1\times\{n\}}\alpha=\sqrt2\pi(1-2\cos\Phi)\). Subtracting the closed form \(2\sqrt2\pi\,dt\) makes the period zero at \(n_3=0\). On \(W\) this replaces the angular summand of \(C\) by \(-2\cos\phi\,d\vartheta/\sqrt2\). It leaves its curvature and boundary helicity unchanged by closedness and Stokes on \(T\).

These local values and the pole pairing specify the response for the frozen one-dimensional trial. The Gram integral and the comparison with the global residual and native filling energies are separate inputs to a test of the true \(u_1\) trace.
