# QAF-E93 · The signed width and inverse costs of upper-arc dilation

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Fixed analytical E93 under B23.
[R39 request](REQUEST_R39_E92_E93_20261201.md) **28f22bce7875**
designates GPT-6.2 Sol/ultra. The selected lead settings were inherited,
and exact serving variant and effort are unavailable. Checkout
**c6c8e6e93775** with R38 working inputs. Read
[E81](RETURN_E81_SIDE_SWEEP_20261201.md) **45f9f6168d84**,
[E84](RETURN_E84_SIDE_FLIGHT_BUDGET_20261201.md) **9e550f3a9126**,
[E85](RETURN_E85_FOLDED_SIDE_ARCS_20261201.md) **7c166e95bb64**,
[E87](RETURN_E87_ACTUAL_EDGE_FLIGHTS_20261201.md) **a6708cf68f55**,
and the working
[side-swept subsection](../../manuscript/side_swept_cut.tex)
**07a2c4375aec5**. No numerical enclosure of the fixed comparison was used.

Complete compact side returns on the original comparison give a
conditional criterion in their upper arcs. The reverse-dilation width is
one half of a one-sided Jacobian supremum in the zero-scale limit.
The integrated absolute inverse height is at most one half of the
time integral of the dilation determinant's transverse supremum, up to
a scaled initializer error of order \(\varepsilon^2\). Signed column
integrals can improve this bound. Both estimates allow turns in the
physical side coordinate in the core and a folded upper time projection.
The fixed comparator has a genuine outer strip on which the two costs
tend to zero to every fixed power of the strip width. Neither cost nor
complete side return has been verified on the full actual core.

## Actual side return and the literal upper arcs

