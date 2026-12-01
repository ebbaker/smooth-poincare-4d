# QAF-E111 · Displaced side heights and localized radial guards

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded analytical E111 under B23 on checkout
**634f5a9a4d50**, from the [R45 continuation](../../continuation-notes/RESUME_GRID_PASSAGES_AND_SIDE_FACE_FLUX_20261201.md)
**e14daa216386** and bounded lead task. Exact serving variant and effort
are unavailable. Main inputs are [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md)
**472a0bb38806**, [E57](RETURN_E57_ONE_DISK_REPLAY_20261201.md) **12152287c43a**,
[E59](RETURN_E59_INLET_FACTORIZATION_20261201.md) **80cc1450a497**,
[original E70](RETURN_E70_ISOFLUX_PATH_20261201.md) **4b76a0d54311**,
[E105](RETURN_E105_CORE_HEIGHTS_20261201.md) **8d84d7f7a7fb**,
[E109](RETURN_E109_STRIP_HOLONOMY_20261201.md) **f5270d2d8ebe**, and the
[side-face derivation](../../manuscript/side_face_flux.tex) **5100b72876d4**.
The results below are exact or conditional inequalities. No numerical field
data or substitute trajectories were used.

The original comparison admits exact straight side returns at displaced
inward heights over open sets of labels strictly inside the projected
angular disk at the cut. The placement alone certifies these patches.
The smaller projection of the actual field defect needs its own
measurement. A fixed-\(x\) radial guard test also reduces the trace
measurements to bulk integrals over guard windows and the reachable
part of the slab. A one-sided derivative bound in the same physical
box turns the area test into a cleared return for a prescribed height.

## Exact literal columns at an inward height

