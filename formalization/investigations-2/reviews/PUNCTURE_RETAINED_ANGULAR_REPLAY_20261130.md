# Independent replay of the punctured inverse and retained angular enclosure

30 November 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Starting checkout
`31ec30b9b93e4963db1010ce09ed86c673137164`. The lead selected GPT-6.2
Astra/ultra and the bounded E review was routed to GPT-6.2 Sol/ultra.
Actual serving settings were unavailable. Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The manifest SHA-256 is
`839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239`.
The first master manuscript SHA-256 is
`f9565d8e5a439f355521513cf78d55670b20e65850eb661e60bea1379737374e`
and the second master manuscript SHA-256 is
`5f84754c179041f64cfdd71da66e3248b8a8a19dc6283f1ca35f04f489c69bba`.
[Independent Lean client](PUNCTURE_RETAINED_ANGULAR_REPLAY_20261130.lean) ·
[Preceding replay](ANNULAR_H3_TRACE_REPLAY_20261130.md) ·
[Formalization workflow](../../FORMALIZATION_SETUP_WORKFLOW.md)

## The original puncture and completed inverse at weight −1

The input is a Hausdorff smooth four-manifold with boundaryless model and
a topological homotopy equivalence of its carrier to the unit sphere in
Euclidean five-space. On an arbitrary marked point's chart choose a
closed coordinate disk centered there. The pinned general-position
theorem gives simple connectivity of the disk complement, and the
radial deformation gives a homotopy equivalence of that complement with
the actual puncture. The pinned global Poincaré lemma applies to the
resulting simply connected smooth manifold. It lifts the identity map
to the covering of germs of local real potentials for a closed one-form.
The induced global potential is smooth with that one-form as its
exterior derivative. Interpreting the potential as a smooth zero-form
gives exactness of the pinned de Rham cochain complex at degree one.
The independent client extracts a smooth potential through this
cohomology object. It also instantiates the supplier with the first
edition's `OrientedHomotopyFourSphere.homotopySphere` at an arbitrary
marked point of that same carrier. [Puncture topology](../../SmoothPoincare/MasterTwo/PuncturedPoleTopology.lean) ·
[Pinned smooth-cochain comparison](../../SmoothPoincare/MasterTwo/PuncturedDegreeOnePrimitive.lean) ·
[First-edition carrier](../../SmoothPoincare/Variational/RecognitionFromAttainment.lean)

For $\delta=-1$ the physical target weight $\delta-1$ and complementary
adjoint weight $-3-\delta$ both equal $-2$. The client checks the
cylindrical-density cancellation $r^{-4}(r^2r^2)=1$ for $r>0$. With the
given positively oriented orthonormal normal marking, it constructs a
continuous linear left and right inverse of `markedGaugeRealization` on
its original real completions. The theorem keeps the chosen-weight
Fredholm implication, the two represented null-space inclusions along
the entire closed comparison segment to $-3/2$, and the compact
$H^2_{\mathrm{dR}}(M;\mathbb R)=0$ as premises. The topology discharges the
punctured degree-one input. An unconditional weighted inverse in Lean,
A1 construction and exhaustion, and global A2 have further inputs.
[Applied inverse](../../SmoothPoincare/MasterTwo/PuncturedPoleInverse.lean) ·
[Physical weight and pairing](../../SmoothPoincare/MasterTwo/WeightedEndDomains.lean) ·
[Written A1, §2](../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility)

## One signed reconstruction on the two closed faces

Keep the original oriented Riemannian minus Miller–Schupp pilot, north
pole, metric, and residue $u_1$. In the disk-first product of the first
cap the B08 trial vanishes and the actual response is $Lu_1=db_0$ from
its original globally weighted correction. For the unit parallel
self-dual $J=(dx\wedge dy+\sigma)/\sqrt2$, the scalar
$f=\langle db_0,J\rangle$ is harmonic for the product div-grad Laplacian
and has zero physical mean on each full fibre. The disk-face sphere
plane and angular-face disk plane both read $f/\sqrt2$, including their
common corner. The retained angular expansion includes degrees 1 through
319 in the real sphere harmonics normalized for area $4\pi$. The
association of the Lean modal inputs with this physical field uses the
written product and spectral calculations.
[Physical trace and tail](../03_signed_estimates_and_profile/notes/PROPER_PATCH_TRACE_20261130.md) ·
[Original trial](../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md)

If an actual and a reconstructed coefficient solve $\Delta u=\lambda u$
on the base disk of radius $b=1/8$, their difference satisfies the same
equation. For a full-rim error $e\ge0$, the function
$w(x)=e(4+\lambda|x|^2)/(4+\lambda b^2)$ satisfies
$(\Delta-\lambda)w=-e\lambda^2|x|^2/(4+\lambda b^2)\le0$. The
comparison for both signs of the difference gives $|g-q|\le w$.
The independent degree-one application computes its exact center factor
$128/129$. Summing with each $|Y_{lm}|$ gives the pointwise angular error.
At the shared corner the base is on the rim and each factor is one,
so the error is exactly $\sum e_{lm}|Y_{lm}|$ there. The same reconstruction
and angular weights apply on the two faces. [Checked comparison](../../SmoothPoincare/MasterTwo/RetainedAngularEnclosure.lean)

