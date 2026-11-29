# NSV-E21a · Independent replay of the pole residual, collar extension and flux floor

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The reviewer did not produce E15a, E15b or E19. Actual serving model and effort are unavailable. Input checkout 7d7a0b949290 with the [frozen R13 request](../research-progress/handoffs/REQUEST_R13_ANALYTIC_REPLAY_20261129.md) and the three returned working notes. The replay uses the original oriented smooth Riemannian metric, pole and first residue \(u_1\) on the single restored background \(Y\).

The squared chirality residual bounds \(74{,}349\) and \(1{,}280\) both survive. The common collar gives the stated \(274{,}000\) coefficient on each square-root filling energy, with \(273{,}426\) also sufficient. The explicit E19 propagation gives the claimed positive flux floor at every named cut. These enclosures leave the strict actual filling ratio and the native signed samples open.

## Pole correction and squared residual

In the frozen compact chart the product sphere metric shortens only the angular unit direction of the second coordinate plane, by \(\sigma=\sin(\sqrt w)/\sqrt w\), \(w=r^{-2}v\), \(v=(x_3^2+x_4^2)/r^2\). The radial reflection in inversion fixes that direction and reverses the orientation. The enlarged support with lower radius \(4001/1000\) still lies inside \(|y|<1/4\). Hence throughout either support the chiral projection and two-form energy can be computed in the inverted product metric with its scalar factor dropped. [B04 pole chart](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) · [E24 primitive](../../../../master-2/notes/E24_COUPLED_END_20261129.md) · [E15a return](../notes/E15A_RESTORED_SEED.md)

Put \(c=\sqrt{1-v}\), \(s=\sqrt v\), \(J=1/\sigma\), \(f=1+r^{-2}(1+v)/12\), \(g=-1+r^{-2}v/12\). Differentiation in polar coordinates in the physically oriented coframe of E24 gives the \(02,13,03,12\) components of \(dA_*\) as
\[
 \frac1{\sqrt2}\big(c,\ -cJ(1-w/6),\ -sJ,\ -s(1+w/6)\big).
\]
The negative coordinates are the sum of the first pair and the difference of the second pair, each divided by \(\sqrt2\). With \(0\le\sigma-1+w/6\le w^2/120\), they have absolute values at most \(cJw^2/240\) and \(sJw^2/72\). Since \(J\le96/95\) for \(r\ge4\), this gives the pointwise bound \(r^{-4}/70\). The volume element integrated over the two plane angles is \(2\pi^2 r^3\sigma\,dr\,dv\). The squared tail for \(r\ge16\) is bounded by \(\pi^2/(9800\cdot16^4)<1.54\cdot10^{-8}\).

For a radial step \(\eta\), the additional negative coordinates are \(r\eta'(cf,sJg)/4\). The squared norm integrates to at most \((\pi^2/8)K(a^{-2})I\), where \(I=\int_a^{16}r^5\eta'^2\,dr\) and
\[
 K(t)=1+t/9+\frac{t^2}{144}\left(\frac{11}{12}+\frac{1}{4(1-t/6)}\right).
\]
Here \(11/12=\int_0^1(1-v)(1+v)^2\,dv\), and the second square contributes \(Jg^2\le1+(tv)^2/[144(1-tv/6)]\). Young's inequality with parameter \(10^{-4}\) gives the total upper bound
\[
 S(a,I)=(1+10^{-4})(22/7)^2K(a^{-2})I/8+
 10001(22/7)^2/(9800a^4).
\]

