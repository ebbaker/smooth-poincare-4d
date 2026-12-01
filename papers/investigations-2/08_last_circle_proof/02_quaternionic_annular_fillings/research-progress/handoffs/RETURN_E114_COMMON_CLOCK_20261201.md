# QAF-E114 · Joint feasibility of the two side rims and the inverse slot

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded analytical E114 under B23, checkout
**634f5a9a4d50**, following R45. Exact serving model variant and effort
unavailable. Inputs are
[E85](RETURN_E85_FOLDED_SIDE_ARCS_20261201.md) **7c166e95bb64**,
[E99](RETURN_E99_RADIAL_ARC_CLOSURE_20261201.md) **e9d3945768e2**,
[E102](RETURN_E102_DISPLACED_SIDE_ENTRY_20261201.md) **9658a45e4079**,
[E105](RETURN_E105_CORE_HEIGHTS_20261201.md) **8d84d7f7a7fb1**,
[E109](RETURN_E109_STRIP_HOLONOMY_20261201.md) **f5270d2d8ebe**,
[side return](../../manuscript/side_return_budget.tex) **79995c12ac2c**
and [side sweep](../../manuscript/side_swept_cut.tex) **71e07ee06b84**.
The original-end evaluation uses the actual field on its verified
projected collar. The explicit obstruction below uses an auxiliary
positive comparison on a separated literal cylinder.

A strictly returning graph admits the E105 common radial-squeeze
clock exactly when a compact linear optimization has positive margin.
Nonnegative measures annihilating one relative gradient give the
dual. An oriented path assembled from the three budget fields gives
a direct obstruction and can spend its slot budget at different
transverse labels. A compactly supported physical control, which can
also have a genuine folded upper arc, satisfies the separate tests
and the joint pointwise gradient tests but fails this path test.

## Physical data and the active clock interval

Keep the original oriented real positive-square comparison \(B_U\) on
the twice-punctured minus Miller–Schupp specimen, its E38 exterior,
E59 placement and E70 path, the end, both attachments and cap germs,
center \(J\), and full held set \(C\). Use E59's \(s=1/128\),
\(I_0=s^2/2\), and literal primitive \(I\,dt+\eta\) with
\(\eta=(x\,dy-y\,dx)/2\). All side flights use the actual elapsed
field \(\iota_ZdB_U=-dx\). Fix a smooth relative lower height
\(D(x,p)\) with complete strict first upper hits \((I_0+U,V)\).
Let \(P=UV_p\), \(B_1=UV_x\), and
\(M=\max(0,D,P,|P-D|)\), using the physical lower time \(p\).
The elapsed hit time has compact positive bounds and both radial
clearances follow from strict return and compactness. Folding of
\(p\mapsto V\) and internal turns in \(y\) are permitted.

Use a closed active time interval \(J_0=[p_-,p_+]\) of length \(W\)
containing the supports in its interior. The clock is identity on
the fixed physical time collars outside it and near both ends
within it. The width used in the latter condition can shrink
within the spare literal space. Fix the held \(x\) collars also,
with spare literal space for the interpolation below. The
widths \(L_\ell,L_r\) are the usable
physical lower and upper **side** rims in \(y\). The allowed
negative height in the distinct literal later slot is \(d_*\) in
\(I\), with duration \(2T_*\), genuine outward plateau and
\(C_*=2T_*d_*\). Thus \(C_*\) has the units of \(M\,dp\).

At \(T=\xi(x,p)\), write \(p=k(x,T)\), so
\(k_T=1/\xi_p\), \(k_x=-\xi_x/\xi_p\). The lower lift at
fixed physical \(p=k(x,T)\) demands
\(L_\ell\xi_p+D\xi_x>0\), and the descending upper radial squeeze
demands \((B_1+L_r)\xi_p-P\xi_x>0\). The integrated limiting inward
envelope is \(\int_{J_0}\sup_x M(x,k)k_T\,dT\). Its strict
comparison with \(C_*\) is equivalent, with the relative
reparametrization, to \(\xi_p>m:=WM/C_*\), hence also
\(\xi_p>0\). Indeed if the integral succeeds, postcompose
\(\xi\) by a common smooth increasing map with derivative
above \(W\sup_x(M(x,k)k_T)/C_*\), integral \(W\), and derivative
one near the two ends of \(J_0\). The strict slack and the
vanishing envelope near the ends permit these end values. Both rim
inequalities are multiplied by its positive derivative. Restore
\(\xi=p\) on the smaller literal outer \(x\) collars by convex
interpolation in the spare literal \(x\) space where
\(D=P=B_1=M=0\). The converse follows by the uniform pointwise
strict gap. If time collars are reserved to have fixed positive
width, use the length of the free interval for \(W\), with its
spare literal ends. A uniform bound with a whole-interval length
has the integrated converse as well, but its necessity needs the
freedom to shrink the collars used in uniformizing.