The finite-net application treats measurement, fit and interpolation as
three inputs to a single full-rim error. With sample error $1/1024$,
fit error $1/2048$, net radius $1/4096$ and difference Lipschitz constant
2, the bound is $1/512$. These are supplied data for the Lean application.
An independent exact rational sum using the constant Bessel bound for
$1\le l\le20$ and the quadratic bound for $21\le l\le319$ gives
\[
  7040+3145728(21^{-2}-320^{-2})=51973504/3675<120^2.
\]
With $\pi>3$ and $E\le1.5\cdot10^9$ the absolute retained trace is less
than $6\cdot10^{10}$. The separate rational upper bound for the discarded
trace using $\sqrt{33}<6$ and $\pi>3$ is approximately $0.003734949545$,
strictly below $1/256$. Both are symmetric estimates.
[The client](PUNCTURE_RETAINED_ANGULAR_REPLAY_20261130.lean) also applies
the finite-energy theorem to an array with unit mode and unit energy in
degree one and zero entries elsewhere.
[Retained magnitude and finite-net comparison](../../SmoothPoincare/MasterTwo/RetainedAngularEnclosure.lean) ·
[Discarded angular degrees](../../SmoothPoincare/MasterTwo/ProperPatchTailBudget.lean)

The closure application supplies a retained lower margin $1/64$ on the
closed disk face and $1/128$ on the closed angular face after the
pointwise coefficient budgets. With the degree-$\ge320$ tail budget
and $E\le 1.5\cdot10^9$, the scalar then exceeds $1/256$ on the entire
closure and at every point of the corner. The sample margins are
application premises. The actual low-mode response still needs a signed
reconstruction on the full base rim and verified bounds after errors on
both closed faces. The first-cap zero trial and residual energy alone
leave the sign undetermined. Mixed components at scalar zeros, the
remaining core and the marked-end overlap require their own checks for
this member. [Tail inequality](../../SmoothPoincare/MasterTwo/ProperPatchTailBudget.lean) ·
[Application fixture](PUNCTURE_RETAINED_ANGULAR_REPLAY_20261130.lean)

## First-edition E54 applications

- **Widened switch.** The published `fractions.Fraction` script checked
  all 64 closed cells. Cell zero gives the minimum, strictly between
  117 and 118. Its decimal diagnostic is `117.77089016817209`. The
  physical strip $[41/600,43/600]$ in $s$ has width $1/300$. The two
  measured bands, four-section Weyl estimate, signature-zero closings
  and specified Weyl-flat complements give a strict lower bound
  $(36504/3125)\pi^2$ for each closed chirality of this exact
  width-$1/15$ metric. Both exceed $8\pi^2$. The conformal Laplacian
  sign for this trial and universal positive subcritical entry remain
  open. [Exact switch calculation](../../investigations/reviews/E54_SWITCH_READBACK.md)
- **HMP attachment.** The six applications transport the complete two
  attaching tubes and the framed reverse meridian, through both
  stationary buffers and the handle adjunction, with inverse coordinates.
  The strict old annulus and the transverse disk-axis intersection are
  retained. For recognition on every entered type one still needs the
  actual $D^*=\gamma o_D\tau$ comparison in the filled upper carrier,
  its belt intersection, both relative cancellations with rounded
  collars and protected strip, and the marked closing agreement.
  [Independent HMP applications](../../investigations/reviews/E54_HMP_READBACK.md)
- **Measured cap.** The eight applications specialize to $r=2,b=3$ and
  check the original curvature and physical volume of the native
  radius-four transition, including the arclength and radial
  pushforwards. In the normalization $8\pi^2\chi$, the cap and the whole
  standard capped sphere each have integral $16\pi^2$. Application to
  a nonflat original type needs a simultaneous connected core and buffer
  embedding, differentiated physical shell and retained-integral bounds,
  topology and the marked positive exterior return.
  [Independent physical cap](../../investigations/reviews/E54_CAP_READBACK.md)

## Other second-edition obligations

Fixed-boundary positivity still concerns all invariant probabilities in
physical time on the original frontier. Recognizing the original sphere
via that frontier separately requires parametrizing its actual compact
inside and identifying the pole-side exterior. Relative filling requires
the prescribed collar and agreement on the whole original exterior.
Universal existence asks for admissible enclosing data on each smooth
type. The current measured tube lemma takes complete complementary
coverage. On the specified B46 boundary positive crossing-layer action
and a negative complementary suspended mean coexist, so the recurrent
crossing witness remains a separate measurement.
[Enclosing frontier owner](../02_zero_circles_and_enclosing_spheres/research-progress/REGISTER.md) ·
[Boundary action owner](../06_boundary_action_and_deformation/research-progress/REGISTER.md)

