# QAF-E77 · A linear certificate for a displaced comparison cut

1 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. Fixed analytical check under B23 at **acbb589e2087** with the R28–R30 working inputs. The [E77 freeze](REQUEST_R30_E77_20261201.md), blob **4268b43afcf1**, designates GPT-6.2 Sol/ultra. Exact serving settings are unavailable. Inputs are the [parallel E76 freeze](REQUEST_R30_E76_20261201.md) (**abecbb6bca52**), [E57](RETURN_E57_ONE_DISK_REPLAY_20261201.md) (**12152287c43a**), [E59](RETURN_E59_INLET_FACTORIZATION_20261201.md) (**80cc1450a497**), [E60](RETURN_E60_INVERSE_SLOT_REPLAY_20261201.md) (**1918b0113171**), [E61](RETURN_E61_SLICE_TRANSPORT_20261201.md) (**ab730d35c02b**), [E62](RETURN_E62_RADIAL_RAMP_20261201.md) (**753974f4caeb**), [E66](RETURN_E66_COMPARISON_CONTROLS_20261201.md) (**e4ce0f2f681f7**) and [E73](RETURN_E73_COMPARATOR_SELECTION_20261201.md) (**673c6a8d5d6c**).

Feasibility of the proposed strict linear inequalities is equivalent to a positive minimum against normalized nonnegative measure tuples with two radial boundary terms. A feasible function selects one graph on the same comparison ball with full first-box traversal and a bound on its mixed coefficient. The later inverse fits under the stated budget and automatically restores the Hopf flux of the fixed cut. A single point in the E66 half-turn plateau obstructs certification throughout any stipulated slab containing it.

## The level inequalities and the graph

Keep the fixed smooth oriented E38 exterior, original Cartesian mark and pole, both framed attachments and their cap germs, the rounded held set \(C\) and the comparison center \(J\). Take one smooth real E57 primitive \(B\) on its positive comparison ball. Use the E59 regular inlet with \(I=r^2/2\), \(I_0=s^2/2\), \(s=1/128\), \(z=(t,x,y)\), \(\omega=dx\wedge dy\), positive density \(dI\wedge\nu\), \(\nu=dt\wedge\omega\), and \(\lambda=I\,dt+\eta\), \(\eta=(x\,dy-y\,dx)/2\). Write the first box as \(Z=[t_0,t_1]\times\mathcal D\), with \(\mathcal D=[x_-,x_+]\times[y_-,y_+]\) strictly inside the later slot's physical transverse disk. Use a compact product \(\mathcal R=[I_-,I_+]\times Z\) with \(I_-<I_0<I_+\). The true free band contains an open neighborhood of this product. It is chosen to enclose the actual residual comparison mismatch at the cut and has full literal \(\lambda\) near the temporal and transverse walls at every tested radius. These are E59's strict time, side and cone clearances for the fixed physical coordinates. The later slot has disjoint time, real duration \(2T_*\) and inward \(I\)-width \(d_*\), all within the literal free region.

On this product write
\[
 \begin{aligned}
 dB&=dI\wedge p+b,& p&=p_t\,dt+p_x\,dx+p_y\,dy,\\
 b&=\rho\,dx\wedge dy+dt\wedge(b_{tx}\,dx+q\,dy),&
 \rho&=b_{xy},\quad q=b_{ty},\\
 V&=\rho\partial_I-p_y\partial_x+p_x\partial_y,&
 W&=q\partial_I-p_y\partial_t+p_t\partial_y,\quad L_\pm=Q\partial_I\pm W .
 \end{aligned}
\]
The scalar \(Q>0\) is fixed in this test. Let \(\mathcal F\) be the space of smooth real functions near the compact product that vanish on a neighborhood of the closed temporal and transverse walls, uniformly in \(I\). They are free on the radial end interiors. For \(K=K_0+f\), \(K_0=I-I_0\), \(f\in\mathcal F\), require
\[
 VK>0,\qquad L_+K>0,\qquad L_-K>0\quad\text{on }\mathcal R,
 \qquad -K(I_-,z)>0,\quad K(I_+,z)>0\quad\text{on }Z .
 \tag{1}
\]
The second and third inequalities give \(2Q K_I>0\) by addition. Consequently each \(z\) has a unique root \(I=I_g(z)\) strictly between the radial ends. The implicit function theorem gives a smooth graph with uniform clearance by compactness. It equals the physical cut \(I_0\) on a full relative collar of the temporal and transverse walls, including their corners.

