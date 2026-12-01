# QAF-E42 · Measured passage on the frozen native gate

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded analytical E42 under B19. Designated `gpt-6.2-sol`/ultra. Exact serving variant and effort are unavailable. Requested base and checkout `d3fa7e63d60a`, [R14 request](REQUEST_R14_E42_E43_20261201.md) blob `01ea3107b958`, [E38 construction](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) blob `472a0bb38806`, and [E39 replay](RETURN_E39_MATCHED_REPLAY_20261201.md) blob `2b947eed319f`.

On the frozen E38 member, the marked forward exit and backward arrival have full face area. The actual exit is an exact area-preserving diffeomorphism between its maximal open domain and image. Residence and action have an interior invariant remainder. These statements hold with unrestricted sign of the longitudinal component in the free gate.

## Exact coefficients from the ambient inverse transport

Fix the smooth positive exact E38 seed on the original twice-punctured minus Miller–Schupp manifold, all relocation choices, and the first crossing \(\kappa_*\) of the signed value \(\pi^2s^4\). Use \(g=h_{\kappa_*}^{-1}\), \(A'=g^*A_{\rm seed}\), \(\Omega=dA_{\rm seed}\), and \(s=1/128\). In the unitary Cartesian marking of the frozen prism, the cut parametrization is
\[
 j_s(t,x,y)=e^{it}(R,W),\qquad W=x+iy,\qquad R=\sqrt{s^2-|W|^2}.
\]
The coordinate tangent vectors there are \(e_t=e^{it}(iR,iW)\), \(e_x=e^{it}(-x/R,1)\), and \(e_y=e^{it}(-y/R,i)\). At \(p=j_s(t,x,y)\) put \(p_0=g(p)\), \(L_i=Dg_p e_i\), \(i=t,x,y\). In any source chart \(z^\mu\) at \(p_0\), write \(L_i=L_i^\mu\partial_{z^\mu}\) and \(\Omega=\sum_{\mu<\lambda}\Omega_{\mu\lambda}\,dz^\mu\wedge dz^\lambda\). The full coefficients on \(Q\) are
\[
 \begin{aligned}
 a_i&=\sum_\mu(A_{\rm seed})_\mu(p_0)L_i^\mu,\\
 B_{ij}&=\sum_{\mu<\lambda}\Omega_{\mu\lambda}(p_0)
        (L_i^\mu L_j^\lambda-L_i^\lambda L_j^\mu),\\
 b&=B_{xy}\,dx\wedge dy+B_{yt}\,dy\wedge dt+B_{tx}\,dt\wedge dx,\\
 X&=B_{xy}\partial_t+B_{yt}\partial_x+B_{tx}\partial_y.
 \end{aligned}
\]
In a source chart with coordinate \(I=r^2/2\), each pair \((i,j)\) includes \(\sum_{k\in\{t,x,y\}}\Omega_{Ik}(L_i^I L_j^k-L_i^k L_j^I)\), evaluated in that chart. Thus tangency to the destination cut fixes the input normal component of \(e_i\), while the inverse image can acquire a radial component. The source can lie outside the comparator prism, so the arbitrary-chart version is needed on the whole gate.

For a relocation velocity \(V_\kappa\), solve \(\dot p_\kappa=V_\kappa(p_\kappa)\) with \(p_{\kappa_*}=p\), and the full tangent equation \(\dot U_i=(D V_\kappa)(p_\kappa)U_i\) in local coordinates with \(U_i(\kappa_*)=e_i\). The vector \(U_i(0)\) is \(L_i\), with chart transitions applied to trajectories and tangent vectors. Equivalently, in coordinates the forward fundamental matrix is initialized at the identity and its terminal inverse acts on \(e_i\). For a spatial cutoff field \(\chi V\), the derivative in this equation contains \(\chi DV+V\otimes d\chi\), including the radial derivatives of the cutoff. In a source shrink chart with velocity \(-c(\kappa)\chi(z)z\), the matrix is \(-c(\kappa)(\chi\,\mathrm{Id}+z\otimes d\chi)\). A path velocity made by time weights times spatially cut off constant coordinate vectors has the corresponding spatial derivative terms from every bump, computed in its own chart before transforming. This is the differential for the finite joined isotopy. Off its common support the inverse and its differential are identity on open neighborhoods. The seed can still vary on the part of \(D_0\) outside the smaller relocation aperture \(G\). E38 supplies no quantitative seed or inverse differential on the free region. [E26 relocation fields](RETURN_E26_VOLUME_RELOCATION_20261201.md) · [E38 fixed transport](RETURN_E38_MATCHED_COMPLEMENT_20261201.md)

## Conservation and the maximal open exit map

Put \(\omega=dx\wedge dy\), \(\nu=dt\wedge\omega\), \(I_0=s^2/2\), and \(\eta=(x\,dy-y\,dx)/2\). The Cartesian primitive in the physical prism is \(\lambda=I\,dt+\eta\), with \(d\lambda=dI\wedge dt+\omega\). This gives the outward cut orientation \(\nu>0\). Use the same transverse orientation \(\omega\) on both faces. The boundary orientation of the entry face is \(-\omega\). The prescribed full primitive gives \(a=I_0dt+\eta\), \(b=\omega\), and \(X=\partial_t\) on open neighborhoods of both faces and the side. E38's disk bounds give these identities wherever \(|t|\ge\theta_0\) or \(|W|\ge r_0=s\sin\theta_0\) in \(Q\). The entire perturbation is inside the cut box with \(\theta_0<T/2\) and \(r_0<L\). The source symplectic form remains symplectic after pullback. Its restriction to a three-dimensional tangent hyperplane has a one-dimensional kernel, so the smooth field \(X\) is nowhere zero. From \(b=da=\iota_X\nu\) one has \(\iota_X b=0\), \(\mathcal L_X b=0\), and \(\mathcal L_X\nu=0\).

Write \(\beta=B_{xy}\), \(\gamma=B_{yt}\), \(\delta=B_{tx}\). Closedness is \(\partial_t\beta+\partial_x\gamma+\partial_y\delta=0\). The transverse divergence integrates to zero on each disk by the fixed side, hence \(\int_{B_L}\beta(t,W)\,\omega=\pi L^2\) for every \(t\). The same calculation on \(B_{r_0}\) gives \(\pi r_0^2\). This is conservation of signed slice area. On any local flow transfer between transverse sections, the signed restricted form is preserved. Physical \(t\)-slices can contain tangencies, and the signed integral supplies no pointwise sign.

Extend \(X\) by \(\partial_t\) outside \(Q\) to use a complete smooth flow \(\phi_u\) in the box coordinates. This extension agrees on the full face and side germs. Radial cylinders \(|W|=r_0\) and \(|W|=L\) consist of straight orbits, so no orbit crosses those side boundaries. The end collars imply that any entering orbit meets the entry face once, and can leave forward only through the exit face, once. The reverse statement holds for trajectories from the exit. Put \(i_\pm(w)=(\pm T,w)\) and define the first forward exit time \(\tau_-(w)\) from \(i_-(w)\), with value \(\infty\) for a missing exit. Let \(\tau_+(w')\) be the first backward entry time from \(i_+(w')\) under \(-X\), with the same convention. The finite domains \(U_\pm=\{\tau_\pm<\infty\}\) are relatively open in \(\overline B_L\). At a finite hit the terminal longitudinal speed is one, so the implicit function theorem gives smooth hit times on these domains. The actual map and its inverse are
\[
 F(w)=\operatorname{pr}_W\phi_{\tau_-(w)}i_-(w),\qquad
 F^{-1}(w')=\operatorname{pr}_W\phi_{-\tau_+(w')}i_+(w'),\qquad
 \tau_+\circ F=\tau_- .
\]
The formulas give a diffeomorphism \(U_-\to U_+\) on precisely the labels with a finite physical hit in the respective direction. The variable-time derivative of the endpoint adds \(X\,d\tau_-\) to the fixed-time derivative. This term is in the kernel of \(b\). Invariance of \(b\) under fixed time therefore gives \(F^*\omega=\omega\). On \(|W|\ge r_0\), the trajectory is the literal standard one, \(\tau_\pm=2T\), and \(F=\mathrm{id}\), in particular on the full side germ. On the entry and exit slabs each defined trajectory is vertical with its own marked face label. [E30 marked-flow comparison](RETURN_E30_TRANSIT_COMPARISON_20261201.md) · [E34 variable-time pullback](RETURN_E34_TRANSIT_REPLAY_20261201.md)

## Residence, exceptional labels and finite-time bounds

Let \(E_-\subset Q^\circ\) be the open set of points reached in finite positive time from the entry, and \(E_+\subset Q^\circ\) the open set of points reached in finite backward time from the exit. Up to face and side sets of measure zero, \(\Phi(u,w)=\phi_u i_-(w)\) is a smooth diffeomorphism from \(0<u<\tau_-(w)\) onto \(E_-\). Each orbit segment has a unique backward arrival at entry, and its transverse Jacobian comes from the nonzero entry flux. In these coordinates
\[
 \Phi^*\nu=du\wedge\omega,\qquad \Phi^*b=\omega .
\]
The first identity follows by contraction with \(\partial_u\) and fixed-time invariance, and the second follows by the kernel and its entry value. The backward flow tube has the same positive density for integration, with signed volume pullback \(-du\wedge\omega\) for positive backward duration. Truncating the incoming tube at time \(D>0\) yields volume \(\int_{B_L}\min(D,\tau_-)\,\omega\le 2T\pi L^2\). Therefore \(\omega(\tau_-=\infty)=0\), and reversing time gives \(\omega(\tau_+=\infty)=0\). This proves full-entry-measure exit and full-exit-measure arrival. The flow tubes based on the exceptional labels have zero three-volume by the same Jacobian and a countable union of finite-time truncations.

Set
\[
 K_\infty=\bigcap_{u\in\mathbb R}\phi_{-u}(Q),\qquad V_K=\int_{K_\infty}\nu .
\]
This is a compact full-flow-invariant set in the interior of \(Q\). The fixed side and end slabs place it in \((-\theta_0,\theta_0)\times B_{r_0}\). In the interior it is the set with neither a finite backward entry nor a finite forward exit. The through region is \(E_-\cap E_+\); its complement consists of \(K_\infty\) and the two one-sided regions of zero volume. Consequently
\[
 \int_{U_-}\tau_-\,\omega=\int_{U_+}\tau_+\,\omega
  =2T\pi L^2-V_K,\qquad
 \int_{U_-}(\tau_--2T)\,\omega=-V_K .
\]
The full face areas leave open a nonempty compact invariant set, even one of positive volume. A set of zero volume can also obstruct complete traversal.

The crude bad-entry-area estimate is \(\omega\{\tau_->D\}\le 2T\pi L^2/D\) for \(D>0\). For \(D\ge2T\), all the bad labels lie in \(B_{r_0}\). In the inner box \([-\theta_0,\theta_0]\times\overline B_{r_0}\), let \(\tau_{\rm in}\) be the elapsed time between its two faces. The outer slabs have known duration \(d_0=2(T-\theta_0)\) and preserve labels, so \(\tau_-=d_0+\tau_{\rm in}\) on the inner labels, including the infinity convention. The same volume formula on the inner box gives \(\int\tau_{\rm in}\,\omega=2\theta_0\pi r_0^2-V_K\), integrated over its finite exit domain. This yields
\[
 \omega\{\tau_->D\}\le\frac{2\theta_0\pi r_0^2-V_K}{D-2(T-\theta_0)}
      \le\frac{2\theta_0\pi r_0^2}{D-2(T-\theta_0)} .
\]
The same bound holds on exit labels by reversal or by \(F^*\omega=\omega\). For this fixed member, integrability gives \(D\,\omega\{\tau_->D\}\to0\) as \(D\to\infty\). These bounds estimate the area of late labels and leave their existence at each large finite time undetermined.

## Exact primitive and signed action balance

For the fixed physical primitive define \(f=a(X)\) and \(J(u,w)=\int_0^u f(\Phi(v,w))\,dv\). Cartan's formula gives \(\mathcal L_X a=df\). The fixed-time derivative of the tangential pullback is thus an exact differential in \(w\), and the \(du\) coefficient is \(f\circ\Phi\). In the entry flow tube the full formula is \(\Phi^*a=\eta+dJ\). Set \(S(w)=J(\tau_-(w),w)\) on \(U_-\). Pulling the formula back along \(u=\tau_-(w)\) gives
\[
 F^*\eta-\eta=dS=d\mathcal S,\qquad \mathcal S=S-2TI_0.
\]
The term from varying time is \(f(i_+(F(w)))\,d\tau_-=I_0\,d\tau_-\) in \(dS\). It is also the term from \(X\,d\tau_-\) in the pullback of the full terminal primitive. The relative action \(\mathcal S\) vanishes on the straight side family and equals the integral of \((a-I_0dt)(X)\) along each through orbit because its total displacement in \(t\) is \(2T\). The line integral specifies the additive constant on each component of \(U_-\). The fixed side determines the constant on its own component. [E34 endpoint action](RETURN_E34_TRANSIT_REPLAY_20261201.md)

Since \(a\wedge b=f\nu\), smoothness on the compact box and finite mean residence make \(S\) absolutely integrable. Change of variables on the through region and removal of the two zero-volume one-sided regions give
\[
 \int_Q a\wedge b=\int_{U_-} S\,\omega+\int_{K_\infty}a(X)\,\nu .
\]
The global signed cut integral equals that of \(\widehat A\) at the first crossing, and the full primitives agree off \(Q\), so \(\int_Q a\wedge b=I_0\,2T\pi L^2\). Since \(U_-\) has full area, the exact balance is
\[
 \int_{U_-}\mathcal S\,\omega=-\int_{K_\infty}a(X)\,\nu .
\]
On \(K_\infty\), measure invariance gives \(\int_{K_\infty}X(t)\,\nu=0\) by differentiating the integral of \(t\circ\phi_u\). Thus the trapped term can equally use \((a-I_0dt)(X)\). For finite-time truncations the omitted relative action is bounded by \(\max_Q|(a-I_0dt)(X)|\int_{\{D<\tau_-<\infty\}}\tau_-\,\omega\), which tends to zero for this smooth member. The signed scalar supplies no absolute bound on this prefactor, which depends on the actual field and primitive on the gate. When \(V_K=0\), the balance gives zero mean relative action and still allows exceptional orbits.

## Protected periodic germ and scope

The original tube \(T_b\) at \(b=(1/128)/4\) and its nested \(T_d\), \(d=(1/128)/8\), have their full four-dimensional primitive on open neighborhoods. Their angular projections lie apart from the entire comparator prism. In the original tube coordinates \((u,t_{\rm T},v,\phi)\) with \(\rho=1/128+v\), the primitive is \(s^2[(u-1)d\phi-vdt_{\rm T}]\), the cut trace at \(u=0\) is \(s^2dt_{\rm T}\wedge dv\), and for angular volume \(\rho\,dt_{\rm T}\wedge dv\wedge d\phi\) the positive direction is \((s^2/\rho)\partial_\phi\). The meridional disk of radius \(d\) has area \(\pi s^2d^2\), identity return after time \(2\pi\rho/s^2\) under that normalization, literal identified \(\phi\)-face germs and tangent side. The oriented core action is \(-2\pi s^2\). These periodic orbits occur on both the actual cut and the filled comparator outside \(Q\). Their common contribution cancels in the gate action balance. E39's second tube inside the small gate is prescribed on its separate member \(A''\). The exact jet and flow data inside the frozen gate of \(A'\) remain the missing inputs for an entire traversal test and a subsequent marked exit derivative measurement. The original marks, radial end and Cartesian cap primitives are those of E38. [E33 periodic replay](RETURN_E33_PERIODIC_REPLAY_20261201.md) · [E38 matched complement](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) · [E39 separate nested control](RETURN_E39_MATCHED_REPLAY_20261201.md#second-periodic-germ-inside-the-small-gate)
