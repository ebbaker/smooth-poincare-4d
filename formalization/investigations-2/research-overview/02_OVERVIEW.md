# Quaternionic annular fillings in Lean

Prepared for Edward B. Baker III with OpenAI Codex assistance on 1 December 2026 (America/New_York). Exact serving model and effort unavailable. QAF-F is the second project in this formalization series. [Proof plan](../research-plan/02_PLAN.md) · [Sole project register](../research-progress/02_REGISTER.md) · [Blueprint](../../blueprint-2/src/quaternionic_fillings.tex) · [Activation handoff](../continuation-notes/02_CONTINUATION.md)

## The marked problem

Let \(M\) be a closed, connected, oriented smooth homotopy four-sphere. Fix a positive chart \(y\) centered at \(p\), a held end tail with room for a collar, and \(X=M\setminus\{p\}\). In \(x=y/|y|^2\), prescribe the real abelian primitive
\[
 \beta_1=(dx^1\wedge dx^2-dx^3\wedge dx^4)/\sqrt2,\qquad
 \lambda_\infty=\tfrac12\iota_{E_x}\beta_1 .
\]
A marked filling is a smooth real one-form \(A\) on \(X\), equal to \(\lambda_\infty\) on the held end, with \(dA\wedge dA>0\) everywhere in the orientation of \(M\). Inversion reverses orientation, so \(\beta_1^2=-d^4x\) has positive physical sign. Quaternionic coefficients encode a real potential in a flat chart. Independently imposing the flat self-duality equation in a second chart puts an additional constraint on the transported curvature. [Marked problem and normalization](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_annular_fillings.tex) · [Flat equation and overlap criterion](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_transport.tex)

