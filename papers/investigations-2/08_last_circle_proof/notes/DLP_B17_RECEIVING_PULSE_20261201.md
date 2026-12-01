# Changing a closed action on the physical receiving leg

1 December 2026, New York. Prepared for Edward B. Baker III with OpenAI Codex. E67 lead derivation. Selected lead retained, exact serving telemetry unavailable. Base `7c644bae2097` with [R30 physical attachment exchange](DLP_B17_ATTACHMENT_EXCHANGE_20261201.md) and [frozen R31 test](../research-progress/handoffs/DLP_R31_RECEIVING_PULSE_20261201.md). The compact side, full zero set, original positive central disk, frame and outside are the specified R30 ones. The modification is made strictly inside the physical attachment flowbox, where the original boundary already contains the receiving packet.

## An independently changed leg

Use the R30 seam disks \(S,B\) and put \(r_b=b/8\), \(A_b=\pi r_b^2\). In translated strip coordinates at the receiver put \(w=(x-L,\eta)\), \(J=|w|^2/2\). Use the correspondingly centered strip coordinates at \(S\). Before this change the section sends \(w\mapsto-w\) on both flights. Indeed the misaligned R28 drives are absent on \(B(c,b)\), the local half-turn is rigid, and the seam map is exactly a translation on the outer packet. All points in these two *distinct* packets return after two physical flights with common signed circulation \(A_0=2(C+V(0))<0\). The normalizing period still depends on the trajectory.

Choose an incoming subinterval \(0<\tau_1<\tau<\tau_2\) where \(\kappa=1\) throughout, so the old graph there is \(P=0\). Add exactly one vertical graph \(P=m(\tau) W(J)\). The time profile integrates to one, is nonnegative, smooth and compactly supported in this interval. The even-cutoff bump \(W\), its width \(v\), \(J_*=r_b^2/8\), and integer \(j\) are those of the frozen packet. A compactly supported normal flow gives the new marking on both sides, identical near the seam, remote packet rim and the outer cuts of the flowbox. After choosing \(j\), take \(v\) small enough for \(2\pi jv\|m\|_\infty\) to be strictly below the physical collar height. No transverse derivative bound is needed for a single smooth embedded graph. The unchanged attachment outside the pulse, full boundary, rounding and all zeros retain their markings.

