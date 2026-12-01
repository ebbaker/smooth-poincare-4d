# B44-E3 · Independent replay of the closed lower annulus

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. GPT-6.2 Sol/ultra was requested for this bounded analytic replay. Actual serving variant and effort unavailable. Working base 455500f61110. SHA-256 prefixes bb3401424b09 for the frozen request, b6facd54cd9f for the B44 decision, d9b32d8f9c3d for B43, 45bb2a172600 for the original pulses, cf0c14554c8e for the rounded exits and fee457d43d58 for the E1 geometry replay. [Request](../research-progress/handoffs/REQUEST_LOWER_ANNULUS_20261130.md) · [B44 decision](../brainstorm/notes/B44_LOWER_ANNULUS_20261130.md) · [E1 clearance](LOWER_ANNULUS_CLEARANCE_20261130.md)

On the fixed B43 ball, an arbitrarily small smooth outward edit meets every old rational orbit of the closed lower annulus. An explicit edit changes height in both directions in the interior and leaves a negative suspended probability on each boundary circle. A second outward edit makes both boundary-circle means positive while keeping the complete annular area numerator strictly negative. The annular-area obstruction extends to every admitted smooth first-gap edit on a sufficiently short cleared slab that preserves both boundary circles throughout the insertion. A separate periodic probability below the frozen support works for all admitted edits in the product, including ones crossing the inner annulus edges. The three B43 positive closures and the negative marked section-disk closure also occur on both displayed balls.

## Physical collar and old rational footprints