For each \(q\) outside a slightly enlarged held tail, write \(V=X\setminus\{q\}\). The manuscript constructs a marked positive primitive on \(V\). Fix **any** positive coordinates \(y'\) at this same \(q\). Its reduction asserts
\[
\begin{aligned}
 &\exists\, A\ \text{a marked filling on }X\\
 {}\Longleftrightarrow\;&\exists\, A_e\ \text{a marked positive primitive on }V,\quad
 s>0,\quad F_0\ \text{constant},\quad F_0^2>0,\\[-2pt]
 &\hspace{12pt}(1+2\pi)\sup_{s\le |y'|\le 2s}\|dA_e-F_0\|_{\rm op}
       <s_{\min}(F_0).
\end{aligned}
\]
The closed ball lies in the given chart and clear of the held end. Restricting a smooth filling gives the forward witness with \(F_0=dA(q)\); the reverse implication replaces the inside of the measured shell and retains the actual exterior primitive. A different sufficient test uses the entire tangential curvature on a single sphere, with error at most \(1/10\) after pullback to the unit sphere and division by \(cs^2\). Its pointwise bound includes the free disk. [Reduction](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_annular_fillings.tex) · [Local criteria](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex)

Recognition starts with an actual marked primitive on \(X\). Its constant end permits the relative product-cap argument, ending in a puncture diffeomorphism equal to \(2^{-1/4}Qx\) there for \(Q=\operatorname{diag}(1,1,1,-1)\). In the inverted target chart the map is \(2^{1/4}Qy\), giving a smooth extension across the original point. The existing formalization supplies the local extension theorem. The global cap, spherical periods, relative splitting and pasting enter at the existing pole-space owner's recognition interface. A QAF primitive has already reached the constant end, so this application begins after the weighted pole-space construction. [Marked relative splitting argument](../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/references/A2_ORIGINAL.md) · [Existing owner](../01_pole_space_and_recognition/research-plan/PLAN.md) · [Smooth puncture extension](../../SmoothPoincare/MasterTwo/PoleExtension.lean)

## Five proof investigations

| Owner | Mathematical output | Where the output is used |
| --- | --- | --- |
| [07 · Quaternionic transport](../07_quaternionic_transport/README.md) | Curvature, gauges and gluing, right Fueter coefficients and integral with a source, radial Hopf paths, simultaneous self-duality for two flat stars | Shared real-form conventions for all owners. For an integral construction, supply the boundary data and interior source independently, then verify overlap and first derivatives. |
| [08 · Native seams and circle surgery](../08_native_seams_and_surgery/README.md) | End-to-seam transport, blow-up at each point of the original second belt, the complete cradle/cap trace obstruction, and a changed cap matching a signed sector | Local application on the original minus Miller–Schupp puncture. The cap and its window can enter the volume estimate with their own bound. |
| [09 · Relative symplectic exterior](../09_relative_symplectic_exterior/README.md) | Relative framing, positive formal first jet and its realization on \(V\), also with the two specified native caps | Provides the general exterior and the relative theorem interface for additional held subsets. Restoring \(q\) removes the exit used by that theorem. |
| [10 · Local ball fillings](../10_local_ball_fillings/README.md) | Round-sphere primitive estimate, dyadic shell, collar matching, exact Hopf and pinched tangential traces | Supplies replacements in the same coordinates and literal equality of primitives on an exterior collar. |
| [11 · Aperture and signed flux](../11_aperture_and_signed_flux/README.md) | A prescribed angular complement, a distortion control, signed Stokes budget, volume relocation and attainable helicities | Measures what a relative exterior can realize on a particular cut, including the exact signed Hopf flux there. |

On the native cut with the two Cartesian cap germs, the attainable interval has open upper endpoint \(\pi^2R^4/2-34\pi^2-\tfrac12[(5s/4)^4-s^4]\operatorname{vol}(S^3\setminus D)\). It applies to neighborhoods of variable width. On every type, with just the marked end and thick angular complement held, one can realize the model signed disk flux on a sufficiently small cut. The exterior is chosen after the disk and scale. A single native member can even have model flux on the chosen sphere and negative flux on all sufficiently small concentric cuts. The open geometric task is to select an exterior with a fillable *whole trace*. A fixed-trace obstruction cannot distinguish a closed smooth type that admits other traces. The signed-surface program owns independent closed witnesses. [Flux and its range](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/signed_flux.tex) · [R09 replay](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/research-progress/handoffs/RETURN_E28_FLUX_RANGE_REPLAY_20261201.md) · [Signed surfaces](../05_signed_surfaces_and_fillings/README.md)

## Source versions

The source is the 1 December 2026 working manuscript, including rounds R01–R09, in the working tree based on `ec84b4dcc67409ec7c87fe634469855632310ce2`. Each SHA-256 below identifies the section bytes used for setup. A later edit can be compared section by section. The source guide and replays supply analytical provenance. The formal status of this project begins at setup. [Manuscript source guide](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/README.md) · [Scientific register](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/research-progress/REGISTER.md) · [Formal statement request](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/research-progress/handoffs/TO_FORMALIZATION_CERT_QAF_20261201.md) · [Signed-flux supplement](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/research-progress/handoffs/TO_OWNERS_QAF_SIGNED_FLUX_20261201.md)

| Manuscript input | SHA-256 |
| --- | --- |
| [quaternionic_annular_fillings.tex](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_annular_fillings.tex) | `5f055ec9db1f9be3fcf29da75bc5a99f22000d3fdcfcdde86873a16dc8cea2e7` |
| [relative_exterior.tex](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/relative_exterior.tex) | `ed3bf0b9c47c4a5cd7f072b2fd4779a20b5ef3881e9697dbb5486b20d5e4702a` |
| [ball_filling.tex](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex) | `089ddc9541a3f53bdc51e43c071a80da7e3a2e41a159db921784aeb7ef478936` |
| [aperture.tex](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/aperture.tex) | `2b68fc2f4591c42efea505e11bc9a896a4e17a65831ed30c593eaf6ff463fa02` |
| [signed_flux.tex](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/signed_flux.tex) | `0a06b6bb8715101ab145ec1cd555877d7b46101ccf78c9a1b56cb63b04631609` |
| [quaternionic_transport.tex](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_transport.tex) | `7d03afb38ea153b0f099abb906ad9e3caae583aabfb24cd8bf7708f521d3b553` |
| [native_transport.tex](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/native_transport.tex) | `0a1dfee351fd94025e76c83dd2e179c7e0159c066a17186c6a2c2daf12768589` |
| [marked_surgery.tex](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/marked_surgery.tex) | `002792942a2e4bed8d36e09699e87cf2fabab8052880235c1220f912c44bff1b` |

Use the [shared Lake project](../../README.md), [toolchain](../../lean-toolchain) and [manifest](../../lake-manifest.json). The pins are Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. Source readings for Frenkel–Libine (§2.2), Eliashberg–Mishachev (Theorem 7.2.4 and the relative conditions), the characteristic-class obstruction, and Gromov (§2.4, p. 337) are inherited at the passages recorded by the scientific owners. Each planned application must match the pinned declaration or state the remaining theorem as a typed hypothesis. [Branch reference records](../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/references/README.md) · [Series import ledger](../../../papers/investigations-2/05_certificates/notes/IMPORT_LEDGER.md)
