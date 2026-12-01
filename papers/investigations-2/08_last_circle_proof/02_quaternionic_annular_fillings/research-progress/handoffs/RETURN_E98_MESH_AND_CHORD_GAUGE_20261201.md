# QAF-E98 · Uniform disjoint-ball transport and the relative time-chord gauge

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded analytical E98 under B23 at checkout **0c921172d494**. The [R41 request](REQUEST_R41_E98_E100_20261201.md) **127b8d8fa2cc** designates GPT-6.2 Sol/ultra. Exact serving settings are unavailable. Inputs are [E94](RETURN_E94_MIDDLE_ARC_REPLAY_20261201.md) **c71ae3ffa58e6**, [E95](RETURN_E95_SURFACE_TRANSPORT_20261201.md) **a456cba3e7f2**, [E67](RETURN_E67_MOVING_CUT_20261201.md), [E70](RETURN_E70_ISOFLUX_PATH_20261201.md), [E78](RETURN_E78_TERMINAL_INTERVAL_20261201.md), [E79](RETURN_E79_COLLAR_CONTINUATION_20261201.md), and the [R39 continuation](../../continuation-notes/RESUME_CORE_FLIGHTS_AND_UPPER_ARCS_20261201.md).

On the original E70 path, one smooth relative gauge carries a mesh-independent positive fraction of each chosen buffered cut cube. The fractions consist of definite subballs in one common reference angular chart. The full relative time-chord gauge has an exact residual determined by the change of the material curvature and the signed anchored time integral. The latter formulation gives a whole-rectangle test once its coefficients, widths and receiving set are verified.

## Material variables on the genuine end collars

Keep the original smooth oriented twice-punctured minus Miller–Schupp specimen, E38 native primitive \(A'\), E57 ball \(B_U\), and E70 path \(A_v\) of positive real exact curvature \(F_v=d_xA_v\) from \(B_U\) to \(A'\). Use the physical E59 chart \(I=r^2/2,t,x,y\) with \(I_0=s^2/2,\ s=1/128\), the whole rounded held set \(C\), Cartesian center \(J_{\rm cen}\), original mark, end, and both attachments and cap germs. The later slot and both curved faces are beyond the relative support. Write \(u=1-v\). Use the zero-gauge field \(\iota_{\Xi_u^0}F_{1-u}=\dot A_{1-u}\) with dot in the forward parameter \(v\).