Use the same oriented smooth Riemannian punctured homotopy sphere, pole and signed compact-frame coefficient in \(\Lambda_p^-\), exact self-dual \(\Omega=d\alpha\), cap, line and attaching collar. The fixed B43 compact side is a parametrized smooth ball containing the smooth spanning disk \(\Delta\) and complete twisted zero circle \(Z\). On the exact tube double cover put \(f=\rho^2/2-z_{\rm ax}^2,\ h=z_{\rm ax}\rho^2\), \(\phi=\arg(x_1+ix_2)\), \(a=P/\ell,\ P=\int_Z\alpha>0\), and
\[
 b=e-t,\qquad \alpha_0=(a-f)\,dt-h\,d\phi,\qquad
 (t,\phi,h,f)\longmapsto(t+\ell,-\phi,-h,f),\quad t\bmod2\ell.
\]
Here \(t,\phi,h\) are physical graph coordinates and increasing \(b\) is forward on the selected positive face. The tube representative differs from the ambient primitive by an exact differential, since the derivatives and core periods agree. [Taubes, §1, (1.1)–(1.3)](https://arxiv.org/pdf/math/9901142#page=2) · [B43 primitive and geometry](../notes/TWO_GUARD_SUPPORT_20261130.md#support-and-signed-clearance)

Let \(u=\inf J_R^+\) for the larger old exact radius-\(R\) interval and \(v=\min\operatorname{pr}_h\operatorname{supp}\theta\) for the old radius-\(R\) angular cutoff on the positive sheet. Its closed support is compact in \(J_R^+\), and \(\theta=1\) on \(J_R\), the first open enlargement. Hence \(0<u<v\le\inf J_R\). The closure of \(J_R^+\) lies in the same exact collar germ, and smoothness from the side \(h<v\) gives all jets of \(\theta\) zero at \(h=v\). Both endpoints therefore have the old scalar pulse and regular round gap geometry. The B43 late support starts strictly above \(v\). All three first-gap rounded slabs are compactly inside the gap. Select a compact positive-length time slab \(J=[b_a,b_e]\) after their last exit and the base translate of the B43 choice, and strictly before the second pulse. On a slightly larger compact height band the entire angle product is the old round graph \(F_R\), with positive vertical outward conormal. The positive tail has a signed collar by the checked compact separation from other sheets and the protected marks. Use a conservative signed half-width \(c>0\), with vertical flow equal to translation on \(|l|\le c/2\). The companion copy is at negative height on the next visit. [Two old enlargements and exact field](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md#the-embedded-boundary) · [Geometry and material inlets](LOWER_ANNULUS_CLEARANCE_20261130.md)

Write \(\zeta=z_{\rm ax}/R\) on this radius-\(R\) band, so \(h=R^3\zeta(1-\zeta^2)\), \(F_R=\tfrac12R^2(1-3\zeta^2)\) and \(0<\zeta<7/50\). Before editing, each of the two pulses is \(F_R(h)+(\epsilon_B+3\lambda)B_{\rm time}(t)(1+h/L^3)\). The non-retraced shift and both subsequent kicks have backward material support in the \(L\) region. At each pure retrace the actual moving label follows \(P_s\Phi_A^{w(s)}\xi\) or its mate, starting at the actual inlet, with \(w\) zero at both ends. The lift homotopy occurs in \(h,\rho>0\), and the retrace's primitive terms cancel by the opposite traversals and restoration of the endpoint. Thus the unedited section return has constant height and real angular increment \(2\pi r(h)\), with
\[
 r(h)=-\frac{13n}{4}\frac{\zeta}{1-3\zeta^2}
             +\frac{(\epsilon_B+3\lambda)I_B}{2\pi L^3},\qquad
 A_0(h)=-2P+\ell R^2\frac{1+3\zeta^4}{1-3\zeta^2}
                   +\epsilon_B I_B+3\lambda I_B.
\]
The pulse integral over both visits is \(I_B=3\ell/8\). The affine scalar height term cancels from \(F-hF_h\) and leaves the displayed constant. With \(\ell R^2\le P/2,\ \epsilon_B I_B\le P/16,\ 4\lambda I_B\le P/16\) and \((1+3\zeta^4)/(1-3\zeta^2)<16/15\), one gets \(A_0<-1303P/960\) on the entire closed interval. The twist \(r\) is strictly decreasing. At \(r(h)=m/q\) in lowest terms, each old section phase first returns after \(q\) pairs and had raw action \(qA_0(h)\). Odd visits cannot be earlier returns because entrance heights are positive and the deck map reverses height. The earlier incidence requirement for a pulled-back phase set \(C_h\) is \(\bigcup_{j=0}^{q-1}(C_h-2\pi j m/q)=S^1\), including any rational endpoint. A displacement positive at all phases on an interior time slice has \(C_h=S^1\). [Original pulse and physical lift](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md#passage-and-return-in-physical-coordinates) · [B43 lower returns](../notes/TWO_GUARD_SUPPORT_20261130.md#the-least-mean-on-the-whole-boundary)

## Complete primitive and invariant area

Write \(z=(h,\phi)\) on the positive section \(A=[u,v]\times S^1\). Let \(U\) be the old transport from that section to the slab inlet and \(W\) the old transport from that inlet to the next positive section after two visits, including the old round slab. Both are height-dependent angular translations, with height-dependent raw actions \(L_-(h),L_+(h)\) and \(L_-+L_+=A_0\). Their physical paths can include earlier excursions. Put
\[
 D_b(h,\vartheta)=(h,\vartheta+(b-b_a)F_R'(h)),\qquad
 \beta=-h\,d\vartheta,\qquad
 \Lambda(b,h)=(b-b_a)(F_R(h)-a-hF_R'(h)).
\]
Pulling back the unedited slab primitive gives \(\beta+d\Lambda\) as a one-form on the whole strip. For an arbitrary smooth added graph \(G\) supported inside \(J\), put \(\mathcal H_b=G(b,D_b(\,\cdot\,))\). The pullback of the added primitive is \(+\mathcal H_b\,db\), and the material ODE is \(\dot\vartheta=(\mathcal H_b)_h,\ \dot h=-(\mathcal H_b)_\vartheta\), with area form \(\omega=d\vartheta\wedge dh\) and area measure \(d\sigma=|\omega|\). The graph orientation follows from \(d\alpha_0=dt\wedge df+d\phi\wedge dh\). If both boundary circles are invariant throughout the insertion, the material flow \(\Psi_b\) preserves the closed annulus and its transverse area.

For \(x=Uz\) and \(h'=\operatorname{pr}_h\Psi_{b_e}x\), the complete formulas are
\[
 \begin{split}
 \mathcal R_G&=W\Psi_{b_e}U,\\
 A_G(z)&=L_-(h)+I_G(x)+L_+(h'),\\
 I_G(x)&=\int_{b_a}^{b_e}
   [\mathcal H_b-h(\mathcal H_b)_h](\Psi_b x)\,db .
 \end{split}
\]
The exit in physical angle is \(D_{b_e}\Psi_{b_e}x\). The slab integral contains \(\Lambda(b_e,h')-\Lambda(b_a,h)=\Lambda(b_e,h')\), which is already included in \(L_+(h')\). Adding it again, or taking the old suffix at height \(h\) before integration, would give an incorrect open action.

Area invariance under \(U\) and \(\Psi_b\) removes the transport from the area integral. With \(\overline{\mathcal H}_b(h)=(2\pi)^{-1}\int_{S^1}\mathcal H_b(h,\vartheta)\,d\vartheta\), integration by parts gives
\[
 \frac{1}{2\pi}\int_A(A_G-A_0)\,d\sigma
 =\int_{b_a}^{b_e}
 \left[2\int_u^v\overline{\mathcal H}_b(h)\,dh
       -v\overline{\mathcal H}_b(v)+u\overline{\mathcal H}_b(u)\right]db .
\]
If \(D=|J|\), the modulus per unit section area is at most
\[
 \left(2+\frac{u+v}{v-u}\right)D\|G\|_\infty .
\]
First clear the signed width \(c\), then shorten \(J\) so the last expression at \(\|G\|_\infty=c/2\) is below \(P/4\). The same width remains valid on the shortened slab. Every admitted \(G\) of norm \(<c/2\) preserving the two circles throughout the insertion has average raw numerator per unit area \(<-1063P/960\), independently of spatial derivatives. The deck graph on the next gap misses the whole positive return. Area invariance is essential because the interior generally changes height.

With outward Riemannian volume \(\nu\) and \(\iota_K\nu=\Omega|_{\partial V}\), physical time along each compact graph piece is \(J_F\,db\), where
\[
 J_F=
 \frac{\sqrt{D_N+F_t^2+F_\phi^2/\rho^2+\rho^2D_NF_h^2}}{D_N},
 \qquad D_N=\rho^2+4z_{\rm ax}^2.
\]
The actual graph values of the metric variables and both complete passages give a continuous finite positive roof \(T_G(z)\) over the closed annulus. Suspend the transverse area by integrating elapsed physical time up to \(T_G(z)\) on each visit and normalizing by \(\int_A T_G\,d\sigma>0\). Invariance follows by integrating a flow derivative and using \(\mathcal R_G\)-invariance of \(d\sigma\) at the two roof endpoints. The resulting probability has mean \(\int_A A_G\,d\sigma/\int_A T_G\,d\sigma<0\). A gauge contributes a coboundary whose area integral vanishes. Its strict sign bounds the least mean on the entire smooth boundary from above. The estimate gives no graph-independent physical clock bound. [Physical graph clock](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#passage-dwell-and-raw-action-on-a-slab) · [Outward criterion](../notes/ENCLOSING_BALL_AND_ACTION_20261129.md) · [McDuff, Theorem 5.2 and Note 5.3](https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf#page=18)

## A periodic probability below the physical support

Write \(E^+\supset[u,v]\) for the frozen open height interval of the enlarged first-gap product. By the explicit closure clause for the original larger exact enlargement, \(\overline{E^+}\) can be chosen in the common all-base, all-angle germ about \([u,v]\). Set \(u_+=\inf E^+\). A nonempty open interval of positive heights immediately below \(u_+\) still lies in this germ, with \(\theta=0\) for all angles and base times and with round latitudes below \(7/50\). The old displacement field and both scalar pulses there give the same \(r\) and \(A_0\). The footprint estimate at the joint alone would give no such full product. The B43 lower interval is the one identified from \(J_R^+\) and the cutoff support, so it can be strictly contained in a larger scalar component. Geometry at the actual rounded attachment gives no further full-angle interval by this check. [Original closure clause](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md#the-embedded-boundary) · [Round sheet and attachment](LOWER_ANNULUS_CLEARANCE_20261130.md#the-two-endpoints)

Choose a rational \(m/q\) in the strictly decreasing image of the additional interval. Follow one old periodic orbit at its associated height. The \(L\) insertions are excluded by material supports, and every earlier pure retrace restores its entrance height and lift before the new slab, whatever its earlier height projection. At the edit times it lies below the whole positive support, while its second positive visit misses the negative-height deck copy and the higher B43 edit. A neighborhood of the entire trajectory agrees physically for every admitted edit confined to the frozen product. The action \(qA_0(h)\), complete elapsed time \(T_\gamma\) and first-period lift \((-2q\ell,2\pi m)\) are common. Thus the least whole-boundary mean is \( \le qA_0(h)/T_\gamma<-1303qP/(960T_\gamma)\) without assuming annular invariance or the duration-width bound. This exterior witness provides no inside-annulus sign. The suspension calculation supplies that additional sign for the tested inner family.

## The two test profiles and the boundary tori

Take a nonnegative smooth time bump \(w\) of unit integral, supported in the interior of the shortened slab. Let \(\mathcal H_b=w(b)H\) with \(H=S(h)+B(h)\cos\vartheta\), \(S=d(h-h_c)\) on \([u,v]\), and \(0<h_c<u\). Taper \(S\) smoothly and nonnegatively in the cleared height margins. Choose \(d>0\) small, and \(B>0\) on \((u,v)\), extended smoothly by zero with flat ends. Its \(C^1\) norm can be chosen arbitrarily small. With \(\|B\|_\infty<d(u-h_c)/4,\ \|B'\|_\infty<d\) and \(d+\|B'\|_\infty<\pi/4\), the graph is outward and strictly moved for all old phases on \([u,v]\) wherever \(w>0\). The full old rational footprint is covered even at both edges. In material time in \([0,1]\), \(\dot h=B(h)\sin\vartheta\) and \(\dot\vartheta=d+B'(h)\cos\vartheta\) on \(A\). Launch at \(\vartheta=\pm\pi/2\) for each interior height. The angle stays within \(\pi/4\) of its start and no interior trajectory hits an invariant edge in finite time, so the net height changes have strict opposite signs. This proves actual mixing of heights for the small profile.

On an edge \(h=e_0\in\{u,v\}\), all derivatives of \(B\) vanish. The angle gains \(S'(e_0)=d\), and the complete raw action is
\[
 A_{e_0}=A_0(e_0)+S(e_0)-e_0S'(e_0)=A_0(e_0)-d h_c<0 .
\]
Choose \(d\) outside the two countable sets where \(r(e_0)+d/(2\pi)\) is rational. The endpoint maps are irrational rotations. Normalized angle measure suspends on each edge using its own physical roof, with mean \(A_{e_0}/\int T_{e_0}\,d\phi/(2\pi)\). The section angle measure is the unique rotation-invariant probability by its Fourier coefficients. The area numerator per unit area of the small graph differs from the old one by exactly \(-d h_c\).

For the steep specimen let the same \(S\) agree with its affine extension in a neighborhood of both endpoints. Take an even smooth \(\eta\) supported in \((-1,1)\) with \(\eta=1\) near zero, and replace \(S\) by \(S+J_{\rm st}\), where
\[
 J_{\rm st}(h)=-2\pi k
    \sum_{e_0\in\{u,v\}}(h-e_0)\eta((h-e_0)/\delta).
\]
Fix a positive integer \(k\) making \(A_0(e_0)-d h_c+2\pi k e_0>0\) at both edges. Then choose equal \(\delta>0\) so the bumps are disjoint, contained in the cleared region, and small enough in amplitude for positivity and the graph-width bound. Each center value is zero and each slope is \(-2\pi k\). The two half integrals inside \([u,v]\) cancel by evenness of \(\eta\), so \(\int_u^vJ_{\rm st}=0\). Both endpoint rotations stay the same modulo \(2\pi\) and their real angular increments lose \(2\pi k\) per pair. Both suspended means are positive with their own new roofs. The annular area numerator is exactly that of the small specimen. This gives the interior area obstruction with two positive edge tori. The angular force remains on the open interval, while the small specimen's uniform net-height sign proof uses its separate angular-speed bound. The argument controls incidence on every old rational level and the displaced edge rotations. Periodic-orbit classification of the new interior map remains open.

## Two physical exits, the windings and both disks

Keep the B43 example with its chosen section-disk point. In each \(L\) chart let \(z'=(u_L,q)\) be the post-insertion label, with actual first pulse launch \((u_L-\tau k_i(q),q)\) and \(\tau=5/4\). The two outgoing ramps reach \(P_S\Phi_{B_{\rm sh}}^\sigma i_1(z')\) and \(P_S i_2(z')\), respectively. The inlets of the second pulse are \(S_\sigma^{\rm ang}Tz'\) and \(Tz'\), in the original lift. Later retraces in chart 2 use their own reached inlet. In either chart the hold action is \(L(b_+,z')-L(b_-,z_{\rm in})+I^\tau_i\). The control prefix and suffix cancel their respective endpoint terms, leaving \(\tau\overline H_i(q)\) on its plateau. The phase-1 outgoing shift contributes \(-h_*\sigma\) once. At the new slab these exact flights are already in the separated \(L\) guard. Their B43 late prescriptions therefore continue to give a true two-visit first period, with \(\Delta(t,\phi)=(-2\ell,-2\pi(n+N_{\rm turn}))\) and each old complete positive action and clock. [Original exits and endpoints](../notes/INWARD_CUTOFF_20261130.md#both-physical-exits-and-the-primitive-at-the-changed-endpoint) · [B43 selected actions](../notes/TWO_GUARD_SUPPORT_20261130.md#one-graph-with-three-positive-selected-actions)

The \(R\) resonance has returned to the old height \(h_R>v\) at the first-gap tail after the net-zero kick and any retraces. Its B43 late slope adds \(-2\pi N_{\rm turn}\) per pair to the old lift \(-\pi n\). In even parity one pair closes with lift \((-2\ell,-\pi n-2\pi N_{\rm turn})\). In odd parity the first pair ends at the physical \(\pi\)-translate and the next starts there. Both translated first-gap inlets are again above the new band at its own times. The first period in odd parity uses two pairs, with lift \((-4\ell,-2\pi n-4\pi N_{\rm turn})\). Entrance heights stay positive in either parity. Each old pair contributes its original B43 positive action, in the fixed tube representative. The odd pair clocks are counted along their separate actual trajectories. [B43 resonance parity and winding](../reviews/TWO_GUARD_FINAL_REPLAY_20261130.md#single-addition-and-first-period-actions)

The entire original section disk \(D_r\) traverses the new slab in the separated \(L\) guard at its first-gap inlets and keeps the full original B43 section return and raw integral. Its selected interior point still closes in lift \((-2\ell,-2\pi n)\) with action \(<-3P/4\) and the same physical clock. This is the fixed point chosen directly on the old height-closing arc, with total B43 slope canceling its residual angle. No disk-wide fixed-point degree estimate is needed for this point. The embedded spanning disk \(\Delta\) is in the ball interior and is fixed by the vertical ambient isotopy, along with \(Z\), the pole, line, cap and attaching collar. [B43 disk action](../notes/TWO_GUARD_SUPPORT_20261130.md#one-graph-with-three-positive-selected-actions) · [Independent disk separation](LOWER_ANNULUS_CLEARANCE_20261130.md#actual-passages-and-parity)

## Matched Gerig signs

The two controls are affine insides \(|Z_G|^2+|W-d_G|^2\le2+h_\pm\) in the same completed standard puncture, with \(h_+=(a_G+\delta_G)d_G^2,\ h_-=0\) and \(\delta_G>0\). They enclose the complete small circle and retain the reflected positive compact pole, signed coefficient and distant cap of the verified matching. On each sphere \(Q=2+h_\pm+2d_G\Re W-d_G^2\), so the actual first-shell trace retains \(2d_G b_G'(Q)d\Re W\wedge\alpha_{\rm std}\). Flatness at \(Q=2\) applies to the Taylor coefficients. The geometric scale has primitive multiplier \(P_G=\kappa_G\epsilon_G^2\) and volume multiplier \(\epsilon_G^{3/2}\); the field multiplier is therefore \(\kappa_G\sqrt{\epsilon_G}\). For \(U=P_G\delta_Gd_G^2\), the physical step is \(\tau_G=\pi\sqrt2/(\kappa_G\sqrt{\epsilon_G})\). The verified \(H_+\) gauge supplies a strictly positive corrected fixed-time step and the whole-boundary lower bound \(3U/(8\tau_G)>0\), even though two consecutive raw steps on one actual trajectory are negative. On \(H_-\) the matched simple orbit has action \(P_G[-\pi a_G d_G^2+O(d_G^4)]<0\) for the same sufficiently small nonzero \(d_G\). The translated orbit's own first-period clock is used for its negative mean. Gerig and Taubes supply the model and matching. The signed estimates are the separately replayed project calculations. [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938v3#page=3) · [Taubes, (2.6)–(2.7)](https://archive.intlpress.com/site/pub/files/_fulltext/journals/mrl/2006/0013/0004/MRL-2006-0013-0004-a006.pdf#page=3) · [Earlier independent signed controls](LATE_GAP_CONTROLS_REPLAY_20261130.md#two-matched-gerig-insides)

Both obstructions concern the specified fixed preparations and frozen product. The inner estimate also uses preservation of the two edges throughout the insertion. Existence of a known enclosing ball with strict outward-positive mean on each smooth type remains the recognition premise. Native marked data and the determinant-\(5h\) same-current measurements retain their previous owners. [B43 scope and owners](../notes/TWO_GUARD_SUPPORT_20261130.md#matched-controls-and-remaining-owners)

## Integrated comparison

Compared the independently reconstructed quantities with the integrated note at SHA-256 prefix 1d19339b7242. The changed second inlet, old and changed endpoint terms, rational first-period lifts, annular integral and duration-width constant, exact cancellation of the steep correction, outer-buffer periodic witness, protected marks and matched controls agree. The lead incorporated the gauge clarification. For an exact change \(d\gamma\) of the tube representative, the endpoint values cancel as a pair on a closed path. On a general open path their difference is retained and integrates to zero for the suspended invariant probability. [Integrated B44 note](../notes/LOWER_ANNULUS_20261130.md)
