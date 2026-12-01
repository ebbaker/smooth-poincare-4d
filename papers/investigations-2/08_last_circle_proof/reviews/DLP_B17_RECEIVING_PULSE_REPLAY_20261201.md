# Independent replay of the receiving pulse

1 December 2026, New York. Prepared for Edward B. Baker III with OpenAI Codex assistance. E68 is a bounded non-author calculation. The packet requests Sol 6.2/ultra. Actual serving model and effort are unavailable. Base `7c644bae2097`, [R30 frozen request](../research-progress/handoffs/DLP_R30_ATTACHMENT_EXCHANGE_20261201.md) (`8b8123b19c55`), [R31 frozen request](../research-progress/handoffs/DLP_R31_RECEIVING_PULSE_20261201.md) (`fcb299862299`), [R26 trace and actions](../notes/DLP_B17_SECOND_FACE_ACTION_20261201.md) (`451bf2fc03dc`), and [R28–R29 geometry and actions](../notes/DLP_B17_ANNULAR_TWIST_20261201.md) (`0479709b777b`). The identifiers in parentheses are SHA-256 prefixes.

**Conditional on R30.** Assume the actual R30 smooth embedded ball, common transverse seam, decreasing physical time, embedded receiving flowbox on the original attachment, and exact first-hit exchange of the two whole packets by the prescribed R30 maps. These hypotheses require the separate R30 geometry replay. With them, the R31 deformation gives a positive closed two-turn action on its selected radius and strictly negative closed actions on both tapers. The whole exchanged pair still has a negative invariant physical mean. Each conclusion concerns the stipulated physical patch and its saturated packet suspension.

## Packet maps and confinement

The source and outer packet disks have radius \(r_b=b/8\), centers separated
from the R30 rotation center \(c=-R e_1\) by \(b/2\), and lie in
\(|y-c|\le 5b/8<b\). Their trace lies in the undriven part of the buffered
rotating chart and is disjoint from the R28 twist near the positive axis.
On their R30 trajectories \(V(I)=V(0)+\pi I\), with \(I=|y-c|^2/2\) and
\(V(0)<0\). The material angular advance is \(+\pi\) on one turn because
the two frozen height pulses have total integral one. The outward advance
is \(-\pi\), giving the same half-turn involution.

