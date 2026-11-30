# DEC E26 · Projected excess of the actual pointed remainder

29 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Fixed E derivation requested on
`gpt-6.2-sol`/ultra. Actual serving model and effort are unavailable.
Base `11a908aed71c3aba96fe299eae1ff10991d3ddf7`. The request and the DEC
and LCP derivation inputs below match the hashes in the
[frozen manifest](../research-progress/handoffs/INPUTS_DEC_RESTART_20261129.json).
[Frozen E26/E27 request](../research-progress/handoffs/REQUEST_DEC_REMAINDER_SUBTRACTION_20261129.md)
· [DEC register](../research-progress/claude/REGISTER.md).

## Fixed current and radius

Use one axial-selected smooth, closed, oriented Riemannian capped
four-manifold $Y=M\#\mathbb{CP}^2$, the closed self-dual form
$\bar\omega$, its adapted positive $J$, the marked projective line
$L$, the pole and residue of the uncapped preparation, and the retained
exact twisted tube of its sole zero circle $Z$. Fix the two marks and
the actual determinant-$5h$ subsequence with limit $T=B+R$, where
$h=\mathrm{PD}[L]$ in the determinant label. The weight-one cap carrier
$B$ has cap degree one, meridian zero, area $a=\int_L\bar\omega$,
and a nonempty finite contact set $\overline B\cap Z$. The distinct
weight-one irreducible remainder $R$ is cap-free, has signed meridian
$+1$, and has energy $P>0$. Both normalizations are proper off
$Z$ and have no boundary there. The supports are disjoint in
$Y^\circ=Y\setminus Z$. These properties refer to the given carrier and
remainder. The contact set is allowed to depend on $B$.
[E19](E19_AXIAL_SELECTION.md) · [E20](../reviews/DEC_E20_AXIAL_REPLAY.md)
· [Pointed chamber and split](../../investigations-2/03_lines_and_broken_fibrations/manuscript/marked_caps_and_the_last_zero_circle.tex).

On the tube's oriented normal double cover use
$N^2=\rho^2+z^2$, $\rho^2=x^2+y^2$, $f=\rho^2/2-z^2$,
$h_{\rm loc}=z\rho^2$, $\phi=\arg(x+iy)$, and
$$
 \bar\omega=dt\wedge df+d\phi\wedge dh_{\rm loc},
 \qquad (t,x,y,z)\longmapsto(t+\ell,x,-y,-z).
$$
Here $\ell$ is the downstairs length, the ambient orientation is
$dt\wedge dx\wedge dy\wedge dz$, and complex planes carry the
$\bar\omega$-positive orientation. Let $r$ be strictly less than the
retained tube radius. Choose a smooth $0\le w_r(N)\le1$ equal to
one for $N\le r/2$ and zero for $N\ge r$, extended by zero off the
tube. Set
$$
 \psi_r=(1-w_r)\bar\omega,\qquad
 I_r=\ell\int_0^r w_r(N)N\,dN,\qquad
 b_\chi=3\int_0^\infty\chi(u)u^2\,du.
$$
The master's $\chi$ is smooth nonincreasing, one through $1$ and
zero from $2$ onward. Take $s=r/4$ with $2s<\ell/2$, so every
ball test is in a projected injective chart of the retained tube. The
same estimates hold for $0<s\le r/4$ with the same injectivity
condition. Write $H_{r,s}=b_\chi s^3/50$, which equals
$b_\chi r^3/3200$ at $s=r/4$.
[Taubes, structure, (1.1)–(1.4) and §1(c)][structure]
· [Master scale and normalization][density].

## Projected excess and exact carrier subtraction

The projection of the punctured tube to the oriented cylinder
$Z\times(0,r_{\rm exact})$ is $\pi=(t\bmod\ell,N)$. The
composition with the normalization of $R$ is proper over compact
subsets of the cylinder. Stokes there makes the pushforward a closed
two-current on the cylinder, hence a constant multiple of integration.
Its coefficient is the signed count on a regular meridian fiber,
which is $+1$. A single lifted meridian maps diffeomorphically and
positively to its downstairs fiber. The base $dt\,dN$ therefore has
period $\ell$. In the flat model the form density on $R$ is
$\lambda=(N^2+3z^2)^{1/2}$ per unit flat area, and the comass of
$dt\wedge dN$ is one. Thus the pushforward of
$(\bar\omega-N\,dt\wedge dN)|_R$ gives the nonnegative excess measure
$\nu_R$. This uses the signed projection, including folds. Its
integrability at the missing axis follows from $N\le\lambda$ and
the finite energy of $R$. The premises for LCP's geometric
argument are the local model, properness, finite positive energy,
and degree $+1$. The determinant enters the existence and
allocation of this $R$. The projection and density argument uses
the geometric premises directly.
[LCP E03][lcp-e03] · [LCP E07][lcp-e07]
· [Taubes, structure, Proposition 4.1, Step 1][structure].

