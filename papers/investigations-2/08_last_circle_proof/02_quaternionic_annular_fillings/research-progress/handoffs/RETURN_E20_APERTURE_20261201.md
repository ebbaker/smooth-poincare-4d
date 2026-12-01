# QAF-E20 · A prescribed cut with one free angular disk

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E20, request rev. 1, baseline **ec84b4dcc674**. The request designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. This is a relative existence result on the unchanged twice-punctured smooth type, with a separate explicit estimate in the ordinary type. [Request](REQUEST_E20_APERTURE_20261201.md) · [E14 relative theorem](RETURN_E14_SECOND_POINT_20261201.md) · [E18 cut bound](RETURN_E18_TANGENTIAL_PINCH_20261201.md)

## A smooth enlargement with an exit

Let \(V=M\setminus\{p,q\}\) be the twice-punctured oriented smooth homotopy four-sphere, and keep the marked tail at \(p\) and any optional disjoint cap germs as in E14. Take a positive Cartesian chart \(x\) about \(q\), centered at zero, with a closed radius-\(2s\) ball disjoint from the other held neighborhoods. Write \(x=rn\). For \(n_0\in S^3\) and \(0<\theta<\pi\), put \(D=\{d_{S^3}(n,n_0)<\theta\}\) and \(Q=S^3\setminus D\). The latter is the closed geodesic ball about \(-n_0\) of radius \(L=\pi-\theta\). This radius is below the injectivity radius \(\pi\), so \(Q\) is a smooth three-ball. The held piece
\[
 P=\{3s/4\le r\le5s/4,\ n\in Q\}
\]
retracts by \(r\to s\) to that three-ball. Its boundary consists of two copies of \(Q\) joined by a cylinder on \(\partial Q=S^2\), and is connected.