The lower lift fits between \(I_0\) and \(I_0+D\); the upper
squeeze fits between \(I_0\) and \(I_0+U\) at fixed physical
upper time. The two zero-height time interpolations use arbitrarily
thin positive literal subrims and contribute zero mixed curvature.
Positive radial scale leaves every folded upper arc embedded.
At a small positive scale the E92 relative contraction is supported
in the same cleared planar rectangle and contributes \(O(\varepsilon)\)
to both costs. Thus strict budget slack leaves room for stationary
joins and full face and corner neighborhoods. This test uses the
E105 stage-independent signed envelope and its common rim stages.
Measuring the actual column fraction or changing the closure
isotopy can change the required budgets.

## An exact relative dual and finite strict witnesses

Write \(Q=J_x\times J_0\), and let \(\mathcal U\) be the real
smooth clock variations vanishing near the two ends of \(J_0\)
and on the prescribed relative \(x\) collars. Set \(\xi=p+u\)
with \(u\in\mathcal U\).
In coordinate order \((x,p)\) use the three normalized coefficient
fields and baseline residuals
\[
 v_\ell=(D/L_\ell,1),\quad
 v_r=(-P/L_r,1+B_1/L_r),\quad v_s=(0,1),\qquad
 b=(1,1+B_1/L_r,1-m).
\]
The required residuals are \(r_i=b_i+v_i\cdot\nabla u\),
\(i\in\{\ell,r,s\}\). Their maximized common margin is
\[
 \mathcal L=\sup_{u\in\mathcal U}\min_{i,z\in Q}r_i(z)
 =\min_{\mu}\sum_i\int_Q b_i\,d\mu_i,
 \tag{1}
\]
where \(\mu_i\) are finite nonnegative Borel measures with
\(\sum_i\mu_i(Q)=1\) and
\[
 \sum_i\int_Q v_i\cdot\nabla u\,d\mu_i=0
 \quad\text{for all }u\in\mathcal U .
 \tag{2}
\]
In particular \(\mathcal L>0\) is equivalent to strict clock
feasibility, and one admissible \(\mu\) with value at most
zero proves infeasibility. Condition (2) is distributional
conservation of the sum of the three vector measures in the free
clock region, with testing restricted by the fixed collars.

For the proof use \(C(Q)^3\) with its sup norm and strictly positive
open cone. For a trial margin \(c\), if the affine set
\(b-c\mathbf 1+\{(v_i\cdot\nabla u)_i:u\in\mathcal U\}\)
misses this cone, continuous separation against the open cone gives
a nonzero linear functional annihilating the full variation space.
The functional is nonnegative on the closed positive cone, since
otherwise its values on the open cone would be unbounded below
by adding multiples of a nonnegative test function to a strictly
positive one. The infimum of its values on the open cone is zero
by scaling. Riesz representation and normalization give (2) and
\(\sum_i\int b_i\,d\mu_i\le c\). In the other direction testing
a strict clock gives a value greater than \(c\) for every such
measure. The normalized feasible set is weak-* compact, since
the tests in (2) are continuous, and contains a point mass in a
fixed collar. The continuous objective attains its minimum.
Varying \(c\) proves (1).

For fixed rim widths this also gives the exact infimum of the
admissible slot budget in the clock construction. First test the
two rims and positive time derivative by setting \(m=0\) in (1).
If their strict margin is positive, let \(b^0=(1,1+B_1/L_r,1)\).
The feasible measures in (2) are independent of \(C_*\), and
\(\sum_i\int b_i^0\,d\mu_i\) is bounded below by that positive
margin. The common clock exists precisely for
\[
 C_* > W \max_\mu
           \frac{\int_Q M\,d\mu_s}{\sum_i\int_Q b_i^0\,d\mu_i} .
\]
The maximum is attained by compactness. If the two-rim margin
at \(m=0\) is nonpositive, every finite slot budget fails the
strict joint test.

A finite positive certificate is a smooth relative trial \(u\)
and verified strictly positive cell lower bounds for its three
residuals. For example choose a cutoff supported outside the held
collars and a polynomial trial multiplied by that cutoff. At a
fixed degree evaluate the residuals at mesh centers and bound
their oscillations on each cell using enclosures of the physical
coefficients and the first two derivatives of the trial. For a
linear search, fix coefficient bounds for the trial basis and use
them to bound the oscillation before solving the linear sampled
inequalities. A sufficient mesh and basis detect any strict
smooth witness with arbitrarily accurate coefficient enclosures.
In fact a smooth clock that is zero on a prescribed collar can
first be cut off in a slightly larger collar with arbitrarily
small \(C^1\) error, by vanishing of its jets at the held edge.
On the remainder approximate in \(C^1\) by polynomials and
multiply by a cutoff equal to one there. The strict minimum
survives approximation. The maximum defining \(m\) takes
enclosed continuous inputs and needs no differentiation, or its
oscillation can be bounded by those of its entries. These are
certificates for an already selected physical graph. A coarse
failed grid search is insufficient for deciding the smooth
problem, and (2) requires genuine relative conservation.

