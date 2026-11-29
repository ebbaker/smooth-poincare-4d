# NSV-E19 · An explicit positive lower bound for the restored flux

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet. Requested helper setting gpt-6.2-sol/ultra, actual serving settings unavailable. Input base fe5ddadc2805 with the linked working-tree sources. The calculation uses the prescribed smooth oriented Riemannian metric, first residue \(u_1\), the [E11 compact correction](E11_RESTORED_CRADLE.md) and the [E17 common restoration](E17_NESTED_CRADLE_MARKS.md). [Frozen request](../research-progress/handoffs/REQUEST_R10_R11_20261129.md) · [Register](../research-progress/REGISTER.md)

For every marked cut in the interval, including the largest cut used in R10, the E11 flux satisfies
\[
 \boxed{\mathcal F_s>2^{-64\cdot 5^{200000}},\qquad 1/8\le s\le 3/16.}
\]
The same bound holds for the energy of the restored field restricted to an explicit ball about the \(t=0\) slot joint of the second core at \(q=0,\phi=2\pi/3\). The bound follows by propagating a signed pole moment. Its size leaves the strict filling-energy ratio and the native signed trace open.

## The seed and its energy

Write \(g_Y\) for the compact restored metric, \(\Omega=dA_Y\) for the E11 exact closed self-dual form and \(h_Y\) for the conformal blow-up. Two-form energies agree in these metrics. In the normal chart about the pole write \(\rho=|y|\), \(x=y/\rho^2\), \(r=1/\rho\), \(p_x=(x_3^2+x_4^2)/r^2\). Use the E24 corrected primitive
\[
 A_*=\frac{[1+r^{-2}(1+p_x)/12]U_x+[-1+r^{-2}p_x/12]V_x}{2\sqrt2},
 \qquad U_x=x_1\,dx_2-x_2\,dx_1,\quad V_x=x_3\,dx_4-x_4\,dx_3.
\]
Its leading form is \(\beta=(dx^{12}-dx^{34})/\sqrt2\), physically self-dual because inversion reverses the raw orientation. Put \(A=H((r-8)/8)A_*\) in the pole chart and extend by zero. The frozen smooth step \(H(u)=j(u)/(j(u)+j(1-u))\), with \(j(u)=e^{-1/u}\) for \(u>0\) and zero otherwise, is flat at the joins. It obeys \(0\le H'\le8\). Indeed \(H'=H(1-H)(u^{-2}+(1-u)^{-2})\) in the open interval. For \(1/4\le u\le3/4\), each inverse square is at most 16 and \(H(1-H)\le1/4\). For \(0<u\le1/4\), setting \(v=1/u\) bounds the derivative by \((v^2+16/9)e^{4/3-v}\). This decreases for \(v\ge4\) and its value at 4 is less than 8 by \(e^{8/3}\ge1+8/3\). The right end follows by symmetry. [B04 pole metric](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) · [E24 corrected formula](../../../../master-2/notes/E24_COUPLED_END_20261129.md#forms-and-physical-projection) · [Frozen marked step](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md)

On \(r\ge8\), use the inverted compact product metric with its scalar factor removed. It has three unit eigenvalues and one eigenvalue \(\operatorname{sinc}^2(\sqrt{p_x}/r)\). Its volume is at most Euclidean and its two-form norm is at most \(6/5\) of the Euclidean norm. The formula for \(A_*\) gives \(|A_*|_{\mathrm E}\le r/2\). E22 bounds \(|dA_*-\beta|_{\mathrm E}\le1/(3r^2)\) by differentiating the explicit correction. That flat estimate applies throughout this chart and gives \(|dA_*|<2\) in the scalar-rescaled metric. On \(8\le r\le16\), the cutoff derivative in \(r\) is at most one, giving \(|dA|<2+(3/5)r<12\). For \(r\ge16\), E22 gives physical negative-chiral norm \(|P^-dA_*|\le(7/100)r^{-4}\) in \(h_Y\). Use the Euclidean radius-16 ball for the annulus volume and integrate the squared tail to get
\[
 E^2:=\|P^-dA\|_2^2<12^2\cdot5\cdot16^4+1<2^{26}.
\]
The annulus estimate counts the full exterior derivative. The scalar factor removed on that annulus preserves two-form energies and the chiral projection. [E22 derivative and residual estimates](../../../../master-2/reviews/E22_FIRST_COLUMN_REPLAY_20261129.md)

For \(b=A_Y-A\), the E11 decay gives \(b=O(r^{-3/2})\), \(db=O(r^{-5/2})\) on the end. Stokes gives \(\int db\wedge db=0\) since the boundary term is \(O(r^{-1})\) on a sphere of radius \(r\). Also \(P^-db=-P^-dA\). On the restored background,
\[
 \|\Omega-dA\|_2^2=2E^2<2^{27}.
 \tag{1}
\]
[E11 end rates and uniqueness](E11_RESTORED_CRADLE.md) · [E20 Stokes identity](../../../../master-2/reviews/E20_SIGNED_RESIDUAL_REPLAY_20261129.md#global-trials-and-exact-error)

## The corridor and initial moment

Use the compact product metric \(dq^2+g_{S^2}\) on the untouched face. As in E07, \(t\) is longitude divided by \(2\pi\), and \(\phi\) is the polar angle from the north pole. Let
\[
 a=2^{-16},\qquad \rho_0=2^{-12}=16a,\qquad
 z_0=(q=0,\phi=\rho_0,t=1/14).
\]
Follow the meridian \(q=0,t=1/14\) to \(\phi=2\pi/3\), then follow that parallel to \(t=0\). Its endpoint \(z_*\) is the slot joint of the second core. The first slot has entry \(x^{-1}\), so \(c_1(1/14)=(-2,0)\) since \(H(1/2)=1/2\). The speed of each \(c_i\) in \(t\bmod 1\) is at most \(7(2\pi)8=112\pi\). All radii and path lengths below use the ambient product distance. [E07 atlas, §§1–4](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

Every radius-\(4a\) ball centered on this path lies in the product face of \(Y\setminus p\). Its planar coordinate satisfies \(|q|\le4a\), which leaves distance at least \(3/4-4a\) to the holes and avoids the outer edge and rounding. The first tube and its entire changed metric band lie within physical transverse distance \(9/128\) from the longitude-indexed core. If a ball on the meridian meets that latitude band, a product geodesic to the candidate point has length at most \(4a\) and stays within \(|\phi-\pi/3|\le9/128+8a\), where \(\sin\phi>1/2\). Its longitude variation in \(t\) is at most \(4a/\pi\). Hence the first core planar coordinate there differs from \((-2,0)\) by at most \(112(4a)\), leaving \(|q-c_1(t)|\ge2-113(4a)>9/128\). The latitude of the parallel separates its balls from the first band. The second tube has the restored product metric. These balls stay a positive product distance of at least \(\rho_0-4a\) from the pole. [Physical collars and metric cutoff](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams)

The endpoint ball \(B_a(z_*)\) lies inside \(W_s\) for every mark. Along a product geodesic to a point in that ball \(\sin\phi>1/2\), so \(|t|\le a/\pi\) in the lift about zero. Since \(c_2(0)=0\), \(|q-c_2(t)|\le113a\). Together with \(|\phi-2\pi/3|\le a\), this bounds the physical transverse norm by \(114a<1/16\). The physical radius of \(W_s\) is \((1+s)/16\).

Let \(f=\langle\Omega,dX\wedge dY\rangle_{g_Y}\) on these balls. Self-duality and closedness imply that \(\Omega\) is Hodge harmonic. The planar area \(dX\wedge dY\) is parallel and locally closed and coclosed. In the Weitzenböck formula the self-adjoint curvature endomorphism therefore annihilates it. Contracting the formula for \(\Omega\) gives the scalar equation \(\Delta f=0\). Also \(|f|\le|\Omega|\).

On \(B_a(z_0)\) the seed is exactly \(A_*\), since \(\rho\le\rho_0+a<1/16\). In compact normal coordinates \(y=(q,y_3,y_4)\), put \(v^2=y_3^2+y_4^2\). The coefficient of \(U_y=X\,dY-Y\,dX\) in \(2\sqrt2 A_*\) is
\[
 k=\rho^{-4}+\tfrac1{12}(\rho^{-2}+v^2\rho^{-4}).
\]
The \(V_y\)-term has zero planar derivative component, so \(dA_*(\partial_X,\partial_Y)=(2k+q\cdot\nabla_q k)/(2\sqrt2)\). Here \(|q|^2/\rho^2\le1/225\). Both terms from the \(1/12\) correction contribute nonnegatively. The leading term is \(\rho^{-4}(1-2|q|^2/\rho^2)/\sqrt2>1/(2\rho^4)\). Since \((\rho_0+a)^4<2\rho_0^4\), the projected derivative is at least \(1/(4\rho_0^4)\). The ball's product volume \(V_0\) is at least \(a^4\), since the normal-coordinate density is at least \(1/2\) and the Euclidean four-ball has volume \(\pi^2 a^4/2\). Equation (1) gives the signed moment
\[
 \frac{1}{\sqrt{V_0}}\int_{B_a(z_0)} f
 \ge \frac{a^2}{4\rho_0^4}-\|\Omega-dA\|_2
 >2^{14}-3\cdot2^{12}=2^{12}.
 \tag{2}
\]
In particular \(\int_{B_a(z_0)}f^2>2^{24}\).

On each radius-\(4a\) ball of the path, \(\|\Omega-dA\|_{L^2}<2^{14}\) by (1). Within the support of \(dA\) on these balls, \(r\le(\rho_0-4a)^{-1}<2^{13}\). On \(8\le r\le16\) the full-derivative bound above gives energy less than \(2^{26}\). On \(16\le r\le2^{13}\), the derivative bound \(2\) and volume bound \(5(2^{13})^4\) give energy less than \(2^{57}\). Their sum is less than \(2^{58}\), so each ball obeys
\[
 \int_{B_{4a}}f^2\le\|\Omega\|_{L^2(B_{4a})}^2
 <(2^{29}+2^{14})^2<2^{60}.
 \tag{3}
\]

## Three radii on the product metric

At a single center let \(r\) now denote product distance to that center. Set \(I(r)=\int_{B_r}f^2\), \(S(r)=\int_{\partial B_r}f^2\), \(D(r)=\int_{B_r}|df|^2\). On these product balls the radial vector field \(X_r=\nabla(r^2/2)\) has covariant derivative with eigenvalues \(1,1,1,v\cot v\), where \(v\) is distance to the center in the unit spherical factor. The last eigenvalue lies between \(1-r^2\) and 1 because \(v\le r\), \(\sin v-v\cos v=\int_0^v u\sin u\,du\le v^3/3\), and \(\sin v\ge v/2\). In particular \(\Delta_{\rm div}r=(3+\epsilon_r)/r\), with \(-r^2\le\epsilon_r\le0\) for the convention \(\Delta_{\rm div}=\operatorname{div}\nabla\).

Green's identity gives \(D=\int_{\partial B_r}f\,\partial_r f\). Differentiating the sphere integral yields
\[
 S'=\tfrac3r S+2D+\delta(r)S,\qquad -r\le\delta(r)\le0.
\]
The divergence of \(|df|^2 X_r-2(X_r f)\nabla f\) equals
\((\operatorname{div}X_r)|df|^2-2\langle\nabla_{\nabla f}X_r,\nabla f\rangle\), since \(\Delta_{\rm div}f=0\). The expression is at least \((2-r^2)|df|^2\). Integrating and using its normal trace gives
\[
 D'\ge (2/r-r)D+2\int_{\partial B_r}(\partial_r f)^2.
\]
Therefore the frequency \(N(r)=rD(r)/S(r)\) has \(N'\ge-rN\) by Cauchy–Schwarz, and \(e^{r^2/2}N(r)\) is nondecreasing. One may apply the proof to the harmonic pair \((f,\delta_0)\) with constant \(\delta_0>0\), summing the identities over the two entries, to ensure \(S>0\). The resulting energy inequality for \(f^2+\delta_0^2\) passes to the limit \(\delta_0\downarrow0\).

Put \(Q(r)=e^{r^2/2}S(r)/r^3\). Then \(Q\) is nondecreasing because
\[
 (\log Q)'=2N/r+\delta(r)+r,\qquad 0\le\delta(r)+r\le r.
\]
For \(r_1=a/2,\ r_2=2a,\ r_3=3a\), integrate on \([r_1,r_2]\) using \(N(r)\le e^{r_3^2/2}N(r_2)\) and on \([r_2,r_3]\) using \(N(r)\ge e^{-r_3^2/2}N(r_2)\). This gives
\[
 \log Q(r_2)-\log Q(r_1)
 \le4\bigl(\log Q(r_3)-\log Q(r_2)\bigr)+r_3^2/2,
\]
since \(e^{r_3^2}\log4/\log(3/2)<4\) by \((3/2)^7>4^2\) and \(e^{r_3^2}<8/7\). Consequently \(Q(2a)^5\le2Q(a/2)Q(3a)^4\). From \(I(R)=\int_0^R r^3e^{-r^2/2}Q(r)\,dr\) and monotonicity,
\[
 I(2a)\le4a^4Q(2a),\qquad I(a)\ge a^4Q(a/2)/8,\qquad I(4a)\ge a^4Q(3a).
\]
For the lower bounds restrict the integral to \([a/2,a]\) and \([3a,4a]\), respectively, and use \(e^{-8a^2}>3/4\). It follows that
\[
 I(2a)^5\le2^{14} I(a)I(4a)^4.
 \tag{4}
\]

## Iteration to the joint

Subdivide the meridian and parallel separately into \(\lceil L/a\rceil\) equal product arclength steps on each segment of length \(L\). The total number of steps \(n\) is less than \(200000\), since the path length is less than \(2\pi/3+\pi/7<13/5\). For consecutive centers \(z_j\) write \(J_j=\int_{B_a(z_j)}f^2\). The \(a\)-ball of the preceding center lies in the \(2a\)-ball of the next center. Equations (3) and (4) give \(J_{j+1}\ge2^{-254}J_j^5\). By (2), \(J_0>1\), and induction gives \(J_n>2^{-254(5^n-1)/4}\). The endpoint ball lies in \(W_s\), with \(\mathcal F_s=\int_{W_s}|\Omega|^2\) by the common outward trace orientation and Stokes. Hence \(\mathcal F_s\ge J_n>2^{-64\cdot5^{200000}}\).

Reversing \(u_1\) reverses the initial signed moment and preserves the squared energies. For zero residue, the E11 uniqueness argument gives \(\Omega=0\) and the argument has zero initial moment. The bound for \(u_1\) uses the same restored field for all cuts. The optimized native filling energy and native signed moments still require their own estimates.
