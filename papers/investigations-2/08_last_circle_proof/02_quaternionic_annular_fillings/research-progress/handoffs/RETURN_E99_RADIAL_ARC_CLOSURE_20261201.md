# QAF-E99 · Closing a folded upper arc at fixed physical time

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded analytical E99 under B23 on checkout
**0c921172d494** with the R39–R40 working inputs.
[R41 request](REQUEST_R41_E98_E100_20261201.md) **127b8d8fa2cc**
designates GPT-6.2 Sol/ultra. Lead settings were inherited. Exact serving
variant and effort are unavailable. Inputs include
[E59](RETURN_E59_INLET_FACTORIZATION_20261201.md) **80cc1450a497**,
[E81](RETURN_E81_SIDE_SWEEP_20261201.md) **45f9f6168d84**,
[E84](RETURN_E84_SIDE_FLIGHT_BUDGET_20261201.md) **9e550f3a9126**,
[E85](RETURN_E85_FOLDED_SIDE_ARCS_20261201.md) **7c166e95bb64**,
[E92](RETURN_E92_UPPER_ARC_CONTRACTION_20261201.md) **99d9f454f50a**,
[E93](RETURN_E93_UPPER_ARC_BUDGET_20261201.md) **b58437f8a0db** and
[E96](RETURN_E96_SIDE_RETURN_20261201.md) **75b8b772229b**.
No numerical upper-arc data of the fixed core were used.

For a complete measured side return, a radial-only squeeze has a
signed width and an inverse height controlled by the two components
of the physical upper-arc form \(U\,dV\), where \(U=I_b-I_0\) and
\(V=t_b\). Retiming the lower marks balances the integrated inverse
bound down to the supremum of the fixed-\(x\) integrals of \(|U\,dV|\).
The best width over retimings is the maximum required at the zero
set of \(U V_p\). The individual infima use potentially different
clocks. A joint strict certificate is a pair of linear inequalities
in one inverse clock. On the separated E85 rotation the isotropic
width cost vanishes while the radial-only width has a positive
lower bound for every retiming.

## True side returns and the same marked lower and upper rims