For a direct dual certificate, let a piecewise smooth path satisfy
\(\dot\gamma=\sum_i a_i v_i\), with \(a_i\ge0\) integrable and
positive total weight. Allow its endpoints \(A,B\) on the held
collars, or take a closed path. The pushforwards
\(\gamma_*(a_i\,ds)\), normalized together, satisfy (2).
Their unnormalized objective equals
\[
 p(B)-p(A)-\int a_s m(\gamma(s))\,ds .
 \tag{3}
\]
This is the clock increase available at the fixed ends minus the
slot charge accumulated along the path. In particular an upper
rim characteristic can travel toward decreasing physical time,
with the two slot-only legs at different fixed \(x\). The
single-column condition \(\sup_x\int M(x,p)\,dp<C_*\) would
miss that obstruction.

## Realized control with a nonlocal obstruction

Use a separated literal cylinder as in E85 and E102, disjoint from
the smaller genuine mismatch. In this example express \(x,p\)
in unit intervals whose time endpoints are the tested relative
marks. One can rescale the side, time and radial
coordinates in a physical chart with \(\ell_I\ell_t=\ell_x\ell_y\)
so that both terms of \(dI\wedge dt+dx\wedge dy\) carry the same
scale. The widths and slot budget below are the specified
normalized trial budgets. Choose
\[
  D=d f(x)\kappa(p),\qquad
  \phi_{x,z}(p)=p+z\,w(x)\sigma(p),\qquad 0\le z\le1 .
\]
Here \(d>0\) is small, and \(0\le f,\kappa\le1\) are smooth
relative cutoffs. Take \(f=1\) on \([1/3,2/3]\) and
\(\kappa=1\) on \([.02,.98]\). Take \(\sigma=1\) on
\([.4,.6]\), zero near the time endpoints, with
\(\|\sigma'\|_\infty\le4\). Choose \(w(x)=-.30(x-1/2)\)
on \([1/3,2/3]\), with \(\|w\|_\infty\le .08\).
Choose both \(f,w\) supported in \((1/5,4/5)\).
These bounds give
\(\partial_p\phi_{x,z}>1/2\).

There is a true physical realization, with \(u=I-I_0\).
Let \(g(y)\) be a smooth nonnegative compact plateau-clock
density inside \((a,b)\) with integral one, let
\(z(y)=\int_a^y g(v)\,dv\), and let
\(v_{x,z}=\partial_z\phi_{x,z}\circ\phi_{x,z}^{-1}\).
Add \(K\,dy=-g(y)\chi(u)u\,v_{x,z(y)}(t)\,dy\) to the
literal primitive, with the radial cutoff one for \(|u|\le2d\)
and supported in \(|u|<4d\). Its half-square is
\(h=1+K_x\) in the oriented physical product, since
\(p_t=1\). The fixed scaled profile has \(K_x=O(d)\), so
\(h>0\) for sufficiently small \(d\), and the cutoff and test
band can be placed inside both actual radial margins. The planar
side equation has \(t'= -K_I\), \(u'=K_t\) with the prime
in physical \(y\). On the cutoff plateau its solution is exactly
\((u,t)=(D/\partial_p\phi_{x,z},\phi_{x,z}(p))\); it never
leaves the plateau. Thus at the upper section
\[
 V=\phi_{x,1}(p),\qquad U=D/V_p,\qquad P=D,\qquad
 B_1=D V_x/V_p,\qquad M=D .
\]
The elapsed side time is \(b-a-B_1\), since
\(\partial_z[(D/\partial_p\phi_{x,z})\partial_x\phi_{x,z}]
=(D/\partial_p\phi_{x,z})\partial_xv_{x,z}(\phi_{x,z})\).
It is strictly positive by the square estimate. This checks
the normalized side action, which is zero here. The added
primitive and its exterior derivative have a \(dy\) factor,
so the original flat-cut flux is preserved in this literal
cylinder. The perturbation is supported away from the original
held time, side, curved, radial and corner neighborhoods.

Take \(C_*=d\), \(L_r=.03d\) and
\(L_\ell>\sup|B_1|\). Identity meets the lower and slot tests
together, since \(\int\sup_x M\,dp=d\int\kappa\,dp<d\).
The inverse clock \(\xi=V\) meets both rim inequalities
together and the held clock values. Its gradient can be
multiplied pointwise by a positive scalar to meet the slot
inequality as well. The resulting pointwise choices need not
be gradients of one clock with the held values.

In fact start a path at \((2/3,0)\), follow \(v_s\) to
\((2/3,.55)\), follow the upper field to \((1/3,.46)\),
then follow \(v_s\) to \((1/3,1)\). On the upper leg
\(P=d\), \(B_1=-.30d\) and
\(dp/dx=-(B_1+L_r)/P=.27\); the displayed path stays in the
common plateaus. Its two slot legs have charge at least
\((.55-.02)+(.98-.46)=1.05\), while the fixed time difference
of the endpoints is one. Formula (3) obstructs every single
clock for these three strict tests. With the two rim widths
fixed, the required slot budget is at least \(21d/20\) by
the same path and at most \(25d/17\) by the two-rim clock
\(\xi=V\) and \(V_p\ge 1-.08\cdot4\).

A genuine E85 half-turn may be added on a disjoint interior
\(x\)-sector of the same literal control, with \(D=0\) in that
sector and time support inside \([.4,.6]\). By shrinking
its radial and time scales choose \(\sup[-B_1]_+<L_r\) and
\(\sup|P|<d\) there. Keeping the identity clock on this
sector meets both rims there and keeps the global slot
envelope bounded by \(d\kappa\), because the shear sector
still supplies this value. The two-rim clock for the shear
is already the identity near the folded sector. The path
and its obstruction are unchanged. On the fold itself
\(P=0\) so the upper test reduces to \(B_1+L_r>0\), as
required. E85's separate reverse planar replay has identity
longitudinal exit and side-normalized zero action on that
folded sector. On the shear sector the original flat
longitudinal cut already has literal trace, since \(K\) vanishes
at \(u=0\). Thus the obstruction belongs to the selected graph,
clock envelope and budgets on this physical control.

## Actual collar, normalization and remaining input

On the verified original projected collar, take \(D=0\). E105's
whole-band Taylor estimates give \(U=O(w^N)\),
\(V=p+O(w^N)\), and \(\tau_+=b-a+O(w^N)\) in each fixed
jet. The constants are uniform along the collar for each fixed
\(N\). In the identity clock this gives \(P,B_1,M=O(w^N)\),
so both width inequalities and the pointwise slot inequality
hold there with a uniform positive gap for small \(w\), for
the fixed actual positive widths and duration. This is a test
of genuine physical flights on those labels. It supplies no
continuation of the height or the clock across the free core.
For an all-label trial graph the independent signed check is
\(\int_{J_0}(P-D)\,dp=0\) at each \(x\), with side action
\(d\mathcal A=(P-D)\,dp+[B_1+\tau_+-(b-a)]\,dx\).
E109's signed guard-face area comparison can help certify a
launch if the true core speed deficit and derivative bound
are provided; the area scale and the strict two-sided radial
and upper overshoot distances must be evaluated in its same
physical metric.

When an actual returning graph and strict joint witness are
available, the complete core and rims give the E102 embedded
proper disks with unchanged boundary germs. The E81/E92 relative
extension applies, using Hatcher's disk embeddings, Appendix
(5), on the marked three-dimensional slices. The reference
longitudinal trace has a positive minimum slice coefficient
and traverses in compact time; that time is distinct from the
side-flow horizon. E61 normalizes the running column integral
by subtracting the actual slice mass fraction times its final
value. The sign of the resulting inward inverse envelope uses
\(\max(0,D,P,|P-D|)\) after the lower lift, core and upper
squeeze. Strict slack accommodates the support correction and
the small positive-scale stationary contraction. The actual
slot uses \(1+\chi'H>0\) on its inward cutoff and the genuine
outward plateau. The exit and side-normalized action cancel
on complete passing labels. The slot flux contribution
\(2\int H\,dt\wedge dx\wedge dy\) cancels the full displaced
cut defect, returning the flux to \(\pi^2s^4\). The original
curved restrictions \(\eta\mp I_0\,da_b\), center, marked end,
both attachments, cap and held set retain full open
neighborhoods including the corners.
[E61 normalization](RETURN_E61_SLICE_TRANSPORT_20261201.md)
· [E102 absolute completion](RETURN_E102_DISPLACED_SIDE_ENTRY_20261201.md#ambient-extension-and-actual-cut-flux)
· [Hatcher, Appendix (5), p. 605](https://pi.math.cornell.edu/~hatcher/Papers/SmaleConjecture.pdf#page=53).

The first original-member input still needed is a strictly
cleared core seed with true side field and variational bounds,
followed by a compatible all-label height choice and verified
upper first jets. The exact dual can then certify a joint
failure for the selected graph and schedules or the primal can
produce a single clock. The present packet leaves E40 and E41
held. [Sole register](../REGISTER.md).
