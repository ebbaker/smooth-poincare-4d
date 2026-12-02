# Record of round R02 · Local spinors, closed frames, and the algebra of Joyce and Widdows

2 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic), model `claude-fable-5-2`, reasoning effort at the session's configured maximum, in a Cowork session, with no subagents. The round has no independent reader. Its statements are in Sections 8 and 9 of the [draft manuscript](../../manuscript/quaternionic_lines_and_hypercomplex_forms.tex); the entry in the [register](../../research-progress/REGISTER.md#round-r02--2-december-2026) is the live status.

## What opened the round

The author attached the paper of Atiyah, Hitchin and Singer and wrote that there may be algebraic machinery in Widdows's thesis worth importing, and that the note after Theorem 4.1 of that paper, that the spin representations are well defined projective representations of \(SO(4)\), can be useful for using spin structures locally. He asked that the master manuscript be updated with whatever came out. During the round he added three remarks: the manifold is spin in any case, being homeomorphic to the four-sphere; the point is that the hyperkähler results of the quaternionic work might be generalized to more general manifolds, perhaps through the ambitwistor picture; and the manifold with a point removed is almost hypercomplex.

## Answers in brief

1. *Spin.* A homology sphere is spin with one spin structure, so the projective remark is not needed for \(M\). It is needed for local statements, for the manifold \(M\#\mathbb{CP}^2\) on which the series counts even zero circles, and for objects at two points. In this form the class of a puncture is a Hopf invariant and the sum formula holds on every closed oriented four-manifold: \(\sum h_x=\frac14(2\chi+3\sigma-c_1^2)\) (Proposition 8.1).
2. *Almost hypercomplex.* Orthonormal frames of \(\Lambda^+\) exist on the punctured manifold and form one class. The frames that are also closed are the hyperkähler structures, and a closed frame that is not orthonormal is a hypersymplectic structure. The pole triple is the only candidate for a closed frame of quartic growth. It is one exactly when every pole form is without zeros (Proposition 8.3).
3. *Generalizing the hyperkähler results.* The pole kernel \(K_x\colon\Lambda^-_p\to\Lambda^+_x\) is an object at two points and of two chiralities. Its polar decomposition gives an almost hypercomplex structure \(I\) and a distortion \(P\) with values in \(SL(3,\mathbb R)/SO(3)\). The hyperkähler case is \(P=1\), where the kernel is the square of a quaternionic linear map between spinors at the two points, as for the Cauchy–Fueter kernel on flat space (Proposition 8.4); it occurs only on the round sphere. For general \(P\) the twistor bundle of the punctured manifold is still trivialized by the sphere of the other chirality at the puncture, when the kernel has rank three, with a fibre map that is not conformal (Remark 8.5). The algebra of Joyce and Widdows splits: the module structure and the multiplication need only an almost hypercomplex structure; the link with closed forms needs a closed frame; both hold together only for \(P=1\) (Proposition 8.6, Remark 8.7).
4. *Machinery that was used.* The count of polynomial q-holomorphic functions and of polynomial closed self-dual forms gives the Laurent filtration of the forms with poles of higher order, with dimensions independent of the manifold (Proposition 9.1), and explicit polynomial zeros and zero circles with their classes (Proposition 9.2). The classes of the zero set of a pole form add up to zero (Corollary 9.3).

## Predictions and outcomes

All predictions were written in the session's working notes before the corresponding test. P9 to P13 were written after a first run of the exploration for P4 and before their own tests; P14 before its test.

| | Prediction | Outcome |
| --- | --- | --- |
| P1 | Closed self-dual forms with homogeneous polynomial coefficients of degree \(k=0,\dots,3\) have dimensions 3, 8, 15, 24 | Held (check 12a) |
| P2 | \(A(x\mathbf i\bar x)\) is closed for trace-free symmetric \(A\); for the identity the defect is \(6x\mathbf i\); not closed for antisymmetric \(A\) | Held (12c, 12d, 6e) |
| P3 | The unit spinor lift of \(\operatorname{diag}(2,-1,-1)(x\mathbf i\bar x)\) has degree \(+1\) | Held, by two methods (13b, 13c) |
| P4 | Every quadratic closed form without zeros on the sphere has Hopf invariant \(+1\) (held at about two in three; other values were thought possible) | No counterexample in 87 samples; one unresolved sample near the discriminant. A numerical observation, with samples concentrated near two families |
| P5 | \(|y|^{-6}y\,w\,\bar y=G\,w\,\bar G/\Gamma\); \(G\) regular on both sides; derivatives of the pole forms closed, of pole order five | Held (14a, 14b, 12e, with spans of dimension 8 and 15) |
| P6 | For a constant closed frame that is not a similarity the solutions are not a left module | Held (15c); then proved for every constant frame |
| P7 | The sum formula gives 1 on the four-sphere, 0 on the projective plane, 1 for the blow-up of the plane seen in \(\overline{\mathbb{CP}}{}^2\) | Held (arithmetic; Example 8.2) |
| P8 | \(A(x\mathbf i\bar x)+\varepsilon c\) has one transverse zero circle, a Hopf fibre, of class 1 | Held (13d), after a sign in the script was corrected |
| P9 | Bilinear functions q-holomorphic in each variable: dimension 32 | Held (15a) |
| P10 | Symmetric ones 24, antisymmetric ones 8 | Held (15a) |
| P11 | Restriction to the diagonal maps the symmetric ones bijectively onto the quadratic q-holomorphic functions | Held (15b) |
| P12 | q-holomorphic homogeneous polynomials: dimensions 4, 12, 24, 40 | Held (12b) |
| P13 | Bilinear functions with imaginary values: dimension 20 | Held (15a) |
| P14 | In the birth model the born circle is twisted with class 0 and the other circle is untwisted with total class 1 | Held (13f) |

## What was read, and how

- **Atiyah, Hitchin and Singer**, *Self-duality in four-dimensional Riemannian geometry*, Proc. R. Soc. Lond. A 362 (1978), 425–461. Read from the author's copy, Sections 1 to 7 and the first lines of Section 8, as text extracted from the scanned pages. Passages used: Section 1, pp. 428–430, on \(V_\pm\), on \(\Lambda^1\otimes\mathbb C=\operatorname{Hom}(V_+,V_-)\), on \(\Lambda^2_\pm\) as trace-free endomorphisms and on \(P(V_+)\) as the complex structures compatible with metric and orientation; Theorem 4.1, p. 435, with the note quoted by the author, and Remarks 1 and 2 after it; Section 6, pp. 444–445, on the Dirac form of \(d+d^*\); Section 7, Remark 1, p. 452, \(c_2(V_+)=-1\) on the four-sphere. Their twistor space \(P(V_-)\) is \(Z_-\) in the draft.
- **Widdows's thesis.** The web reader returns only the first chapters. The built-in browser shows the file and exposes no text; a screenshot of the viewer was blank; a script to extract the text in the page was refused by the session's safety checks, and no other route was tried. The statements cited from Sections 6 and 7 are the passages that the series checked on 1 December. Chapters 4 to 7 were not read in this round. They were read afterwards from a text supplied by the author; see the addendum at the end.
- **Widdows's paper on the double complex** and **Joyce's paper**: statements returned by the web reader, which for Joyce's paper stops in Section 2.4. Chapter 3 of Joyce's paper, with the multiplication of q-holomorphic functions, was not read; checks 15a and 15b compute the corresponding spaces of bilinear functions directly.
- Everything else is cited through existing records of the series, as listed in the [second receipt](../../../../../references/claude/SOURCE_NOTES_HCX_SECOND_ROUND_20261202.md).

## What the checks verify and what they do not

Groups 12 to 15 of the [script](../../numerics/claude/check_quaternionic_lines.py) verify identities and dimensions on flat space and evaluate Hopf invariants of explicit maps. The Hopf invariant is computed by the Whitehead integral in a radial gauge on a stereographic chart, calibrated on four maps with known invariants. The types of the two zero circles of the birth model are found by following an eigenline numerically. No check concerns a homology sphere. The [exploration](../../numerics/claude/explore_hopf_quadratic.py) is a search: it decides the absence of zeros by sampling and local minimization, and most forms without zeros that it finds are small perturbations of two families.

## Open points

1. Whether the class of an isolated zero of a closed self-dual form is always positive, and whether it is one for every quadratic zero (HCX-K5, HCX-E07).
2. The parity statement of Remark 9.4 for a general ball, and the relation of the integer class to the framing data of a zero circle (handoff to 02 and 03).
3. The equation satisfied by the distortion \(P\), and whether any estimate for it can use simple connectivity (HCX-B04). Without that, \(P\) is a name for the open problem.
4. An independent reading of Chapters 4 to 7 of the thesis, and Chapter 3 of Joyce's paper (HCX-E06). See the addendum.
5. Proposition 9.1 for classes that are not flat near the pole.

## Addendum after the thesis was read

2 December 2026, the same session. The author pasted the text of Widdows's thesis into the conversation with the words "If it makes a difference". It does, in three ways.

**It confirms.** The numbers of Remark 8.7 (2) had been taken from Joyce's dimension formulas and from a direct computation. In the thesis they are structural: the module of linear q-holomorphic functions on \(\mathbb H\) is \(Z\cong U_1\) (Example 5.4.2); \(U_m\otimes_{\mathbb H}U_n\) is \(U_{m+n}\), or four copies of it when both are odd (Theorem 5.2.1); the q-holomorphic polynomials of degree \(k\) are \(S^k_{\mathbb H}Z\) (Example 6.1.8). So \(Z\otimes_{\mathbb H}Z\cong4U_2\) and \(S^2_{\mathbb H}Z\cong3U_2\), with total and primed dimensions \((32,20)\) and \((24,15)\), and \((8,5)\) for the antisymmetric part. The identification of the tensor product with functions of two variables, which the round had not read, is Definition 6.1.6, and the multiplication is restriction to the diagonal. The statement that the real subspace of Joyce's module consists of the functions with imaginary values, which round R01 had from memory, is in Section 6.1. Quillen's dictionary, called a heuristic in the round, is in Sections 4.5 and 5.1: \(U_n\) corresponds to \(\mathcal O(n)\).

**It corrects.** Remark 8.7 said that the algebra and the link to closed forms are available together only where \(P=1\). Sections 6.3 and 6.4 of the thesis treat bundles of augmented modules with connections, and with a connection the link is wider. For an orthonormal frame \(\theta\) with \(d\theta_\ell=a_\ell\wedge\theta_\ell\), the closed self-dual forms are the q-holomorphic sections with imaginary values for a connection \(d+a\) exactly when \(a_1=a_2=a_3=a\). That is the hypercomplex case; \(da\) is then anti-self-dual, in agreement with Theorem 6.4.3, and \(W_+=0\) on the region. This is Proposition 8.8. The sentence in the remark held only for the pole triple itself as the frame.

**It does not bound the distortion.** On flat space, for \(h\) harmonic in the three imaginary coordinates, the triple \(\omega(1+\varepsilon\operatorname{Hess}h)\) is closed, its polar frame is the flat frame, and its distortion is not constant for \(h=x_1x_2x_3\). The session's first conclusion while reading, that the distortion is constant where the polar frame is hypercomplex, was false and was not written into the draft.

Two smaller observations: relative to the polar frame, the trace-free part of \(P\) is the component of the triple in the space \(F_{2,2}\) of Example 7.1.8; and the leading coefficient of order \(k\) at the pole is a section of \(\mathcal O(k,k+2)\) over the quadric of null directions.

### Predictions and outcomes of the addendum

The comparison above was made while reading, with no prediction written before it. The following four were written in the session's notes before the checks were run.

| | Prediction | Outcome |
| --- | --- | --- |
| P15 | Bilinear functions with imaginary values, q-holomorphic in each variable: 15 symmetric, 5 antisymmetric | Held (15d) |
| P16 | Linear functions with values in the symmetric \(3\times3\) matrices whose columns are imaginary and q-holomorphic: dimension 12; the Hessians of the harmonic cubics give 7 of them | Held (15e) |
| P17 | Flat frame rotated about the first axis by the angle \(x_0+2x_1x_2\): Lee forms \((0,a,a)\) with \(a=\pm I_1d\varphi\); the first structure integrable, the other two not | Held (15f) |
| P18 | A real self-dual form has the coordinate \(-f/3\) along \(\Psi\); the trace-free symmetric part of a triple lies in \(Y\) | Held (15g) |

### How the thesis was read

The pasted text is an extraction of the Oxford file. Formulas are damaged in places and were read from context, and there are no page numbers. No file was stored and nothing of the text was copied into the repository. The session that read it had written the statements it compared, so the reading is not independent. Chapter 3 of Joyce's paper and Quillen's paper remain unopened. Two standard facts in the proof of Proposition 8.8 are given with their arguments and without a source: an orthonormal frame is hypercomplex exactly when its three Lee forms agree, and a hypercomplex structure in dimension four has \(W_+=0\).
