# QAF-E32 · A bounded graph from the marked exit map

1 December 2026, prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed analytical E packet for B16. The [request](REQUEST_E32_EXIT_GENERATOR_20261201.md) specifies gpt-6.2-sol/ultra, baseline 4e1ddafcd42a. Exact serving variant and effort were unavailable to this writer. Inputs are the [E31 chart](REQUEST_E31_TRANSVERSE_GRAPH_20261201.md), [E30 flow comparison](REQUEST_R10_E29_E30_20261201.md), [relative ball collar](../../manuscript/ball_filling.tex), and [physical sector prescription](../../manuscript/aperture.tex). The lead requested a second geometry with a nested aperture. The result is conditional on a measured exterior on the named cut.

## Normalization and generating function

In a positive Cartesian chart on the real smooth four-ball, let
\[
 (z_1,z_2)=e^{it}\big(\sqrt{2I-|W|^2},W\big),\qquad
 I=r^2/2,\quad W=x+iy,\quad \omega=dx\wedge dy .
\]
Here \(t\) is a real lift on the box, \(W\) has physical length units, and \(2I>|W|^2\). Direct substitution in \(\lambda=\tfrac12\operatorname{Im}(\overline z_1\,dz_1+\overline z_2\,dz_2)\) gives
\[
 \lambda=I\,dt+\vartheta,\qquad
 \vartheta=\tfrac12(x\,dy-y\,dx),\qquad
 d\lambda=dI\wedge dt+\omega,\qquad
 (d\lambda)^2=2\,dI\wedge dt\wedge\omega .
\]
Set \(I_0=s^2/2\). Work on the box \(J\times B_L\), \(J=[-T,T]\), on this cut. The original curvature trace \(b\) equals the standard trace \(c\,d\lambda|_{I_0}=c\omega\) near the side and both end faces and equals the standard trace on the complementary sphere, for \(c>0\). Divide by \(c\) for the planar map test. Positive slice area gives a unique smooth characteristic field with \(dt=1\), transverse to the faces. Assume full traversal between the faces. Standard side and end germs and compactness give this traversal if the strict transverse slice test holds throughout the product. Closedness makes evolution preserve the sequence of transverse area forms, so the exit map \(F(x,y)=(Q,P)\) preserves \(\omega\) in the fixed entrance and exit markings.

Assume \(F\) is the identity off \(|W|<l<L\), with a strict support margin as furnished by the disk projection below, and \(P_y>0\) throughout the disk. Extend the exit map by identity to \(\mathbb R^2\). For fixed \(x\) the map \(y\mapsto P\) is smooth increasing and onto, with smooth inverse \(y=y(x,P)\). The mixed change maps \(B_l\) to \(B_l\). For \(|x|<l\) this follows from monotonicity and the fixed vertical endpoints \(\pm\sqrt{l^2-x^2}\), and for \(|x|\ge l\) the map is the identity. Since \(F\) is a diffeomorphism and the identity outside \(B_l\), also \(F(B_l)=B_l\). The arguments work with any smaller radius containing the support.

In mixed coordinates the equality \(dx\wedge dy=dQ\wedge dP\) gives \(y_P=Q_x>0\). Thus \(y\,dx+Q\,dP\) is closed on the mixed plane. Its primitive can be written
\[
 S(x,P)=xP+f(x,P),\qquad f_x=y-P,\qquad f_P=Q-x .
\]
The gradient of \(f\) vanishes off the mixed disk. Its complement is connected, so normalize \(f\) to zero there. In particular \(f\) has the same strict support margin. At fixed \(P\) with \(|P|<l\), put \(a=\sqrt{l^2-P^2}\). Both \(f(-a,P)\) and \(f(a,P)\) are zero, and \(|f_x|\le 2l\). Integrating from the nearer fixed end gives
\[
 |f(x,P)|\le 2l\min(x+a,a-x)\le 2l^2\qquad (|x|\le a).
\]
The bound also holds off the mixed disk.

