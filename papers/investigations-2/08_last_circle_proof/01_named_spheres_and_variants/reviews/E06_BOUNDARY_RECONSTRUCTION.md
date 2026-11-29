# NSV-E06 · Independent reconstruction of the boundary-period exclusion

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance, as a non-author E replay on base fe5ddadc280501b96af2b4d930a818c9c1528fdf. The request designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. The reviewed E02 working input has SHA-256 a0d4d83dbd503e974869cf968b35659309b0a9323027061b6a201f6cecbe560f. [Frozen request](../research-progress/handoffs/REQUEST_E06_ANALYTIC_REPLAY_20261129.md) · [E02, including the wider rectangle](../notes/E02_BOUNDARY_PERIODS.md)

**Verdict.** Both latitude choices pass the replay. For every common real pair \((\lambda,\tau)\), either prescribed second-cap mark and every smooth filling satisfying the three specified exterior boundary periods and the chosen cap trace up to exact gauge, the charged native-shell bracket is nonpositive. This holds on the original oriented smooth Riemannian puncture with fixed corrected \(u_1\) end, for every admissible kernel radius, every finite seam net with a valid covering radius, and every constant Euclidean unit self-dual projection. The signed scalar of the true A1 field and the remaining cover estimates are open. [Original exterior family and flux comparison](../../../../master-2/notes/B08_EXTERIOR_FLUX_AND_SCALAR_CUTOFF_20261129.md) · [Fixed atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

## Closed negative-chiral tests and face data

In the product metric \(g_0\) take the positive coframe \(e=(d\rho,\rho\,d\alpha,d\phi,v\,d\vartheta)\), where \(v=\sin\phi\), \(c=\cos\phi\), and both angles have period \(2\pi\). The coordinate volume density is \(\rho v\). Since \(*e^{12}=e^{34}\) and \(*e^{14}=e^{23}\), the two forms
\[
 D_-=\frac{e^{12}-e^{34}}{\sqrt2},\qquad
 X_-=\frac{e^{14}-e^{23}}{\sqrt2\,\rho v}
\]
are ASD and pointwise orthogonal. The two terms of \(D_-\) are pullbacks of area forms. In \(X_-=(d\rho\wedge d\vartheta/\rho-d\alpha\wedge d\phi/v)/\sqrt2\), differentiating either scalar factor repeats a wedge direction. Thus both tests are closed. Their pointwise squared norms are \(1\) and \((\rho v)^{-2}\). The physical \(h\) gives the same chirality and integrated two-form pairings by conformal invariance.

For a product rectangle \(L=[r_0,r_1]\times[l_0,l_1]\times\mathbb T^2\), use outward-first boundary orientation. With \(a_A,b_A\) the respective normalized double-angle averages of \(A_\alpha,A_\vartheta\), the periods are
\[
\begin{aligned}
 \mathcal P_{L,D_-}(A)
  &=\frac{4\pi^2}{\sqrt2}\left(\int_{l_0}^{l_1}v[a_A]_{r_0}^{r_1}d\phi
        -\int_{r_0}^{r_1}\rho[b_A]_{l_0}^{l_1}d\rho\right),\\
 \mathcal P_{L,X_-}(A)
  &=\frac{4\pi^2}{\sqrt2}\left(\int_{l_0}^{l_1}\frac{[b_A]_{r_0}^{r_1}}v\,d\phi
        +\int_{r_0}^{r_1}\frac{[a_A]_{l_0}^{l_1}}\rho\,d\rho\right).
\end{aligned}
\]
Indeed the coefficients along the two unit negative-chiral directions are \((F_{\rho\alpha}/\rho-F_{\phi\vartheta}/v)/\sqrt2\) and \((F_{\rho\vartheta}/v+F_{\phi\alpha}/\rho)/\sqrt2\) for \(F=dA\). Angular derivatives of the other components integrate to zero. The sign follows as well from \(dA\wedge\beta=-\langle P^-dA,\beta\rangle_0dV_0\) for ASD \(\beta\). Because \(d\beta=0\), Stokes gives \(\mathcal P=-\int_{\partial L}A\wedge\beta\) on the rectangle with corners. A single-valued exact change of the boundary primitive integrates to zero. Each period prescribes one real linear combination of face data, allowing arbitrary angular dependence in the interior.

Write \(a=1/8,\ b=1/4,\ I=[1/2,5/8],\ I'=[1/2,3/4]\), \(P_J=[a,b]\times J\times\mathbb T^2\) for \(J=I\) or \(I'\), and \(N=[1/3,1/2]\times I'\times\mathbb T^2\). Both rectangles satisfy \(R^2=\rho^2+\phi^2>1/4\). They are clear of rounding since \(|q|\le1/2\) keeps distance at least \(1/4\) from each hole rim and \(7/2\) from the outer rim. They miss the attaching bands through the atlas tube of radius \(5/4\) because \(\phi\le3/4<\pi/3-5/64\). The radial intervals are disjoint. Cauchy–Schwarz for the two orthogonal ASD directions on \(P_J\) and the diagonal direction on \(N\) gives
\[
 E_{P_J\cup N}^2\ \ge\
 \frac{\mathcal P_{P_J,D_-}^2}{V_J}
 +\frac{\mathcal P_{P_J,X_-}^2}{4\pi^2\log2\int_J v^{-1}d\phi}
 +\frac{\mathcal P_{N,D_-}^2}{V_N}.
\tag{1}
\]
Here \(E_L=\|P_h^-dA\|_{L^2(L,h)}\), \(V_J=\operatorname{vol}_0(P_J)\), and \(V_N=\operatorname{vol}_0(N)\). The mixed norm integrates \(\rho^{-1}d\rho\) over \([a,b]\). [Atlas, §§1–3](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

The exact self-dual control \(A_+=(\rho^2d\alpha/2-c\,d\vartheta)/\sqrt2\) gives \(dA_+=(e^{12}+e^{34})/\sqrt2\). Both boundary periods vanish on each rectangle, and the jumps cancel directly in the diagonal formula. The mixed sign and norm control \(A_X=(\log\rho\,d\vartheta+\log\tan(\phi/2)\,d\alpha)/\sqrt2\) gives \(dA_X=X_-\). Its diagonal period is zero and its mixed period on \(P_J\) is \(4\pi^2\log2\int_J v^{-1}d\phi\).

## Evaluation on the common boundary data

Use \(D=\rho^2+2(1-c)\), \(f=-1/(4\sqrt2D)\), \(G=B+\lambda f\rho\chi' d\alpha+\tau M\), \(B=\chi K/(2\sqrt2D^2)\), \(M=\kappa K/(2\sqrt2)\), \(K=\rho^2d\alpha-v^2d\vartheta\). The flat-ended step \(S\) gives \(\chi=1-S(8\rho-1)\), \(\kappa=1-S(8\rho-4)\). Differentiation gives \(f_\rho=\rho/(2\sqrt2D^2)\) and \(f_\phi=v/(2\sqrt2D^2)\). On each \(P_J\), \(\kappa=1\), \(\chi(a)=1,\ \chi(b)=0,\ \chi'(a)=\chi'(b)=0\). With \(m=\int_a^b\rho\,d\rho=3/128\), the diagonal period is \(p_J+\tau q_J\) with
\[
\begin{aligned}
 p_J&=4\pi^2\int_J v\left[-\frac{a^2}{4D(a,\phi)^2}
  +\frac12\int_a^b \frac{\rho\chi(\rho^2 c-2(1-c))}{D^3}\,d\rho\right]d\phi,\\
 q_J&=4\pi^2m\int_J v\frac{1+c}{2}\,d\phi,\qquad V_J=4\pi^2m\int_J v\,d\phi.
\end{aligned}
\]
The first term comes from the planar endpoint difference and the second from differentiating \(v^2 D^{-2}\) in the sphere term. The scalar-cutoff correction contributes a planar endpoint difference with both endpoints zero. On both intervals \(2(1-c)>1/16\ge\rho^2c\), using the fourth-order cosine bound at \(1/2\). Thus \(p_J<0\) and \(0<q_J<V_J\). The period rises through zero only at \(\tau=-p_J/q_J>0\) for either \(J\) and every \(\lambda\).

On \(I\), \(D(a,\phi)\le13/32\) by \(2(1-c)\le\phi^2\), yielding \(p_I/V_I\le-512/507\). The root exceeds \(512/507\). For \(|\tau|\le1/4\) the period per unit volume is smaller than \(-3/4\), giving diagonal energy \(>V_I(3/4)^2>27\pi^2/10240>1/50\). On \(I'\), \(D(a,\phi)\le37/64\) yields \(p_{I'}/V_{I'}\le-2048/4107\). Since \(2048/4107>1/4+1/5\), the period per unit volume is smaller than \(-1/5\) in the same amplitude range. With \(V_{I'}>3\pi^2/320\), its diagonal energy is \(>3\pi^2/8000>1/300\). The volume estimates use \(v>2/5\), from the cubic lower bound for \(\sin(1/2)\) and monotonicity on \(I'\).

The mixed unit coefficient of \(dG\) is \((\lambda-1)v\chi'/(4D^2)\). The contributions \(-\chi f_{\rho\phi}\) from \(\partial_\rho G_\vartheta/v\) and \(\chi f_{\rho\phi}\) from \(\partial_\phi G_\alpha/\rho\) cancel. What remains is \((\lambda-1)f_\phi\chi'/\sqrt2\), with zero mode contribution since \(\kappa=1\). The factor \(1/(\rho v)\) of the mixed test cancels the volume density, leaving
\[
 \mathcal P_{P_J,X_-}(G)=(1-\lambda)C_J,\qquad
 C_J=\pi^2\int_J\int_a^b \frac{-\chi' v}{D^2}\,d\rho\,d\phi>0 .
\]
The sign is that of \(1-\lambda\), and the only zero is \(\lambda=1\). Using \(\int_a^b(-\chi')d\rho=1\), \(v>2/5\), and \(D\le29/64<1/2\) on \(P_I\) or \(D\le5/8\) on \(P_{I'}\), the respective strict lower bounds for \(C_J\) are \(\pi^2/5\) and \(32\pi^2/125\). The mixed squared norms are smaller than \(5\pi^2/4\) and \(15\pi^2/8\), using \(\log2<1\) and \(\log2<3/4\) from the trapezoid bound on \(1/t\) over \([1,2]\). In (1) the mixed terms for \(\lambda\ne1\) exceed \((4\pi^2/125)(1-\lambda)^2\) and \((8192\pi^2/234375)(1-\lambda)^2\), respectively. Both coefficients exceed \(1/4\) using \(\pi>3\).

On \(N\), \(\chi=0,\ \kappa=1\), and the sole ASD coefficient of \(G\) is the diagonal \(\tau(1+c)/2\). Its period is \(4\pi^2(5/72)\tau\int_{I'}v(1+c)/2\,d\phi\) and has exactly the sign of \(\tau\). With \(V_N>\pi^2/36\) and \(c>1/2\), the diagonal term is at least \(\pi^2\tau^2/64\) and strictly greater than \(\tau^2/8\) for \(\tau\ne0\). The three prescribed periods have no common zero, since the first diagonal period is nonzero at \(\tau=0\). An exact self-dual field with a primitive on the rectangles has all three periods zero. [Original scalar interpolation and mode](../../../../master-2/notes/B08_EXTERIOR_FLUX_AND_SCALAR_CUTOFF_20261129.md)

## Signed cap flux and uniform upper enclosure

At \(s=1/8\) or \(3/16\), let \(U_s\) denote the second cap enlarged to its indicated physical cut and \(W_s\) the restored product solid with framing \(q=c_2(t)+\epsilon(w_1,w_2)\), \(\phi=2\pi/3+\epsilon w_3\), \(\vartheta=2\pi t\), \(\epsilon=1/16\). In the positive Cartesian product volume the longitude differential passes three transverse factors and the \(c_2'(t)dt\) terms disappear. The pullback is \(-2\pi\epsilon^3v\,dt\wedge d^3w\), or \(2\pi\epsilon^3 v(1+s)^2ds\wedge dt\wedge dA_n\) at \(w=(1+s)n\). Both \(U_s\) and \(W_s\) give \(dt\wedge dA_n\) at their outward boundary, using disk-then-sphere orientation on the cap. With \(j_s^*A=j_s^*G+d\psi_s\), the curvature pulls back identically and the added integrand \(d(\psi_s j_s^*dG)\) has zero boundary integral. Thus
\[
 \mathcal F_s=\int_{W_s}dG\wedge dG
 =\|P_h^+dA\|_{L^2(U_s,h)}^2-\|P_h^-dA\|_{L^2(U_s,h)}^2.
\]
This uses only the trace at the chosen cut. Locally in the oriented Cayley chart the exact self-dual control \(C=\iota_Z\gamma/2\) satisfies \(dC=\gamma\) and \(\gamma\wedge\gamma=dV_{\mathrm E}\) for a unit self-dual constant \(\gamma\). The positive energy sign follows and every native-shell moment of this local control equals one. [Framing and signed seams](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams)

Let \(\delta_s=(1+s)/16\le19/256\). On either \(W_s\), the mean value bound for cosine gives \(D\ge3-2\delta_s>11/4\) and the product volume bound is \((8\pi^2/3)\delta_s^3<11/1000\). The original step \(S\) satisfies \(S'=e^{4-z}/I_S\) on \(0<u<1\), where \(z=1/(u(1-u))\) and \(I_S=\int_0^1 e^{4-z}du\). On \(|u-1/2|\le1/4\), \(z-4\le(64/3)(u-1/2)^2\). Integrating the cubic Taylor lower bound for the exponential of the negative latter expression gives \(I_S\ge1/2-2/9+4/45-16/567>1/3\). Thus \(S'<3\) and
\[
 |S''|\le 3z^2e^{4-z}\sqrt{1-4/z}\le24\sqrt{z-4}\,e^{-(z-4)/2}\le24e^{-1/2}<15 .
\]
The middle inequality uses \(z^2e^{-z/2}\le16e^{-2}\) for \(z\ge4\). By flatness at the endpoints, the extended cutoffs satisfy \(|\chi'|,|\kappa'|<24,\ |\chi''|<960\).

The product identities \(|K|^2=\rho^2+v^2,\ |dD|=2|K|,\ dK=2e^{12}-2c e^{34}\) give \(|dK|<3\). For \(dB\) and \(T=d(f\rho\chi' d\alpha)\) the support has \(\rho\le1/4\), giving \(|K|<9/8,\ |dD|<9/4\). For \(dM\) use \(\rho\le5/8\) and \(|K|<6/5\). The product rule gives
\[
 |dB|<\frac38\left(\frac{24(9/8)+3}{(11/4)^2}
       +\frac{2(9/4)(9/8)}{(11/4)^3}\right)<4,\qquad
 |dM|<\frac38\left(24\cdot\frac65+3\right)<12 .
\]
For \(T\) also \(\rho\ge1/8\), \(|f|<3/44\) and \(|df|<27/484\), so
\[
 |T|\le |f|(|\chi''|+|\chi'|/\rho)+|df|\,|\chi'|
 <(3/44)(960+192)+(27/484)24<80.
\]
The form \(T=d(f\rho\chi')\wedge d\alpha\) has \(T\wedge T=0\) everywhere, including its extended zero region. The flux is affine in \(\lambda\) at fixed \(\tau\), with slope \(2\int_{W_s}T\wedge(dB+\tau dM)\). With \(x=|\tau|,\ y=|\lambda|\), the wedge pairing therefore gives
\[
 |\mathcal F_s|<\frac{11}{1000}\big[(4+12x)^2+160y(4+12x)\big].
\tag{2}
\]
[Step and scalar-cutoff conventions](../../../../master-2/reviews/E30_SCALAR_CUTOFF_INTERPOLATION_REPLAY_20261129.md) · [Original cradle and Jacobian](../../../../master-2/notes/E28_NORTH_BLEND_CRADLE_FLUX_20261129.md)

## Every admissible radius, net and amplitude

Use E20's comparison for smooth global \(A\) equal to the corrected end primitive for the fixed physical \(u_1\) sufficiently far out. Inverted coordinates reverse orientation, so the recorded raw column \((dx^{12}-dx^{34})/\sqrt2\) is physically self-dual. Its leading chiral defect is \(q/r^2\), with \(q=-|v_\infty|^2(dx^{12}+dx^{34})/(12\sqrt2)\) for \(v_\infty=(0,0,-x^4/r,x^3/r)\). The correction removes that term and leaves \(O_\infty(r^{-4})\). The exact error identity uses \(E=\|P_h^-dA\|_2\) on the entire puncture, including the corrected tail. In particular \(E^2\ge E_{P_J\cup N}^2\). The weighted inverse that identifies the actual field is inherited from A1 and E20. The contradiction below uses the charged bracket and the total energy inequality. [Signed residual comparison](../../../../master-2/reviews/E20_SIGNED_RESIDUAL_REPLAY_20261129.md)

In the oriented Cayley chart the shell \(S_0=D_{17/16}\setminus\overline D_{15/16}\) lies in both \(U_s\). The projection to \((\xi,|Y|)\) is 1-Lipschitz. Subtracting the profile-circle radii and the separation of their centers gives clearance at least \(d=e^{-1}-e^{-17/16}\) to both shell boundaries. For \(0<\ell<d\), \(k_\ell=12(\pi^2\ell^4)^{-1}(1-|Z|^2/\ell^2)_+^2\) has mass one and squared \(L^2\) norm \(24/(5\pi^2\ell^4)\), from radial integrals \(1/12\) for \(t(1-t)^2\) and \(1/30\) for \(t(1-t)^4\) with \(t=|Z|^2/\ell^2\). The squared unit-direction derivative norm is \(96/(5\pi^2\ell^6)\), from \(1/30\) for \(t^2(1-t)^2\) and the angular factor \(1/4\).

Let \(c_0,c_1\) be the respective norms, \(Q=P_h^+dA\), and \(H=\|Q\|_{L^2(S_0,h)}\). The scalar projection on the unit \(\gamma\), extended by zero off \(S_0\), has Euclidean \(L^2\) norm at most \(H\). Full-space translation of \(k_\ell\) bounds the change of the trial moment \(t(z)\) by \(c_1H|z-z_j|\), including paths whose intermediate translates cross the shell. Positivity of \(\min_j t(z_j)-c_0 E-\eta c_1 H\) then gives \(t(z)>c_0E\) at every seam center \(z\), for any finite seam net with covering radius at most \(\eta\).

At the seven profile slices \(k\pi/12\), \(3\le k\le9\), each sphere has radius \(b=\cosh1+\sinh1\sin(k\pi/12)>2\). A maximal set with chord spacing \(1/20\) covers each sphere by caps of area \(\pi/400\), so each supplies at least \(6{,}400\) centers. The inter-slice distance is at least \(2\sinh1\sin(\pi/24)>1/5\) by profile projection. The \(44{,}800\) radius-\(\ell\) balls are disjoint since \(d<1/(16e)<1/40\). Each ball lies in the common product shell and Cauchy–Schwarz forces its \(Q\)-energy to exceed \(E^2\). Subtracting the ASD cap energy, at most \(E^2\), then forces \(\mathcal F_s>44{,}799 E^2\). [Shell geometry](../../../01_chiral_transfer_and_pole_forms/notes/E08_SIGNED_COLLAR_MOMENTS.md) · [All-radius packing](../../../../master-2/reviews/E27_ALL_RADII_REPLAY_20261129.md)

| Real amplitude range | Lower bound for \(E_{P_J\cup N}^2\) | Upper bound for \(\lvert\mathcal F_s\rvert\) |
| --- | --- | --- |
| \(y\le2,\ x\le1/4\) | \(>1/300\), or \(>1/50\) on \(I\) | \(<26\) |
| \(y\le2,\ x>1/4\) | \(>x^2/8\) | \(<403x^2\) |
| \(y>2\) | \(>y^2/16+x^2/8\) | \(<15y^2+13x^2\) |

For the first row the right side of (2) is at most \(11(49+320\cdot7)/1000=25.179\). For the second, \(4+12x\le28x\) and \(x<4x^2\) give an upper coefficient \(11(784+35840)/1000=402.864\). In the third, \(|1-\lambda|>y/2\), \(4+12x<2y+12x\), and the square bracket in (2) is bounded by \(324y^2+1968xy+144x^2\le1308y^2+1128x^2\). The mixed floor is strict even at \(x=0\). Multiplying each lower bound by \(44{,}799\) contradicts its cap upper bound. Either \(P_I\) or \(P_{I'}\) suffices, with the two periods prescribed on the chosen rectangle and the mode period on \(N\).

The larger cap cut supplies an alternate flux boundary enclosing the same native shell. The conclusion applies to the original B08 radius-one scalar estimator for the specified exterior periods and incoming trace. The outer-interface scalar test at \(17/16\), altered boundary datasets, and the true \(u_1\) margin on the 223-piece compact atlas require separate evidence.
