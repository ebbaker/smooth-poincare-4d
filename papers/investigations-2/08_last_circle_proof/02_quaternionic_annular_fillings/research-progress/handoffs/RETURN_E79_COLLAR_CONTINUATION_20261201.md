# QAF-E79 · Continuation of a swept physical collar

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed analytical check under B23 at **acbb589e2087** with the R28–R31 working inputs. The [E79 freeze](REQUEST_R32_E79_20261201.md), blob **04cd1c4103a6**, designates GPT-6.2 Sol/ultra. Exact serving settings are unavailable. Inputs are [E67](RETURN_E67_MOVING_CUT_20261201.md) (**2b62d0b6fbf2**), [E70](RETURN_E70_ISOFLUX_PATH_20261201.md) (**4b76a0d54311**), [E71](RETURN_E71_CHORD_DRIFT_20261201.md) (**939493e97ed5**), [E72](RETURN_E72_RADIAL_BARRIERS_20261201.md) (**1b09400ca5c3**) and the [E78 terminal interval](RETURN_E78_TERMINAL_INTERVAL_20261201.md) (**383af7298dcb**).

An admissible closed collar at parameter \(v\) transfers to every later collar whose inward and outward enlargements under a zero-gauge bridge fit strictly inside the earlier width. One smooth relative gauge suffices on the original path, and the proof controls all points of the closed collar. This gives an unconditional initial interval from the actual E57 ball, a conditional join to the E78 terminal interval, and a necessary rate of width loss at any first failure. The bridge estimates have yet to carry the original comparator through the entire path.

## Fixed band and signs

