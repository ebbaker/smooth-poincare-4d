# QAF-E29 · Exact Hopf flux with a protected periodic characteristic tube

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E29 under the selected lead. Exact serving variant and effort are unavailable. Frozen geometry and synthesis baseline **4e1ddafcd42a**, [R10 request](REQUEST_R10_E29_E30_20261201.md) blob **09e3067bfaa7**, [relative exterior](../../manuscript/relative_exterior.tex) **181c26474d7c**, [native aperture](../../manuscript/aperture.tex) **746b038ab394**, [signed flux](../../manuscript/signed_flux.tex) **5f594fb0d5b8** and [ball tests](../../manuscript/ball_filling.tex) **4a3643f7b428**. This is an existence proof on the fixed native twice-punctured smooth manifold and an exact local measurement of its trace. Independent replay is pending.

## Physical sign and the prescribed germ

Keep the original minus Miller–Schupp sphere, the native framed attachments, the marked radial primitive \(\lambda_\infty\) on the tail \(R\ge32\), and the Cartesian cap primitives \(J_-^*\lambda_\infty\). The old atlas has positive product order at \(q=((0,3),e_3)\) in \(x=(X,Y-3,N_1,N_2)\) because the sphere area is \(dN_1\wedge dN_2/N_3\) there. The native ball \(|x|\le2s\) at \(s=1/128\) misses the rounding, attaching bands and marked end. Use the original open angular disk \(D\) of radius \(1/16\) centered at \(n_0=e_1\). Keep \(A=\lambda=\tfrac12\iota_E(dx^{12}+dx^{34})\) on a neighborhood of the original thick sector \(P=[3s/4,5s/4]\times(S^3\setminus D)\). [Atlas §§2–4](../../../../01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) · [Signed native aperture](RETURN_E21_APERTURE_REPLAY_20261201.md)

