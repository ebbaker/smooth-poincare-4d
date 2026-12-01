# QAF-E103 · Native late entrance area and an all-label horizon

1 December 2026, America/New_York. Prepared for Edward B. Baker III
with OpenAI Codex assistance. Bounded analytical E103 under B22
on **0c921172d494** and the R39 work. The
[R42 request](REQUEST_R42_E103_20261201.md), blob **739c3fdfc2b6**,
designates GPT-6.2 Sol/ultra. Exact serving settings are unavailable.
Inputs include [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md)
**472a0bb38806**, [E42](RETURN_E42_NATIVE_PASSAGE_20261201.md)
**c72af5d27a31**, [E53](RETURN_E53_NATIVE_INPUT_20261201.md)
**45a3c0026d3d**, [E55](RETURN_E55_HELD_BUDGET_20261201.md)
**f48a7b03f8af**, [E74](RETURN_E74_NATIVE_CLOCK_20261201.md)
**db53e1d3bd85**, [E82](RETURN_E82_NATIVE_AND_SIDE_INPUTS_20261201.md)
**0c4b07f52761** and [E97](RETURN_E97_UNIFORM_CORRECTION_20261201.md)
**088cf6118e0d**. This is a conditional test on the fixed native
member, with no assigned seed realization or numerical data.

A sufficiently small remaining area at one verified physical time
forces whole-entrance return. With an actual Lipschitz bound \(K>0\)
one obtains an equivalence with finiteness of the exponential
moment at rate \(2K\), including equality. This rate is the one
yielded by the area estimate. The derivative-free finite version
uses a Lipschitz comparison field and a certified uniform error.
The original E42 first time moment gives a conditional test if
it is quantitatively small enough, and its finiteness alone leaves
the horizon open.

## Native box, literal strips and late-area threshold