Keep the smooth oriented twice-punctured minus Miller–Schupp specimen,
the fixed E38 native \(A'\), original E57 ball \(B_U\) in its E59
regular inlet, the original E70 path, original pole and framed
attachments and cap germs, full \(C\), and comparison center \(J\).
Use \(s_0=1/128\), \(I=r^2/2\), \(I_0=s_0^2/2\),
\(\omega=dx\wedge dy\), and \(\lambda=I\,dt+(x\,dy-y\,dx)/2\).
Use an actual full-band side product with later-slot clearance,
strict inward and outward radial widths, and literal time and
transverse face germs and their corners. The original curved box
lies downstream with its full fixed neighborhoods.
[E59 placement](RETURN_E59_INLET_FACTORIZATION_20261201.md#placement-and-complete-closed-germs)

Assume all marked lower launches \((I_0,p,x,a)\) of
\(\iota_ZdB_U=-dx\) hit the literal upper section \(y=b\) in finite
physical elapsed time, with strict compact clearance from both
radial faces. The physical \(y\) may turn in the core. Write the
resulting proper embedded upper arcs as \((I_0+U(x,p),V(x,p))\) in
the genuine plane \((I,t)\), where \(p\in[t_0,t_1]\) is the
original lower time. Both component defects are zero on uniform
time collars, and the entire family is standard on the \(x\)
collars. Folded \(p\mapsto V\) is allowed. Put
\[
 A(x,p)=U(x,p)V_p(x,p),\qquad B(x,p)=U(x,p)V_x(x,p).
\]
Here \(B(x,p)\) is a scalar upper-arc coefficient, distinct from
the filled primitive \(B_U\). E84 gives
\(U\,dV=d\mathcal A-(\tau_+-(b-a))dx\), so \(A=\mathcal A_p\)
and \(\int A(x,p)\,dp=0\) at each fixed \(x\).
[E84 signed first-return action](RETURN_E84_SIDE_FLIGHT_BUDGET_20261201.md#exact-directed-area-and-elapsed-time-relation)

For each \(x\) let \(p=k(x,T)\) be a smooth increasing time
diffeomorphism, equal to the identity on the outer time and \(x\)
collars. Reparametrize the E81 side core by \(p=k(x,T)\). Its
trace is \(dx\wedge d[\tau(k(x,T),x,Y)]\) with strictly positive
slice coefficient and zero \(dT\wedge dY\) term. In the lower
literal rim take \(I=I_0,\ y=Y,\ x=x\) and interpolate physical
\(t\) from \(T\) to \(k(x,T)\) by a stationary-end convex ramp in
\(Y\). Its \(T\)-derivative is positive. Its trace is exactly
\(dx\wedge dY\) since \(I\) stays at \(I_0\). Both charts agree
with the core on the full joined literal lower collar.
[E81 lower retiming and marks](RETURN_E81_SIDE_SWEEP_20261201.md#two-literal-rims-and-a-signed-bound-in-the-original-labels)

## Radial squeeze, signed width and column

With \(\Omega_{\rm pl}=dI\wedge dt\), put \(y=Y\) in the literal
upper rim and evaluate \(U,V\) at \((x,k(x,T))\). Use the planar
arc \(C_s=(I_0+sU,V)\) with a decreasing stage
\(1\ge s\ge\varepsilon>0\). At fixed labels
\[
 \begin{split}
 c_x&=\Omega_{\rm pl}((C_s)_x,\partial_s C_s)
       =-U(V_x+V_p k_x)=-(B+A k_x),\\
 c_T&=\Omega_{\rm pl}((C_s)_T,\partial_s C_s)
       =-U V_p k_T=-A k_T .
 \end{split}
\]
Thus \(\rho=1-s_Y(B+A k_x)\) and \(q_{TY}=-s_Y A k_T\).
The sign in the width test uses \([-(B+A k_x)]_+\), since the stage
is decreasing. The derivatives \(k_x,k_T\) are taken in the
**reference** labels. The term \(A k_x\) is required even if the
retiming has removed large variation in the \(T\)-cost. With
\[
 M(k)=\max_{x,T}[-B(x,k(x,T))-A(x,k(x,T)) k_x(x,T)]_+,
\]
the reverse squeeze needs a common rim width strictly greater than
\((1-\varepsilon)M(k)\). Integration of the strict inequality
\((-s_Y)M(k)<1\) proves necessity within this scalar schedule class,
and an almost uniform smooth schedule with stationary collars
proves sufficiency. At fixed time \(V\) every radial coordinate is
between the measured hit and \(I_0\), so the squeeze spends neither
extra radial clearance nor extra physical time range. Positive
scaling in the \(I\)-coordinate keeps the planar arcs embedded,
including where \(V_p=0\).

Finish with an E92 smooth relative contraction \(\Psi(x,T,z)\) of
the actual retimed upper arcs to the reference line. In centered
radial coordinates write it as \((\Psi^u,\Psi^v)\) and use
\((I_0+\varepsilon\Psi^u,\Psi^v)\). Hold the stationarity at both
stage ends, the \(x\) rims and the time rims. The contraction in E92
can be chosen wholly in the actual planar time and radial
rectangle. The radial scaling only improves its radial clearance,
with its physical time footprint retained. Both determinants
\(\Omega_{\rm pl}(\partial_x\Psi,\partial_z\Psi)\) and
\(\Omega_{\rm pl}(\partial_T\Psi,\partial_z\Psi)\) are multiplied by
\(\varepsilon\). If
\[
 M_{\rm init}=\int_0^1
       \max_{x,T}[-\Omega_{\rm pl}(\partial_x\Psi,\partial_z\Psi)]_+\,dz ,
\]
the exact strict combined width for these two successive scalar
schedules is \((1-\varepsilon)M(k)+\varepsilon M_{\rm init}<L_{\rm r}\)
in the actual literal \(y\)-rim of width \(L_{\rm r}\).
The ordinary majorant scheduling proof gives strict positivity and
stationary joins for each stage. In particular \(M(k)<L_{\rm r}\)
is sufficient for small positive scale. No time projection of an
arc is inverted in this construction.
[E92 relative contraction and physical extension](RETURN_E92_UPPER_ARC_CONTRACTION_20261201.md#embedded-core-plus-rims-and-the-e81-ambient-extension)

Let \(a_k(T,x)=A(x,k(x,T))k_T(x,T)\). The mixed column primitive
vanishing at the lower exterior face is zero through the core and
\[
         K_s(T,x)=(1-s)a_k(T,x)
\]
on the squeeze. The initializer changes the final profile to
\[
 K_f=(1-\varepsilon)a_k+
        \varepsilon\int_0^1
                \Omega_{\rm pl}(\partial_T\Psi,\partial_z\Psi)\,dz ,
\]
with the upper limit replaced by the current stage for the
partial profile. This error is \(O(\varepsilon)\) in both peak
and time-integrated height for a fixed clock and contraction.
The time footprint is no longer scaled, so an
order-\(\varepsilon^2\) initial estimate from isotropic dilation
does not follow. The \(E61\) normalized primitive is
\(P_{\rm col}=K-\theta K_f\), with \(0\le\theta\le1\) the
actual slice column fraction. The limiting schedule-independent
upper profiles for the two inverse signs are exactly the same,
\[
 \sup_{x,\,0\le s\le1}\max\{-(1-s)a_k,\ s\,a_k\}
 =\sup_x |a_k|
 =\sup_{x,\,0\le s\le1}\max\{(1-s)a_k,\ -s\,a_k\}.
\]
Each identity follows by maximizing over endpoints of the scalar
stage. This is sharp for this envelope using only \(0\le\theta\le1\).
The actual correlated column fraction can give a smaller signed
cost, which is found by measuring \(K-\theta K_f\) itself. In the
finite-scale envelope the two signs each incur \(O(\varepsilon)\)
error. In particular either sign and the joint absolute inverse
height are bounded by
\[
                  \mathcal C(k)=\int_{t_0}^{t_1}
                        \sup_x |A(x,k(x,T)) k_T(x,T)|\,dT
\]
up to arbitrarily small error, including the E61 edge support
correction. Use \(\mathcal C(k)<2T_*d_-\) with the actual inward
width \(d_-\) and outward plateau for the E60 inverse. With both
inward and outward tapers, the absolute sufficient test is
\(\mathcal C(k)<2T_*\min(d_-,d_+)\). A better test when retaining
the two signed profiles \(N_\pm(T)\) is
\(\int\max\{N_-/d_-,N_+/d_+\}\,dT<2T_*\) in one physical clock.
All strict gaps accommodate stationary slot faces and a positive
square on both radial tapers.
[E61 signed inverse](RETURN_E61_SLICE_TRANSPORT_20261201.md#signed-cost-physical-slot-and-first-missing-input)
· [E93 two radial signs](RETURN_E93_UPPER_ARC_BUDGET_20261201.md#signed-column-primitive-and-physical-inverse-budget)

## The separate sharp infima over lower retimings

**Width.** The infimum of \(M(k)\) is
\[
                    M_*=\max_{A=0}[-B]_+ .
\]
For each fixed \(x\), the map \(T\mapsto k(x,T)\) is onto, and at
\(A=0\) the correction \(A k_x\) vanishes. For sufficiency let
\(R>M_*\). On a neighborhood of \(\{A=0\}\),
\(B+R>0\) by compactness. On its compact complement, the
term \(C A^2\) dominates any nonpositive part of \(B+R\) for
sufficiently large constant \(C>0\). Prescribe the Eulerian
velocity \(k_x=v(x,k)\) with \(v(x,p)=C A(x,p)\) on the active
part of the \(x\) interval, starting from the identity on the
left. It fixes both time collars and through \(x\) is a smooth
path of increasing interval diffeomorphisms. The resulting
width sign is \(B+C A^2+R>0\). In an unused interior part of the
right literal \(x\) rim, \(A=B=0\). Undo the final time
diffeomorphism there by a stationary-end convex interpolation
back to the identity. This changes no tested width on that
literal part, preserves increasing time and gives exact identity
on a smaller full neighborhood of the exterior \(x\) face.
All changes fit within the original free product. The strict
condition \(M_*<L_{\rm r}\) therefore suffices for the rim width
in the small-scale limit, independent of the inverse budget.
It need not identify an attaining \(k\) at equality.

**Inverse envelope.** For any clock and each fixed \(x\),
\(\int |a_k(T,x)|\,dT=\int|A(x,p)|\,dp\) by change of variables.
Consequently the infimum of \(\mathcal C(k)\) is at least
\[
                     \mathcal C_*=\max_x\int|A(x,p)|\,dp .
\]
To attain this infimum in the limit, take a fixed compact inner
time interval \(J_T=[a_T,b_T]\) with \(\operatorname{supp}A\) in
its interior for all \(x\), with literal collars on both edges
of \(J_T\) and additional time beyond them. For \(\delta>0\) let
\[
 m_\delta(x,p)=\sqrt{A(x,p)^2+\delta^2},
 \qquad L_\delta(x)=\int_{J_T}m_\delta(x,p)\,dp.
\]
On \(J_T\) define the clock by the increasing cumulative map
\[
 \int_{a_T}^{k(x,T)}m_\delta(x,p)\,dp
            = L_\delta(x)\frac{T-a_T}{|J_T|}.
\]
It is smooth in \(x,T\), is the identity when \(A(x,\cdot)=0\),
and gives \(|A(x,k)|k_T\le L_\delta(x)/|J_T|\). Near the two
inner time ends the clock is affine, fixes the end value, and
has slope \(D(x)=L_\delta(x)/(\delta|J_T|)\ge1\).

Splice it to identity in the two spare time collars without
moving any label between the exterior of \(J_T\) and its
interior. For each spare interval let \(q\) be a smooth
nonnegative bump equal to one near its inner end, with a small
integral \(e>0\), and \(r\) a nonnegative smooth interior bump
of integral one, supported away from that end. Prescribe the
derivative \(1+(D(x)-1)(q-er)\) on the spare interval. Its
integral equals the interval length, and it is strictly positive
when \(e\) is small since \(D\) is bounded for fixed \(\delta\).
It matches the slope \(D\) on one end and \(1\) at the other,
and is the identity derivative on the \(x\) collars. Integrating
with the fixed endpoint value gives the required relative smooth
clock. The copied labels in the splice belong to the regions
with \(A=0\). Thus \(\mathcal C(k)\le\max_x L_\delta(x)
\le\mathcal C_*+\delta |J_T|\), proving the claimed infimum.
The procedure balances \(|U\,dV|\) without changing the marked
upper arc as a geometric curve. There is no width improvement
implicit in the generally nonzero derivative \(k_x\) of this clock.

## Joint strict test in a single inverse clock

Both strict budgets must hold in the same clock. For positive
trial bounds \(R,C_{\rm t}\), choose a closed inner time interval
\(J_T\) containing all active coefficients with temporal margins,
and restrict to clocks equal to the identity off its interior.
Let \(\xi(x,p)=k(x,\cdot)^{-1}(p)\) with the same collars. The
width test is exactly
\[
 (B+R)\xi_p-A\xi_x>0,\qquad \xi_p>0,
\]
because \(k_T=1/\xi_p\) and \(k_x=-\xi_x/\xi_p\) at
\(T=\xi(x,p)\). An equivalent joint strict witness for this
width and \(\mathcal C(k)<C_{\rm t}\) is the same width
inequality and
\[
                    \xi_p>(|J_T|/C_{\rm t})\,|A| .
\]
Here the equivalence permits one common time reparametrization
within \(J_T\) and a spare literal part of each \(x\) rim for
the relative joins.

For necessity from any strictly successful joint clock, let
\(f(T)=\sup_x |A(x,k(x,T))k_T(x,T)|\); it vanishes near the
ends of \(J_T\). The strict integral slack lets one choose a
smooth positive \(\vartheta'(T)\) exceeding
\((|J_T|/C_{\rm t}) f(T)\), with integral \(|J_T|\) and exactly
one on sufficiently small end collars. Indeed first take a
small smooth positive majorant on the active part, allocate the
end collars where \(f=0\), and use the remaining positive
integral slack in the interior. Integrate with endpoint values
fixed to obtain \(\vartheta\). Replacing \(\xi\) by
\(\vartheta\circ\xi\) multiplies the width form by
\(\vartheta'(\xi)>0\) and gives the second strict sign. On the
outer \(x\) rims the common reparametrization can be returned to
identity by a stationary-end convex interpolation of the two
increasing clocks where \(A=B=0\). Neither tested sign is spent
there. Conversely a clock with both signs gives
\(|a_k(T,x)|< C_{\rm t}/|J_T|\) throughout the active interval,
with a uniform gap by compactness, so \(\mathcal C(k)<C_{\rm t}\).
The width sign is unchanged under inversion. These linear
inequalities for one inverse clock and its fixed boundaries
provide a joint discriminator. The two separate sharp infima
alone supply no such witness.

## Folded rotation and disposition

On the separated E85 rotation write the marked positive half of
the upper arc in its scaled coordinates as
\[
 U=\epsilon_I r\sin\vartheta,\qquad
 V-t_c=\epsilon_t r\cos\vartheta,\qquad
 \vartheta=\beta(x)\alpha(r),\qquad p-t_c=\epsilon_t r .
\]
At \(\beta=1\) the chosen profile \(\alpha\) has a nondegenerate
upper time fold with \(\sin\vartheta\ne0\), and that fold persists
for regular \(\beta\) sufficiently close to one. Choose such a
value on the rising taper where \(\beta'>0\) and
\(\alpha>0\). The fold gives \(A=0\), whereas
\[
       B=-\epsilon_I\epsilon_t\,r^2
               \alpha(r)\,\beta'(x)\sin^2\vartheta<0 .
\]
Hence the radial-only width infimum is strictly positive
on this separated control. For isotropic dilation the two
vectors \(\Gamma_x\) and
\(\Gamma-(p-t_c)\Gamma_p\) are both multiples of the same
angular direction in the scaled plane, so their determinant is
zero. E93's limiting isotropic width is zero on that family,
and E85 already has the distinct zero absolute-inverse
conclusion for its reverse planar replay. This is a difference
between the sufficient rim constructions on the controlled
sector. No such fold or positive width lower bound has been
measured on the fixed residual.
[E85 separated rotation](RETURN_E85_FOLDED_SIDE_ARCS_20261201.md#positive-folded-control-on-separate-literal-labels)

All positive-width conclusions use true literal lower and upper
rims, both radial clearances and the actual later physical slot.
The full embedded cut and its relative ambient extension use E81
and E92 with the unchanged time and \(x\) collars. Complete
reference through passage then gives the absolute longitudinal
inverse and cancellation of the normalized action and graph cut
flux defect by E76. The original curved restrictions
\(\eta\mp I_0\,da_b\), marked end, both attachments, center and
held set retain their full neighborhoods. The fixed comparison
has verified actual side returns on E96's projected outer
collar, where the arc coefficients are small. Its complete
strict returns, arc jets and joint budget on the remaining core
still require actual data. E40 and E41 retain the
[sole register's](../REGISTER.md) full-data and compact-carrier
gates.
[E96 actual collar](RETURN_E96_SIDE_RETURN_20261201.md#actual-enlargement-around-the-projected-mismatch)