Use \(a=1/128\), \(\rho=|w|=a+v\), \(u=r/s-1\) and \(w=\rho e^{i\phi}\) in \(n=(\sqrt{1-\rho^2}e^{it},\rho e^{i(t+\phi)})\). Take the branch of \(t\) about zero. Denote by \(T_d\) the closed product \(v^2+t^2+u^2\le d^2\), \(\phi\in\mathbb R/(2\pi\mathbb Z)\). The mandatory radius is \(d=a/8\). For the proof protect \(T_b\) at \(b=a/4\), using a smooth prescription supported in \(T_{b_+}\) at \(b_+=a/3\). Throughout \(T_{b_+}\),
\[
 d_{S^3}(n,n_0)\le |t|+\arcsin\rho\le a/3+2(4a/3)=3a<1/32 .
\]
The first bound uses the path of common phase followed by the geodesic in the \(\rho\) direction. Thus the whole enlarged tube lies inside the smaller angular disk \(D'\) of radius \(1/32\), strictly off \(P\) and its aperture enlargement. Its radial coordinates are inside the native ball, and \(3a/4\le \rho\) on the protected \(T_b\).

For the Jacobian set \(R_1=r\sqrt{1-\rho^2}\), \(R_2=r\rho\). The two Cartesian polar planes give \(R_1R_2\,dR_1\wedge dt\wedge dR_2\wedge d(t+\phi)\). Since \(dR_1\wedge dR_2=(r/\sqrt{1-\rho^2})\,dr\wedge d\rho\), this is
\[
 dx^{1234}=r^3\rho\,dr\wedge dt\wedge d\rho\wedge d\phi
           =s r^3(a+v)\,du\wedge dt\wedge dv\wedge d\phi.
\]
Consequently the physical choice and its full ambient curvature are
\[
 A_T=s^2[(u-1)d\phi-v\,dt],\qquad
 F_T=dA_T=s^2(du\wedge d\phi+dt\wedge dv),\qquad
 F_T^2=2s^4\,du\wedge dt\wedge dv\wedge d\phi>0 .
\]
Here \(d\phi\) is the globally defined closed angular one-form on the annulus \(\rho>0\). Both prescribed forms are smooth on an open neighborhood of the enlarged tube.

## Relative formal and genuine extension

Start with the native positive tensor \(\Omega_0\) in the global oriented coframe of the relative exterior construction, constant in that coframe and already agreeing with the tail and cap curvatures near the held pieces. Hold the rounded enlargement \(P_0\) of the aperture proof with \(m=3\), \(L=\pi-1/16\), \(L'=\pi-1/32\) and \(d_0=(1+2^{-6}+(L/L')^6)/2\) as the sublevel parameter. Then \(P\subset\operatorname{int}P_0\subset P^+\) and \(P^+\) is disjoint from \(D'\). Use the existing coframe homotopy on \(P^+\) to make the formal tensor equal to \(d\lambda\) near \(P_0\).

For the tube, use the **cone of positively nondegenerate two-forms** in the old oriented coframe, assigning that coframe the Euclidean metric. In self-dual and anti-self-dual components the inequality is \(|\omega^+|^2>|\omega^-|^2\). Shrinking \(\omega^-\) to zero and normalizing \(\omega^+\) retracts this cone onto \(S^2\). The coefficient map of \(F_T\) on \(T_{b_+}\) is homotopic via \((u,t,v)\mapsto \kappa(u,t,v)\), \(0\le\kappa\le1\), to its core loop. This loop is nullhomotopic in the cone. For an explicit choice of loop contraction after retraction, the smooth loop misses some point of \(S^2\) distinct from the normalized target \(\Omega_0\). Stereographic coordinates from that point give a straight-line contraction to the normalized target. Reverse the normalization at the constant target to finish at the constant coefficients of \(\Omega_0\). Use stationary smooth joins, and evaluate the resulting homotopy at a cutoff in \(u^2+t^2+v^2\) that holds \(F_T\) on an open neighborhood of \(T_b\) and reaches \(\Omega_0\) before \(\partial T_{b_+}\). This construction uses simple connectivity of the positive cone and imposes no lift of the loop to a contractible loop of frames.

For the initial low-flux member, also prescribe \(k\lambda_\sigma\) on the closed auxiliary ball of radius \(a\) at \(((0,-3),e_3)\), as in the signed-flux proof. Its positive product chart \((X,Y+3,N_1,N_2)\) is disjoint from the held pieces and includes the concentric ball of radius \(2a\). Take \(k=R_*^2/a^2\) with \(R_*=2R\). On the larger ball contract the ratio of coframes to a constant and join it to the old oriented coframe, giving the prescribed \(k\sigma\) near the smaller ball. This support is disjoint from the others.

Cut off the prescribed **primitives** on those disjoint enlarged neighborhoods, including the tail, to make a global smooth one-form \(a_0\) equal to the respective primitives near the closed sets. For a fixed torsion-free connection let the formal derivative be \(\operatorname{Sym}\nabla a_0+\Omega/2\), where \(\Omega\) is the modified positive tensor. Its alternating symbol is exactly \(\Omega\). It is the genuine jet of \(a_0\) near each held set because \(da_0=\Omega\) there.

The complement of the held pieces in \(V=M\setminus\{p,q\}\) is connected. Start with paths in \(V\), make them transverse to the finitely many disjoint boundaries and detour excursions along connected boundaries followed by a push into disjoint free-side collars. The boundary types are \(S^3\) for the tail, \(P_0\) and auxiliary ball, \(S^1\times S^2\) for the caps and \(S^1\times S^2\) for \(T_b\). The same detours work for small enlargements. The inward radial ray \(n=n_0\) in \(|x|<2s\) misses the tube since \(\rho=0\), misses the sector and continues to \(q\), leaving every compact subset of \(V\). The unique free component thus has an exit.

The natural bundle is \(T^*V\), with the first-jet relation that the alternating derivative be nondegenerate. It is open and invariant under diffeomorphisms, and its positive sign is preserved along a homotopy of nondegenerate tensors from the starting positive section. The relative open invariant relation theorem keeps the jet fixed and genuine near the closed held sets throughout and gives a smooth genuine \(j^1A\) on \(V\), literally preserving the prescribed one-forms on neighborhoods. Use Eliashberg–Mishachev, *Introduction to the h-Principle* (2002), Theorem 7.2.4, printed p. 64, for the closed relative set with an exit from each free component. [Canonical theorem record](../../../../../../references/README.md#sources-for-the-quaternionic-annular-fillings-manuscript) · [Relative application with the original end and caps](RETURN_E14_SECOND_POINT_20261201.md)

## Fixed-cut volume and relocation

Let \(K\) be the actual annulus in \(V\) between \(H_{R_*}\) and \(S_s\); the inner sphere is physically oriented as the outward boundary of the removed \(q\)-ball, so \(\partial K=H_{R_*}-S_s\). For \(\mu=F^2\), \(F=dA\), Stokes gives
\[
 \mathcal H(j_s^*F)=\Phi_{R_*}-\int_K\mu,\qquad
 \Phi_L=\pi^2L^4/2 .
\]
Here \(\beta_1^2=-dx^{1234}\) in the raw inverted end coordinates accounts for the physical orientation and the normalization of \(\Phi_L\). The auxiliary ball has \(\mu\)-volume \(\pi^2 k^2a^4=2\Phi_{R_*}\), so the initial flux is below \(-\Phi_{R_*}\).

Release the auxiliary ball alone. The closed protection \(Z\) consists of the original tail and both closed caps, \(P_0\) and \(T_b\). The end slab has volume \(\Phi_{R_*}-\Phi_R\); the caps cost \(17\pi^2\) each, by the native model square \((2+a')^2\,da'\wedge db'\wedge dS\) in disk variables \(a',b'\). The protected sector satisfies \(V_{P_0}\le\pi^2((3s/2)^4-s^4)<\pi^2\) by its radial range and the Euclidean model square. The tube contributes exactly
\[
 V_{T_b}
 =2s^4(2\pi)\operatorname{Vol}_{\mathbb R^3}(\{v^2+t^2+u^2\le b^2,\ u\ge0\})
 =\frac{8\pi^2}{3}s^4 b^3<\pi^2 .
\]
Thus all protection on \(K\) costs \(V_Z<\Phi_{R_*}-\Phi_R+36\pi^2\). In particular \(V_Z+\pi^2+\pi^2s^4<\Phi_{R_*}\) at \(R\ge32\). The rounded sector and the larger tube are included in this bound. Cutoffs for the isotopy will fix neighborhoods of the closed protection, as their support is compact in its complement. [E28 signed cap and end normalization](RETURN_E28_FLUX_RANGE_REPLAY_20261201.md#sharp-native-budget-and-attained-values)

The open exterior \(U=\operatorname{int}K\setminus Z\) is connected. To check this first omit the tube. In the \(q\)-chart the defining radial term of \(P_0\) is nondecreasing when \(r>s\) increases, so at a free point one may move radially outward to \(r>7s/4\). The complement beyond the local ball connects by the original cap and end boundary detours. With the tube restored, reroute each transverse excursion through it along the connected exterior part \(\partial T_b\cap\{u>0\}=S^1\times\) (open hemisphere) and push into an exterior collar remaining at \(r>s\). This detour is separated from \(P_0\). Choose the angular gate \(G=\{d_{S^3}(n,n_0)<a/4\}\), where \(\rho\le \sin d_{S^3}(n,n_0)<a/4\). For all sufficiently small \(\epsilon>0\),
\[
 W=U\ \cup\ \{s-\epsilon<r<s+\epsilon,\ n\in G\}
\]
is open and connected, misses all of \(Z\) and has \(W\cap S_s=j_s(G)\). Its portion outside \(K\) is inside the thin inner collar \(T_\epsilon=\{s-\epsilon<r<s\}\), up to the cut itself.

Fix a genuine \(A\) as above, including the initially imposed auxiliary primitive, before choosing any transport. Choose \(\epsilon\) so that \(\mu(T_\epsilon)<\pi^2/2\), possible by smoothness on a two-sided compact collar. Apply the finite packing of E26 to \(U\) with loss \(\pi^2/2\). Use disjoint smooth closed source balls compactly contained in \(U\), and pick disjoint target balls compactly in \(W\cap T_\epsilon\). Each successive arc can avoid the other sources and targets by the small detours along their sphere boundaries. Move the source center by a time-dependent compactly supported velocity extending the arc velocity as in E26. First shrink the whole source ball with a concentric cutoff radial flow in its larger coordinate ball, chosen disjoint from every obstacle. A sufficiently small positive shrink factor makes the subsequent transport carry the entire ball into the intended target by continuity. All other targets remain fixed at this step. Fix the packing, its ordering, the targets, arcs, chart/velocity cutoffs, shrink factors and stationary time joins once. Denote the concatenated isotopy by \(h_\tau\), \(0\le \tau\le1\). Its common compact support lies in \(W\), strictly off \(Z\) and the two punctures. Every source ends strictly below \(S_s\). [E26 finite packing and transport](RETURN_E26_VOLUME_RELOCATION_20261201.md) · [E28 inverse-volume check](RETURN_E28_FLUX_RANGE_REPLAY_20261201.md#packing-and-the-inverse-volume-identity)

Use \(A_\tau=(h_\tau^{-1})^*A\). Diffeomorphism pullback preserves positive exact curvature and leaves the prescribed germs unchanged on their protected neighborhoods. The inverse volume identity is
\[
 \int_K(dA_1)^2=\mu(h_1^{-1}K)<V_Z+\pi^2.
\]
Indeed the preimage misses the packed source balls, and its portion beyond \(K\) has at most the original thin collar measure. Flux at \(\tau=1\) exceeds the target \(\pi^2s^4\). Fix any one of the permitted formal homotopies, cutoffs and genuine completions above and one full set of finite transport data. For those fixed choices define \(\tau_*\) as the **first** crossing of \(\pi^2s^4\). It exists and is a minimum by smooth dependence on \(\tau\) on the compact sphere, continuity of the flux, and the strict endpoint inequalities. This specifies one actual primitive \(A_*=A_{\tau_*}\) relative to the fixed choices. Those choices are existential, including the relative holonomic completion. The selection does not assign numerical values to unmeasured coefficients of that completion. On \(S^3\setminus D\), \(j_s^*A_*=s^2\alpha\), where \(\alpha=j_1^*\lambda\), and the curvature agrees there as well. Subtracting the complementary integral yields
\[
 \int_D j_s^*(A_*\wedge dA_*)=s^4\int_D\alpha\wedge d\alpha .
\]

For every point of the fixed sphere, the exact transport rule involves the full inverse derivative. Write \(z=j_s(n)\), \(y=h_\tau^{-1}(z)\), and \(\mathcal L_\tau(z)=D(h_\tau^{-1})_z\). For tangent vectors \(\xi,\eta\) on \(S^3\),
\[
 (j_s^*dA_\tau)_n(\xi,\eta)
 =F_y\big(\mathcal L_\tau(z)Dj_s\,\xi,\ \mathcal L_\tau(z)Dj_s\,\eta\big).
\]
Off the compact support the inverse and derivative are the identity with a neighborhood, in particular on the cut away from \(G\) and near the entire tube. At any cut point in the support, including where more than one step acts, solve the terminal-value equation \(\dot y_\sigma=X_\sigma(y_\sigma)\), \(y_\tau=z\), for the fixed concatenated velocity \(X_\sigma\). The full derivative is \(\mathcal L_\tau(z)\zeta=\Xi_0\), where
\[
 \nabla_{\dot y_\sigma}\Xi_\sigma=\nabla_{\Xi_\sigma}X_\sigma,\qquad
 \Xi_\tau=\zeta .
\]
The torsion-free connection gives this variational equation by commuting the two derivatives in a variation of trajectories. It applies to the shrink and transport flows, including the cutoff derivatives, with no projection to tangential directions at intermediate times. In coordinates it is the fundamental matrix for \(DX_\sigma(y_\sigma)\) integrated backwards with terminal identity. The sphere can move radially under the inverse; volume accounting supplies no component estimate for the expression on \(G\) and no trace coefficients for the unprescribed part of \(D\setminus G\).

## Actual characteristic and its return

On \(u=0\) all measured data come from the protected primitive:
\[
 j_s^*A_*=-s^2(d\phi+v\,dt),\qquad
 B_T=j_s^*dA_*=s^2\,dt\wedge dv,\qquad
 \nu=\rho\,dt\wedge dv\wedge d\phi .
\]
Here \(\nu\) is the unit angular volume. A symplectic form restricted to any hypersurface in dimension four has rank two, so the whole cut has a characteristic line field, even where coefficients are unmeasured. On the tube its positive generator for \(\iota_Y\nu=B_T\) is \(Y=(s^2/\rho)\partial_\phi\). Equivalently \(\partial_\phi\) is a smooth positive reparametrization with period \(2\pi\). For \(Y\), the first return time on the transverse disk \(\phi=\phi_0\) at coordinates \((t,v)\) is \(2\pi\rho/s^2\). The return map fixes \((t,v)\) identically and the oriented transverse area form is \(s^2\,dt\wedge dv\), with area \(\pi s^2d^2\) on the requested meridional disk \(t^2+v^2\le d^2\). The local helicity density is \(-s^4\,dt\wedge dv\wedge d\phi\), giving \(-2\pi^2s^4d^2\) on \(T_d\cap S_s\). The positive oriented core characteristic has action
\[
 \oint_{\mathrm{core}}j_s^*A_*=-2\pi s^2 .
\]

All tube characteristics stay strictly inside \(D\), so entry and exit from the disk are undefined on this open family of periodic leaves. In the Hopf longitudinal coordinate \(t\), \(dt(Y)=0\) on the entire tube. Reparametrization by \(t\) therefore has a vanishing denominator there. More generally a through-going product box across the whole disk would increase its interval parameter along each oriented characteristic and could not carry an interior closed characteristic. Local transverse flow boxes and the measured return above are available.

There is a second invariant obstruction to the two specific angular comparisons. For any positive radial graph \(h>0\), the primitive \(h\alpha\) satisfies \((h\alpha)\wedge d(h\alpha)=h^2\nu/2>0\). Every positive oriented closed characteristic has positive action for this primitive. Any two primitives for the same exact trace on \(S^3\) differ by an exact one-form and give the same closed-orbit action. Orientation-preserving angular reparametrization preserves the action of the corresponding positively oriented orbit. Thus the negative core action rules out angular equivalence to the trace of **any** positive radial graph. It also rules out angular pinching to the threshold of the [one-cut sufficient theorem](../../manuscript/ball_filling.tex) at any positive scale. Indeed the primitive \(cs^2(\alpha+\eta)\) constructed there at that threshold has positive contact volume, so it too would assign positive action to the same oriented orbit after reparametrization. These obstructions concern this actual exterior and the proposed angular comparisons. Its comparison to a general smooth positive exact ball remains open.
