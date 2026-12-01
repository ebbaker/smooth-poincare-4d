# Independent replay of the compact degree-two and first-cap applications

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. The starting working tree at
`31ec30b9b93e4963db1010ce09ed86c673137164` contained the accepted punctured
degree-one and retained-mode additions. The lead selected GPT-6.2
Astra/ultra. The independent bounded E replay was routed to GPT-6.2
Sol/ultra. Exact serving settings were unavailable. Lean `v4.35.0-rc3`,
mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, and
DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`.
[Previous independent replay](PUNCTURE_RETAINED_ANGULAR_REPLAY_20261130.md) ·
[Starting two-edition handoff](../continuation-notes/WHOLE_FORMALIZATION_AFTER_PUNCTURED_DEGREE_ONE_20261130.md)

The manifest SHA-256 is
`839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239`.
The first and second master manuscript SHA-256 values are
`f9565d8e5a439f355521513cf78d55670b20e65850eb661e60bea1379737374e` and
`5f84754c179041f64cfdd71da66e3248b8a8a19dc6283f1ca35f04f489c69bba`.
The scientific A1 and B08 trial hashes are
`db13563024da1a55899c724c3ba0034e9b98beda2549afa4a5cdfe455ec0accd` and
`dc1c39a9bd5575130585431fec23be03ff3d52c1d90044b8fd5f320c5c39b9c1`.
[Scientific A1 §2](../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility) ·
[Original B08 trial](../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md)

## The compact degree-two comparison

The continuous singular-homology object uses real coefficients in the
pinned category of abelian groups, represented by `ULift ℝ`. The pinned
singular sphere theorem computes positive-degree homology using the two
contractible pole complements and Mayer–Vietoris. With degree $2$ and
sphere dimension $4$, topological homotopy invariance gives zero homology
on the original compact carrier. In the integral singular chain complex,
exactness at degree two and injectivity of the divisible real target
extend any real-valued two-cocycle to a one-cochain primitive.
The smooth chain subcomplex retains the same singular simplices that
admit smooth extensions to neighborhoods of their closed barycentric
simplices. The affine simplex maps preserve this extension property.
Its map to ordinary singular chains forgets the smooth extension.
The simplex integration uses the actual derivative within the reduced
barycentric simplex, oriented by vertices $1,\ldots,k$ in order. The
integrability proof covers this definition and the chain integral scales
each simplex integral by its real chain coefficient. The local
simplex-to-chain Stokes implication uses the alternating singular
boundary.
[Smooth subcomplex and periods](../../SmoothPoincare/MasterTwo/CompactDegreeTwoPeriods.lean)

For a closed two-form, the supplied degree-two Stokes identity makes
integration vanish on boundaries and hence factor through smooth
homology. The supplied injectivity on degree-two homology and the
continuous vanishing force this homology period to be zero. Supplied
period detection then produces an actual smooth one-form primitive on
the compact manifold, giving vanishing in the original smooth de Rham
cochain complex. The interface still requires the two simplex Stokes
identities for the defined integral, smooth-to-continuous homology
injectivity, and detection of exactness by the periods. This replay
keeps the distinction between the continuous homology theorem and the
conditional smooth comparison. [Degree-two period interface](../../SmoothPoincare/MasterTwo/CompactDegreeTwoPeriods.lean)

The coordinate-box Stokes formula uses the actual $C^1$ exterior
derivative. For an actual smooth globally parametrized manifold cube,
pullback commutes with the exterior derivative and gives the same
formula. The independent three-dimensional applications check upper
minus lower on each coordinate direction with successive signs
$(+,-,+)$, for the coordinate two-form and for the pullback of a smooth
two-form in the original manifold. This supplies a local calculation
toward the simplicial Stokes interface. [Local Stokes](../../SmoothPoincare/MasterTwo/CompactPeriodStokes.lean)

The independent inverse application tests existence and uniqueness of
the preimage of an arbitrary target in the original real completion
at $\delta=-1$. The physical target and complementary adjoint weights
are both $-2$ and satisfy $r^{-4}(r^2r^2)=1$ for $r>0$. The same marked
normal-end inverse uses both the proved puncture degree-one supplier
and the compact period comparison. Its separate premises are the
compact geometric comparison, single-weight Fredholmness and persistence
of both represented null spaces on the full closed segment to $-3/2$.
The full weighted inverse, A1 and A2 remain open in Lean.
[Marked inverse](../../SmoothPoincare/MasterTwo/CompactDegreeTwoInverse.lean) ·
[Physical weights](../../SmoothPoincare/MasterTwo/WeightedEndDomains.lean)

## Measurement of the original coupled first-cap response

Fix the oriented Riemannian minus Miller–Schupp specimen, original north
pole, original metric and the unit negative-chiral pole coefficient
$u_1$. Keep the original $Lu_1=d(A+b_0)$, where $b_0$ is the B08
weighted correction. On the disk-first cap $A=0$, so the measured
scalar is $f=\langle db_0,(dx\wedge dy+\sigma)/\sqrt2\rangle_h$.
The tangential two-plane measurement gives $f/\sqrt2$ on both closed
faces and agrees at their corner. The full fibre period is zero.
[Physical first-cap measurement](../03_signed_estimates_and_profile/notes/PROPER_PATCH_TRACE_20261130.md) ·
[Retained-degree calculation](../03_signed_estimates_and_profile/notes/RETAINED_ANGULAR_ENCLOSURE_20261130.md)

Use a proposed compactly supported correction $B$ to change only the
trial to $A+B$, with $Q_B=P_h^+d(A+B)$ and
$E_B=\|P_h^-d(A+B)\|_{L^2(X,h)}$. The exact difference of primitives is
$b_0-B$, with the original end decay. Its integrated signed square
vanishes by Stokes. The equal chiral energies give
$\|Lu_1-Q_B\|_{L^2(X,h)}=E_B$. A normalized averaging kernel recovers an
actual coefficient or retained readout of $f$ and can also be paired
with the trial scalar from $Q_B$. If its physical $L^2$ norm is bounded
by $C$, Cauchy–Schwarz gives a two-sided error $C E_B$. The observation
kernel and its normalization use the original disk and sphere measures.
[Exact signed comparison](../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md#a-finite-energy-comparison-on-the-actual-end)

For the retained response, the circular means use the positive modified
Bessel weight in the base disk of radius $1/8$ around each observation
point and each physical area-orthonormal spherical harmonic for degrees
1 through 319. The addition theorem and the same exact split of squared
weights after degree 20 give $51973504/3675<120^2$ after removing
$\pi^{-2}$. Thus the combined kernel norm is less than 40 by $\pi>3$.
Finite face nets need covering, signed sample errors and a modulus for
the same trial readout. The degree-$\ge320$ tail of the original field
still contributes strictly less than $1/256$ under the fixed B08 energy
bound. Both face limits at their common corner use the same retained
readout and the same charge for the tail.
[Circular means and mode tail](../03_signed_estimates_and_profile/notes/PROPER_PATCH_TRACE_20261130.md#finite-angular-modes-suffice-for-a-sharper-signed-measurement) ·
[Exact retained norm inputs](../03_signed_estimates_and_profile/notes/RETAINED_ANGULAR_ENCLOSURE_20261130.md#what-the-current-measurements-imply)

The independent face-net fixture specializes the kernel norm to 40 and
the residual bound to $1/10240$. Each face uses covering radius $1/4096$,
sample error $1/4096$ and observation modulus 1. The derived trial floors
are $1/32$ on the disk face and $1/64$ on the angular face. After charging
the residual $1/256$ and the discarded modes $<1/256$, the conditional
conclusion is $f>1/128$ on the entire closure and at every corner point.
These numerical inputs test the public geometry and arithmetic of the
interface. [Measurement implications](../../SmoothPoincare/MasterTwo/FirstCapResidualMeasurement.lean)

For $B=0$ the original first-cap trial readouts are zero. The present
data leave the sign of the real correction on the two faces open. A
concrete changed trial still needs a certified physical residual, its
signed sample values and interpolation bounds on both faces, and an
adjusted floor exceeding the residual and discarded-mode allowances.
The mixed components at scalar zeros, the remaining compact core and
the overlap with the marked end require separate checks for this same
member. [Original trial measurements](../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md#signed-samples-and-the-residual)

One explicit local trial multiplies the degree-one primitive by
$1-H(4\tau-1)$ inside the first cap. The cutoff is identically one on
the observation supports and vanishes by $\tau=1/2$. The original step
has $|H'|\le2$, so the radial derivative is at most 8. Its exact
retained center $q=\sqrt2\exp(\sqrt2 x)(p_0\cdot n)$ satisfies $0<q<2$
on both closed faces and the corner, including by the exact face
extrema. The base radius factor is $\tau$ through $1/2$. The connection
has coefficient $j(\tau-1/4)j(1/2-\tau)$ between zero and one. Its
support has $|d\theta|\le4$, so the triangular coframe shear and its
inverse have operator norms at most 5, giving a factor at most 25 on
two-forms. Its determinant is one and the volume through $\tau=1/2$
is $\pi^2<16$. In the product norm the primitive and derivative are
bounded by $9/2$ and 6, using their explicit degree-one formulas and
$\exp(\sqrt2/2)<3$. The product rule gives $|dB|<8(9/2)+6=42<50$
in the product norm. The $L^2$ chiral defect is therefore below 5000
in the physical metric, using the conformal invariance of this norm.
[Original cap metric](../../../papers/investigations-1/07_positive_subcritical_entry/notes/MARKED_CONNECTION_ASSEMBLY.md#one-whole-smooth-trial) ·
[Step derivative](../../../papers/investigations-2/08_last_circle_proof/01_named_spheres_and_variants/notes/E96_LATITUDE_CUTOFF.md#actual-smooth-profile-and-support) ·
[Exact local primitive](../03_signed_estimates_and_profile/notes/CURVED_PILOT_PROPAGATION_20261130.md#zero-period-and-the-remaining-two-components)

Disjoint supports give $E_B^2=E^2+\|P_h^-dB\|_2^2$, with the original
ledger $191<E^2<2\cdot10^{18}+1$. Hence $520<40E_B$ and
$E_B<1{,}415{,}000{,}000$. Both faces and the corner have a signed-centred
retained interval $q\pm56{,}600{,}000{,}000$ containing zero. This exact
local trial gives an analytic value at every center, with zero
interpolation or quadrature allowances in that numerical interval. The
discarded degrees still have magnitude $<1/256$ on the same sets.
[Measurement and trial evidence](../03_signed_estimates_and_profile/notes/FIRST_CAP_RESIDUAL_MEASUREMENT_20261130.md#test-on-the-available-data)

A compact correction supported wholly in the product region where
$A=0$ is a scoped obstruction for this residual test. On the observation
domain its positive-chiral part is the only trial contribution. Compact
Stokes bounds the signed sample by its own negative-chiral energy times
the kernel norm. Its support is disjoint from the original trial defect,
so the total residual controls that negative-chiral energy. For either
sign the adjusted sample is at most zero before the tail charge. This
excludes localization of the trial entirely to the zero-trial first cap
for this test. [Scoped comparison](../../SmoothPoincare/MasterTwo/FirstCapResidualMeasurement.lean)

For a general compact trial the old and added negative defects can
overlap. Write their physical pairing as $J$. The square is
$E_B^2=E^2+\|P_h^-dB\|_2^2+2J$. A signed lower readout surviving the
global residual charge requires $E_B<\|P_h^-dB\|_2$, because on the
observation cap $A=0$ and the positive and negative chiral norms of
$dB$ agree by compact Stokes. Therefore $J<-E^2/2<-191/2$. This
necessary bound concerns the one original residual and a specific
trial. A trial satisfying the pairing bound still needs the measured
signed face floors. [Checked coupling](../../SmoothPoincare/MasterTwo/FirstCapResidualMeasurement.lean)

## E54 widened switch

The published `fractions.Fraction` script reproduced the minimum over all
64 closed cells in cell zero, strictly between 117 and 118. The decimal
diagnostic is `117.77089016817209`. The strip $[41/600,43/600]$ in $s$
has physical width $1/300$. The two measured bands, contrast estimate,
signature-zero closures and specified Weyl-flat complements give the
strict lower bound $(36504/3125)\pi^2>8\pi^2$ on each closed chiral
cost on this width-$1/15$ long-cuff metric. The closed conformal-Laplacian
sign on the tested metric and positive subcritical entry on every smooth
type remain open. [Exact switch replay](../../investigations/reviews/E54_SWITCH_READBACK.md)

## E54 relative attachment

The HMP client transports the two complete attaching tubes and the framed
reverse meridian under the supported shrink. It tests both stationary
collar ends, the representative in the old strict annulus and the
transverse disk-axis intersection, together with the inverse track and
handle adjunction. Recognition on every entered type still needs the
actual upper $D^*=\gamma o_D\tau$ comparison in the filled carrier, its
belt intersection, both relative cancellations on the prescribed rounded
collars and protected strip, and agreement with the marked closing.
[Independent HMP client](../../investigations/reviews/E54_HMP_READBACK.md)

## E54 measured Euclidean cap

At $r=2,b=3$ the native radius-four transition supplies both physical
volume pushforwards, the original radial-first curvature slots and the
arclength endpoint slopes. In the normalization $8\pi^2\chi$, the cap
and the whole standard capped sphere both have Euler integral $16\pi^2$.
On a nonflat original type the connected core and simultaneous buffers,
differentiated physical shell bounds, capped topology and the marked
positive exterior return still need their own realization.
[Independent cap client](../../investigations/reviews/E54_CAP_READBACK.md)

## Remaining geometric obligations

Enclosing positivity concerns all invariant probabilities in physical time
on the original fixed frontier. Recognition through the ball also needs a
parametrization of its actual compact inside and identification of the
pole-side exterior. Relative filling must match the prescribed collar
and agree on the entire original exterior. Universal existence asks for
admissible data on each smooth type. On the specified B46 boundary the
positive crossing layer and negative complementary suspended mean coexist.
A recurrent crossing witness with negative action is a separate question.
[Enclosing owner](../02_zero_circles_and_enclosing_spheres/research-progress/REGISTER.md) ·
[B46 scientific scope](../../../papers/investigations-2/08_last_circle_proof/research-progress/REGISTER.md#b46--exchange-through-the-limiting-scalar-height-30-november) ·
[Boundary action owner](../06_boundary_action_and_deformation/research-progress/REGISTER.md)

For marked currents the complete-shell measurement or both exterior channels
after carrier subtraction must address one original remainder with all
multiplicities. [Marked current owner](../04_marked_currents_and_incidence/research-progress/REGISTER.md)

On the original signed #75 postband chart, the incoming transported
$U_2$-disk still gives counts $(2,2,2,1,0)$ against
$(U_0,U_1,m,\gamma_u,\gamma_\ell)$. The new cyclic-cover replay gives
Laurent linking coefficients $(-1,0,1)$ on three consecutive sheets.
The scientific support-width bound is $p+q$ for geometric counts
$2p$ against $U_1$ and $2q$ against the trefoil. The width two forces
at least four trefoil intersections on every spanning disk of $U_2$
clearing $U_1$ in the same chart. The separate graph controls have
counts $(2,0,6,3,0)$, $(2,0,18,5,0)$ and $(0,0,6,3,2)$ and signed
upper sum $-1$. The obstruction is a working scientific proof with an
independent replay. Its formal proof and the marked clearance, survivor
and closing comparisons remain open. [Signed surface owner](../05_signed_surfaces_and_fillings/research-progress/REGISTER.md) ·
[Lower-strip return](../../../papers/investigations-2/09_embedded_surface_disproof/research-progress/handoffs/RETURN_SSR_E03_LOWER_STRIP_20261130.md) ·
[Dot clearance and cyclic-cover return](../../../papers/investigations-2/09_embedded_surface_disproof/research-progress/handoffs/RETURN_SSR_E03_DOT_BIGON_20261130.md) ·
[Requested formal statement](../../../papers/investigations-2/09_embedded_surface_disproof/research-progress/handoffs/TO_FORMALIZATION_SSR_DOT_COVER_20261130.md)

## Public Lean verification

The pinned default build passed all 12,528 jobs. From `formalization/`,
`lake env lean -j1` re-elaborated the eleven prior clients against the
rebuilt umbrella. Each exited zero and reproduced its earlier stdout
byte for byte. The E54 public fixture covers 69 declaration pairs and
the separate kernel fixture checks 287 loaded constants in seven files.
The HMP and cap application clients preserve their six and eight
applications respectively.
[Build log](../numerics/COMPACT_TWO_LAKE_BUILD_20261130.txt) ·
[First ten prior outputs](PUNCTURE_RETAINED_ANGULAR_REPLAY_20261130.md#final-public-replay) ·
[Eleventh prior output](../numerics/PUNCTURE_RETAINED_ANGULAR_REPLAY_20261130.txt)

The full public checker for the 46 new symbols and the separate kernel
checker for 87 loaded constants also exited zero in the independent
rerun. `cmp` confirmed exact agreement with both recorded outputs. The
kernel checker reports 103 additional compiler-only private names
without a loaded kernel declaration.
[Public checker](../numerics/PUBLIC_COMPACT_TWO_AUDIT_20261130.lean) ·
[Kernel checker](../numerics/KERNEL_COMPACT_TWO_AUDIT_20261130.lean)

The independent client imports `SmoothPoincare` alone.
`lake env lean -j1 investigations-2/reviews/COMPACT_TWO_FIRST_CAP_REPLAY_20261130.lean`
exited zero without warnings. It reports 23 public types and 36 axiom
sets. Each set contains exactly `propext`, `Classical.choice` and
`Quot.sound`. The staged check required simplifying both sides of the
explicit coordinate-face signs, fixing the pullback source model and
finishing the composition with zero after unfolding the singular
homology target. The final client verifies the original completed
inverse and the measurement implications with their written or supplied
geometric data. [Independent Lean client](COMPACT_TWO_FIRST_CAP_REPLAY_20261130.lean) ·
[Complete final stdout](../numerics/COMPACT_TWO_FIRST_CAP_REPLAY_20261130.txt)

| Source or verification output | SHA-256 |
| --- | --- |
| [Public umbrella](../../SmoothPoincare.lean) | `0efa5069bb2b247796b5cf8935b6771dcbde06ed25c9e2e4bd6527b23dbdd485` |
| [Compact sphere homology](../../SmoothPoincare/MasterTwo/CompactSphereHomology.lean) | `e1d34517c55382e6b95ed02311cf2aa2b1146d6b445cb541e349a4a0a9733c6e` |
| [Compact periods](../../SmoothPoincare/MasterTwo/CompactDegreeTwoPeriods.lean) | `d683dfd72dbec19917e0cf3bd06a7492259f881b3ec9b417998dd61c494c87c2` |
| [Marked inverse](../../SmoothPoincare/MasterTwo/CompactDegreeTwoInverse.lean) | `8b411907ce263b562156752e853f439b60387387053f4e48859391dd8f5d49ef` |
| [Box Stokes](../../SmoothPoincare/MasterTwo/CompactPeriodStokes.lean) | `8e25776f6beb53c2a8014874f58416dc447c9e6e655d2f7af81a1e32f3c4777c` |
| [First-cap volume measurement](../../SmoothPoincare/MasterTwo/FirstCapResidualMeasurement.lean) | `8693472cceab8d3bd8d9f85d430cf7ce71b2e39112c97aebf03bf9cb855e3a67` |
| [Independent client](COMPACT_TWO_FIRST_CAP_REPLAY_20261130.lean) | `f33228a9a773e3418a41175169991c92296681e698c461b805c254ed9264fcc6` |
| [Complete stdout](../numerics/COMPACT_TWO_FIRST_CAP_REPLAY_20261130.txt) | `19c2c1c5da9947e705e6450644ecb86f4fd86b7b506ab7436d7d67daad42ab0e` |
| [Full public output](../numerics/PUBLIC_COMPACT_TWO_AUDIT_20261130.txt) | `e5eb8b56717dbc5a94f0b02fb0349f94d2af03167365b9ac0a90a5478890890e` |
| [Full kernel output](../numerics/KERNEL_COMPACT_TWO_AUDIT_20261130.txt) | `bc2e767844fa69d097c21af1406da0f7b13b0e3c13d50d4415a549bfc4239c88` |

## Final rendered blueprints

All 30 scoped checks matched TeX statement and proof marks, HTML
checkmarks, graph attributes, Lean source-line anchors and named PDF
destinations. The first-edition E54 propositions 20.18–20.20 have both
marks. Universal entry 20.21, recognition of every entered type 20.22
and originally marked Bour attainment 18.7 are open.
[First-edition chapter](../../blueprint/src/edition_seven_entry_and_marked_recognition.tex) ·
[Bour attainment](../../blueprint/src/edition_five_bour_attainment.tex)

The second edition marks compact continuous degree two, box Stokes,
the conditional smooth period comparison and its inverse application
as lemmas 1.83–1.86. The remaining smooth comparison is open problem
1.87. The complete weighted inverse, A1 and A2 remain open at 1.88,
1.89 and 1.92. The measurement and face-margin lemmas 3.16–3.17 have
both marks and link the numeric interval and signed-charge checks.
The actual first-cap signed floor remains open at 3.18. The fixed
boundary minimum, measured tube and supplied outward collar remain
checked. Their application to a suitable enclosing ball, the marked
inside parametrization, pole-side exterior, relative filling and
universal existence remain open.
[Second-edition compact route](../../blueprint-2/src/pole_space.tex) ·
[Second-edition measurement route](../../blueprint-2/src/signed_estimates.tex)
