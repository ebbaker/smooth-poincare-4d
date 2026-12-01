# A closed return annulus across the limiting height

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead retained, actual serving variant and effort unavailable. Input commit `9e102441525e`, specifically the detuned, extra-clockwise specimen of [B45](SCALAR_INTERFACE_20261130.md). Fix that specimen, its original entrance section and its parameters before choosing any small width below. [Issued B46 comparison](../research-progress/handoffs/REQUEST_INTERFACE_EXCHANGE_20261130.md)

The changed two-visit return transports exactly \(2\varepsilon\) of transverse area in each direction across B45's limiting scalar height \(s\). The former annulus \([s,v]\) leaks. On the same section the larger annulus \([s-d,v]\) returns onto itself, has positive action on both boundary circles, and suspends to a probability with strictly negative mean. Its negative sign can be localized further. The narrow invariant layer containing both crossing lobes has positive action on every complete pair of visits. Its invariant complement in the larger annulus has strictly negative mean.

## The two physical passages

Keep the oriented smooth Riemannian puncture, marked pole and signed coefficient in \(\Lambda_p^-\), the exact self-dual form \(\Omega=d\alpha\), and the parametrized compact ball containing the full twisted zero circle \(Z\) and interior spanning disk \(\Delta\). Keep its cap, line, attaching collar and end. On the tube lift oriented by \(dt\wedge dx_1\wedge dx_2\wedge dz_{\rm ax}\), use \(b=e-t,\ h=z_{\rm ax}\rho^2,\ f=\rho^2/2-z_{\rm ax}^2,\ a=P/\ell,\ P=\int_Z\alpha>0\). The deck identification is \((t,\phi,h,f)\mapsto(t+\ell,-\phi,-h,f)\). In the tube representative \(\alpha_0=(a-f)dt-h\,d\phi\) a graph \(f=F(b,\phi,h)\) has primitive \((F-a)db-h\,d\phi\), transverse area \(d\phi\,dh\), section primitive \(\lambda=-h\,d\phi\) and flow equations \((\phi',h')=(F_h,-F_\phi)\). All angle maps below use their continuous ODE lifts. [Taubes, §1, equations (1.1)–(1.3)](https://arxiv.org/pdf/math/9901142#page=2) · [Tube, primitive and marking](SWEPT_TUBE_BALL_20261130.md)

The number \(s>0\) is the lower end of simultaneous equality with the pulse-stage scalar graph for all base times of both visits and every azimuth in the connected family below \(v\). The smooth physical graph continues through \(s\); the attachment-side coefficients can depend on azimuth. At the B45 extra-turn slope \(\gamma\), including detuning, the unedited pair action at \(s\) in this gauge is the constant \(A_s=A_0(s)+C-s\gamma>0\). The interval just above \(s\) has an affine B45 insertion, no active B44 material kick, and scalar drift endpoints. The B45 integral on \(D_0=S^1\times[s,v]\), normalized by its area, is \(<-943P/960\). These are prior estimates on this fixed specimen. [B45 geometry](../reviews/SCALAR_INTERFACE_GEOMETRY_20261130.md) · [Positive edge and negative area](SCALAR_INTERFACE_20261130.md)

Choose \(0<b_0<b_1<\ell\) in an open first-gap tail **after** the two old compact insertion supports and the steering ramps. Let \(U_{i,j}\) denote the physical B45 characteristic passage from \(b=i\) to \(b=j\). The new Hamiltonian will live in inlet coordinates of this tail. Set
\[
 B=U_{0,b_0},\quad P_\tau=U_{b_0,b_0+\tau},\quad D=b_1-b_0,\quad
 E=U_{b_1,\ell},\quad V=U_{\ell,2\ell},\quad S=V E P_D .
\]
Thus \(B\) includes the first pulse, its actual rounded excursions and both old insertions. \(E P_D\) takes a **material** inlet label to the second inlet. \(V\) includes the second pulse at that inlet, its gap and any B43 steering encountered there. Below \(s\) evaluate each \(U\) by the equations for the actual B45 graph on the indicated segment. In particular its height change is \(-\int F_\phi\,db\) along that segment. There is no use of the continued algebraic profile to evaluate either visit. The finite compact family at \(s\) is transverse in increasing \(b\), so smooth dependence extends these passage maps and their inverses locally on both sides. On all of \(D_0\) the old passages are those of B45. The fresh slab at each \(\tau\) has a positive vertical conormal on its compact working patch, a signed graph collar, and positive distance from competing sheets and the protected sets. Shrink the material band once so its full \(P_\tau\)-image stays in that patch, away from the other marked flights and the deck mate in the second gap. These facts follow by compactness from the old passages and their separation at the limiting circle. [Two-sided continuation](SCALAR_INTERFACE_20261130.md) · [Physical clearance and retraces](../reviews/LOWER_ANNULUS_CLEARANCE_20261130.md)

## Two traces of one section circle

Write \(C_y=S^1\times\{y\}\), \(l=s-d\), \(D_d=S^1\times[l,v]\). For every sufficiently small \(d>0\), in the fresh slab's material coordinates
\[
 B(C_l)=\{(\psi,g(\psi))\},\qquad S^{-1}(C_l)=\{(\psi,j(\psi))\}.
 \tag{1}
\]
Indeed, on a full one-sided interval at \(s\) both maps take \(C_y\) onto itself by rotations, since both old slabs have their indicated endpoints there. The angular projection on the limiting circle has derivative one. Local inversion and degree one give single all-phase graphs for \(y\) close to \(s\). Their graph functions depend smoothly on \((\psi,y)\) and equal \(y\) on the scalar side. Taylor expansion at \(s\) therefore gives, for any fixed \(m,N\),
\(\|g-l\|_{C^m}+\|j-l\|_{C^m}=O_{m,N}(d^N)\).
At \(v\) the prefix and suffix likewise take the circle onto the corresponding horizontal circle. Their annular images are the regions between these graph boundaries, by invertibility and agreement on the original annulus.

Let \(p(z)\) be the actual line integral on \(B\), and \(q(y)\) that on the unedited physical passage \(S\) from its material inlet \(y\), including \(P_D\). Variation of the characteristic integral gives \(dp=B^*\lambda-\lambda,\ dq=S^*\lambda-\lambda\), since \(d\alpha\) annihilates the path tangent on the boundary. Both raw actions are single-valued on the cylinder; angular winding is included in each integral. Thus both oriented curves (1) have \(\lambda\)-period \(-2\pi l\), so
\[
 \int_0^{2\pi}g\,d\psi=\int_0^{2\pi}j\,d\psi=2\pi l .
 \tag{2}
\]
This exact equality is what permits a periodic correction. Define the periodic zero-mean function \(M\) by \(M'=g-j\). Its \(C^m\) norm is \(O_{m,N}(d^N)\) for every fixed \(m,N\).

## Cleared edit and complete return

Fix a height unit \(d_*>0\) within the smooth comparison scale. Put \(\varepsilon=d^3/d_*^2,\ c_d=4\varepsilon\). Take smooth radial cutoffs \(\eta_i\) equal to one for \(|h-i|\le d/8\), zero for \(|h-i|\ge d/4\), between zero and one, for \(i=l,s\), by rescaling a fixed cutoff. Take a fixed compact cutoff \(\chi\) equal to one on a slightly larger band than \([l,v]\) for all these \(d\). It can taper within the cleared heights. Use
\[
 H_d(\psi,h)=c_d\chi(h)+M(\psi)\eta_l(h)
                       +\varepsilon\cos\psi\,\eta_s(h).
 \tag{3}
\]
With a nonnegative smooth time bump \(w\) of integral one supported in \((0,D)\), add \(w(\tau)H_d(P_\tau^{-1}(\phi,h))\) to the **actual** physical graph and install its deck copy. For small \(d\) the pedestal dominates both terms, the vertical displacement is below half the signed collar width, and the graph change tends uniformly to zero with its first derivatives. In particular \(\varepsilon/d\to0\) controls the cutoff slopes. A vertical collar isotopy equal to the displacement throughout the swept range carries the original parametrization and fixes \(Z,\Delta\) and the protected markings. The old B45 positive exterior cycle has finitely many material inlets strictly below \(s\) on this fresh slab by side preservation. The lower taper of \(\chi\) can be fixed above these labels before taking \(d\) small, preserving this cycle and its real lift as well. [B45 outer cycle](../reviews/SCALAR_INTERFACE_OUTER_20261130.md)

Write \(\Phi^\theta\) for the Hamiltonian flow of (3) in inlet coordinates and \(\theta(\tau)=\int_0^\tau w\). A launch \(z\) reaches \(y=Bz\), follows \(P_\tau\Phi^{\theta(\tau)}y\), exits at \(P_Dy'\) with \(y'=\Phi^1y\), and enters the second pulse at \(E P_Dy'\). Its final point is
\[
 R_d z=V(E P_D y')=S\Phi^1 Bz .
 \tag{4}
\]
The next pair starts at that actual endpoint. Near the interface, \(P_D\) and \(E P_D\) take \(C_s\) onto itself and have height derivative one there by smoothness from the scalar side. Thus a downward crossing exits and enters the second pulse strictly below \(s\); an upward crossing does both strictly above it. The suffix integrates the true graph along that new trajectory. Physical heights during a pulse or a rounded excursion can vary. At the base times of the deck copy the changed trajectories miss its negative material support. At \(s\) there is a strict separation on the original path, and both sides near \(s\) retain it; the rest of the original annulus keeps the old separation. This justifies using the unedited \(V\) in (4).

At the lower boundary the entire segment from \(g\) to \(j\) lies in the \(\eta_l=1\) plateau. Its angle stays fixed and its height is \(g_\theta=(1-\theta)g+\theta j\). The upper boundary stays at \(v\). Thus \(B D_d=\{g\le h\le v\}\) moves precisely onto \(S^{-1}D_d=\{j\le h\le v\}\). Both maps are invertible, proving \(R_d D_d=D_d\). The lower edge need not be a rigid rotation; the actual angular map there is (4) with lower material exit \((\psi,j(\psi))\).

By contrast, both \(B\) and \(S\) carry the horizontal divider \(C_s\) onto itself and preserve its two sides locally. Any trajectory of the edit crossing there starts within \(\varepsilon\) of \(s\) and stays on the cosine plateau, since the lower matching support is disjoint and \(2\varepsilon<d/8\). On this plateau the exact material endpoint is \((\psi,h+\varepsilon\sin\psi)\). Below-to-above inlets satisfy \(\sin\psi>0,\ s-\varepsilon\sin\psi<h<s\); above-to-below inlets satisfy \(\sin\psi<0,\ s<h<s-\varepsilon\sin\psi\). Pull back through \(B\) and use \(S^{-1}(C_s)=C_s\) at the other end. Each lobe has unnormalized section area \(2\varepsilon\) for the **complete** return. This uses the sides of both true maps, without assigning the suffix a constant height below \(s\). A section gauge supported on an open outgoing image below \(s\) can change the raw one-pair integral over \(D_0\), whose uniform area no longer suspends as an invariant probability.

The old scalar rational-phase test uses the rotation of the reference being tested. If its increment is \(2\pi m/q_0\) in lowest terms and \(C_h^{\rm hit}\) is the pulled-back set of phases meeting the change in one old pair, exposure of every old orbit requires \(\bigcup_{i=0}^{q_0-1}(C_h^{\rm hit}-2\pi i m/q_0)=S^1\). The pedestal covers all material phases of the old scalar reference on \([s,v]\) already on the first encounter. The actual B45 images \(BD_0=D_0\) are also all reached, including the height-changing B44/B45 trajectories. Near \(s\) on the B45 affine plateau the old pair increment is \(2\pi r(h)+\gamma\). A rational old first-period lift is \((-2q_0\ell,2\pi m)\); positive entrance heights exclude an odd deck return. Neither phase coverage nor (4) asserts that those rational cycles close after the edit.

## Primitive, moving-boundary terms and physical time

On the fresh **background** slab the pullback by \((\tau,y)\mapsto(\tau,P_\tau y)\) is \(\lambda+dL\), with \(L(0,y)=0\). Its derivative is the inlet area form and the time cylinder retracts to the inlet. Equivalently \(L(\tau,y)\) is the raw integral on the background track to \(P_\tau y\). On the changed slab add \(wH_d\,d\tau\). Thus its contribution is \(L(D,y')-L(0,y)+I(y)\), where \(I(y)=\int_0^1(H_d-h\,\partial_hH_d)(\Phi^\theta y)\,d\theta\). The physical action for (4) is
\[
 A_d(z)=p(z)+I(Bz)+q(\Phi^1 Bz).
 \tag{5}
\]
Here \(q(y')\) already contains \(L(D,y')\) once. The angular integral in \(I\) uses \(-h\,d\psi\) on the real lifted path. A gauge change adds the potential at the true terminal point minus that at launch.

For unnormalized area write \(N_d=\int_{D_d} A_d\,d\phi\,dh\) and \(N_0\) for the *unedited* B45 integral on \(D_0\). Area preservation at each stage gives the exact difference
\[
 N_d-N_0=\int_{S^1\times[l,s]}p
 +\int_0^{2\pi}\int_{j(\psi)}^s q(\psi,h)\,dh\,d\psi
 +\int_0^1\iint_{g_\theta\le h\le v}(H_d-h\,\partial_hH_d)\,d\psi\,dh\,d\theta .
 \tag{6}
\]
The two added physical regions have area \(2\pi d\) each by (2). Their integrands are smooth and bounded for the fixed specimen. For each \(\theta\) the last area integral equals
\[
 2\iint_{g_\theta\le h\le v}H_d
 -\int_0^{2\pi} vH_d(\psi,v)\,d\psi
 +\int_0^{2\pi}g_\theta(\psi)H_d(\psi,g_\theta(\psi))\,d\psi .
 \tag{7}
\]
An internal division at the transported old edge \(s+\theta\varepsilon\sin\psi\) contributes opposite edge terms on its two sides. Formula (7) retains the physical lower and upper terms. The pedestal gives \(2\pi(v-l)c_d\). The cosine gives zero total since its entire height support is interior and its angular mean vanishes. The matching term integrates in \(\theta\) to \(-\int_0^{2\pi}gM\,d\psi\). In fact \(\int_{g_\theta}^v\eta_l\,dh\) is a constant minus \(g_\theta\) on the plateau, \(\int M=0\), and \(\int (j-g)M=-\int M'M=0\). This term can have either sign in the estimate. This accounts also for the different physical suffixes chosen by the two crossing lobes.

For a finite-width check put \(w_0=v-s\) and let \(M_p,M_q\) bound \(|p|,|q|\) on the two added physical regions. Since \(\int M=0\), a sufficient condition for a normalized numerator \(<-3P/4\) is
\[
 d(M_p+M_q+3P/4)+(w_0+d)c_d+
      \|g-l\|_\infty\|M\|_\infty
       < (223/960)P w_0 .
\]
It follows from (6) by multiplying the desired inequality by \(2\pi(w_0+d)\). Smoothness bounds the first two passage actions on a fixed collar, so the left side tends to zero.

As \(d\downarrow0\), (6) gives \(N_d/|D_d|\to N_0/|D_0|<-943P/960\). In particular for all sufficiently small positive \(d\) the new normalized numerator is still \(<-943P/960\), using the strict fixed-specimen margin. For \(dm_d=d\phi\,dh/|D_d|\) let \(T_d(z)\) be the time of (4) for the actual outward field \(\iota_K\nu=\Omega|_{\partial V_d}\). In the tube graph coordinates integrate on each physical track
\[
 J_F\,db=\frac{\sqrt{D_N+F_b^2+F_\phi^2/\rho^2+\rho^2D_N F_h^2}}{D_N}\,db,\qquad D_N=\rho^2+4z_{\rm ax}^2 .
\]
Use the true inlet of each visit including the two changed endpoints on the first gap. Compact transverse passages give a positive finite roof. Integrating the time measure from launch to return and normalizing gives an invariant probability because the integral of a flow derivative is the section average of its endpoint difference. Its mean and hence the whole-boundary upper bound are
\[
 \min_{\mu\ {\rm invariant}}\int\alpha(K)\,d\mu
 \ \le\ \frac{N_d/|D_d|}{\int T_d\,dm_d}
 \ <\ \frac{-943P}{960\int T_d\,dm_d}<0 .
 \tag{8}
\]
On the fixed compact passages \(\rho,D_N\) have positive lower bounds and the fresh graphs are uniformly \(C^1\)-close to the background. Together with the bounded prefix and suffix clocks this gives one \(T_{\max}<\infty\) with \(T_d(z)\le T_{\max}\) for all these \(d,z\). In particular the upper bound \(-943P/(960T_{\max})\) is uniform in \(d\), while (8) uses each changed ball's own roof. On its boundary \(S^3\) differences of trace primitives are exact, so this probability obstructs an outward positive primitive. [Physical clock](ROUNDED_JOINT_PASSAGE_20261130.md) · [Invariant-action criterion](ENCLOSING_BALL_AND_ACTION_20261129.md) · [McDuff, Theorem 5.2 and Note 5.3](https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf#page=18)

Take \(k=s+d/2\) in the B45 scalar-side affine strip. Both physical passage maps take \(C_k\) onto itself, (3) is constant near it, and \(C_l,C_k,C_v\) are invariant for (4). Uniformly on \([l,k]\), (5) tends to \(A_s>0\) as \(d\downarrow0\): \(p,q,B,S\) are the actual smooth maps, \(\Phi^\theta\) tends uniformly to the identity, and \(\|H_d\|_{C^1}\to0\). For small \(d\) every pair in this layer has raw tube action \(>A_s/2\). The upper circle \(C_v\) has its former positive pair action plus \(c_d\). Thus both enlarged endpoints have positive suspended action for every invariant endpoint probability. All iterates of either crossing lobe remain in the positive layer. Subtracting its positive unnormalized numerator from \(N_d<0\) gives a strictly negative numerator for the invariant \([k,v]\), which carries its own negative suspension. On \([k,v]\) the pedestal is constant and both steering cutoffs vanish at the fresh slab. Here (4) even equals the old B45 section map, (5) is the old action plus \(c_d\), and (8) still requires the new roof. This locates a negative probability away from the crossing lobes. Any ergodic invariant probability giving positive mass to the suspension of this layer is carried by it and has positive mean.

## Other marked trajectories

* On the continued \(L\) phase the held label \(z'=\Phi_{H_i}^{5/4}z\) exits the rounded ramp at \(P_{\rm ramp}\Phi_{B_{\rm sh}}^\sigma i_1(z')\) and reaches second inlet \(S_\sigma^{\rm ang}Tz'\). Its mate exits at \(P_{\rm ramp}i_3(z')\) and reaches \(Tz'\); subsequent pure retraces start at their actual inlets. On a retrace the steered path \(P_b\Phi_A^{v(b)}\xi\) restores its real exit and the interior steering integrals cancel. The hold carries \(L(b_+,z')-L(b_-,z)+I_{H_i}\); the angular shift costs \(-h_*\sigma\) once. Both \(L\) flights miss (3) and keep positive first-period actions at lifts \((-2\ell,-2\pi(n+N))\). [Both physical ramps and primitive](INWARD_CUTOFF_20261130.md)
* The guarded \(R\) orbit enters at \(\pi/2\) and \(\pi/2-\pi n/2\bmod 2\pi\). Its restored first-tail height is above this support. For even \(n\) its first lift is \((-2\ell,-\pi n-2\pi N)\); for odd \(n\) it visits the two \(\pi\)-translated inlets on the next pair and first closes at \((-4\ell,-2\pi n-4\pi N)\). Its positive raw action counts every pair, its period sums the actual flight times. [B43 winding and timing](TWO_GUARD_SUPPORT_20261130.md)
* The original transverse section disk \(D_r\) reaches the \(L\) guard at this slab. It retains its map \((X_D,Q_D+S_{\rm late}'(h_D))\) and raw action \(A_{\rm in}+S_{\rm late}(h_D)-h_D S_{\rm late}'(h_D)\). Its marked interior closed launch still has first lift \((-2\ell,-2\pi n)\) and raw action \(<-3P/4\). The embedded spanning disk \(\Delta\) with its radial collar on \(Z\) stays in the compact interior throughout the graph isotopy. [Disk and degree margins](SECTION_DISK_AND_FINITE_RETURN_20261130.md) · [Same-graph disk action](../reviews/TWO_GUARD_FINAL_REPLAY_20261130.md)
* Both controls use the same completed Gerig puncture and affine insides \(|Z_G|^2+|W_G-d_G|^2\le2+h_\pm\), \(h_+=(a_G+\delta_G)d_G^2,\ h_-=0\). Retain the term \(2d_G b'_G(Q)d\Re W_G\wedge\alpha_{\rm std}\) in \(d(b_G(Q)\alpha_{\rm std})\) on the translated boundary. With \(P_G=\kappa_G\epsilon_G^2,\ U_G=P_G\delta_G d_G^2,\ \tau_G=\pi\sqrt2/(\kappa_G\sqrt{\epsilon_G})\), the positive control has two successive negative raw steps and all invariant means \(\ge3U_G/(8\tau_G)>0\). The other has a simple closed orbit with raw action \(P_G[-\pi a_Gd_G^2+O(d_G^4)]<0\) on its own first period. These inherited estimates are in the two controls' physical clocks. [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938v3#page=3) · [Taubes, (2.6)–(2.7)](https://archive.intlpress.com/site/pub/files/_fulltext/journals/mrl/2006/0013/0004/MRL-2006-0013-0004-a006.pdf#page=3) · [Matched control calculation](TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md)

The widths are existence bounds depending on the fixed smooth marked input. The argument uses the actual attachment-side graphs without requiring their numerical profiles or an invariant annulus deeper in the attachment. A single cosine without the lower matching correction would require separate evidence of closure at \(l\). Recognition on arbitrary smooth type and the native and same-current measurements retain their separate hypotheses. [Owner handoff](../continuation-notes/INTERFACE_EXCHANGE_20261130.md)
