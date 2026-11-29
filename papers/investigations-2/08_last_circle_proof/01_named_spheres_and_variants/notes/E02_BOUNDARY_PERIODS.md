# NSV-E02 · Boundary periods for the native second-cap estimator

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet on `fe5ddadc280501b96af2b4d930a818c9c1528fdf`. The request specifies GPT-6.2 Sol/ultra for dispatch. Exact serving variant and effort are unavailable. Working derivation for the original smooth oriented Riemannian minus sphere, its physical metric \(h\), normalized first pole coefficient \(u_1\), and complete coordinate-framed atlas, pending independent replay. [Frozen packet](../research-progress/handoffs/REQUEST_R01_R02_20261129.md) · [Atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [Original exterior family](../../../../master-2/notes/B08_EXTERIOR_FLUX_AND_SCALAR_CUTOFF_20261129.md)

For each common pair \((\lambda,\tau)\in\mathbb R^2\) and either second-cap mark \(s=1/8,3/16\), take any smooth global trial \(A\) with the original corrected \(u_1\) end. Prescribe its tangential trace up to exact gauge on the corresponding marked cap boundary. On the two exterior rectangles it suffices to prescribe three real boundary pairings of \(A\) to the values of the original exterior family at that same pair. These conditions exclude a positive charged B08 native-shell bracket for every allowed kernel radius, every finite seam net with a valid covering radius, and every constant Euclidean unit self-dual test form in the Cayley chart. All components of the filling may vary inside both rectangles and the cap. The true signed trace remains open.

## Boundary tests on the product face

Write \(v=\sin\phi\), \(c=\cos\phi\), and \(g_0=d\rho^2+\rho^2d\alpha^2+d\phi^2+v^2d\vartheta^2\). The positive orthonormal coframe has this coordinate order, so \(e^{12} = \rho\,d\rho\wedge d\alpha\), \(e^{34}=v\,d\phi\wedge d\vartheta\), and \(*e^{14}=e^{23}\). Choose \(J=I=[1/2,5/8]\) or \(J=I'=[1/2,3/4]\) and write \(P=[a,b]\times J\times\mathbb T^2\) with \([a,b]=[1/8,1/4]\). Set \(N=[1/3,1/2]\times I'\times\mathbb T^2\) for the mode. Both angles have period \(2\pi\). The rectangles sit on the retained product face outside the north blend, attaching bands and rounding. The lowest attaching latitude is at least \(\pi/3-5/64>3/4\). In particular \(P,N\) are disjoint from both enlarged second caps. [Original exterior geometry](../../../../master-2/reviews/E29_NORTH_CUTOFF_AND_EXTERIOR_MODE_REPLAY_20261129.md)

Use the closed ASD two-forms

\[
 \beta_D=\frac{e^{12}-e^{34}}{\sqrt 2},\qquad
 \beta_X=\frac{e^{14}-e^{23}}{\sqrt 2\,\rho v}
        =\frac{1}{\sqrt 2}\left(\frac{d\rho\wedge d\vartheta}{\rho}
                              -\frac{d\alpha\wedge d\phi}{v}\right).
\]

The diagonal form is the difference of the two product area forms. In the mixed expression each coefficient is differentiated along a direction already present in its wedge. The chirality and energy pairings carry over to \(h\) by conformal invariance in middle degree. For a product rectangle \(L\) and either closed ASD test form \(\beta\), define

\[
 \mathcal P_{L,\beta}(A)=-\int_{\partial L} A\wedge\beta
  =\int_L \langle P^-dA,\beta\rangle_0\,dV_0 .
\]

Here the boundary has outward-first orientation. The minus sign follows from \(dA\wedge\beta=\langle dA,*\beta\rangle_0dV_0\). Stokes applies facewise for the rectangle with corners. A single-valued exact gauge on the boundary leaves the period unchanged since \(d\beta=0\). Prescribing the full tangential trace fixes both periods. If \(L=[r_0,r_1]\times[l_0,l_1]\times\mathbb T^2\) and \(a_A,b_A\) are the normalized double-angle averages of \(A(\partial_\alpha),A(\partial_\vartheta)\), the periods are

\[
\begin{aligned}
 \mathcal P_{L,\beta_D}(A)
 &=\frac{4\pi^2}{\sqrt2}\left(
   \int_{l_0}^{l_1}v\,[a_A]_{r_0}^{r_1}\,d\phi
  -\int_{r_0}^{r_1}\rho\,[b_A]_{l_0}^{l_1}\,d\rho\right),\\
 \mathcal P_{L,\beta_X}(A)
 &=\frac{4\pi^2}{\sqrt2}\left(
   \int_{l_0}^{l_1}\frac{[b_A]_{r_0}^{r_1}}v\,d\phi
  +\int_{r_0}^{r_1}\frac{[a_A]_{l_0}^{l_1}}\rho\,d\rho\right).
\end{aligned}
\]

The omitted angular derivatives of other components have zero double-angle average by periodicity. These formulas exhibit exactly which face data enter. The two tests are pointwise orthogonal, and the mode rectangle is disjoint. Thus the actual residual \(E=\|P_h^-dA\|_{L^2(X,h)}\) satisfies

\[
 E^2\ \ge\ E_{P\cup N}^2\ \ge\
 \frac{\mathcal P_{P,\beta_D}^2}{\operatorname{vol}_0(P)}+
 \frac{\mathcal P_{P,\beta_X}^2}{\|\beta_X\|_{L^2(P,g_0)}^2}+
 \frac{\mathcal P_{N,\beta_D}^2}{\operatorname{vol}_0(N)}.
\tag{1}
\]

For a self-dual control take \(A_+=(\rho^2d\alpha/2-\cos\phi\,d\vartheta)/\sqrt2\) on the product. Then \(dA_+=(e^{12}+e^{34})/\sqrt2\) and both periods vanish on either rectangle, as does its ASD residual.

## Values on the original boundary data

The exterior form on the rectangles is \(G=\chi d^cf+\lambda f d^c\chi+\tau M\), with \(D=\rho^2+2(1-c)\), \(f=-1/(4\sqrt2 D)\), \(d^cg=\rho g_\rho d\alpha-vg_\phi d\vartheta\), \(K=\rho^2d\alpha-v^2d\vartheta\), and \(M=\kappa K/(2\sqrt2)\). Here \(\chi=1-S(8\rho-1)\), \(\kappa=1-S(8\rho-4)\), and \(S\) is the original flat-ended normalized step. In particular \(\kappa=1\) on both rectangles, \(\chi=0\) on \(N\), and \(\chi'\) vanishes at both radial faces of \(P\). For \(J=I\) or \(I'\), put \(m=(b^2-a^2)/2=3/128\), \(V_J=4\pi^2m\int_J v\,d\phi\). The exact diagonal period of \(G\) on \([a,b]\times J\times\mathbb T^2\) is \(p_J+\tau q_J\), where

\[
\begin{aligned}
 p_J&=4\pi^2 \int_J v\left(-\frac{a^2}{4D(a,\phi)^2}
                +\frac12\int_a^b \frac{\rho\chi(\rho^2 c-2(1-c))}{D^3}\,d\rho\right)d\phi ,\\
 q_J&=4\pi^2m\int_J v\frac{1+c}{2}\,d\phi.
\end{aligned}
\tag{2}
\]

Indeed the diagonal ASD coefficient is \((\partial_\rho G_\alpha/\rho-\partial_\phi G_\vartheta/v)/\sqrt2\). Integrating it in \(\rho\,d\rho\) annihilates the scalar correction \(\lambda f\rho\chi' d\alpha\) by the two zero endpoints. The radial boundary term of the primitive cutoff is negative. Its sphere term is nonpositive because \(2(1-c)>1/16\ge\rho^2 c\) on both intervals. On \(I\), \(D(a,\phi)\le13/32\), so

\[
 p_I/V_I\le -512/507,\qquad 0<q_I<V_I.
\]

For \(J=I\) and \(|\tau|\le1/4\), the diagonal term of (1) is greater than \(V_I(3/4)^2>27\pi^2/10240>1/50\), using \(v>2/5\). On \(I'\), \(D(a,\phi)\le37/64\) gives \(p_{I'}/V_{I'}\le-2048/4107\) and \(0<q_{I'}<V_{I'}\). In the same amplitude range its period divided by volume is smaller than \(-1/5\). Since \(V_{I'}>3\pi^2/320\), the diagonal term is greater than \(3\pi^2/8000>1/300\). For either choice of \(J\), the exact zero is the single value \(\tau=-p_J/q_J\) with arbitrary \(\lambda\). For \(J=I\) it exceeds \(512/507\). The signed period is negative below this value and positive above it.

For the mixed test the orthonormal ASD coefficient of \(G\) is \(-(1-\lambda)v\chi'/(4D^2)\). For example, the coefficient is \((\partial_\rho G_\vartheta/v+\partial_\phi G_\alpha/\rho)/\sqrt2\). The mixed derivatives of \(f\) cancel and the two cutoff terms have opposite signs. Consequently the exact mixed period and squared norm on either first rectangle are

\[
\begin{aligned}
 \mathcal P_{[a,b]\times J\times\mathbb T^2,\beta_X}(G)
  &=(1-\lambda)C_J, &
 C_J&=\pi^2\int_J\!\int_a^b\frac{-\chi' v}{D^2}\,d\rho\,d\phi>0,\\
 \|\beta_X\|_2^2&=4\pi^2\log 2\int_J\frac{d\phi}{v}.&&
\end{aligned}
\tag{3}
\]

Its sign is that of \(1-\lambda\), and its exact zero is \(\lambda=1\) at all \(\tau\). On \(I\), \(D\le29/64<1/2\), \(v>2/5\), and \(\int_a^b(-\chi')d\rho=1\). Hence \(C_I>\pi^2/5\) and \(\|\beta_X\|_2^2<5\pi^2/4\), giving the squared residual floor \((4\pi^2/125)(1-\lambda)^2\), strict for \(\lambda\ne1\). On \(I'\), \(D\le5/8\) gives \(C_{I'}>32\pi^2/125\), and \(\log 2<3/4\) gives \(\|\beta_X\|_2^2<15\pi^2/8\). The squared residual floor there is \((8192\pi^2/234375)(1-\lambda)^2\), strict for \(\lambda\ne1\). Both floors exceed \((1-\lambda)^2/4\) when \(\lambda\ne1\).

On \(N\) the local diagonal coefficient of \(G=\tau M\) is \(\tau(1+c)/2\). Its period is exactly \(4\pi^2(5/72)\tau\int_{I'}v(1+c)/2\,d\phi\), which has the sign of \(\tau\) and vanishes exactly at \(\tau=0\). Since \(\operatorname{vol}_0(N)>\pi^2/36\) and \(c>1/2\), the last term of (1) is at least \(\pi^2\tau^2/64\) and exceeds \(\tau^2/8\) for \(\tau\ne0\). In particular the first diagonal test's cancellation at positive \(\tau\) introduces no joint zero. The estimates on \(P\cup N\) concern the three boundary periods of \(A\). The formulas for \(G\) evaluate the specified periods and impose no pointwise restrictions on \(dA\) inside either rectangle.

## Flux at the two cap marks

Write \(U_s\) for the second cap with collar through \(s\), \(W_s=\Phi_2(S^1\times \overline B^3_{1+s})\) for the solid restored in the original sphere face, and \(j_s^*A=j_s^*G+d\psi_s\) for the matching at \(s\). The coordinate framing gives \(q=c_2(t)+\epsilon(w_1,w_2),\ \phi=2\pi/3+\epsilon w_3,\ \vartheta=2\pi t\) with \(\epsilon=1/16\), \(t\in\mathbb R/\mathbb Z\). The positive product volume pulls back to \(-2\pi\epsilon^3 v\,dt\wedge d^3w\). With \(w=(1+s)n\) the positive radial coordinate comes first, and the outward orientation of both boundaries is \(dt\wedge dA_n\). On \(U_s\) the ASD energy is therefore subtracted in the signed flux. Boundary Stokes removes the exact gauge and gives the flux as an integral over \(W_s\).

\[
 \mathcal F_s=\|P_h^+dA\|_{L^2(U_s,h)}^2-\|P_h^-dA\|_{L^2(U_s,h)}^2
             =\int_{W_s} dG\wedge dG.
\tag{4}
\]

The native shell is inside both \(U_s\). At the larger mark the argument uses only the trace there, even when the trace at \(s=1/8\) changes. If both traces are prescribed, either comparison applies. In the oriented Cayley chart the cap control \(d(\iota_Z\gamma/2)=\gamma\) has \(\gamma\wedge\gamma=dV_{\rm E}\), consistent with the positive term in (4). [Cradle orientation](../../../../master-2/notes/E28_NORTH_BLEND_CRADLE_FLUX_20261129.md) · [Two-mark replay](../../../../master-2/reviews/E30_SCALAR_CUTOFF_INTERPOLATION_REPLAY_20261129.md)

Put \(B=\chi d^cf\) and \(T=d(f\rho\chi' d\alpha)\). This \(T\) is decomposable and \(T\wedge T=0\). The exact \(\lambda\) dependence in (4) is thus \(2\lambda\int_{W_s}T\wedge(dB+\tau dM)\) added to \(\mathcal F_s(0,\tau)\). On either solid \(D>11/4\) and \(\operatorname{vol}_0(W_s)\le(8\pi^2/3)(19/256)^3<11/1000\) by the triangular Jacobian and \(v\le1\). The replayed derivative bounds \(S'<3, |S''|<15\) give \(|\chi'|,|\kappa'|<24\) and \(|\chi''|<960\). On the support of \(dB,T\), \(|K|<9/8, |dD|<9/4\). Throughout both solids \(|dK|<3\) and on the support of \(dM\), \(|K|<6/5\). Thus \(|dB|<4, |dM|<12\) by the product rule. In the support of \(T\), \(\rho\ge1/8, |f|<3/44, |df|<27/484\), giving \(|T|<(3/44)(192+960)+(27/484)24<80\). With \(x=|\tau|\) and \(y=|\lambda|\), the wedge pairing of two-forms now gives the common upper bound

\[
 |\mathcal F_s|<\frac{11}{1000}\left[(4+12x)^2+160y(4+12x)\right].
\tag{5}
\]

## Exclusion for every amplitude, radius and net

The signed residual identity yields the B08 bracket \(\min_j t_j-c_0E-\eta c_1H\) on the native shell, where \(Q=P_h^+dA\), \(H=\|Q\|_{L^2(S_0,h)}\) and \(\eta\) bounds the covering radius. For the kernel of radius \(0<\ell<e^{-1}(1-e^{-1/16})\), \(c_0=\sqrt{24/5}/(\pi\ell^2)\) and \(c_1=\sqrt{96/5}/(\pi\ell^3)\). Here the global \(E^2\) includes the compact region and corrected tail. Translation by the net allowance sends a positive bracket to \(t_\ell(z)>c_0E\) at every seam center \(z\). The seven marked profile slices of E27 admit \(44{,}800\) centers with separation at least \(1/20\), and all their balls are disjoint for every permitted \(\ell<1/40\). In each ball Cauchy–Schwarz would require more than \(E^2\) of \(Q\)-energy. Equation (4) would then require \(\mathcal F_s>44{,}799E^2\ge44{,}799E_{P\cup N}^2\). [Signed residual replay](../../../../master-2/reviews/E20_SIGNED_RESIDUAL_REPLAY_20261129.md) · [Packing and translation](../../../../master-2/reviews/E27_ALL_RADII_REPLAY_20261129.md)

| Amplitude range | Periods needed | Compact squared ASD floor | Upper bound on (5) |
| --- | --- | --- | --- |
| \(y\le2,\ x\le1/4\) | diagonal on \(P\) | \(>1/300\) for either \(J\), \(>1/50\) for \(I\) | \(<26\) |
| \(y\le2,\ x>1/4\) | diagonal on \(N\) | \(>x^2/8\) | \(<403x^2\) |
| \(y>2\) | mixed on \(P\), diagonal on \(N\) | \(>y^2/16+x^2/8\) | \(<15y^2+13x^2\) |

In the first range \(4+12x\le7\). In the second, \(4+12x\le28x\) and \(x<4x^2\). In the third, \(|1-\lambda|>y/2\) and \(4+12x<2y+12x\), so the bracket in (5) is bounded by \(324y^2+1968xy+144x^2\le1308y^2+1128x^2\). The product of \(44{,}799\) with each compact floor exceeds the respective flux bound. The proof applies independently to either latitude choice, using the boundary periods on the chosen rectangle. The combined test therefore excludes every amplitude and filling under the stated constraints. The exclusion concerns this charged native-cap estimator on \(u_1\). The sign of the actual A1 trace and the common-coefficient lower bound on the rest of the 223-piece marked cover remain open.