The cutoff excess for this $R$ is exactly
$$
 \begin{aligned}
 E_r(R) &= \int w_r\,d\nu_R
      = P-R(\psi_r)-I_r\\
      &= P-T(\psi_r)+B(\psi_r)-I_r\\
      &= (a+P)-T(\psi_r)-I_r-\bigl(a-B(\psi_r)\bigr).
 \end{aligned}
$$
In the last line $a-B(\psi_r)=B(w_r\bar\omega)\ge0$ is the
carrier energy inside the taper. Subtraction in the exterior
measurement is $R(\psi_r)=T(\psi_r)-B(\psi_r)$.

For each $v\in Z$, let $d_v$ be the flat model ball radius
from its center and put
$D_s^R(v)=(b_\chi s^3)^{-1}R(\chi(d_v/s)\bar\omega)$.
The ball cutoff factors through $\pi$ and is bounded by $w_r$.
Its integral against the equatorial baseline $N\,dt\,dN$ is
$2b_\chi s^3/3$. Therefore
$$
 0\le b_\chi s^3\bigl(D_s^R(v)-2/3\bigr)\le E_r(R).
$$
The master's monotonicity and strict gap imply one real-analytic
weight-one half-sheet at every point when $E_r(R)<H_{r,s}$, giving
the embedded annular collar downstairs. The implication uses the
tangent multiplicities at every point and the regularity theorem after
their extra terms have vanished. For a full collar the local analytic
graphs satisfy $z=O(\rho^2)$. In $(t,N)$ coordinates the projected
energy density is $N+O_R(N^3)$ on a common tube, yielding
$E_r(R)=O_R(r^4)$. Hence the strict test at $s=r/4$ is also met at
all sufficiently small $r$ if the fixed remainder has a full collar.
[Master gap and exact-scale monotonicity][density]
· [LCP E03][lcp-e03] · [LCP E07][lcp-e07]
· [Taubes, structure, Propositions 2.1, 3.2, 4.1 and 7.1][structure].

## Signed finite estimates

For the fixed determinant-$5h$ subsequence of solutions with
connections $A_j$, set
$$
 \mathcal F_j(\eta)=\frac{i}{4\pi}
      \int_Y(F_{A_j}-F_{A^0})\wedge\eta ,
$$
with $A^0$ the canonical connection on $K^{-1}$ off $Z$ for this
preparation. Taubes's weak-current convergence applies to both
$\psi_r$ and the selected test below since each is smooth with compact
support in $Y^\circ$. It gives
$\mathcal F_j(\psi_r)\to T(\psi_r)$ on this subsequence.
The individual finite evaluation is signed. In particular
$d\psi_r=-w_r'(N)dN\wedge\bar\omega$ on the taper, and is nonzero
where $w_r'\ne0$ since $\bar\omega$ is symplectic there.
[Taubes, existence, §7(a), (7.1)–(7.3), §7(d–f)][weak].

For finite data $Q_T,Q_B$, suppose the certified one-sided errors
give $T(\psi_r)\ge Q_T-\varepsilon_T$ and
$B(\psi_r)\le Q_B+\varepsilon_B$, with
$\varepsilon_T,\varepsilon_B\ge0$. The first value can be a
numerical evaluation of $\mathcal F_j(\psi_r)$ at one finite
index, with integration and weak-limit errors included. The second
can be the pairing $Q_k(\psi_r)$ of a finite original pencil sphere.
Since that fixed-$J$ sequence converges to $B$ on compact tests,
the paired difference converges to $R(\psi_r)$ as $j,k$ tend
independently to infinity. To use the finite pencil value, its
upper error at the chosen index must be certified. An exact
exterior value of $B$ has zero carrier error.
The resulting bound is
$$
 E_r(R)\le P-Q_T+Q_B+\varepsilon_T+\varepsilon_B-I_r .
