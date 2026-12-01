# QAF-E84 · Signed side-flight budgets and the directed output area

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E84 under B23 at **1580627342c6** with R33 working inputs. The [R34 freeze](REQUEST_R34_E83_E84_20261201.md), blob **bba3a7bff8c5**, designates gpt-6.2-sol/ultra. Exact serving variant and effort are unavailable. The principal inputs are [E81](RETURN_E81_SIDE_SWEEP_20261201.md) **45f9f6168d84**, [E82](RETURN_E82_NATIVE_AND_SIDE_INPUTS_20261201.md) **0c4b07f52761**, [E57](RETURN_E57_ONE_DISK_REPLAY_20261201.md) **12152287c43a**, [E59](RETURN_E59_INLET_FACTORIZATION_20261201.md) **80cc1450a497**, [E66](RETURN_E66_COMPARISON_CONTROLS_20261201.md) **e4ce0f2f681f7**, and [E76](RETURN_E76_DISPLACED_FIRST_BOX_20261201.md) **5f4646534062**.

Strict signed radial integrals give a full compact side return under positive \(p_t\), and an independent terminal derivative test gives an oriented output graph. The inverse cost is bounded by the output height times the original physical time span of the mismatch. For each fixed \(x\), the outgoing arc encloses zero **directed** area against the flat marked line. In the \(p_y=0\) case the outgoing height is exactly the original flat mixed column integral. None of the needed whole-residual numerical or sign bounds is recorded for the frozen comparison.

## Physical side flow and signed clearances

