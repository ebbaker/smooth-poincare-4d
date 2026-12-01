# Independent replay of the marked cylinder, compact core and first-cap corner

1 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded E replay configured for GPT-6.2 Sol/ultra.
Independent serving telemetry is unavailable. Starting checkout
`726be8d23549b549f8fafc3fc5456986183eab08`. Lean v4.35.0-rc3
(`470d5ce1400764999581fd26d5d72b00d990b0f4`), mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. Lake manifest SHA-256
`839111aae86b693524cd57db5ce7f2e8edc972dad49296468eb18d6735e52239`.
[Starting handoff](../continuation-notes/WHOLE_FORMALIZATION_AFTER_SINGLE_WEIGHT_20261201.md) ·
[First-edition register](../../investigations/research-progress/REGISTER.md) ·
[Second-edition register](../research-progress/REGISTER.md) ·
[Six owners](../README.md)

## Starting public checks

The pinned default build passed with 12,587 jobs. The public and application
clients reproduced their frozen stdout. Each printed axiom report listed
exactly `propext`, `Classical.choice` and `Quot.sound`. The separate
kernel traversals rejected project axioms and any external axiom outside that
set. They counted only loaded constants and reported compiler-only private
names separately. Both manuscript fingerprints also match the frozen inputs.
[Prior output fingerprints](SINGLE_WEIGHT_PUBLIC_REPLAY_20261201.md)

| Replay | Public signatures | Kernel inventory | Applications exercised |
| --- | ---: | ---: | --- |
| [Single weight](SINGLE_WEIGHT_APPLICATION_REPLAY_20261201.lean) | 42 | 248 in 8 modules | 13, with two wrong-direction elaboration probes |
| [Compact smooth primitive](PRIMITIVE_INTERFACE_REPLAY_20261201.lean) | 67 | 159 in 12 modules | 12, plus 3 [marked-current and surface reports](PRIMITIVE_INTERFACE_INHERITED_APPLICATIONS_20261201.lean) |
| [Relative smoothing](RELATIVE_BOUNDARY_REPLAY_20261201.lean) | 204 | 379 in 24 modules | Exact original boundary, compact smoothing and fixed-frontier applications with 53 axiom reports |
| [E54](../../investigations/research-progress/handoffs/ED07_E54_VERIFICATION_20261127.md) | 69 | 287 in 7 modules | Six marked HMP applications, eight measured-cap applications and the widened-switch checks |