The trace in the new graph is
\[
 dw_1\wedge dw_2 + m(\tau)W'(J)\,d\tau\wedge dJ.
\]
Thus the increasing-parameter angular speed is \(mW'\), while the physical flight towards \(\tau=0\) rotates by \(-W'\). On this section the two maps are now
\[
 S\longrightarrow B:\quad w\longmapsto -R_{-W'(J)}w,
 \qquad B\longrightarrow S:\quad w\longmapsto-w .
\]
There is one modified crossing per two flights. The ribbon still meets its known return tubes only at the seam. The pulse is entirely inside the transported receiving track and preserves its material rim and section flux. In particular both directions still exchange all \(A_b\) with the same marked attachment. On the common section the larger disk \(\phi(D_{R_L})\) and the two-packet union still return as sets. The old disk never returns at a positive iterate: the R30 transition at \(b<|y-c|<2b\) and its disjoint images are unaffected by the pulse inside the much smaller rigidly exchanged packets. At one turn the total exchanged area is still \(E\) from R30; redistributing points inside \(B\) does not change the image set.

To compute the action, use the R30 gauge on the two old tracks, extended to the new graph by the physical primitive. In the original coordinates near the receiving slab, the transverse primitive differs from \(\lambda(w)=[w,dw]/2\) by an exact linear term: in the matched centered chart, \(y-c=-be_1/2-w\), so \(\lambda(y-c)=\lambda(w)+d(bw_2/4)\). On this plateau, up to that exact term, the local primitive is \((a-p_*-P)d\tau+\lambda(w)\). The old trajectory reaches the receiving pulse with phase \(w_0\) and leaves with phase \(w_1=R_{-W'(J)}w_0\). Relative to the old incoming half-leg its action changes by
\[
 \Delta(J)+b(w_{1,2}-w_{0,2})/4,\qquad \Delta(J)=W(J)-J W'(J).
\]
The R30 outbound flight from the other disk uses the updated launch phase. All unpulsed half-leg actions for these packet trajectories equal \((C+V(0))/2\) in the R30 gauge. A different global primitive adds its actual exact endpoint difference on each leg, as at R30. In an interval of the receiving slab use the actual Gram density \(D_2(\tau,w)>0\) of the new graph in \((\tau,w)\) and elapsed time \(\int D_2(\tau,w(\tau))|d\tau|\). On the remaining legs use the R30 clock on the actual trajectory, including the fold and both seams. This also gives the time of every subarc at a physical footprint crossing. The two clocks need not have equal averages.

At any radius with integer \(W'(J)/(2\pi)\) the two-turn action is exactly
\[
                       A_2(J)=A_0+W(J)-J W'(J).
\]
The endpoint correction above vanishes there. In the unmodified local part the trajectory is the original R30 one, and both seam hits are once per flight. Distinctness of the two packets makes this a simple closed trajectory of **two** material turns. At \(J_*\) and on the central linear plateau the actual action is
\[
             A_0+2\pi jJ_*>\ell p_* .
\]
Three of its four material half-leg actions retain their old negative values in the specified gauge. The changed incoming half supplies the gain. Thus the sign is realized by an additional physical pulse on the receiving leg. Recurrence has changed even within the exchanged pair: where \(W'/(2\pi)\) is irrational the second return is an irrational rotation. At a rational radius with denominator \(q\), the true period is \(2q\) seam flights and the circulation equals \(q A_2(J)\), with phase endpoints telescoping.

On each cutoff flank the secant of \(W\) is \(+2\pi j\), and both endpoint derivatives are smaller. There are at least two interior radii per flank with \(W'=+2\pi j\). Each produces actual exchanged two-turn adverse orbits, since
\[
 A_2(J)\le A_0-2\pi j(J_*-2v)\le A_0-\pi jJ_*<0.
\]
The two-turn return on an annular subband has rotation governed by \(W'\) and unperturbed action \(A_0\). With both integrated heights zero its action formula therefore meets the *scalar* hypotheses proved in E.7 and yields an interior exchanged two-turn orbit with action at most \(A_0+2\pi(J_+-J_-)\). This is negative throughout the available packet widths, since \(A_0<2C\), \(2\pi(J_+-J_-)\le A_b<\pi R_L^2\), and \(a\ge128p_*\). The original geometric one-turn E.7 continues on the disjoint R28 annulus with its own \(C\) and edge hypotheses. The three old negative core orbits, old positive marked orbit and opposite-winding flanks keep their original clocks throughout both changes.

## The obstruction from the whole exchanged pair

For an arbitrary smooth time-dependent height \(H(\tau,w)\) on this one receiving slab, compactly supported in the interior of \(B\) and the time interval, define
\[
 \mathcal C_+(H)=\int_{\tau_1}^{\tau_2}\!\int_B H(\tau,w)\,d^2w\,d\tau
\]
in increasing chart coordinates. Each fiber map preserves area. In the outward action, phase-dependent endpoint gauges telescope after averaging over the complete pair. The extra signed numerator along a two-turn circuit, averaged over one launch packet, is
\[
 \frac{1}{A_b}\int\!\int_B \left(H-\tfrac12 w\cdot\nabla H\right)\,d^2w\,d\tau
           = \frac{2\mathcal C_+(H)}{A_b}.
\]
The equality uses the zero boundary height. The physical denominator is the area-average \(\overline T_2\) of the actual two-flight times. Thus there is an invariant probability of mean \((A_0+2\mathcal C_+(H)/A_b)/\overline T_2\) on the complete exchanged pair. This uses the sign for increasing \(\tau\) in the integral and decreasing \(\tau\) in the physical flight. Control of a single positive orbit does not determine this integral. Here \(\mathcal C_+(mW)=2\pi\int W(J)dJ=0\) by oddness, so the physical mean is strictly negative on the *exchanged trajectories themselves*. Their negative probability excludes a whole-boundary positive gauge even if independent core witnesses are disregarded. In fact for this explicit radial pulse the larger disk's integrated numerator also keeps its R30 value, as all changed trajectories in its material tubes cross the receiving slab only in this disk, once per receiving visit, and its signed height integral is zero. Its physical denominator is computed anew. [Area-measure derivation](DLP_B17_RECEIVING_DISK_MEAN_20261201.md) · [Pulse replay](../reviews/DLP_B17_RECEIVING_PULSE_REPLAY_20261201.md) · [Independent mean replay](../reviews/DLP_B17_RECEIVING_MEAN_REPLAY_20261201.md)

The frozen tests leave a quantitative next question. On a target preserving this two-packet circuit, a positive pair mean requires \(2\mathcal C_+(H)>-A_0A_b\). A positive least boundary action would also require changing the other adverse material components on that same ball. An independently known upper bound on allowable height times passage length could exclude a whole class of pulses. The present construction uses a thin graph with zero integral and gives no upper bound for arbitrary new attachment geometries.
