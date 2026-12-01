# QAF-E108 · Terminal deformation and late native entrance area

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded analytical E108 under B22, [R44
request](REQUEST_R44_E107_E108_20261201.md), frozen baseline
**43da255e4eda**. The request designates GPT-6.2 Sol/ultra. The actual
serving variant and effort are unavailable. The supplied cross-investigation
note is working-tree blob **6176e679befe**. This return derives finite tests
without changing the native member or using a numerical substitute.

The late entrance disk can be bounded using the terminal longitudinal
deformation of the actual flow. For the same true Lipschitz bound \(K>0\),
its denominator improves from \(e^{K(H-\alpha)}\) to
\(e^{K(H-\alpha)}-1\) before imposing the side margin. The disk
test can use the verified integrated speed-deficit bound or the difference
of two finite entrance-tube volumes. No inputs have been measured for
these inequalities on the fixed native interior.

## Original physical clock

Keep the smooth oriented twice-punctured minus Miller–Schupp specimen
with its fixed \(A'=(h_{\tau_*}^{-1})^*A_{\rm seed}\), original marked
pole and end, both framed attachments and cap germs, full rounded \(C\),
and comparison center. Use \(q=((0,3),e_3)\), \(s=1/128\), \(I=r^2/2\)
and \(I_0=s^2/2\). On the actual E42 cut box
\(Q=[-T,T]\times\overline B_L\) set \(\omega=dx\wedge dy\) and
\(\nu=dt\wedge\omega\). For the real primitive \(a=j_s^*A'\), define
\(X\) by \(\iota_X\nu=da\). It has physical components
\((F_{xy},F_{yt},F_{tx})\) for \(F=j^*dA'\) at \(I_0\).
The four-dimensional curvature has positive square. On the actual
literal time and side germs \(a=I_0dt+\eta\), \(X=\partial_t\),
where \(\eta=(x\,dy-y\,dx)/2\). Follow \(X\) for elapsed time \(\ell\)
and use its genuine straight extension through the ends. The side
remains invariant. The first upper hit time of \((-T,w)\) is \(\tau(w)\),
with \(\tau=\infty\) for a missed hit. Write
\(A(H)=\int_{\{\tau>H\}}\omega\) for the genuine entrance area.
[E38, **472a0bb38806**](RETURN_E38_MATCHED_COMPLEMENT_20261201.md)
· [E42 entrance conservation](RETURN_E42_NATIVE_PASSAGE_20261201.md#conservation-and-the-maximal-open-exit-map)
· [E103, **b7d73f3813522**](RETURN_E103_NATIVE_LATE_AREA_20261201.md#native-box-literal-strips-and-late-area-threshold)

## A sharper late-label disk

Use E103's literal common lower duration \(\alpha=T-\theta_0\),
upper strip thickness \(\gamma=T-\theta_0\), and entrance side
margin \(b_0=L-s\sin\theta_0>0\). A verified smaller bounding angle
gives corresponding larger literal margins. For \(H\ge 2T\) and a
reference \(\tau(w_0)>H+\gamma\), the reference has
\(t(\Phi_H(-T,w_0))<T-\gamma\), since reaching the upper strip
would give a literal final leg of time at most \(\gamma\).
Its entrance point is in \(B_{L-b_0}\) because the outer rays
exit in time \(2T\).

Let the terminal longitudinal map be \(t_H(w)=t(\Phi_H(-T,w))\)
and let \(M_H=\sup_{\overline B_L}\|D_w t_H\|\). Each label
within \(r=\min(b_0,\gamma/M_H)\) of \(w_0\) has \(t_H(w)<T\).
The straight extension guarantees that an earlier upper hit would
instead give \(t_H(w)\ge T\), even if \(t\) turned before the hit.
The open disk of radius \(r\) is contained in the real entrance, so
\[
             A(H)\ \ge\ \pi r^2
             \quad\hbox{if}\quad \sup_w\tau(w)>H+\gamma .    \tag{1}
\]
If \(M_H=0\), the map \(t_H\) is constant, and its value at the
literal side gives complete return by \(H\). A terminal map enclosure
can be used on a smaller actual family of labels when the disk about
each possible late reference remains in that family.

For a quantitative bound, let \(\mu\ge0\) bound the largest eigenvalue
of \((DX+DX^{\mathsf T})/2\) in the physical Euclidean coordinates
and let \(k_t\ge0\) bound \(\|d(X^t)\|\) over the box and its
literal extension. An entrance variation \(V(\ell)=D_w\Phi_\ell(-T,w)\xi\)
has \(V(\alpha)=(0,\xi)\). The equation \(V'=DX\,V\) gives
\(\tfrac12 (|V|^2)'\le\mu |V|^2\), and \(V^t(\alpha)=0\).
Integrating \((V^t)'=d(X^t)V\) now gives the one-sided estimate
\[
 M_H\ \le\ k_t\int_\alpha^H e^{\mu(\ell-\alpha)}\,d\ell .
                                                               \tag{2}
\]
Suprema restricted to verified flight tubes can replace the global
constants, with the integrated time-dependent bound for the same
variational equation. With just E103's true Lipschitz bound \(K>0\),
take \(\mu=k_t=K\). The right side of (2) is
\(e^{K(H-\alpha)}-1<e^{K(H-\alpha)}\) at the same \(H\).
This strictly enlarges the E103 radius when the old radius is
below \(b_0\). A transverse or skew derivative may further reduce
the cost via \(k_t\) or \(\mu\). If \(K=0\), the connected box
and its literal germs identify \(X=\partial_t\), as in E103.
The improvement concerns the finite threshold and leaves E103's
asymptotic exponent \(2K\) when only \(K\) is used.
[E74 derivatives, **db53e1d3bd85**](RETURN_E74_NATIVE_CLOCK_20261201.md#pulled-back-coefficients-on-the-actual-box)

## Two finite upper bounds for the late area

Let \(V_{\mathrm{in}}(h)\) be the \(\nu\)-volume swept in \(Q\)
from its actual entrance up to elapsed time \(h\) or first hit,
whichever comes first. The finite entrance flow is injective before
first hit, with pullback \(d\ell\wedge\omega\) by closedness of \(da\)
and the unit normal entry germ. Hence
\[
 V_{\mathrm{in}}(h)=\int_{\overline B_L}\min(h,\tau(w))\,\omega .
\]
For \(0<\delta<H\), it follows that
\[
 A(H)\ \le\
 \frac{V_{\mathrm{in}}(H)-V_{\mathrm{in}}(H-\delta)}{\delta} .
                                                               \tag{3}
\]
The quotient is the mean of \(A\) over \([H-\delta,H]\), with
monotonicity giving the direction shown. If one measures the unswept
volumes, subtract the later unswept volume from the earlier one.
This excludes any permanently unswept volume by cancellation.
An upper enclosure for the later swept volume and a lower enclosure
for the earlier one give a certified upper bound in (3).
A value or zero result for the invariant core volume by itself does
not give that finite difference or an all-label horizon.
[E42 residence](RETURN_E42_NATIVE_PASSAGE_20261201.md#residence-exceptional-labels-and-finite-time-bounds)
· [E82, **0c4b07f52761**](RETURN_E82_NATIVE_AND_SIDE_INPUTS_20261201.md#invariant-measures-and-the-reach-of-the-volume-estimate)

For the user's supplied speed-deficit comparison, set
\[
  D_1=\int_Q (1-F_{xy})_+\,d\nu
     =\tfrac12\int_Q |1-F_{xy}|\,d\nu .
\]
On each \(t\)-slice the literal rim and Stokes give
\(\int_{B_L} F_{xy}\omega=\pi L^2\), proving the second equality.
For each \(\tau(w)>H>2T\) integrate \(1-X^t\) along its actual
initial flight. Its integral is \(H-[t_H(w)+T]\ge H-2T\).
The positive part is at least that integral. The injective flow
and its exact area normalization give \((H-2T)A(H)\le D_1\).
If an actually cleared label set has a verified lower bound \(d_C\)
on its total positive deficit along its through flights, those tubes
are disjoint from the late ones and the same proof gives
\((H-2T)A(H)\le D_1-d_C\). The straight outer rays have zero
deficit and contribute only their known cleared area. A compact
E59 passing family has a finite maximum of its time but no
recorded bound by the chosen \(H\) or positive defect estimate.
The original signed slice mean fixes no quantitative bound on
\(D_1\).
[Integrated speed deficit](../../notes/INVESTIGATIONS_1_ENTRY_TOOLS_FOR_QAF_20261201.md#an-integrated-native-speed-deficit-that-can-certify-full-return)
· [E59 actual regular family](RETURN_E59_INLET_FACTORIZATION_20261201.md#the-actual-local-and-global-passage-domains)

Either upper enclosure strictly below \(\pi r^2\) certifies
\(\tau\le H+\gamma\) for all original native labels. Neither
inequality requires monotone longitudinal coordinates in the
interior. An inconclusive comparison at one horizon leaves
traversal undecided.

## Native data and the shorter cap

The earliest missing value is already \(F_{xy}\) in E53's unmoved
positive-time box
\([5\theta_0/16,3\theta_0/8]\times\overline B_{s\sin(\theta_0/16)}\).
Here the entire inverse relocation is identity near the cut.
To calculate \(D_1\) on the moved region, use the genuine
\(dA_{\rm seed}\) at \(g(j)\) on the two complete columns
\(Dg\,\partial_xj,Dg\,\partial_yj\), where \(g=h_{\tau_*}^{-1}\).
The \(X\) and tube data need all three tangential coefficients.
The deformation estimate from differentiated curvature uses the
first cut derivatives of \(X\), and thus can require the actual
second seed jet and \(D^2g\), including normal source entries.
Direct native enclosures can replace the pullback evaluation.
No bound from the formal jet, endpoint flux or first-hit
existence controls these intervals.
[E53, **45a3c0026d3d**](RETURN_E53_NATIVE_INPUT_20261201.md#a-physical-box-in-the-unmoved-free-sector)
· [E74 inverse variations](RETURN_E74_NATIVE_CLOCK_20261201.md#pulled-back-coefficients-on-the-actual-box)

After a verified horizon use \(H_1>\sup\tau\) with the real
straight extension. The absolute forward exit and side-zero
action satisfy
\[
   \psi(w)=\operatorname{pr}_W\Phi_{H_1}(-T,w),\qquad
   S(w)=\int_0^{H_1}((a-I_0dt)(X))(\Phi_\ell(-T,w))\,d\ell .
\]
The latter subtracts exactly \(2TI_0\) from the native primitive
integral to first hit, and its extended integrand vanishes after
exit. It needs the genuine primitive values along the same flights
or derivative data for the exit to integrate \(dS=\psi^*\eta-\eta\)
from the fixed side. For example, on a verified invariant centered
disk enclosing the support, the radial integral gives
\(-\min S\le (R^2/2)\sup\|D\psi\|\), with
\(\sup\|D\psi\|\le e^{\mu(H_1-\alpha)}\) from the full variation.
The axial improvement (2) alone controls no transverse exit
derivative or action. The native flux relative to the standard box gives
a mean-zero action on full traversal, with no extremum bound from the mean.
[E82 absolute action](RETURN_E82_NATIVE_AND_SIDE_INPUTS_20261201.md#native-absolute-exit-and-shorter-cap)
· [E103 absolute exit](RETURN_E103_NATIVE_LATE_AREA_20261201.md#absolute-exit-signed-action-and-the-shorter-held-cylinder)

For the E55 shorter cap, verify the actual forward support in a
centered radius \(R<s\sin\theta_C\) with strict slack. A verified
buffered agreement angle \(\theta_a<\theta_C\) gives a support
bound \(s\sin\theta_a\). The relocation aperture alone supplies no
such bound. The centered forward negative action depth must obey
\(\max[-S]_+<\mathcal B_\Delta(R)=2\max_{0\le d\le\Delta}d\,T_R(d)\)
in the actual rounded geometry. This uses an inward width \(d\), an
independent strict shorter time \(T_0<T_R(d)\), a true outward
plateau and common rounding clearance. It applies to the actual
absolute exit including a mixed fold. The curved-face primitive
germs remain \(\eta\mp I_0\,da_b\), and the prior adverse orbit
outside the gate stays held.
[E55, **f48a7b03f8af**](RETURN_E55_HELD_BUDGET_20261201.md#strict-generator-test-and-folded-control)

The packet supplies the sharpened finite criterion. It verifies no
native late-area enclosure, all-label horizon, absolute action bound
or shorter-cap comparison against the archived realization.
The [sole register](../REGISTER.md) retains the E40 and E41 conditions.
