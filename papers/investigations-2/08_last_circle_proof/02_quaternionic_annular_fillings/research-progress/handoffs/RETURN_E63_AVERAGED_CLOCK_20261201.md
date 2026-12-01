# QAF-E63 · Averaging the native clock defect

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E63 packet under B22 at checkout **e44375e3bdc3**. The [R23 request](REQUEST_R23_E61_E63_20261201.md), blob **02b5e0ec84aa6**, designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. The main project inputs are [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) **472a0bb38806**, [E39](RETURN_E39_MATCHED_REPLAY_20261201.md) **2b947eed319f**, [E43](RETURN_E43_CLOCK_AND_EXIT_20261201.md) **17922ae18302**, [E53](RETURN_E53_NATIVE_INPUT_20261201.md) **45a3c0026d3d**, and the [radial passage subsection](../../manuscript/radial_passage.tex) **0d8ef14135bd**. The calculation concerns the fixed smooth native member and its original orientation. No new realization was used.

## Exact defect on the physical cut

Keep the original twice-punctured minus Miller–Schupp specimen, \(q=((0,3),e_3)\), \(s=1/128\), \(I_0=s^2/2\), \(c=1\), \(D=B_{1/16}(e_1)\), \(D_0=B_{\theta_0}(n_c)\), the entire rounded held set \(C\), the original radial end and both framed attachments with their Cartesian cap germs. The old protected periodic tube is outside this box. Write \(A'=(h_{\tau_*}^{-1})^*A_{\rm seed}\) for the original E38 first-crossing realization, on the native compact exterior and its collar. Use its real positive exact curvature \(F\), and the physical chart
\[
 j(I,t,W)=e^{it}(\sqrt{2I-|W|^2},W),\quad W=x+iy,\quad
 Q=[-T,T]\times\overline B_L,\qquad
 \nu=dt\wedge dx\wedge dy .
\]
The unitary change in the \(q\)-chart preserves the normalization \(d\lambda=dI\wedge dt+dx\wedge dy\). The exterior end retains its original chiral normalization. The curvature test uses the positive square in the given physical orientation without any further self-duality constraint in the gate.

Write \(F=dI\wedge p+b\), \(\iota_X\nu=b\), and \(\kappa=p(X)>0\) on \(I=I_0\). At the faces and side the **full primitive** is \(I\,dt+\eta\), \(\eta=(x\,dy-y\,dx)/2\), on four-dimensional open neighborhoods. With \(R=(\partial_I F_{tx},\partial_I F_{ty})\) and \(X^\perp=(F_{yt},F_{tx})\), closedness \(\partial_I b=d_Qp\) and \(p_\perp(-T,W)=0\) give the exact signed defect and clock rate
\[
 \mathcal D(t,W)=X^\perp(t,W)\cdot\int_{-T}^{t}R(u,W)\,du,\qquad
 C_1(t,W)=\int_{-T}^{t} F_{It}(u,W)\,du,\qquad
 f=\kappa-\mathcal D=XC_1 .
\]
Here \(\mathcal D\) is the signed pointwise defect, and the integration is along a physical \(t\)-chord at fixed \(W\). A time average of this dot product uses the chord at each current trajectory point. E53's moved and unmoved chord enclosures are also valid under time integration. They give only a lower enclosure of the signed rate. [E53 clock and supports](RETURN_E53_NATIVE_INPUT_20261201.md#clock-bound-localized-to-the-moved-and-unmoved-chords)

## A finite-horizon certificate

Extend the field smoothly by \(X=\partial_t\) outside \(Q\) in the cylinder \(\mathbb R\times\overline B_L\). Extend \(\kappa=1\), \(\mathcal D=0\) and \(F_{It}=1\) there. The same formula for \(C_1\) then gives \(f=XC_1\) everywhere. Beyond the upper face \(C_1\) may carry a \(W\)-dependent additive term, and \(X\) has zero transverse component there. Denote the complete physical-time flow by \(\Phi_v\). Define
\[
 \begin{split}
 m(H)
 &=\min_{z\in Q}\frac1H\int_0^H
       (\kappa-\mathcal D)(\Phi_vz)\,dv\\
 &=\min_{z\in Q}\frac{C_1(\Phi_Hz)-C_1(z)}{H}.
 \end{split}
\]
There is full traversal on the ordered physical box if and only if \(m(H)>0\) for some finite \(H>0\). For the forward implication, let \(h_0\) bound remaining residence for every \(z\in Q\). Every orbit thereafter runs straight, so \(m(H)\ge 1-h_0\|f-1\|_\infty/H\) for \(H>h_0\). For the reverse implication, put \(\gamma=m(H)>0\). A trajectory surviving \(nH\) in \(Q\) has \(C_1(\Phi_{nH}z)-C_1(z)\ge nH\gamma\) by the \(n\) successive blocks. Taking \(nH\gamma>\operatorname{osc}_Q C_1\) forces all starting points to exit before \(nH\). Forward departure is through \(t=T\) by the literal face and side germs. In particular the E43 entry-disk horizon \(m_h=\min_w[t(\Phi_h(-T,w))-T]\) is positive for \(h>nH\). The literal extension makes \(m_h\ge h-nH\). Formula E53 also gives \(\operatorname{osc}_Q C_1\le 2T+4\theta_C\|F_{It}-1\|_\infty\). The argument over all starting points uses the whole compact box. Testing only that same strict average sign on entering labels would require a further comparison to the possible within-box increase in \(C_1\).

Equivalently the scalar test is
\[
 \max_{z\in Q}
 \frac{\displaystyle\int_0^H\mathcal D(\Phi_vz)\,dv}
      {\displaystyle\int_0^H\kappa(\Phi_vz)\,dv}<1 .
\]
The denominator is uniformly positive for a fixed \(H>0\). The smooth function \(\bar C_H=H^{-1}\int_0^H C_1\circ\Phi_v\,dv\) satisfies \(X\bar C_H\ge m(H)\) on \(Q\). For comparison on the original faces and side, use the E43 boundary-relative clock constructed from the measured flight times. The average \(\bar C_H\) need not itself equal \(t\) on those collars. On the full standard rays \(|W|\ge s\sin\theta_C\) the exact averaged rate is \(1\), the defect is zero, the time is \(2T\), and the absolute marked exit is the identity. [E43 traversal and relative clock](RETURN_E43_CLOCK_AND_EXIT_20261201.md#traversal-trapping-and-a-relative-clock)

This average can be certified by the two endpoint potentials. For example let \(K\) bound \(\|DX\|\) on the relevant part of the straight extension and \(L_C\) bound the Lipschitz constant of \(C_1\) on the compact region containing the tested start and terminal points. If \(z_i\) form an \(\epsilon\)-net of \(Q\) and \(\widehat{\Delta}_i\) enclose the computed increments to absolute error \(\eta_0\), a sufficient strict inequality is
\[
 \min_i\widehat{\Delta}_i>
 \eta_0+L_C(1+e^{KH})\epsilon.
\]
The Lipschitz constants follow from the fixed-time ODE estimate and the two evaluations of \(C_1\). Validated flow cells and interval enclosures of the endpoint potential give an alternative. This identity can avoid explicit evaluation of \(R\) for the average itself if effective \(X,F_{It}\) enclosures and appropriate validated flow data are available. The direct E43 entry-horizon test is another finite verification on the same field.

## Invariant probabilities

Let \(K_{\rm tr}\) be the compact core of complete orbits confined to \(Q\). If it is nonempty, every empirical probability \(\frac1H\int_0^H\delta_{\Phi_vz}\,dv\) for \(z\in K_{\rm tr}\) has subsequential weak limits as \(H\to\infty\), and any limit is invariant. For a continuous test function the change of its time average under any fixed shift \(a\) is bounded by \(2|a|\|\varphi\|_\infty/H\). This proves invariance. Conversely any invariant probability supported in \(Q\) is supported in \(K_{\rm tr}\) by invariance and continuity. On every such probability \(\mu\) one has
\[
 \int(\kappa-\mathcal D)\,d\mu=0,\qquad
 \int\mathcal D\,d\mu=\int\kappa\,d\mu>0 .
\]
Indeed the averaged bounded difference \(C_1\circ\Phi_H-C_1\) integrates to zero for each \(H\). This rules out \(m(H)>0\) for every finite \(H\). The probability can be supported on a set of zero \(\nu\)-volume, so the signed flux or the first moments of the almost-everywhere transiting rays do not determine this test.

One compact formulation also covers the case of empty core. Enlarge to \(Z=[-T-1,T+1]\times\overline B_L\) and slow the extended field only outside a neighborhood of \(Q\) by a smooth longitudinal factor positive for \(-T-1<t<T+1\) and zero on the two artificial terminal faces. Keep \(f=\kappa-\mathcal D=1\) on the added pieces. On this auxiliary complete flow every invariant probability is supported on \(K_{\rm tr}\) together with the two artificial faces. To verify this, take a smooth monotone function of \(t\) with derivative zero on \([-T,T]\) and strictly positive on the open added collars. Its derivative along the slowed field is nonnegative and strictly positive in those collars, and its invariant integral is zero. Invariance and the countable rational-time translates of the collars then exclude all points whose complete orbits reach the collars. Integration of \(f\) is therefore exactly the mass on the artificial faces. The minimum over all invariant probabilities on \(Z\) is \(1\) if the box traverses, and \(0\) if it traps. The minimum of the length-\(H\) time averages on \(Z\) converges to this minimum. For the upper bound integrate the averages against a minimizing invariant probability. For the lower limit take empirical probabilities at minimizing points for a sequence of growing horizons and pass to a weak limit, using the same shift estimate. This compactification is auxiliary. The bound used for the original marked exit is in physical time.

The separate E39 native control \(A''\) supplies a direct adverse test. In the rotated gate its additional tube has \(F=s^2(du\wedge d\phi+dt\wedge dv)\), \(u=r/s-1\), \(v=|W|/r-a_0\), \(a_0=\theta_0/128\). Writing \(\rho=|W|\), on \(I=I_0\) this gives \(b=s\,dt\wedge d\rho\), \(p=d\phi+(\rho/s)dt\), and \(X=(s/\rho)\partial_\phi\) in the physical volume \(\nu=\rho\,dt\wedge d\rho\wedge d\phi\). On the core \(t=0,\rho=sa_0\), its period in this time is \(2\pi a_0\) and \(\kappa=1/a_0\). Its uniform orbit probability has defect average \(1/a_0\), since \(C_1\) is single-valued along the circle. Thus the finite and invariant tests fail for this separate member with the same held data and flux. E39's folded traversing graph control has a finite horizon, so it satisfies the averaged test for sufficiently large \(H\) while its mixed projection fails the no-fold sign test. Neither control gives the native average on \(A'\). [E39 controls](RETURN_E39_MATCHED_REPLAY_20261201.md#second-periodic-germ-inside-the-small-gate)

## Native inverse data and the cap dependency

Put \(g=h_{\tau_*}^{-1}\), \(Y=g\circ j\), \(\Omega=dA_{\rm seed}\), \(L_a=Dg\,\partial_a j\), for \(a\in\{I,t,x,y\}\). In a source coordinate chart,
\[
 \begin{split}
 F_{ab}&=\Omega_Y(L_a,L_b),\\
 \partial_c F_{ab}
   &=(D\Omega)_Y(L_c)(L_a,L_b)+
       \Omega_Y(L_{ca},L_b)+\Omega_Y(L_a,L_{cb}),\\
 L_{ca}
   &=D^2g[\partial_c j,\partial_a j]+Dg\,\partial^2_{ca}j .
 \end{split}
\]
In particular \(\partial_I j=e^{it}(1/\sqrt{2I-|W|^2},0)\). Both transported columns include their normal components even for tangential coefficients. For the chosen relocation velocity \(V_\tau\), backward integration to \(0\) at the fixed first-hit parameter \(\tau_*\) gives the first variation \(\dot L_a=DV_\tau(Y)L_a\) and second variation \(\dot L_{ca}=DV_\tau(Y)L_{ca}+D^2V_\tau(Y)[L_c,L_a]\), with terminal values \(\partial_a j,\partial^2_{ca}j\). Both equations use the trajectory \(\dot Y=V_\tau(Y)\) with \(Y(\tau_*)=j\). Their derivatives include the cutoff derivatives in every direction and the chain rules at chart changes. The direct defect and exit variations use these orders, even though the integrated endpoint equality can avoid evaluating the mixed derivative in the clock test alone. [E53 inverse formula](RETURN_E53_NATIVE_INPUT_20261201.md#quantities-needed-from-the-inverse-map)

The closed physical subbox
\[
 [5\theta_0/16,3\theta_0/8]\times\overline B_{s\sin(\theta_0/16)}
\]
lies in the free sector outside the relocation aperture and inside the disk missed by \(C^+\). At the cut its angles lie in \([5\theta_0/16,7\theta_0/16]\). Compact separation from the actual relocation support keeps the identity inverse on an open four-dimensional neighborhood after reducing the radial width. There \(F\) is exactly the genuine seed curvature in physical coordinates. E38 supplies the literal held prescriptions, a positive formal jet in the free region, the existence of a genuine relative completion, a finite shrink-and-transport construction, and the first signed crossing by continuity. The frozen records through R22 and the R23 request contain no coefficient enclosure for the genuine seed even on this unmoved box. The records also give no coordinate data for the selected packing, arc velocities and cutoffs or an enclosure of \(\tau_*\). The named branch's computations directory contains its intake guidance only. The later comparison constructions are auxiliary. Substituting the formal alternating symbol or a comparator for the seed, or measuring a new first-crossing choice, would change the realization. The documented native measurement stops at this missing input. [E38 genuine completion and first hit](RETURN_E38_MATCHED_COMPLEMENT_20261201.md#full-native-match-and-exact-signed-flux) · [E53 unmoved subbox](RETURN_E53_NATIVE_INPUT_20261201.md#a-physical-box-in-the-unmoved-free-sector) · [R22 continuation](../../continuation-notes/RESUME_ONE_FREE_DISK_20261201.md)

If the bounded test were verified, a strict physical horizon \(h\) would give the absolute marked exit \(\psi(w)=\operatorname{pr}_W\Phi_h(-T,w)\). The terminal-time term in \(D_w\psi\) has zero transverse projection by the literal upper-face germ. With \(\|DX\|\le K_1\) one has \(\|D_w\psi\|\le e^{K_1h}\). The radial variation uses \(J'=(DX)J+\partial_I X\), \(J(0)=0\), with the same vanishing transverse terminal-time correction; its pullback by \((D_w\psi)^{-1}\) gives the relative radial scattering field. These derivatives require the genuine data just listed. The test gives neither mixed projection sign \(P_y>0\) nor an action cap by itself. On the fold-independent route, for an absolute support radius \(R_*>0\) with slack, the side-zero action obeys \(dS=\psi^*\eta-\eta\) and \(-\min S\le R_*^2 e^{K_1h}/2\) by integration out a radial segment to the fixed rim. Compare this bound or a measured action with the strict product budget \(\mathcal B_\Delta(R_*)\) on the actual rounded held profile and literal prism. That budget uses the short cap time and physical inward \(I\)-width. On either exit route the relative comparison needs the whole paired trace, the actual side and both face primitives, and the full collar and gauge match while protecting \(C\), the original end, attachments, and center of the filled comparator. The invariant-probability test concerns the native opening only. [E45 radial variation](RETURN_E45_RADIAL_SCATTERING_20261201.md#fixed-gate-and-moving-terminal-face-label) · [E55 held budget](RETURN_E55_HELD_BUDGET_20261201.md) · [E56 action bound and scope](RETURN_E56_R19_REPLAY_20261201.md#action-control-from-a-certified-horizon)

**Disposition.** The exact finite and invariant tests and the separate trapped control are checked. The genuine native realization data still block a numerical evaluation or an affirmative whole-gate horizon, absolute exit or energy on \(A'\). E40 and E41 retain their prerequisites.