Keep the E38 native member on the oriented smooth twice-punctured minus Miller–Schupp specimen with the original pole, positive \(q\)-mark, both framed attachments and cap germs and entire rounded held set \(C\). Use one actual E57 comparison \(B=B_U\) with its Cartesian center \(J\), and the E59 first box and later slot, strictly before the original curved lower face. Put \(I=r^2/2,\ s=1/128,\ I_0=s^2/2,\ W=x+iy,\ \omega=dx\wedge dy,\ \eta=(x\,dy-y\,dx)/2\). The literal primitive is \(\lambda=I\,dt+\eta\), and the positive frame is \(dI\wedge dt\wedge\omega\). Choose the true E81 slab
\[
 \mathcal P=[I_-,I_{\rm hi}]\times[t_0,t_1]\times[x_-,x_+]\times[a,b],
 \qquad I_-<I_0<I_{\rm hi},\qquad \ell=b-a>0 .
\]
Both \(y=a,b\) have open literal rim neighborhoods through the tested radial band, with space for the lower retiming and upper radial taper. The angular lift of the residual disk, including \(W(r,n)=(r/s)W(s,n)\), is strictly inside the prescribed free region and the supported transverse rectangle lies inside the later slot. The time and outer transverse walls have their four-dimensional literal germs. Positive radial widths mean \(d_{\rm g}^-=I_0-I_-\) and \(d_{\rm g}^+=I_{\rm hi}-I_0\), not widths in \(r\). Compact containment includes the strict coordinate margin \(2I>|W|^2\) and clearance from the entire \(C,J\). [E81 actual side setup](RETURN_E81_SIDE_SWEEP_20261201.md#hamiltonian-side-flow-and-the-core-trace) · [E59 physical widths](RETURN_E59_INLET_FACTORIZATION_20261201.md#placement-and-complete-closed-germs)

Let \(dB=dI\wedge p+b_{\rm ang}\), \(p=p_tdt+p_xdx+p_ydy\), and set \(q=(b_{\rm ang})_{ty},\ \rho=(b_{\rm ang})_{xy}\). With \(h=p_t\rho-p_xq+p_y(b_{\rm ang})_{tx}>0\), the E81 field specified by \(\iota_ZdB=-dx\) obeys
\[
 Zx=0,\qquad
 \frac{dI}{d\upsilon}=\frac qh,\quad
 \frac{dt}{d\upsilon}=-\frac{p_y}{h},\quad
 \frac{dy}{d\upsilon}=\frac{p_t}{h}
\]
in elapsed physical \(Z\)-time \(\upsilon\). Assume \(p_t>0\) on \(\mathcal P\). Parametrizing the same orbits by increasing \(y\), put \(f=q/p_t,\ g=-p_y/p_t\). Starting at \((I,t,x,y)=(I_0,T,x,a)\), one has
\[
 I_y=f,\qquad t_y=g,\qquad \upsilon_y=h/p_t .
\]
For each \(y\) take the supremum over the physical \((I,t,x)\) section of \(\mathcal P\), and define
\[
 B_\pm(y)=\int_a^y\sup [\pm f]_+\,dy',\qquad
 G_\pm(y)=\int_a^y\sup [\pm g]_+\,dy'.
\]
Before any possible escape,
\[
 -B_-(y)\le I(y)-I_0\le B_+(y),\qquad
 -G_-(y)\le t(y)-T\le G_+(y).
\]
Strict \(B_-(b)<d_{\rm g}^-\) and \(B_+(b)<d_{\rm g}^+\) prevent a first escape on either radial face, leaving explicit spare margins. The time-face collars are invariant by uniqueness and the exterior transverse coordinate \(x\) is exactly fixed. The terminal \(t\)-drift estimates use the physical angular \(t\), not an adjustable time in the later slot. Compact smooth continuation in \(y\) therefore gives the entire launch rectangle at the upper \(y=b\), in physical times
\[
 0<\int_a^b\inf(h/p_t)\,dy
       \ \le\ \tau(T,x)\ \le\ \int_a^b\sup(h/p_t)\,dy<\infty .
\]
The output points and the full sweep are strictly in the real two-sided radial band. Every straight radial segment from a hit to \(I_0\) stays inside that band when \(t,x\) are fixed in the upper literal rim, as required for the radial taper there. A negative side speed or a turn would call for a different finite-time certificate, as in E82. [E81 field](RETURN_E81_SIDE_SWEEP_20261201.md#hamiltonian-side-flow-and-the-core-trace) · [E82 side return](RETURN_E82_NATIVE_AND_SIDE_INPUTS_20261201.md#the-e81-side-flight-on-the-comparison)

## Terminal orientation and inverse support

Denote the upper point by \((I_{\rm hit}(T,x),T_+(T,x),x,b)\). At each fixed \(x\) the first-variation matrix \(M(y)\) of the \((I,t)\) ODE satisfies
\[
 M(a)=\mathbf 1,\qquad M'=D_{(I,t)}(f,g)\big|_{\gamma(T,x,y)}\,M,\qquad
 (\partial_T I,\partial_T t)^{\mathsf T}=M(y)e_t .
\]
The physical oriented graph condition is \(\partial_T T_+=(M(b))_{tt}>0\) uniformly, measured in the original time labels. To give a dimensionally consistent scalar test take any fixed positive scales \(c_I,c_t\) with units of \(I,t\), set \(S=\operatorname{diag}(1/c_I,1/c_t)\), and use the Euclidean operator norm of the scaled Jacobian. If
\[
 \int_a^b \sup\bigl\|S D_{(I,t)}(f,g) S^{-1}\bigr\|\,dy<\log 2 ,
\]
then \(\|S(M(b)-\mathbf1)S^{-1}\|<1\). The diagonal \(tt\) entry is unchanged by this scaling, so the true marked derivative is positive. The Jacobian is in \((I,t)\) with \(x,y\) fixed and the integral is dimensionless. This simple sufficient test also implies positive intermediate \(t\)-derivative. Direct validated enclosures of the terminal \(tt\) entry may replace it and allow intermediate folds. An upper side return alone only gives an embedded arc at each \(x\), with no mandated sign of its physical \(t\)-projection.

Assume the terminal sign. Then \(T_+(\cdot,x)\) is an increasing diffeomorphism of \([t_0,t_1]\), identity near its endpoints. Write \(k(t,x)=T_+(\cdot,x)^{-1}(t)\) and \(F(t,x)=I_{\rm hit}(k(t,x),x)-I_0\). Let \(\mathcal T_U\) be a closed time interval containing the projection of the original residual \(U\) in the physical \(t\)-mark, and let \(l_U=|\mathcal T_U|\). This projection is valid at every tested radius, since angular lifting keeps \(t\) fixed. Every \(T\) outside the projected closed residual has the entire flat \(y\)-line in the literal primitive at \(I_0\), so the side flight is straight and its upper hit is \((I_0,T,x,b)\). Increasing \(T_+\) fixes the two endpoints of the enclosing interval by continuity if they are endpoints of the projection, and identically elsewhere. Thus labels in the enclosing interval map into it, and \(\operatorname{supp}F\) lies in its physical \(t\)-extent, without adding a drift penalty. Labels outside the residual range of \(x\) are also standard on a common collar of the enclosing rectangle. Strict margins keep the supported part away from all held boundary faces. [E57 full matching off \(U\)](RETURN_E57_ONE_DISK_REPLAY_20261201.md) · [E81 graph and marks](RETURN_E81_SIDE_SWEEP_20261201.md#two-literal-rims-and-a-signed-bound-in-the-original-labels)

Use E81's retimed lower literal rim, side-swept core, and upper rim with \(I=I_0+\chi(y)F(t,x)\) in physical \(t\). Here \(\chi\) decreases from one to zero inside that literal rim. In the common cut parameters the core has positive slice coefficient and zero \(ty\)-coefficient. On the upper taper the only nonzero \(ty\)-coefficient is \(-\chi'F\). Its integrated column primitive is \(Q=F(1-\chi)\) there and zero before it, with \(Q_+=F\). The E61 normalized primitive \(P=Q-\vartheta Q_+\), \(0\le\vartheta\le1\), obeys \(|P|\le |F|\). Thus the absolute inverse of the **whole** first box costs in integrated negative height, to arbitrarily small overhead,
\[
 \int_{t_0}^{t_1}\sup_x |F(t,x)|\,dt
     \ \le\ l_U\|F\|_\infty
     \ \le\ l_U\max\{B_-(b),B_+(b)\}.
\]
The rate units are \(I\) and its time integrated units are \(I\,t\), the units of \(2T_*d_*\) for the later slot. A strict inequality against this budget allows E61's support correction inside the same rectangle and a smooth schedule with stationary time ends. This route uses the E81 true compact isotopy and complete standard exterior marking, and permits an interior folded membrane or a folded longitudinal exit mixed projection. It still requires an oriented *upper side* graph for the taper shown here. The full E60 inverse cancels whatever cut flux defect the completed comparison cut has by E76, with the later slot kept literal and independent. The marked curved faces keep \(\eta-I_0\,da_b\) and \(\eta+I_0\,da_b\). [E81 relative isotopy](RETURN_E81_SIDE_SWEEP_20261201.md#relative-isotopy-of-the-folded-closed-piece) · [E61 support and signs](RETURN_E61_SLICE_TRANSPORT_20261201.md#signed-cost-physical-slot-and-first-missing-input) · [E76 flux](RETURN_E76_DISPLACED_FIRST_BOX_20261201.md#absolute-inverse-and-the-flux-it-corrects)

## Exact directed area and elapsed-time relation

Let \(A_{\rm side}(T,x)=\int_{\gamma(T,x)}B\) for the side flight \(a\to b\) in positive \(Z\)-time. Since \(\iota_ZdB=-dx\),
\(\mathcal L_ZB=d(B(Z)-x)\). For the variable-time return map the extra endpoint term is \(B(Z)_{\rm hit}\,d\tau\). Integrating the Lie derivative at fixed time and then differentiating the variable upper limit gives the exact one-form identity
\[
 \Psi^*B-i^*B=dA_{\rm side}-\tau\,dx
\]
on the launch rectangle, where \(i\) is lower entry and \(\Psi\) is upper hit. The literal upper and lower restrictions to labels are \(I_{\rm hit}\,dT_+-b\,dx/2\) and \(I_0\,dT-a\,dx/2\), respectively. With the normalization
\[
 \mathcal A=A_{\rm side}-x\ell/2-I_0(T_+-T)
\]
one obtains
\[
 d\mathcal A=(I_{\rm hit}-I_0)\,dT_++(\tau-\ell)\,dx .
\]
For example the lower normalization uses \(B(\partial_y)=x/2\) on a straight side flight. On the two literal time collars the whole normalized function vanishes. At each fixed \(x\) this implies
\[
 \int_{t_0}^{t_1}(I_{\rm hit}(T,x)-I_0)\,\partial_T T_+(T,x)\,dT=0.
\]
It is the directed area against the flat oriented time arc, including when the outgoing arc has a fold. When \(T_+\) is an oriented graph it gives \(\int_{t_0}^{t_1}F(t,x)\,dt=0\). In outgoing coordinates the identity further gives
\(\partial_x F=\partial_t\widehat\tau\) for \(\widehat\tau(t,x)=\tau(k(t,x),x)\), by exactness. Zero directed area gives no bound for the height or terminal projection derivative. The identity itself only needs a smooth full side return with literal rims, without monotone \(y\) or \(t\) in the core.

## The physical-time graph when \(p_y=0\)

If \(p_y=0\) throughout the tested true slab, \(t=T\) along each side flight. The core is a single physical graph \(I=I_0+D(t,x,y)\) with \(D|_{y=a}=0\), \(D_y=q/p_t\) on it, and no lower retiming. Pullback gives
\[
 (b_D)_{ty}=q+D_tp_y-D_yp_t=0,\qquad
 (b_D)_{xy}=\rho+D_xp_y-D_yp_x=\frac{h}{p_t}>0 .
\]
This positive slice coefficient also equals \(d\upsilon/dy\) along the side flow. In the upper literal taper, where \(D=\chi(y)F\), the \(ty\)-coefficient is \(-\chi'F\) with the same sign as above. There is a second exact identity on the physical graph. Closedness gives \(\partial_I q=\partial_t p_y-\partial_y p_t=-\partial_y p_t\). For fixed \(t,x\), let \(M(y)=\int_{I_0}^{I_0+D(t,x,y)}p_t(I,t,x,y)\,dI\), a signed integral. Differentiating gives
\[
 M'=-q(I_0+D,t,x,y)+q(I_0,t,x,y)+p_t(I_0+D,t,x,y)D_y
    =q(I_0,t,x,y).
\]
The test uses \(p_y\equiv0\) on a neighborhood of the swept strip between \(I_0\) and the graph, as in the full-slab assumption. The upper literal germ has \(p_t=1\), so
\[
 F(t,x)=\int_a^b q(I_0,t,x,y)\,dy .
\]
In the original cut coordinates this is also \(\partial_t\int_a^b B_y(I_0,t,x,y)\,dy\), since \(q=\partial_t B_y-\partial_y B_t\) and \(B_t=I_0\) at both rims. The directed zero area follows again from the literal time collars. A specified full-slab \(p_y=0\) is a strong hypothesis on one ball. The E57 four-dimensional positivity and held data do not impose it. [E76 graph coefficients](RETURN_E76_DISPLACED_FIRST_BOX_20261201.md#trace-of-the-displaced-graph-and-ambient-pullback)

As a control, in a literal rectangular label cylinder of an E57 comparison separated from a smaller residual disk, choose compact real time, \(x\)- and \(y\)-profiles \(u(t),v(x),w(y)\), with \(\int w\ne0\), and add
\(\varepsilon\,\chi_0(I)u(t)v(x)w(y)\,dy\).
Here \(\chi_0=1\) on a fixed two-sided plateau and the whole support lies in that nominal free region with a compact buffer. This changes the comparison only on the stated cylinder. The ambient half-square changes there to \(1+\varepsilon\chi_0uv'w\), which stays positive for small \(|\varepsilon|\). The perturbation \(\alpha_{\rm p}\) on the cut has \(\alpha_{\rm p}\wedge\omega=0=\alpha_{\rm p}\wedge d\alpha_{\rm p}\), so the whole-cut flux stays \(V\) by integration by parts. The side sweep remains in the plateau for small \(|\varepsilon|\), since
\[
 D=\varepsilon u'(t)v(x)\int_a^y w,\qquad
 F=\varepsilon u'(t)v(x)\int_a^b w,\qquad
 \tau=\ell+\varepsilon u(t)v'(x)\int_a^b w .
\]
This verifies both signs of the output height, the elapsed-time relation, positive oriented upper return and a budget \(O(|\varepsilon|)\) on the separated cylinder. As a second check, the existing E66 folded pulse on its radially constant plateau is of the form \(\lambda+Hdt\), with \(q=-H_y\), \(D=-H\), \(F=0\), and \(\tau=\ell\). The swept graph removes that pulse there despite the original flat exit fold, provided the swept depth lies in the plateau, which holds for the small-amplitude choices. Neither control measures the smaller residual labels. [E66 separated controls](RETURN_E66_COMPARISON_CONTROLS_20261201.md#a-folded-exit-with-a-controlled-absolute-inverse)

**Disposition.** The signed excursion, time and output bounds and directed-area identities are valid on the stated same-ball class. The frozen E57 ball supplies exact side germs, but no full-residual test of positive \(p_t\), both radial integrals, upper orientation or final inverse cost has been evaluated. E40 and E41 retain their full-data gates.