For \(0\le u\le 1\) use \(S_u=xP+u f\). The map \(F_u\) is defined by
\[
 y=Y_u(x,P)=P+u f_x,\qquad Q=Q_u(x,P)=x+u f_P .
\]
Both inverse problems are global and smooth because \((Y_u)_P=(Q_u)_x=(1-u)+u y_P>0\), and their maps are identity at infinity. Hence \(F_u\) is a smooth area-preserving path, \(F_0=\mathrm{id}\), \(F_1=F\). At a mixed point \((x,P)\in B_l\), the actual input, mixed point and actual output all lie in \(B_l\). The \(u\)-input \((x,Y_u)\) and \(u\)-output \((Q_u,P)\) are their vertical and horizontal convex interpolations and lie in that disk. At any other mixed point the map is unchanged. This proves support in the same transverse disk for the entire path, including its moving output support.

## Sign, ramp and positive competitor

Write \(x=\xi_u(Q,P)\) for the inverse of \(x\mapsto Q_u(x,P)\), and define the normalized Hamiltonian
\[
 K_u(Q,P)=f(\xi_u(Q,P),P).
\]
At fixed input \((x,y)\) let \(A=1+u f_{xP}\). Differentiation gives
\[
 \dot P=-f_x/A,\qquad \dot Q=f_P-u f_{PP} f_x/A,
 \qquad (K_u)_Q=f_x/A,\qquad (K_u)_P=f_P-u f_{PP} f_x/A .
\]
The vector \(V_u=\dot F_u\circ F_u^{-1}\) therefore satisfies
\(\iota_{V_u}(dQ\wedge dP)=\dot Q\,dP-\dot P\,dQ=dK_u\). In this convention the generator is \(+f\) in mixed coordinates. A local shear \(f=f(x)\) gives \(P=y-u f'(x)\) and \(\iota_{-f'(x)\partial_P}\omega=df\).

Choose a smooth ramp \(u=\tau(t)\) from zero near \(-T\) to one near \(T\). Integrate a normalized nonnegative smooth bump supported in \((-T,T)\) and equal to its maximum on \([-T/2,T/2]\). This gives \(0\le\tau'\le1/T\), and hence also the request bounds \(2\) and \(64\) below. Put \(H(t,W)=\tau'(t)K_{\tau(t)}(W)\). It is smooth with compact support in the box. On the graph \(I=I_0+H(t,W)\) the model curvature is
\[
 b_H=\omega+d_WH\wedge dt,\qquad
 \ker b_H=\mathbb R(\partial_t+V_H),\qquad
 \iota_{V_H}\omega=d_WH .
\]
The contraction in the \(\partial_t\) direction contributes \(-d_WH\), and the remaining \(dt\) coefficient is \(d_WH(V_H)=0\). Consequently \(F_{\tau(t)}\) is the graph's time-\(t\) evolution from entrance, with exit exactly \(F\). The graph and its full trace equal the standard cut near the side and both end faces.

The following inequalities use the full box radii and the stated bounds, even though \(H\) is supported in the smaller transverse disk.