For \(j_g(z)=(I_g(z),z)\), the trace is \(j_g^*dB=b+dI_g\wedge p\) at the graph. Since \((I_g)_z=-K_z/K_I\), its coefficients in the original \((t,x,y)\) labels are
\[
 \begin{aligned}
 \rho_g&=\rho+(I_g)_x p_y-(I_g)_y p_x=\frac{VK}{K_I}>0,\\
 q_g&=q+(I_g)_t p_y-(I_g)_y p_t=\frac{WK}{K_I},\qquad |q_g|<Q.
 \end{aligned}
 \tag{2}
\]
The coefficient bound is strict on the compact graph. The criterion asks for the inequalities throughout the product. The graph deductions use them only at its zero set, together with the monotonicity and end signs that select that zero set.

## Exact nonnegative-measure alternative with radial faces

Work in the real Banach space \(C(\mathcal R)^3\times C(Z)^2\) with the product uniform norm. Write the source tuple as
\[
 \mathbf a=(\rho,Q+q,Q-q,I_0-I_-,I_+-I_0)
\]
and the linear map as \(\mathcal L f=(Vf,L_+f,L_-f,-f|_{I_-},f|_{I_+})\). Let \(\mathcal M\) consist of nonnegative finite Borel measure tuples \((\mu_V,\mu_+,\mu_-,\sigma_-,\sigma_+)\), the first three on \(\mathcal R\) and the last two on \(Z\), of total mass one, such that for every \(\varphi\in\mathcal F\),
\[
 \int_{\mathcal R} V\varphi\,d\mu_V
 +\int_{\mathcal R} L_+\varphi\,d\mu_+
 +\int_{\mathcal R} L_-\varphi\,d\mu_-
 -\int_Z\varphi(I_-,z)\,d\sigma_-
 +\int_Z\varphi(I_+,z)\,d\sigma_+=0 .
 \tag{3}
\]
The sum of the vector-valued measures \(V\mu_V+L_+\mu_++L_-\mu_-\), extended by zero through the radial ends, has distributional divergence \((i_+)_*\sigma_+-(i_-)_*\sigma_-\) in the radial extension over the interior of \(Z\), where \(i_\pm(z)=(I_\pm,z)\). Equation (3) is relative to the temporal and transverse walls. It permits measures supported on any of the closed faces. For example, a directed segment of one of the tested fields from the upper radial face to the lower gives an obstruction with its travel-time measure and unit atoms at the two radial endpoints, followed by common normalization. Pairing against the source then gives zero because the decrease \(I_--I_+\) cancels the two prescribed radial gaps. Concatenated segments may also use different tested fields on different portions.

