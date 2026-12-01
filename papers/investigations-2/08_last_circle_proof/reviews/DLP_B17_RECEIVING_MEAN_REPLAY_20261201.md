# Physical-time mean of the two exchanged packets

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Independent non-author check DLP-E70 on base `7c644bae2097`. Actual serving variant and effort are unavailable. Inputs are the [frozen receiving pulse](../research-progress/handoffs/DLP_R31_RECEIVING_PULSE_20261201.md) (SHA-256 prefix `fcb299862299`), the [frozen attachment exchange](../research-progress/handoffs/DLP_R30_ATTACHMENT_EXCHANGE_20261201.md) (`8b8123b19c55`), and the [original folded-trace action](../notes/DLP_B17_SECOND_FACE_ACTION_20261201.md). This calculation uses the prescribed embedded incoming flowbox and the verified transposition of the two physical seam disks in the smooth oriented Riemannian boundary.

For any smooth receiving height \(h(\tau,w)\) whose graph is realized in the fixed flowbox and whose support is strictly inside the incoming collar and away from the packet rim, the invariant probability of the exchanged pair has physical mean
\[
 \int \alpha(K)\,d\mu
 =\frac{A_0+(2/A_b)\int h\,d\tau\,d^2w}{\overline T_2},
 \qquad A_b=\pi r_b^2,\qquad A_0=2(C+V(0)),
\]
where \(\overline T_2>0\) is the area mean of the actual two-leg elapsed time. The prescribed odd radial pulse has zero height integral and retains a strictly negative pair mean. It raises the closed action of the selected radius above \(\ell p_*\), and each taper contains strictly negative two-turn returns.

## Old transposition and the new first-hit maps

Use \(S\) for the source disk with centered coordinates \(u=(x+b/2,\eta)\), and \(Q\) for the receiving disk with centered coordinates \(w=(x-L,\eta)\). Both have area \(A_b\) and radius \(r_b=b/8\). Before the attachment Hamiltonian, the two local packets lie where \(r<b\), the old R28 drive vanishes, and \(V(I)=V(0)+\pi I\), \(I=|y-c|^2/2\). The two pulses of total integral one give outward angular increment \(-\pi\) about \(c\). In the physical ribbon the attachment map translates the exterior packet by \(L-b/2\) and fixes the source. The centered old maps \(B:S\to Q\) and \(A:Q\to S\) therefore both have matrix \(-\mathrm{Id}\), in particular \(BA=\mathrm{Id}_Q\).

On the incoming side of \(Q\), the original graph is \(P=0\) because \(\kappa=1\) there. Add \(P=h(\tau,w)\), with support in \(0<\tau<\tau_+\) inside this plateau. The trace becomes
\[
 dw_1\wedge dw_2+d\tau\wedge d_wh,
\]
with positive material generator \(X=\partial_\tau+\mathcal J\nabla_wh\), \(\mathcal J(w_1,w_2)=(-w_2,w_1)\). With outward parameter \(\xi=\tau_+-\tau\), the planar motion has Hamiltonian \(-h(\tau_+-\xi,w)\) in the convention \(\iota_{X_H}(dw_1\wedge dw_2)=-dH\). It is area-preserving and stationary near the rim. Thus the incoming trajectory stays in the receiving disk, crosses the pulse once, and reaches the unchanged seam after a strictly decreasing \(\tau\) passage. Write \(\mathcal P\) for its planar map from \(\tau_+\) to zero. The first return out of \(S\) is now \(\mathcal P B\). The full outgoing leg from \(Q\) to \(S\) remains \(A\), since the pulse is confined to the positive-\(\tau\) incoming side of \(Q\). The second return on \(Q\) is \(\mathcal P BA=\mathcal P\). On \(S\) it is the conjugate \(A\mathcal P B\). These are first-hit statements on the verified exchanged packets: outside the pulse the old trajectories and their first-hit geometry apply, and within it the flowbox meets the common section only at the seam.

## Two-turn action and endpoint terms