Keep the original positive \(q\)-marking of the smooth oriented twice-punctured minus Miller–Schupp specimen, its native pole and both attachments and cap germs, the whole rounded \(C\), and the comparison center \(J\). Use the same E70 smooth positive path of real primitives \(A_\tau\), \(0\le\tau\le1\), from the actual E57 comparison \(B_U\) to the fixed E38 exterior \(A'\). Let \(I=r^2/2\), \(I_0=s^2/2\), \(s=1/128\), and choose the fixed tested band
\[
 \mathcal K=[I_-,I_+]\times S^3,\qquad I_-<I_0<I_+ .
\]
The smooth positive path is defined on a neighborhood of \(\mathcal K\). The sweeps under test remain compactly in its open radial interior. Equivalently one may allow a larger actual open path band for a previously certified sweep, while taking all bridge bounds on a tested band containing its centered terminal collar. Near the changing region use the E59 physical \((I,t,W)\) chart. The full angular support of the path variation lies in a buffered first box through the band. Relative gauges have common compact support in the interior of that box. The flow is zero where the primitive is fixed and the gauge vanishes, including the held complement and the common face and side collars. These supports miss the later slot, \(C\) and \(J\).

Write \(A_\tau=q_\tau\,dI+a_\tau\), \(F_\tau=d_xA_\tau=dI\wedge p_\tau+b_\tau\). With positive slice density \(\nu\), equal to \(dt\wedge dx\wedge dy\) in the first box, let \(\iota_{Y_\tau}\nu=b_\tau\), \(h=p_\tau(Y_\tau)>0\), and \(g=(\partial_\tau a_\tau)(Y_\tau)\). The Moser field advances the original path in increasing \(\tau\) by
\[
 \iota_{X_\tau^f}F_\tau=-\partial_\tau A_\tau+d_x f_\tau,\qquad
 dI(X_\tau^f)=\frac{-g+Y_\tau f_\tau}{h} .
\]
The radial formula follows by evaluating on the slice kernel \(Y_\tau\) and is independent of its positive normalization. In the backward variable \(u=w-\tau\) the speed is \((g-Y_\tau f_\tau)/h\). Thus for the zero gauge use
\[
 M_-(\tau)=\max_{\mathcal K}[-g/h]_+,\qquad
 M_+(\tau)=\max_{\mathcal K}[g/h]_+,\qquad
 M(\tau)=\max_{\mathcal K}|g/h| .                                    \tag{1}
\]
Here \(M_-\) spends inward clearance and \(M_+\) outward. They are continuous and finite, since \(h\) has a positive minimum on the compact parameter and spatial product. The maxima may equivalently be taken on the supported box together with zero.

For \(d_-,d_+>0\), let \(C(d_-,d_+)=[I_0-d_-,I_0+d_+]\times S^3\) inside the tested band. A collar at \(v\) is admissible when a single smooth relative gauge on \([0,v]\) gives its backward sweep compactly in the open band on the original \(B_U\). Denote a symmetric collar by \(C(d,d)\). Compactness of the sweep of just \(S_s\) also gives an admissible positive width, by smooth dependence of the ODE on compact sets with clearance. This uses the ambient Moser field and requires no passage of all angular characteristics.

## Transfer and smoothing on the original parameter path

Suppose \(C(d_-,d_+)\) is admissible at \(v<w\). Take positive widths \(d'_-,d'_+\) satisfying
\[
 d'_-+\int_v^w M_-(\tau)\,d\tau<d_-,\qquad
 d'_++\int_v^w M_+(\tau)\,d\tau<d_+ .                             \tag{2}
\]
Start at parameter \(w\) on the entire closed \(C(d'_-,d'_+)\) and use the zero-gauge field backwards. Up to any first exit from \(C(d_-,d_+)\), the integrated speed in (1) puts every radius between \(I_0-d'_--\int_v^w M_-\) and \(I_0+d'_++\int_v^w M_+\). Both bounds lie strictly inside the earlier collar. This excludes first exit, gives compact continuation to \(v\), and puts the whole image at the join strictly inside it. Apply the previously admitted gauge on \([0,v]\) to this image. The resulting piecewise-smooth flow of the entire terminal collar has a compact sweep through the actual open band. In particular \(d'+\int_v^w M<d\) implies the symmetric case.

Let \(f_\tau^{\rm old}\) be the earlier gauge. For \(v>0\), choose a smooth parameter cutoff \(\chi_\delta\) equal to one for \(\tau\le v-\delta\), zero on a neighborhood of \(v\), and taking values in \([0,1]\). Use \(\chi_\delta f_\tau^{\rm old}\) for \(\tau<v\), extended by zero. This changes the gauge only on an interval of length at most \(\delta\), retains its relative support, and leaves \(A_\tau\) at its original parameter. The interpolated field is \(X_\tau^0+\chi_\delta(X_\tau^{\rm old}-X_\tau^0)\). Since the gauge enters through the spatial differential, no derivative of \(\chi_\delta\) enters the field or the curvature identity. If \(v=0\), the bridge alone is the required smooth sweep.

For a uniform justification, enclose the compact piecewise sweep in a neighborhood with positive clearance and cut off both candidate fields outside a slightly larger radial neighborhood, with the cutoff one on that enclosure. The fields so extended to the auxiliary Cartesian space have uniformly bounded spatial derivatives and are bounded in size on the time intervals where they are used. Their smoothed and piecewise versions differ by at most a fixed bound in spatial sup norm on that short interval and agree elsewhere. The integral equation and Grönwall's inequality give a uniform error at most \(C\delta e^{Lw}\) along the entire sweep, for a common size bound \(C\) on the field difference and spatial Lipschitz bound \(L\). This estimate is uniform for all endpoints in the closed terminal collar. For small \(\delta\) the smoothed flow stays inside the region where the radial cutoff is one. It is therefore the genuine uncut Moser flow on this sweep and on an open neighborhood of the terminal collar. Thus (2) gives admissibility with a single smooth relative gauge. The truncated fields are supported in the free first box inside the actual band. If a radial cutoff on the gauge itself is used, take it to equal one on a neighborhood of the sweep and then extend the resulting vector field with its own plateau cutoff as in E67. The trajectory and pullback computations occur on the plateau.

## Supremum of widths, first loss and the terminal overlap

Let \(d(v)\) denote the supremum of admissible symmetric widths in the fixed band, with value zero when there is no positive width. An admissible width carries all smaller closed collars with the same gauge. Taking suprema in the symmetric transfer estimate gives
\[
 d(w)\ \ge\ \left[d(v)-\int_v^w M(\tau)\,d\tau\right]_+ .            \tag{3}
\]
The supremum need not be attained and the proof uses a strictly smaller width whenever it transfers positive clearance. For the fixed open band \(d(0)=\min(I_0-I_-,I_+-I_0)>0\) as a supremum, because the sweep at zero is the identity on the actual \(B_U\). Equation (3) gives an initial open interval even if the comparison traps angular orbits. The stationary starting germ gives \(M=0\) there. More generally boundedness of \(M\) gives a positive initial interval, and \(M\equiv0\) on the whole path gives admissibility through parameter one.

The successful parameters, where \(S_s\) has a compact sweep, form a relatively open set in \([0,1]\). Openness to the right follows from (3) and positive admissible width. To the left, keep the same gauge on a short preceding interval and run \(S_s\) and a smaller collar forward to the successful parameter. Their image lies strictly inside the verified terminal collar there by boundedness of the smooth field over that short interval. Backward uniqueness then gives a compact sweep from the slightly earlier centered collar. A nonempty set of failures therefore has a first parameter \(v^*>0\). Applying (3) at \(w=v^*\) yields the requested necessary inequality
\[
             d(v)\le \int_v^{v^*} M(\tau)\,d\tau\qquad (v<v^*) .   \tag{4}
\]
In particular the admissible width must tend to zero from the left at first failure and is bounded by \(\|M\|_\infty(v^*-v)\). For any specific admitted asymmetric collar at \(v\), failure implies that at least one of its inward and outward widths is at most the corresponding signed integral to \(v^*\). These inequalities bound a possible first loss. A large integral alone neither certifies loss nor measures actual extremal excursions of trajectories.

E78 verifies a zero-gauge bridge from parameter one back to its terminal-interval start \(v_{\rm t}=v_0-\varepsilon\), with \(\int_{v_{\rm t}}^1 M\le D_0\varepsilon^2/2\) on the same tested band and a positive collar relative to the band faces. For a connection to \(B_U\), the terminal collar image must fit inside the domain of an already verified earlier sweep at the junction. In particular an earlier admissible width strictly above \(D_0\varepsilon^2/2\) at \(v_{\rm t}\) suffices by (2), as do the sharper separate signed tests. The same transfer can use a later junction in the E78 interval if the accumulated bridge loss from that junction fits. Reaching the stationary terminal germ with any positive width suffices, since the bridge field is then zero. More directly, strict containment of the compact terminal bridge image in an earlier admitted collar suffices for the smoothing argument even if the integrated sup bound is large. The E78 interval alone verifies compact transport only to its earlier endpoint. The existence of both initial and terminal intervals gives no verified containment or overlap on the original E70 path.

## Full primitive on the recovered collar

For each successful parameter \(w\) and its chosen smooth gauge, extend the Moser field radially with value unchanged on a neighborhood of the compact sweep and use the associated ambient diffeomorphism \(\Psi_{\tau,w}\) starting with the identity at \(w\). Its support remains in the free first box, avoiding the full rounded \(C\), center \(J\) and later slot. On an open terminal collar the cutoff is inactive, so the curvature identity and Cartan's formula give
\[
 \begin{aligned}
 \Psi_{0,w}^*dB_U&=F_w,\\
 A_w-\Psi_{0,w}^*B_U&=d_x G_w,\
 G_w&=\int_0^w \Psi_{\tau,w}^*(f_\tau+A_\tau(X_\tau^f))\,d\tau .
 \end{aligned}                                                     \tag{5}
\]
The potential is identically zero on the fixed angular complement and its collar because the gauge and field vanish there. Add \(d_x(\zeta G_w)\) to the pulled-back ball primitive, where \(\zeta\) is a radial cutoff equal to one on a smaller terminal collar and supported where (5) holds. This recovers the full \(A_w\) germ, including its radial component, with literally unchanged germs near the first-box faces and sides, the held set, the center and the original curved box. At \(w=1\) it would give the native primitive on the original physical collar, with the original marking, end and two framed attachments. The output exact gauge can vary with \(w\) without changing the drift or curvature. The width supremum is a statement about separate admissible gauges and does not supply a common smooth choice in \(w\). If a smooth relative gauge on a bridge is already verified, (2) also holds with the signed maxima of \((g-Yf)/h\) for that gauge. Taper each gauge to zero on its own short interval at the junction to obtain the same compact-sweep error estimate.

No independent cut-flux measurement is required for the bridge or the exact correction. The recovered primitive has the flux of \(A_w\) on that collar. In the actual E70 path this is the prescribed \(\pi^2s^4\) on \(S_s\). The known scalar equality supplies neither the signed speed integrals nor the needed size of an earlier collar. The remaining actual input is a certified width along the original path that covers the remaining bridge cost, sharper signed or trajectory-wise clearance enclosures, or verified inclusion of a terminal bridge image in an earlier compact sweep. There is no replacement comparator or further interior compactness premise. The finite bound leaves full transport and E40/E41 prerequisites with the [sole register](../REGISTER.md).
