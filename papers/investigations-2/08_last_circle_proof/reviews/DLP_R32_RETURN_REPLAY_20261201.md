# E73 · Independent replay of the offset return through the receiving rim

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Analytical non-author reconstruction at base 726be8d23549b549f8fafc3fc5456986183eab08. The [frozen R32 request, revision 2](../research-progress/handoffs/DLP_R32_OFFSET_RETURN_20261201.md) inspected has SHA-256 bc2dc7c85bb9fce0f18f40e6f4f5520ab92a3de56b8871ecfb8f469c051e0254. The request specifies Sol 6.2/ultra. Actual serving variant and effort are unavailable. Shared pre-R32 inputs are the [R13 ball and frame](../notes/DLP_R13_EXTENDED_DISK_AND_MOMENTS_20261201.md), [R26 folded embedding](../notes/DLP_B17_FOLDED_DISK_20261201.md), [R28 height and old seam](../notes/DLP_B17_ANNULAR_TWIST_20261201.md), [R30 section and Hamiltonian](../research-progress/handoffs/DLP_R30_ATTACHMENT_EXCHANGE_20261201.md), [E66 physical clearance](DLP_B17_ATTACHMENT_GEOMETRY_REPLAY_20261201.md), and [R31 receiver](../research-progress/handoffs/DLP_R31_RECEIVING_PULSE_20261201.md). The calculations below were reconstructed independently from these inputs.

## Complete embedding and fixed disk

Write \(R=\delta/2\), \(R_L=17\delta/32\), and \(R_*>R_L\) for the E66 radius. Use \(e=-(b/2)e_1+t e_2\), \(0<t<b/64\), \(d=|e|<\delta/512\), \(I=|y-e|^2/2\), \(I_e=d^2/2\), \(I_i=r_i^2/2\), and \(f(I)=(I-I_e)\chi(I)\). Choose \(R_L+d<r_1<r_2<R_*-d\). The old core has support \(|y|\le3\delta/8\), while the R28 height has support \(|y|\le29\delta/64\). Both lie strictly within the displaced \(v\) plateau \(|y-e|<0.46\delta\). Its entire taper, the core and the old R28 height fit strictly in \(D_R\).

