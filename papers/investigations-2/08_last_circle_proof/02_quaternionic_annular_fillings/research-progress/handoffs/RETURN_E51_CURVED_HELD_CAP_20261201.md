# QAF-E51 · A short-window cap relative to the entire rounded held set

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed analytical E51 under B21. The [R18 request](REQUEST_R18_E51_E52_20261201.md), blob ae9732fb0224, designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. Baseline d3fa7e63d60a. Inputs are [E38](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) 472a0bb38806, [E42](RETURN_E42_NATIVE_PASSAGE_20261201.md) c72af5d27a31, [E44](RETURN_E44_ACTION_GENERATOR_20261201.md) 59b6760baf80, [E47](RETURN_E47_NATIVE_ARC_COMPARATOR_20261201.md) d23e48b5d54e, [E49](RETURN_E49_ACTION_REPLAY_20261201.md) b18b0656e30b, and [E50](RETURN_E50_ARC_AND_CLOCK_REPLAY_20261201.md) ca9f9b8b29fd.

Assume complete smooth boundary-relative traversal of the frozen E38
member \(A'\) in the original marked box. The resulting normalized
full-box action \(S\) gives a positive filled comparison preserving
the entire closed rounded \(C\) if
\[
 -\min S<2T_0d
\]
for the strictly interior time window and inward width specified below.
The comparison and the final literal primitive match have support
separated from \(C\), including its rounded excess inside the angular
\(D_0\). The condition uses one action extremum. The native traversal
and inequality remain unverified.

## The free cone and explicit physical width

Use \(I=r^2/2\), \(I_0=s^2/2\), \(s=1/128\), \(W=x+iy\), and the
unitary Cartesian coordinates of E38 with
\[
 \lambda=I\,dt+\eta,\qquad \eta=(x\,dy-y\,dx)/2,\qquad
 d\lambda=dI\wedge dt+\omega,\qquad \omega=dx\wedge dy.
\]
The outward cut orientation is \(dt\wedge\omega>0\). The closed E38 prism
\([I_0-\Delta,I_0+\Delta]\times[-T,T]\times\overline B_L\)
lies in the regular chart and the literal \(\widehat A=\lambda\) germ
of the existing filled comparator. The radial angular marking of a
point in that prism is
\[
 n=e^{it}\bigl(\sqrt{1-|W|^2/r^2},\,W/r\bigr).
\]
For fixed \(r\) it lies in the round angular disk \(D_\theta\)
if and only if \(\sqrt{1-|W|^2/r^2}\cos t>\cos\theta\)
on this branch.

In E38 the defining sublevel of the rounded closed \(C\) is
\[
 \left(2(r-s)/s\right)^{2m}
       +\left(|z|^2/L_+^2\right)^m\le c_0,\qquad
 |z|=\pi-d(n,n_c).
\]
Thus at every radius its angular projection is contained in
\(d(n,n_c)\ge\theta_C:=\pi-L_+c_0^{1/(2m)}\), with
\(\theta_0/2<\theta_C<\theta_0\). At \(r=s\) this is exactly its
angular section. The full primitive \(A'\) equals \(\widehat A\)
on an open neighborhood of \(C\). The compact cut section of \(C\)
therefore has a uniform inward angular enlargement and a uniform
two-sided radial neighborhood in this equality germ. Choose
\(0<\theta_a<\theta_b<\theta_C\) so that on some whole thin two-sided
radial band the primitives agree off a closed angular disk strictly
inside \(D_{\theta_a}\). This follows by first choosing an intermediate
radius below \(\theta_a\), sufficiently close to \(\theta_C\) for
the enlargement to cover its complement, and then choosing the
common radial width. All \(D_{\theta_b}\) radial rays miss \(C\).
The original thick \(P(D_0)\), the first adverse tube, and its
nested sub-tube already lie outside this free cone.

At the cut let
\[
 a_b(w)=\arccos\!\left(\frac{\cos\theta_b}
                   {\sqrt{1-|w|^2/s^2}}\right).
\]
Choose \(l_a=s\sin\theta_a<l<\rho<s\sin\theta_b\) and
\(0<T_0<a_b(\rho)\), where \(a_b(\rho)\) denotes the value at
\(|w|=\rho\). The closed central cylinder in the physical \((t,W)\)
variables is \([-T_0,T_0]\times\overline B_\rho\), strictly inside
the original cut box and \(D_{\theta_b}\). Set
\[
 q_b=1-\left(\frac{\cos\theta_b}{\cos T_0}\right)^2,\qquad
 d_{\mathrm{avail}}=\min\!\left\{\Delta,\ I_0-\frac{\rho^2}{2q_b}\right\}.
\]
Here \(q_b>0\), and \(T_0<a_b(\rho)\) implies
\(\rho^2<s^2q_b\), so \(d_{\mathrm{avail}}>0\). Fix
\(0<d<d_{\mathrm{avail}}\) and a small
\(0<e<\Delta\). Throughout the closed physical cylinder
\[
 I_0-d\le I\le I_0+e,\qquad |t|\le T_0,\qquad |W|\le\rho,
\]
one has \(\sqrt{1-|W|^2/(2I)}\cos t>\cos\theta_b\).
The worst inward value is at \(I_0-d\), \(|W|=\rho\),
and \(|t|=T_0\); moving outward improves the bound. This
is a strict geometric clearance in physical coordinates at
every radius. The cylinder is inside the regular comparator
prism and has positive distance from \(C\). In particular the
usable sufficient estimate for this choice of angles and time
is \(-\min S<2T_0d_{\mathrm{avail}}\), which allows a strict
choice of \(d\) with \(-\min S<2T_0d\).

## The curved faces and the unchanged marked action

Write \(a=j_s^*A'\), \(b=da\), and \(\iota_X(dt\wedge\omega)=b\).
The primitive is \(I_0dt+\eta\) on both faces and the side of
the original \(Q=[-T,T]\times\overline B_L\); there \(X=\partial_t\).
Assume that every trajectory in \(Q\) passes smoothly in finite
time from its entry face to its exit face. The actual exit
\(\psi\) preserves \(\omega\), including at the variable hit time:
the time-derivative term in its differential is a multiple of
\(X\) and \(b(X,\cdot)=0\). For \(|w|\ge l_a\), the entire
vertical reference line lies outside \(D_{\theta_a}\), so
\(\psi(w)=w\); in particular \(\psi\) restricts to an exit of
\(\overline B_\rho\) onto itself. The normalized action
\[
 S(w)=\int_{\gamma_w} a-2TI_0,\qquad
 dS=\psi^*\eta-\eta
\]
uses the actual full marked orbit \(\gamma_w\). The face
restrictions of \(a\) are \(\eta\); differentiating the path
integral has zero interior term by the characteristic equation.
The standard side sets its constant. Thus \(S\) is smooth
on the closed disk and zero off \(\overline B_{l_a}\).
The E38 exact Hopf scalar gives \(\int S\,\omega=0\), by
integrating the physical primitive along the complete trajectories
with entry area \(\omega\) and canceling the comparator outside
the box. [E42 action ledger](RETURN_E42_NATIVE_PASSAGE_20261201.md#exact-primitive-and-signed-action-balance)

On the cut consider the curved product
\[
 \mathcal B_b=\{(t,w): |w|\le\rho,\quad -a_b(w)\le t\le a_b(w)\}.
\]
It has two graph faces \(j_\pm(w)=(\pm a_b(w),w)\) and a
cylindrical side. Both faces have a uniform open standard
germ since \(\theta_a<\theta_b\). The side has a uniform open
standard germ since \(l_a<\rho\). Relative to the defining
functions \(t+a_b(w)\) at entry and \(t-a_b(w)\) at exit,
\(\partial_t\) has derivative \(1\). Thus the direction is inward
at the lower graph and outward at the upper graph. The side
is invariant, the two graph directions remain transverse up
to its corners, and the label disks are smooth, with \(a_b>0\)
even on their edges.

Every native trajectory in this product is precisely the shorter
segment of a full \(Q\)-trajectory with its two straight tails
discarded. The outer straight portion reaches \(j_-(w)\) from
\((-T,w)\). After a hit of \(j_+\), the trajectory runs vertically
to the far end of \(Q\) and cannot cross the graph again.
Backward from an interior point, the same side and face
arguments give the one crossing of \(j_-\). The resulting
marked exit \(w\mapsto\psi(w)\) is unchanged. The primitive
restrictions on the graph faces in their disk coordinates are
\[
 a_-=\eta-I_0\,da_b,\qquad a_+=\eta+I_0\,da_b,\qquad
 da_-=da_+=\omega .
\]
Use the same area orientation on both disks, with the entry
carrying the opposite induced boundary orientation. The
discarded tails contribute
\(I_0(2T-a_b(w)-a_b(\psi(w)))\), so the physical curved flight
action is
\[
 \mathcal A_b(w)=S(w)+I_0\big(a_b(w)+a_b(\psi(w))\big),
 \qquad d\mathcal A_b=\psi^*a_+-a_- .
\]
The offset depends on both endpoints. The side-normalized
\(S\) used for the generator is the full-box action or, equivalently,
the curved action less this offset.

## The short-window generator and cap

Use the sign \(\iota_{V_H}\omega=d_WH\). E44 and E49 give the
Eulerian Hamiltonian per unit \(u\) for
\(\psi_{\sqrt u}=D_{\sqrt u}\psi D_{\sqrt u}^{-1}\) at \(u>0\):
\[
 K_u(z)=S\big(\psi^{-1}(z/\sqrt u)\big),\qquad K_u\ge-A_-,
 \quad A_-=-\min S.
\]
Indeed for the linear dilation parameter \(\lambda>0\) the velocity
is \((E-(\psi_\lambda)_*E)/\lambda\), with
\(\iota_E\omega=2\eta\). Its normalized Hamiltonian is
\(2\lambda S(\psi^{-1}(z/\lambda))\), yielding the formula
after \(u=\lambda^2\). The support is in
\(\overline B_{\sqrt u\,l_a}\). Initialize at \(\epsilon>0\)
with the E44 smooth area-preserving path \(g_v\) from the
identity to \(\psi\), supported in a fixed disk of radius
\(l<\rho'<\rho\), with normalized Hamiltonian \(J_v\). E44
constructs the relative disk path by Smale's square theorem,
finite \(C^1\)-small planar interpolations and parametric relative
area Moser fixing the endpoints. The path
\(D_\epsilon g_vD_\epsilon^{-1}\) reaches \(\psi_\epsilon\)
with Hamiltonian \(\epsilon^2J_v(z/\epsilon)\). Choose
\(\epsilon\rho'<l\). This construction uses only smooth paths
at positive dilation parameters.

Given \(A_-<2T_0d\), choose \(A_-/(2T_0)<b_*<d\) and a tail
duration \(A_-/b_*<D<2T_0\). Allocate a stationary ramp for
the scaled initialization in the remaining positive time.
On the tail set \(u'=(1-\epsilon^2)q(t)\) for a nonnegative
smooth bump \(q\) of integral one, supported in its time
interior and with sup norm as close to \(1/D\) as desired.
Choose \(A_-\|q\|_\infty<b_*\). The tail generator is \(u'K_u\).
After fixing the two ramps, take \(\epsilon\) sufficiently
small that the negative minimum of the scaled starting
Hamiltonian times its ramp speed is greater than \(-b_*\).
The joins and both ends are stationary. The result is smooth,
has compact support in \((-T_0,T_0)\times B_l\), has exact
marked exit \(\psi\), and satisfies \(H>-b_*\).
[Initialization and sign](RETURN_E44_ACTION_GENERATOR_20261201.md#dilation-and-initialization)

There is also a mixed-generator branch if the measured exit
has \(P_y>0\) in the fixed marking. E32 constructs its side-zero
function \(f\) for the mixed generating function \(xP+f(x,P)\),
supported in \(B_l\) with \(\|f\|_\infty\le 2l^2\).
The interpolation from \(xP\) to \(xP+f\) has Hamiltonian \(+f\)
evaluated in output coordinates, with the same lower bound and
support. A stationary ramp on \([-T_0,T_0]\) with nonnegative
derivative and sup norm arbitrarily near \(1/(2T_0)\) fits the
same inward budget if \(-\min f<2T_0d\), in particular if
\(2l^2<2T_0d\). The subsequent support and curved comparison
are identical for this branch.
[E32 mixed generator](RETURN_E32_EXIT_GENERATOR_20261201.md#normalization-and-generating-function)

For the cap choose \(\chi'(I)\ge0\) compactly supported in
\((I_0-d,I_0)\), with integral one and
\(b_*\|\chi'\|_\infty<1\). A plateau bump near a constant on
that interval supplies it since \(b_*<d\). Take \(\chi\) to
be its integral from \(I_0-d\), hence zero near the lower radial
face and one on an open plateau about the cut. On the full ball
and a small outward strip set
\[
 A_{\rm p}=\widehat A+\chi(I)H(t,W)\,dt
\]
in the standard prism and use \(\widehat A\) outside its angular
and inward support. The outward plateau is only used to the
small outward strip needed for the subsequent collar match.
There is no outward return cutoff on this preliminary cap.
In its support
\[
 dA_{\rm p}=\omega+(1+\chi'H)dI\wedge dt+\chi\,d_WH\wedge dt,\qquad
 (dA_{\rm p})^2=2(1+\chi'H)dI\wedge dt\wedge\omega>0 .
\]
Wedge products sharing \(dt\) or with three \(W\)-covectors
vanish. All perturbed points lie in the central physical cylinder
and therefore miss \(C\), regardless of the value of the positive
peak of \(H\). The perturbation is additive at the fixed physical
\(I\). It does not implement a shift to \(I_0+H\). Its inward
cutoff is identically zero near the lower edge, and the Cartesian
center retains its original comparator germ.

The cut trace in \(\mathcal B_b\) is
\(b_H=\omega+d_WH\wedge dt\). Its positive
characteristic is \(\partial_t+H_y\partial_x-H_x\partial_y\),
since \(\iota_{\partial_t}b_H=-d_WH\) and
\(d_WH(H_y\partial_x-H_x\partial_y)=0\).
It crosses the whole curved product. Both curved faces lie
beyond the central time window, and the Hamiltonian has a
side collar, so its clipped map is the same marked \(\psi\)
with the stated face and side germs. On a full Hamiltonian
flight Cartan's formula gives
\(S(w)=\int (H+\eta(V_H))(t,\Phi_t w)\,dt\), because the
side constant is zero and the endpoint is \(\psi\). Integrating
over the marked disk gives \(\int S\omega=2\int H\,dt\wedge\omega\)
by area preservation and
\(\eta(V_H)\omega=H\omega-d_W(H\eta)\). Thus this particular
preliminary cap already has exact Hopf flux; no disjoint
scalar retuning is needed.

## Relative comparison and its physical derivatives

For \(i=\mathrm n,\mathrm H\) write \(X_i\) for the native or
model characteristic and \(\varphi^i\) for its flow, and
\(\tau_i(w)\) for its positive travel time in \(\mathcal B_b\).
The graph transversality gives smooth \(\tau_i\) on the closed
label disk. The model duration is
\(\tau_{\mathrm H}(w)=a_b(w)+a_b(\psi(w))\). In a side collar
both durations are \(2a_b(w)\). Choose
\(0<c<\min_{i,w}\tau_i(w)\) and a smooth nondecreasing \(G\)
on \([0,1]\), equal to zero and one near the respective ends.
Use
\[
 \ell_i(v,w)=cv+(\tau_i(w)-c)G(v),\qquad
 \Xi_i(v,w)=\varphi^i_{\ell_i(v,w)}(j_-(w)).
\]
Then \(\partial_v\ell_i>0\); near entry the elapsed time is
\(cv\), and near exit its difference from the terminal time is
\(c(v-1)\). These charts are smooth diffeomorphisms of the
product with corners: transversality at entry and transport
give full derivative, and unique full traversal gives
bijectivity. The characteristic kernel eliminates the
variable-time terms when pulling back the trace. By closedness
and the identical entry area, \(\Xi_i^*b_i=\omega\).
The positive direction of \(\partial_v\) together with the
marked \(\omega\) gives the physical orientation.

The map \(\Psi=\Xi_{\mathrm H}\Xi_{\mathrm n}^{-1}\) pulls
\(b_H\) back to \(b\). Near entry the charts agree at the
same short elapsed time in the common primitive germ. Near exit
they agree in the same short backwards time from the same
\(j_+(\psi w)\). Near the side, both flows and their times agree
on the entire family. These open agreements include the
corners by their product parameterization. Hence \(\Psi\)
extends by the identity on the original cut with compact
support in \(\operatorname{int}\mathcal B_b\).

For the native inputs use \(g=h_{\kappa_*}^{-1}\) at the
fixed E38 crossing and \(A'=g^*A_{\rm seed}\), \(F'=g^*dA_{\rm seed}\).
At a physical point \(z\), each vector used in \(b\), \(F'\)
or the primitive is fed to its seed value by \(Dg_z\).
For example
\(b_z(\xi,\zeta)=(dA_{\rm seed})_{g(z)}
 (Dg_z Dj_s\xi,Dg_z Dj_s\zeta)\) in marked cut arguments.
The inverse differential is computed along the inverse relocation
trajectory by evolving the terminal vector through its full
variational equation, including radial components and derivatives
of all velocity cutoffs. In the curved flow charts,
\[
 D\Xi_i(\dot v,\dot w)
 =D\varphi^i_{\ell_i}Dj_-(\dot w)
    +X_i(\Xi_i)\big(\partial_v\ell_i\,\dot v+d_w\ell_i\,\dot w\big),
 \qquad Dj_-(\dot w)=(-da_b(\dot w),\dot w).
\]
In particular the native exit-time derivative uses
\[
 d\tau_i(\dot w)=
 -\frac{d(t-a_b(w))\big(D\varphi^i_{\tau_i}Dj_-(\dot w)\big)}
        {d(t-a_b(w))(X_i)}
\]
with terminal evaluation and denominator \(1\) in the common
upper germ. The comparison differential is
\(D\Psi=D\Xi_{\mathrm H}(D\Xi_{\mathrm n})^{-1}\)
at the corresponding parameter point. No physical slice
monotonicity is assumed for the native field.
[E42 full inverse transport](RETURN_E42_NATIVE_PASSAGE_20261201.md#exact-coefficients-from-the-ambient-inverse-transport)

A smooth rounded three-ball containing \(\operatorname{supp}\Psi\)
can be chosen strictly inside \(\mathcal B_b\). Use the coordinates
\((t/a_b(w),w)\) and round a slightly smaller product by high
even powers as in E32. Hatcher's path connectedness of the
boundary-relative three-ball group, with the smooth common-collar
refinement in E32, supplies an isotopy \(\Psi_v\) from the
identity to \(\Psi\) supported in this ball. In that refinement
finite \(C^1\)-small smooth parameter interpolations followed by
a thin logarithmic collar flattening give a fixed collar and
keep the endpoints. Thus the entire angular support of the
isotopy lies compactly inside \(D_{\theta_b}\), with no need
to pass through \(C\).
[E32 relative three-ball extension](RETURN_E32_EXIT_GENERATOR_20261201.md#relative-comparison-on-the-original-cut) ·
[Hatcher, Appendix (1), p. 604](https://pi.math.cornell.edu/~hatcher/Papers/SmaleConjecture.pdf#page=52)

On radial angular coordinates put
\(\Gamma(r,n)=(r,\Psi_{\sigma(r)}(n))\) for a cutoff \(\sigma\)
equal to one near \(s\), zero outside a thin two-sided radial
band. For the angular support choose the band so its closure
lies inside the regular comparator prism and the available
outer strip. The full angular cone of the support misses \(C\)
at every radius. The image of each angular slice lies in the
same angular ball, since the isotopy is the identity outside
it. The radial cutoff makes this a diffeomorphism, equal to
the identity near the center and all held sets. At \(n'=\Psi_v(n)\),
\(v=\sigma(r)\), the inverse differential in the radial angular
coordinates is
\[
 D\Gamma^{-1}(\dot r,\dot n')
 =\big(\dot r,(D_n\Psi_v)^{-1}
          [\dot n'-\sigma'(r)\dot r\,\partial_v\Psi_v(n)]\big).
\]
The forward formula is
\((\dot r,D_n\Psi_v\dot n+\sigma'\dot r\,\partial_v\Psi_v)\);
compose with the radial chart derivative
\((\dot r,\dot n)\mapsto n\dot r+r\dot n\) for Cartesian
vectors. In particular the pullback \(A_c=\Gamma^*A_{\rm p}\)
uses the full forward derivative and has tangential curvature
\(b\) on the same physical cut.

## Collar matching with the entire \(C\) fixed

The cap and native forms now agree literally on a thin common
two-sided band off \(D_{\theta_b}\). The equality follows from
the preceding strict angular clearances, the primitive germ
off \(D_{\theta_a}\), and the identity of \(\Gamma\) there.
These supports have angular closure strictly inside
\(D_{\theta_b}\). Write \(u=r-s\) and
\(F_i=du\wedge p_i+B_i\) for \(i=c,e\), where \(F_c=dA_c\)
and \(F_e=dA'\). At \(u=0\) both have the same tangential
\(B_i=b\), and positivity is the inequality \(p_i\wedge b>0\)
in the cut orientation. Therefore the convex curvature path
\(F_v=(1-v)F_c+vF_e\) is positive on the cut and, by compactness,
on a common thin band. With
\[
 \Theta(u)=\int_0^u(p_e-p_c)(z)\,dz
\]
one has \(d\Theta=F_e-F_c\) by closedness and the common
cut trace. The one-form \(\Theta\) vanishes on the cut
and off the angular buffer. Solve \(\iota_{Z_v}F_v=-\Theta\)
there and cut the field off radially inside the common band.
Its flow \(m_v\) fixes the cut and is identity off the buffer.
The estimate \(|du(Z_v)|\le K|u|\) on a common band, from
vanishing on the cut, gives a smaller band whose trajectories
stay in the cutoff plateau. Here \(m_1^*F_e=F_c\), so
\(A_m=(m_1^{-1})^*A_c\) has curvature \(F_e\) there.
The physical inverse differential of \(m_1\) is the inverse
of the full fundamental matrix for \(DZ_v\) along the
corresponding trajectory. This includes the terms from
differentiating the radial cutoff. In particular evaluation
of \(A_m\) uses
\(A_{\rm p}|_{\Gamma(m_1^{-1}(z))}
 D\Gamma_{m_1^{-1}(z)} Dm_1^{-1}|_z\) on each argument.
All flows and inverses fix open germs of the protected cone
complement. [E19 inverse collar direction](RETURN_E19_ONE_CUT_REPLAY_20261201.md#two-sided-matching-inverse-direction-and-gauge)

On the smaller common band \(A'-A_m=df\) for a single-valued
smooth real \(f\), since the band retracts to \(S^3\).
The difference is zero outside the angular buffer.
Normalize \(f\) to zero on the connected open set
\((-\delta,\delta)\times(S^3\setminus\overline D_{\theta_b})\).
For \(\theta_b<\theta_*<\theta_C\), its
closed subband times \(S^3\setminus D_{\theta_*}\) is a compact
connected fixed region on whose neighborhood this normalized
potential vanishes. All portions of \(C\) within the gauge
band have angular distance at least \(\theta_C\), so the
gauge \(d(\beta(u)f)\), with \(\beta=1\) on a still smaller
cut collar and compact radial support, is zero on an open
neighborhood of \(C\). The Moser support also misses that
entire set. The resulting cap agrees literally with \(A'\)
on a full two-sided collar and glues in the original marking.
Outside the replacement, \(A'\) is retained with original
radial end and both Cartesian attachment-cap germs. On the
filled side the center, all of the original thick complement,
the rounded excess of \(C\), and the first adverse tube keep
their prescribed primitives. No modification beyond the
outward comparison strip is required.

This yields a conditional positive exact filling of the original
marked cut for the single frozen native member. The useful
geometric radii and admissible width come from the literal
protected neighborhood. Full boundary-relative traversal and
the strict negative action margin for the shorter window still
need evidence on that member. E40 and E41 remain held.
