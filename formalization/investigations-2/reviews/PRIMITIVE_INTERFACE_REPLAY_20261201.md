# Independent replay of compact primitive detection and first-cap transfer

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Starting checkout
`6945e9e9c890f5326ae83daf277f01591caeb7c4` with the integrated relative-boundary
working tree. Selected lead GPT-6.2 Astra/ultra. Actual serving model and effort
unavailable for this bounded replay. The package uses Lean `v4.35.0-rc3`,
mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The unchanged Lake manifest
digest is `839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239`.
[Starting handoff](../continuation-notes/WHOLE_FORMALIZATION_AFTER_RELATIVE_BOUNDARY_20261201.md) ·
[Replay request](../research-progress/handoffs/PRIMITIVE_INTERFACE_REQUEST_20261201.md) ·
[Previous independent replay](RELATIVE_BOUNDARY_REPLAY_20261201.md) ·
[Pinned manifest](../../lake-manifest.json)

| Read input | SHA-256 |
| --- | --- |
| [First master manuscript](../../../papers/master/manuscript/chiral_weyl_energy_and_smooth_poincare.tex) | `f9565d8e5a439f355521513cf78d55670b20e65850eb661e60bea1379737374e` |
| [Second master manuscript](../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) | `5f84754c179041f64cfdd71da66e3248b8a8a19dc6283f1ca35f04f489c69bba` |
| [02 and 06 extended disk continuation](../../../papers/investigations-2/08_last_circle_proof/continuation-notes/02_DIRAC_LIOUVILLE_AFTER_B13_20261201.md) | `3dc4c7a25c0db08e4fde3f34a06c72511b26d5824fcf59b650d0c0e0a2ab584f` |
| [04 complete shell](../../../papers/master-2/continuation-notes/claude/COMPLETE_SHELL_AND_SURFACE_DISTANCE_20261129.md) | `4ee316ec80de31e2b970dcf504fe34db007f30532fe5fd65e455b7bfa131b1d1` |
| [05 signed return](../../../papers/investigations-2/09_embedded_surface_disproof/continuation-notes/CLOSING_DRILLED_SINGLE_Y_20261201.md) | `499eb12dd07bbbdce1348e8f6dc67572220d09bfe3e57b8531e0e0cb48dc5afe` |

## Mathematical scope

The compact proof uses the original smoothly extendible real singular
chains, the integration pairing already checked against simplex Stokes and the
compact carrier's actual smooth form complex. Vanishing on cycles yields an
edge cochain by extension from the image of the boundary. On a smoothly
contracting open set a local smooth primitive exists. Its discrepancy
from the edge cochain is a vertex coboundary. The difference of two
local vertex functions on an overlap has smooth path increments given by
the difference of the local smooth forms. The local functions can be
chosen independently. Their overlap differences obey the cocycle identity
on triple intersections because they are differences of the same point
functions. A smooth partition of unity corrects the local primitives with
the sign that makes the corrected forms agree on each overlap. The Stokes
converse uses the same two-cycle pairing. [Cochain extension](../../SmoothPoincare/MasterTwo/SmoothPeriodCochainPrimitive.lean) ·
[Overlap regularity](../../SmoothPoincare/MasterTwo/PeriodOverlapRegularity.lean) ·
[Descent](../../SmoothPoincare/MasterTwo/SmoothPrimitiveDescent.lean) ·
[Compact proof](../../SmoothPoincare/MasterTwo/CompactPeriodPrimitive.lean)

The compact comparison passes from the given topological homotopy equivalence
with the unit four-sphere to smooth degree-two de Rham vanishing on that
carrier. The inverse at weight \(-1\) uses the original metric and pole,
orientation, positively oriented orthonormal normal frame and chart germ.
The unique preimage of an arbitrary original target uses chosen-weight
Fredholmness together with the independently supplied primal and adjoint
persistence implications on the closed segment to \(-3/2\). The common
strip is \(-3<\delta<0\), with complementary adjoint weight \(-3-\delta\).
The target and complementary weights are both \(-2\) at this test weight.
The full weighted theorem, A1's pole-space existence and exhaustion,
A2's marked recognition and the universal zero-free coefficient require
their remaining analytic or geometric suppliers. [Original weighted inverse](../../SmoothPoincare/MasterTwo/CompactPeriodPrimitive.lean) ·
[Public applications](PRIMITIVE_INTERFACE_REPLAY_20261201.lean) ·
[Pole blueprint](../../blueprint-2/src/pole_space.tex)