In the receiving box the Hamiltonian \(\kappa(\tau)G\) has vector field
\(\kappa'G\partial_P+\kappa X_G\), with \(X_G=(-G_\eta,G_x)\) in the
\((x,\eta)\) coordinates. Its image of \(P=0\) is the graph
\(P=\kappa'G\) in the physical transverse labels since \(G\) is preserved
by its own spatial flow. Where \(G=-(L-b/2)\eta\) the spatial part is a
translation to the marked receiving packet at \(x=L\) on the seam.
The source disk lies in the part where \(G=0\).
On the incoming side physical time runs from positive \(\tau\) to zero,
so \(\kappa\) rises to one in that direction. On the outgoing side it falls
back to zero and reverses the translation. In the frozen seam coordinates
\((-y_1-R,-y_2)\) use relative phase \(w\) at the source center and use
\(w=(x-L,\eta)\) at the receiving center. Under the R30 first-hit hypothesis,
both unpulsed flights have map \(w\mapsto-w\).

The R31 graph edit is \(P=m(\tau)W(J)\) on the incoming \(\kappa=1\) region,
where \(J=|w|^2/2\). Its height is bounded by \(\|m\|_\infty 2\pi jv\).
It is supported at \(J\le J_*+v<5r_b^2/32<r_b^2/2\) and strictly away
from the seam in \(\tau\). The specified compact plateau allows a vertical
ambient height flow realizing this graph, extended by the identity. It
fixes the seam and all protected data outside the receiving patch. On the
graph, with \(\theta\) the polar angle of \(w\), the trace is
\(dJ\wedge d\theta+mW'\,d\tau\wedge dJ\) and its increasing material
field is \(X=\partial_\tau+mW'\partial_\theta\). Thus \(J\) is constant
and the outward angular advance is \(-W'(J)\). Every modified path stays
in the same receiving disk and the outgoing side is untouched. With
\(S\) the source seam disk and \(B\) the receiving seam disk, the true
first-hit maps and the two-flight maps are
\[
 \begin{split}
 F_{SB}(w)&=-R_{-W'(J)}w, & F_{BS}(w)&=-w,\\
 F_{BS}F_{SB}(w)&=R_{-W'(J)}w, &
 F_{SB}F_{BS}(w)&=R_{-W'(J)}w.                                      \tag{1}
 \end{split}
\]
Both preserve the measured section area \(d^2w\), of total mass
\(A_b=\pi r_b^2\) on each disk. The change is a physical turn before the
receiving hit, with no relabeling of the seam. Confinement in the specified
incoming box preserves the first-hit structure assumed from R30.

## Physical clock and primitive endpoints

Use the outward volume \(\nu\) and \(\iota_K\nu=\Omega|_{T\partial}\).
With \(\rho=\sqrt{\det g_{\rm phys}}\) in the receiving Darboux coordinates,
the pulled-back volume there is \(-D\,d\tau\wedge d^2w\), where
\[D=\rho\,|d(P-mW)|_{g_{\rm phys}}>0.\]
This follows by contraction with the outward normal on the graph, whose
positive side is increasing \(P-mW\). Thus \(K=-X/D\) and the elapsed
pulse time is \(\int D\,|d\tau|\) along its actual path. The unchanged
sections use the physical Gram density of the R30 embedding, and on the
R26 part its material parameter remains regular through folds of the
projected base. Denote the full positive elapsed times by \(T_{SB}(w)\)
and \(T_{BS}(w)\), using the respective starting phases. Starting at
\(S\), the two-flight time is
\(T_2(w)=T_{SB}(w)+T_{BS}(F_{SB}(w))\). A closed orbit on a two-flight radius
has this physical period. [R26 physical volume and leg convention](../notes/DLP_B17_SECOND_FACE_ACTION_20261201.md#transported-trace-and-physical-clock)

In the R30 annular chart the old primitive in rotating coordinates is
the baseline longitude term, the added \(-f(s)V(I)ds\), and
\(\lambda(y-c)\), up to a single-valued exact term, where
\(\lambda(z)=\det(z,dz)/2\). The old quadratic height cancels the rotating
term of \(\lambda(y)\). The base outward circulation is
\(C=\ell(9p_*/8-a)+\pi\delta^2<0\) with original longitude period \(\ell a\).
The added
packet height adds \(\int f(V-IV')ds=V(0)\) on either flight. The R30
Hamiltonian adds only a primitive coboundary to these old physical
circulations because \(\mathcal L_{X_H}\alpha=d(\alpha(X_H)-H)\) when
\(d\alpha=\Omega\) and \(\iota_{X_H}\Omega=-dH\). To align the primitive
on both seam disks with \(\lambda(w)\), write the old center-relative
coordinate there as \(a_\pm+w\) with opposite offsets \(a_\pm\).
The additional linear potential \(\det(a_\pm,w)/2\) has the same value
at the two old flight endpoints, since the offsets and phases both
reverse. Hence in the packet coordinates the restriction of a boundary
primitive to each seam disk is \(\lambda(w)+dE_S\) or \(\lambda(w)+dE_B\),
and the old actions are \(B_0=C+V(0)\) plus the corresponding difference
of endpoint values. All boundary primitives have this form because their
differences are exact on the marked three-sphere. [Old primitive and the two physical legs](../notes/DLP_B17_SECOND_FACE_ACTION_20261201.md#signed-rates-and-both-traversals)

The physical primitive on the receiving box can be written as
\(-P\,d\tau+\lambda(w)+d\Psi\). This absorbs the center displacement
\(\lambda((L,0)+w)-\lambda(w)=(L/2)d\eta\) into the exact term. On the seam
\(d_w\Psi=dE_B\), up to an irrelevant constant in the potential. Along
the edited graph the outward non-exact increment over the pulse is
\(\int m(W-JW')d\tau=W-JW'\), with the integral taken over the support
in increasing parameter after accounting for the outward minus sign.
The primitive endpoint changes precisely from the old receiving phase
to the phase in (1). This gives the two exact flight formulas
\[
 \begin{split}
 A_{SB}(w)&=B_0+W(J)-JW'(J)+E_B(F_{SB}(w))-E_S(w),\\
 A_{BS}(w)&=B_0+E_S(F_{BS}(w))-E_B(w).                               \tag{2}
 \end{split}
\]
In particular the pulse changes the scalar part of the incoming flight
only. The full closed circulation uses the telescoping endpoints.
Each open flight still depends on the chosen gauge.

## Closed actions and the full-pair probability

For \(J>0\), a radius closes in exactly two flights when
\(W'(J)\in2\pi\mathbb Z\), since the two seam disks are disjoint. These
circles are once-covered under the R30 first-hit hypothesis. The action on
such a circle is
\[
 A(J)=A_0+W(J)-JW'(J),\qquad A_0=2B_0<0.                             \tag{3}
\]
The center is also a two-flight return with value \(A_0\). On the bump
plateau \(W'=-2\pi j\), and the pulse makes relative angular winding
\(+j\) in outward time. At \(J_*=r_b^2/8\), and in fact throughout that
plateau, (3) is \(A_0+2\pi jJ_*>\ell p_*\) by the frozen choice of \(j\).
In a gauge that extends \(-E_S\) and \(-E_B\) from the two disjoint seam
disks, the incoming flight has action \(B_0+2\pi jJ_*>0\), and the
outgoing flight has the unchanged negative action \(B_0\).

For either transition write \(x=(J-J_*)/v\). The function \(x\chi(x)\)
has secant slope \(-1\) on \([1/2,1]\) and derivative \(1\) and \(0\) at
its two endpoints. Its derivative is strictly below \(-1\) somewhere in
that interval and crosses \(-1\) at least twice. By evenness of the
derivative this holds on the reflected transition as well. At those
radii \(W'=+2\pi j\), the pulse winds by \(-j\), and (1) again closes in
two flights. On both tapers \(|W|\le 2\pi jv\) and \(J\ge J_*-v\), so
\[
 A(J)\le A_0+2\pi j(2v-J_*)<A_0-\pi jJ_*<0.                       \tag{4}
\]
This estimate includes the positive value of \(W\) on the inner taper.
The intrinsic mean on each of these closed orbits is its signed action
divided by the phase-dependent physical period.

The full-pair physical probability is obtained by suspending \(d^2w\)
on the source through both flights and multiplying by elapsed physical
time along the paths. The area-preserving hits and the invariance of
\(\nu\) under \(K\) make this measure invariant. Normalize by
\(Z=\int_S T_2(w)d^2w>0\). The last endpoint difference in the sum of
(2) integrates to zero by (1). With \(J_b=r_b^2/2\), the numerator is
\[
 A_0 A_b+2\pi\int_0^{J_b}(W-JW')\,dJ
   =A_0 A_b+2\pi\left(2\int_0^{J_b}W\,dJ-[JW]_0^{J_b}\right)
   =A_0 A_b.                                                        \tag{5}
\]
The endpoint term vanishes by support and \(W\) is odd about \(J_*\) on
its symmetric support. Thus the exact physical mean is \(A_0 A_b/Z<0\).
The signed numerator is preserved under this pulse, while the physical
time normalization uses the new embedding. Every permitted gauge has
the same mean. If the stipulated larger returning section contains
the full pair, its return remains area-preserving and its own integrated
circulation numerator receives the same zero increment. The surviving
R28 and R29 measures away from this receiving box are unchanged by R31.

For a smaller circular band with two positive edge radii at which \(W=0\),
the same suspension with sectional weight \(J^{-2}\) has signed numerator
\(2\pi A_0(1/J_--1/J_+)\). This follows from
\((W-JW')/J^2=-(W/J)'\). Its constant is the two-flight \(A_0\), while
surviving R29 one-turn bands still use their own \(C\). The negative full-pair
probability already precludes a positive boundary primitive on the
conditional target with the verified physical exchange.
