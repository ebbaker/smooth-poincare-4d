# Independent coefficient and compact-core replay

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Reviewer serving model and effort unavailable.
Starting checkout `fa997b9bb68cafb27f677c09934a5c328163dd79` and the
working native chart and annular graph sources. The two master sources
have SHA-256 `f9565d8e5a439f355521513cf78d55670b20e65850eb661e60bea1379737374e`
and `c3a711382c41443eac808b2039d436ba9526364efec93a0c70b4725eab2cfa9e`.
Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. [Request](../research-progress/handoffs/COEFFICIENT_CORE_REPLAY_REQUEST_20261130.md) · [Public client](COEFFICIENT_CORE_REPLAY_20261130.lean)

## Original marked inverse

The orientation-reversing end chart puts the physical negative Hodge plane
in the ordinary positive Cartesian plane. With the original
$D=(d_h^*,\sqrt2P_h^-d)$ normalization, the frozen symbol on the rank-one
jet $w_{ij}=\xi_i a_j$ has rows $-\xi\cdot a$ and
$(b_{01}+b_{23},b_{02}-b_{13},b_{03}+b_{12})$, where
$b_{ij}=w_{ij}-w_{ji}$. For $\xi=(1,-2,3,-4)$ and $a=(2,3,5,7)$ these
are $(17,48,1,-4)$. The new client proves this on `markedFourRows`.
It also checks the graph constant, fixed cutoffs and absorption field of
the assembled original Euclidean inputs. At $\delta=-3/2$ both
null-space inclusions become reflexive. The client applies the inverse at
that weight with Fredholmness, the two smooth de Rham vanishings, the
signed normal germ and the remaining annular inputs supplied, and checks
the output agrees with `markedGaugeRealization` on the original
completions. [Signed rows](../../SmoothPoincare/MasterTwo/WeightedMarkedPencil.lean) · [Reduced inverse](../../SmoothPoincare/MasterTwo/AnnularFlatGraphInverse.lean) · [Scientific A1](../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md)

In the dilation $x=Ry$, the entries of the test column are composed with
the dilation. A physical derivative then contributes $R^{-1}$ relative
to the ordinary fixed-annulus derivative. The previous cylindrical formula
is for $rD$ with $r=R|y|$, so the drift table carries $|y|^{-1}$ when
expressed in terms of the ordinary derivative. The comparison is on
$1/2\le|y|\le4$, with support in its interior. The scalar row has 16
inverse-metric derivative terms with a minus sign and four drift terms
with a plus sign. Each chiral output has six frame coefficients multiplying
alternating pairs of ordinary derivatives, for 12 scalar jet terms.
With up to two ordered derivatives, the product rule gives at most four
terms per scalar jet term. If every coefficient derivative differs by at
most $\varepsilon$, each output derivative is bounded by
$80\varepsilon$ times the square root of the input jet energy through
the next order. There are at most $4(1+4+4^2)=84$ output entries.
Summing their squares, integrating, taking the square root and using
Minkowski gives the conservative constant $800$. Compact support of the
test in the open annulus permits the comparison on all of Euclidean
space, because the differentiated columns vanish off that support.
Smoothness of the coefficients on a neighborhood of the support is a
separate requirement, supplied sufficiently far along the actual marked
normal end. The independent client exercises the ordered word $(2,1)$
in the fourth output component, then applies the integrated
coefficient estimate for every $n=0,1,2$ on the original rescaled
annulus. The regularity radius is uniform in the tolerance, and the
coefficient-close radius can depend on it. The assembly sets
$\varepsilon=1/1600$ so that $800\varepsilon=1/2$ and enlarges the
floor to include both coefficient regularity and the supplied cutoff
floor. The midpoint client uses the further reduced inverse with
only the commutator and $H^3$ embedding estimates still supplied
on the annular side. Away from the midpoint, the original
closed-interval stability inputs remain; the one-weight Fredholm
input and the two de Rham vanishings remain at every weight of the
inverse. [Rescaled definition](../../SmoothPoincare/MasterTwo/WeightedRescaledInteriorEstimate.lean) · [Uniform coefficient limits](../../SmoothPoincare/MasterTwo/WeightedAnnularPerturbation.lean) · [Product estimate and inverse](../../SmoothPoincare/MasterTwo/AnnularCoefficientInverse.lean)