Remove the incoming R31 graph pulse and undo the R30 attachment Hamiltonian before editing the pre-fold graph. Withdraw the R30 pre-fold pulse, replace \(h\) by \(H_{32}\), and reapply the original cutoff folds and the R30 attachment Hamiltonian. The replacement extends by a vertical height flow with cutoff one along its graph track. The nonrotating part satisfies
\[
 |l h+(1-l)v|\le2(p_*/128+\delta^4\|H\|_\infty)+3\delta^4 .
\]
The bulk \(m\) is \(O(\ell^{-1})\) and \(\|m\alpha f\|_\infty=O(\delta^2/\ell)\), even with a narrow fixed spatial transition. For a thin enough resonant member these values fit inside the strict R26 height margins. The existing \(q\)-translation has size at most \(2\delta\) and the original \(g,[q',u]\) bounds give the remaining folded clearance.

Choose the positive incoming \(m\) bump inside the positive-time \(\kappa=1\) strip, at a time greater than the end-echo interval. Shrink its mass after fixing its width to fit the overlap height plateau. The distal collar clears the pre-conjugacy tracked torus off its straight overlap. In that overlap the two charts agree as \(\tau=s,\ P=p-F_0\) where the rotation enters the ribbon, and \(h,v=0\) there. The R30 Hamiltonian adds a height of absolute value at most \(\|\kappa'\|_\infty\|G\|_\infty\), by conservation of \(G\) along its planar flow. Its existing height margin and the arbitrarily small incoming displacement supply strictly positive clearance for the whole track. If \(h_{\rm rib}\) is the pre-conjugacy graph displacement on this box, the image graph is
\[
 P=\kappa'(\tau)G(\xi)+h_{\rm rib}(\tau,\phi^{-\kappa(\tau)}\xi),
 \qquad \xi=(x,\eta),\quad\phi^u=\varphi_G^u .
\]
This literal height extends across both sides by a cutoff vertical change and fits the actual rounded, connected inside. Near the seam \(l=1,m=0\), both withdrawn pulses are absent, and \(\kappa'=0\). The vertical marking fixes the physical seam in its original labels. The Hamiltonian map carrying trajectories restricts instead to \(\phi=\phi^1\).

At \(y=0\), \(h=v=\delta^4\) and \(f(I_e)=0\). The pre-fold vertical change fixes the central axis through both sides of the graph. Its derivative in normal directions adds only a disk-tangent \(p\)-component and preserves the extending normal quotient frame. The old folds then carry the identical disk and the ribbon misses it. Its signed flux, oriented by increasing \(s\) on the rim, remains \(\Phi'=-C-\ell\delta^4>0\), where \(C=\ell(p_*-a)+\Gamma\) and \(\Gamma=\ell p_*/8+\pi\delta^2\). The original pole, cap, end and complete zero circle clear the ambient support. To see a projected-base reversal on the changed graph, put the bulk bumps away from the old rising time \(s_0=7\ell/16\), for example in the windows of the removed R30 pulses. Adjust the old middle critical squared radius by \((\delta^6/\mu)(1-H(Y_i))\) to match the old height defining the shear level at \(s_0\). This is a positive inner radius for sufficiently thin \(\delta\). There \(q'=0\), the \(v\) plateau is flat, and \(dG_{\rm fold}/ds=g'(s_0)\). The projected base speed is \(-1\) at that level and \(+1\) off the shear, while the material sections stay transverse. [Fold calibration](../notes/DLP_B17_FOLDED_DISK_20261201.md#the-compact-side-and-the-fold)

## First hits, end loops and roofs

The material trace is \(dy_1\wedge dy_2+ds\wedge d_yH_{32}\). The old quadratic cancels the deck-resonant rotation, the fold cross terms cancel, and the attachment map is symplectic. For \(J(y_1,y_2)=(-y_2,y_1)\), the increasing kernel is \(X=\partial_s+J\nabla_y H_{32}\). Physical outward trajectories run in decreasing \(s\).

Put \(F_{\rm end}=h-v\), \(L(s)=\int_0^s l\), \(M(s)=\int_0^s m\), \(U(I)=\ell v(I)+\alpha f(I)\), and \(\mathcal R_\gamma(y)=e+R_{\gamma(I)}(y-e)\). The end term commutes with \(v\), since \(v\) is constant on the support of \(h\). The increasing map from 0 to \(s\) is
\[
 Q_s=\varphi_{F_{\rm end}}^{L(s)}\circ\mathcal R_{s v'+\alpha M(s)f'} .
\]
Indeed \(M=0\) on the first end interval, \(L=0\) on the middle, and \(M=1\) on the last end interval. The end loops can change the radius in a partial interval, but their time integrals close to zero independently. The radial \(v\)-rotation persists in its taper. The two checkpoints are \(Q_{\ell/2}=\mathcal R_{U'/2}\) and \(Q_\ell=\mathcal R_{U'}\).

The circle \(|y|=R_*\) lies beyond both height supports. Before applying the attachment map its tracked torus is invariant and meets the actual glued section only at its material seam. These properties follow from the E66 separation of the distal ribbon, the strict pre-fold height clearance and the unchanged graph on the seam. Unit material speed supplies the first hit after one full decreasing turn. The R30 ambient map sends the section to itself and preserves characteristic orientation, so an earlier hit would imply an earlier hit before conjugation. With \(\mathcal P=\mathcal R_{-U'}\), the true physical first return is \(P=\phi\mathcal P\phi^{-1}\) on \(\phi(D_{R_*})\). Its exterior complement has a smooth nonsingular characteristic line field, with no itinerary calculated here.

For a seam launch \(\phi(y)\), the flight indexed by \(j=0,1\) uses \(y_j(s)=Q_s\mathcal P^{j+1}y\), read from \(\ell\) to 0. If \(j_{32}\) is the composed actual embedding, its positive Gram density \(D_{32}=\sqrt{\det(j_{32}^*g_{\rm phys})}\) gives signed volume \(-D_{32}\,ds\wedge d^2y\) and outward field \(-X/D_{32}\). The two half-roofs of each flight are the integrals of \(D_{32}(s,y_j(s))\,ds\) over \([\ell/2,\ell]\) and \([0,\ell/2]\). On the folded part, old-footprint exit and reentry use the predicate \(|R_{\omega s}y_j(s)+q(s)|>R\); integration over its actual components keeps all exterior legs. The receiving collar uses the literal graph above and the physical planar radius around \((L,0)\) applied to \(\phi^{\kappa(\tau)}(\xi)\). The Gram clock stays regular at projected-base reversals.

## Exact exchange in the physical section

Write \(a_b=b/8\), \(O=\overline B(o,a_b)\) with \(o=(-R-b/2,0)\), \(B_{\rm rec}=\phi(O)\), and \(S=\overline B((-R+b/2,0),a_b)\) for the old source. Let \(\beta=\pi+\varepsilon=-\alpha\) and \(\rho_o=|o-e|=\sqrt{R^2+t^2}\). Both packet radial intervals lie where \(v=0,\chi=1\). All iterates there use the rigid rotation \(y\mapsto e+R_\beta(y-e)\). For \(O_j=e+R_{j\beta}(O-e)\), \(P^jB_{\rm rec}=\phi(O_j)\). The \(j=\pm1\) centers differ from \((R-b/2,0)\) by at most \(2t+\varepsilon\rho_o<b/16\). Adding the packet radius gives strict containment of both distinct images in \(D_R\), fixed pointwise by \(\phi\). Exactly \(\pi a_b^2\) enters the whole receiver from \(P^{-1}B_{\rm rec}\subset D_R\) and exactly \(\pi a_b^2\) leaves it for \(PB_{\rm rec}\subset D_R\). The old named source has center at radius \(\sqrt{(R-b)^2+t^2}\), differing from \(\rho_o\) by more than \(b/2\), so their radial intervals are disjoint. Rigid rotation gives all images \(P^jS=\phi(e+R_{j\beta}(S-e))\) and every iterate misses the receiver.

Let \(\Lambda_a(d_0)\) be the ordinary equal-radius lens area
\[
 2a^2\arccos(d_0/(2a))-\tfrac{d_0}{2}\sqrt{4a^2-d_0^2}
\]
for \(d_0\le2a\), and zero otherwise. The center separation for \(O\) and \(O_{\pm2}\) is \(d_2=2\rho_o\sin\varepsilon\in(0,2a_b)\). Both second images remain outside \(D_R\) since \(d_2<b/16\) and the exterior clearance is \(3b/8\). By area preservation their physical overlap with \(B_{\rm rec}\) is \(\Lambda_{a_b}(d_2)\). The positive two-hit exchange across its rim is \(\pi a_b^2-\Lambda_{a_b}(d_2)\) in each direction. The itinerary \(B_{\rm rec}\to D_R\to B_{\rm rec}\) holds exactly on \(B_{\rm rec}\cap P^{-2}B_{\rm rec}\) and has the lens area. Every point of \(P^{-1}B_{\rm rec}\) follows \(D_R\to B_{\rm rec}\to D_R\). Shrinking \(\varepsilon\) within its requirements puts \(O_{\pm2}\) in the pullback of the open physical receiving chart.

During the positive-mass incoming strip the increasing derivative of \(|y-o|^2\) on the preimage rim is \(2m\alpha(y-o)\cdot J(o-e)\). It has two zeros and opposite signs on the two open semicircles. The Hamiltonian translation carries the crossings into the physical box. A partial incoming mass \(\sigma\) gives a preimage center displacement \(2\rho_o|\sin(\alpha\sigma/2)|\) and one-way net area \(\pi a_b^2-\Lambda_{a_b}(2\rho_o|\sin(\alpha\sigma/2)|)\). The crossings occur at nonzero material longitude and the already established first-hit domain includes the entire receiver.

For \(A=R,R_L\), the partly occupied circles about \(e\) satisfy \(A-d<r<A+d\), where \(v=0,\chi=1\). All inner circles are fully occupied, including the entire end-echo support. Thus
\[
 P^j\phi(D_A)=\phi\big(\overline B(e+R_{j\beta}(-e),A)\big),\qquad
 |P^j\phi(D_A)\setminus\phi(D_A)|=\pi A^2-\Lambda_A(2d|\sin(j\beta/2)|).
\]
The reverse exchange has equal area. Both are strictly positive at every positive iterate by irrationality and \(d>0\). Their substitute invariant disks have offset radii \(r_1,r_2\). In a partial \(j\)-th flight from \(D_A\) the pre-conjugacy section is the disk with center \(e+R_{\alpha(M(s)-j-1)}(-e)\) and radius \(A\), for \(j=0,1,\dots\). On a folded material section its physical footprint is a radius-\(A\) disk with center \(q+R_{\omega s}(e+R_{\alpha(M(s)-j-1)}(-e))\). The overlap with the old radius-\(R\) cylinder section is an ordinary lens, with unequal radii when \(A=R_L\). At the high midpoint \(|q|=2\delta\), both footprints are separated from that cylinder. For general sets the seam overlap is the area integral of the angular overlaps on radius slices; partial flights use the full \(Q_s\) images.

## Half-flight endpoints and invariant means

After pulling the original primitive back by the composed embedding, the explicit term is
\[
 (a-p_*-H_{32}-g+[q,q']/2)\,ds+[y-e,dy]/2.
\]
The additional exact function \(E_{\rm tot}\) consists of the chart exact function, the fold term \([q,R_{\omega s}y]/2+C_B(G_{\rm fold})\) with \(C_B'=(a-p)B'\), the offset term \([e,y-e]/2\), and the R30 Hamiltonian action function \(\int_0^1(\alpha_{\rm prim}(X_{H_u})-H_u)\circ\Psi_u\,du\) evaluated before the attachment conjugation. Here \(\alpha_{\rm prim}\) denotes the original primitive and \(\Psi_u\) the R30 Hamiltonian isotopy. A different exact gauge contributes its actual endpoint change.

For any decreasing arc \(s_+\to s_-\) the signed integral is the integral from \(s_-\) to \(s_+\) of
\[
 p_*-a+g-[q,q']/2+H_{32}-[y-e,J\nabla_yH_{32}]/2
\]
on the true path plus \(E_{\rm tot}(\mathrm{finish})-E_{\rm tot}(\mathrm{start})\). On the inner plateau an end contribution from \(F_{\rm end}\) integrates along its echo parameter from zero back to zero, with the \(v\)-term constant there. In the outer taper it is \(-v\), at a fixed radius, and its signed integral also vanishes over the complete echo. Thus each full half-flight has action \(A(I)/2\) plus the actual endpoint difference, where
\[
 A(I)=C+U(I)-I U'(I).
\]
The second flight uses the changed launch phase and Gram roof. Its adjoining endpoint terms telescope with the first only to the actual terminal point.

For an area set \(E_0\) with \(\mathcal P^n E_0=E_0\), suspending area over \(n\) consecutive flights gives the following replacement for the once-receiving-visit mean:
\[
 \frac{n\int_{E_0} A(I)\,d^2y}
      {\int_{E_0}\sum_{j=0}^{n-1}\int_0^\ell
             D_{32}(s,Q_s\mathcal P^{j+1}y)\,ds\,d^2y}.
\]
Invariance cancels the section endpoint terms. For the full receiver \(\mathcal P^2O\ne O\), so its two-flight endpoint integrals need not cancel. On a smooth material flight section \(E_s\) the full moving wall term, obtained by planar divergence, is \(-\tfrac12\int_{\partial E_s} H_{32}(y-e)\cdot n\,d\sigma\), including every component. Here \(n\) is the actual outward planar unit normal. The corresponding interior term is \(2\int_{E_s} H_{32}\,d^2y\).

The open annulus of radii meeting the interior of \(O\) is invariant and has positive area. Each phase circle there has irrational return and fraction \(\pi^{-1}\arccos((r^2+\rho_o^2-a_b^2)/(2r\rho_o))\) of its angle in \(O\). Throughout the annulus \(A(I)=C-\alpha I_e<0\), using \(C/\ell\le13p_*/8-a\), \(|\alpha|<2\pi\), \(d<\delta/512\) and \(\pi\delta^2/\ell\le p_*/2\). For the radius-\(r_2\) offset disk the integrated numerator is
\[
 C\pi r_2^2+2\int_{|y-e|\le r_2}U\,d^2y-2\pi I_2 U(I_2).
\]
Here the edge value is zero, while \(\int_0^{I_2} f\,dI\ge I_1(I_1/2-I_e)>0\). The contribution from \(\alpha f\) is negative and the \(2v\) contribution, bounded above by \(2\delta^4\) per unit area, leaves a strictly negative numerator. Either invariant probability therefore obstructs a positive primitive on the entire marked sphere.

This is an analytical non-author replay at the scope of the frozen family, with the actual geometric first-hit and physical-time normalizations. It supplies neither an enclosure nor compact exterior zero exclusion for the original signed native pole.