Keep the smooth oriented twice-punctured minus Miller–Schupp
specimen, native \(A'=(h_{\tau_*}^{-1})^*A_{\rm seed}\),
\(q=((0,3),e_3)\), \(s=1/128\), \(I=r^2/2\), \(I_0=s^2/2\),
its original end, both framed attachments and cap germs, the
whole rounded \(C\) and the comparison center. Test the actual
native cut in the E42 physical box
\[
       Q=[-T,T]\times\overline B_L,\qquad
       \omega=dx\wedge dy,\quad \nu=dt\wedge\omega .
\]
In the unitary coordinates \(W=x+iy\) put \(a=j_s^*A'\),
\(b=da\) and \(\iota_X\nu=b\). Time \(\ell\) is elapsed
time for this actual \(X\), including where physical \(t\)
turns. The native literal germs give \(a=I_0dt+\eta\),
\(X=\partial_t\) on the complete temporal and transverse
collars and their corners, with \(\eta=(x\,dy-y\,dx)/2\).
In E42 one can take the full strips
\(t\le-\theta_0\) and \(t\ge\theta_0\) within the box, and
the standard side \(|W|\ge r_0=s\sin\theta_0<L\).
Their exact lengths and margin are
\[
    \alpha=T-\theta_0,\qquad \gamma=T-\theta_0,\qquad
    b_0=L-r_0 .
\]
Here \(\alpha\) is the common straight entry duration and
\(\gamma\) is the full outward time strip. Smaller certified
literal margins also work. The genuine side cylinder is
invariant. No trajectory can leave forward through the
entry or recross its first upper hit in the straight
\(\partial_t\) extension. [E42 absolute passage and germs](RETURN_E42_NATIVE_PASSAGE_20261201.md#conservation-and-the-maximal-open-exit-map)

Let \(\tau(w)\) denote the first upper hit after starting
from \((-T,w)\), and set \(\tau=\infty\) for a missed exit.
Use the actual marked area \(A(H)=\int_{\{\tau>H\}}\omega\).
Assume a Lipschitz constant \(K\ge0\) for \(X\) in the
physical Cartesian coordinate norm. This can be used on the
literal extension, or until the first actual upper hit in
a trajectory comparison. For \(H\ge2T\), suppose a label
\(w_0\) has \(\tau(w_0)>H+\gamma\). The reference trajectory
has \(t<\theta_0=T-\gamma\) throughout \([0,H]\), since
touching \(\theta_0\) would start a straight leg of time
\(\gamma\). Its entry label is inside \(B_{r_0}\), as every
outer label has time \(2T\). Other starts within distance
\[
        r_H=\min\{b_0,\ \gamma e^{-K(H-\alpha)}\}
\]
are in the true entrance disk. At elapsed time \(\alpha\)
their displacement from the late reference is just their
original transverse label displacement. Grönwall through
time \(H\) then bounds the full physical distance by
\(e^{K(H-\alpha)}|w-w_0|\). In the open radius-\(r_H\) disk
it is strictly below \(\gamma\). Those trajectories cannot
hit the top before or at \(H\), including if the comparison
is stopped at a putative first hit. It follows that
\[
        A(H)\ge \pi r_H^2
              \quad\hbox{whenever }\sup_w\tau(w)>H+\gamma .
                                                                    \tag{1}
\]
The disk lies within the actual entrance and carries its
genuine area. This proof neither replaces the field in the
interior nor assumes monotone physical \(t\).

Consequently a verified upper area bound
\(\overline A(H)<\pi r_H^2\) proves \(\tau\le H+\gamma\) on
the whole entrance. The inequality for the area is strict;
one may add any positive time in the literal extension to
obtain strict overshoot at the horizon. Conversely if every
label hits in finite time, transversality and smooth
dependence give true finite hit times on a neighborhood of
each closed entrance label, including the side corners.
Compactness gives a uniform bound, and beyond it \(A(H)=0\).
Thus for the true Lipschitz field this finite threshold at
some \(H\ge2T\) is equivalent to complete return. The same
criterion can exploit verified exact straight tails or an
already cleared set by using its measured complement.
[E97 transfer of a late neighborhood](RETURN_E97_UNIFORM_CORRECTION_20261201.md#frozen-graph-actual-clock-and-a-finite-mesh-test)

## Critical tail and moment tests

For \(K>0\), choose \(H_0\ge2T\) with
\(\gamma e^{-K(H_0-\alpha)}\le b_0\), and set
\(C_K=\pi\gamma^2e^{2K\alpha}\). A failure of complete
return implies an infinite-time start by the compactness
argument above. Thus (1) gives for every \(H\ge H_0\)
\[
                   A(H)\ge C_K e^{-2KH}.                        \tag{2}
\]
In particular
\(\liminf_{H\to\infty} e^{2KH}A(H)<C_K\)
forces complete return. Complete return gives liminf zero,
so the strict liminf criterion is an equivalence. For
\(k>0\), the nonnegative layer-cake formula is
\[
  \int_{\overline B_L} e^{k\tau}\,\omega
    =\pi L^2+k\int_0^\infty e^{kH}A(H)\,dH .
\]
E42 already gives zero area for infinite-time labels, so the
same value is obtained by integrating over the finite domain.
A trapped start makes the right-hand integral diverge for
\(k\ge2K\), including \(k=2K\). Complete return bounds every
positive exponential moment by compactness. This proves the
equivalence at the critical rate and at larger rates.

There is a quantitative version for a known critical moment
\(M_{2K}\). A label later than \(H+\gamma\), with \(H>H_0\),
forces (2) at every \(h\in[H_0,H]\), by the same label.
Then \(M_{2K}-\pi L^2\ge 2K C_K(H-H_0)\).
Choose \(H>H_0+(M_{2K}-\pi L^2)/(2K C_K)\) for a strict
finite horizon test. At a smaller exponent \(k<2K\), a
hypothetical numerical tail \(C_K e^{-2KH}\) is compatible
with (2), has finite \(k\)-moment, and also satisfies
\(H A(H)\to0\). Thus the bound (2) alone yields no smaller
sufficient exponent from moment finiteness or a vanishing
scaled liminf. This calculation claims no optimal rate
among actual native flows. If \(K=0\), the field is constant
on the connected box and its literal germs identify it
with \(\partial_t\); every time is exactly \(2T\).
[E42 finite mean and exceptional labels](RETURN_E42_NATIVE_PASSAGE_20261201.md#residence-exceptional-labels-and-finite-time-bounds)

## What the first time moment can certify

For \(H>2T\) the E82 curved-aperture version of E42 gives
\[
       A(H)\le \frac{V_{\theta_C}-\nu(K_\infty)}{H-2T},
       \qquad
       V_{\theta_C}=\pi s^2(2\theta_C-\sin2\theta_C),
\]
with \(K_\infty\) the full invariant core. The elementary
reason is that the two straight tails of a through orbit
spend at most \(2T\) of its time, and the entrance area
integral of the residence inside the actual aperture is
\(V_{\theta_C}-\nu(K_\infty)\). The degenerate transverse
rim has zero area and carries a standard trajectory.
Comparing this upper bound, or \(V_{\theta_C}/(H-2T)\),
with \(\pi r_H^2\) gives one explicit first-moment based
finite test. There is a stronger integrated version when
an excess moment can be enclosed. Define
\[
 E=\int_{\overline B_L}(\tau-2T)_+\,\omega
      =\int_{2T}^\infty A(h)\,dh
      \le V_{\theta_C}-\nu(K_\infty).
\]
A bound \(E<\int_{2T}^H\pi r_h^2\,dh\) suffices to give
\(\tau\le H+\gamma\), since a later label would force
the lower bound at every intermediate \(h\).
For \(K>0\) the lower comparison integral has a finite
limit, so such a strict test needs genuine quantitative
input. Neither the finite first moment nor the condition
\(\nu(K_\infty)=0\) in its scalar identity alone identifies
the compact invariant set as empty. The abstract exponential
tail above already shows that the inequalities for a
finite first moment and (2) coexist. The E49 saddle control
has finite-area through labels with arbitrarily late
flights on a distinct ordinary positive germ, with its own
flux adjustment. It supplies no unmeasured native orbit.
[E82 smaller native aperture](RETURN_E82_NATIVE_AND_SIDE_INPUTS_20261201.md#invariant-measures-and-the-reach-of-the-volume-estimate)
· [E49 separate controls](RETURN_E49_ACTION_REPLAY_20261201.md#control-checks-and-disposition)

## Robust finite test without derivatives of the true seed

Suppose \(\widetilde X\) has a certified Lipschitz constant
\(K_0\) and satisfies \(\|X-\widetilde X\|_\infty\le\delta\)
on the required actual region. Use the literal germs for
the true flow and work either on its straight extension
or up to a first hit when comparing two true trajectories.
After the common literal lower time \(\alpha\), the
difference of the two true fields at their positions
is bounded by \(K_0\) times their distance plus \(2\delta\).
This yields the comparison on \([\alpha,H]\)
\[
 \operatorname{dist}(\Phi_\ell(-T,w),\Phi_\ell(-T,w_0))
 \le e^{K_0(\ell-\alpha)}|w-w_0|
      + 2\delta\int_0^{\ell-\alpha}e^{K_0 u}\,du .
\]
Thus the finite threshold (1) holds with the positive radius
\[
 r_{H,\delta}=\min\!\left\{b_0,\ e^{-K_0(H-\alpha)}
      \left[\gamma-2\delta\int_0^{H-\alpha}e^{K_0 u}\,du\right]_+
                                        \right\}.               \tag{3}
\]
At \(K_0=0\) the integral is \(H-\alpha\). A fixed positive
\(\delta\) can exhaust the margin for large \(H\); (3) is
a finite-horizon estimate unless new enclosures give
uniform slack at the tested times.

One way to certify an upper bound \(\overline A(H)\)
is to cover all but a known small area by finite
verified entrance cells. For a cell with label radius
\(\epsilon_i\), verify an approximate trajectory
\(\widetilde z_i\) with initial error \(e_i\) and
ODE residual norm \(r_i(\ell)\) against the approximant.
The true comparison error on the whole cell is bounded
by
\[
 E_i(\ell)=e^{K_0\ell}(\epsilon_i+e_i)
         +\int_0^\ell e^{K_0(\ell-u)}(\delta+r_i(u))\,du .
\]
Use the physical field and its exact straight extension
on the verification region, with the enclosed tubes
remaining in that region up to the checked time. The
strict endpoint inequality
\(t(\widetilde z_i(H))-T>E_i(H)\) clears the true cell
by \(H\). The true entrance area of the complement of
the union of cleared cells, including any uncertain
edges, bounds \(A(H)\). If it is \(<\pi r_{H,\delta}^2\)
with strictly positive radius, all labels hit by
\(H+\gamma\). Exact common side and time germs secure
the true boundary of the disk and all corners; no
sampled cell is declared cleared by a point evaluation
alone. This variant can leave a small unresolved set
in the first pass over the entrance.
[E82 robust approximate flights](RETURN_E82_NATIVE_AND_SIDE_INPUTS_20261201.md#native-passage-using-undifferentiated-field-enclosures)

## Absolute exit, signed action and the shorter held cylinder

After a verified horizon take \(H_1>\sup\tau\) in the
literal straight extension. The true marked data are
\[
   \psi(w)=\operatorname{pr}_W\Phi_{H_1}(-T,w),\qquad
   \tau(w)=H_1+T-t(\Phi_{H_1}(-T,w)).
\]
All through trajectories fill the box, by the compact
full-rank flight coordinates and the true face and side
collars. The marked exit is an area-preserving
diffeomorphism with its original side normalization.
For the native **forward** exit use the actual relative
action in the original centered physical chart
\[
 \begin{split}
 S(w)&=\int_0^\tau a(X)(\Phi_\ell(-T,w))\,d\ell-2TI_0\\
     &=\int_0^{H_1} ((a-I_0dt)(X))(\Phi_\ell(-T,w))\,d\ell,
               \qquad dS=\psi^*\eta-\eta .
 \end{split}
\]
Here the relative integrand is zero on the straight
extension and the total physical \(t\) change until hit is
\(2T\). This avoids computing the time correction separately.
A valid Lipschitz approximation to this integrand with
constant \(L_S\) and sup error \(\delta_S\), together with
the flight error \(E_i\), bounds the action quadrature error
on cell \(i\) by
\(H_1\delta_S+L_S\int_0^{H_1}E_i(\ell)d\ell\) plus its
numerical integration error. An elementary lower bound
also follows from a genuine sup norm of the negative
integrand times \(H_1\). Flux equality on the whole cut
and full native passage give \(\int S\,\omega=0\) by
E42 and leave the required lower extremum to measure.
[E42 primitive and flux balance](RETURN_E42_NATIVE_PASSAGE_20261201.md#exact-primitive-and-signed-action-balance)

The E55 comparison generates the forward exit on the
shorter held-set cylinder. Enclose its actual exit
support with strict radius \(R<s\sin\theta_C\), using
the smaller buffered agreement angle \(\theta_a<\theta_C\)
when that full germ is verified. The coarse \(\theta_0\)
at the outer flight box does not give this smaller radius
test. Require
\[
                      \max[-S]_+<\mathcal B_\Delta(R)
\]
in the actual rounded profile. Choose a strict depth
\(d\) and physical interval \(|t|\le T_0\) inside the
literal prism with \(-\min S<2T_0d\) and
\(T_0<T_R(d)\) in E55. The native elapsed flight horizon
and this shorter comparison time window are separate.
The dilation of the forward marked exit then gives
a compactly supported comparison Hamiltonian with
negative height \(<d\), a true outward plateau, and
the positive square \(2(1+\chi'H)dI\wedge dt\wedge\omega\).
A compact outward taper, if added, needs its own
positive-height check. The cap action equals the actual
native action, even for a folded mixed projection.
The short generator's physical lift must clear the
full rounded \(C\) at each depth and use its own
outward strip. The two curved-face primitive restrictions
are \(\eta\mp I_0\,da_b\), with their full literal
neighborhoods. The literal action offset for a curved
flight is \(I_0[a_b(w)+a_b(\psi(w))]\). The rounded side,
faces and corners, both framed attachments and cap
germs, comparison center and original pole stay fixed
under the E51–E55 relative comparison. This test concerns
the native gate only. The known negative-action orbit
in the held region outside \(Q\) persists.
[E55 actual rounded budget and forward generator](RETURN_E55_HELD_BUDGET_20261201.md#strict-generator-test-and-folded-control)
· [E42 held orbit and separate native control](RETURN_E42_NATIVE_PASSAGE_20261201.md#protected-periodic-germ-and-scope)

At the E53 positive-\(t\) box
\([5\theta_0/16,3\theta_0/8]\times
\overline B_{s\sin(\theta_0/16)}\) the full inverse
relocation is identity on an open neighborhood. This
requires genuine \(A_{\rm seed}\) and \(dA_{\rm seed}\)
there. At moved points put \(g=h_{\tau_*}^{-1}\).
The coefficient on any pair of physical chart columns
comes from \(dA_{\rm seed}|_{g(j)}(Dg\,\partial_i j,
Dg\,\partial_j j)\), and the primitive uses the same
inverse point and full column. The transported columns
can have normal parts in the source. A direct true
Lipschitz bound can require further derivative control;
the approximate finite criterion needs certified
uniform value errors and a Lipschitz comparison field.
Neither route uses just the formal seed symbol or just
the scalar crossing. No native late-area upper enclosure,
actual action bound or literal shorter-cap margin is
recorded on the frozen realization. The
[sole register](../REGISTER.md) retains E40/E41.
[E53 actual unmoved sector](RETURN_E53_NATIVE_INPUT_20261201.md#a-physical-box-in-the-unmoved-free-sector)
· [E74 full inverse columns](RETURN_E74_NATIVE_CLOCK_20261201.md#pulled-back-coefficients-on-the-actual-box)