For the original step on \([8,16]\), write \(H'(q)=N/[2(1+\cosh z)]\), where \(z=(1-2q)/(q(1-q))\) and \(N=z^2+4+2\sqrt{4+z^2}\). Its rational majorant \(B(b)=(8+3b/2)/(4+b+b^2/12+b^3/360)\), \(b=z^2\), is decreasing. Its derivative times the positive squared denominator equals \(-2-4b/3-23b^2/120-b^3/120\). The derivative bound also gives \(H'\le2\). Pairing reflected \(q\)-cells reduces the weighted integral to the half interval. With \(q_j=j/64\), the exact rational upper sum is
\[
 T=\frac1{64}\sum_{j=0}^{31}
 \big[(1+q_j)^5+(2-q_j)^5\big]\,
 B\!\left(\frac{(1-2q_{j+1})^2}{q_{j+1}^2(1-q_{j+1})^2}\right)^2.
\]
The weight decreases and \(B\) increases over these cells, so the two endpoint choices bound every cell. Summing without per-cell rounding gives \(T<14.674265\) and \(S(8,8^4T)<74348.671\).

For \(a=4001/1000\) put \(b=16\) and \(\varepsilon=10^{-6}\). The derivative of the flat-ended step proportional to \(r^{-5}G\), \(0\le G\le1\), has weighted energy at most \(1/D_-\), where
\[
 D_-=(a^{-4}-b^{-4})/4-\varepsilon\big(a^{-5}+(b-\varepsilon)^{-5}\big).
\]
This follows from \(G^2\le G\) and bounding the two omitted endpoint integrals of \(r^{-5}\). Rational substitution gives \(D_->0\), \(1/D_-<1029.050\) and \(S(a,1/D_-)<1279.588\). Both bounds incorporate the corrected-end tail. The uncut conformally flat control has zero residual and its cut version returns precisely the \( (\pi^2/8)I \) term. In the other orientation the leading pole has nondecaying negative chirality.

Write \(C=A_Y-A\), where \(\Omega=dA_Y\) is the E11 solution on this \(Y\). The end has \(C=O_\infty(r^{-3/2})\), \(dC=O_\infty(r^{-5/2})\). The sphere boundary term in \(\int dC\wedge dC\) tends to zero as \(O(r^{-1})\). Thus \(\|P^+dC\|_2^2=\|P^-dC\|_2^2=E^2\), where \(E=\|P^-dA\|_2\), and \(\|\Omega-dA\|_2^2=2E^2\). On the entire restored cradle, including its common collar, the seed vanishes, giving the stronger local bound \(\|\Omega\|_2^2\le E^2<1280\) there. [E11 compact correction](../notes/E11_RESTORED_CRADLE.md) · [Common restoration](../notes/E17_NESTED_CRADLE_MARKS.md)

## Both filling norms on the physical annulus