Let \(\lambda(z)=\det(z,dz)/2\). In the pre-attachment charts the rotating quadratic height and its primitive contribution cancel. Recenter at \(c\), using \(\lambda(y)=\lambda(y-c)+d\det(c,y-c)/2\). The signed numerator in one decreasing material turn for a packet orbit is the old annular term plus \(\int f(s)(V-IV')ds=V(0)\). Exact terms from the recentering and the R26 map contribute only seam endpoints. The R30 Hamiltonian pullback adds an exact primitive difference, and the induced maps on packet coordinates are rigid. Consequently there are functions \(\beta_S,\beta_Q\) on the two packets such that the primitive on each seam disk is \(\lambda(\text{centered phase})+d\beta\) and the old actions on the two legs are
\[
 \begin{split}
 a_{SQ}(u)&=C+V(0)+\beta_Q(Bu)-\beta_S(u),\\
 a_{QS}(w)&=C+V(0)+\beta_S(Aw)-\beta_Q(w).
 \end{split}
\]
The seam functions here are restrictions of the same endpoint correction, including the R30 exact pullback term, along each original one-turn leg. In particular summing the two old legs gives exactly \(A_0\) at every phase. [Original folded primitive and decreasing-time sign](../notes/DLP_B17_SECOND_FACE_ACTION_20261201.md#signed-rates-and-both-traversals)

The receiving flowbox primitive is \(-P\,d\tau+\lambda(w)+dU\) for a smooth \(U\), since the box is contractible. The exact restriction \(U(0,w,0)\) agrees with \(\beta_Q\) up to a constant. For a launch phase \(w\) at \(\tau_+\), denote the incoming planar path by \(w_\tau\). The new arc contributes the integral
\[
 \mathcal B_h(w)=\int_0^{\tau_+}
    \left(h-\tfrac12 w_\tau\cdot\nabla_wh\right)(\tau,w_\tau)\,d\tau
\]
plus its exact endpoints. The sign follows from integrating \(-h\,d\tau+\lambda(w)\) along decreasing \(\tau\). Subtract the old corresponding arc with constant phase \(w\). The entry phase and primitive value coincide, and the difference of exit endpoints is \(\beta_Q(\mathcal P w)-\beta_Q(w)\). Thus a two-turn itinerary starting at \(w\in Q\) has action
\[
 \mathcal A_2(w)=A_0+\mathcal B_h(w)+\beta_Q(\mathcal P w)-\beta_Q(w).
\]
At a fixed point of \(\mathcal P\) the two-turn action is exactly \(A_0+\mathcal B_h(w)\). For any periodic phase the endpoint differences telescope over its closed iterate. Individual open-leg actions retain their gauge-dependent endpoints.

## Area integral and physical normalization

Let \(T_{QS}(w)\) be the old outward time of the leg from \(Q\), and \(T'_{SQ}(Aw)\) the new outward time from its source hit. On the pulse arc the time is \(\int_0^{\tau_+}D_h(\tau,w_\tau)d\tau\), with \(D_h>0\) the actual graph density in \(|d\tau\,dw_1\,dw_2|\); the signed outward volume has negative coefficient in these coordinates. The rest of the legs uses the original metric on their actual images, including the folded part. Set
\[
 T_2(w)=T_{QS}(w)+T'_{SQ}(Aw),\qquad
 \overline T_2=\frac1{A_b}\int_Q T_2(w)d^2w.
\]
Suspending area from \(Q\) with this return time gives the probability \(d^2w\,dt/(A_b\overline T_2)\) on the two-leg flow domain. Its seam gluing uses \(\mathcal P\), which preserves area, so the probability pushed into the full boundary is invariant. The construction counts each leg once. The measure of either leg need not be one half because physical elapsed times can differ.

Each intermediate phase map preserves area and the disk. Therefore the endpoint term integrates to zero, and integration by parts on a fixed receiving disk gives
\[
 \int_Q\mathcal B_h\,d^2w
  =\int_0^{\tau_+}\!\int_Q(h-\tfrac12 w\cdot\nabla_wh)\,d^2w\,d\tau
  =2\int_0^{\tau_+}\!\int_Q h\,d^2w\,d\tau.
\]
The boundary term vanishes by the height's support condition. With the outward planar Hamiltonian \(-h\), the correction is \(-2\operatorname{Cal}(\mathcal P)\), where the Calabi integral here is the time integral of that zero-near-rim Hamiltonian against \(d^2w\), without normalization by area. This proves the displayed physical mean. It is the same for every primitive of the trace on the full boundary, since their differences on the marked three-sphere are exact. Equivalently one can start from the disjoint union of both seam disks, use its area \(2A_b\), and suspend one hit at a time. This halves the per-hit numerator and the area-mean elapsed time together.

If \(h\le\epsilon\) and its time support has length at most \(\Delta\tau\), then the numerator is at most \(A_0+2\epsilon\Delta\tau\). The bound excludes a positive mean when \(\epsilon\Delta\tau\le -A_0/2\), and gives a strictly negative mean under strict inequality. A fixed small enough collar controls all such admitted heights. Finite clearance by itself needs a quantitative comparison with \(-A_0/2\) to draw this sign conclusion. In the prescribed pulse, the height integral gives the sign directly.

## The odd radial pulse

For \(h(\tau,w)=m(\tau)W(J)\), \(J=|w|^2/2\), the radius is constant, \(\int m=1\), and \(\mathcal P\) rotates by \(-W'(J)\). Thus \(\mathcal B_h=W-JW'\). Where \(W'/(2\pi)\in\mathbb Z\) the true two-turn closed action is exactly \(A_0+W-JW'\). The two seam disks are disjoint, so each such orbit requires both legs for its first return to its starting point. At \(J=J_*\), write \(\nu=2\pi j\). Then \(W=0\), \(W'=-\nu\), and minimality of \(j\) gives
\[
 \ell p_*< A_0+\nu J_*\le \ell p_*+2\pi J_* .
\]
On either taper the secant slope of \(W\) is \(+\nu\) while the two endpoint derivatives are zero and \(-\nu\) in the respective order. The derivative is strictly greater than \(\nu\) somewhere on each taper, hence crosses \(\nu\) at least twice there. At those radii the return has outward increment \(-\nu\) in the receiving disk and
\[
 A_0+W-J\nu\le A_0+\nu(2v-J_*)<A_0-\nu J_*/2<0 .
\]
Here \(A_0<0\) because \(C<0\) and \(V(0)<0\). The support is in the receiving interior and \(W\) is odd about \(J_*\), so \(\int h\,d\tau\,d^2w=2\pi\int W(J)dJ=0\). The pair's probability has mean \(A_0/\overline T_2<0\), which obstructs a positive primitive on this full marked boundary. The conclusion uses only the specified pair, receiving flowbox and signed clock.