| Box | \(T\) | \(L/s\) | \(l/s\) | \(\|\tau'\|_\infty\) upper bound | \(\|H\|_\infty/s^2\) upper bound | \((I_0+H-|W|^2/2)/s^2\) lower bound |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Wide | \(1\) | \(1/4\) | \(1/16\) | \(2\) | \(1/64\) | \(29/64\) |
| Localized | \(1/32\) | \(1/32\) | \(1/128\) | \(64\) | \(1/128\) | \(1007/2048\) |

For an explicit positive cap choose a smooth nondecreasing \(\chi(I)\) with \(\chi=0\) for \(I\le3s^2/8\), \(\chi=1\) near and beyond \(I_0\), and \(\chi'\le16/s^2\). Integrating a bump supported in \((3s^2/8,I_0)\) equal to its maximum on the central half gives the bound. Define \(\mathcal K\) in the Cartesian chart by
\[
 (I,t,W)\longmapsto (I+\chi(I)H(t,W),t,W)
\]
on its chart of support and by the identity elsewhere. Wherever the map differs from identity, both the input and image satisfy the strict coordinate bound \(I>|W|^2/2\) in the relevant coordinates. In the wide case \(I'\ge23s^2/64\). In the localized case \(I'\ge47s^2/128\). These estimates are above \(|W|^2/2\) and \(9s^2/32\). The determinant in \((I,t,W)\) is \(1+\chi' H\ge3/4\) in the wide case and \(\ge7/8\) in the localized case. Monotonicity along each fixed \((t,W)\) line gives injectivity in the chart. The map is identity near the angular chart edges and near the degeneracy \(2I=|W|^2\). Thus this is a smooth orientation-preserving embedding of a neighborhood of the closed ball into the Cartesian model, with image of the cut equal to the graph in the box and the original cut elsewhere. The one-form \(c\mathcal K^*\lambda\) has positive square, equals \(c\lambda\) near the center, and has tangential trace \(c b_H\) on the original marked parameter sphere.

## Relative comparison on the original cut

Let \(G_t\) denote the actual \(dt=1\) evolution from the initial face and \(C_t=F_{\tau(t)}\) the competitor evolution. In flow coordinates \(\Xi_e(t,w)=(t,G_t(w))\), \(\Xi_H(t,w)=(t,C_t(w))\), both pull their traces back to exactly \(c\omega\). This follows from \(\iota_{\partial_t}\Xi_i^*b_i=0\), closedness, and the actual entrance area. It does not require \(G_t\) to preserve the Cartesian area on each intermediate slice. The map
\[
 \psi=\Xi_H\circ\Xi_e^{-1},\qquad \psi(t,W)=(t,C_tG_t^{-1}(W))
\]
satisfies \(\psi^*(c b_H)=b\). Both evolutions are identity in the same side and entrance neighborhoods. Both are constant with common value \(F\) throughout a final-face neighborhood. Therefore \(\psi\) is identity on open neighborhoods of the entire boundary of the box, including the corners, and extends smoothly by identity around the cut. Agreement of endpoint maps is used throughout the final-face neighborhood.

There is a smooth three-ball with closure inside the box and with \(\operatorname{supp}\psi\) in its interior. For example, choose face and side bounds \(T'<T\), \(L'<L\) strictly larger than the corresponding support bounds, then a large integer \(m\) in \((t/T')^{2m}+(|W|^2/(L')^2)^m\le1\). This domain is smoothly diffeomorphic to the closed three-ball since its boundary is radially transverse and can be identified with a round boundary by a radial map that is linear near zero. Apply the path-connectedness of \(\mathrm{Diff}(D^3\operatorname{\ rel}\partial D^3)\) from [Hatcher, *A proof of the Smale conjecture*, Appendix (1), printed p. 604](https://pi.math.cornell.edu/~hatcher/Papers/SmaleConjecture.pdf#page=52). The endpoint is a diffeomorphism that is already identity in a collar of the three-ball boundary.

For clarity, this application can give a common fixed collar even when the input path fixes the boundary pointwise. In round-ball coordinates a continuous path in the smooth topology can first be made smooth in the path parameter by joining finitely many sufficiently \(C^1\)-close successive maps by linear interpolation and flat time ramps. The interpolants preserve the fixed boundary, are local diffeomorphisms and are global by properness and degree one. For the resulting smooth path, use inward collar coordinates \((z,v)\) and write the maps as \((\exp_z(v a(z,v)),v d(z,v))\), with \(d>0\) uniformly near the boundary and with smooth dependence on time. Replace \(v a\) by \(\eta(v)va\) and \(d\) by \(1+\eta(v)(d-1)\). Take \(\eta=0\) near \(v=0\), \(\eta=1\) near the inner edge of a sufficiently small collar, and make \(\sup |v\eta'|\) arbitrarily small by a long logarithmic ramp. The new normal derivative has positive lower bound because its principal term is \(1+\eta(d-1)\), and the errors are \(v\eta'(d-1)+v\eta d_v\). The tangential block is \(\mathrm{Id}+O(v)\), the tangential derivative of the new normal coordinate is \(O(v)\), and the normal derivative of the new angular coordinate is bounded. The modified maps remain diffeomorphisms by the same local derivative and degree argument, are uniformly identity near the boundary, and leave both endpoints unchanged by choosing the collar inside the fixed endpoint collar. The resulting smooth isotopy \(\psi_u\) extends by identity from the three-ball to the sphere.

Choose a radial cutoff \(\rho(r)\) equal to zero near the center and one near \(s\), then on the coordinate ball and a neighborhood of its cut use \(\Gamma(r,n)=(r,\psi_{\rho(r)}(n))\). This is an orientation-preserving diffeomorphism with smooth inverse at each radius and Cartesian identity near the center. The preliminary primitive \(A_c=\Gamma^*(c\mathcal K^*\lambda)\) has positive square and trace exactly \(b\) on the original physical sphere. Apply the [ball collar lemma](../../manuscript/ball_filling.tex) directly with this \(A_c\) and the original \(A_e\). Its relative Moser flow fixes the cut and matches the full curvature on a two-sided open collar. The closed primitive difference there has a single-valued potential because \(H^1(S^3;\mathbb R)=0\). The cutoff gauge yields literal equality to \(A_e\) on a collar and throughout the exterior. The center germ stays \(c\lambda\).

## The physical disk and the localized specialization

For the original unit-angular disk \(D\) of radius \(1/16\) at \(e_1\), at the cut the physical condition in the box is
\[
 \sqrt{1-|W|^2/s^2}\cos t>\cos(1/16).
\]
In particular \(D\) is contained in \(|t|<1/16\), \(|W|<s\sin(1/16)<l\) for the wide geometry. Outside that projection the actual field is standard throughout the traversal. The same statement holds for the localized projection of the nested aperture. Uniqueness of flow gives identity evolution on the complement of the projection disk, which gives a strict margin for the exit map. This does not place the representative's time ramp or the comparison inside the angular disk. The wide isotopy is supported in an auxiliary three-ball in the box. The wide conclusion keeps the original cut, original retained exterior and a full two-sided collar, including their original marking and exterior sector. Equality can fail on portions of the prescribed thick sector farther inside the cut that meet the auxiliary support.

For a version that holds the full original thick sector, take an exterior satisfying the standard prescription also off a nested angular disk \(D'\) of radius \(1/128\) at \(e_1\). This is a stronger choice of exterior, available by the [angular prescription](../../manuscript/aperture.tex) and, when imposing the scalar input too, subject to the corresponding [volume-budget test](../../manuscript/signed_flux.tex). For the native Cartesian-cap budget at \(c=1\), the held exterior sector has volume at most \(\pi^2[(5s/4)^4-s^4]\) for any aperture. Adding the Hopf target \(\pi^2s^4\) costs at most \(\pi^2(5s/4)^4<\pi^2\) at \(s=1/128\). The available tail budget \(\Phi_R-34\pi^2\) exceeds \(\pi^2\) for \(R\ge32\), and the smaller open disk still supplies the exit and the volume-relocation path. Whether that exterior is transiting with positive slice density and \(P_y>0\) remains to be measured. Keep the original \(D,s,c\) fixed and use the localized box and constants above. The faces and side have strict clearance from \(D'\). For \(r\ge3s/4\), all \(|t|\le1/32,\ |W|\le s/32\) satisfy \(|w|=|W|/r\le1/24\). A path on the unit sphere from \(e_1\) to \(e^{it}(\sqrt{1-|w|^2},w)\) is
\[
 v\longmapsto e^{ivt}\big(\cos(v a),\,\sin(v a)w/|w|\big),\quad a=\arcsin |w|,\quad 0\le v\le1 ,
\]
with the evident value at \(w=0\). Its two velocity components are orthogonal and its speed is \(\sqrt{t^2+a^2}\). Since \(a\le|w|/\sqrt{1-|w|^2}\le1/23\), the squared distance is bounded by \(1/1024+1/529<1/256\). The exact squared clearance against \(1/256\) is \(563/541696\). This places the entire box on the cut, and the physical support of the graph perturbation for the radial extension, strictly in \(D\). The bound \(I'\ge47s^2/128>9s^2/32\) also covers the perturbed image where \(\mathcal K\) differs from identity.

The relative three-ball can now be chosen inside \(D\). The angular isotopy and \(\Gamma\) are identity on an angular neighborhood of \(D^c\). Both the preliminary primitive and \(A_e\) equal \(c\lambda\) near the fixed thick sector \(3s/4\le r\le5s/4,\ n\in D^c\) wherever each is used. In the two-sided collar choose a slightly enlarged connected angular neighborhood of \(D^c\) on which both forms agree. The Moser right-hand side, the integral of the normal-component difference along the collar, vanishes there. Hence the correcting flow fixes the sector on the collar. The difference potential can be normalized to zero on its connected fixed collar sector, so the cutoff gauge also vanishes there. The equality on the retained part of the sector comes from the original \(A_e\), and on the inner part from the unchanged preliminary model. Thus this specialization preserves the whole thick sector while filling the original physical cut with the original primitive on an open collar. The stronger exterior standard on the nested complement is an intake choice, with the original disk still the one held in the conclusion.

## Through-flow, mixed fold and trapped trajectories

Monotonicity in the specified Cartesian \(t\) is sufficient for the first comparison, and a fully measured smooth boundary-relative traversal is also sufficient. Take a smooth positively directed characteristic field equal to \(\partial_t\) near the standard side and end faces, all of whose box trajectories come from the entrance and go to the exit, once in each direction, with finite smooth travel times \(L(w)>0\) in entrance labels. Exit transversality gives smooth travel times when the complete traversal is known. Parametrize by a smooth increasing elapsed time \(\ell(t,w)\) starting at \(0\), ending at \(L(w)\), with \(\ell=t+T\) near entry and \(\ell=L(w)+t-T\) near exit. One construction sets
\[
 \partial_t\ell=\zeta(t)+\frac{L(w)-A}{2T-A}(1-\zeta(t)),\qquad
 A=\int_{-T}^T\zeta(t)\,dt<\min(2T,\min_w L(w)),
\]
where \(0\le\zeta\le1\) equals one on sufficiently small end neighborhoods and vanishes away from larger end neighborhoods. Along the standard side \(L(w)=2T\), so the parameter is also unchanged there. The resulting flow coordinates are a diffeomorphism by transversality at the entrance, positive elapsed-time derivative and the stated unique full traversal. Their pullback of the actual closed trace is the same marked entrance area, with zero mixed part. Composing with the competitor's flow coordinates again gives a diffeomorphism with exactly the side and face agreements needed above. It can mix the physical slices in the interior.

The condition \(P_y>0\) is measured on the marked exit map and persists as a separate test. A compactly supported radial Hamiltonian equal to \(\pi|W|^2/2\) near the center rotates its core by \(-\pi\) under the convention used here. With a smooth time ramp it is a full smooth traversal, while its exit map has \(P_y=-1\) on the core and \(P_y=1\) outside the transverse support. A folded mixed projection escalates to a different measured height or generating construction. This control already has a bounded Hamiltonian competitor if cut off within \(B_l\). More generally, traversal alone supplies no fillability implication at unrestricted signed flux. For \(H=-M\zeta_0\) with a smooth nonzero nonnegative bump \(\zeta_0\) supported strictly inside \(D\) in cut coordinates, \(b_H\) traverses with constant positive slice area for every \(M>0\). Its signed helicity differs from the standard value by \(2\int H\,dt\wedge\omega\), from integrating the cross term by parts on the sphere. This makes the full helicity negative for large \(M\), which excludes a positive ball by Stokes. It is a genuine positive exterior trace on a two-sided neighborhood of the cut, since \(\lambda+Hdt\) in the physical collar has square \(2\,dI\wedge dt\wedge\omega\). It extends to a positive exterior out to the standard end by multiplying \(H\) by a nonincreasing radial cutoff in \(I\) equal to one near \(I_0\). The normal determinant is \(1+\chi_{\rm out}'H\ge1\). The example leaves open a relaxation at the exact Hopf value.

A characteristic orbit trapped wholly in the physical disk obstructs this relative through-flow comparison, even at the exact Hopf scalar value. A comparison identity outside the box sends the trapped closed orbit to one in the box. The competitor has strictly increasing \(t\) there. This is the obstruction for a trapped periodic germ of the kind tested in E29. A different kind of positive cap remains a separate question.

An incoming trace with unverified smooth boundary-relative traversal, folded mixed projection, or missing angular isotopy when using a different domain requires separate inputs. Neither the native input nor an exterior standard on the nested complement has been shown to meet these tests. The constants were also checked by exact rational arithmetic.