Set \(L'=\pi-\theta/2\). In the product chart \(w=r-s,\ z=\exp^{-1}_{-n_0}(n)\), choose an integer \(m\ge1\) so that \(2^{-2m}+(L/L')^{2m}<1\). Define
\[
 \Psi(w,z)=\left(\frac{2w}{s}\right)^{2m}+
                    \left(\frac{|z|}{L'}\right)^{2m},\qquad
 P^+=\{\Psi\le1\}.
\]
The polynomial expression for the second term is \((|z|^2/L'^2)^m\). The set lies in \(s/2\le r\le3s/2\) and \(|z|\le L'<\pi\). It contains \(P\) in its interior. The gradient is nonzero on every positive level, and along each ray from \((w,z)=(0,0)\) the function increases strictly. Each positive sublevel inside \(P^+\) is a smoothly bounded contractible domain with connected boundary, given by the smooth radial graph over a three-sphere. Take one such sublevel \(P_0\) containing \(P\) in its interior and still strictly inside \(P^+\). All these sets avoid the smaller angular disk \(D'=\{d(n,n_0)<\theta/2\}\). In particular the whole radial ray at \(n_0\) remains free.

The complement of the held tail, optional caps and \(P_0\) is path connected. Choose a path in \(V\) to a point on the ray at \(r=7s/4\) and make it transverse to the finitely many disjoint held boundaries. Each excursion across a held piece can be replaced along its connected boundary, then pushed into its free-side collar, with the other pieces avoided by disjointness. The original tail has the same connected-boundary property even though it is noncompact. The radial path decreasing from \(7s/4\) along \(n_0\) then passes through the same disk \(D'\) at \(r=s\) and tends to the deleted point \(q\), exiting every compact subset of \(V\). The detour argument works for a slightly enlarged tail and caps and for every intermediate positive sublevel between \(P_0\) and \(P^+\). Thus the relative exit persists after enlarging the held set.

For the native example use \(q=((0,3),e_3)\), \(x=(X,Y-3,N_1,N_2)\), \(s=1/128\), \(n_0=(1,0,0,0)\), and \(\theta=1/16\). On \(|x|\le2s=1/64\) the oriented sphere factor has \(N_3>0\) and area \(dN_1\wedge dN_2/N_3\); the product chart is positive. Its planar radius is at most \(3+1/64\) and its distance to either hole circle is at least \(\sqrt{10}-1/64-1/4\). The width-\(3/128\) rounding zones are therefore absent. The colatitude is at most \(\arcsin(1/64)<1/32\), below either original expanded attaching tube, and \(|Y|\ge3-1/64\) keeps this ball away from the marked tail at \(p\). In the chosen angular enlargement \(m=3\) suffices since \(L/L'<127/128\) and \((127/128)^6<63/64\). The construction for arbitrary \(0<\theta<\pi\) uses the same physical ball and only changes the angular levels and \(m\). [Native atlas, §§1–4](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md)

## Literal primitive and jet matching

Fix \(c>0\) and the ordinary radial primitive \(A_q=(c/2)\iota_E\sigma\) in the \(q\) chart, with \(E\) its Euler field and \(\sigma=dx^1\wedge dx^2+dx^3\wedge dx^4\). Thus \(dA_q=c\sigma\). Start from the smooth positive coframe of E14, already matching the held end and optional cap coframes on neighborhoods. On \(P^+\) compare it to \(\sqrt c\,(dx^1,dx^2,dx^3,dx^4)\). The ratio is a map to \(GL^+(4,\mathbb R)\). Contracting \((w,z)\) radially gives a homotopy to a constant, which can be joined to the identity in the connected group. Use the smooth homotopy with stationary endpoint intervals and a smooth cutoff in \(\Psi\) that equals one on a neighborhood of \(P_0\) and has support in \(\operatorname{int}P^+\). This replaces the coframe by the prescribed one near \(P_0\), leaving the other matched coframes on their neighborhoods. The resulting global \(\Omega=e^1\wedge e^2+e^3\wedge e^4\) is smooth and has positive square.

Let \(a\) be the sum of the held primitives with smooth cutoffs, with each cutoff equal to one on the corresponding held neighborhood, and with the \(A_q\) cutoff supported in \(\operatorname{int}P^+\). The supports of the separate cutoff contributions are disjoint. For an auxiliary torsion-free connection \(\nabla\), the formal first jet with value \(a\) and derivative
\[
 L_a=\operatorname{Sym}(\nabla a)+\tfrac12\Omega
\]
has exterior derivative symbol \(L_a(v,w)-L_a(w,v)=\Omega(v,w)\). Near each held piece \(da=\Omega\), so \(L_a=\nabla a\) and the complete jet is the actual first jet of the corresponding specified primitive. The relation of jets of one-forms whose exterior derivative symbols are nondegenerate is open and invariant under the natural action of all diffeomorphisms. The positive square of this initial formal jet persists in a homotopy through that relation.

Apply Eliashberg–Mishachev's relative theorem on the open base \(V\). Its closed held set is the union of the specified pieces, the formal jet is holonomic near them, and the free component has the verified exit across \(q\). The nonparametric instance yields \(j^1 A\) with \((dA)^2>0\) everywhere, equal to each held jet near its piece. In particular \(A=A_q\) literally on a neighborhood of \(P\), including both radial directions near the closed complement of \(D\) on the physical cut \(r=s\). The marked end and optional cap primitives are retained on their chosen neighborhoods. The input \(c=1\) is allowed in the native example. The theorem here establishes existence of the native exterior primitive. [Eliashberg–Mishachev, Introduction to the h-Principle, 2002, §4.5 p. 42, §6.2C p. 59, Theorem 7.2.4 p. 64](https://www.nzdr.ru/data/media/biblio/kolxoz/M/MD/MDdg/Eliashberg%20Y.%2C%20Mishachev%20N.%20Introduction%20to%20the%20h-Principle%20%28AMS%2C%20Graduate%20Studies%20in%20Math.%2C%20vol.%2048%2C%202002%29%28216s%29_MDdg_.pdf#page=78) · [Audited E14 application](RETURN_E14_SECOND_POINT_20261201.md#formal-jet-and-relative-theorem)

## An aperture of arbitrarily small radius can carry a large tangential error

For the control take the ordinary punctured sphere in its positive stereographic \(\mathbb R^4\), with \(q=0\), and the globally smooth \(A_0=(c_0/2)\iota_E\sigma\) for some \(c_0>0\), equal to its standard marked end primitive. Let \(\alpha=(\iota_E\sigma/2)|_{S^3}\) and \(b_0=d_{S^3}\alpha\). At \(n_0=e_1\), its kernel has direction \(e_2\) and \(b_0=dx^3\wedge dx^4\) on \(T_{e_1}S^3\). By unitary symmetry \(|b_0|=1\) in the unit-sphere metric everywhere, and the same example at any other center follows by rotation.

On an angular chart \(n(v)=(\sqrt{1-|v|^2},v_1,v_2,v_3)\) near \(n_0\), use a smooth cutoff \(\chi(v)=1\) near \(0\), with compact support in the chart lying wholly in \(D'\). For any \(k>1\), let \(\psi_t\) be the angular flow of the smooth vector field
\[
 Y=(\log k)\chi(v)(v_2\partial_{v_2}+v_3\partial_{v_3}),
\]
extended by zero. It fixes \(n_0\), and \(D\psi_t(n_0)=\operatorname{diag}(1,k^t,k^t)\) in the unit tangent basis \((e_2,e_3,e_4)\). Choose a smooth time cutoff \(\tau(r)\) supported in \(3s/4<r<5s/4\) and equal to one near \(r=s\). The map
\[
 \Phi(r,n)=(r,\psi_{\tau(r)}(n))
\]
is an orientation-preserving diffeomorphism with inverse using \(-\tau(r)\), and it is identity near \(q\), the marked far end and a neighborhood of \(P^+\). In particular the physical sphere \(r=s\) is preserved in the same marking. The actual primitive \(A_\Phi=\Phi^*A_0\) has smooth exact positive curvature on all of the ordinary puncture, including across \(q\), and meets the held prescription at scale \(c_0\).

For \(j_s(n)=sn\) the actual tangential curvature is
\[
 b=j_s^*dA_\Phi=c_0s^2\psi_1^*b_0.
\]
Outside the angular support this is \(c_0s^2 b_0\). At the fixed point \(n_0\) the expansion multiplies the two contact-plane entries, giving \(b(n_0)=k^2c_0s^2 b_0(n_0)\). Thus for every trial scale \(c>0\) in E18,
\[
 \left\|\, b/(cs^2)-b_0\,\right\|_\infty
 \ \ge\ \max\{|c_0/c-1|,\ |k^2c_0/c-1|\}
 \ \ge\ \frac{k^2-1}{k^2+1}.
\]
Indeed if the maximum is at most \(\delta\), then \(1-\delta\le c_0/c\le(1+\delta)/k^2\). At \(k=2\) the lower bound is \(3/5\) even after changing the comparison scale, and it is \(3\) at \(c=c_0\). Shrinking the angular support leaves this bound intact. The error is measured in the original marking; using the diffeomorphism as part of a new chart makes the model constant. The smooth positive filling in the original marking is already supplied by \(A_\Phi\) itself.

Exact agreement off a small disk therefore leaves the E18 supremum uncontrolled on the specified cut. The example has standard smaller spheres away from its radial support. For the native problem the remaining implication would require producing an exterior primitive whose actual curvature across the aperture satisfies E18 on some suitable cut, or a different filling argument. [E18 measured sufficient condition](RETURN_E18_TANGENTIAL_PINCH_20261201.md)
