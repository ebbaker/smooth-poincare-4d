# Independent replay of simplex Stokes and the localized first-cap test

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Independent bounded E replay on starting checkout
`6945e9e9c890f5326ae83daf277f01591caeb7c4`, with separate production writers.
The selected lead was GPT-6.2 Astra/ultra and the requested E routing was
GPT-6.2 Sol/ultra. Actual serving variant and effort unavailable.
[Starting two-edition handoff](../continuation-notes/WHOLE_FORMALIZATION_AFTER_COMPACT_TWO_20261130.md) ·
[Previous independent replay](COMPACT_TWO_FIRST_CAP_REPLAY_20261130.md)

## Verified source versions

The installed Lean release is `v4.35.0-rc3`, commit
`470d5ce1400764999581fd26d5d72b00d990b0f4`. The checked package revisions
are mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and
DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.

| Source | SHA-256 |
| --- | --- |
| [Lake manifest](../../lake-manifest.json) | `839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239` |
| [First master](../../../papers/master/manuscript/chiral_weyl_energy_and_smooth_poincare.tex) | `f9565d8e5a439f355521513cf78d55670b20e65850eb661e60bea1379737374e` |
| [Second master](../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) | `5f84754c179041f64cfdd71da66e3248b8a8a19dc6283f1ca35f04f489c69bba` |
| [Scientific A1 §2](../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility) | `db13563024da1a55899c724c3ba0034e9b98beda2549afa4a5cdfe455ec0accd` |
| [Original B08 trial](../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md) | `dc1c39a9bd5575130585431fec23be03ff3d52c1d90044b8fd5f320c5c39b9c1` |
| [B46 scientific intake](../../../papers/investigations-2/08_last_circle_proof/research-progress/handoffs/TO_FORMALIZATION_INTERFACE_EXCHANGE_20261130.md) | `1ae7a3259156ede0fe9496aa1d4816b41d9235fe693955e711fe4508878ddc30` |
| [Dirac–Liouville first-hit source](../../../papers/investigations-2/08_last_circle_proof/brainstorm/notes/CLIFFORD_LIOUVILLE_FIRST_HITS_20261201.md) | `aef3c5212d6f6c4b79b4187a4a9da0c1a7cc2c70086e4a8133b90c62f0871b45` |
| [Dirac equations source](../../../papers/investigations-2/08_last_circle_proof/brainstorm/notes/DIRAC_EQUATIONS_FOR_THE_LIOUVILLE_PRIMITIVE_20261201.md) | `270ea4780016bdb6180fb43c33574d423cf193cdfbc6e2b3c971f9839d97ed75` |
| [Later Dirac–Liouville scientific derivation](../../../papers/investigations-2/08_last_circle_proof/notes/DLP_HEIGHTS_AND_BOUNDARY_HODGE_20261201.md) | `1529f8a8f6f93cac96ae9f29daf618423bec3a07403d4e09987fdf34fd1a581e` |
| [Later Dirac–Liouville formal intake](../../../papers/investigations-2/08_last_circle_proof/research-progress/handoffs/TO_FORMALIZATION_DLP_20261201.md) | `57a5ac34ae47c06f8acc305728b75adbad00dfff0f888e0201da3114484967f6` |
| [Signed #75 recognition manuscript with later return](../../../papers/investigations-2/09_embedded_surface_disproof/02_standard_sphere_recognition/manuscript/standard_sphere_recognition.tex) | `7e3068d014eb0f371cb8379a1af095cdb14e7a30246d47bafb5f05aa4d40a467` |
| [Signed embedded surfaces manuscript with later return](../../../papers/investigations-2/09_embedded_surface_disproof/manuscript/embedded_surfaces_and_exotic_spheres.tex) | `974a85028f6c3556c3108ab45bb89b97e45ca1da0bcd1f66c57a534aea9d1a30` |
| [Later signed #75 scientific return](../../../papers/investigations-2/09_embedded_surface_disproof/research-progress/handoffs/RETURN_SSR_E03_PIERCED_20261201.md) | `58eb8543fd87acba4e5355616a94fe03684d4c0db1465a0f24c6151c3afded13` |

## Scientific scope and original quantifiers

The first master works on a closed, connected, oriented smooth manifold
homotopy equivalent to the unit four-sphere, with smooth Riemannian
metrics and curvature-operator Hilbert–Schmidt norms. Entry means one
positive Yamabe class with either **closed** chiral energy strictly below
$8\pi^2$. The energies agree by signature zero. In the source, the
independent width-$1/16$ trial and the lower recognition threshold
$4\pi^2$ retain their own hypotheses. E54 separately tests width $1/15$
on the same marked minus Miller–Schupp input. The conformal-Laplacian
sign remains open on both metrics. The scientific working
attainment argument and the formal nonflat flow return require statements
about the same original oriented smooth type. [First master and its thresholds](../../../papers/master/manuscript/chiral_weyl_energy_and_smooth_poincare.tex) ·
[Attainment source](../../../papers/master/manuscript/attainment_on_the_original_sphere.tex)

The second master uses smooth positive-signature geometry on the same
category of closed carriers. Its pole form is self-dual on the marked
puncture with the anti-self-dual coefficient in the positive compact
normal chart. The inverted chart reverses orientation. For each smooth
type, the universal assertion asks for one conformal class, one point and
one fixed nonzero coefficient whose form is nonzero at every puncture
point. A1 constructs and exhausts the pole space for every class and
point in the manuscript proof. A2 recognizes the original smooth carrier
from a zero-free member. Their Lean proofs remain open. The exact period
comparison on the compact carrier still needs the smooth-to-continuous
$H_2$ inclusion and detection of smooth exactness by periods. The checked
passage in Melrose describes the compact oriented comparison with
simplicial or Čech cohomology and a current construction for a fixed
simplicial decomposition. The comparison here uses the actual subcomplex
of extendibly smooth singular simplices. [Second master, fixed sphere and recognition](../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) ·
[Melrose, introduction and Theorem 1](https://math.mit.edu/~rbm/papers/deRham.11.May.2011.pdf)

**02 and 06.** For the fixed nonzero member, the characteristic field
comes from the restricted two-form and positive volume on the original
outward-oriented frontier. For strict positivity, every probability
invariant under its full physical flow must have positive mean. A
parametrization of the actual compact inside is an independent input to
the ball argument. The relative replacement must match the collar and
agree on the entire original exterior. On the specified B46 boundary the
invariant crossing layer has positive physical mean throughout. It
coexists with a negative suspended mean on the complementary annulus
and with a negative closed orbit from the original transverse disk. A
recurrent negative crossing witness remains open. The new scientific
Dirac–Liouville family tests equations for a real primitive on fixed
marked inputs. The scalar, mixed, and quaternionic prescriptions require
their actual boundary data, sign estimates and, for the first-hit route,
proof of shell transit. Assuming a critical-point-free height with the
specified boundary levels would already give a product shell. These are
scientific proposals with a separate owner. [02 owner](../02_zero_circles_and_enclosing_spheres/research-progress/REGISTER.md) ·
[06 owner](../06_boundary_action_and_deformation/research-progress/REGISTER.md) ·
[B46 formal intake](../../../papers/investigations-2/08_last_circle_proof/research-progress/handoffs/TO_FORMALIZATION_INTERFACE_EXCHANGE_20261130.md) ·
[Dirac–Liouville overview](../../../papers/investigations-2/08_last_circle_proof/research-overview/02_DIRAC_LIOUVILLE_PRIMITIVES.md)

The later R08 scientific receipt records independently replayed results
on the fixed Gerig controls. On the prescribed oblate collar each leaf's
round-co-closed primitive has pointwise minimum equal to the exact least
physical-time invariant mean, strictly greater than
$P\kappa\sqrt\epsilon/1024$. The characteristic on $W=0$ supports its
unique minimizing probability. On each of the original translated round
markings the Coulomb trace has a negative evaluation at the specified
point, including for the positive-action boundary. The fixed-polar
bracket obstruction holds on a patch of each collar. The adapted-height
equivalence uses a freely chosen compatible structure and a regular
outward-increasing level on the same boundary. This is a scientific
intake for formal owner 06. The mixed-spinor sign, full shell transit and
existence of a favorable parametrized enclosing ball on each smooth
type remain open. [R08 scientific receipt](../../../papers/investigations-2/08_last_circle_proof/research-progress/02_DIRAC_LIOUVILLE_PRIMITIVES.md#r08--assessment-and-next-task-1-december-2026) ·
[Owner 06 statement request](../../../papers/investigations-2/08_last_circle_proof/research-progress/handoffs/TO_FORMALIZATION_DLP_20261201.md)

**04.** The complete-shell or paired-channel estimates concern one
fixed current remainder after the indicated carrier subtraction. All
multiplicities, the physical measurements over the full section and the
confinement data are part of that application. A measured result for the
determinant-three current cannot be used for the separately selected
determinant-five remainder without a comparison on the latter. The
relative disk extension has its own geometric input. [Marked-current owner](../04_marked_currents_and_incidence/research-progress/REGISTER.md) ·
[Second master, complete tube section](../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex)

**05.** In the original oriented smooth corner-13 B descendant of
signed #75, the transported $U_2$-disk has counts $(2,2,2,1,0)$ against
$(U_0,U_1,m,\gamma_u,\gamma_\ell)$, with signed upper sum $-1$.
For every transverse spanning disk in this **unslid** chart, the counts
$2p$ against $U_1$ and $2q$ against the trefoil satisfy $p+q\ge2$.
The Laurent linking support spans two chamber steps, even as the choice
of transverse disk changes. In particular clearance of $U_1$ forces at
least four trefoil hits. The source's opposite-face closures give linking
$+1$ for the specified old arc and obstruct a bigon whose interior clears
both the carried disk and the trefoil. Three graph placements achieve
counts $(2,0,6,3,0)$, $(2,0,18,5,0)$ and $(0,0,6,3,2)$, with the same
signed upper sum. The source gives a working proof and independent
scientific replay. The original ordinary-precision drilled-exterior
identification retains its qualification.
[Signed-surface owner](../05_signed_surfaces_and_fillings/research-progress/REGISTER.md) ·
[Scientific proof and controls](../../../papers/investigations-2/09_embedded_surface_disproof/02_standard_sphere_recognition/notes/codex/SSR_B03_DOT_BIGON_20261130.md)

The later #75 return tests the prescribed push along $Y^2X^{-1}Y^{-1}X$.
In the rim–trefoil exterior two independently replayed $S_5$ witnesses
give the prescribed boundary and a trefoil meridian different cycle
types. Meridian conjugacy is necessary for a transverse spanning disk
or disk map with exactly one piercing and missing $U_2$. The signed
count is $+1$, so the same boundary needs at least three piercings.
A single ordinary push across such a bigon would have at least eight
trefoil hits after the push. The shorter return $bY$ has a one-piercing
map on the cut side that avoids both saddle curves. An embedded bigon
in the full marked tangle, the four-hit disk with one negative upper
passage, and a marked cancellation with its survivors and closing are
open. The original disk counts remain fixed. [Later scientific return](../../../papers/investigations-2/09_embedded_surface_disproof/research-progress/handoffs/RETURN_SSR_E03_PIERCED_20261201.md)

## E54 application boundaries

The published 64-cell `fractions.Fraction` script gives its minimum on
cell zero, strictly between 117 and 118. The decimal diagnostic is
`117.77089016817209`. The physical strip $s\in[41/600,43/600]$ has
width $1/300$. Two measured bands, their contrast lower bound,
signature-zero closures, and the given Weyl-flat complements yield
$(36504/3125)\pi^2>8\pi^2$ on each closed chirality at width $1/15$.
[Rational replay and physical premises](../../investigations/reviews/E54_SWITCH_READBACK.md)

The relative trace applications carry both complete tubes and the framed
reverse meridian under the supported shrink. They check both stationary
ends, the old strict annulus, the disk-axis intersection, inverse
track, and handle adjunction. The actual upper $D^*=\gamma o_D\tau$
comparison in the filled carrier, both relative cancellations with the
rounded collars and protected strip, and the prescribed marked closing
remain geometric requirements of the entered-type route.
[HMP application](../../investigations/reviews/E54_HMP_READBACK.md)

The measured Euclidean-cap application at $r=2,b=3$ tests both physical
volume pushforwards, the radial-first curvature slots and the arclength
endpoint slopes. In the normalization $8\pi^2\chi$, the external cap and
the whole capped sphere each integrate to $16\pi^2$. A nonflat original
type needs its own connected core with simultaneous buffers,
differentiated physical shell bounds, capped topology and positive
marked exterior return. [Cap application](../../investigations/reviews/E54_CAP_READBACK.md)

## Prior public probes

From `formalization/`, the prior clients were run as
`lake env lean -j1 PATH`. All seven passed and their stdout hashes
reproduced the earlier receipts. `cmp` also gave byte identity for all
three compact fixtures. The first run of the HMP client met a temporarily
missing compact object during concurrent recompilation. A rerun with the
object present passed and reproduced the recorded digest.
[Compact receipt](../numerics/COMPACT_TWO_FIRST_CAP_VERIFICATION_20261130.md) ·
[E54 receipt](../../investigations/research-progress/handoffs/ED07_E54_VERIFICATION_20261127.md)

| Replay | Coverage | Stdout SHA-256 |
| --- | --- | --- |
| [Compact public](../numerics/PUBLIC_COMPACT_TWO_AUDIT_20261130.lean) | 46 public types and axiom reports | `e5eb8b56717dbc5a94f0b02fb0349f94d2af03167365b9ac0a90a5478890890e` |
| [Compact kernel](../numerics/KERNEL_COMPACT_TWO_AUDIT_20261130.lean) | 87 loaded kernel constants | `bc2e767844fa69d097c21af1406da0f7b13b0e3c13d50d4415a549bfc4239c88` |
| [Compact and first-cap applications](COMPACT_TWO_FIRST_CAP_REPLAY_20261130.lean) | 13 applications | `19c2c1c5da9947e705e6450644ecb86f4fd86b7b506ab7436d7d67daad42ab0e` |
| [E54 public](../../investigations/research-progress/handoffs/ED07_E54_PUBLIC_TYPES.lean) | 69 public types and axiom reports | `803b910f609674d6f98268e8898ff665a6aa0bf130817cf8ddb7ced122a43cdc` |
| [E54 kernel](../../investigations/research-progress/handoffs/ED07_E54_KERNEL_CHECK.lean) | 287 loaded kernel constants | `6698b140b45eee9de5c05ddbbaf3bd6c15541d6b953f99eeb90039b687f5f6e8` |
| [E54 cap](../../investigations/reviews/E54_CAP_CHECKS.lean) | 8 applications | `2b81af43ad9ef665068c37529fc6b7c2a04d7571ccb50ab05f23f0219fcf3393` |
| [E54 HMP](../../investigations/reviews/E54_HMP_CHECKS.lean) | 6 applications | `e82b2aff36ce9f5a678f351e1c3053a62ab6b9eea9d47a0f1a1525251de3fc60` |

## Smooth simplex Stokes and the marked inverse

The new client tests the actual singular face operator on the original
first-edition carrier. For a triangle the ordered face parametrizations
are $(1-t,t)$, $(0,t)$ and $(t,0)$. For a tetrahedron they are
$(1-s-t,s,t)$, $(0,s,t)$, $(s,0,t)$ and $(s,t,0)$. In the ordered
coordinates a pulled-back one-form $P\,dx+Q\,dy$ gives the sloping trace
$Q-P$. The sign of the coordinate derivative term on the left edge is
negative and the bottom term is positive. For a pulled-back two-form
with coefficients $B_{ij}$, the sloping trace is $B_{12}-B_{02}+B_{01}$
because its ordered tangent vectors are $(-1,1,0)$ and $(-1,0,1)$.
The other faces enter with signs $-,+,-$. The repeated parameter change
on the sloping face uses Lebesgue-preserving interval reflection inside
the barycentric simplex. It is part of the coordinate integral and
keeps the ordered pullback measure. [Calegari, §3.3, Theorem 3.3.1](https://math.uchicago.edu/~dannyc/courses/riem_geo_2019/differential_geometry.pdf#page=26) ·
[Triangle Stokes](../../SmoothPoincare/MasterTwo/CompactSimplexStokes.lean) ·
[Tetrahedral flux](../../SmoothPoincare/MasterTwo/TetrahedronFlux.lean) ·
[Tetrahedral Stokes](../../SmoothPoincare/MasterTwo/TetrahedronStokes.lean)

On the coordinate models, $x\,dy$ integrates on the sloping triangle edge
to $1/2$, with zero coordinate-edge terms, matching the interior integral
of $dx\wedge dy$. Likewise $z_0\,dz_1\wedge dz_2$ integrates to $1/6$
on the sloping tetrahedral face, with zero coordinate-face terms. Its
derivative integrates to the same tetrahedral volume $1/6$. Constant
two-forms test the remaining signs by cancellation with the corresponding
coordinate face. In particular $dz_0\wedge dz_2$ has sloping contribution
$-1/2$ and coordinate-face contribution $+1/2$. The Lean client checks
the complete signed sums for arbitrary smooth forms and singular
simplices of the original carrier. [Independent Lean client](SIMPLEX_LOCALIZED_REPLAY_20261201.lean)

Stokes now supplies both chain identities in the compact period data.
The independent client passes the given degree-two homology injection
and period detection to the new constructor, applies continuous singular
$H_2=0$ to the original topological homotopy equivalence, and obtains a
smooth one-form primitive for any closed two-form on that carrier. The
original marked real inverse at $\delta=-1$ gives a unique preimage of
every target in its actual completion. The positive pole-frame and top
form are compared with the recorded first-edition orientation at the
pole. Beyond the normal-end geometry, the two compact hypotheses remain,
together with Fredholmness of the complex realization at this weight
and the separate comparison of both represented null spaces on the
entire closed interval to $-3/2$. At $\delta=-1$, the target weight and
complementary adjoint weight are both $-2$. [Period supplier and marked inverse](../../SmoothPoincare/MasterTwo/SimplexPeriodInverse.lean) ·
[Original domains](../../SmoothPoincare/MasterTwo/WeightedEndDomains.lean)

## Localized observation of the original B08 correction

Fix the original minus Miller–Schupp puncture, oriented Riemannian metric,
pole, unit negative coefficient $u_1$ and its weight-$-3/2$ correction
$b_0$. Keep the same field $Lu_1=d(A+b_0)$. With $B$ a compactly
supported trial change, set $R_B=P^+d(b_0-B)$, $r_B=P^-d(A+B)$ and
$E_B=\|R_B\|_2=\|r_B\|_2$. For a compact test potential $C$ with
$v_\pm=P^\pm dC$, polarized compact Stokes on
$C\wedge d(b_0-B)$ gives
$p=\langle v_+,R_B\rangle=-\langle v_-,r_B\rangle$ in the original
physical norm. Let $N=\|v_+\|_2>0$ and $q_z=\langle k_z,v_+\rangle$
for the actual retained kernel at $z$. Subtracting the projections
of both the kernel and the residual along $v_+$ gives a corrected
centre $T_B(z)+pq_z/N^2$ and charge
$\sqrt{E_B^2-p^2/N^2}\sqrt{\|k_z\|_2^2-q_z^2/N^2}$. Both radicands
are squared physical norms. [Physical derivation](../03_signed_estimates_and_profile/notes/LOCALIZED_OBSERVATION_20261201.md) ·
[Lean observation theorem](../../SmoothPoincare/MasterTwo/FirstCapLocalizedObservation.lean)

For $B=0$, take the original compact degree-one cap trial direction.
Its derivative vanishes off the cap and the original defect vanishes
on its support, so $p=0$ exactly. The independent client applies
polarized Stokes to this disjointness for the same original correction.
The written product calculation supplies the physical kernel
identification, the exact reproducing observation
$q_z=\sqrt2 e^{\sqrt2 x}(p_0\cdot n)>1/2$, and $0<N<5000$.
Hence $q_z^2/N^2>10^{-8}$. The new conditional Lean application
uses the original energy floor $E^2>191$ to give a positive symmetric
retained radius $(40-10^{-10})E<40E$ separately on
$\partial D_{1/8}\times\bar V$, $\bar D_{1/8}\times\partial V$, and
their common corner, with $V=\{n:p_0\cdot n>1/2\}$. The degree-zero
period is zero and the original discarded allowance remains $1/256$.
For every real $t$, the family $B=tC$ has centre $tq_z$ and
$p=-tN^2$. The projection cancels that centre exactly on each face,
and the projected residual energy is the original $E^2$. These
enclosures leave the sign of the original retained response open.
[Prior physical trial and support](../03_signed_estimates_and_profile/notes/FIRST_CAP_RESIDUAL_MEASUREMENT_20261130.md) ·
[Localized application](SIMPLEX_LOCALIZED_REPLAY_20261201.lean)

The independent interpolation fixture gives the disk net sample floor
$5/64$, quadrature error $1/128$, modulus 2 and radius $1/128$. Its
trial floor is $7/128$. The angular net uses sample floor $1/16$,
quadrature error $1/256$, modulus 3 and radius $1/256$, giving $6/128$.
Subtracting the common projected charge $1/128$ and the single strict
tail $1/256$ gives $f>9/256$ on the closed patch, including its corner,
under those fixture inputs. They test the two-face calculation and
its quantifiers. A signed floor for the actual member still needs a
strictly positive measured centre after charging interpolation,
projected error and tail. Mixed components at scalar zeros, clearance
on the other compact pieces and the marked end overlap remain separate.
[Net application](SIMPLEX_LOCALIZED_REPLAY_20261201.lean)

## Public and published checks

The lead's pinned full build passed 12,539 jobs. The independent client
imports `SmoothPoincare` alone and passes without warnings under
`lake env lean -j1 investigations-2/reviews/SIMPLEX_LOCALIZED_REPLAY_20261201.lean`.
Its nine applications and 21 public type probes give 30 axiom reports,
each with exactly `propext`, `Classical.choice` and `Quot.sound`. The
pointwise proof uses the map equality of the original inverse and the
ordered rank-two physical fibre type when evaluating the compact pairing.
Using the same rebuilt umbrella, this replay independently ran
`lake env lean -j1 investigations-2/numerics/PUBLIC_SIMPLEX_LOCALIZED_20261201.lean`
and the corresponding `KERNEL_SIMPLEX_LOCALIZED_20261201.lean`. The 91
public axiom reports each use `propext`, `Classical.choice`, and
`Quot.sound`. The loaded kernel audit checked 174 constants across 12
modules and reported 201 compiler-only private names separately.

| Replay | Stdout SHA-256 |
| --- | --- |
| [Final independent applications](SIMPLEX_LOCALIZED_REPLAY_20261201.lean) | `43a48fe3084f1a6140c00d42422253360d5890b05279f81a9d1ef864e8c7a423` |
| [Final public types](../numerics/PUBLIC_SIMPLEX_LOCALIZED_20261201.lean) | `fe44124bc62841396c677b0dbedc567ea3d2dc6ab66194d3e59ae6fe21db39fa` |
| [Final kernel audit](../numerics/KERNEL_SIMPLEX_LOCALIZED_20261201.lean) | `f51220024b04d53033eae8e4062eedb18ab350320b9db887ab6e104460578298` |

The final client source SHA-256 is
`45a3c39a40841cd4d488b03da9fceb1a0994c4dbb6ada6f84836215225d348d4`.
The old compact public and application fixtures and both E54 audit
fixtures passed again with identical stdout. The old compact kernel
fixture passed on the final umbrella and found 88
loaded constants. The only change in its output is the compact periods
module count from 59 to 60, following the added barycentric smoothness
declaration. Its final stdout SHA-256 is
`a5b961595d5083ed6f093db998906bae9a6d442ed57fd8a6cd00fd48eb2d61bc`.

The baseline rendered blueprints matched the prior receipt hashes on
all six first-edition and 22 second-edition artifacts. The rebuilt
blueprints were checked independently on six first-edition and 15
second-edition labels. All 21 chapter and graph statuses and the
corresponding PDF destinations matched. All 49 Lean source anchors
for the checked labels resolve. The triangle and tetrahedron results
are checked on second-edition PDF page 21, the conditional inverse on
page 22, and the projected observation on page 32. Compact relative
smoothing and period detection, the full weighted inverse, A1 and A2,
the sign of the given first-cap member, the pole-side exterior, the
actual enclosing ball and relative filling, and universal existence
retain their open marks. The three scoped E54 applications are checked,
with universal entry, recognition of every entered type and the
nonflat same-type attainment step open in Lean.
[First blueprint chapter](../../blueprint/src/edition_seven_entry_and_marked_recognition.tex) ·
[Second blueprint pole-space chapter](../../blueprint-2/src/pole_space.tex) ·
[Second blueprint signed estimates](../../blueprint-2/src/signed_estimates.tex)