The compact detector applies to a closed smooth two-form on its own compact
carrier. Relative smoothing supplies a smooth real three-chain with the
prescribed original smooth boundary. The primitive result uses zero periods
on all smooth two-cycles. Smooth degree-two vanishing then uses the
topological homotopy equivalence with the round sphere. The application at
weight \(-1\) still consumes the primal improvement to \(-3/2\). At
weight \(-2\), the analogous improvement is for the formal-adjoint tests.
Both directions refer to the same original compact tests and the
exception-free closed segment. The midpoint uses reflexivity for both.
[Compact primitive](../../SmoothPoincare/MasterTwo/CompactPeriodPrimitive.lean) ·
[Relative smoothing](../../SmoothPoincare/MasterTwo/RelativeTetrahedronSmoothing.lean) ·
[Directional application](SINGLE_WEIGHT_APPLICATION_REPLAY_20261201.lean) ·
[Lockhart–McOwen, Theorem 6.2 and Lemma 7.1](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf#page=27)

## E54 on the original markings

- **11, entry.** The independent exact rational Taylor enclosure on 64 closed
  cells again attains its minimum on cell zero, strictly between 117 and
  118. The signed ledgers of the specified width-\(1/15\) trial give the
  strict lower bound \((36504/3125)\pi^2>8\pi^2\) for each closed
  chirality, with the supplied strip contrast, volume and complete band
  energy comparison. The first closed conformal-Laplacian eigenvalue and
  universal entry remain open. [Exact arithmetic and hypotheses](../../investigations/reviews/E54_SWITCH_READBACK.md)
- **09, recognition.** The full supplied tube, old framed meridian,
  inverse track, disk crossing and handle adjunction replay. The realized
  protected strip, actual upper \(D^*\) filling, lower and upper relative
  cancellations and original upper closing remain inputs for the general
  entered case. [Typed HMP comparison](../../investigations/reviews/E54_HMP_CHECKS.lean) ·
  [Hayden–Mark–Piccirillo, Proposition 2.2 and Figure 3](https://arxiv.org/pdf/1908.05269v1#page=6)
- **13, attainment.** The radius-two Euclidean core with radius-three
  buffer replays the transition slope \(-7/11\) and the cap and whole-sphere
  Euler integrals \(16\pi^2\) in the \(8\pi^2\chi\) convention.
  Nonflat attainment still requires a connected embedded core with both
  buffers, shell estimates, capped topology and the marked positive exterior.
  [Measured cap application](../../investigations/reviews/E54_CAP_CHECKS.lean)

## Independent cylinder and core comparison

Use the Cartesian signed frame of the orientation-reversing inversion
and both products of its real symbol with its transpose. For the
regularized kernel \(K_\varepsilon\), the matrix derivative terms give
\(4I\) from the numerator and \(-4|x|^2I/(|x|^2+\varepsilon^2)\)
from the radial derivative after factoring the same
denominator. This gives the scalar density
\(2\varepsilon^2/(\pi^2(|x|^2+\varepsilon^2)^3)\) in each matrix order.
Integrating with \(d^4x\) outside radius \(R\) gives
\(2\varepsilon^2/(R^2+\varepsilon^2)-\varepsilon^4/(R^2+\varepsilon^2)^2\).
The total mass is one, and the exterior mass tends to zero for every
positive \(R\). For the compact-source test, differentiating
\(K_\varepsilon(x-y)\) in \(y\) reverses the sign from integration by parts.
For the compact-target test, differentiating in \(x\) leaves the sign
unchanged. Both give the same approximate identity. The factor \(r\) in
the cylinder differential cancels the factor \(r^{-1}\) in the target
fed into Cartesian convolution. [Written test laws and weighted gain](../01_pole_space_and_recognition/notes/SIGNED_CYLINDER_AND_CURVED_GAIN_20261201.md)

On the middle logarithmic strip, changing to \(X=e^t\theta\) introduces
\(|X|^{-4}\le16\) and \(e^{-\delta t}\le8\). The translated annulus lies
inside the radius-four ball, where \(|X|^{-3}\) is integrable in dimension
four. The chord squared is symmetric in the unit vectors, giving a common
bound for the other order. The signs of the two tail rates are
\(-(3+\delta)\) and \(-\delta\). On the fixed annuli the cutoff Leibniz term
uses the same signed symbol and the compact graph estimate controls the
first jet. The written argument compares the rescaled weights on a fixed
annulus and sums the squared inequalities with finite overlap.
[Schur estimates](../../SmoothPoincare/MasterTwo/FrozenCylinderDiagonal.lean) ·
[Matrix differential products](../../SmoothPoincare/MasterTwo/FrozenCylinderKernel.lean) ·
[First jet](../../SmoothPoincare/MasterTwo/FrozenCylinderFirstJet.lean)

The core construction normalizes the order-one torus coefficient by
\((1+4\pi^2|k|^2)^{1/2}\). The order-lowering inclusion has reciprocal
multiplier, whose finite-frequency tails give operator-norm approximation
by finite-rank maps. The mean correction factors through the one
four-dimensional coefficient. A small principal change is absorbed before
the compact lower-order term is added. Each cutoff defect factors through
the compact inclusion when its coefficient identities are supplied.
Normalizing a finite family of cutoffs by the square root of its sum of
squares gives one identity after reconstruction on each test carrier.
The two density arguments use the source at \(\delta\) and the shifted
target at \(\delta+1\) separately. [Written construction](../01_pole_space_and_recognition/notes/COMPACT_MARKED_CORE_20261201.md) ·
[Compact-core Lean interfaces](../../SmoothPoincare/MasterTwo/CompactMarkedCore.lean)

The curved-tail comparison uses the coefficient error \(H^1_\delta\to
L^2_\delta) and the bounded inverse of the frozen model in the written
construction. Applying the Neumann series to both closed-segment endpoints
uses the same curved differential on compact tests. The logarithmic
adjoint pairing uses the fixed multiplier \(r^{-3}\), so the complementary
physical weight is \(-3-\delta\). The written adjoint argument uses the
dual of the surjective primal operator to identify the distribution with
the order-one adjoint solution. The application continues to distinguish
the supplied adjoint gain below the midpoint and the primal gain above
it. The individual Lean interfaces expose those hypotheses and the actual
local attachment data. [Original atlas tail](../../SmoothPoincare/MasterTwo/MarkedComplexTail.lean) ·
[Closed-segment directions](../../SmoothPoincare/MasterTwo/MarkedWeightInverse.lean)

## Independent first-cap calculation

On the exact disk-first product exterior and same weight \(-3/2\)
correction, differentiate the angular coefficient
\(f=x/(2\sqrt2(x+2z)^2)\), where \(x=\rho^2\) and \(z=1-\cos\phi\).
The planar and spherical radial operators are \(4x\partial_x^2\) and
\((2z-z^2)\partial_z^2+2(1-z)\partial_z\). Their sum gives
\(2\sqrt2 xz(x-z)/(x+2z)^4\). The angular codifferential uses its
negative and the two cutoff derivatives. Since \(z>x\) and \(x+2z>3x\)
on the chosen band, all three contributions are nonnegative. The step
normalization gives \(-\chi''>64\), while \(x+2z\le633/4096<5/32\)
gives \(f>1/3\). Thus \((\delta_gdA)(\partial_\theta)>64/3\).
Compact Stokes gives the pairing factor \(1/2\), and conformal invariance
of the middle-form pairing permits the product calculation in \(g\).
[Physical input and support](../03_signed_estimates_and_profile/notes/FIRST_CAP_COMPLEMENT_REDUCTION_20261201.md) ·
[Original chordal form and pole blend](../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md)

Independent exact rational arithmetic on the middle plateaus gives
\(\langle r,t\rangle>5/32\) and
\(\|t\|^2<35072/3<12000\), hence removed squared residual exceeding
\(1/500000\). The old Gram trial and the new exterior direction both
vanish on the untouched rectangle. Its unchanged energy exceeds
\(567/5120000>10^{-4}\). At the common corner the kernel complement is
greater than 4. The squared error radius therefore drops by more than
\(1/31250\), still exceeds \((1/25)^2\), and the centre remains strictly
between \(-1/4000\) and zero. The resulting interval still crosses zero.
The two face nets retain distinct interpolation charges, a common corner
reading, and one strict discarded allowance below \(1/256\).
[Lean application](CYLINDER_CORE_CORNER_REPLAY_20261201.lean) ·
[Untouched rectangle and old centre](../03_signed_estimates_and_profile/notes/FIRST_CAP_SIGNED_SAMPLE_20261201.md#the-certified-interval-at-z_)

## Five-module integration checks

The pinned umbrella build completed with 12,592 jobs. The public sweep
elaborated 35 exact declarations. The independent client applied 11 typed
statements through the same umbrella. Every report lists exactly
`propext`, `Classical.choice` and `Quot.sound`. The environment traversal
checked 178 loaded declarations, with respectively 18, 44, 13, 96 and 7
in the diagonal, kernel, first-jet, compact-core and corner modules. It
listed 173 compiler-only names separately, and found no new axioms.
All 17 inherited clients ran again through this umbrella and reproduced
their starting stdout byte for byte, including the fixed-clock Hopf
control's empty stdout and all three E54 routes.

| Lean replay | Stdout SHA-256 |
| --- | --- |
| Public signatures and axioms | `d63cc858012b911101787a9afe24d7355850ed99c85131a24c39acb0424a905c` |
| All loaded kernel constants | `544d976203fab98232c28dbd1af1d50e6244145cef959aa5ea7887d9c4bcb6d8` |
| First 11 [independent typed application reports](CYLINDER_CORE_CORNER_REPLAY_20261201.lean) | `d82ff695495ebff624a1221d20d5e407d43af27f6fe8e5e89bc5c68087afd3c8` |

Both rebuilt PDFs parsed with Ghostscript. Every LaTeX label has exactly one chapter location
and a PDF destination. Every project Lean link resolves to its compiled
declaration position in the chapter and graph. All declared dependencies
are reachable and both rendered graphs are acyclic.

| Edition | PDF pages | Labels | Graph vertices | Graph edges | Reachable declared dependencies | Lean links |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| First | 71 | 280 | 265 | 299 | 371 | 975 |
| Second | 51 | 197 | 197 | 252 | 331 | 604 |

The 265 first-edition and 191 second-edition inherited theorem labels
retained their statement and proof marks and all of their Lean declaration
lists. The three E54 statements and proofs are checked. Universal strict
entry, recognition of every entered type, and nonflat attainment remain
open. In the second edition the new diagonal, matrix, first-jet, compact
core and corner lemmas carry their statement and proof marks. The written
full cylinder, curved persistence and classical Fredholmness retain their
unmarked status in Lean. The remaining nodes preserve the separate scope
of A1, A2, the given member, fixed physical boundary, actual compact
inside, relative filling and the universal nowhere-zero quantifier.
[First-edition propositions](../../blueprint/src/edition_seven_entry_and_marked_recognition.tex) ·
[Second-edition pole blueprint](../../blueprint-2/src/pole_space.tex) ·
[Given member and enclosing ball](../../blueprint-2/src/zero_circles.tex) ·
[Universal problem](../../blueprint-2/src/content.tex)

## Final integration with both regularized test laws

The final pinned build passed with 12,595 jobs. The exact public importer
and independent typed client reported 49 declarations and 13 applications,
respectively, each with exactly `propext`, `Classical.choice` and `Quot.sound`.
The kernel traversal checked 235 loaded constants, including 5 from the
radial mass, 41 from the compact-source law and 10 from the compact-target
law. It listed 248 compiler-only names separately. No new axiom declarations
or nonstandard transitive axioms occurred. The two added application reports
check the normalized total mass and tail at one, and apply both signed
convolution laws at regularization one to the same compact Cartesian test.
The inherited compact primitive, relative smoothing and separate weight
applications, and the three E54 route controls repeat their frozen outputs
through the final umbrella.

| Final Lean replay | Stdout SHA-256 |
| --- | --- |
| Public signatures and axioms | `baadb308c725d7251185c82823326f21c6064b5e3cfd51461c6dc35143e85384` |
| All loaded kernel constants | `8172cd493b3424525d09c5d1e0f6f8bf11b38e2727b486b625e38ec85dee6fae` |
| [Independent typed applications](CYLINDER_CORE_CORNER_REPLAY_20261201.lean) | `f69a167b4f950ec6fa9dc2ae4924653519987c6dbf150d85c863f05949acd07d` |

The second blueprint rebuild has 52 PDF pages and 608 distinct Lean links.
Its 197 labels,
197 vertices, 252 edges and 331 reachable dependency relations match
the preceding integration counts. The first blueprint retains the counts
in the table above. All 456 inherited statement and proof marks and Lean
declaration lists match the starting render. The regularized-kernel node
now includes both compact-test laws and the radial mass and tail.
The singular limit on the full cylinder and the curved-end completion
remain written arguments at their unmarked nodes.
[Updated blueprint statement](../../blueprint-2/src/pole_space.tex) ·
[Radial mass](../../SmoothPoincare/MasterTwo/FrozenCylinderKernelMass.lean) ·
[Compact-source law](../../SmoothPoincare/MasterTwo/FrozenCylinderTestConvolution.lean) ·
[Compact-target law](../../SmoothPoincare/MasterTwo/FrozenCylinderOutputConvolution.lean)

The repository-wide hygiene checker reports six existing absolute
line-number links in the archived investigation 09 public excerpt.
The new formalization paths resolve. [Archived excerpt](../../../papers/investigations-2/09_embedded_surface_disproof/chat-histories/UNREGISTERED_PARTIAL_FRIENDS_AND_STABILIZATION_20261130.md)

## Reproduction

From the formalization package, apply the loaded public umbrella and parse
the rebuilt PDF destinations, chapter marks, dependency graph and compiled
Lean source anchors in each edition.

```sh
lake build
lake env lean -j1 investigations-2/reviews/CYLINDER_CORE_CORNER_REPLAY_20261201.lean
make -C blueprint all
make -C blueprint-2 all
python3 -B investigations-2/numerics/PRIMITIVE_INTERFACE_BLUEPRINT_CHECK_20261201.py blueprint
python3 -B investigations-2/numerics/PRIMITIVE_INTERFACE_BLUEPRINT_CHECK_20261201.py blueprint-2
```

The public signature sweep uses a temporary importer with `#check @name`
and `#print axioms name` for each public source declaration in the eight
new modules, with five in the earlier stage. The kernel sweep uses the
environment traversal in the single-weight fixture with the corresponding
module identities. It includes
generated names and loaded private constants and counts compiler-only
names separately. [Kernel traversal pattern](../numerics/SINGLE_WEIGHT_KERNEL_REPLAY_20261201.lean)