Choose a compact reference collar in the free physical first box around \(I_0\), with a wider open neighborhood carried by both actual end sweeps. E78 carries it from \(u=0\), and the short zero-gauge E79 interval carries it from \(u=1\). Choose \(a\) strictly inside the E78 interval and \(b>a\) strictly inside the E79 interval. Use the E94 retraced family \(\Psi_u\) on this entire collar for \(a\le u\le b\). Use the true native sweep near \(a\), retrace it to the identity, hold it in the middle, and run the comparison-end sweep from identity to the true comparison germ near \(b\). Every image of the closed reference collar is strictly inside the physical radial band. The supports of the constructed corrections are chosen inside the common free angular margins. If a full reference rectangle is used, its ordered time faces and transverse side are taken in literal collars on which the endpoint flows are identity. This is the E59 placement with strict compact margins. [E78 terminal interval](RETURN_E78_TERMINAL_INTERVAL_20261201.md#the-original-e70-terminal-interval) · [E79 short zero-gauge collar](RETURN_E79_COLLAR_CONTINUATION_20261201.md#supremum-of-widths-first-loss-and-the-terminal-overlap) · [E94 end joins](RETURN_E94_MIDDLE_ARC_REPLAY_20261201.md#actual-entering-arcs-target-and-gauge-joins)

Let \(V_u=(\partial_u\Psi_u)\circ\Psi_u^{-1}\), \(G_u=\Psi_u^*F_{1-u}\), and \(\alpha_u=\Psi_u^*(\dot A_{1-u}-\iota_{V_u}F_{1-u})\). The full curvature is positive on the reference collar and \(d_z\alpha_u=-\partial_uG_u\) by Cartan's formula. A reference scalar \(g_u\) induces \(f_u=g_u\circ\Psi_u^{-1}\) on the corresponding physical image, with common compact support allowing extension by zero. If \(x(u)=\Psi_u(z(u))\) follows the physical backward Moser field \(\iota_{\Xi_u^f}F_{1-u}=\dot A_{1-u}-d_x f_u\), its label field is
\[
 \iota_{Y_u}G_u=\alpha_u-d_zg_u,\qquad
 Y_u(z)=(D\Psi_u(z))^{-1}\big(\Xi_u^f(\Psi_u(z))-\partial_u\Psi_u(z)\big).
 \tag{1}
\]
In the actual parameter-end germs \(\Psi_u\) follows the zero-gauge equation, so \(\alpha=0\) there. The following constructions therefore agree with the original zero gauge at both joins.

## Mesh-independent disjoint-ball fraction

Use Euclidean operator norms in the compact reference physical chart. On a reference ball of radius \(R\) centered at \(z_i\), the linear homotopy operator \(H_i\) satisfies \(dH_i+H_i d=\mathrm{id}\) on one-forms, since the pullback to the point is zero in positive degree. On a two-form \(\beta\) its formula is
\[
 (H_i\beta)_z(\xi)=
 \int_0^1 \tau\,\beta_{z_i+\tau(z-z_i)}(z-z_i,\xi)\,d\tau .
\]
Take \(g_{u,i}=H_i\alpha_u\), multiplied by a smooth cutoff equal to one on the closed half-ball and zero near the outer boundary. In the plateau (1) has residual
\[
 \alpha_u-d_zg_{u,i}=H_i d_z\alpha_u=-H_i\partial_uG_u .
\]
Put \(M(u)=\sup\|(G_u^\flat)^{-1}\|\) and \(N(u)=\sup\|\partial_uG_u\|\) on a fixed compact reference enclosure of all candidate balls, with \(G^\flat Y=\iota_YG\). Hence in every plateau
\[
         |Y_u(z)|\le \tfrac12 M(u)N(u)|z-z_i|.
 \tag{2}
\]
The quantities are finite on the actual family. For \(L=\frac12\int_a^b M(u)N(u)\,du\), the distance to \(z_i\) grows by at most \(e^L\) up to any first exit from the plateau. This factor is independent of mesh size. The whole closed four-ball of initial radius \(Re^{-L}/4\) stays inside radius \(R/4\), strictly inside the plateau, so it has ambient clearance and comparison arrival through this one flow.

Choose finitely many cut cubes of side \(h\) on the same fixed cubical grid, wholly contained in the reference angular region with its radial and angular buffers. Take \(z_i\) at their centers on \(I=I_0\), and \(R=h/4\) with \(h\) small enough for every candidate four-ball to stay inside the common collar. The balls are disjoint. Sum the finite cut-off gauges in the reference chart and push the sum through each \(\Psi_u\). All physical supports are disjoint at any fixed \(u\) since \(\Psi_u\) is injective. Thus (2) still governs each protected inner ball. The three-dimensional Lebesgue fraction on each cut cube is at least
\[
       \eta=\frac{4\pi}{3}\left(\frac{e^{-L}}{16}\right)^3>0 .
\]
Here \(z\) uses \(t,x,y\) for that cut measure, so the density is the marked \(dt\,dx\,dy\). Each inner ball contains a radial tube about any smaller closed core cut disk. At \(b\) its image lies in the chosen open E79 receiving collar because the reference enclosure was placed strictly inside its reference domain. Preservation of an earlier regional overlap requires support disjointness from its actual tracks, which can be imposed on a buffered family separated from those tracks. This result gives one gauge per chosen finite mesh and no clearance for the spaces between its protected balls. In particular the derivative bounds on the cutoff portions may grow as \(h\) decreases. [E94 neighborhood and exact pullback](RETURN_E94_MIDDLE_ARC_REPLAY_20261201.md#closed-regional-separator-and-relative-primitive)

## Exact relative gauge on time chords

Use a common reference rectangle \(t_-\le t\le t_+\) with horizontal variables \(\zeta=(I,x,y)\). Assume \(\alpha=a\,dt+b\) with \(b\) horizontal and \(\alpha=0\) near both ordered time faces and the full transverse side. These are the actual common E59 literal collars when the retraced family fixes them throughout. Set
\[
 \begin{split}
 J_u(\zeta)&=\int_{t_-}^{t_+}a(u,s,\zeta)\,ds,\\
 g_u(t,\zeta)&=\int_{t_-}^{t}a(u,s,\zeta)\,ds-\chi(t)J_u(\zeta),\\
 W_u(t,\zeta)&=(\iota_{\partial_t}\partial_uG_u)|_{\mathrm{horizontal}} ,
 \end{split}
\]
where \(\chi\) is smooth, zero near the first face and one near the second. This \(g\) vanishes on the full time and transverse side germs. It can be defined over a wider genuine radial collar and cut off radially outside the tested reference slab. No derivative of that radial cutoff enters the test on its plateau.

From \(d\alpha=-\partial_uG\) the horizontal relation is \(d_\zeta a=\partial_t b+W\). Thus \(d_\zeta J=\int_{t_-}^{t_+}W\,dt\), since \(b\) is zero at both endpoints. The residual is the exact one-form
\[
 \mathcal R_u:=\alpha_u-d_zg_u
      =\chi'J_u\,dt-\int_{t_-}^{t}W_u(s,\zeta)\,ds+
                           \chi(t)\int_{t_-}^{t_+}W_u(s,\zeta)\,ds .
 \tag{3}
\]
In particular \(J_u\) is unchanged by any gauge vanishing at both time faces. A genuine literal transverse side chord fixes its integration constant to zero in the connected horizontal domain. The horizontal residual has norm at most
\[
   \big((1-\chi)(t-t_-)+\chi(t_+-t)\big)\sup_{s}|W_u(s,\zeta)|
\]
when \(0\le\chi\le1\). Formula (3) uses all mixed coefficients with \(t\), including the normal \(I\) coefficient. [E94 relative anchors](RETURN_E94_MIDDLE_ARC_REPLAY_20261201.md#fixed-anchors-and-scope)

For its signed speed decompose \(G=dI\wedge p+b_I\) on reference radial slices and let \(\iota_X(dt\wedge dx\wedge dy)=b_I\), \(h=p(X)>0\). Evaluate (1) on \(X\) to obtain
\[
                    dI(Y)=\frac{\mathcal R(X)}{h}.
 \tag{4}
\]
Here \(X\) is tangent to the reference slice; no positivity of its time component is assumed. In backward time the positive and negative parts in (4) spend outward and inward reference width, respectively. If the signed integrals of the slice-rectangle suprema are strictly smaller than the two reference wall margins after including the incoming collar width, a first exit is impossible. The lateral faces are fixed by their relative germ. For a nonrectangular receiving set one also verifies that the entire arrival lies in its open reference preimage \(\Psi_b^{-1}(O)\). In the paired end collar construction this holds if the whole verified reference destination rectangle is strictly contained in that preimage. Reference radial signs concern actual physical clearance whenever the entire swept reference enclosure already has positive physical margins under \(\Psi_u\). A test of actual physical radial faces uses \(\partial_u(I\circ\Psi_u)+d_z(I\circ\Psi_u)Y\) and the genuine physical widths. The same field gives the material-label strict separator for any verified closed entering set and open target by E94/E86. [E86 separator](RETURN_E86_MIDDLE_SEPARATION_20261201.md#boundary-signs-and-exact-characterization)

The disjoint-ball fraction uses qualitative smoothness and compactness on the original path. The full-rectangle relative test requires actual bounds or enclosures for \(\partial_uG\), \(G\), the signed anchored integral, and the incoming and receiving margins. These are not recorded across the original active residual. No whole-cut sweep or E40/E41 release follows from the mesh fraction. [Sole register](../REGISTER.md)
