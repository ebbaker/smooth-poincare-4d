# QAF-E27 · Native protected volume and the passage through the cut

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E27, baseline **ec84b4dcc674**. The request designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. These are checks of the native input, independent of the proposed volume relocation. [Frozen request](REQUEST_R09_E26_E27_20261201.md) · [Native atlas, §§1–4](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [R07 aperture](RETURN_E20_APERTURE_20261201.md)

## Exact protected volume

Write \(r_\infty=|x|\) for the raw inverted radius at the marked \(p\) end. Use \(R\ge32\), \(R_*=2R\), and on the ordinary \(q\) chart write \(r=|z|\), with \(s=1/128\). Here \(q=((0,3),e_3)\), \(z=(X,Y-3,N_1,N_2)\), and \(n=z/r\). Let \(K\) be the compact portion between the cut \(r_\infty=R_*\) and the cut \(r=s\), including both genuine caps. Orient the inner cut \(S_s\) as the boundary of the removed \(q\) ball, so it contributes with a minus sign to Stokes on \(K\).

For the literal end primitive, \(\lambda_\infty=\iota_{E_x}\beta_1/2\) and \(\beta_1^2=-d^4x\), so \(\lambda_\infty\wedge d\lambda_\infty=\iota_{E_x}(\beta_1^2)/4\). The physical orientation of the inverted chart is \(-d^4x\). With the outward direction toward increasing \(r_\infty\), the flux on \(r_\infty=L\) is \(E(L)=\pi^2 L^4/2\), using the unit three-sphere area \(2\pi^2\). The actual slab \(R\le r_\infty\le R_*\) in \(K\) therefore has square volume \(E(R_*)-E(R)\). For any exact relative output \(A\), writing \(\mu=(dA)^2\), Stokes gives \(\int_{S_s}A\wedge dA=E(R_*)-\int_K\mu\). [Native inverted orientation](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#4-marked-chart-and-compact-cover) · [Signed cut](REQUEST_R08_E23_E24_20261201.md)

On each original cap use \(J_-((a,b),n)=((2+a)n,-b)\), where \((a,b)\) are the positive disk coordinates and \(n\) is the original sphere. This embeds the cap and its signed outward collar whenever \(u=|(a,b)|<1+3/16\). The orientation of the target volume pulls back as
\[
 J_-^*d^4x=-(2+a)^2\,da\wedge db\wedge dA_n .
\]
Thus \((dJ_-^*\lambda_\infty)^2=(2+a)^2\,da\wedge db\wedge dA_n>0\). The formula includes the whole center sphere and does not change the original attaching map. On a disk of radius \(U\) its square volume is
\[
 4\pi\int_{a^2+b^2\le U^2}(2+a)^2\,da\,db
 =\pi^2(16U^2+U^4).
\]
Each unit cap occupies exactly \(17\pi^2\). Collars with \(u\le9/8\) occupy less than \(22\pi^2\) each, including their caps. [Signed cap charts](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams) · [Cartesian model](RETURN_E10_CHANGED_CAP_CHART_20261201.md#signed-maps-and-a-containing-ball)

For the retained R07 sector, \(D\subset S^3\) is the open angular disk of radius \(\theta=1/16\) at \(n_0=e_1\). The held primitive uses \(c=1\) and \(F=\sigma=dz^1\wedge dz^2+dz^3\wedge dz^4\), so \(\mu=2r^3\,dr\wedge dA_{S^3}\). Its portion in \(K\) has \(s\le r\le5s/4\), with angle outside \(D\). Its exact contribution is
\[
 V_P=\frac{(5s/4)^4-s^4}{2}\bigl(2\pi^2-2\pi\theta+\pi\sin(2\theta)\bigr)
 =\frac{369}{2^{37}}\left(2\pi^2-\frac{\pi}{8}+\pi\sin(1/8)\right).
\]
Here the area of \(D\) is \(4\pi\int_0^\theta\sin^2\gamma\,d\gamma=2\pi\theta-\pi\sin(2\theta)\). In particular \(V_P<369\pi^2/2^{36}<\pi^2\). The disjoint protected pieces with their stated closed dimensions therefore have exact combined square volume
\[
 V_{\mathrm{fixed}}=E(R_*)-E(R)+34\pi^2+V_P.
\]
The remaining strict margin is \(E(R)-34\pi^2-V_P>\pi^2(R^4/2-35)>0\).

## Margins for protected neighborhoods

The sharp budget concerns the closed sector, unit caps and original tail. Open agreement on neighborhoods of these closed sets is compatible with protection sets approaching those closed dimensions. For the sector write \(w=r-s\), \(Z=\exp_{-n_0}^{-1}(n)\), \(L=\pi-\theta\). Given small \(\delta_r,\delta_a>0\) with \(\delta_a<\theta/2\), take the smooth sublevel
\[
 \left(\frac{w}{s/4+\delta_r}\right)^{2m}
  +\left(\frac{|Z|}{L+\delta_a}\right)^{2m}\le 1 .
\]
For sufficiently large \(m\) this contains the whole original sector in its interior. It is contained in the corresponding radially and angularly enlarged product, whose exterior volume tends to \(V_P\) as \(\delta_r,\delta_a\to0\). The angular disk of radius \(\theta/2\) remains free. The cap radii \(U\downarrow1\) and inner end radius \(R_0\uparrow R\) give the analogous convergence by the formulas above. All changes can be made inside the agreement neighborhoods, or chosen at the outset of the relative jet construction.

For a fixed positive collar width, a convenient separate bound protects the slab from \(R_0=R-1\), both caps through \(u=9/8\), and the R07 rounded sector enlargement of E20 inside \(s/2\le r\le3s/2\). On the exterior part of that annulus the square volume of the full \(\sigma\) model is \(\pi^2((3s/2)^4-s^4)<\pi^2\). Thus throughout \(K\) the enlarged protected volume is less than
\[
 E(R_*)-E(R-1)+45\pi^2
 <E(R_*),\qquad E(R-1)-45\pi^2
 =\pi^2\bigl((R-1)^4/2-45\bigr)>0.
\]
The end collar remains in the original \(p\) chart, and \(s_{\rm cap}=1/8<3/16\) leaves open signed margin at each cap. Disjointness of the protecting neighborhoods permits the relative construction of E14 and E20 with these radii. In particular \(J_-\) gives a positive coordinate coframe after the fixed raw orientation reflection. Its ratio to the global oriented coframe on each thickened cap is nullhomotopic since the base retracts to \(S^2\) and \(\pi_2(GL^+(4,\mathbb R))=0\). The prescribed primitive and coframe on each piece then give the genuine first jet there, as in E14/E20. Thus the budget pertains to actual available relative outputs. [Optional cap germs](RETURN_E14_SECOND_POINT_20261201.md#optional-marks-on-both-native-caps) · [Relative jet matching and exit](RETURN_E20_APERTURE_20261201.md#literal-primitive-and-jet-matching)

## Connected movable exterior and a free passage

The closed \(q\)-chart ball of radius \(2s=1/64\) is disjoint from the protected tails and either thickened cap. Indeed \(N_3>0\) and the sphere area is \(dN_1\wedge dN_2/N_3\), so this is a positive product chart. Its planar radius is at most \(3+1/64\), with clearance at least \(\sqrt{10}-1/64-1/4\) from either hole circle. Its colatitude is at most \(\arcsin(1/64)<1/32\). This clears the rounding, both enlarged tube bands, and the original marked pole neighborhood at planar origin. The two signed cap collars are disjoint by their original separate tube bands. [Native point and angular enlargement](RETURN_E20_APERTURE_20261201.md#a-smooth-enlargement-with-an-exit)

The connected-component assertion also holds on the *exterior* of the \(q\) cut by itself. Outside the closed \(q\) ball of radius \(7s/4\), remove the closed protected cap neighborhoods and the open-ended protected tail. The free core is connected by detouring each crossing of these sets along its connected boundary and then pushing the detour into its free-side collar. Equivalently the construction can be made on the closed manifold before removing the \(p\)-ball cut by that tail. The cap boundaries are \(S^1\times S^2\), and the two ordinary linking boundaries are three-spheres. All are disjoint smooth and have disjoint collars. A free exterior point with \(s\le r\le7s/4\) can move radially outward at its fixed angle to \(15s/8<2s\), where it joins that core. Indeed on \(r\ge s\) the radial term in the rounded held sublevel is nondecreasing, so once a point is outside the protected sector it stays outside as \(r\) increases. Angles outside the angular chart of the held set are free at every radius. This proves the needed connectivity for the exterior interior \(r>s\) and identifies its accessible window on \(r=s\).

The cone on \(d(n,n_0)<\theta/4\) is free from the whole enlarged R07 sector at every radius in the chart. It joins the core to the smaller angular disk through \(r=s\) and contains an open product inside every shell \(s-\varepsilon<r<s\) with \(0<\varepsilon<s/4\). Each such shell contains an ordinary small ball with positive clearance inside this free product. The whole passage stays above \(r=s/2\) when the routes are stopped in that shell. Thus one can keep a neighborhood of \(q\) fixed while preserving a passage into arbitrarily thin inner collars through an open disk on the cut.

## Optional sector-matched second cap with target support in \(B_4\)

Let \(B_4=\{x\in\mathbb R^4:|x|<4\}\) in the raw target. Use the parameter ball \(P_{\rm R03}=\{f<1\}\), the center \(\mathbf p_0=(3/64,1/14,0,0)\), and the window \(W\subset\{f<1/2\}\) of E10. The endpoint maps \(e_0=J_-\) and \(e_1=G=I\circ L\) have the same negative raw sign there. On the whole closed parameter ball \(u\le74/64\), so
\[
 |J_-|\le2+u\le2+74/64<13/4,\qquad
 |G|=|L|^{-1}\le \phi^{-1}<8/15 .
\]
For the latter estimate \(\phi_2>2\) and \(\epsilon u<1/8\), giving \(\phi>15/8\). Thus the endpoint images, including the entire supports needed for the matching, have a uniform positive margin in \(B_4\). [Parameter ball, orientations and window](RETURN_E10_CHANGED_CAP_CHART_20261201.md#signed-maps-and-a-containing-ball)

Let \(x_i=e_i(\mathbf p_0)\). First shrink \(e_0\) by the image homothety \(x_0+\lambda(e_0-x_0)\) from \(\lambda=1\) to a small \(\delta>0\). These images stay in \(B_{13/4}\) by convexity. For each \(i\), the derivative-preserving contraction at scale \(\delta\) is
\[
 x_i+\delta\int_0^1 De_i(\mathbf p_0+\ell h(\mathbf p-\mathbf p_0))(\mathbf p-\mathbf p_0)\,d\ell,
 \qquad 0\le h\le1 .
\]
At \(h=1\) this is the homothetically shrunk embedding and at \(h=0\) its affine approximation. For \(h>0\) it is a composition of domain contraction, the original embedding and an image homothety, hence an embedding. Choose a smooth path \(D_\tau\) between the two affine derivative matrices in the negative determinant component of \(GL(4,\mathbb R)\), and join the affine centers by the straight line between \(x_0,x_1\). Use the linear parts \(\delta D_\tau\). The derivative bounds on the closed parameter ball and along the fixed affine path are finite. Choose \(\delta\) so that \(\delta\,\sup_{\overline P_{\rm R03}}|\mathbf p-\mathbf p_0|\) times the maximum of those bounds is less than \(1/4\). All contracted and affine intermediate images then lie in \(B_{7/2}\). Reverse the derivative contraction and the image homothety for \(e_1\) to end at \(G\). Smooth stationary time joins yield an isotopy of embeddings with the same image margin.

On the image of that isotopy, multiply its parameter velocity by a smooth cutoff in \(f\), equal to one on \(f\le1/2\) and zero for \(f\ge3/4\), and extend by zero. Parameter-time inversion is smooth and the cutoff support is compactly contained in the moving image. This gives a smooth compactly supported time-dependent vector field with support in \(B_{7/2}\subset B_4\). Its time-one diffeomorphism \(H\) preserves orientation and has \(H\circ J_-=G\) for \(f<1/2\) by uniqueness of flow. In particular it preserves the primitive on the actual open window \(W\).

The resulting thickened cap primitive \((H\circ J_-)^*\lambda_\infty\) satisfies the same relative coframe hypothesis. Its square density is \((2+a)^2\det DH(J_-)>0\) in the positive Cartesian disk--sphere volume. The full required window fits, for example, in the second collar \(u\le74/64\), with room to protect \(u\le75/64\) inside the native signed atlas. On that thicker cap \(J_-\) has image in \(B_4\), which is invariant under \(H\) since \(H\) fixes its complement. By injectivity and change of variables its positive square volume is at most \(\operatorname{Vol}_{\mathbb R^4}(B_4)=128\pi^2\). The other \(J_-\) cap through \(u=9/8\) still costs less than \(22\pi^2\). The enlarged protected volume is therefore less than \(E(R_*)-E(R-1)+151\pi^2<E(R_*)\), with the same free-geometry proof. This optional prescription includes the changed cap and its matched native window. The relative construction leaves the connecting exterior beyond the specified cap and window free.

Both budget variants give the strict input for the separate relocation test. The budget controls one scalar Stokes integral if the remaining volume is reduced. A measured fillable full trace across the aperture is a separate requirement.
