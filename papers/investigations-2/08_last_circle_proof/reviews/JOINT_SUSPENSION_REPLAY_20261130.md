# E2 · Steering and full-slab action replay

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded analytical E2 assignment dispatched as GPT-6.2 Sol/ultra. Separate serving telemetry is unavailable. Checkout `01ac1ed919b0`. SHA-256 prefixes `a85c9e23d2bf` for the request, `cea82047114a` for the section disk, `45bb2a172600` for the azimuth graph, `db148feb3520` for the base collar and `bb18c683a308` for the rounded handle. [Frozen request](../research-progress/handoffs/REQUEST_ROUNDED_JOINT_PASSAGE_20261130.md) · [Section disk and comparison](../notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md) · [Azimuth graph](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md) · [Base collar](../notes/BASE_WINDOW_RETURN_20261130.md) · [Original rounded handle](../notes/SWEPT_TUBE_BALL_20261130.md)

On one regular corridor a signed graph of arbitrarily small height realizes the steering and its inverse, with a positive-time dwell on the original rounded patch. It gives precisely the old lifted exit and old raw primitive integral for every incoming track through the slab. This is conditional on the embedded graph corridor, an arc in its transported section, and positive normal clearance. The separate E3 geometry check supplies the evidence for those conditions on the prepared ball.

## Outward time and the transported primitive

Work on the positive normal lift in the original smooth oriented Riemannian puncture with its prescribed exact tube, ambient form and primitive. Use \(\xi=(\phi,h)\) for the section coordinates and take \(h>0\) and \(\rho>0\) throughout the corridor. The old graph has form \(f=F_0(t,\xi)\), with smaller \(f\) on the compact side. On any such graph \(f=F(t,\xi)\), the restriction of the original primitive is
\[
 \alpha_F=(a-F)dt+\beta,\qquad \beta=-h\,d\phi,\qquad
 d\beta=\sigma=d\phi\wedge dh,\qquad a=P/\ell.
\]
This is the fixed ambient representative from the section-disk input. In the exact oriented product metric, \(D=\rho^2+4z^2\) and the ambient density is \(D^{-1}dt\wedge df\wedge d\phi\wedge dh\). For the outward graph conormal \(df-F_tdt-F_\phi d\phi-F_hdh\), the outward volume is \(-J_Fdt\wedge d\phi\wedge dh\) and the characteristic field satisfying \(\iota_{K_F}\nu=d\alpha_F\) is
\[
 J_F=\frac{\sqrt{D+F_t^2+F_\phi^2/\rho^2+\rho^2D F_h^2}}{D},
 \qquad K_F=\frac{-\partial_t+F_h\partial_\phi-F_\phi\partial_h}{J_F}.
\]
Thus \(\tau=t_{\rm in}-t\) advances in forward physical time and the transverse velocity per unit \(\tau\) is \(F_h\partial_\phi-F_\phi\partial_h\), whose contraction with \(\sigma\) is \(d_\xi F\). The tube normalization uses Taubes's product metric and (1.1)–(1.2), checked at p. 222. [Taubes, primary source](https://arxiv.org/pdf/math/9901142#page=2) · [Azimuth input, (3)](../notes/AZIMUTH_WINDOW_TRANSPORT_20261130.md#passage-and-return-in-physical-coordinates)

Write \(0\le\tau\le T_b\) for the slab in base units. Let \(g_\tau\) be the old transverse flow from the inlet on a reference disk \(U\), with \(g_0=\mathrm{Id}\). Use a smaller disk if necessary so that the old flow of its closure stays in the regular corridor throughout this slab. Its cylinder is parametrized by \(\Psi(\tau,u)=(t_{\rm in}-\tau,g_\tau u)\). The old two-form pulls back to \(\sigma\) on the reference disk. Indeed \(\Psi_*\partial_\tau\) lies in its kernel, and closedness then makes the transverse coefficients independent of \(\tau\). Pulling back \(\alpha_{F_0}\) gives
\[
 \Psi^*\alpha_{F_0}=\beta+dL,\qquad
 L(\tau,u)=\int_0^\tau (\Psi^*\alpha_{F_0})(\partial_v)(v,u)\,dv.
\]
The difference on the right and left, after subtracting \(\beta\), is closed, vanishes tangentially to the inlet and evaluates on \(\partial_\tau\) as \(\partial_\tau L\). These facts prove the identity, with \(L(0,u)=0\). In particular \(L(T_b,u)\) is the old raw slab integral, including the contribution from \(a\,dt\).