Keep the marked smooth oriented twice-punctured minus Miller–Schupp
specimen, E38 exterior \(A'\), same E57 ball \(B=B_U\) placed by E59,
and original E64/E70 path. The pole, end, both framed attachments
and cap germs, the comparison center \(J\), the complete rounded
\(C\), and the \(\eta\mp I_0\,da_b\) curved germs stay fixed.
Use \(s=1/128\), \(I=r^2/2\), \(I_0=s^2/2\), \(W=x+iy\),
and the positive physical chart
\[
 j(I,t,W)=e^{it}(\sqrt{2I-|W|^2},W),\qquad
 \lambda=I\,dt+(x\,dy-y\,dx)/2 .
\]
Use the actual E81/E105 compact side product
\(Q=[I_-,I_+]\times J_t\times J_x\times[a,b]\)
in the E59 inlet. Both radial margins, the cone and \(2I>|W|^2\)
clearances, literal lower and upper rims, time and \(x\) sides and
corners are part of this physical product. The later slot has its
own clearance \(d_*\) and duration \(2T_*\).
[Origins of the full side product](RETURN_E96_SIDE_RETURN_20261201.md#fixed-box-and-return-event)
· [E59 clearance and scaling](RETURN_E59_INLET_FACTORIZATION_20261201.md#placement-and-complete-closed-germs).

Let \(P_s=\pi_{t,x}\{(t,x,y):j(I_0,t,x+iy)/s\in\overline U\}\), the
projection of the closed angular aperture in this chart. At
\(r=\sqrt{2I}\), the corresponding projection is exactly
\[
 P_r=S_{r/s}P_s,\qquad S_k(t,x)=(t,kx).
 \tag{1}
\]
Indeed both physical components of \(W\) scale by \(r/s\) and \(t\)
is fixed. All aperture lifts lie inside the literal side product with
strict edge clearance. If desired the same criterion using the entire
angular projection is sufficient even when the physical \(y\) range
is smaller. A strict exclusion \((T,x)\notin P_r\) gives a four-dimensional
open literal neighborhood of the entire proposed line
\((I,T,x,y)\), \(a\le y\le b\), because this line is compact and \(A'=\lambda\)
on the relevant inlet. On that neighborhood \(B=\lambda\) by the
genuine E57 prescription. The line is therefore the actual trajectory
of \(\iota_Z dB=-dx\), at unit \(y\)-speed. The first upper hit is
\((I,T,x,b)\) at time \(b-a\), with exact signed radial distances
\(I-I_-\), \(I_+-I\). Strict exclusion gives an open interval of such
heights about \(I\), as well as an open patch of launch labels.

There is a nonempty region of new guaranteed launch labels for any
allowed nonempty \(U\). Choose a sign \(\epsilon\) so that
\(M=\max_{P_s}\epsilon x>0\), possible because the aperture has interior
in a regular chart. Choose any \(I_*\in(I_-,I_0)\) and let
\(k_*=\sqrt{I_*/I_0}<1\). For each \(\beta\in(k_*M,M)\),
\[
 \mathcal P=\pi_{t,x}\{(t,x,y):j(I_0,t,x+iy)/s\in U\}
                \cap\{\epsilon x>\beta\}
 \tag{2}
\]
is nonempty and open. The projection of the open aperture is dense in
\(P_s\), which proves nonemptiness also when the extremum is achieved
on its boundary. The supremum of \(\epsilon x\)
over \(P_{\sqrt{2I_*}}\) is \(k_*M\). Thus every label in \(\mathcal P\)
returns at \(I_*\). A compact patch strictly inside (2) lies a positive
distance inside \(P_s\) and inside the all-height angular projection
\(\bigcup_{I\in[I_-,I_+]}P_{\sqrt{2I}}\). Its return is exact irrespective
of how narrow a collar of either angular boundary is used in E105.
At the flat height \(I_0\), each label in (2) has a physical point of
its candidate \(y\)-column in the open aperture. The realized field
at that point can still be literal.

The same placement gives a relative launch graph on the whole portion
of the base \(\epsilon x>\beta\). Set \(D_*=I_*-I_0<0\). Use
\(D(T,x)=D_*\chi_t(T)\chi_x(x)\) there, with nonnegative smooth cutoffs
valued at most one. Require \(\chi_t=1\) on a neighborhood of the
time projection of \(P_s\) and zero near the time faces. Require
\(\chi_x=1\) for \(\epsilon x\le M\) within this region, and place its
transition strictly above \(M\), before the physical outer \(x\) face.
The literal E59 margins permit both choices. At plateau points
\(\epsilon x>\beta>k_*M\) gives exclusion at \(I_*\). Wherever
\(\chi_t<1\), the time coordinate is outside \(P_s\) at all radii.
Where \(\chi_x<1\) and the time lies in the aperture projection,
\(\epsilon x>M\) excludes every \(P_r\) at the used inward heights
\(I\le I_0\). Thus the graph has exact straight returns throughout
this region with \(U_{\rm out}=D\), \(V=T\), and \(\tau_+=b-a\).
The two radial interpolations can now run from \(I_0\) to \(I_0+D\)
and back at fixed physical \(t=T\) inside the genuine lower and
upper \(y\)-rims. They use radii only in \([I_*,I_0]\), with
both original clearances. If \(I=I_0+\rho(Y)D(T,x)\) with stationary
joins, their trace is
\(dx\wedge dY+\rho D_x\,dx\wedge dT-\rho'D\,dT\wedge dY\).
The slice coefficient is one and the running mixed integral is
\(-\rho D\), returning to zero at the final edge. The two rim
envelopes and the inward column envelope \(\max(0,D,D,0)\) vanish
in the E105 identity clock. The outward envelope is at most
\(|D_*|\) if the later slot instead has a finite two-sided cutoff.
The side-normalized action is zero since the raw integral of
\(B(Z)\) is \(x(b-a)/2\). This regional graph has zero launch
germs near the adjacent physical faces. A comparison or fold on
the complementary labels is a separate input.
[E105 rim and signed column tests](RETURN_E105_CORE_HEIGHTS_20261201.md#a-common-retiming-of-the-displaced-graph).

The support projection of \(Z-\partial_y\) can be smaller than the
all-height projection in (1). A patch from (2) reaches its interior
if the genuine defect projects there from some other height. That
membership is unmeasured. The explicit coverage is a geometric
reduction of the allowed residual. A pointwise sharper version tests
\((T,sx/r)\notin P_s\) over all tested inward radii and uses the entire
open set of heights that pass the strict exclusion.

## Localized fixed-\(x\) loss bound with two tunable guard windows

Write \(F=dB=dI\wedge p+b_{\rm ang}\), \(q=F_{ty}\), and
\(h=F^2/(2\,dI\wedge dt\wedge dx\wedge dy)>0\). On fixed \(x\)
the physical elapsed-time field has components
\((q,-p_y,p_t)/h\) in \((I,t,y)\), preserves \(h\,dI\,dt\,dy\),
and the lower entry measure is \(dI\,dT\). Choose disjoint closed
guard windows \(G_-=[l_0,l_1]\) and \(G_+=[u_0,u_1]\) of positive
length with \(I_-<l_0<l_1<u_0<u_1<I_+\). A launch neighborhood
\(N\) is contained in \((l_1,u_0)\times\operatorname{int}J_t\).
For \(H>b-a\), choose a closed interval \(J_H\subseteq J_t\)
containing all these launches and every point they reach through
time \(H\) before radial exit from \([l_0,u_1]\) or upper hit.
For example expand the time projection of \(N\) by \(H M_t\) to
both sides and intersect with \(J_t\) when \(|p_y|/h\le M_t\)
on the outer slab. A verified reachable tube can further narrow
the domain of integration. Use both boundary signs even when the
reachable time interval has artificial, nonliteral endpoints.

For any \(j_\pm\in G_\pm\), stop a launch at its first radial
touch, its strict upper hit, or time \(H\), whichever occurs first.
At a simultaneous upper hit and radial touch count a loss. By
the radial-face area formula, failed launches in \(N\) with first
radial contact have area at most the two outgoing flux integrals
over \(J_H\times[a,b]\). The incidence map to the lower entry
has Jacobian \(|q|\). Tangencies contribute zero projected area.
For labels still inside at \(H\), swept tubes are disjoint and
use at least volume \(H\) times their area. Also each such tube
integrates \((1-Z^y)_+\) with respect to elapsed time to at least
\(H-(b-a)\), whether or not its side coordinate turns. The smaller
of the volume and speed-deficit bounds applies to the late area.
These deductions use the physical lower entry measure at this same
\(x\). [E109 area and grazing replay](RETURN_E109_STRIP_HOLONOMY_20261201.md#fixed-x-side-leakage-and-speed-defect).

A bulk sufficient test follows by averaging over independently
uniform choices in the two guard windows. The probability that a
radius value is between selected guards is the piecewise linear
weight
\[
 w(I)=
 \frac{|G_-\cap(-\infty,I]|}{|G_-|}
 \frac{|G_+\cap[I,\infty)|}{|G_+|}.
\]
It equals one on \([l_1,u_0]\), zero outside \([l_0,u_1]\) and
is affine on each guard window. Denote integration in \(t,y\)
over \(J_H\times[a,b]\) by \(\int_R\). Define
\[
 \begin{split}
 L^{\rm win}_x(H)&=
 \frac{1}{|G_+|}\int_{G_+}\!\int_R[q]_+\,dt\,dy\,dI+
 \frac{1}{|G_-|}\int_{G_-}\!\int_R[-q]_+\,dt\,dy\,dI ,\\
 V_x^w&=\int_{l_0}^{u_1}\!w(I)\!\int_R h\,dt\,dy\,dI ,\\
 D_x^w&=\int_{l_0}^{u_1}\!w(I)\!\int_R(h-p_t)_+\,dt\,dy\,dI ,\\
 E_x^{\rm win}(H)&=L^{\rm win}_x(H)+
      \min\!\left(\frac{V_x^w}{H},\frac{D_x^w}{H-(b-a)}\right).
 \end{split}\tag{3}
\]
The averaged upper bound on bad entrance area is at most (3),
by Fubini and the inequality between an average of minima and
the minimum of the averages. Consequently
\(E_x^{\rm win}(H)<|N|_{dI\,dT}\) guarantees that some guard pair
leaves a good launch in \(N\). The original radial clearance of
this launch is at least
\(d_g=\min(l_0-I_-,I_+-u_1)>0\) up to its upper hit. The guard
widths, \(J_H\) and \(H\) are choices in the strict test. When
\(J_H=J_t\), literal boundary Stokes permits replacing each
signed face contribution by half the full face \(L^1\) norm
before averaging. When \(J_H\) is truncated, use the positive
parts in (3) or the full truncated \(L^1\) norms as majorants.
Localized signed cancellation need not hold.

For a centered test at \((I_c,T_c)\), take \(N\) to be the launch
ellipse \(\|S(\delta I,\delta T,0)\|_2<r_e\), where
\(S=\operatorname{diag}(s_I,s_t,s_y)\) has positive scales and its
third coordinate is the physical \(y\). Its true incoming area is
\(\pi r_e^2/(s_I s_t)\). Use a short physical upper overshoot
\(0<\gamma\) inside the literal upper rim that is available at
the used radii. On a convex enclosure containing the two
compared flights and the intervening line segments, let
\(\kappa\ge0\) bound the maximum eigenvalue of
\(\operatorname{Sym}(S D_{I,t,y}Z\,S^{-1})\), including the
literal tail. This one-sided bound gives
\(\|S(\Phi_\ell v-\Phi_\ell u)\|_2\le e^{\kappa\ell}
\|S(v-u)\|_2\) by differentiating the squared difference and
integrating the derivative along the segment between the two
points. If an enclosure smaller than the full original box
is used, include its bootstrap clearance. The tests
\[
 E_x^{\rm win}(H)<\frac{\pi r_e^2}{s_I s_t},\qquad
 r_e e^{\kappa(H+\gamma)}<\min(s_I d_g,s_y\gamma)
 \tag{4}
\]
prove return for the center. In fact follow a good neighbor to
its upper hit by \(H\) and then another physical time \(\gamma\)
in the literal rim. Up to the center's first exit, (4) keeps it
strictly between its original radial faces. The literal time
and lower-side collars preclude any exit there, and the
overshoot forces the center across the upper face. If the
center hits first, the same estimate already gives both radial
clearances to that hit. Thus its true elapsed time is positive
and at most \(H+\gamma\). This proof uses the physical \(y\)
used in the deficit and does not use \(y\) as a clock inside
the box. Strict uniform tests on compact launch labels can
supply returning intervals for the E105 graph and first-jet
box analysis. A single successful test decides the center and
an open neighborhood by transverse persistence.

## Provenance and remaining readout

The E57 construction supplies \(B=(g^{-1})^*B_0\), with \(B_0\)
an existential genuine positive completion and \(g\) the
chosen comparison relocation at the first root of the marked
flux. For \(z=j(I,t,x+iy)\) and \(w=g^{-1}(z)\), the relevant
coefficients use \(dB_0(w)\) on the full columns
\(D(g^{-1})_zDj\,\partial_i\). Differentiating the physical
field for (4) additionally uses the first curvature derivative
of \(B_0\) and the second differential of \(g^{-1}\).
Even where that relocation is literally the identity, the
genuine free \(dB_0\) remains a required input. The relative
open theorem preserves the held genuine jet and supplies a
positive completion. Its free formal symbol gives no enclosure
for the free genuine coefficients. E57's fixed scalar flux
\(\pi^2s^4\) gives neither of the signed absolute integrals
in (3) nor the derivative in (4). E59's native inlet certifies
the literal region used in (1) through (2). The E38 native
coefficient and relocation evidence concerns the original
exterior and leaves its own nonliteral region unmeasured.
The E64 and E70 endpoint at this comparison has the same
\(B\). The separated pulse comparisons described in E96 and
E102 use their own fields. [E57 completion and first root](RETURN_E57_ONE_DISK_REPLAY_20261201.md#relocating-comparison-volume-outward)
· [E105 genuine coefficient readout](RETURN_E105_CORE_HEIGHTS_20261201.md#physical-field-and-the-first-unavailable-datum).

The additional actual return is precisely the angularly
certified regional graph above. The remaining labels need
enclosures of \(q,h,p_t\) and a physical flow-variation
bound, or verified returning boxes with compatible height
intervals. After such a selection, its folded exit and both
physical rim and later-slot budgets still need a common
clock test or a bounded absolute inverse. Full return on the
original comparison, the complete seam, E40 and E41, and
recognition of the named specimen remain open.
