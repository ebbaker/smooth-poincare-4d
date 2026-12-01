# QAF-E03 · Independent replay of the native opening comparison

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen request designates GPT-6.2 Sol/ultra. The executing Codex helper has no independently exposed serving variant or effort. Baseline **ec84b4dcc674**. The source maps are from B04 (**69d0f72c93e2**) and POLE atlas §§1–5 (**e50de55e90f5**). The opening box and normalizations are from B01. This is an independent, exact local replay in the smooth oriented category on the original north puncture of the minus Miller–Schupp sphere. [E03 request](REQUEST_E03_OPENING_REPLAY_20261201.md) · [Author-final inputs](REQUEST_E03_REV2_20261201.md) · [B01](REQUEST_R01_E01_E02_20261201.md) · [B04](../../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) · [POLE atlas](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

## Mark, primitive and literal end

In the native product face, put \(q=(X,Y)\), \(b=(X,Y,\xi,\eta)\) and \(N=(\xi,\eta,\sqrt{1-\xi^2-\eta^2})\). Let \(d^4b=dX\wedge dY\wedge d\xi\wedge d\eta\). The sphere determinant \(\det(N,\partial_\xi N,\partial_\eta N)=1/\sqrt{1-\xi^2-\eta^2}\) is positive. Moving the ambient outward normal \((0,N)\) past the two planar directions preserves sign. Thus \(d^4b\) is positive for the induced physical orientation. The product exponential at the marked pole gives \((N_1,N_2)=(\sin v/v)(y_3,y_4)\) and \(N_3=\cos v\). Its inverse in the northern hemisphere gives
\[
 h=\sqrt{\xi^2+\eta^2},\qquad v=\arcsin h,\qquad
 j(h)=v/h,\qquad y=(X,Y,j(h)\xi,j(h)\eta),\qquad \rho=|y|.
\]
Here \(j(0)=1\) and \(j\) is analytic as a function of \(h^2\) for \(h^2<1\), as follows by expanding \(\int_0^1(1-h^2 t^2)^{-1/2}dt\). The old marked coordinate on \(0<\rho<1/4\) is \(x=G(b)=y/\rho^2\). Its raw Euclidean orientation is opposite to the physical orientation. The fixed residue determines the physically self-dual constant two-form
\[
 \beta_1=\frac{dx^{12}-dx^{34}}{\sqrt2},\qquad
 \lambda_\infty=\frac{x^1dx^2-x^2dx^1-x^3dx^4+x^4dx^3}{2\sqrt2}.
\]
The latter is the prescribed \(\iota_{E_x}\beta_1/2\) on \(r=|x|>R\), with \(d\lambda_\infty=\beta_1\). [Source geometry and radius](../../../../01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) · [Atlas §§3–5](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

Use the connected neighborhood
\[
 D=\{\,|X|,|Y|<1/32,\quad h<3/10\,\}\setminus\{0\}
\]
in the receiving coordinates. It contains the closed test box \(\mathcal B\) because \(h^2\le325/4096<9/100\) there. Define on \(D\)
\[
 A=G^*\lambda_\infty
   =\frac{X\,dY-Y\,dX-j(h)^2(\xi\,d\eta-\eta\,d\xi)}
          {2\sqrt2\,\rho^4},\qquad F=dA=G^*\beta_1 .
\]
The displayed pullback uses the model primitive on \(\mathbb R^4\). In each antisymmetrized pair the derivatives of the common inversion factor cancel. Those of \(j(h)\) also cancel in the sphere pair. The resulting expression is analytic on \(D\) since \(\rho>0\), including \(h=0\) away from the puncture. On \(D\cap\{0<\rho<1/4\}\) the map is the original coordinate transition, so the primitive agrees exactly with the radial expression throughout that open overlap. On the open subset \(0<\rho<1/R\) this is literal equality in the prescribed end gauge. For example the axis point \((0,0,1/(2R),0)\) has \(\rho=\arcsin(1/(2R))<1/R\) by \(\arcsin h\le h/\sqrt{1-h^2}<2h\) there. The closed box satisfies \(\rho\ge h\ge7/64>1/R\) since \(R\ge32\). Thus the common germ comes from the literal end through the open marked chart. [Frozen box and normalizations](REQUEST_R01_E01_E02_20261201.md) · [Marked transition, atlas §§4–5](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

## Signed projection and square

The sphere block of \(D_by\) scales the unit radial and transverse directions by \(1/\sqrt{1-h^2}\) and \(j(h)\), respectively. The planar block is the identity. The inversion contributes the radial reflection \(I-2\hat y\hat y^{\mathsf T}\) and the dilation \(\rho^{-2}\) in four dimensions. Hence
\[
 \det DG=-\rho^{-8}\frac{j(h)}{\sqrt{1-h^2}},\qquad
 \beta_1^2=-dx^{1234},\qquad
 F^2=\rho^{-8}\frac{j(h)}{\sqrt{1-h^2}}\,d^4b.
\]
These expressions extend to \(h=0\) in \(D\). Since \(j(h)\ge1\) and \(v\le h/\sqrt{1-h^2}\), on \(D\) we have \(\rho^2<1/512+9/91<1/9\). Thus \(F^2>9^4\,d^4b=6561\,d^4b\) on this open neighborhood. On \(\mathcal B\), \(\rho^2\le1/2048+325/3771<9/100\), giving the sharper coordinate-volume bound \(F^2>(100/9)^4d^4b\).

At any axis point \(b=(0,0,s,0)\) with \(s>0\) in the receiving neighborhood, use \(c=\sqrt{1-s^2}\), \(v=\arcsin s\), and \(\kappa=v/(sc)\). Here \(y=(0,0,v,0)\), so the inversion reflects the third coordinate only and \(DG=v^{-2}\operatorname{diag}(1,1,-1/c,v/s)\). For the positive flat receiving star this gives
\[
 F=\frac{db^{12}+\kappa\,db^{34}}{\sqrt2\,v^4},\qquad
 P^-_{\rm prod}F=\frac{1-\kappa}{2v^4}\frac{db^{12}-db^{34}}{\sqrt2}.
\]
At \(s=1/8\) the signed coefficient is \(\bigl(1-64\arcsin(1/8)/\sqrt{63}\bigr)/(2\arcsin(1/8)^4)<0\), because \(v>s>sc\). This point lies in the open marked chart since \(v\le1/\sqrt{63}<1/4\). The same strict sign holds at \(s=1/(2R)\) in the literal prescribed end. The flat receiving homogeneous right Fueter equation forces \(P^-_{\rm prod}dA=0\) for the real primitive in the conjugated coefficient convention. An exact gauge change leaves that projection fixed. Thus the two specified independent flat equations fail for the same prescribed curvature already in the literal overlap. [Local coefficient identity](../../../notes/DLP_WIDDOWS_QUATERNIONIC_POTENTIAL_20261201.md#a-direct-fueter-test-for-the-one-form-and-two-form)

## Physical clearance and new points

On \(D\), \(|q|<\sqrt{2}/32<1/16\). Its distance to either hole circle is greater than \(11/16\) using the centers \((\pm1,0)\) and radii \(1/4\). Its distance to the outer radius-four circle is greater than \(63/16\). The \(3\delta=3/128\) rounding collars therefore remain more than \(85/128\) away in planar distance. Also \(v<3/\sqrt{91}<1/3\). In the enlarged tubes \(|w|\le5/4\), the colatitude is at least \(\pi/3-5/64>59/64\). Thus the angular gap is greater than \(59/64-1/3>1/2\), giving sphere chord clearance greater than \(2\sin(1/4)>2/5\). These bounds put all of \(D\) in the retained physical north product face, independently of where the extended coordinate formula \(G\) takes values. The box lies within the compact sphere-patch condition \(h^2\le3/4\) and within \(K_R\). [Atlas §§1, 3–4](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

On the axis in the box interior, \(\xi=15/128\) gives \(\rho\le15/\sqrt{16159}<1/8\), while \(b_0\) gives \(\rho=\arcsin(1/8)>1/8\). The box therefore crosses the marked compact-piece edge. The open subbox \(|X|,|Y|,|\eta|<1/64,\ 17/64<\xi<9/32\) has \(\rho\ge h\ge\xi>1/4\), and is part of the same retained face by the clearance bounds. It gives new points beyond the *open* marked-chart edge, with the stated strictly positive square. Here the physical points come from \(P_{(3,+)}\) and the primitive comes from the continued analytic expression on that chart.

## Controls

Use oriented Euclidean coordinates \((u,v,z,w)\) for the controls and \(\sigma=du\wedge dv+dz\wedge dw\), \(\lambda=\iota_E\sigma/2\).

- For the shear \(T(u,v,z,w)=(u,v+u^2,z,w)\), substitution gives \(T^*\sigma=\sigma\) and \(T^*\lambda-\lambda=u^2du/2=d(u^3/6)\). Both radial primitives are co-closed in their own flat coordinates. The shear is nonconformal for \(u\ne0\), where its first two derivative columns have inner product \(2u\).
- For \(S(u,v,z,w)=(2u,v,z,w)\), each of the three oriented unit self-dual basis forms is the sum of a term containing \(du\) and a signed complementary term, with denominator \(\sqrt2\). Under pullback the first term doubles, so the anti-self-dual projection is half the corresponding unit anti-self-dual basis form. The projected map is injective on the self-dual subspace. The two flat stars allow no common nonzero curvature under this stretch.
- For \(Q(z)=|z|^2z\) in positive Euclidean four-coordinates, the derivative scales the radial direction by \(3|z|^2\) and the three transverse directions by \(|z|^2\). It gives an oriented analytic coordinate change on the punctured annulus, \(Q^*\lambda=|z|^4\lambda\) and \((Q^*\sigma)^2=6|z|^8d^4z\). The continued primitive is polynomial and its curvature vanishes at the center because \(DQ\) vanishes there. [Control source](../../../brainstorm/notes/FUETER_FILL_FROM_THE_DISTANT_SPHERE_20261201.md#continuing-the-annular-curvature-across-interior-charts)

## Comparison and scope

I reconstructed the maps, signs, bound, end match, coverage and controls before reading the two authored returns. Their author-final SHA-256 prefixes check as **db7c54d2123c** and **d493fc942c7d**, respectively. E01 agrees on the coefficient, sign, flat obstruction in the actual prescribed overlap, shear and stretch. E02 agrees on the primitive, signed determinant, physical extension, edge crossings and collapse. Its bound \(>81\) holds on its specified open neighborhood. The bounds above apply on the alternate neighborhood \(D\) and on the frozen box as indicated. The plan's wording about the box meeting the incoming domain is true for the open marked-chart overlap. The literal \(r>R\) germ instead meets the larger receiving neighborhood, outside \(\mathcal B\). No material discrepancy affects the predictions. [E01](RETURN_E01_FLAT_20261201.md) · [E02](RETURN_E02_BOX_20261201.md)

The shared premises are the original marked north pole, orientation, product and exponential maps, both attached coordinate framings and closing, the \(u_1\) radial model and \(R\ge32\), the Euclidean receiving star for the flat test, and the frozen points and box. The calculation uses the explicit source maps and no new analytic continuation theorem or estimate on the old pole field \(Lu_1\). It supports failure of this pair of homogeneous equations and success of real tensor transport on the specified north neighborhood. A changed receiving star or chart, matching on the other chart overlaps and continuity through the native seams and caps each requires further evidence. The first verified frontier here is beyond \(\rho=1/4\) within the product face. A whole marked filling and any recognition consequence require the remaining extension and matching.