On \(I=[1/8,3/16]\) of length \(\ell=1/16\), take \(K=S^1_t\times S^2\) with period one and reference metric \(ds^2+dt^2+g_{S^2}\). A smooth exact \(e=ds\wedge u+v\) satisfies \(d_Kv=0\), \(v\) exact on the slices, and \(v'=d_Ku\). Choose \(s_0\) with \(\|v(s_0)\|_{L^2(K)}\le\|v\|_2/\sqrt\ell\). Its co-closed, harmonic-orthogonal primitive \(\beta_0\) obeys \(\|\beta_0\|\le\|v(s_0)\|/\sqrt2\) by the positive product one-form spectral gap. Indeed the circle's positive eigenvalues start at \(4\pi^2\), and the sphere's start at \(2\), with the sphere one-form spectrum obtained by \(d\) and the Hodge star on the nonconstant scalar modes. Then \(\beta(s)=\beta_0+\int_{s_0}^s u\,ds\) has \(d\beta=e\) and \(\sup_s\|\beta\|^2\le(1/(2\ell)+\ell)\|e\|_2^2\).

For the affine cutoff \(q\), integrating \(qq'(\|\beta\|^2)'\) cancels the interior \(q'^2\|\beta\|^2\) term. Thus the reference extension energy is \(\int q^2|e|^2+\ell^{-1}\|\beta(3/16)\|^2\le130\|e\|^2\). Flattening the slope in endpoint zones of fractional width \(10^{-8}\) produces a derivative normalized to unit integral. Its \(L^2([0,1])\) difference from slope 1 is bounded by \(\sqrt{2\cdot10^{-8}/(1-2\cdot10^{-8})}<1/7000\). By the product rule the change in the curvature norm has coefficient at most \((1+\sqrt{129})/7000<0.002\). The smooth extension by zero in either filling therefore has reference norm at most \((\sqrt{130}+0.002)\|e\|_2\). Its outer trace differs from any other primitive trace by an exact form and a multiple of \(dt\); the exact gauge extends over either filling, and the period is optimized over \(U\) and extends closed over \(W\). [E15b return](../notes/E15B_COMMON_COLLAR.md)

The actual map has \(q=c_2(t)+\epsilon R(n_1,n_2)\), \(\phi=2\pi/3+\epsilon Rn_3\), \(\epsilon=1/16\), \(R=1+s\). The seven slots give \(\max |c_2'|=7(2\pi)\max H'=28\pi\), attained at each slot midpoint. In the physical coframe the linear substitution is a diagonal transverse block \(\operatorname{diag}(\epsilon,\epsilon R,\epsilon R)\), plus one column \((c_2',0,B)\), \(B=2\pi\sin\phi\). For \(h=19/256\) the sine is bounded below by \((433/500)(1-h^2/2)-h/2>33/40\), so \(B\ge33\pi/20\). If \(\lambda_1,\lambda_2\) are the two largest squared singular values of this substitution, then \(\lambda_2\le(\epsilon R)^2\) by restriction perpendicular to the added column, while \(\lambda_1\le(\epsilon R)^2+|c_2'|^2+B^2\). Reciprocal complementary weights for degree two show that both squared-energy distortion directions are at most \(\lambda_1\lambda_2/(\epsilon^3R^2B)\). By monotonicity of \(B+(h^2+(28\pi)^2)/B\) on this band and by \(3<\pi<22/7\), a rational upper bound is
\[
 \mathcal C=16\left(\frac{h^2}{(33/20)3}
              +\left(\frac{20\cdot28^2}{33}+\frac{33}{20}\right)\frac{22}{7}\right)
 <23976.323.
\]
The two comparisons on square-root norms cost \(\sqrt{\mathcal C}\) each. Since \(\sqrt{130}<11.402\), the resulting coefficient satisfies \(\mathcal C(11.402+0.002)<273426<274000\). It bounds both \(\sqrt{D_{\min}(\alpha_e)}\) and \(\sqrt{D_W(\alpha_e)}\) by the physical collar norm of \(e\) times the coefficient. By addition of extensions and the reverse triangle inequality, it also controls the difference of each square-root energy for two traces. This gives the same bound for the actual \(u_1\) when the collar curvature error is known. The test form \(d(n_3dt)\) has positive filling energy on both sides by testing against \(d(\chi *_K d(n_3dt))\), with boundary pairing \(8\pi/3\). Zero curvature has zero energy in the quotient. [Physical atlas](../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams) · [Path parameters](../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md)

## Positive propagation on the untouched face

Set \(a=2^{-16}\), \(\rho_0=16a\). Use the meridian \(q=0,t=1/14\) from \(\phi=\rho_0\) to \(2\pi/3\) and the parallel to the \(t=0\) joint. The \(4a\)-balls are local product balls. They miss the rounding because their planar coordinate has \(|q|\le4a\) and the nearest planar boundary has initial distance \(3/4\). The first path's slot midpoint at \(t=1/14\) has \(c_1=(-2,0)\). Any geodesic from a meridian center to a point in the first modified band stays where \(\sin\phi>1/2\), so the variation in \(t\) is at most \(4a/\pi\). Even the coarser path speed bound \(112\pi\) leaves planar distance at least \(2-113(4a)>9/128\) from the first core, beyond its entire changed band. The parallel is separated from that band by latitude. The second tube is restored, and the final \(a\)-ball's transverse radius is at most \(114a<1/16\), since \(c_2(0)=0\). Hence it lies inside all \(W_s\) in the marked interval. [E19 corridor](../notes/E19_FLUX_LOWER.md#the-corridor-and-initial-moment) · [Original metric and pole](../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md)

Contract \(\Omega\) with the parallel planar area to obtain \(f\). This is a scalar harmonic function on the product balls, since the area is harmonic and parallel and the self-adjoint Hodge curvature endomorphism annihilates it. In the initial ball \(\rho\le17a<1/16\), \(|q|^2/\rho^2\le1/225\). In compact coordinates the planar leading term of \(dA_*\) is \(\rho^{-4}(1-2|q|^2/\rho^2)/\sqrt2\). The two corrected terms have nonnegative planar components there. Since \((17/16)^4<2\), \(dA_*(\partial_X,\partial_Y)>1/(4\rho_0^4)\). The product ball has volume at least \(a^4\). Subtracting the full error norm, which even E19's coarser estimate puts below \(3\cdot2^{12}\), leaves the volume-normalized signed moment above \(2^{14}-3\cdot2^{12}=2^{12}\). This yields initial scalar energy greater than 1. On every \(4a\)-ball the support of the seed has \(r\le(\rho_0-4a)^{-1}<2^{13}\). Its rescaled norm is \(<12\) on \(8\le r\le16\) and \(<2\) subsequently from the pole components above. The Euclidean ball volume bound \(5r^4\) and the full error estimate give \(\int_{B_{4a}}f^2<2^{60}\) on each ball.

For \(I(r)=\int_{B_r}f^2\), \(S(r)=\int_{\partial B_r}f^2\), \(D(r)=\int_{B_r}|df|^2\), the product radius field \(\nabla(r^2/2)\) has Hessian eigenvalues \(1,1,1,v\cot v\) with \(1-r^2\le v\cot v\le1\), where \(v\) is the spherical radius. Green's identity and the Rellich divergence identity therefore give
\[
 S'=(3/r+\delta)S+2D,\quad -r\le\delta\le0,\qquad
 D'\ge(2/r-r)D+2\int_{\partial B_r}(\partial_r f)^2.
\]
In the second inequality the divergence term is \((\operatorname{div}X)|df|^2-2\,\mathrm{Hess}(r^2/2)(\nabla f,\nabla f)\ge(2-r^2)|df|^2\). Cauchy–Schwarz with \(D=\int_{\partial B_r} f\partial_r f\) gives \(N'\ge-rN\) for \(N=rD/S\). To avoid zero denominators one can apply these identities to the pair \((f,c)\) for \(c>0\), summing over components, and then take \(c\downarrow0\).

For \(Q=e^{r^2/2}S/r^3\) we have \(2N/r\le(\log Q)'\le2N/r+r\). Integrating at \(r=a/2,2a,3a\) and using monotonicity of \(e^{r^2/2}N\) gives \(Q(2a)^5\le2Q(a/2)Q(3a)^4\). The factor of 4 for the second log increment follows from \(e^{(3a)^2}\log4/\log(3/2)<4\), using \((3/2)^7>16\) and \(e^{(3a)^2}<8/7\). Integrating the area quantities gives \(I(2a)\le4a^4Q(2a)\), \(I(a)\ge a^4Q(a/2)/8\) and \(I(4a)\ge a^4Q(3a)\). These give \(I(2a)^5\le2^{14}I(a)I(4a)^4\).

The preceding \(a\)-ball lies in the next \(2a\)-ball if the centers are at most \(a\) apart. With the verified local upper bounds the scalar energy \(J\) in successive \(a\)-balls therefore obeys \(J_{\mathrm{next}}\ge 2^{-254}J_{\mathrm{prev}}^5\). Separate equal-step subdivisions of the two path segments give \(n<200000\) by total length \(<13/5\). Starting with \(J_0>1\) gives \(J_n>2^{-(254/4)(5^n-1)}>2^{-64\cdot5^{200000}}\). Since the final ball is inside every restored cradle, Stokes and self-duality transfer this lower bound to \(\mathcal F_s=\int_{W_s}|\Omega|^2\) throughout the marked interval. This is the energy of the fixed restored field. [E19 return](../notes/E19_FLUX_LOWER.md) · [E11 filling-energy convention](../notes/E11_RESTORED_CRADLE.md)