$$
A strict upper bound below $H_{r,s}$ certifies the collar. Interval
data use an upper $P,Q_B,\varepsilon_T,\varepsilon_B$ and a lower
$Q_T,I_r,H_{r,s}$ in these respective places. A direct one-sided
error on the signed difference $T(\psi_r)-B(\psi_r)$ can replace
the two errors. The chamber and weak convergence alone give no
certified small error at a specified finite index. All statements
here fix the radius and tests before using weak convergence.
[E20, pencil convergence](../reviews/DEC_E20_AXIAL_REPLAY.md#the-actual-links-on-small-contact-spheres)
· [LCP E07][lcp-e07].

## Compact smooth selection of the remainder

Let $K_r=\operatorname{supp}\psi_r\Subset Y^\circ$ and
$K_{R,r}=K_r\cap\operatorname{spt}R$. The latter is compact by
properness and is disjoint from $Z\cup\overline B$, where the
closure is taken in $Y$. Choose a relatively compact open
neighborhood $U_r$ of $K_{R,r}$ in
$Y\setminus(Z\cup\overline B)$. Finitely many smooth bumps in
$U_r$ give a function $\eta_r\in C_c^\infty(U_r;[0,1])$ equal to
one on a neighborhood of $K_{R,r}$. Extend it by zero to $Y$.
For the vacuous case $K_{R,r}=\varnothing$, take $\eta_r=0$.
Then
$$
 T(\eta_r\psi_r)=R(\psi_r),\qquad
 E_r(R)=P-I_r-\lim_{j\to\infty}\mathcal F_j(\eta_r\psi_r).
$$
For a finite measurement $Q_{\rm sel}$ with certified
$T(\eta_r\psi_r)\ge Q_{\rm sel}-\varepsilon_{\rm sel}$, the
sufficient test is
$P-I_r-Q_{\rm sel}+\varepsilon_{\rm sel}<H_{r,s}$.
One smooth exterior test then measures the selected limit directly.
Its existence for fixed $r,B,R$ uses compact separation. Current
existence supplies neither a quantitative separation from which to
construct and verify the bumps nor a finite convergence error. The
separation is on the compact support of the test. The two closed
supports in $Y$ meet at the carrier contacts, so this construction
gives no common cutoff at all radii down to the axis.
[E19, disjointness off the zero circle](E19_AXIAL_SELECTION.md)
· [E20](../reviews/DEC_E20_AXIAL_REPLAY.md)
· [Taubes, existence, §7(a), (7.1)–(7.3)][weak].

## Cubic carrier contamination

The unsubtracted value has the exact positive error
$$
 E_r^{\rm full}:=(a+P)-T(\psi_r)-I_r
       =E_r(R)+B(w_r\bar\omega).
$$
For the weight-one extreme local cone
$\Sigma=\{t=t_v,\ \rho^2=2z^2,\ z>0\}$, the projection has rank
one and meridian degree zero. On it
$h_{\rm loc}=2N^3/(3\sqrt3)$ and
$\bar\omega=d\phi\wedge dh_{\rm loc}$ with positive orientation
$d\phi\wedge dN$. In an injectively projected chart around the apex,
the exact energies are
$$
 \int_{\Sigma\cap\{N<b\}}\bar\omega
       =A b^3,\qquad A=\frac{4\pi}{3\sqrt3},\qquad
 \int_\Sigma w_r\bar\omega
       =\frac{4\pi}{\sqrt3}\int_0^r w_r(N)N^2\,dN .
$$
For $w_r(N)=W(N/r)$ the last cubic coefficient is
$(4\pi/\sqrt3)\int_0^1 W(u)u^2\,du$. For every allowed profile the
integral lies between $A(r/2)^3$ and $A r^3$. At the apex the
ball radius is $N$ on the cone, so the master's ball test gives
$A b_\chi s^3$, or normalized density $A$. The deck mate describes
the other lift of the same contribution. Adding this cone to an
equatorial half-sheet in the local model gives remainder excess zero
and unsubtracted excess at least $A(r/2)^3>H_{r,r/4}$. This is a
local control and supplies no global chamber component.
[Taubes, structure, Example 1.5 and Lemma 1.10][structure]
· [Master exceptional model][density] · [LCP E07][lcp-e07].

There is also a lower bound on the contamination for the actual fixed
$B$. Fix one of its contacts $v\in\overline B\cap Z$.
For the ball energy use
$\sigma_B(s,u)=B(\chi(d_u/s)\bar\omega)$.
It obeys the master's nondecreasing $s^{-3}\sigma_B(s,u)$
throughout the exact chart range. The radial Stokes proof applies
to the zero extension of $B$, a closed current by E20. Equivalently,
it applies on the normalization after the master's axis cutoff.
To see that the limiting density at $v$ is positive, choose
$p_j\in B$ tending to $v$, let $v_j$ be their axis projections,
and let $d_j=N(p_j)>0$. In the chart about $v_j$, dilate all
four variables by $d_j^{-1}$. The rescaled $p_j$ lie on the compact
unit normal sphere at time zero in the fixed symplectic locus. On a
fixed rescaled ball of radius four the energies are bounded
uniformly by Proposition 2.1$1$ applied to $B$ at $v_j$ and by
cubic homogeneity. In its open punctured model, Lemma 3.4 then
gives a uniformly positive energy in a small off-axis ball about
each rescaled $p_j$, contained in the radius-two ball. Thus
$\sigma_B(2d_j,v_j)\ge c d_j^3$ with $c>0$. At each fixed
admissible $s$, monotonicity followed by continuity in the center
gives $\sigma_B(s,v)\ge c s^3/8$. Therefore
$D_0^B(v)=\lim_{s\downarrow0}\sigma_B(s,v)/(b_\chi s^3)>0$.
[Taubes, structure, Propositions 2.1 and 3.2, Lemma 3.4][structure]
· [E20, local support argument](../reviews/DEC_E20_AXIAL_REPLAY.md#the-actual-links-on-small-contact-spheres)
· [Master radial Stokes argument][density].

At $v$ the master's tangent-energy calculation with meridian zero
gives $p-q_+-q_-=0$ and
$$
 D_0^B(v)=\tfrac23 p+\tfrac43(q_++q_-)+\sum_i\delta_i
          =2(q_++q_-)+\sum_i\delta_i .
$$
The weighted limit uses the $O(s^2)$ flat area bound under scaling
and the $O(N)$ comass to remove any rescaled thin strip about the
axis from the compact current tests. Each Example 1.5 term has
$\delta_i>1/50$ by the master's normalized energy gap. Thus positive
density gives $D_0^B(v)>1/50$, whether the tangent has axial
contributions, cone terms, or both. Positivity and cutoff domination
now give
$$
 B(w_r\bar\omega)\ge \sigma_B(s,v)
     \ge b_\chi s^3 D_0^B(v) > H_{r,s}.
$$
For this actual carrier the unsubtracted full test fails at every
admissible pair $r,s$, independently of the collar status of
$R$. At $s=r/4$ the same bound rules out $o(r^3)$ for the
carrier term. If the *whole* tangent at a contact is the extreme
cone of weight one, its ball contribution is
$A b_\chi s^3+o(s^3)$ there. The model's exact radial-cutoff
coefficient computes the cone itself. E20's slice-link exclusion of
the nonconstant rational-period cones also requires a *whole* single
multiplicity-one tangent. That exclusion concerns only the single
cone case. The lower bound above uses the positive density and gap.
[Taubes, structure, Proposition 4.1][structure]
· [Master gap calculation][density]
· [E20, whole single-cone test](../reviews/DEC_E20_AXIAL_REPLAY.md#the-pure-single-cone-test).

## Remaining quantitative datum

The first missing datum for a positive collar certificate is one
verified lower value $L_r\le R(\psi_r)$ satisfying
$$
                  L_r>P-I_r-H_{r,s}
$$
at an admissible pair of scales on this fixed input. The corrected
signed difference and the selected compact pairing are two ways to
obtain this same datum. All preceding implications derive from the
frozen input and the cited current, density, and regularity results.

Transport to changed inputs requires identification of the marked
capped pair, line, pole and residue, the signed orientation and
period, the exact tube and scale, and the geometric remainder.
Transport of the finite measurements further requires identification
of the determinant-$5h$ chamber solutions or limiting current, the
reference connection and cutoff pairings, and any error bounds used.
Under a new compatible structure, E24/E25 can retain the old $R$
as a holomorphic curve. Its status as a selected chamber remainder
for that structure requires a separate comparison. The exact tube
for the shell construction may also be smaller. All pairings here
refer to the original capped input of the frozen request.
[E24](E24_PENCIL_DIRECTION_REPAIR.md)
· [E25](../reviews/DEC_E25_DIRECTION_REPLAY.md).

[density]: TWISTED_CIRCLE_DENSITY_20261127.md
[lcp-e03]: ../../investigations-2/08_last_circle_proof/notes/E03_PROJECTED_EXCESS_20261129.md
[lcp-e07]: ../../investigations-2/08_last_circle_proof/reviews/E07_EXTERIOR_REPLAY_20261129.md
[structure]: https://msp.org/gt/1998/2-1/gt-v2-n1-p10-p.pdf
[weak]: https://arxiv.org/pdf/math/9907199
