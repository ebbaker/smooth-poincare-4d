# E69 · Physical mean on the exchanged pair

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Requested helper setting GPT-6.2 Sol/ultra. Actual serving variant and effort unavailable. Base `7c644bae2097`, R30 request prefix `8b8123b19c55`, R31 request prefix `fcb299862299`, and R28 geometry prefix `0479709b777b`. This calculation is conditional on the embedded R30 geometry, true first-return transposition, its outward orientation and a physical receiving graph fitting the marked flowbox. [R30 exchange](../research-progress/handoffs/DLP_R30_ATTACHMENT_EXCHANGE_20261201.md) · [E69 scope](../research-progress/handoffs/DLP_R31_RECEIVING_PULSE_20261201.md) · [Folded physical clock](DLP_B17_ANNULAR_TWIST_MEASURE_20261201.md#physical-graph-area-and-both-legs)

## Return and action

Let \(D_b\) be the physical receiving disk of radius \(r_b=b/8\), and \(D_a\) the source disk of the same radius. Write \(w=(x-L,\eta)\) on \(D_b\), \(dA=dw_1\wedge dw_2\), \(\lambda=\tfrac12(w_1dw_2-w_2dw_1)\), and \(A_b=\pi r_b^2\). The old outward one-turn map is \(Q:D_a\to D_b\) on the source and \(Q^{-1}\) on the receiving disk. In centered packet coordinates each map is a half-turn and preserves its centered primitive. Indeed the packets stay at \(r<b\) in the \(c\)-centered rotation, which is \(\pi\) there. The rigid translation to the attachment preserves the centered primitive in the destination coordinates. The common section and both maps here are the physical R30 ones.

In the R28 undriven belt the old single-turn constant is \(C=\ell(9p_*/8-a)+\pi\delta^2\). With \(I=r^2/2\), the R30 increment on either packet before an endpoint term is \(V(I)-I\Theta(r)=V(0)\), since \(V'=\Theta=\pi\). Changing the center of the planar primitive adds an exact term. The R30 ambient Hamiltonian graph motion also adds only an exact term to the ambient primitive, by Cartan's formula. Consequently the two unpulsed turns have combined constant \(A_0=2(C+V(0))<0\). If the actual primitive restricts to the centered primitive plus \(dg_i\) on the section disk \(D_i\), the outward R30 actions are

\[
\begin{aligned}
 \mathcal A^0_a(z)&=C+V(0)+g_b(Qz)-g_a(z),\\
 \mathcal A^0_b(w)&=C+V(0)+g_a(Q^{-1}w)-g_b(w).
\end{aligned}
\]

The section derivatives of these actions follow from Stokes on a family of characteristic arcs. Centering the section primitives puts all variation into the displayed endpoint terms. Additive constants in \(g_a,g_b\) can be synchronized using either turn, since the closed unpulsed two-turn action is \(A_0\).

Now take any smooth physical receiving height \(P=H(\tau,w)\) with compact support in \(D_b^\circ\times(\tau_a,\tau_b)\), where \(0<\tau_a<\tau_b\) lie in the incoming \(\kappa=1\) plateau. The marked receiving flowbox contains the graph and the vertical segment joining it to \(P=0\) at each point. A strict bound within the two-sided height clearance suffices. The rest of the boundary and the outgoing passage stay fixed. On the graph,

\[
 \Omega=\omega_0+d\tau\wedge d_wH,
 \qquad \alpha=\lambda-H\,d\tau+df_H,
 \qquad \omega_0=d\lambda=dA .
\]

The exact term is the restriction of an actual local primitive difference. With \(\iota_{X_H}\omega_0=-d_wH\), the increasing characteristic is \(\partial_\tau+X_H\). The outward characteristic travels from \(\tau_b\) to \(\tau_a\). In positive traversal parameter \(t=\tau_b-\tau\) its planar generator is \(-X_{H(\tau_b-t,\cdot)}\). Write \(w_\tau\) for this backward solution from \(w_{\tau_b}=w\), and \(\Psi_H w=w_{\tau_a}\) for its endpoint. Smooth compact support away from the rim confines every trajectory to \(D_b\). The map preserves area and fixes a whole neighborhood of the rim. The remaining passage from \(\tau_a\) to the seam fixes the planar coordinates. The actual first returns are \(\Psi_H Q\) and \(Q^{-1}\). Thus the second return is \(\Psi_H\) from \(D_b\) and \(Q^{-1}\Psi_H Q\) from \(D_a\). The pulse graph has \(\tau\) strictly monotone in outward time and sits in the stipulated isolated incoming flowbox, so the new traversal adds no earlier hit of the common seam.

The signed increment in the centered chart primitive on the incoming segment is

\[
 S_H(w)=\int_{\tau_a}^{\tau_b}\bigl[H-\lambda(X_H)\bigr]\!\left(\tau,w_\tau\right)\,d\tau.
\]

The comparison with the old incoming segment starts at the same point. The changed endpoint at the seam contributes \(g_b(\Psi_H w)-g_b(w)\). Starting at \(w\in D_b\), first take the old \(D_b\to D_a\) turn and then the changed \(D_a\to D_b\) turn. The action on these two actual turns is therefore

\[
 \mathcal A_H^{(2)}(w)=A_0+S_H(w)+g_b(\Psi_H w)-g_b(w).             \tag{1}
\]

Any change of global primitive by \(df\) shifts (1) by one more endpoint difference \(f(\Psi_H w)-f(w)\). Each internal endpoint cancels between successive arcs, including the fold endpoints. The remaining difference vanishes on a closed two-turn orbit and integrates to zero against area on \(D_b\).

## Physical clock and area average

Let \(T_H(w)>0\) be the physical elapsed time of the two turns in (1). It is the sum of the old outgoing turn launched at \(w\) and the changed incoming turn launched at \(Q^{-1}w\). On each unchanged folded leg \(T_H\) uses the actual \(\int D(s,y(s))|ds|\) of that trajectory. On the changed patch the outward volume is \(-D_H\,d\tau\wedge dA\), so \(K_H=-(\partial_\tau+X_H)/D_H\). The added graph therefore uses \(\int_{\tau_a}^{\tau_b}D_H(\tau,w_\tau)d\tau\), with \(D_H\) the Gram density of the new graph. The old interval is replaced when summing elapsed times. These formulas remain valid where the projected base speed vanishes at a fold.

Start on \(D_b\), once per two turns. The invariant probability on the full exchanged pair is the pushforward of \(dA(w)\,dt_{\rm phys}\) for \(0\le t_{\rm phys}<T_H(w)\), divided by \(\int_{D_b}T_H\,dA\). The end identification preserves \(dA\), giving invariance in the physical time. This uses one representative disk and both turns. The equivalent construction using both equal disks and one turn has the same normalization.

Use the receiving-height convention

\[
 \mathcal C_H=\int_{\tau_a}^{\tau_b}\int_{D_b}H(\tau,w)\,dA\,d\tau,
 \qquad \overline T_H=\frac{1}{A_b}\int_{D_b}T_H\,dA.
\]

The Calabi integral of the outward generating Hamiltonian is \(-\mathcal C_H\) with the convention \(\iota_{X_F}\omega_0=-dF\). Area preservation at every intermediate \(\tau\) permits integrating \(S_H\) at a fixed receiving plane. There \(\lambda(X_H)=\tfrac12 w\cdot\nabla_w H\). Integration by parts has zero rim term and \(\operatorname{div}_w w=2\), so \(\int_{D_b}\lambda(X_H)\,dA=-\int_{D_b}H\,dA\). Dividing the resulting action integral by total physical time gives the exact normalized mean

\[
 \boxed{\displaystyle
 \int\alpha(K_H)\,d\mu_H
   =\frac{A_b A_0+2\mathcal C_H}{\int_{D_b}T_H\,dA}
   =\frac{A_0+2\mathcal C_H/A_b}{\overline T_H}.}                    \tag{2}
\]

In the outward generator convention, the numerator uses \(-2\) times its Calabi integral. The positive clock denominator leaves the sign of (2) equal to the sign of its numerator.

## Height threshold and the frozen pulse

A strictly positive whole-pair mean requires \(\mathcal C_H/A_b>-A_0/2\). In particular, let \(M(\tau)=\sup_{D_b}H(\tau,\cdot)\ge0\). Then

\[
 \int_{\tau_a}^{\tau_b} M(\tau)\,d\tau\le -A_0/2
 \quad\Longrightarrow\quad \int\alpha(K_H)\,d\mu_H\le0.
\]

A strict bound makes the mean negative. For a uniform height ceiling \(h_{\max}\) and pulse duration at most \(L_\tau\), \(L_\tau h_{\max}\le-A_0/2\) suffices. A uniform conclusion for all admissible heights from this threshold would require a quantitative bound on the product of attachment height clearance and incoming interval width. Independently, at each point in the fixed rim neighborhood the original R30 two-turn orbit persists with action \(A_0<0\). Thus even a positive whole-pair area mean would leave a negative physical orbit on this same pair.

For the prescribed \(H=m(\tau)W(J)\), \(J=|w|^2/2\), the map rotates by \(-W'(J)\) and \(S_H=W-JW'\). Since the even cutoff makes \(W\) odd about \(J_*\) on its symmetric interior support, \(\mathcal C_H=2\pi\int W(J)\,dJ=0\). Equation (2) gives \(A_0/\overline T_H<0\). At the selected radius \(W(J_*)=0\) and \(W'(J_*)=-2\pi j\), so the pulse rotates by a whole number of outward turns in the receiving plane. Its phase endpoint agrees exactly, and the full two-turn closed action is \(A_0+2\pi jJ_*>\ell p_*\). The positive closed action and the negative invariant area mean thus occur on the same physical boundary.
