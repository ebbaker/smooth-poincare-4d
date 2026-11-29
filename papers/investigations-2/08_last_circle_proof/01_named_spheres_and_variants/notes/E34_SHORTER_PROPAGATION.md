# NSV-E34 · Shorter propagation to the restored inner mark

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet with gpt-6.2-sol/ultra requested. Actual serving variant and effort unavailable. Checkout 7d7a0b949290 with the linked working-tree inputs. Use the original outward-oriented smooth Riemannian minus sphere, both marked belts and their coordinate framing, the reflected pole chart and the original residue \(u_1\). All balls and scalar norms below use the compact restored metric \(g_Y\). [Frozen packet](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [Original mark and metric](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md)

For the single E11/E17 smooth exact self-dual field \(\Omega=dA_Y\), the lower bound at the inner mark and each larger mark is
\[
 \mathcal F_s\ge\mathcal F_{1/8}>\delta',\qquad
 \delta'=2^{-\frac{93}{2}(5^{80}-1)}>2^{-4\cdot10^{57}},\qquad
 1/8\le s\le3/16.
\]
The propagation uses four steps of size \(1/64\), then 76 steps of size at most \(1/32\). The small numerical floor still leaves the native filling-energy ratio and the native signed trace open. [E11 exact solution and outward flux](E11_RESTORED_CRADLE.md) · [E17 common background](E17_NESTED_CRADLE_MARKS.md) · [E19 original propagation](E19_FLUX_LOWER.md)

## Actual trial error and positive pole moment

Use exactly the B11 trial \(A^0=\chi(r)A_*\) with \(\rho=|y|\), \(r=1/\rho\), \(x=y/\rho^2\) in the product-normal chart \(y=(q,y_3,y_4)\). The trial vanishes for \(\rho\ge7/10\) and \(\chi=1\) for \(r\ge16\). On \(10/7<r<16\) one has \(\chi'(r)=r^{-5}G(r)/D\), where \(G(r)=H((r-10/7)/\varepsilon)H((16-r)/\varepsilon)\), \(\varepsilon=10^{-6}\), and \(D=\int_{10/7}^{16}r^{-5}G(r)\,dr>3/50>1/20\) by the E27 replay. The flat step is \(H(u)=j(u)/(j(u)+j(1-u))\) with \(j(u)=e^{-1/u}\) for \(u>0\) and zero otherwise. The physical negative-chiral residual satisfies \(\|P^-dA^0\|_2^2<22\), including the corrected tail. For \(C=A_Y-A^0\), the end rates \(C=O_\infty(r^{-3/2})\) and \(dC=O_\infty(r^{-5/2})\) make the Stokes boundary term from \(\int dC\wedge dC\) of order \(r^{-1}\). Therefore the squared norms of \(P^+dC\) and \(P^-dC=-P^-dA^0\) agree, giving
\[
 \|\Omega-P^+dA^0\|_2<\sqrt{22},\qquad \|\Omega-dA^0\|_2<\sqrt{44}. \tag{1}
\]
These two-form norms agree in the compact and conformally blown-up metrics. [B11 trial](B11_WIDER_PHYSICAL_FACE.md) · [E27 residual replay](../reviews/E27_WIDER_FACE_REPLAY.md) · [E11 end matching](E11_RESTORED_CRADLE.md#an-exact-self-dual-pole-field-on-y)

Set \(a=1/64\) and \(\rho_0=33/512=(33/8)a\). Start at \(z_0=(q=0,\phi=\rho_0,t=1/14)\), where \(\phi\) is colatitude and \(t\) is longitude divided by \(2\pi\). On the product ball \(B_a(z_0)\), put \(v=\sqrt{y_3^2+y_4^2}=\phi\) and \(u=|q|\). Then \(u^2+(v-\rho_0)^2\le a^2\) and \(\rho^2=u^2+v^2\). The inequality \(2\rho_0 v\ge\rho^2+\rho_0^2-a^2\ge2\rho\sqrt{\rho_0^2-a^2}\) gives \(u^2/\rho^2\le64/1089\). Also \(\rho\le41/512\). Write \(U_x=x_1dx^2-x_2dx^1\), \(V_x=x_3dx^4-x_4dx^3\). The corrected primitive is
\[
 A_*=\frac{[1+r^{-2}(1+p_x)/12]U_x+[-1+r^{-2}p_x/12]V_x}{2\sqrt2},
 \qquad p_x=(x_3^2+x_4^2)/r^2 .
\]
The orientation reversal in \(x\) makes the leading \((dx^{12}-dx^{34})/\sqrt2\) physically self-dual. In \(y\), the coefficient of \(U_y=X\,dY-Y\,dX\) in \(2\sqrt2 A_*\) is \(k=\rho^{-4}+(\rho^{-2}+v^2\rho^{-4})/12\). The other term has zero planar derivative component. For \(L=2+q\cdot\nabla_q\), one has \(L\rho^{-4}=2\rho^{-4}(1-2u^2/\rho^2)\), \(L\rho^{-2}=2\rho^{-2}(1-u^2/\rho^2)\), and \(L(v^2\rho^{-4})=v^2L\rho^{-4}\). Both corrections in \(Lk\) are nonnegative and \(k\le2\rho^{-4}\). Since \(\chi'\le20r^{-5}\), the initial ball satisfies
\[
 1-\chi(r)\le 5\rho^4<1/1000,\qquad
 q\cdot\nabla_q\chi=-\chi'(r)u^2r^3\ge-20u^2\rho^2>-1/1000.
\]
Hence the trial planar component obeys
\[
 dA^0(\partial_X,\partial_Y)\ge
 \left(\frac{999}{1000}\frac{961}{1089}-\frac1{1000}\right)
 \frac{\rho^{-4}}{\sqrt2}>\frac{7\rho^{-4}}{8\sqrt2}.
\]
In product-normal coordinates at the ball center the density is at least \(\operatorname{sinc}a>99/100\), giving volume \(V_0\ge99\pi^2a^4/200\). The trial planar moment divided by \(\sqrt{V_0}\) is larger than \((7\pi/16)\sqrt{99/100}\,a^2/(41/512)^4>8\). The last comparison uses \(\pi>157/50\) and \(\sqrt{99/100}>99/100\). For \(f=\langle\Omega,dX\wedge dY\rangle_{g_Y}\), (1) gives
\[
 V_0^{-1/2}\int_{B_a(z_0)}f>8-\sqrt{44}>1,\qquad
 \int_{B_a(z_0)} f^2>1. \tag{2}
\]
[Corrected pole primitive](../../../../master-2/notes/E24_COUPLED_END_20261129.md#forms-and-physical-projection) · [Marked atlas, §4](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#4-marked-chart-and-compact-cover)

## Product corridor and endpoint

Follow the meridian \(q=0,t=1/14\) from \(\phi=\rho_0\) to \(2\pi/3\), and that parallel to \(t=0\). Use radius \(a\) at the first five centers, whose last colatitude is \(65/512\). At the last of those centers enlarge to \(b=1/32\), and use \(b\) thereafter. Each outer ball of radius \(4a\) or \(4b\) maintains \(\phi\ge1/512\) by the product distance bound for latitude. All have \(|q|\le1/8\), away from the planar holes, the outer edge and the rounding. The product geometry has been restored throughout the second attaching region. The deleted first tube and its entire changed metric band occupy physical transverse radius at most \(9/128\) within the first attaching coordinates. [E07 attaching maps and signed bands](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams) · [E17 restoration](E17_NESTED_CRADLE_MARKS.md)

If a point in a meridian ball has \(|\phi-\pi/3|\le9/128\), a minimizing product geodesic from its center stays in \(|\phi-\pi/3|\le25/128\). There \(\sin\phi\ge\sqrt3/2-25/128>2/3\), so \(|t-1/14|\le(1/8)/(2\pi\cdot2/3)=3/(32\pi)\). The first-slot parameter \(7t\) lies in \((9/32,23/32)\). Symmetry and monotonicity give \(\min(H(7t),1-H(7t))\ge H(9/32)>1/17\) since \(\exp(32/9-32/23)<\exp(9/4)<3^{5/2}<16\). The first slot is \(x^{-1}\), with \(|c_1(t)|=2\sin(\pi H(7t))\ge4\min(H(7t),1-H(7t))>4/17\). Thus \(|q-c_1(t)|>4/17-1/8>9/128\). The parallel balls avoid the first band by latitude. This places every outer ball in an open product region of \(Y\setminus\{p\}\). [E07 ordered slots](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#1-fixed-boundary-and-angular-indices)

At \(z_*=(0,2\pi/3,0)\), the ball \(B_b(z_*)\) satisfies \(|t|\le b/\pi\) in the lift around zero because \(\sin\phi>1/2\) along the short product geodesic. Both slots adjacent to this joint end at \(q=0\) there. The loop chord and \(H(1-u)=1-H(u)\) give \(|c_2(t)|\le2\pi H(7|t|)\). For \(0<u<1/12\) the quotient defining \(H\) gives \(H(u)\le\exp(1/(1-u)-1/u)<e^{-10}<1/1024\). Since \(7|t|<1/12\), this bound applies including \(t=0\), where \(H(0)=0\). The physical transverse distance is then bounded by
\[
 \sqrt{|q|^2+(\phi-2\pi/3)^2}+|c_2(t)|< b+1/128=5/128<9/128.
\]
The last number is the inner mark radius \((1+1/8)/16\), so \(B_b(z_*)\subset W_{1/8}\). [Physical tube map and period-one joint](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#1-fixed-boundary-and-angular-indices)

## Actual energy away from the pole

The support of \(A^0\) intersects the outer balls only at \(10/7\le r\le512\), since \(\rho\ge\phi\ge1/512\). Removing the conformal factor from the inverted product metric gives \(\widehat g\) with one short tangent direction of length \(\sigma=\operatorname{sinc}v\ge1-(7/10)^2/6>9/10\) and three unit directions. The norm multiplier is at most \(10/9\) for one- and two-forms, and the volume density is at most one. The Euclidean derivative bound \(|dA_*-\beta|_{\rm E}\le1/(3r^2)\), \(\beta=(dx^{12}-dx^{34})/\sqrt2\), follows from differentiating the stated homogeneous correction and applies throughout this chart. Thus \(|dA_*|_{\widehat g}\le(10/9)(1+1/(3r^2))<4/3\). The coefficients of \(U_x,V_x\) in \(2\sqrt2 A_*\) have absolute value at most \(1+r^{-2}/6\), and \(|U_x|_{\rm E}^2+|V_x|_{\rm E}^2=r^2\), so \(|A_*|_{\widehat g}<r/2\). The covector \(dr\) is unit and the cutoff contributes at most \(10r^{-4}\) to \(|dA^0|_{\widehat g}\), yielding \(|dA^0|_{\widehat g}<4\) on its support. The inverted radius-512 ball has volume at most \(5\cdot512^4\). By (1) every outer ball \(B\) satisfies
\[
 \|\Omega\|_{L^2(B)}
 \le\|P^+dA^0\|_{L^2(B)}+\sqrt{22}
 <4\sqrt5\,512^2+\sqrt{22}<10\cdot2^{18},\qquad
 \int_B f^2<2^{43}. \tag{3}
\]
Balls wholly beyond the trial support satisfy the stronger bound \(\int_B f^2<22\) directly from (1). [B11 continued chart](B11_WIDER_PHYSICAL_FACE.md) · [Euclidean derivative estimate](../../../../master-2/reviews/E22_FIRST_COLUMN_REPLAY_20261129.md#hodge-star-and-the-correction)

## Three radii through \(1/32\)

The scalar \(f\) is harmonic on the product balls. Closedness and self-duality make \(\Omega\) Hodge harmonic. The parallel form \(dX\wedge dY\) is Hodge harmonic, so the self-adjoint curvature endomorphism in the Weitzenböck formula kills it. Contracting with that form gives \(\operatorname{div}\nabla f=0\).

At a product center write \(R\) for distance to the center, \(I(R)=\int_{B_R}f^2\), \(S(R)=\int_{\partial B_R}f^2\) and \(D(R)=\int_{B_R}|df|^2\). The radial field \(X_R=\nabla(R^2/2)\) has derivative with eigenvalues \(1,1,1,v_c\cot v_c\), where \(v_c\) is spherical distance to the center. On \(B_R\) one has \(1-R^2\le v_c\cot v_c\le1\) by \(\sin v_c-v_c\cos v_c=\int_0^{v_c}u\sin u\,du\le v_c^3/3\) and \(\sin v_c\ge v_c/2\). Green's identity and differentiation give
\[
 D=\int_{\partial B_R}f\partial_Rf,\qquad
 S'=(3/R+\delta(R))S+2D,\qquad -R\le\delta(R)\le0.
\]
The vector field \(|df|^2X_R-2(X_R f)\nabla f\) has divergence at least \((2-R^2)|df|^2\) by the same eigenvalue bounds. Its boundary trace gives \(D'\ge(2/R-R)D+2\int_{\partial B_R}(\partial_Rf)^2\). Thus \(N=RD/S\) satisfies \(N'\ge-RN\) by Cauchy–Schwarz. To ensure \(S>0\), sum the same identities on the harmonic pair \((f,\epsilon_0)\) for any positive constant \(\epsilon_0\), then let \(\epsilon_0\downarrow0\) in the resulting integral inequality.

Put \(Q(R)=e^{R^2/2}S(R)/R^3\). It is nondecreasing with \((\log Q)'=2N/R+\delta(R)+R\). For \(0<\lambda\le1/32\) and \((R_1,R_2,R_3)=(\lambda/2,2\lambda,3\lambda)\), monotonicity of \(e^{R^2/2}N(R)\) gives \(N(R)\le e^{R_3^2/2}N(R_2)\) below \(R_2\) and \(N(R)\ge e^{-R_3^2/2}N(R_2)\) above it. Integrating gives
\[
 \log Q(R_2)-\log Q(R_1)
 \le4\bigl(\log Q(R_3)-\log Q(R_2)\bigr)+R_3^2/2
\]
since \(e^{R_3^2}<8/7\) and \(\log4/\log(3/2)<7/2\). Thus \(Q(2\lambda)^5\le2Q(\lambda/2)Q(3\lambda)^4\). In the identity \(I(R)=\int_0^R e^{-t^2/2}t^3Q(t)\,dt\), use monotonicity and \(e^{-8\lambda^2}>3/4\). These give \(I(2\lambda)\le4\lambda^4Q(2\lambda)\), \(I(\lambda)\ge\lambda^4Q(\lambda/2)/8\), and \(I(4\lambda)\ge\lambda^4Q(3\lambda)\), with the last two integrals restricted to \([\lambda/2,\lambda]\) and \([3\lambda,4\lambda]\). Combining gives
\[
 I(2\lambda)^5\le2^{14}I(\lambda)I(4\lambda)^4. \tag{4}
\]
[E19 frequency argument](E19_FLUX_LOWER.md#three-radii-on-the-product-metric)

## Iteration

Choose four meridian steps of length \(a\), reaching \(65/512\), and enlarge to \(b\) at that center by nesting. Divide the remaining meridian into 63 equal steps and the parallel into 13 equal steps. These lengths are at most \(b\) since \(32(2\pi/3-65/512)<63\) and \(32\pi\sqrt3/14<13\), by \(\pi<22/7\) and \(\sqrt3<7/4\). Along a step of length at most \(\lambda\), the preceding radius-\(\lambda\) ball lies in the new radius-\(2\lambda\) ball. If \(J,J'\) denote the old and new inner-ball energies, (3) and (4) give \(J'\ge2^{-186}J^5\). The enlargement preserves the lower bound by inclusion. After 80 steps starting with (2), the endpoint energy exceeds \(2^{-186(5^{80}-1)/4}=\delta'\). The inequality \(186(5^{80}-1)/4<4\cdot10^{57}\) is an integer comparison. Stokes with the matched outward orientation gives \(\mathcal F_{1/8}=\int_{W_{1/8}}|\Omega|^2\ge\int_{B_b(z_*)}f^2\), and nesting gives the same lower endpoint for every larger cut. [E11 Stokes orientation](E11_RESTORED_CRADLE.md#exact-end-matching-and-the-positive-restored-flux) · [E17 nested marks](E17_NESTED_CRADLE_MARKS.md)
