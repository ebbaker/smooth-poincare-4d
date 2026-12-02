# HCX-E09 · Independent replay of the end and core comparison

2 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Runtime identifies GPT-6, with variant and effort
unavailable. The assigned routing was Sol 6.2/ultra. I wrote the E04 formal
statement request. I did not write the E03 and E07 returns or the B02/B05
comparison tested here. The participants share the frozen scientific
sources and the same quaternionic convention. [Issued E09 request](../research-progress/handoffs/REQUEST_R03_E08_E10_20261202.md)
· [Round predictions](../research-progress/REGISTER.md#round-r03--activation-and-predictions-2-december-2026).
Baseline 273b32711d0171b65d4b7fadfbbd292b512460f5.

## Polynomial ends and relative parity

**Working project proofs, replayed.** In positive Euclidean orientation
write a self-dual two-form as $D\,\omega_{\mathbf i}+
\operatorname{Re}(g\,dz_1\wedge dz_2)$ with real $D$. In its exterior
derivative the coefficients of $dz_1\wedge dz_2\wedge d\bar z_1$ and
$dz_1\wedge dz_2\wedge d\bar z_2$ are
$(\partial_{\bar z_1}g-i\partial_{z_2}D)/2$ and
$(\partial_{\bar z_2}g+i\partial_{z_1}D)/2$. The remaining components
are their conjugates. For the quadratic in E07, the two equations both
follow from $\partial_{\bar z_\ell}(-i\bar z_1\bar z_2)=-i\bar z_{3-\ell}$.
For the quartic, differentiating $2i\bar z_1\bar z_2(b-a)$ produces
$i(2b-4a)\bar z_2$ and $i(4b-2a)\bar z_1$, as required. The holomorphic terms
do not enter these derivatives. Here $a=|z_1|^2$ and $b=|z_2|^2$.

**Exact certificates.** On the unit sphere and through the quadratic
homotopy of E07, if $a\le3/8$ or $a\ge5/8$, the absolute value of the
real row is at least $1/4$. In the middle interval the complex row has
norm at least $2a-\sqrt{ab}\ge1/4$. The upper bound
$\sqrt{1+(5/2)^2}=\sqrt{29}/2$ follows from the separate row bounds.
On a quartic real-row zero $a>0$ and $b/a=2\pm\sqrt3$. The mixed term
divided by $a^2$ has norm $2\sqrt{b/a}|b/a-1|<12$, so the holomorphic
term wins throughout $12\le\lambda\le13$, including both endpoints
and the entire homotopy obtained by scaling down the mixed term. At the
endpoint of each sphere homotopy the real row and the complex row
depend only on $z_1$ and stay jointly nonzero on the closed unit disk.
This gives the claimed null-homotopy. The quadratic and quartic are
distinct local certificates. The class-zero isolated quadratic is
already a counterexample to strict positivity, regardless of the
higher-order application. [E07, §§1–2](../research-progress/handoffs/RETURN_E07_ZERO_CLASSES_20261202.md)

**From the end to an actual field.** For $I(y)=y/|y|^2$ and
$C(y)=\bar y$, the end chart $x=C(I(y))$ preserves orientation. Pulling
back a homogeneous degree-$j$ flat leading coefficient multiplies its
norm by $|y|^{-4}$ and evaluates it at $|x|=|y|^{-1}$. This gives
orders six and eight. The null-homotopy in the end frame can be pulled
back to the compact-coordinate frame, where the constant endpoint
uses the polar lift $y/|y|$ up to a constant spinor rotation and hence
has degree one. The frames measure different boundary classes.

For any of the integral homology four-spheres in the packet with the
class flat near $p$, let $\vartheta$ be supported in the flat patch
and equal one near the point. The differentiated principal part
$d(\vartheta\,I^*C^*F_j)$ is a smooth closed three-form, since the
principal part is closed where $\vartheta=1$. The third real cohomology
vanishes, so it is $d\mu$ for smooth $\mu$. If $u$ is an anti-self-dual
two-form, then $2d^-d^* u=\Delta u$. The absence of harmonic two-forms
therefore permits $A$ with $d^-A=\mu^-$. Subtract the smooth self-dual
correction $\mu-dA$ from the cutoff principal part. This is an actual
closed self-dual field on the puncture whose correction near $p$ is
$O(|x|^{-4})$ in end coefficient norm. This construction and uniqueness
for a specified full principal part use the same Hodge argument as
the draft's Proposition 9.1(3). They control the principal part and a
sufficiently far tail. On the known standard sphere one has much more,
namely the explicit global field $F_2-\varepsilon\omega_{\mathbf i}$.
For its scalar row to vanish, $a=b+\varepsilon>b$. The complex row then
satisfies $|g|\ge2a-\sqrt{ab}>0$. The supported perturbation by
$-\varepsilon d(\chi\lambda_{\mathbf i})$ on an actual standard ball
agrees with this field near zero. It equals the homogeneous field
past the collar and stays symplectic on the fixed intervening annulus
by compactness for sufficiently small positive $\varepsilon$.
[E07, §3](../research-progress/handoffs/RETURN_E07_ZERO_CLASSES_20261202.md)
· [Draft, Propositions 9.1 and 9.5](../manuscript/quaternionic_lines_and_hypercomplex_forms.tex)

**Import and relative deduction.** For parity I checked Perutz's v2
Definition 1.1, parity convention, Theorem 1.8 and §5.3, Lemmas 5.5–5.7 and
Steps 1–5. The closed theorem alone does not apply to a section on a ball
with arbitrary boundary value. Cap the given oriented smooth ball
by a standard smooth ball with the normalized section extended down
the punctured cap. A nonzero boundary value and a collar permit a
smooth extension of the metric and radial extension of the section
after freezing on an inner collar. If $h$ is the boundary Hopf class in
a positive frame extending over the original ball, the cap defect is
$1+h$ modulo two. The constant-section value is one by the closed
obstruction on $S^4$, and changing the boundary section changes the
degree by $h$ modulo two, since multiplication of lifts to $SU(2)$ adds
degrees. Reverse orientation changes no residue modulo two.

Each original zero circle is transverse and the form is closed and
self-dual there, giving Perutz's near-symplectic germs. Keep the cap
puncture fixed throughout. The surgery in Steps 2–3 adds one to
$\beta=(\chi+\sigma)/2$ per circle. Steps 4–5 add one mod-two defect
per odd circle using the punctured standard replacements. They use
the normalized section on the complement and local near-symplectic
germs, so the cap need not carry a closed form. For $n_0$ even circles
and $n_1$ odd ones, Step 1 on the surgered closed manifold yields
$1+n_0+n_1\equiv1+h+n_1\pmod 2$. Thus $h\equiv n_0\pmod 2$ under the
ball and transversality hypotheses. A single odd circle and an empty
zero set have the same residue. The fixed positive caps used by 02
and 03 have $\beta=2$ and do not require one embedded ball containing
the entire zero set. The isolated quadratic and quartic zeros do
not satisfy the transverse-circle hypothesis. [Perutz v2, pp. 16–18](https://arxiv.org/pdf/math/0601320#page=16)
· [02 cap replay](../../02_zero_circles/reviews/B02_E03_REPLAY.md)
· [03 positive line cap](../../03_lines_and_broken_fibrations/research-progress/handoffs/LINE_E03_RETURN.md)

## The marked developing map and actual boundary matrix

**Working project proofs, replayed.** The planar derivative
$(\cos t,4\cos^2t-2)$ never vanishes and its direction factors through
a closed interval. A disk immersion regular up to the boundary
would make the derivative's unit tangent homotopic to the corresponding
unit tangent image at the centre by contracting the base points in
the disk. The fixed invertible derivative at the centre gives degree
$+1$ or $-1$, contrary to degree zero. The normalization of the turning
angle was checked in Whitney, p. 279. [Whitney primary scan](https://www.numdam.org/item/CM_1937__4__276_0.pdf#page=5)

In four dimensions the cutoff symmetry gives
$\int_0^\infty\chi_{1/2,1}=1/2+(1-1/2)/2=3/4$. The profile derivatives are
$f'=1-\chi_{1,3}/4-r\chi'_{1,3}/4\ge3/4$ and
$\rho'=1-\chi_{1/2,1}/2\ge1/2$. Thus the radial angular derivative has
positive factors and the given map is an immersion. For sufficiently small $r$
the output radius is $9/32+3r/8$, giving different ray limits and
dilatation $(9/(32r)+3/8)/(3/8)=1+3/(4r)$ in the convention of the
return. The smooth comparison map $F$ has radius $3r/4$ near zero
and coincides with the immersion for $r\ge1$. Both agree with the
held coordinate for $r\ge3$.

**Exact measurement.** At $r=2$ the symmetry gives $\chi_{1,3}=1/2$.
Differentiating the quotient at its midpoint gives $\chi'_{1,3}=-1/2$,
so the derivative of $F$ has tangential factor $7/8$ and radial factor
$9/8$. The pole forms are the pullbacks by $F$ of the constant end
basis. Using the $F$ coordinate, a competing normalized pole form
is flat closed self-dual, has harmonic coefficients, and is bounded at
infinity by the order-four growth condition with the inverse-chart
scaling. It has constant coefficients, so the held normalization
determines it. On the measuring collar $F=\phi$ and the same two
factors act on each of the developed basis forms. For each basis
member $\beta_b$ the common pullback is
$(49/64)\beta_b+(7/32)n^\flat\wedge\iota_n\beta_b$. Thus the actual
matrix is exactly $I_3$ at every point on the measuring sphere.
Simultaneous rescaling of the pole basis and measuring frame changes
neither entry. The example concerns extension of a specified map.
Its replacement and the global form both use the known standard
sphere. [E03, §§2–4](../research-progress/handoffs/RETURN_E03_EXAMPLE_20261202.md)

## K4 · Kernel fibres and normal data

**Working project arguments, replayed.** In 01's diagonal calibration
the three closed modes have positive Gram entries
$8f_i^2/(a_j^2a_k^2)$ for every $r>0$ and furnish an independent triple
at $r=0$. A1 identifies them with the whole pole space. Thus $Z$ is
empty at its specified pole at infinity for every $\varepsilon>-4$.
The cited calculation is in the fixed orientation with positive
$dr\wedge\sigma_1\wedge\sigma_2\wedge\sigma_3$. Inversion takes it to
the other pole with reversed orientation. The citation supplies no
second-pole calculation in the same orientation. The marked-handle
pilot still has a missing signed residual on the actual exterior.
The compact incidence, rank-one Schur model and rank relation at
a simple determinant wall are already in 02. [01 calibration, §4](../../01_chiral_transfer_and_pole_forms/notes/E03_ALGEBRA.md)
· [01 marked pilot](../../01_chiral_transfer_and_pole_forms/notes/E08_MARKED_RESULT.md)
· [02 incidence replay](../../02_zero_circles/reviews/B02_E03_REPLAY.md)

At a transverse circle on a simple rank-two wall, differentiate the
actual identity $E\widetilde\kappa=0$ along tangent vectors to the wall.
On the circle the fixed lift is $w$, giving
$D\omega_w(v)=-E\,d\widetilde\kappa(v)$. The determinant derivative
supplies the cokernel component in a transverse direction. This
determines the first jet if the evaluation and its normal derivative
are given. The oriented normal operator $S$ is invertible, symmetric
and traceless by the closed self-dual first-jet equations. With the
tangent sign of 02 it has one negative eigenline $L^-$. The rotation
$-S|S|^{-1}=2P_{L^-}-1$ fixes that line and negates its orthogonal plane.
Its lifts to $SU(2)$ are exactly the two unit imaginary vectors in
$L^-$. Endpoint sign therefore gives the monodromy of the negative
line in any periodic oriented frame. The existence of the regular
fibre's normal framing itself places no condition on that sign.
[Perutz, §2.3](https://arxiv.org/pdf/math/0601320#page=5)
· [B02 comparison](../notes/KERNEL_FIBRES_AND_HIGHER_POLE_PENCIL_20261202.md)

**Certificate A.** For the shell matrix $1-P+s(r)P$, its eigenvalues
are $1,1,s(r)$. The inner value $1-2P$ equals minus the rotation by
$\pi$ about $h(v)$, and substituting a smooth angle that is identically
zero near the centre extends it as an invertible matrix there. The
outer value $1$ matches the exterior. The rank-two wall is a single
three-sphere. Its kernel map is the Hopf map followed by the double
cover $S^2\to\mathbb{RP}^2$, so every direction is represented and
the pullback of the degree-two class is zero. Each projective fibre
is two ordinary Hopf fibres. These are great circles in two planes
through the origin, with spanning disks in the ball, and they are
linked in its spherical wall. This tests smooth bundle evaluations
with the given exterior identity.

**Certificate B.** Let $Q=xw\bar x$ and $Q_j=\langle Q,e_j\rangle$.
The quadratic expression $Q_j=\langle -e_jxw,x\rangle$ gives
$\nabla Q_j=-2e_jxw$, because left and right multiplication by the
imaginary factors are commuting skew maps. For diagonal $A$ the
right Fueter row of $AQ$ is therefore
$\sum_j A_{jj}e_j\nabla Q_j=2(\operatorname{tr}A)xw=0$. The added
constant column leaves closedness intact. If $|w|=1$, solving
$Q=-A^{-1}w$ gives $r^2=|A^{-1}w|\in[1/2,1]$, with one Hopf circle
on that sphere. The nonzero radial derivative and the two angular
outputs of the Hopf submersion give spatial rank three. Right
multiplication by $e^{w\theta}$ is an orientation-preserving isometry
fixing the form and running once around the circle. It returns at
$2\pi$, so the transported negative eigenline is orientable. On
$r=2$ the quadratic part has norm at least $4$ against the unit
constant. Removing the constant preserves nonvanishing. The
remaining boundary map is the Hopf map followed by the
orientation-preserving normalized action of $A$, and has class
one. The boundary data thus cannot give the entire zero locus of
an ordinary globally marked pole form, whose compact-side total
class is zero. The matrix has rank one at $x=\pm1$, so this test
allows higher-corank strata. It is a separate local closed-pencil
test, with different boundary and rank hypotheses from A.
[B02, certificates A and B](../notes/KERNEL_FIBRES_AND_HIGHER_POLE_PENCIL_20261202.md)

The E06 product comparison gives a distinct obstruction to an immediate
global constraint. Its flat imaginary Fueter function
$f=x_0\mathbf i+x_2\mathbf k$ has $D_R f=\mathbf i+\mathbf k\mathbf j=0$.
The ordinary square has a nonzero scalar first jet on an open set.
The Joyce diagonal construction instead starts with two-variable
solutions. Two factors in the connection $d+a$ use the tensor
connection $d+2a$. Even where this construction is defined, a
resulting solution requires a separate identification with the
same fixed pole data, order and global class. [E06 tensor scope](../research-progress/handoffs/RETURN_E06_QUATERNIONIC_MODULE_20261202.md)

## K6 · Uniform end control and the compact incidence

**Exact bound, replayed.** With the field $H$ of quadratic principal
part $\beta=F_2$ and $W$ of constant principal part $\omega_{\mathbf i}$,
normalize to $r=1$ and use $u=t/r^2\ge0$. If $a\le1/3$, then the
absolute scalar row is at least $1/3+u$. If $a>1/3$ and $u\le2$,
then $|g|\ge2a-\sqrt{a(1-a)}>1/6\ge(1+u)/18$. For $u\ge2$ one
can use $|D-u|\ge u-1\ge(1+u)/3$. Homogeneity gives the bound
$(r^2+t)/18$ for the model in the actual end coordinates. For
$r\ge R\ge1$ choose $R$ so that the two separate end-frame
corrections have norms at most $1/36$. Their combined norm is
at most $(1+t)/36$, leaving $(r^2+t)/36>0$. This is uniform in
$t\ge0$. The existence of such an $R$ follows from the smooth
corrections, without estimates of their sizes on the compact
core. [B05 note](../notes/KERNEL_FIBRES_AND_HIGHER_POLE_PENCIL_20261202.md)

**Working project deductions, replayed.** Upon compactifying with
$s=t/(1+t)$ the end estimate is at least $1/36$ for the
rescaled field and passes to $s=1$. In the fixed compact core the
zero relation for $(1-s)H-sW$ is closed. Its projection to $[0,1]$
is compact. If $W$ has a transverse zero, apply the implicit
function theorem in a three-disk transverse to its zero curve
to $W-t^{-1}H$ for large $t$. If $H$ has a transverse zero, the
same argument applies to $H-tW$ near $t=0$. Neither premise is
guaranteed for the actual pencil on an arbitrary fixed conformal
class. These endpoint results leave the full intermediate
projection open. A point common to the two zero sets puts every
parameter in that projection. In the absence of common zeros,
finite bad parameters are the ratios at points with $H=tW$,
$W\ne0$ and $t\ge0$. The known round example has all positive
finite parameters and the ordinary endpoint good, while its
homogeneous endpoint vanishes at the affine origin. Showing a
single parameter is good for all points of the compact core of an
unknown input would reach the required global hypothesis.

The local distortion check has the same boundary of application.
Differentiating the Gram matrix of harmonic entries gives
$\Delta(E^{\mathsf T}E)=2\sum_i(\partial_i E)^{\mathsf T}\partial_i E$.
For the E02 polynomial matrix the columns solve the right Fueter
equations, its determinant at $\epsilon=0$ starts with
$(t^2+x^2+y^2+z^2)/2$, and its centre rank is two. Thus the
pointwise positive determinant on its small outer sphere gives no
rank lower bound at the centre. This matrix is an independent
flat model without the global pole matching. [E02 polynomial certificate](../research-progress/handoffs/RETURN_E02_IMMERSIONS_20261202.md)

## Controls, evidence and disposition

On both the spin of the Poincaré sphere and the integral homology
sphere with Higman's group, the local models embed in a chart and
their displayed loops contract there. The ball parity test, the Hodge
prescription of leading parts and the uniform end inequality use
hypotheses these manifolds share with the proposed simply connected
inputs. The compact-core conclusion fails on both controls. For
a finite $t$, a global zero-free field of the pencil would have
a nowhere-zero quadratic leading coefficient and satisfy the
hypotheses of higher-pole recognition. At $s=1$ the ordinary
recognition implication applies. Each implies a standard smooth
sphere, in contradiction with the control's fundamental group.
The same groups rule out an end-fixed immersion that extends
as a local diffeomorphism, since after inserting the held point
the result would cover $S^4$. Neither group argument supplies an
estimate of the actual developed boundary matrix on the controls.
The conditional filling and recognition sources follow the
inspection scope of E05. Its strong-collar comparison is explicit,
and the full McDuff paper and Eliashberg's 1990 chapter remained
unavailable in that packet. [E05 higher-pole hypotheses and source scope](../research-progress/handoffs/RETURN_E05_LOCAL_FRAMES_20261202.md)
· [E02 development](../research-progress/handoffs/RETURN_E02_IMMERSIONS_20261202.md)
· [Branch controls](../research-overview/OVERVIEW.md#the-two-rules-every-round-must-pass)

I reconstructed the displayed differentiations, frame and degree
comparisons, compactness and stability arguments. I independently
checked the closure row of certificate B for symbolic $w$, and
the three Fueter columns, rank and determinant through degree two
of E02's flat certificate, using Python 3.10 and SymPy 1.14.
For reproduction one may multiply each coefficient derivative on
the right by the corresponding ordered quaternion basis vector and
sum. The determinant check is extraction of terms of total spatial
degree at most two. All signs and bounds above are exact. Primary
reading for this packet used Whitney's p. 279 and Perutz's arXiv
PDF carrying the v2 header. The versioned Perutz PDF and a journal
PDF route did not open, but the unversioned route supplied v2
as checked by its header. No third-party file was stored. The
owner scope at the diagonal family was reported to B03. The replay
supplies neither a compact-core witness on an unknown input nor a
reason for changing the standing of the first unproved implication.
