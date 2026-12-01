# Independent replay of relative smooth boundaries and the mixed first-cap observation

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Starting checkout
`6945e9e9c890f5326ae83daf277f01591caeb7c4`, with the previous simplex
Stokes and projected first-cap working inputs. The lead selected
GPT-6.2 Astra/ultra and this bounded independent E packet used the
requested GPT-6.2 Sol/ultra routing. Exact serving settings unavailable.
[Starting two-edition handoff](../continuation-notes/WHOLE_FORMALIZATION_AFTER_SIMPLEX_STOKES_20261201.md) ·
[Previous independent review](SIMPLEX_LOCALIZED_REPLAY_20261201.md) ·
[First register](../../investigations/research-progress/REGISTER.md) ·
[Second register](../research-progress/REGISTER.md)

## Inputs and prior applications

The installed Lean release is `v4.35.0-rc3`, commit
`470d5ce1400764999581fd26d5d72b00d990b0f4`, with mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.

| Source | SHA-256 |
| --- | --- |
| [Lake manifest](../../lake-manifest.json) | `839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239` |
| [Simplex Stokes handoff](../continuation-notes/WHOLE_FORMALIZATION_AFTER_SIMPLEX_STOKES_20261201.md) | `7d06d55923f68cb93fd37f70aef72d35106568eaef392545b8655056d822b0a8` |
| [Bounded relative-boundary request at opening](../research-progress/handoffs/RELATIVE_BOUNDARY_REQUEST_20261201.md) | `c405dbf7b737a9bb21aa7843d82543878d9193b9d897cba9af772e73b18d028c` |
| [Relative-boundary request at final replay](../research-progress/handoffs/RELATIVE_BOUNDARY_REQUEST_20261201.md) | `9d834e7fd941cc47d13ccc971e03cf60904a354d4b8935c85ca30386ca3b8c9a` |
| [First master manuscript](../../../papers/master/manuscript/chiral_weyl_energy_and_smooth_poincare.tex) | `f9565d8e5a439f355521513cf78d55670b20e65850eb661e60bea1379737374e` |
| [Second master manuscript](../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) | `5f84754c179041f64cfdd71da66e3248b8a8a19dc6283f1ca35f04f489c69bba` |
| [Final B09 to B12 action intake](../../../papers/investigations-2/08_last_circle_proof/continuation-notes/02_DIRAC_LIOUVILLE_AFTER_B09_20261201.md) | `510eb872f6c73d7baf6cb210fcf1032affb04745225bc60b81deb0b47a07f225` |
| [Final #75 signed surface intake](../../../papers/investigations-2/09_embedded_surface_disproof/continuation-notes/CLOSING_DRILLED_SINGLE_Y_20261201.md) | `499eb12dd07bbbdce1348e8f6dc67572220d09bfe3e57b8531e0e0cb48dc5afe` |

The original E54 widened-switch script again gave its exact minimum in
$(117,118)$ on cell zero of 64, decimal diagnostic `117.77089016817209`.
With the supplied physical curvature and volume estimates, the switch of
width $1/15$ on the marked long-cuff metric gives closed chiral energies
strictly above $(36504/3125)\pi^2>8\pi^2$. The conformal-Laplacian signs
on the two excluded metrics and existence of one positive class below
$8\pi^2$ on every smooth type remain open. The E54 HMP applications preserve
the full tubes, framed meridian, inverse track and handle adjunction. On
an arbitrary entered type the actual upper $D^*$ filling, both relative
cancellations and marked closing still require the geometric comparison
with its protected strip and prescribed collars. The Euclidean application
at core radius 2 and buffer radius 3 gives the cap and full-sphere Euler
integrals $16\pi^2$ in the normalization $8\pi^2\chi$. The nonflat
flow return requires its connected core, simultaneous embedded buffers,
differentiated shell estimates, capped topology and positive exterior
return on the original type. [E54 switch](../../investigations/reviews/E54_SWITCH_READBACK.md) ·
[HMP applications](../../investigations/reviews/E54_HMP_READBACK.md) ·
[Measured cap applications](../../investigations/reviews/E54_CAP_READBACK.md)

The four pinned public-umbrella clients ran with `lake env lean -j1`.
Each output matched the prior replay byte for byte.

| E54 application or audit | Coverage | Stdout SHA-256 |
| --- | --- | --- |
| [Public fixture](../../investigations/research-progress/handoffs/ED07_E54_PUBLIC_TYPES.lean) | 69 declarations | `803b910f609674d6f98268e8898ff665a6aa0bf130817cf8ddb7ced122a43cdc` |
| [Kernel fixture](../../investigations/research-progress/handoffs/ED07_E54_KERNEL_CHECK.lean) | 287 loaded declarations | `6698b140b45eee9de5c05ddbbaf3bd6c15541d6b953f99eeb90039b687f5f6e8` |
| [HMP replay](../../investigations/reviews/E54_HMP_CHECKS.lean) | 6 applications | `e82b2aff36ce9f5a678f351e1c3053a62ab6b9eea9d47a0f1a1525251de3fc60` |
| [Cap replay](../../investigations/reviews/E54_CAP_CHECKS.lean) | 8 applications | `2b81af43ad9ef665068c37529fc6b7c2a04d7571ccb50ab05f23f0219fcf3393` |

## Boundaries carried by both editions

The first-edition domain is a smooth, connected, closed, oriented
four-manifold together with a topological homotopy equivalence to the
unit four-sphere. Entry uses the curvature-operator Hilbert–Schmidt
convention and the common closed chiral energy. The second-edition
pole construction uses the same category of compact carriers and
Riemannian signature. A nonzero residue in the negative chirality of
the positive compact pole chart corresponds to a self-dual field on the
puncture because inversion reverses orientation. Universal recognition
requires a choice of class, point and one coefficient on **each** smooth
type, with that coefficient giving a field nonvanishing everywhere on
the same puncture. In Lean, full weighted invertibility and A1's pole-space
construction and exhaustion retain their omitted analytic inputs. A2's
global marked geometric recognition remains open. [Second blueprint](../../blueprint-2/src/content.tex)

**02 and 06.** On the given boundary of the specified compact side, the
criterion tests every invariant probability for the original physical
flow. The client tests both a uniform positive mean bound and a strictly
negative invariant mean against a collar primitive of the **same**
two-form. The compact side must separately be parametrized by a smooth
ball for the ball criterion. Relative filling also requires agreement in
the prescribed collar and equality on the whole original exterior.
On B46 the positive invariant crossing layer coexists with a negative
complementary suspension. A recurrent negative crossing witness remains
open. The scientific Dirac–Liouville R08 return proves a strictly
positive least physical mean with the unique minimizing time probability
on $W=0$ on the prescribed oblate collar. On both translated round
controls the round Coulomb primitive has a negative point, including the
positive-action control. A negative point alone cannot supply the negative
invariant mean. The subsequent scientific R12 assessment gives a
complete nonsymmetric Gerig ball with boundary
$\sqrt\epsilon(3+7\operatorname{Re}w/4)(z,w)$, containing the full zero
circle and crossing the entire first cutoff with a cleared two-sided
collar. Every single-scale $1/4$ Hopf fit fails in this marking. The
original Euler primitive and the transported reference that includes the
actual cutoff and linear mixed term both have physical rate
$>a_0^2/(16m)>2^{-201}$, where $m$ is the positive physical density
relative to the round volume. On any given outward-parametrized prepared
ball $V$ containing the complete zero set in its interior, put
$h=(2\pi^2)^{-1}\int_V\Omega\wedge\Omega$ and let $L$ be the supremum
of the operator norm of the derivative of the three full trace
coefficients in the positive round Hopf frame. The sufficient condition
$9(\pi L/2)^2\le h$ selects a positive scale and direction from the three
signed means and gives pointwise physical rate $\ge h/(9m)$. On the
specified swept-tube ball the retained negative orbit forces
$L>2\sqrt h/(3\pi)$ in every outward marking. For the original minus
sphere, a specified smooth inside that encloses the full zero set of the
original pole form, shell transit and universal enclosing-ball existence
remain open. These scientific certificates have their own authors and
replays.
[02 owner](../02_zero_circles_and_enclosing_spheres/research-progress/REGISTER.md) ·
[06 owner](../06_boundary_action_and_deformation/research-progress/REGISTER.md) ·
[Scientific R08](../../../papers/investigations-2/08_last_circle_proof/research-progress/02_DIRAC_LIOUVILLE_PRIMITIVES.md#r08--assessment-and-next-task-1-december-2026) ·
[Scientific R12](../../../papers/investigations-2/08_last_circle_proof/research-progress/02_DIRAC_LIOUVILLE_PRIMITIVES.md#r12-assessment)

**04.** The full-shell test or separate paired channels must measure a
single selected current remainder after carrier subtraction, retaining
its multiplicities, cap degrees and confinement data. A determinant-three
test supplies a separate current from the determinant-five remainder.
The relative disk extension requires its own comparison.
[Marked current owner](../04_marked_currents_and_incidence/research-progress/REGISTER.md)

**05.** In the fixed, oriented signed #75 corner-13 B chart, the original
transported disk retains $(2,2,2,1,0)$ against
$(U_0,U_1,m,\gamma_u,\gamma_\ell)$. Clearing $U_1$ on a spanning disk for
$U_2$ forces at least four trefoil intersections by the width-two Laurent
support. For the prescribed long return in the cut tangle, two rim-sensitive
$S_5$ certificates exclude a trefoil meridional conjugacy. The signed
linking $+1$ forces at least three piercings for a transverse disk or disk
map missing $U_2$. A single ordinary push across such a bigon would leave
at least eight trefoil hits. The later scientific receipt gives the
shorter $bY$ return an embedded once-pierced bigon after omitting dotted
material apart from the rim. The rounded loop and local positive
meridian at 17 have 25 and 5 Fox 5-colorings respectively when the
positive-face capped $4^+\to1^-$ arc of $U_0$, rim, trefoil and upper
saddle are retained. A once-pierced disk preserving the one inherited
negative upper passage needs at least one opposite-sign pair on that
$U_0$ arc. The ordinary push with those extra dot punctures leaves at
least six $U_0$ hits. Keeping both the dot arc and upper saddle clear
instead costs at least three bigon piercings, hence at least eight
physical trefoil hits after one ordinary push. A four-hit, one-upper
embedded return with all marked material, the relative cancellations
and the actual closing remain open. The original drilled-exterior
identification keeps its ordinary-precision qualification.
[Signed surface owner](../05_signed_surfaces_and_fillings/research-progress/REGISTER.md) ·
[Long-return certificate](../../../papers/investigations-2/09_embedded_surface_disproof/research-progress/handoffs/RETURN_SSR_E03_PIERCED_20261201.md) ·
[Final short-return certificate](../../../papers/investigations-2/09_embedded_surface_disproof/continuation-notes/CLOSING_DRILLED_SINGLE_Y_20261201.md)

## Relative smoothing on the actual chains

Write $K$ for real smooth singular chains and $L$ for real continuous
singular chains on the same compact carrier, with inclusion $j$. A
prescribed $z\in K_2$ and ambient $c\in L_3$ obey $j_2z=d c$.
Injectivity of $j_1$ and $d^2=0$ make $z$ a smooth cycle directly.
Lean characterizes degree-two homology injectivity by existence of
$b\in K_3$ with $db=z$ for every such pair. This uses the exact cycle
and boundary sequence in the original chain complexes. No new complex
for approximations enters the inverse. The client applies the forward
direction on the first-edition carrier to the given chain-level equality.
[Relative boundary criterion](../../SmoothPoincare/MasterTwo/RelativeSmoothBoundary.lean)

The degreewise retraction $\pi$ keeps smoothly extendible simplex
generators and discards the others. Its defect is
$\pi_2 d c-d\pi_3 c=z-d\pi_3 c$. The boundary of the complementary
remainder is the inclusion of this defect. When it vanishes, $\pi_3c$
has exactly the prescribed boundary. If it is nonzero, that projected
chain fails to have the prescribed boundary. A smooth correction filling
the defect is equivalent to existence of the desired smooth filling.
The client tests a nonsmooth tetrahedron with smooth faces 0 and 1 only,
respectively contributing $+$ and $-$. Thus the scalars are the original
alternating real-chain coefficients. [Degreewise projection and exact defect](../../SmoothPoincare/MasterTwo/RelativeBoundaryDefect.lean)

Finite real chains have finite presentations by their actual simplex
generators. A finite replacement must send equal ordinary face maps to
the same smooth face, including repeated faces of one tetrahedron, and
fix each prescribed smooth boundary face it meets. The sum with the same
real coefficients then has precisely the original smooth boundary. The
type retains those hypotheses. The client checks cancellation of
opposite-signed repeated faces of a single tetrahedron.
[Finite presentation and cancellation](../../SmoothPoincare/MasterTwo/FiniteFaceReplacement.lean)

Three geometric steps have independent scope. The explicit cylinder
retraction at time two extends continuous data from the whole bottom and
all lateral faces, agreeing at every intersection. Smooth vector-valued
data on the incident faces extend near a corner by exchanging a positive
barycentric weight with the slack weight. This includes a point shared
by the slanted face and a coordinate face in the original tetrahedron.
The vector-valued local extensions also glue along the reduced boundary
when their values are given on that closed set. Lee constructs the
face-compatible smoothing using continuous cylinder extension followed
by relative smooth approximation. On a supplied open smooth retract of
a normed vector space, Lean now carries out the second step for one
continuous simplex whose faces already extend smoothly. The new simplex
has all the same actual singular faces, and the homotopy is fixed on
their full closed union. The result supplies finite replacements when
every participating tetrahedron has all its two-faces smooth. The
coherent construction on lower-dimensional faces below handles initially
nonsmooth faces on the compact carrier.
[Lee, second edition, Lemma 18.8 and Theorem 18.7](https://julianchaidez.net/materials/reu/lee_smooth_manifolds.pdf#page=492) ·
[Cylinder](../../SmoothPoincare/MasterTwo/RelativeSimplexCylinder.lean) ·
[Corner extension](../../SmoothPoincare/MasterTwo/SmoothCornerExtension.lean) ·
[Vector extension](../../SmoothPoincare/MasterTwo/SmoothBoundaryNeighborhood.lean) ·
[Relative manifold-valued smoothing](../../SmoothPoincare/MasterTwo/RelativeTetrahedronSmoothing.lean)

The concrete real-valued client starts from the continuous tetrahedron
with full barycentric weights $w_i$ and value
$w_1+(\prod_{i=0}^3 w_i)|w_1-1/4|$. Its face maps are the affine
restriction of $w_1$, since one weight vanishes on every face. Thus
the three faces on which $w_1$ survives have nonconstant smooth maps.
The face omitting vertex 1 has the smooth zero map. Along the interior
line $(w_0,w_1,w_2,w_3)=(1/4-t,1/4+t,1/4,1/4)$, the one-sided
derivatives at $t=0$ are $1-1/256$ and $1+1/256$, so the original
tetrahedron has a genuine interior cusp. The Lean application uses the
identity retract on $\mathbb R$ and verifies a smooth replacement with
unchanged actual face maps. The cusp derivative comparison here is a
separate scalar calculation. [Concrete relative client](RELATIVE_BOUNDARY_REPLAY_20261201.lean)

On a set with a contraction smooth on a neighborhood of its entire
closed track, the supported smooth singular subcomplex has zero
homology in positive degrees. The prism preserves both the ambient
simplex maps and their support. The independent convex radius-two ball
test starts with a two-chain supported in the ball and a continuous
ambient filling. The resulting smooth three-chain is supported in the
ball and has the identical ambient boundary. The same construction fills
the degreewise projection defect when that defect has a representative
supported in one such set. This local application gives support control
where a contraction is supplied.
[Supported prism](../../SmoothPoincare/MasterTwo/SmoothContractionPrism.lean) ·
[Supported defect application](../../SmoothPoincare/MasterTwo/RelativeBoundaryInverse.lean)

On the nonempty compact Hausdorff, finite-dimensional boundaryless
smooth carrier, the pinned Whitney embedding comes with an injective
derivative and an open smooth neighborhood retraction. The relative
construction first makes the zero-dimensional tracks constant. It then
chooses a single track for each edge, triangle and tetrahedron. Already
smooth simplices stay fixed. The two restrictions to a codimension-two
face agree by the simplicial identities and actual geometric face maps.
Each next-dimensional track uses the same doubled time on the common
lateral faces in its first half and smooths its interior relative to
those faces in its second half. Consequently the endpoint replacements
have all the common face equalities, even when shared original faces
were nonsmooth. Prescribed smooth boundary faces retain their original
maps. The finite boundary result now fills any prescribed smooth
two-chain that bounds a continuous real three-chain on this compact
carrier. The client exercises that boundary equality on an arbitrary
first-edition carrier without a smoothing or retraction premise. It
also checks the direct round control $x\mapsto x/\|x\|$ on
$\mathbb R^5\setminus\{0\}$. [Compact retraction](../../SmoothPoincare/MasterTwo/CompactSimplexRetraction.lean) ·
[Coherent tracks](../../SmoothPoincare/MasterTwo/RelativeSimplexSkeleton.lean) ·
[Compact exact boundary](../../SmoothPoincare/MasterTwo/CompactRelativePeriodInverse.lean)

Degree-two smooth homology now injects into continuous homology through
the original inclusion. Together with the known vanishing on a marked
homotopy four-sphere and simplex Stokes, this supplies the topological
part of the compact period comparison. Smooth primitive detection by
vanishing periods remains an independent input. The client uses detection
to transfer genuine singular homology vanishing to the smooth de Rham
object on the original compact carrier. At $\delta=-1$ it separately
tests the original real realization, using the recorded
first-edition orientation and topological homotopy sphere and the
original positive orthonormal normal frame and chart germ. Every target
has a unique preimage under primitive detection, chosen-weight
Fredholmness and persistence of both null spaces on the whole closed
segment to $-3/2$. The target and complementary adjoint weights are both
$-2$. [Original inverse from period detection](../../SmoothPoincare/MasterTwo/CompactRelativePeriodInverse.lean) ·
[Independent Lean client](RELATIVE_BOUNDARY_REPLAY_20261201.lean)

## The same retained response and a mixed observation direction

The specimen is the oriented Riemannian minus Miller–Schupp puncture with
its original metric $h$, pole and unit negative-chiral input $u_1$. Write
$r=P_h^-dA$ and $R=P_h^+db_0$ for the original trial and weight-$-3/2$
correction, so $Lu_1=d(A+b_0)$ and $\|r\|_2=\|R\|_2=E>0$. On the
original exterior product patch put $s=\rho^2$, $z_0=1-\cos\phi$, and
$\Delta=s+2z_0$. Both radii are nonzero, and the B08 planar cutoff equals
one there. The angular component of the chordal trial is
$A_\theta=s/(2\sqrt2\Delta^2)$. The original diagonal metric is
$d\rho^2+\rho^2d\theta^2+d\phi^2+\sin^2\phi\,d\psi^2$, with density
$\rho\sin\phi$. Using the divergence of the raised two-form components
gives the covariant $\theta$-component of $d_g^*dA$ as the negative of
$\partial_\rho^2-\rho^{-1}\partial_\rho+\partial_\phi^2+
\cot\phi\,\partial_\phi$ applied to $A_\theta$.
[Original trial and patch](../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md#allowing-arbitrary-changes-inside-the-outer-trace)

In the $(s,z_0)$ variables the operator without its minus sign is
$4s\partial_s^2+(2z_0-z_0^2)\partial_{z_0}^2
+2(1-z_0)\partial_{z_0}$. For $U=s\Delta^{-2}$ the derivatives
$U_{ss},U_{z_0},U_{z_0z_0}$ are respectively
$(6s-4\Delta)\Delta^{-4},-4s\Delta^{-3},24s\Delta^{-4}$.
The resulting numerator is
$s[24s+24(2z_0-z_0^2)+(8z_0-24)\Delta]=8sz_0(s-z_0)$.
Thus $(d_g^*dA)_\theta=-2\sqrt2 sz_0(s-z_0)/\Delta^4$.
It is strictly negative because $s\ge9/1024>1/128\ge z_0>0$.

For the explicit compact exterior direction choose the trial
$D=-\chi\,d\theta$ with the bump supported in
$[7/64,15/128]\times[3/32,7/64]$ in $(\rho,\phi)$, positive inside and
zero elsewhere. This closed rectangle lies strictly inside the marked
exterior patch $[3/32,1/8]\times[1/12,1/8]$ and keeps both angular axes
out of the support. The cap derivative and all retained kernel supports
are in the separate original product first cap. Compact integration by
parts and $d_h^*(*_h dA)=0$ give
$P=\langle r,P_h^-dD\rangle_2=\tfrac12\int\langle d_h^*dA,D\rangle_h\,dV_h$.
For $h=e^{2u}g$, the codifferential on two-forms contributes $e^{-2u}$,
the one-form pairing $e^{-2u}$, and the volume $e^{4u}$. Dividing the
covariant angular product by $s$ and integrating the two angles gives
$4\sqrt2\pi^2$ times the integral of
$\chi z_0(s-z_0)\rho\sin\phi/\Delta^4$ over the rectangle. The integrand
is positive inside, so $P>0$ on the original physical input.
[Explicit narrow exterior bump](../03_signed_estimates_and_profile/notes/EXTERIOR_COMPACT_DIRECTION_20261201.md)

Use the compact test $C_{\rm cap}+tD$ while keeping the primal trial $A$
and the same weighted solution. Let $a=\|P_h^+dC_{\rm cap}\|_2$,
$b=\|P_h^+d(tD)\|_2$ and $N^2=a^2+b^2$ by disjoint supports. The
negative-chiral norm of $d(tD)$ is also $b$ by compact Stokes.
Polarization and the original cap vanishing of $dA$ give the residual
pairing $p=-tP$. The kernel sees only the cap part and has norm $K$.
Its pairing is $q=\sqrt2 e^{\sqrt2\zeta_1}(p_0\cdot n)>1/2$ on both
closed faces and their corner by the original mode restriction. The two
Cauchy–Schwarz bounds are $p^2\le E^2b^2$ and $q^2\le K^2a^2$. In the
first, restrict $r$ to the exterior support of $dD$. In the second,
restrict the cap direction to the translated base disk supporting the
kernel. The original trial defect is nonzero on an open part of the
exterior patch outside the bump. The cap projection is nonzero on an
open part of the first-cap product outside each translated kernel disk.
These give strict inequalities on the original data when $t\ne0$.
[Original kernel and cap direction](../03_signed_estimates_and_profile/notes/LOCALIZED_OBSERVATION_20261201.md) ·
[Mixed observation calculation](../03_signed_estimates_and_profile/notes/EXTERIOR_COUPLED_OBSERVATION_20261201.md)

An explicit reserve comes from the disjoint exterior rectangle
$[25/256,51/512]\times[3/32,7/64]$. The rational Taylor lower bound
$(1/12)^2/2-(1/8)^4/24>1/300$ for $z_0$, together with $s\ge9/1024$
and $\Delta<1/32$, gives magnitude $>12/25$ for the original negative
diagonal coefficient $-z_0s/(2\Delta^3)$. Integrating the product volume
with $\sin\phi\ge\phi/2$ gives at least
$\pi^2(101/262144)(13/8192)$. Conformal invariance of two-form energy
and $\pi^2>9$ give the exact rational reserve
$106353/83886080000>10^{-6}$. Thus $p^2\le(E^2-10^{-6})b^2$.
[Original negative diagonal coefficient](../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md#allowing-arbitrary-changes-inside-the-outer-trace)

The projected centre $m=pq/N^2$ is nonzero for $t\ne0$, positive for
$t<0$. The radius $\mathcal R$ satisfies
\[
\mathcal R^2-m^2
=\frac{K^2(E^2b^2-p^2)+E^2(K^2a^2-q^2)}{N^2}\ge0.
\]
With the reserve the squared gap is at least $K^2 10^{-6}b^2/N^2$,
strictly positive for the physical $t\ne0$ and nonzero kernel. On both
closed B08 faces the independent client applies the algebra and its
inner-product formulation to the actual retained kernel pairing supplied
as input. It checks either common sign at the common corner, with separate
post-interpolation face floors and the original $1/256$ tail subtracted
once. The simultaneous-saturation control exhibits equality at a nonzero
centre. An overlapping one-direction control gives a strictly signed
zero-radius interval when the separated norm bounds cannot be supplied.
The true retained sign, mixed components at scalar zeros, and clearance
on the other compact pieces and marked end remain open.
[Lean mixed observation](../../SmoothPoincare/MasterTwo/ExteriorCoupledObservation.lean) ·
[Independent applications](RELATIVE_BOUNDARY_REPLAY_20261201.lean)

## Public and rendered verification

The pinned package build passed 12,568 jobs. From `formalization/`,
`lake env lean -j1 investigations-2/reviews/RELATIVE_BOUNDARY_REPLAY_20261201.lean`
passed without diagnostics with `import SmoothPoincare` as its only import.
It verified 24 applications and 30 public type probes. Each of its 53
axiom reports contains exactly `propext`, `Classical.choice` and
`Quot.sound`. The exhaustive public fixture checked 204 declaration
types and 204 reports with the same axiom set. The independent kernel
fixture passed for 379 loaded
constants across the 24 new modules, with 872 compiler-only private
names reported separately.

| Verification | SHA-256 |
| --- | --- |
| [Independent client source](RELATIVE_BOUNDARY_REPLAY_20261201.lean) | `3579c419aace499930836c11621d3ad11941ae51fd9c5230a6da71d32ebdf2fb` |
| Independent client stdout | `014b96a3fd6a6dd1f9c0f02b373b7fb6b1ff7bcb0736b700398e3188db86ffd4` |
| [Public fixture](../numerics/PUBLIC_RELATIVE_BOUNDARY_20261201.lean) stdout | `a57620c9839f6d69802ce21486f66eef42b391d5b34cf4b204a5320f1ff1ab97` |
| [Kernel fixture](../numerics/KERNEL_RELATIVE_BOUNDARY_20261201.lean) stdout | `dab77552cbf28cbd6ca98cf72fec324f335ed128453b142c627e66ff3db11c30` |
| Independent rendered spot-check stdout | `d72c608ae1df22b2e48921c5bcfe68479a1adc1e6613921822a129b2f8e12a50` |

The rendered spot check covered 30 chapter labels, graph statuses and
PDF destinations in both editions, including 93 Lean source anchors.
The four second-edition relative boundary, prism, cylinder and simplex
statements carry checked marks on page 22. Global relative smoothing
and its marked inverse carry checked marks on page 23. The new
chordal-derivative and coupled-direction statements carry checked marks
on page 34. The first-edition entry, recognition and attainment
applications keep their earlier checked marks, with universal entry,
recognition of every entered type and nonflat attainment still open.
Smooth primitive detection in the compact comparison, the full weighted
inverse, A1 and A2, original first-cap sign, given-member enclosing ball,
pole-side exterior, relative filling and universal existence remain open
in the second blueprint. Its
fixed-frontier action and outward-collar implications stay checked at
their stated hypotheses. [First-edition chapter](../../blueprint/src/edition_seven_entry_and_marked_recognition.tex) ·
[Second-edition pole-space chapter](../../blueprint-2/src/pole_space.tex) ·
[Second-edition signed estimates](../../blueprint-2/src/signed_estimates.tex) ·
[Second-edition frontier](../../blueprint-2/src/zero_circles.tex)