## Small graph, steering and dwell

Let \(v(\tau)\) be a smooth profile constant at zero near the slab ends. It increases from zero to one, stays at one over a closed interval of positive length in the slab interior, and decreases to zero. Choose the plateau so that the old trajectory of the desired transported target lies in the open rounded patch throughout it. This is possible if that trajectory meets the open patch at one interior base time. For a smooth compactly supported function \(A\) on \(U\), write \(\iota_{X_A}\sigma=dA\) for the sign convention and \(\varphi_A^s\) for its flow. Define
\[
 H_\tau(u)=v'(\tau)A(u),\qquad
 F(t,\xi)=F_0(t,\xi)+H_\tau(g_\tau^{-1}\xi),\qquad \tau=t_{\rm in}-t.
\]
The transported primitive is exactly \(\beta+dL+H_\tau d\tau\), since the change of primitive on the physical graph is \(-H_\tau\,dt\). Its differential is \(\sigma-d\tau\wedge d_u H_\tau\). Hence the transverse path starting at \(u\) is \(u(\tau)=\varphi_A^{v(\tau)}u\).

For the selected start \(u_0\), take a smooth embedded parametrized arc \(\gamma\) from \(u_0\) to the transported target inside \(U\). Extend the arc a little in both directions. In tubular coordinates \((s,b)\) about it with \(\gamma(s)=(s,0)\), write \(\sigma=M(s,b)ds\wedge db\). Take a smooth compactly supported function \(\kappa(s)\) equal to one near \([0,1]\) and a smooth cutoff \(\chi\) supported in \((-1,1)\), equal to one near zero. For tube width \(\varepsilon>0\) set
\[
 A(s,b)=\kappa(s)\chi(b/\varepsilon)M(s,0)b.
\]
This extends smoothly by zero. On the arc \(dA=M(s,0)db=\iota_{\dot\gamma}\sigma\), so \(\varphi_A^s u_0=\gamma(s)\) for \(0\le s\le1\). Its sup norm is at most \(\varepsilon\|\kappa M(\cdot,0)\|_\infty\) for \(0\le\chi\le1\). The graph height is bounded by \(\|v'\|_\infty\|A\|_\infty\). For any fixed positive slab and plateau widths the graph height therefore fits any prescribed positive normal clearance by decreasing \(\varepsilon\) while the selected transport remains exact.

During the plateau the graph equals the old boundary and the selected point follows \(g_\tau\gamma(1)\) on the open rounded patch of that boundary. The old graph's \(J_{F_0}\) has a positive minimum on this compact portion, giving strictly positive elapsed physical time there. The entire modified track, including both steering legs, has physical time \(\int_0^{T_b}J_F(t_{\rm in}-\tau,g_\tau u(\tau))\,d\tau\). The integrand is evaluated on the actual graph in the original metric. It is finite and positive by compactness, smoothness, \(h>0\), and separation from the axis.

On the compact graph region carrying the support, choose a uniform smaller vertical clearance \(c>0\) in the exact tube so the normal product meets this boundary only at the chosen sheet and misses all protected sets. Compactness of the support and embeddedness of the graph imply such a width once its open corridor and separation are given. Choose the height strictly below \(c/2\). The time-one flow of the ambient field \(H_\tau(g_\tau^{-1}\xi)\zeta(f-F_0(t,\xi))\partial_f\), with \(\zeta=1\) on \([-c/2,c/2]\) and zero near \(|f-F_0|=c\), realizes the graph on the old boundary. Extending this field by zero uses compact support in the corridor and in the slab interior. This flow carries the marked compact ball to a smoothly identified ball and preserves the compact side convention. Positive and negative heights use the same argument. The use of \(C^0\) height here leaves the transverse derivatives free to produce the required steering. The modified portion is still on the positive \(h\)-sheet and off the zero set and axis. Copy the field to the other lift by the deck map. It preserves \(f\) and translates \(t\) by \(\ell\) while reflecting \(\phi,h\), so the copies descend to the original puncture.

## Exact scattering and action on the whole comparison

The compact support of \(A\) in \(U\) makes its flow complete and fixes a collar of the disk edge. Thus every incoming point of the moving disk stays in the corridor throughout the slab. The side of this moving disk is preserved by the old flow, and the graph stays old in a neighborhood of that side. By uniqueness an incoming old trajectory from outside the moving disk cannot enter it during the slab. Such trajectories experience the old flow and primitive. For all entries in the disk, \(u(T_b)=u\). The lifted path in the reference disk runs through the same autonomous trajectory in the opposite order on its return leg, so its lift has the same endpoint even if one uses an unwrapped angle to record the full comparison. Applying the lifted old flow \(g_{T_b}\) gives exactly the ordinary old endpoint in that lift.

For every incoming \(u\), let
\[
 Q_u(s)=\int_0^s [\beta(X_A)+A](\varphi_A^w u)\,dw.
\]
Along the modified track the raw integral of \(\beta+H_\tau d\tau\) is \(\int_0^{T_b}\frac{d}{d\tau}Q_u(v(\tau))\,d\tau=0\). This cancels both steering legs in their positive physical traversal, and the term vanishes throughout the plateau. The exact part contributes \(L(T_b,u)-L(0,u)\), precisely the old slab action at the identical endpoints. The cancellation uses the entire incoming-to-outgoing segment in the fixed ambient primitive, including the old motion during the dwell.

On a pulse-free gap the phase-shifted comparison graph equals \(H_3\) before steering because its azimuthal change is supported where \(B\ne0\). The two disjoint slabs in that gap compose with identity relative scattering and zero relative raw action on every starting point of the comparison disk, and on the displaced periodic point if that point has the ongoing positive-sheet itinerary. Their deck mates lie on the negative sheet, so the second positive visit receives no extra steering. Hence the lifted return and full action to compare against (8) are exactly those of the phase shift alone. The slab returns do not change the endpoint heights or the inherited winding. Where the positive itineraries close over two base turns, strictly decreasing base coordinate and \(h>0\) exclude a one-base deck closure. The complete physical period integrates the actual \(J_F\) in the steering slabs and the corresponding physical density on the rest of the itinerary. The threshold evaluation for the phase shift and the geometric existence of the two corridors are the other readers' inputs. [Section-disk criterion (8)](../notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md#raw-action-through-both-visits) · [E1–E3 scopes](../research-progress/handoffs/REQUEST_ROUNDED_JOINT_PASSAGE_20261130.md)

## Integrated proof readback

I checked the integrated derivation at SHA-256 prefix `ef8bc780087b` against this independent calculation. Its signs in (2) and (3), thin-strip height bound, vertical ambient realization, and lifted identity (4) agree. The fixed-endpoint homotopy obtained by scaling the excursion parameter stays in the positive moving disk. The raw-integral equality uses the same endpoints in the exact term of the old primitive and includes the inverse leg and the dwell in the original graph. Formula (5) uses the original metric on the actual track and gives finite elapsed time and a strictly positive dwell. The concatenation in (6) therefore carries both exact slab equalities into the full positive two-visit comparison. The slice geometry that supplies the two regular corridors is the E3 check. [Integrated proof, (2)–(6)](../notes/ROUNDED_JOINT_PASSAGE_20261130.md#passage-dwell-and-raw-action-on-a-slab)