## E03 on a supplied marked member

The existing native client again applies the strict signed margin on a
closed chart domain, including an affine nonconstant closed self-dual
harmonic test and an orientation-reversing reflection. The physical squared
two-form norm in a positive conformal chart has factor $e^{-4\psi}$, while
volume has factor $e^{4\psi}$. Their product identifies measured shell
energies without changing the original puncture or member. The new client
applies the marked-end theorem to the same supplied $\omega_u$ throughout a
finite family of closed chart regions. Its explicit inputs are complete
coverage of the exact compact complement, target containment and a
strict positive projection margin on each region. [Native signed theorem](../../SmoothPoincare/MasterTwo/SignedMarkedNet.lean) · [Marked end](../../SmoothPoincare/MasterTwo/SignedPoleEnd.lean) · [Original signed proposition](../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex)

On the fixed oriented B04 pilot, the positively oriented Cayley chart of
the second cap carries the unit constant trial on the entire shell. Thus
the signed moments are exactly one. For its profile disk of radius
$\sinh a$ centered at height $\cosh a$, Euclidean volume is the integral of
$4\pi b^2\,d\xi\,db$. The mean squared height is
$\cosh^2 a+\sinh^2 a/4$. At $a=17/16$ the resulting volume is
strictly above 194, using the degree-nine positive Taylor terms for
$\sinh a$ and the degree-six terms for $\cosh a$. At the actual outer
mark, both outward boundaries have the positive time–sphere orientation,
so Stokes compares the signed flux directly with that of the restored
cradle. Its absolute bound is less than 3. Hence the physical
negative residual of the B08 trial satisfies $E^2>191$. At
$\ell=1/50$ even $1-c_0E<-20000$. The independent numerical
diagnostics reproduce shell norm $8.975653047$, net cost
$0.000129113899167$, and margin upper bound $-24099.012224387$.
The all-radius exclusion uses the same frozen outer trace and retained
exterior differential. On the 44,800 disjoint balls, a hypothesized
positive margin puts more than $E^2$ of positive energy on each one.
The outer flux would then exceed $44799E^2>4.4799$, contradicting the
same bound. These comparisons leave the actual signed trace of
$Lu_1$ undetermined. [Owner calculation](../03_signed_estimates_and_profile/notes/COMPACT_CORE_TRIAL_20261130.md) · [Oriented flux](../../../papers/master-2/reviews/E25_CAP_FLUX_20261129.md) · [All-radii replay](../../../papers/master-2/reviews/E27_ALL_RADII_REPLAY_20261129.md)

This same pilot contains a flat-disk times unit round two-sphere
region at $\tau<1/4$ in the first cap. There the cutoff connection
vanishes and $a_1(\tau)=\tau$. The flat two-plane has sectional
curvature and both diagonal Ricci values zero, while the scalar
curvature is two. Thus its Weyl entry is $2/6=1/3$ in the
positive sectional convention. That open region lies outside the
original pole chart and hence belongs to its complementary core.
No conformally Euclidean domain on this conformal class can include
one of these points. A proof on the full core would need estimates
valid on the non-conformally-flat loci, as well as certified overlap
of the signed margins. [Original cap metric](../../../papers/investigations-1/07_positive_subcritical_entry/notes/MARKED_CONNECTION_ASSEMBLY.md) · [Marked pole atlas](../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md)