Keep the fixed smooth oriented twice-punctured minus Miller–Schupp
specimen, E38 native \(A'\), E57 ball \(B=B_U\), original E59 physical
inlet, original E70 path, \(s_0=1/128\), \(I=r^2/2\), \(I_0=s_0^2/2\),
the end and both attachments and cap germs, rounded \(C\), and center
\(J\). Use the positive physical form \(\lambda=I\,dt+\eta\),
\(\eta=(x\,dy-y\,dx)/2\), with \(d\lambda=dI\wedge dt+dx\wedge dy\).
Take the E81 compact first rectangle over a true, buffered two-sided
band. It includes actual lower and upper literal \(y\)-rims, both \(t\)
faces and both \(x\) sides, with their closed corners and radial
neighborhoods. Its physical transverse rectangle fits strictly inside
the actual E59 later slot. The full lifted support obeys
\(W(r,n)=(r/s_0)W(s_0,n)\), \(2I>|W|^2\), and the cone and curved-gate
clearance of E59.
[E59 geometry](RETURN_E59_INLET_FACTORIZATION_20261201.md#placement-and-complete-closed-germs)

Let the side field be defined by \(\iota_ZdB=-dx\).
In the E81 coordinates
\[
 Z=(b_{ty}\partial_I-p_y\partial_t+p_t\partial_y)/h.
\]
It fixes \(x\) and is \(\partial_y\) in the lower and upper literal
rims. Suppose each launch \((I_0,T,x,y=a)\) at the inner lower side
has a finite first hit of \(y=b\) with strict compact radial
clearance, and no intervening escape. The full transverse hit gives
smooth actual elapsed time \(\tau_+(T,x)\) and a positive lower and
finite upper bound on the closed launch rectangle. The physical
\(y\)-interior of the core remains in \((a,b)\) even through coordinate
turns, because the literal oriented lower side prevents recrossing and
the upper section is the first hit. E81's increasing elapsed-time
clock \(\tau(T,x,Y)\) with unit end slopes parametrizes that embedded
core even with these turns. Its trace is \(dx\wedge d\tau\), with
\(\rho_{\rm c}=\tau_Y>0\) and zero \(dT\wedge dY\) coefficient.
[E81 core and clock](RETURN_E81_SIDE_SWEEP_20261201.md#hamiltonian-side-flow-and-the-core-trace)

Choose a fixed \(t_c\in(t_0,t_1)\). Put \(\sigma=T-t_c\) and use the
centered planar coordinates \((u,v)=(I-I_0,t-t_c)\), with
\(\Omega_{\rm pl}=du\wedge dv\). Write the actual upper arc as
\(\Gamma(x,\alpha)=(U(x,\alpha),V(x,\alpha))\), where
\(\alpha\) is the centered initial label \(T-t_c\). It equals
\((0,\alpha)\) near both time ends and in the outer \(x\) collars.
Extend the marked arcs by \((0,\alpha)\) over the remaining line.
They are embedded with nonzero label derivative, by invertibility
of the side return on a neighborhood of each launch in the
two-dimensional lower side, injectivity of the first return, and
the given literal ends. This reasoning applies to the parametrized
plane arc even where \(V_\alpha=0\).

## Reverse-dilation and initializer widths

On the literal upper rim use \(y=Y\) and
\[
 C(x,\sigma,Y)=C_s(x,\sigma)=s\,\Gamma(x,\sigma/s),
                \qquad 1\ge s\ge\varepsilon>0 .
\]
The stage \(s=s(Y)\) decreases. At fixed \((x,\sigma)\) put
\(\alpha=\sigma/s\) and define
\[
 A=\Gamma-\alpha\Gamma_\alpha,\qquad
 D(x,\alpha)=\Omega_{\rm pl}(\Gamma_x,A),\qquad
 Q(x,\alpha)=\Omega_{\rm pl}(\Gamma,\Gamma_\alpha).
\]
The derivatives are \((C_s)_x=s\Gamma_x\),
\((C_s)_T=\Gamma_\alpha\), and \(\partial_s C_s=A\). Therefore
\[
 c_x=\Omega_{\rm pl}((C_s)_x,\partial_s C_s)=sD(x,\alpha),
 \qquad
 c_T=\Omega_{\rm pl}((C_s)_T,\partial_s C_s)=-Q(x,\alpha).
\]
The literal rim trace has slice coefficient \(1+s_Yc_x\) and mixed
\(TY\)-coefficient \(q_{\rm r}=s_Yc_T\). Thus the **positive** part
of \(D\) spends width on this decreasing stage. For each fixed \(x\)
let \(M(x)=\sup_\alpha[D(x,\alpha)]_+\) and put \(M=\sup_x M(x)\).
At every \(s\le1\) the physical launch interval for \(\sigma\)
contains the contracted support of the defect, so the supremum over
the physical time marks is exactly \(sM(x)\) at fixed \(x\).
A common scalar schedule across \(x\) must use \(sM\). The required
width is strictly larger than its integral
\[
           W_{\rm dil}(\varepsilon)=\tfrac12(1-\varepsilon^2)M.
\]
Indeed \(s_Y\le0\) and strict positivity require
\((-s_Y)sM<1\). Integrating in \(Y\) gives the strict lower bound.
Conversely E85's smooth-majorant schedule, applied to the stage
\(1-s\), achieves the strict slice sign in any larger width with
stationary ends.
[E85 literal rim test](RETURN_E85_FOLDED_SIDE_ARCS_20261201.md#core-and-reverse-rim-trace)

At a given scale the physical planar support stays in the available
band. Every nontrivial position is the contraction of an actual hit
toward \((I_0,t_c)\) in the convex physical \((I,t)\)-rectangle.
Its inward and outward radial excursions are at most the corresponding
actual upper-hit excursions, and its time extremes stay between
the actual upper extremes and \(t_c\). Trivial portions retain their
original time. The proper arcs at fixed \(x,Y\) stay embedded by
positive scaling and reparametrization. The normalized time support
of the defect contracts with \(s\), and the full marked time and
\(x\)-collars thus stay fixed.

For the initializer take a smooth collar-relative proper-arc
contraction \(\Psi(x,\alpha,z)\) from \(\Gamma\) to \((0,\alpha)\)
as in the separate E92 check. Give it stationary stage collars.
Use
\[
             C_{\varepsilon,z}(x,\sigma)
                      =\varepsilon\Psi(x,\sigma/\varepsilon,z)
\]
with increasing \(z=z(Y)\). As \(\Psi\) has compact parameter range,
any additional radial and time deviations fit in a strict neighborhood
of \((I_0,t_c)\) for sufficiently small \(\varepsilon\). It equals
the original labels on both time and \(x\) collars. In this stage
\[
 \begin{split}
 c_x^{\rm i}&=\varepsilon^2
          \Omega_{\rm pl}(\Psi_x,\Psi_z)(x,\sigma/\varepsilon,z),\\
 c_T^{\rm i}&=\varepsilon
          \Omega_{\rm pl}(\Psi_\alpha,\Psi_z)(x,\sigma/\varepsilon,z).
 \end{split}
\]
Here the **negative** part of the first determinant uses width, since
\(z_Y\ge0\). Define
\[
 W_{\rm i}=\int_0^1
       \sup_{x,\alpha}[-\Omega_{\rm pl}(\Psi_x,\Psi_z)]_+\,dz .
\]
For the successive scalar schedules the exact strict combined test is
\[
 \tfrac12(1-\varepsilon^2)M+\varepsilon^2W_{\rm i}<L_{\rm r},
\]
where \(L_{\rm r}\) is the actual available upper \(y\)-width in the
literal product. Necessity follows by integrating each sign inequality.
For sufficiency allocate two consecutive intervals whose individual
lengths strictly exceed the two terms, and use the E85 schedule on
each with stationary end collars. A constant piece at the join has
slice coefficient one. The initial join to the core occurs with
\(y=Y\), the actual measured arc and a stationary stage in the literal
germ. A stationary terminal piece is the original flat, marked upper
rim. This uses no width from outside the actual support.

## Signed column primitive and physical inverse budget

Let \(K\) be the \(Y\)-primitive of the \(TY\) coefficient, based at
the lower side of the full closed reference box. It is zero through
the core. On the decreasing stage it is
\[
 K_s(x,\sigma)=\int_s^1 Q(x,\sigma/u)\,du .
\]
This sign can be checked on an oriented upper graph
\(\Gamma=(F(x,\alpha),\alpha)\), where
\(K_s=F(x,\sigma)-sF(x,\sigma/s)\). On the initializer,
\[
 K=K_\varepsilon(x,\sigma)
    +\varepsilon\int_0^z
       \Omega_{\rm pl}(\Psi_\alpha,\Psi_v)(x,\sigma/\varepsilon,v)\,dv .
\]
Denote the actual end value by \(K_f\). Positive longitudinal slice
coefficient gives an absolute exit on the full reference rectangle,
even when its mixed projection folds. In E61 the column subtraction
is \(P=K-\theta K_f\), with \(\theta\in[0,1]\) the actual normalized
column mass. The time-reversed inverse generator has negative
height bounded, up to arbitrarily small integrated edge-correction
cost, by \(\sup_{x,Y}(-P)\) at the corresponding reversed time.
The two signs have the schedule-independent upper profiles
\[
 N_-(T)=\sup_{x,Y}\max\{-K,K_f-K\},\qquad
 N_+(T)=\sup_{x,Y}\max\{K,K-K_f\}.
\]
For example the first follows by maximizing
\(-K+\theta K_f\) over \(0\le\theta\le1\). The full absolute height is
bounded using \(\max(N_-,N_+)\). The two signs here are signs of the
**inverse** Hamiltonian with \(\iota_{X_H}\omega=d_WH\).
[E61 signed convention and edge correction](RETURN_E61_SLICE_TRANSPORT_20261201.md#signed-cost-physical-slot-and-first-missing-input)

The formal limit \(K_0(x,\sigma)=\int_0^1 Q(x,\sigma/u)\,du\) is useful
for estimating the integral. It is continuous by dominated convergence.
There is no need to sweep a smooth arc to scale zero. Define
\[
 \begin{split}
 E_-(T)&=\sup_{x,\,0\le s\le1}\max\{-K_s, K_0-K_s\},\\
 E_+(T)&=\sup_{x,\,0\le s\le1}\max\{K_s, K_s-K_0\}.
 \end{split}
\]
Choose one compact centered label interval \(J_T\) containing zero
and the supports of all nonscalar terms of the arcs and contraction,
with strict original time margins. The difference \(K_0-K_\varepsilon\)
and the full initializer contribution are supported in
\(\sigma\in\varepsilon J_T\). Their heights are bounded by
\(\varepsilon\|Q\|_\infty\) and
\(\varepsilon\int_0^1\sup_{x,\alpha}|\Omega_{\rm pl}(\Psi_\alpha,\Psi_z)|\,dz\),
respectively. If \(C_0\) is the sum of those two unscaled bounds, then
before, during and after either stage
\[
           N_\pm(T)\le E_\pm(T)+
                      2\varepsilon C_0\,\mathbf 1_{\varepsilon J_T}(\sigma).
\]
The added integrated height is therefore at most
\(2\varepsilon^2 C_0|J_T|\). In particular the initializer contributes
order \(\varepsilon^2\) to integrated height despite a mixed coefficient
per unit stage of order \(\varepsilon\).

At a fixed \(x,T\), the two limiting quantities in each maximum are
the signed integrals of \(Q\) on complementary portions of the
scale interval. Taking the supremum over \(x\) **inside** the time
integral yields the simple joint estimate
\[
 \begin{split}
 \int_{t_0}^{t_1}\max\{E_-(T),E_+(T)\}\,dT
 &\le \int_0^1\!\int_{t_0}^{t_1}
                  \sup_x |Q(x,(T-t_c)/u)|\,dT\,du\\
 &=\tfrac12\int_{\mathbb R}\sup_x|Q(x,\alpha)|\,d\alpha .
 \end{split}
\]
The equality uses the compactly supported defect and
\(dT=u\,d\alpha\) before the scale integral. A supremum of fixed-\(x\)
time integrals cannot replace the time integral of spatial suprema
in this sufficient bound.

With actual inward width \(d_-\) and duration \(2T_*\) of the
literal later slot, \(\int N_-\,dT<2T_*d_-\) suffices with an outward
plateau as in E60. For a compact outward taper with actual width
\(d_+\), a sufficient single-clock condition is
\[
        \int_{t_0}^{t_1}
          \max\{N_-(T)/d_-,N_+(T)/d_+\}\,dT<2T_* .
\]
Use the strict margin for the E61 edge correction, smooth positive
majorants and stationary physical time ends. Reversing the reference
time reverses both profiles without changing the test integral. This
produces an actual inverse in the same physical later rectangle,
with strict \(-d_-<H<d_+\) when both widths are used. The radial
cutoff can taper on the two widths with \(1+\chi'H>0\)
and remain literal on the requisite open face and side germs.
The unscaled strict tests using \(M/2\) and \(E_\pm\) suffice for
all sufficiently small \(\varepsilon\), since both remaining errors
are of order \(\varepsilon^2\). For a fixed positive scale the exact
finite-scale tests above apply.
[E60 literal cap](RETURN_E60_INVERSE_SLOT_REPLAY_20261201.md#strict-width-and-the-relative-comparison)

## Upper-arc action and directed area

E84's side-normalized action satisfies
\(d\mathcal A=U\,dV+(\tau_+-\ell)\,dx\), where \(\ell=b-a\)
and \(dV\) is unaffected by centering physical time.
It holds for first return even through \(y\)-turns. At fixed \(x\),
\(UV_\alpha=\mathcal A_\alpha\). By exactness,
\(\Omega_{\rm pl}(\Gamma_x,\Gamma_\alpha)=(\tau_+)_\alpha\).
These identities give two alternative signed formulas on the actual arcs
\[
 Q=\partial_\alpha(2\mathcal A-UV),\qquad
 D=\partial_x(UV-2\mathcal A)+2(\tau_+-\ell)
                          -\alpha(\tau_+)_\alpha .
\]
In particular \(\int Q(x,\alpha)\,d\alpha=0\) **at each fixed \(x\)**,
since \(U=\mathcal A=0\) on both time collars. It follows that each
\(K_s(x,\cdot)\) has zero signed time integral.
The initializer's integrated column increment has zero signed time
integral at completion as well. In fact
\(\partial_z\int\Psi^*(u\,dv)
 =-\int\Omega_{\rm pl}(\Psi_\alpha,\Psi_z)\,d\alpha\),
by integration by parts with fixed collars. Both arcs at the stage
ends have zero directed area. None of these signed cancellations
bounds the pointwise profiles \(N_\pm\) or substitutes for the
physical width inequalities.
[E84 directed area and side action](RETURN_E84_SIDE_FLIGHT_BUDGET_20261201.md#exact-directed-area-and-elapsed-time-relation)

## Physical joins, exact flux and the actual outer strip

The core and the two appended literal rims have disjoint physical
\(y\)-interiors. At each \(x\) their union is an embedded proper disk,
even with a turn of \(y\) in the interior of the core. Core and rims
agree on the full overlap collars in their parameterizations. The
flat boundary of the closed piece and the stationary \(x\) collars
are exactly the E81 relative disk-embedding setup. Round the boxes
in their fixed margins. E81's compact-family isotopy extension then
works at fixed \(x\) after the E92 arc contraction, leaving the
lateral germs, both radial ends, center, rounded held set, curved
faces, and later slot outside its support. This argument needs
positive elapsed-time speed in the core clock and full finite
side returns. It places no monotonicity condition on the original
physical \(y\) along those core trajectories.
[E81 relative isotopy](RETURN_E81_SIDE_SWEEP_20261201.md#relative-isotopy-of-the-folded-closed-piece)

In the closed reference parameters the slice coefficient has a
strict positive minimum on the compact box. Hence all longitudinal
flights there reach the original time exit in at most the reference
time span divided by that minimum, in the normalization induced by
the reference volume. In the later slot the longitudinal speed is
one. This bound is distinct from the true elapsed \(Z\)-time for the
side returns. The absolute inverse cancels the side-normalized
longitudinal action. On complete passage the cut flux defect equals
the integral of that action over entrance area, and the later
Hamiltonian contributes its opposite by \(2\int H\,dt\wedge\omega\).
The actual flux is therefore \(\pi^2s_0^4\). This uses the full data
on the comparison being corrected and leaves the curved face
restrictions \(\eta\mp I_0\,da_b\) and their open germs intact.
[E76 graph flux and absolute inverse](RETURN_E76_DISPLACED_FIRST_BOX_20261201.md#absolute-inverse-and-the-flux-it-corrects)

There is an actual side-flight check near the E87 right support edge
of the same fixed, unmodified \(B\). At fixed \(x\) in the outer strip
the true compact band's primitive differs from \(\lambda\) by
\(O(w^N)\) in every fixed jet and for every \(N\). Here \(w\) is the
distance scale from the maximal support projection \(x_*\) on the
full band. It gives \(p_t>1/2\) for small \(w\), and the \((I,t)\)
velocity with \(y\) as clock is \((b_{ty}/p_t,-p_y/p_t)=O(w^N)\)
there, with all fixed derivatives. Since \(x\) is exactly fixed
and the band is genuinely two-sided, both radial excursion signs
are strictly enclosed on the entire finite \(y\)-span. The actual
side time is \(\ell+O(w^N)\) from \(h/p_t=1+O(w^N)\).
Differentiated ODEs and compact continuation give
\(\Gamma(x,\alpha)-(0,\alpha)=O(w^N)\) in every fixed jet on the
strip. This follows first for the values by integration, then for
the first derivatives from the linear variational equation, and
for higher derivatives by induction on that equation. Literal
time and side collars retain exact equality. In particular the
upper time derivative is positive there, and the linear contraction
to the marked line is an embedded family on these outer labels.
The determinants \(D,Q\) and initializer coefficients then have
size \(O(w^N)\) for every \(N\). When the support is empty the
flights are exactly literal and all these costs vanish. A cutoff of
the small arc deficit inside the controlled strip loses only fixed
powers of \(w\) and keeps the same estimates for an arc extension
used in a proof. This supplies actual edge **side** flights and their
budgets. The omitted core of such an extension is unmeasured.
[E87 uniform outer flatness](RETURN_E87_ACTUAL_EDGE_FLIGHTS_20261201.md#outer-flatness-and-the-physical-edge-graph)

**Disposition.** The reverse-dilation signs, initializer scaling,
two physical radial and time ranges, folded-arc criterion and both
inverse slot signs pass under complete strict side return on the
same comparison and a relative E92 arc contraction. The actual edge
passes the side-flight and small-budget conclusions qualitatively.
The actual full-core first hit, compact clearance and measured
arc determinants or signed column profiles remain unavailable.
Neither the E57 volume retuning nor the original E70 constant-cut
flux supplies those data. E40 and E41 retain their full-data and
compact-carrier gates. [Sole register](../REGISTER.md)