On the oriented Riemannian minus Miller–Schupp puncture, fix the original
metric \(h\), marked pole, unit negative-chiral coefficient \(u_1\), trial
\(A\) and weight-\(-3/2\) correction \(b_0\). The transfer on physical
two-form \(L^2\) sends \(R=P_h^+db_0\) to \(-r=-P_h^-dA\).
For each retained kernel \(k_z\) on the original first-cap faces, its
transfer \(w_z\) therefore gives \(\langle k_z,R\rangle=-\langle
w_z,r\rangle\). In the written Green calculation, the first cap's outward
normal is \(+\partial_s\) and the marked boundary volume has orientation
\(dt\wedge dA_n\). The weak closure of \(k_z+w_z\) and the smooth collar
identification give the \(+\int_\Sigma j^*b_0\wedge j^*w_z\) boundary term.
The exterior has the opposite outward orientation. The physical
identification of the dense-range, trace and Stokes hypotheses remains
in the written argument. [Physical construction and seam sign](../03_signed_estimates_and_profile/notes/FIRST_CAP_INTERFACE_20261201.md)

The same retained value also equals
\((\pi^2/2)\langle u_1,w_z(p)\rangle_{g(p)}\) in the positive compact
normal frame. The angular calculation has one factor \(1/2\) from the
leading primitive, one factor \(1/2\) from the two negative-chiral
contractions and sphere mass \(2\pi^2\). The inner orientation of the
exhaustion changes the negative outward-first boundary-star sign to a
positive coefficient. In the independent signed control, opposite
unnormalized negative-chiral coordinate vectors give \(-\pi^2\).
The corresponding signed measurement of \(w_z(p)\) for the original
cap remains open. [Pole calculation](../../SmoothPoincare/MasterTwo/FirstCapPoleSymbol.lean) ·
[Physical compact-pole limit](../03_signed_estimates_and_profile/notes/FIRST_CAP_INTERFACE_20261201.md#green-identity-on-the-physical-seam)

The \(L^2\) bound for the source beyond inverted radius \(T\) uses
\(\int_T^\infty \rho^{-5}\,d\rho=1/(4T^4)\) with unit sphere volume
\(2\pi^2\), giving \(7\pi\|k_z\|/(100\sqrt2\,T^2)\). The independent
client checks the strict \(1/640\) bound using \(T\ge64\),
\(\|k_z\|<40\), \(\pi<22/7\), and \(\sqrt2>7/5\).
The exact lower bound \(1/10000\) for the \(C_1\setminus U\) norm uses
the pairing \(>1/2\) and trial norm \(<5000\). The written continuation
argument gives a nonzero seam trace at each face point. For the tested
separated directions, the complementary interval remains centered at zero
with positive radius on both closed faces and their corner. The signed
exterior integral or a sufficiently accurate compact dual trial is still
required for one signed sample, or the new signed pole component can
be measured. The two face nets retain their own error
and interpolation charges, and the common angular remainder is strictly
below \(1/256\). An independent supplied-net control with unequal
mesh sizes and signed floors gives a strict \(87/256\) lower bound
at the common corner with one tail charge. A sign of the retained scalar
alone would leave the mixed components at its zeros and the rest of the
compact core to check.
[Source decay](../../../papers/master-2/notes/E24_COUPLED_END_20261129.md) ·
[Transfer and face net](../../SmoothPoincare/MasterTwo/FirstCapInterfaceObservation.lean)

## Scientific applications carried forward

**02 and 06.** The original reflected minus Miller–Schupp member \(Lu_1\)
still needs exterior exclusion of every zero and a smooth-ball marking
of the actual inside. The positive Gerig comparison concerns its own
prepared ball and matched reference. Its boundary is
\(\sqrt{\epsilon}(3+7\operatorname{Re}w/4)(z,w)\), and both the Euler
primitive and the matched reference have physical rate greater than
\(2^{-201}\) across the complete first cutoff. The rational Gerig graph
checks also passed. The newer thin extended-disk control
has an independently parametrized inside under the given one-circle
preparation with exact tube and embedded spanning disk. It excludes the old
adverse torus and, with the common interior disk, the old B46 witnesses.
Its normalized Hopf error has infimum one in its actual marking, with
strictly greater error at every finite scale. The new driven section disk
has invariant physical mean \((p_*-a)/\langle D\rangle<0\), with
\(a=P/\ell\) and the original graph density \(D\). On this boundary
the same value bounds the infimum of time averages at every positive
common horizon. For a returning material section disk in the stipulated
low graph \(0<F\le3p_*/2,\ p_*\le a/128\), nonnegative mean requires a
normalized negative radial wall integral of at least \(250/3\).
A positive all-measures test uses the same flow, two-form and boundary.
Relative filling needs the prescribed collar and agreement on the entire
original exterior. The exact R13 script recomputed its rational moment,
action and moving-wall checks. [02 owner](../02_zero_circles_and_enclosing_spheres/research-progress/REGISTER.md) ·
[06 owner](../06_boundary_action_and_deformation/research-progress/REGISTER.md) ·
[Gerig graph arithmetic](../../../papers/investigations-2/08_last_circle_proof/numerics/dlp_r09_graph_bounds.py) ·
[R16 assessment](../../../papers/investigations-2/08_last_circle_proof/research-progress/02_DIRAC_LIOUVILLE_PRIMITIVES.md#r16-assessment) ·
[Arithmetic replay](../../../papers/investigations-2/08_last_circle_proof/numerics/dlp_r13_disk_checks.py)

**04.** The same selected determinant-\(5h\) positive-meridian remainder
has meridian \(+1\) and area \(P\). For it, carrier subtraction precedes
either the full regular-shell comparison or the two complete paired
exterior channels. The complete outer-oriented trace has
\(\Gamma_r(dt)=-\ell\), but degree-zero shell loops can contribute
positive omitted action at exactly that total period. There is no actual
strict margin on the selected remainder. The determinant-\(3h\)
comparison uses a separate current. A relative extension needs its
own disk, framing and support. The formal reversed-meridian test gives
degree \(-1\), multiplicity one and area \(-P>0\) under its supplied signed
component-area and finite total hypotheses. [04 owner](../04_marked_currents_and_incidence/research-progress/REGISTER.md) ·
[DEC continuation](../../../papers/master-2/continuation-notes/claude/COMPLETE_SHELL_AND_SURFACE_DISTANCE_20261129.md) ·
[Reversed orientation control](PRIMITIVE_INTERFACE_INHERITED_APPLICATIONS_20261201.lean)

**05.** The signed #75 corner-13 B disk retains counts \((2,2,2,1,0)\)
against \((U_0,U_1,m,\gamma_u,\gamma_\ell)\). The long return has two
rim-sensitive nonmeridional certificates. A transverse disk or disk map
missing \(U_2\) needs at least three trefoil piercings. The shorter
\(bY\) bounds an embedded once-pierced
bigon after omitting other dotted material. With the capped old
\(4^+\to1^-\) arc, rim, trefoil and upper saddle restored, the trial and
local positive meridian at 17 have respectively 25 and 5 Fox
5-colorings. The joint reconstruction reproduced the stored receipt
byte for byte. A once-pierced disk preserving the inherited single
upper passage then needs an opposite-sign pair on the old dot arc.
A single ordinary push retaining those added punctures leaves at least
six physical \(U_0\) hits. Clearing that arc and the upper together
requires at least three bigon piercings and yields at least eight
trefoil hits after one ordinary push. The prescribed four-trefoil-hit,
one-upper embedded return, the two surviving dots and framed curves,
the actual relative cancellations and the marked closing remain open.
The finite rank controls use the supplied relative homology maps.
[05 owner](../05_signed_surfaces_and_fillings/research-progress/REGISTER.md) ·
[Signed closing and qualifications](../../../papers/investigations-2/09_embedded_surface_disproof/continuation-notes/CLOSING_DRILLED_SINGLE_Y_20261201.md) ·
[Joint comparison replay](../../../papers/investigations-2/09_embedded_surface_disproof/02_standard_sphere_recognition/numerics/codex/row1_drilled_y_joint_check/README.md)

The universal target quantifies over every oriented smooth homotopy
four-sphere and asks for one class, one marked pole and one nonzero
coefficient whose field is nonvanishing at every point of the same
puncture. It retains its own open blueprint status. [Universal question](../../blueprint-2/src/content.tex)

## Inherited executions

Run `lake env lean -j1` in the formalization directory with each Lean
source below. SHA-256 identifies stdout. The first eight rows reproduced
their earlier stdout exactly.

| Fixture | SHA-256 |
| --- | --- |
| [Relative-boundary umbrella client](RELATIVE_BOUNDARY_REPLAY_20261201.lean) | `014b96a3fd6a6dd1f9c0f02b373b7fb6b1ff7bcb0736b700398e3188db86ffd4` |
| [Native umbrella client](NATIVE_APPLICATION_REPLAY_20261130.lean) | `e96a632915530c748510574576f3c7c1eb2d16728505e3437ff8a1ca98b4fcd1` |
| [E54 public types and axioms](../../investigations/research-progress/handoffs/ED07_E54_PUBLIC_TYPES.lean) | `803b910f609674d6f98268e8898ff665a6aa0bf130817cf8ddb7ced122a43cdc` |
| [E54 kernel inventory](../../investigations/research-progress/handoffs/ED07_E54_KERNEL_CHECK.lean) | `6698b140b45eee9de5c05ddbbaf3bd6c15541d6b953f99eeb90039b687f5f6e8` |
| [E54 HMP control](../../investigations/reviews/E54_HMP_CHECKS.lean) | `e82b2aff36ce9f5a678f351e1c3053a62ab6b9eea9d47a0f1a1525251de3fc60` |
| [E54 Euclidean cap control](../../investigations/reviews/E54_CAP_CHECKS.lean) | `2b81af43ad9ef665068c37529fc6b7c2a04d7571ccb50ab05f23f0219fcf3393` |
| [Relative-boundary public importer](../numerics/PUBLIC_RELATIVE_BOUNDARY_20261201.lean) | `a57620c9839f6d69802ce21486f66eef42b391d5b34cf4b204a5320f1ff1ab97` |
| [Relative-boundary kernel traversal](../numerics/KERNEL_RELATIVE_BOUNDARY_20261201.lean) | `dab77552cbf28cbd6ca98cf72fec324f335ed128453b142c627e66ff3db11c30` |
| [06 Hopf fixed-clock control](../06_boundary_action_and_deformation/numerics/E01_HOPF_TESTS.lean) | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` (empty stdout) |
| [04 and 05 arithmetic and rank controls](PRIMITIVE_INTERFACE_INHERITED_APPLICATIONS_20261201.lean) | `1d0876d9a498bb98d527ba48529028324e8282406d37d9988bf4ecacd6b72395` |

**E54 entry.** The exact rational 64-cell replay found its minimum on
cell zero in \((117,118)\), with decimal diagnostic \(117.77089016817209\).
The prescribed width-\(1/15\) switch has strict complete cost greater than
\((36504/3125)\pi^2>8\pi^2\) on each chirality, in the original
curvature-operator Hilbert–Schmidt convention. Its closed conformal
Laplacian sign and universal positive subcritical entry remain open.
[Exact arithmetic and physical assumptions](../../investigations/reviews/E54_SWITCH_READBACK.md)

**E54 recognition.** The six HMP controls replay the full tubes, framed
meridian, inverse track and glued handles. On an arbitrary entered type,
the actual upper \(D^*\) filling, both relative cancellations, protected
strip equations and marked closing remain geometric inputs.
[HMP scope](../../investigations/reviews/E54_HMP_READBACK.md)

**E54 attainment.** The radius-two Euclidean core and radius-three
buffer give Euler integral \(16\pi^2\) on both the cap and closed
standard sphere, using \(8\pi^2\chi\). A nonflat return needs the actual
connected core, simultaneous embedded buffers, differentiated shell
estimates, capped topology and the original positive marked exterior.
[Measured cap scope](../../investigations/reviews/E54_CAP_READBACK.md)

## Both blueprint editions

The two PDFs and websites were rebuilt using their own TeX sources and
the compiled local Lean indexes. Ghostscript parsed both PDFs with
stop-on-error and independently read the actual PDF destination name
trees. The audit checked matching chapter anchors, the graph's statement
and proof status colors, reachability of every declared use and the Lean
source anchors for both the graph and chapter links.

| Edition | PDF and chapter labels | Graph status nodes | Graph edges | Reachable dependency occurrences | Distinct Lean source links per view |
| --- | ---: | ---: | ---: | ---: | ---: |
| [First](../numerics/PRIMITIVE_INTERFACE_FIRST_BLUEPRINT_20261201.json) | 280 | 265 | 299 | 371 | 975 |
| [Second](../numerics/PRIMITIVE_INTERFACE_SECOND_BLUEPRINT_20261201.json) | 183 | 183 | 227 | 298 | 551 |

The first edition has checked statement and proof marks on the E54
switch, relative trace and measured cap. Universal entry, entered
recognition and nonflat attainment retain open marks. In the second
edition, compact primitive detection, the conditional compact inverse,
the isometric interface transfer and the compact pole contraction have
both marks. The full weighted inverse, A1, A2, the first-cap signed
floor, the prepared ball, relative filling and the universal question
remain open. [Reproducible validator](../numerics/PRIMITIVE_INTERFACE_BLUEPRINT_CHECK_20261201.py)

## Public and kernel checks

The package's full build passed all 12,580 jobs. The three independent
clients below used only `import SmoothPoincare` for project declarations.
The public and application fixtures produced exactly `propext`,
`Classical.choice` and `Quot.sound` in each axiom report. The kernel
fixture rejected every axiom declaration and every transitive axiom
outside that set. It separately counted 150 compiler-only private
implementation names without loaded declarations. The fixed-type
client's signed coefficient calculation uses the actual first-edition
orientation and Hodge scale at the pole. [Full build](../numerics/PRIMITIVE_INTERFACE_LAKE_BUILD_20261201.txt)

| Fixture | Coverage | Output SHA-256 |
| --- | ---: | --- |
| [Public types](../numerics/PUBLIC_PRIMITIVE_INTERFACE_20261201.lean) · [Output](../numerics/PUBLIC_PRIMITIVE_INTERFACE_20261201.txt) | 67 declarations in 12 modules | `05a99d220693ea5ebf686c14d866e4d1cf17ae2d173535ed501ddff26073bacf` |
| [Kernel traversal](../numerics/KERNEL_PRIMITIVE_INTERFACE_20261201.lean) · [Output](../numerics/KERNEL_PRIMITIVE_INTERFACE_20261201.txt) | 159 loaded declarations | `181fa81c5576cfdc5878fc886832d4c76737d8b1088397e10daa1968c8728e39` |
| [Applications](PRIMITIVE_INTERFACE_REPLAY_20261201.lean) · [Output](../numerics/PRIMITIVE_INTERFACE_REPLAY_20261201.txt) | 12 applications | `573dd841e299f713f38872bfe2b598d69ae6c50d69138bf02f9be87b2c09aa68` |

From the formalization directory, replay with the pinned package and the
local blueprint rendering environment.

```sh
lake build
lake env lean -j1 investigations-2/numerics/PUBLIC_PRIMITIVE_INTERFACE_20261201.lean
lake env lean -j1 investigations-2/numerics/KERNEL_PRIMITIVE_INTERFACE_20261201.lean
lake env lean -j1 investigations-2/reviews/PRIMITIVE_INTERFACE_REPLAY_20261201.lean
make -C blueprint all
make -C blueprint-2 all
python3 investigations-2/numerics/PRIMITIVE_INTERFACE_BLUEPRINT_CHECK_20261201.py blueprint
python3 investigations-2/numerics/PRIMITIVE_INTERFACE_BLUEPRINT_CHECK_20261201.py blueprint-2
```