The exact round control uses positive half-scale stereographic
coordinates $Z$ and keeps the round geodesic normal marking. The
radial conversion is $\rho=2\arctan(1/(2|Z|))$, with
$Z=[\rho\cot(\rho/2)/2]R y/|y|^2$ near the pole. Its prefactor is
$1+O(\rho^2)$, and the differential has the corresponding
$O(1)$ correction to the inverse-square scale. Pullback in both
alternating slots gives the negative residue $R^*\gamma$ and an
$O(\rho^{-2})$ remainder. The cutoff gauge agrees with $\rho^{-4}g$
near the pole and gives a Euclidean core and shell. The global trial
$A=\tfrac12\iota_Z\gamma$ has $dA=\gamma$ and correction zero.
With $\Omega=B_1$, $S=\{1/2<|Z|<3/2\}$ and $\ell=1/4$,
its residual is zero and each moment is one. Rounding each of the
four coordinates to the mesh $1/2048$ incurs vector error at most
$1/2048$. Normalization adds at most that error and gives the stated
$1/1024$ net. The shell energy $5\pi^2/2$ makes the signed
margin exactly $1-\sqrt3/4>1/2$. The core closure and the end
$|Z|>1$ exhaust the domain of this one member. The physical round
instantiation is a mathematical calculation. The Lean specialization
uses a finite subcover of the concrete Euclidean unit frontier and
checks each unit moment and the signed bound on the full closure.
The client also applies the cap bracket to the squared residual
bound $E^2>191$. The Fourier angular bound and continuum certificate
for Profile A are separate. [Owner control](../03_signed_estimates_and_profile/notes/COMPACT_CORE_TRIAL_20261130.md) · [Exact Lean specializations](../../SmoothPoincare/MasterTwo/SignedCoreTrial.lean) · [Profile A](../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex)

Fixed-boundary action requires strict positivity for every invariant
probability of the specified characteristic flow. A ball on the inside
requires a parametrization of its actual compact side. Relative filling
requires the prescribed collar and the original form over the entire
exterior. The conditional E03 result supplies nonvanishing if its
same-member inputs are verified. Universal existence on every smooth
homotopy four-sphere still requires a suitable class, pole and member on
each such sphere. [Boundary and filling blueprint](../../blueprint-2/src/zero_circles.tex) · [Universal question](../../blueprint-2/src/content.tex)

## First edition

The public and kernel fixtures reran all 69 public type and axiom checks
and all 287 kernel declarations. Six HMP application checks and eight
physical cap checks also reproduced their recorded output. The first
edition has three distinct scopes. [E54 verification](../../investigations/research-progress/handoffs/ED07_E54_VERIFICATION_20261127.md)

- The original positive subcritical entry requires $Y([g])>0$ and
  common Hilbert–Schmidt chiral cost less than $8\pi^2$. The exact
  64-cell rational replay for the width-$1/15$ long-cuff switch places
  the contrast floor strictly between 117 and 118. Both complete
  closed costs exceed $(36504/3125)\pi^2$. This excludes that metric
  for every conformal-Laplacian scalar sign. An entering trial on each
  smooth type remains required. The new Lean client specializes the
  formal floor at the strip midpoint $s=7/100$, where the normalized
  coordinate equals $7/40$. [Entry readback](../../investigations/reviews/E54_SWITCH_READBACK.md)
- The full marked tube and meridian transport through the HMP shrink,
  inverse and handle adjunction. The upper $D^*$ comparison and actual
  cancellation still require the filled relative carrier, protected strip
  and closing. [Relative trace](../../investigations/09_morse_heights_and_handle_recognition/notes/E54_RELATIVE_TRACE.md)
- In the marked Euclidean example the cap and entire capped sphere
  each have Euler integral $16\pi^2$. Nonflat fixed-type attainment
  needs an embedding of the connected core and all buffers into the
  original carrier, differentiated physical shell control, capped
  topology and the positive marked return. [Physical Euler calculation](../../investigations/13_bour_marked_limits_and_attainment/notes/E54_PHYSICAL_EULER.md)
