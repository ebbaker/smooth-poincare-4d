# QAF-E36 · A filled comparator with the same adverse tube and Hopf flux

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E36 under the selected B17 lead. Exact serving variant and effort unavailable. Scientific baseline **4e1ddafcd42a**. [Request](REQUEST_E36_FILLED_TUBE_20261201.md) **da69f6f20c98** · [E29 native member](RETURN_E29_PERIODIC_TUBE_20261201.md) **917b7221ab56** · [E22 orbit tests](RETURN_E22_NATIVE_ORBIT_20261201.md) **f10fc2904134** · [Signed flux](../../manuscript/signed_flux.tex) **5f594fb0d5b8**. This construction is on an ordinary Cartesian ball in the original \(q\)-marking. It matches only the stated native germs and scalar. Independent replay is pending.

## Exact local model in ordinary Cartesian space

Use \(z_1=x^1+ix^2,\ z_2=x^3+ix^4\) on ordinary \(\mathbb R^4\), physically positive in this order. Write \(\sigma=dx^{12}+dx^{34}\) and \(\lambda=\tfrac12\operatorname{Im}(\overline z_1\,dz_1+\overline z_2\,dz_2)\). Keep \(s=a=1/128\), the cut \(S_s\), and the original angular disk \(D\) of radius \(1/16\) about \(e_1\). Put \(P=[3s/4,5s/4]\times(S^3\setminus D)\). Use \(T_b=\{u^2+t^2+v^2\le b^2\}\times S^1_\phi\), with \(b=a/4\), and work with embeddings on the enlargement \(T_{b_+}\), \(b_+=a/3\). The frozen tube has radius \(a/8\). In the original tube coordinates let \(\rho=a+v\), \(m(v)=\sqrt{1-\rho^2}\), \(c_0=m(0)\), and \(R(u)=\sqrt{2(1-u)}\). The two embeddings are
\[
 E_0=(s(1+u)m(v)e^{it},\,s(1+u)\rho e^{i(t+\phi)}),\qquad
 E_1=(8s+sR(u)e^{-i\phi},\,s(t+iv)).
\]
The cut is \(u=0\) in the original embedding \(E_0\). With \(p=(u,t,v)\), both maps embed \(T_{b_+}\). For \(E_0\) one recovers \(u\) from the Euclidean radius, \(v\) from \(|z_2|/|z|\), \(t\) from the branch of the first phase and \(\phi\) from the relative phase. For \(E_1\) one recovers \(u\) from \(|z_1-8s|\), \(t,v\) from \(z_2\) and \(\phi\) from the minus phase of \(z_1-8s\).

The translation in \(E_1\) contributes an exact term to the first Cartesian primitive. The second plane contributes \(\tfrac12s^2(t\,dv-v\,dt)\). Therefore
\[
 E_1^*\lambda
 =s^2[(u-1)d\phi-v\,dt]+dG,\qquad
 G=\frac{8s}{2}\operatorname{Im}(sR(u)e^{-i\phi})+\frac{s^2}{2}\,tv .
\]
In particular \(E_1^*\sigma=F_T=s^2(du\wedge d\phi+dt\wedge dv)\). The sign of its square is \(+2s^4\,du\wedge dt\wedge dv\wedge d\phi\). Since \(\sigma^2=2dx^{1234}\), the \(E_1\) Jacobian is \(+s^4\) in order \((u,t,v,\phi)\). The \(E_0\) Jacobian in the same order is \(sr^3\rho>0\), from the two positive Cartesian polar planes.

## Isotopy including the full normal framing