Define
\[
 \begin{aligned}
 \mathcal A(\mu,\sigma)={}&\int_{\mathcal R}\rho\,d\mu_V+\int_{\mathcal R}(Q+q)\,d\mu_++\int_{\mathcal R}(Q-q)\,d\mu_-\\
 &+(I_0-I_-)\sigma_-(Z)+(I_+-I_0)\sigma_+(Z).
 \end{aligned}
\]
Then (1) is feasible in \(\mathcal F\) if and only if
\[
                      \min_{\mathcal M}\mathcal A>0 .                 \tag{4}
\]
The minimum exists. This is a weak-* closed subset of the normalized nonnegative tuples on compact domains, and a Dirac mass in a first component at a temporal or transverse wall is admissible because every test and its derivatives vanish there. A feasible tuple of functions \(\mathbf a+\mathcal L f\) has a positive minimum across all five components. Pair it against (3) to prove (4). Conversely, if the affine range \(\mathbf a+\mathcal L\mathcal F\) misses the open cone of strictly positive tuples, Hahn–Banach separates them by a nonzero continuous functional bounded below on the positive cone and bounded above on the affine range. Translation along the affine range forces annihilation of \(\operatorname{im}\mathcal L\). Adding arbitrarily large multiples of any nonnegative tuple to the all-ones tuple proves positivity of the functional. Taking positive constant tuples tending to zero proves that its pairing with \(\mathbf a\) is at most zero. Riesz representation on each component and normalization now give (3) with \(\mathcal A\le0\). Applying the same separation after subtracting a scalar constant from each source component shows that the minimum in (4) is also the supremum of the uniform margins obtainable across the five inequalities. This is the product-space version of the separation in [E62](RETURN_E62_RADIAL_RAMP_20261201.md#exact-angular-gauge-freedom).

## Physical graph, inverse budget and flux

The graphs \(I=I_0+v(I_g-I_0)\), \(0\le v\le1\), stay uniformly inside the actual product and are fixed in collars of every first-box wall. Extend their vertical velocity by a smooth cutoff in \(I\) equal to one near this compact family, supported inside the available radial band. The velocity is \((I_g-I_0)\partial_I\) on the family, with support in the first box, away from \(C,J\) and the later slot. Its ambient flow \(\Phi_v\) preserves orientation and the \(z\) coordinates and carries the original physical cut to these graphs. The filled primitive \(\Phi_1^*B\) remains positive and smooth through the center, keeps the entire held set and all marked face and side germs, and has at the original marked cut exactly the trace in (2). The original E38 exterior and its attaching data still have their prescribed full germs.

Let \(L=y_+-y_-\), \(\ell=t_1-t_0\). The longitudinal coefficient \(\rho_g\) has a positive minimum on the compact box, so the first comparison trajectories traverse in finite physical time. The invariant straight side collar and backward finite passage give all labels at both faces. The closed trace implies that the absolute exit \(\gamma\) preserves \(\omega\), by restriction to the faces with the moving time term in the characteristic kernel. E61 applies to \((\rho_g,q_g)\) in the same physical rectangle even when the absolute exit has mixed folds. A sufficient strict budget is
\[
 L\int_{t_0}^{t_1}\|q_g(t,\cdot)\|_\infty\,dt <2T_*d_* .            \tag{5}
\]
In particular \(L\ell Q\le 2T_*d_*\) suffices because (2) is uniformly strict. Alternatively measure the E73 integrated spatial primitive on this graph or supply a directly controlled absolute inverse. The E61 support correction stays in the chosen physical rectangle, and a smooth majorant reparametrizes the strict signed length into the open later slot with \(-\min H<d_*\) and both end germs stationary. Use the E60 rising cutoff \(\chi(I)\) on the genuinely available inward width, identically one near and just outside the cut. The added primitive is \(\chi H\,dt\), with positive square coefficient \(1+\chi'H\) relative to \(2dI\wedge\nu\) in the literal slot. A smaller outward neighborhood uses the plateau. A compact outward taper would also require its corresponding upper-height bound. All actual supports are contained in the fixed physical inlet and slot with the radial and side margins from E59.

The pulled-back graph can have nonstandard cut flux before correction. Put \(\mathcal V_0=\pi^2s^4\), and let \(\Delta\) be the total cut flux of \(\Phi_1^*B\) minus \(\mathcal V_0\). Define \(h\) on the slab by \((dB)^2=2h\,dI\wedge\nu\), so \(h>0\). Relative Stokes for the straight graph isotopy gives
\[
 \Delta=2\int_Z\int_{I_0}^{I_g(z)}h(I,z)\,dI\,\nu .
 \tag{6}
\]
There is no sign or vanishing requirement on this signed integral. Let \(\alpha=j_g^*B\), and let \(\Gamma_w\) be the first-box characteristic from incoming label \(w\). Its side-zero action is \(S_g(w)=\int_{\Gamma_w}\alpha-I_0\ell\), with \(dS_g=\gamma^*\eta-\eta\). In flight coordinates the trace is exactly \(\omega\), so integration along the marked flights gives \(\int_Z\alpha\wedge d\alpha=\int_{\mathcal D}\int_{\Gamma_w}\alpha\,\omega(w)\). Outside this box the graph cut equals the E38 primitive, whose total flux is \(\mathcal V_0\;\), and the first box of E38 is literal standard. Hence
\[
                  \Delta=\int_{\mathcal D}S_g\,\omega .             \tag{7}
\]
Centering \(\eta\) at a transverse point changes \(S_g\) by a coboundary of \(\gamma\) and leaves (7) unchanged.

The later absolute inverse has normalized action \(S_{\mathrm{inv}}=-S_g\circ\gamma^{-1}\), since its action differential agrees and both sides vanish on the fixed collar. With \(\iota_{X_H}\omega=d_WH\), on the cut its flight field is \(\partial_t+X_H\). The change in flux from the slot addition is \(2\int H\,dt\wedge\omega\) by integration by parts and compact support. This is also \(\int S_{\mathrm{inv}}\omega\): the action density along the slot is \(H+\eta(X_H)\), the transverse flow preserves \(\omega\), and \(\eta(X_H)\omega=H\omega-d_W(H\eta)\). Thus the flux change is exactly \(-\Delta\). The first action and its inverse also cancel pointwise in absolute labels, \(S_g+S_{\mathrm{inv}}\circ\gamma=0\). No separate graph calibration is needed for this route after the inverse has been realized. The slot budget applies to the actual generator and already constrains any flux the generator can cancel.

The first and later boxes have full literal flat face and side primitives \(I\,dt+\eta\). The flow through their union and the connector has identity absolute exit, retains literal side and end collars, and can have different characteristic elapsed time in the interior. E60's boundary-relative flow charts then compare the tangential traces in the original mark, followed by its positive normal comparison on a smaller band and relative exact primitive gauge. The matched complement, \(C,J\), original pole and both attachments are fixed by the confined supports. The original curved box already equals the native primitive on its entire band. Its lower and upper face restrictions are \(\eta-I_0\,da_b\) and \(\eta+I_0\,da_b\), respectively. The argument requires passage only in the first comparison box and correction slot. [E60 full relative collar](RETURN_E60_INVERSE_SLOT_REPLAY_20261201.md#strict-width-and-the-relative-comparison)

## Standard and half-turn tests

For the literal standard primitive throughout the test slab, \(p=dt\), \(b=\omega\), \(V=\partial_I\) and \(W=\partial_y\). For \(f=0\) the five components of the tested tuple are the positive constants \(1,Q,Q,I_0-I_-,I_+-I_0\). The selected graph is the original physical cut and the exit is the identity. The same check applies on any wholly literal test cylinder of a genuine comparison, at the scope of those tested labels.

Take the actual E66 rotated comparison on a literal pocket of an E57 ball. At any point of the half-turn plateau in the stipulated slab, \(dB=-d\lambda\). Thus \(p=-dt\), \(b=-\omega\), \(V=-\partial_I\), \(W=-\partial_y\), and \(L_\pm=Q\partial_I\mp\partial_y\). Directly, \(L_+K,L_-K>0\) force \(K_I>0\), whereas \(VK>0\) forces \(K_I<0\). For the dual witness put one Dirac mass at that point in each of the three slab components with weights proportional to \((2Q,1,1)\), and no radial masses. The weighted sum of the tested vectors is zero, and the weighted source is \(2Q(-1)+Q+Q=0\) before normalization. The comparison still has positive ambient square and the stipulated E57 germs and flux because the E66 rotation is allowed on that pocket. This witness concerns (1) throughout a slab containing the point. A graph whose track avoids the plateau can have positive speed there under its own graph-level estimate, and the witness gives no conclusion for the unmeasured labels outside this pocket. [E66 exact-volume rotation](RETURN_E66_COMPARISON_CONTROLS_20261201.md#exact-volume-rotation-and-the-half-turn) · [Parallel graph test](REQUEST_R30_E76_20261201.md)

On the original selected comparator the time and side collars give only the literal coefficients there. To apply (4) at a slot-compatible \(Q\) one needs the coefficients \(p_t,p_x,p_y,\rho,q\) across the actual slab or a positive pairing test against its relative mixed measures, including possible radial-wall contributions. A concrete smooth \(f\) with strict margins would supply the same certificate directly. E57 does not evaluate these inputs in the residual portion. The weaker problem of testing one graph, and any decision to change the certified slab or comparison, remains with B23. E40 and E41 keep the [sole register's](../REGISTER.md) full-trace and compact-carrier prerequisites.