For marked currents the complete-shell test, or both exterior channels
after carrier subtraction, must concern one original remainder with
all multiplicities. For signed surfaces the lower-strip return on #75
constructs one joint placement with geometric counts $(2,2,2,1,0)$
against the same transported $U_2$-disk. The two surviving dots each
retain two intersections. The marked clearance, survivor and closing
replay remain open. [Marked current owner](../04_marked_currents_and_incidence/research-progress/REGISTER.md) ·
[Signed surface owner](../05_signed_surfaces_and_fillings/research-progress/REGISTER.md) ·
[Lower-strip return](../../../papers/investigations-2/09_embedded_surface_disproof/research-progress/handoffs/RETURN_SSR_E03_LOWER_STRIP_20261130.md)

## Final blueprint marks

The 23 scoped node checks matched TeX statement and proof marks,
HTML checkmarks, graph attributes, linked Lean source-line anchors and
PDF named destinations in the two rendered blueprints. Edition 07
propositions 20.18–20.20 have both marks. Universal entry 20.21,
recognition of every entered type 20.22 and Bour attainment 18.7 have
neither mark.
[First-edition E54 chapter](../../blueprint/src/edition_seven_entry_and_marked_recognition.tex) ·
[First-edition attainment](../../blueprint/src/edition_five_bour_attainment.tex)

The second edition's new lemmas for punctured degree one (1.81), the
conditional original-type inverse (1.82), the retained energy bound
(3.14) and the signed rim implication (3.15) have both marks. The given
first-cap sign (3.16), full weighted inverse (1.83), A1 (1.84) and A2
(1.87) remain open. The fixed-boundary least-action, measured-tube and
supplied outward-collar lemmas carry both marks. The enclosing-action
test, pole-side exterior, recognition using a separately parametrized
inside, relative filling and universal existence remain open.
[Second-edition pole chapter](../../blueprint-2/src/pole_space.tex) ·
[Second-edition trace chapter](../../blueprint-2/src/signed_estimates.tex)

## Final public replay

The final default build completed 12,523 jobs. From `formalization/`,
`lake env lean -j1` ran all ten existing fixtures against the rebuilt
umbrella. Each exited zero and produced the previously recorded stdout
byte for byte. The E54 pair covers 69 type and axiom pairs and the 287
loaded kernel declarations in the seven E54 modules. The inherited
second-edition fixtures retain the given-member comparison, the ordered
coefficient product, all actual cutoffs, the round core margin, the
product period and trace budgets, and the physical annular application.
[First eight recorded fixture hashes](../research-progress/handoffs/FIXED_CUTOFF_PILOT_REPLAY_RETURN_20261130.md#first-edition-e54-and-earlier-second-edition-applications) ·
[Ninth recorded fixture hash](../research-progress/handoffs/FIXED_CUTOFF_PILOT_REPLAY_RETURN_20261130.md#candidate-source-identity) ·
[Tenth recorded fixture hash](ANNULAR_H3_TRACE_REPLAY_20261130.md#candidate-identity-and-public-replay)

`lake env lean -j1 investigations-2/reviews/PUNCTURE_RETAINED_ANGULAR_REPLAY_20261130.lean`
exited zero without warnings. The new client imports `SmoothPoincare`
alone and records 11 public type probes and 19 transitive axiom reports.
Every axiom set contains exactly `propext`, `Classical.choice` and
`Quot.sound`. The staged fixture needed a parser-safe name in the
corner calculation and an explicit nonnegativity split and exact
degree-one weight rewrite for the synthetic energy array.
[Complete final stdout](../numerics/PUNCTURE_RETAINED_ANGULAR_REPLAY_20261130.txt)

| Input or replay artifact | SHA-256 |
| --- | --- |
| [Public umbrella](../../SmoothPoincare.lean) | `8773e975d1a9eb6ec0edc24fd874e7783b897ef83bb2ce7d5379d8dc6306823f` |
| [Puncture topology](../../SmoothPoincare/MasterTwo/PuncturedPoleTopology.lean) | `e5e87981e621a0d34734c5da6790237ee36f489db2020c9f8935e1d03d6582fa` |
| [Smooth degree one](../../SmoothPoincare/MasterTwo/PuncturedDegreeOnePrimitive.lean) | `08e070ca35560449a62c13527fb65707893aa9907fd315235efa9c55104c2e0a` |
| [Conditional inverse](../../SmoothPoincare/MasterTwo/PuncturedPoleInverse.lean) | `1b0b6789a28d20a3fea635aa67ca0cb1f260730886a3cd31f66c5dccdf2dc4d1` |
| [Retained angular enclosure](../../SmoothPoincare/MasterTwo/RetainedAngularEnclosure.lean) | `ee8b82280d78dd36a0a44a5c45ea4cec336420f60a249e1643c69b113f0c3165` |
| [Independent client](PUNCTURE_RETAINED_ANGULAR_REPLAY_20261130.lean) | `7ea27bbbaedc6fae1b7bdbc89f0c90927b5d66192badd7cfef368c637eae0fdf` |
| [Complete final stdout](../numerics/PUNCTURE_RETAINED_ANGULAR_REPLAY_20261130.txt) | `d62b5b14c49dc6c046f52d78ab68ca83bd060f2c43bb1bdd57d455875b2a9c6d` |
