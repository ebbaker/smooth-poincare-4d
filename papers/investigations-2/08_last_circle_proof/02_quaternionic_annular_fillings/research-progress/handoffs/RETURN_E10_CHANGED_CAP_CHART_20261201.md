# QAF-E10 · Exact attachment of the second cap through a marked sector

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded request designates GPT-6.2 Sol/ultra. The exact serving variant and effort are unavailable. Baseline **ec84b4dcc674**, E10 request rev. 1 **5560b1c02a59**, E04 request rev. 1 **c18ce7e83c16**, source atlas **e50de55e90f5**, and the opening replay **190c8072404d**. This is a working smooth construction on an open subset of the original oriented minus Miller–Schupp puncture, pending independent replay. [E10 request](REQUEST_E10_CHANGED_CAP_CHART_20261201.md) · [Frozen signed expression](REQUEST_E04_SECOND_SEAM_20261201.md) · [Sector and cap inputs](../../research-plan/PLAN.md#the-first-attachment-and-an-alternative-filling) · [Atlas §§1–5](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [Opening replay](RETURN_E03_OPENING_REPLAY_20261201.md)

## Signed maps and a containing ball

Use the source cap \(C_2=D^2\times S^2\), with disk coordinates \(\zeta=(a,b)=u\,m(t)\), \(m(t)=(\cos 2\pi t,\sin 2\pi t)\), \(u=1+s\), and outward sphere area \(dA_n\). Across the original attaching map, the exterior collar is \(\Psi_2(s,t,n)=\Phi_2(t,u n)\) for \(s\ge0\), in the source signed chart \(|s|<3/16\). In raw target \(x\) coordinates take
\[
 \beta_1=\frac{dx^1\wedge dx^2-dx^3\wedge dx^4}{\sqrt{2}},
 \qquad \lambda=\tfrac12\iota_{E_x}\beta_1,\qquad
 \beta_1^2=-d^4x .
\]
Here \(d^4x=dx^1\wedge dx^2\wedge dx^3\wedge dx^4\) is the raw Euclidean orientation, and \(\lambda\) restricts to the prescribed \(\lambda_\infty\). The cap chart
\[
 J_-(\zeta,n)=((2+a)n,-b)
\]
embeds the cap and its outward collar \(u\le73/64\). Its inverse is \(a=|(x^1,x^2,x^3)|-2\), \(b=-x^4\), \(n=(x^1,x^2,x^3)/|(x^1,x^2,x^3)|\). In cap orientation,
\[
 J_-^* d^4x=-(2+a)^2\,da\wedge db\wedge dA_n .
\]
The same formula for \(J_-\) is valid on the small extra radial margin used below, since \(u<74/64\) there and \(2+a>0\).

For the other map in the signed parameters, set \(\epsilon=1/16\), \(\phi_2=2\pi/3\), and
\[
 q=c_2(t)+\epsilon u(n_1,n_2),\qquad
 \phi=\phi_2+\epsilon u n_3,\qquad
 L=(q,\phi\,m(t)),\qquad G=I\circ L,\quad I(y)=y/|y|^2 .
\]
This is the incoming north logarithm followed by inversion on the physical exterior portion of the signed chart. For \(s<0\) it is an expression in signed cap parameters. For \(u>0\), \(0<\phi<\pi\), and \(t\) restricted to an interval shorter than one turn, it is an embedding on its parameter domain. Invert \(I\), recover \(\phi,t\) from the nonzero planar vector \(\phi m(t)\), and recover \(u,n\) from \(w=\epsilon^{-1}(q-c_2(t),\phi-\phi_2)\) as \(u=|w|\), \(n=w/|w|\). The derivative orienting identity is
\[
 \begin{aligned}
 L^*d^4y
 &=\phi\,dq_1\wedge dq_2\wedge d\phi\wedge (2\pi\,dt)
 =2\pi\epsilon^3\phi\,u^2\,ds\wedge dt\wedge dA_n,\\
 G^*d^4x&=-|L|^{-8}L^*d^4y .
 \end{aligned}
\]
In the first line the \(c_2'(t)\) terms vanish against \(dt\). This uses the positive signed orientation \(ds\wedge dt\wedge dA_n\), also obtained from \(da\wedge db\wedge dA_n\) by \(da\wedge db=2\pi u\,ds\wedge dt\). Thus \(J_-\) and \(G\) have the same, negative, determinant sign in raw target orientation. [Source signs and signed inverse, atlas §2](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams)

Use \(\mathbf p=(s,t,v_1,v_2)\) with \(v=(n_1,n_2)\), \(n=(v_1,v_2,\sqrt{1-|v|^2})\), and \(\mathbf p_0=(3/64,1/14,0,0)\). Set
\[
 f(\mathbf p)=\left(\frac{64s-3}{7}\right)^8+\left(28(t-1/14)\right)^8+16^4|v|^8,\qquad
 P=\{f<1\}.
\]
Its closure lies in \(-4/64\le s\le10/64\), \(1/28\le t\le3/28\) inside the first slot, and \(|v|\le1/4\). In particular \(u>0\) and \(0<\phi<\pi\) throughout the closure. The function is homogeneous of degree eight about \(\mathbf p_0\), positive off \(\mathbf p_0\), and its radial derivative is nonzero at \(f=1\). The boundary is a smooth positive radial graph over \(S^3\). For an explicit smooth ball parametrization, write its radial function as \(R(\omega)\), choose \(0<r_0<\min R\), and send \(r\omega\) to radius \(r[r_0+\vartheta(r)(R(\omega)-r_0)]\) about \(\mathbf p_0\). Use smooth nondecreasing \(\vartheta\) equal to zero near \(r=0\) and one near \(r=1\). The radial derivative is positive and the map is linear near zero.

Define the open window \(W\) in the signed physical chart by
\[
 -17/512<s<73/512,\qquad |t-1/14|<1/49,\qquad |v|<1/7 .
\]
Its closure lies in \(\{f<1/2\}\) because \((7/8)^8+2(4/7)^8<1/2\). For example \((7/8)^4<3/5\) and \((4/7)^4<(2/3)^4<1/5\). The entire frozen closed sector lies in \(W\), including \(s=-1/32\), \(s=1/8\) and its two angular edges. The same window contains the line \(t=1/14,\ n=e_3,\ 7/64\le s\le9/64\) together with an open margin on both sides of the outer cap cut.

## One ambient diffeomorphism and the cap form

Write \(e_0=J_-|_P\), \(e_1=G|_P\) in the parameter chart. For either embedding contract its argument toward \(\mathbf p_0\) with scale \(r\), while rescaling its image to retain the derivative at \(\mathbf p_0\). The smooth formula is
\[
 e_{i,r}(\mathbf p)=e_i(\mathbf p_0)+\int_0^1 De_i(\mathbf p_0+\ell r(\mathbf p-\mathbf p_0))(\mathbf p-\mathbf p_0)\,d\ell,\qquad 0\le r\le1 .
\]
For \(r>0\) this equals \(e_i(\mathbf p_0)+[e_i(\mathbf p_0+r(\mathbf p-\mathbf p_0))-e_i(\mathbf p_0)]/r\). It is an embedding, using the star-shaped parameter set and the injection of \(e_i\). Its derivative is \(De_i(\mathbf p_0+r(\mathbf p-\mathbf p_0))\), including at \(r=0\), where the embedding is affine.

Join the two affine embeddings through affine embeddings of the same sign. If \(De_i(\mathbf p_0)=Q_i S_i\) is its orthogonal and positive-definite polar decomposition, \(Q_0^{-1}Q_1\in SO(4)\) is a product of rotations in orthogonal two-planes and has a skew-symmetric logarithm \(B\). Fix one such \(B\). Join the linear parts by
\[
 Q_0\exp(k B)\big((1-k)S_0+k S_1\big),\qquad 0\le k\le1,
\]
and the affine centers by the line between \(e_0(\mathbf p_0)\) and \(e_1(\mathbf p_0)\). Write \(S\) for the source flat step extended by constants zero and one outside \([0,1]\). In the successive thirds of \([0,1]\) run \(e_{0,r}\) with \(r=1-S(3\tau)\), the affine join with \(k=S(3\tau-1)\), and \(e_{1,r}\) with \(r=S(3\tau-2)\). Flatness at the joins gives a smooth path \(e_\tau\) of embeddings.

Take \(\chi(h)=1-S(4h-2)\), which is one on \(h\le1/2\) and zero on \(h\ge3/4\). In \(e_\tau(P)\) put
\[
 V_\tau(e_\tau(\mathbf p))=\chi(f(\mathbf p))\,\partial_\tau e_\tau(\mathbf p)
\]
and extend by zero. The map \((\tau,\mathbf p)\mapsto(\tau,e_\tau(\mathbf p))\) has smooth inverse onto its image in parameter-time coordinates. The velocity is supported on the image of the compact subset \([0,1]\times\{f\le3/4\}\) inside that image, so extension by zero is smooth, with all spatial supports in one target ball. The time-dependent flow \(h_\tau\) starting at the identity exists through time one and has smooth inverse by the backwards equation. Its full derivative satisfies
\[
 \frac{d}{d\tau}Dh_\tau(x)=DV_\tau(h_\tau(x))\,Dh_\tau(x),\qquad
 \det Dh_\tau(x)=\exp\!\left(\int_0^\tau \operatorname{div}V_\ell(h_\ell(x))\,d\ell\right).
\]
Take \(H=h_1\in\operatorname{Diff}^+(\mathbb R^4)\). Where \(f<1/2\), the path \(e_\tau(\mathbf p)\) follows the velocity without the cutoff factor. Uniqueness gives \(H\circ J_-=G\) as maps there, hence equality of their full derivatives there. This includes the complete open signed window \(W\).

On the whole original cap and its outward collar define \(A_c=(H\circ J_-)^*\lambda\), with \(F_c=dA_c=(H\circ J_-)^*\beta_1\). The first derivatives of the coordinate map give
\[
 F_c^2=(\det DH)(J_-)(2+a)^2\,da\wedge db\wedge dA_n .
\]
In particular, with \(M_V=\int_0^1\|\operatorname{div}V_\tau\|_\infty\,d\tau<\infty\), its coefficient is at least \(e^{-M_V}(55/64)^2\) on \(u\le73/64\). The Cartesian definition is smooth and has full rank at \(a=b=0\) for every \(n\in S^2\). The belt \(Q_2=\{0\}\times S^2\) has \(\int_{Q_2}F_c=0\) by exactness. With induced boundary orientation \(+dt\wedge dA_n\), the flux at the entire native seam is
\[
 \int_{T_2} A_c\wedge F_c
 =\int_{C_2}(\det DH)(J_-)(2+a)^2\,da\,db\,dA_n
 \ \ge\ 17\pi^2 e^{-M_V}>0 .
\]
Here \(\int_{D^2}(2+a)^2\,da\,db=17\pi/4\). The flux is that of this cap's full primitive on the native cut. Agreement with the incoming primitive holds as an equality of one-forms on the entire selected signed sector and its open margin, with the formula for \(G\) on the cap side. In particular the negative-\(s\) agreement includes normal derivatives and needs no gauge choice.

## Open domain from the original end

In the unrounded physical sphere face, let \(E^\circ\) consist of points with planar inward distance \(b(q)>\delta=1/128\), \(N\ne -e_3\), outside both closed unit tubes and distinct from the puncture. This is open in the punctured manifold. On \(E^\circ\) the north logarithm is \(L(q,N)=(q,\phi m(t))\), where \(N=P(\phi,2\pi t)\) away from the north pole and the logarithm is smooth at the north pole. Off the puncture \(G=I\circ L\) is smooth and \(A_e=G^*\lambda\) satisfies
\[
 (dA_e)^2=|L|^{-8}\frac{\phi}{\sin\phi}\,dq_1\wedge dq_2\wedge dA_N,
\]
with ratio one at \(\phi=0\). On the original marked chart it is the prescribed inverted coordinate expression. Let \(U_N\subset E^\circ\) consist of that full marked chart \(0<\rho<1/4\) and the replayed opening neighborhood \(\{|X|,|Y|<1/32,\sqrt{N_1^2+N_2^2}<3/10,\ N_3>0\}\) minus \(p\). These overlap, contain the closed opening box, and contain the entire prescribed end \(r>R\), \(R\ge32\). [End and opening box, E03](RETURN_E03_OPENING_REPLAY_20261201.md)

Let \(U_c=\operatorname{int}C_2\cup\Psi_2(\{-3/16<s<9/64\})\), with all seam angles included. It is open and its closure is the cap together with the outward collar through \(s=9/64\). In \(E^\circ\) use the open set
\[
 O=E^\circ\cap\big((X\setminus\overline{U_c})\cup W\big),
\]
where \(X\) denotes the original punctured manifold. An explicit compact path \(\gamma\subset O\) starts at \(q=0,\ N=(1/8,0,\sqrt{63}/8)\) in the opening box. Follow these four segments.

1. Hold \(N\) fixed and move \(q\) on the segment from \(0\) to \((0,3)\).
2. At \(q=(0,3)\), vary colatitude and longitude to \(\phi_*=\phi_2+1/8\) and \(2\pi t_*=\pi/7\), with \(t_*=1/14\). Linear interpolation in the two angular variables stays off the south pole.
3. At those fixed angles move \(q\) on the segment from \((0,3)\) to \((-2,0)\). The first slot is \(x^{-1}\) and its flat step has value \(1/2\) at \(7t_*=1/2\), so \(c_2(t_*)=(-2,0)\).
4. At \(q=c_2(t_*),\ t=t_*\), decrease colatitude to \(\phi_2+\epsilon(1+7/64)\). The corresponding transverse vector has direction \(n=e_3\). The endpoint satisfies \(3/32<s<1/8\).

On the first and second segments the planar distances to both hole centers are at least one. On the third, the containing line \(3X-2Y+6=0\) gives distances to the hole centers at least \(3/\sqrt{13}\) and \(9/\sqrt{13}\), respectively. At the last planar point the distances are one and three. Along the path \(|q|\le3\) and \(3/\sqrt{13}-1/4>1/2\), so the planar distance to every boundary circle is greater than \(1/2\). This clears the rounding and all associated collars of width \(3\delta\).

On the first segment the latitude is north of the two enlarged \(5/4\)-tube bands. On the second the planar distance from any \(c_i\) is at least one since \(|c_i|\le2\). On the third \(1/8>5/64\) separates \(\phi_*\) from the second band and there is a larger gap from the first. On the fourth the first band remains disjoint. The candidate second transverse radius on the fourth segment decreases from two to \(1+7/64>1\), so it remains exterior to the removed unit tube. The portion with transverse radius \(\le1+9/64\) is exactly the line segment in \(W\) checked above. It lies in the original signed chart even at \(s=9/64\). These estimates also keep the path off the puncture. [Planar circles, flat step and tube embedding](../../../../05_certificates/notes/E06_PRESENTATION_HANDLES.md#fourteen-strands-in-the-attaching-boundary)

Via the physical product identification, \(O\) is open in \(\mathbb R^2\times S^2\). Compactness of \(\gamma\subset O\) gives positive distance \(d\) from \(\gamma\) to its complement in the Euclidean and round product metric. Take its open \(d/2\)-neighborhood \(V_\gamma\) there. Set
\[
 U_e=U_N\cup V_\gamma\cup(W\cap E^\circ),\qquad U=U_e\cup U_c .
\]
The path meets \(U_N\) and \(W\cap E^\circ\). Its neighborhood is connected since each metric ball is connected and meets the path. The exterior part of \(W\) is a connected product in signed coordinates. Thus \(U\) is connected and open and includes the entire original cap. The north set lies outside \(\overline{U_c}\) by its latitude, and the path neighborhood lies in \(O\) by its choice of thickness. Consequently the actual open overlap is exactly \(U_e\cap U_c=W\cap E^\circ\cap U_c\). On it \(A_e=A_c\). They define a single smooth real one-form on \(U\), with exact positive curvature and literal prescribed primitive on \(r>R\).

## Freedom and limit

The original cap, belts, end marking, and attaching map are the sources of the physical points in this construction. The free choices are the smooth affine frame path, its time parametrization and spatial cutoff in the target, and the choice of a thin retained exterior neighborhood. They change the cap primitive away from the matched window, with its extension on the outward collar supplying the new full trace there.

On the restored cradle \(S^1\times D^3\), write \(L=(c_2(t)+\epsilon(w_1,w_2),(\phi_2+\epsilon w_3)m(t))\). This formula is smooth at \(w=0\) and \(\phi>0\) throughout. Its Jacobian has positive coefficient \(2\pi\epsilon^3\phi\) against \(-dt\wedge dw_1\wedge dw_2\wedge dw_3\), so the old \(G^*\beta_1\) extends positively through the cradle from the **whole** second cut. The common-collar obstruction therefore precludes preserving that full positive tensor or its positive homotopy class with this cap filling. The first cap, the side and rounded faces, and sphere-face points outside \(U_e\) and the chosen cap collar remain unfilled. [Common-collar calculation](RETURN_E06_COMMON_COLLAR_20261201.md)