The moving tube will avoid \(P\) and the closed central ball \(\overline B_{s/4}\). In the original embedding its distance from \((sc_0,0)\) is less than \(3as\): the first complex difference divided by \(s\) is bounded by \(|u|+|t|+|v|\le a\), since \(|m'(v)|<1\). The modulus of the second complex coordinate divided by \(s\) is less than \(2a\). Thus every concentric homothety shrinking about \((sc_0,0)\), as well as every positive real translation of the shrunken tube towards \((8s,0)\), has images in a ball of radius \(3as\) about a positive real center \(C\ge sc_0\). Angular distance from \(e_1\) there has tangent bounded by \(3a/(c_0-3a)<1/32\), and the radial coordinate remains greater than \(s/4\). These stages avoid both protected sets with an open margin.

Fix the first shrink factor \(\delta=1/4\) and then translate its center to \((8s,0)\). At that point rotate the centered four real coordinates to the linear isometry \(L(z_1,z_2)=(\overline z_2,\overline z_1)\). Exchanging two real two-planes has determinant \(+1\), and conjugating both has determinant \(+1\). A smooth path in \(SO(4)\) from the identity to \(L\) stays in the same centered Euclidean ball, which lies in \(|z|>6s\). The resulting embedding \(E_A\) has core circle \((8s+s\delta a e^{-i\phi},0)\). Shrink \(E_1\) about \((8s,0)\) by \(\delta_1=\delta a/\sqrt2\), obtaining \(E_B\) with the same **parametrized** core. Expansion from \(E_B\) to \(E_1\) stays within the centered ball of radius \(2s\), since the parameter bound gives \(R(u)^2+t^2+v^2\le2(1+b_+)+b_+^2<4\).

Use a common product coordinate system about the core:
\[
 (8s+s\delta(a+q_1)e^{-i(\phi+\chi)},\;s\delta(q_2+iq_3)),
 \qquad a+q_1>0 .
\]
The normal map \(q_A(p)\) consists of
\[
 (1+u)\rho-a,\quad
 \operatorname{Re}((1+u)m(v)e^{-it}-c_0),\quad
 \operatorname{Im}((1+u)m(v)e^{-it}-c_0),
\]
and its phase lift is \(\chi_A=t\). The corresponding map \(q_B(p)\) is
\[
 \big(a(\sqrt{1-u}-1),\;at/\sqrt2,\;av/\sqrt2\big),\qquad \chi_B=0 .
\]
In order \((u,t,v)\) the two normal derivatives at the core are
\[
 M_A=\begin{pmatrix}a&0&1\\ c_0&0&-a/c_0\\0&-c_0&0\end{pmatrix},
 \qquad
 M_B=\operatorname{diag}(-a/2,a/\sqrt2,a/\sqrt2).
\]
Their determinants are \(-1\) and \(-a^3/4\), respectively. Both matrices are independent of \(\phi\) in this common core framing. In particular, the normal derivatives give homotopic loops with the indicated phase lift, addressing the framing beyond agreement of the core circles.

For an actual embedding isotopy, first shrink the three transverse variables of \(E_A\) by \(p\mapsto\eta p\), keeping the angular variable. Use \(0<\eta<1\) small enough as below. Do the following on each endpoint model \(i=A,B\) after its transverse shrink:
\[
 q_{i,\ell}(p)=\frac{q_i(\ell\eta p)}{\ell},\qquad
 \chi_{i,\ell}(p)=\chi_i(\ell\eta p),\qquad 0\le\ell\le1,
\]
with \(q_{i,0}=\eta M_i p\). The formula for \(q_{i,\ell}\) extends smoothly through zero by
\(\eta\int_0^1 Dq_i(\theta\ell\eta p)p\,d\theta\).
Its derivative in \(p\) is \(\eta Dq_i(\ell\eta p)\). Choose \(\eta\) so those derivatives differ from \(\eta M_i\) in operator norm by less than \(\eta\) times half the smallest singular value of \(M_i\), simultaneously for \(|p|\le b_+\), \(0\le\ell\le1\) and both models. On the convex parameter ball the same bound on the segment between two points proves
\[
 |q_{i,\ell}(p)-q_{i,\ell}(p')|
 \ \ge\ \tfrac12\eta\,\sigma_{\min}(M_i)|p-p'| .
\]
Thus each normal map is injective with invertible derivative and each angular fiber is mapped bijectively by a smooth phase translate with reversal. This proves the whole maps are embeddings, including their first jets at and off the core.

Connect \(M_A\) to \(M_B\) by a smooth path \(M_\theta\) in \(GL^-(3,\mathbb R)\). For example deform each positive definite factor in the polar decomposition to the identity and join the remaining two orthogonal maps of negative determinant using \(SO(3)\). The path has positive minimum smallest singular value by compactness. Use the normal map \(q=\eta M_\theta p\) and phase lift zero. By further decreasing \(\eta\), take \(|q|\le a/2\) for this whole path and both Taylor contractions. This bounds the radial coordinate in the normalized core chart away from zero and confines all these images to the far ball about \((8s,0)\). Follow the \(A\) contraction, the linear path, the reverse \(B\) contraction, then the reverse of the transverse shrink of \(E_B\). This joins \(E_A\) to \(E_B\). Expand to \(E_1\) as above. Use smooth time ramps constant at both ends of each stage. The resulting path \(\mathcal E_\tau\) is smooth on the entire thick tube with common compact image inside \(B_{10s}\) and separated from \(P\) and \(\overline B_{s/4}\).

For ambient extension choose a smooth parameter cutoff \(\chi_{\rm amb}\) equal to one near \(T_b\) and zero near \(\partial T_{b_+}\). On the open moving chart define \(X_\tau(\mathcal E_\tau(p,\phi))=\chi_{\rm amb}(p)\partial_\tau\mathcal E_\tau(p,\phi)\), then extend by zero. The smooth inverses on the chart exist by the embedding and full derivative checks. The cutoff gives a smooth global velocity of common compact support disjoint from the protected sets. Its flow \(\Psi_\tau\) follows \(\mathcal E_\tau\) for points \(E_0(p,\phi)\) near \(T_b\), by uniqueness. Thus \(\Psi=\Psi_1\) is an orientation-preserving ambient diffeomorphism with \(\Psi\circ E_0=E_1\) on that neighborhood, and \(\Psi\) is the identity on neighborhoods of \(P\) and \(\overline B_{s/4}\). This gives agreement of the full derivatives on the held open sets.

Extend \(G\circ E_0^{-1}\) by a smooth spatial cutoff equal to one near \(E_0(T_b)\) inside the enlarged initial tube and zero near its boundary, producing a function \(g\) on \(\mathbb R^4\). Then
\[
 A_0=\Psi^*\lambda-dg,\qquad F_0=dA_0=\Psi^*\sigma .
\]
This is globally smooth and exact, with \(F_0^2>0\). In the original tube \(E_0^* A_0=A_T\) on a neighborhood of \(T_b\). The primitive is literally \(\lambda\) near \(P\), \(\overline B_{s/4}\) and infinity.

## Two volume moves through a free gate

Put \(Z=P\cup E_0(T_b)\cup\overline B_{s/4}\) and \(H=\pi^2s^4\). On the fixed ball \(B_s\) the original protected volume obeys
\[
 \int_{Z\cap B_s}F_0^2\ \le\
 H\left[1-(3/4)^4+(1/4)^4+(8/3)b^3\right]
 =H\left[11/16+(8/3)b^3\right]<3H/4 .
\]
The sector contribution uses \(\sigma^2=2r^3dr\wedge\nu\) and the angular upper bound \(\operatorname{vol}(S^3)=2\pi^2\). The tube integral uses \(F_T^2=2s^4\,du\,dt\,dv\,d\phi\) on the half three-ball \(u\le0\) times the \(\phi\)-circle. The center has the standard volume. The three protected regions are disjoint.

The open movable interior \(\operatorname{int}B_s\setminus Z\) is connected. Before excluding the tube, every point can move radially inwards to a common connected shell \(s/4<r<3s/4\) without entering \(P\). For points at radius below the chosen shell one can move radially outwards inside \(r<3s/4\). Reroute transverse excursions through the tube along \(\partial E_0(T_b)\cap\{r<s\}\), a product of a circle with an open hemisphere, and push into its free-side collar within \(r<s\). The same argument gives connected exterior free space \(\{r>s\}\setminus Z\) by moving outwards past \(r=5s/4\) and using the other hemisphere of the tube boundary. In both cases the detours stay clear of the other protected pieces. Take the gate \(G_{\rm ang}=\{d(n,e_1)<a/4\}\), where \(\rho\le\sin d(n,e_1)<a/4\). This is separated from both the tube, where \(\rho\ge3a/4\), and the sector. For sufficiently small \(\epsilon>0\) its open cylinder \(s-\epsilon<r<s+\epsilon\), \(n\in G_{\rm ang}\), connects the movable interior and exterior across the cut.

For the first move use the connected open set consisting of the entire movable interior plus the gate cylinder. Pick \(0<\epsilon<s/8\) so that the **original** \(F_0^2\)-volume of \(s<r<s+\epsilon\) is less than \(H/16\), using smoothness at the compact cut. Pack the movable interior up to \(F_0^2\)-volume \(H/16\) by finitely many pairwise disjoint closed coordinate balls. For instance apply the finite packing argument of E26, with all its balls compactly contained in the free open set. Select an equal number of disjoint small target balls in the part of the gate cylinder above \(S_s\). Sequentially shrink the sources in enlarged disjoint charts and move their centers along smooth arcs in the allowed region, detouring around other source and target balls. Compactly supported velocities extending the arc derivatives give the transports. Take each shrink small enough that the subsequent diffeomorphism sends the entire shrunk source into its target. Finite time concatenation with stationary joins gives an isotopy \(h^-_\tau\) with common compact support in the allowed open set and away from \(Z\). This open set is contained in \(B_{2s}\). Every selected source ends outside the cut. [E26 packing and ambient transport](RETURN_E26_VOLUME_RELOCATION_20261201.md)

Set \(A_-=( (h^-_1)^{-1})^* A_0\) and \(\mu_0=F_0^2\). Then
\[
 \int_{B_s}(dA_-)^2 = \mu_0((h^-_1)^{-1}B_s)
 < \int_{Z\cap B_s}\mu_0+H/8 < 7H/8 .
\]
The preimage excludes all the packed sources and imports at most the old measure of the thin outer collar, because the isotopy crosses the cut only in the gate.

For the upward move, \(dA_-=\sigma\) outside \(B_{10s}\). Take the closed ordinary exterior ball of radius \(2s\) centered at \((32s,0)\) in the complex coordinates. It has volume \(16H\) for \((dA_-)^2\). Shrink it in the concentric source chart of radius \(3s\), then move it along the positive real \(z_1\)-axis to a small target ball centered at radius \(s-\epsilon/2\). The axis misses \(Z\) on this segment and crosses the cut in the gate. The arc and the shrink chart have a compact support neighborhood inside \(B_{48s}\), in the movable exterior joined to the gate cylinder. As above, take the shrink small enough that the transporting flow carries the entire ball into the target. Call this isotopy \(h^+_\tau\). For \(\widehat A_\tau=((h^+_\tau)^{-1})^*A_-\) we have
\[
 \int_{B_s}(d\widehat A_1)^2
 =\int_{(h^+_1)^{-1}B_s}(dA_-)^2\ge16H .
\]
The preimage contains the original large ball. Both transports preserve literal equality of the primitives on neighborhoods of \(Z\). In either transport the exact trace is the restriction of the inverse ambient pullback, with both arguments of the original curvature transformed by the full inverse derivative at the cut. This inverse includes radial components and cutoff derivatives. At all points outside the gate the diffeomorphism and derivative are identities near the cut. [E29 inverse differential](RETURN_E29_PERIODIC_TUBE_20261201.md#fixed-cut-volume-and-relocation)

Fix choices of paths, cutoffs, source and target balls, ordering, shrink factors and times. The ball volume of \(d\widehat A_\tau\) depends continuously on \(\tau\). Choose the first crossing of \(H\) along the upward path, giving \(A_{\rm cmp}\). Stokes on the actual ordinary ball gives
\[
 \int_{S_s} A_{\rm cmp}\wedge dA_{\rm cmp}
 =\int_{B_s}(dA_{\rm cmp})^2
 =H=\pi^2s^4 .
\]
Since \(A_{\rm cmp}\) equals \(\lambda\) off the angular disk in the held sector, the signed disk flux is the same Hopf value as in E29.

All ambient maps are the identity outside \(B_{48s}\), and the gauge has support in the enlarged original tube inside \(B_{2s}\). Define
\[
 \Theta=\Psi\circ(h^-_1)^{-1}\circ(h^+_{\tau_*})^{-1}.
\]
Then \(dA_{\rm cmp}=\Theta^*\sigma\), and bijectivity together with the fixed outside region gives \(\Theta(B_{2s})\subset B_{48s}\). Consequently
\[
 \int_{B_{2s}}(dA_{\rm cmp})^2
   =\int_{\Theta(B_{2s})}\sigma^2\le\pi^2(48s)^4<\pi^2(64s)^4 .
\]
The auxiliary isotopies and the remote source ball are confined to ordinary Cartesian space. Only the resulting germ and its volume near the original cut enter any further native comparison.

## Scope of the comparison

The ordinary ball and its two-sided collar already carry the smooth positive primitive \(A_{\rm cmp}\) in the original marking. Its full tube germ equals the native E29 germ, with the same periodic return and negative positively oriented characteristic action \(-2\pi s^2\). The same action argument excludes equivalence to a positive radial graph or a trace satisfying the angular pinching criterion. Thus those failures can occur for a genuinely filled ball with the prescribed sector, center and signed Hopf flux. The remaining part of \(D\) has no asserted agreement with the actual native E29 trace. A filling for that native member would require a further comparison of its actual tangential curvature or its entire collar.
