# The hypercomplex form of the filling test: record of round R02

1 December 2026, America/New_York. Prepared for Edward B. Baker III by Claude (Anthropic, model `claude-fable-5-2`, Cowork session, reasoning effort max as configured, no subagents), acting as lead of SP4-TAM for this round at the author's request. Repository at `ba6e4e5f`, with the uncommitted files of round R01. Inputs: the [manuscript of R01](../../manuscript/removal_of_a_puncture.tex), Section 5 and Section 8 of the [08/02 manuscript](../../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/README.md), the appendix on quaternionic potentials of the [08 manuscript](../../../08_last_circle_proof/manuscript/quaternionic_boundary_potentials.tex), and Section 1 of the [master manuscript](../../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex). The full proofs are in Section 7 of the [draft manuscript](../../manuscript/removal_of_a_puncture.tex); this note records the round.

## 1. Question

After Theorem 1.5 was placed in the master manuscript the author asked whether it has a version with a hypercomplex-valued form, perhaps one that represents the twistor fibration, and asked for an additional theorem from that point of view if not. Theorem 1.5 had no such version: it uses one real one-form and one complex structure.

No predictions were written before the result. The round was opened by the question and went straight to statements. This departs from the register's format and is recorded as such.

## 2. Three readings of the question

1. *The curvature seen by all complex structures of a chart.* A real two-form \(F\) on the quaternions has a quadratic form with values in \(\operatorname{Im}\mathbb H\), namely \(v\mapsto F(v,\mathbf iv)\mathbf i+F(v,\mathbf jv)\mathbf j+F(v,\mathbf kv)\mathbf k\). The complex structures \(J_u\) (left multiplication by a unit imaginary \(u\)) are the points of the twistor line.
2. *The hypercomplex form of the potential.* The series already uses the quaternion-valued one-form \(\mathcal A=A-\sum_j(I_jA)\,e_j\) and quaternionic potentials \(\Psi\) (08 manuscript, appendix; 08/02 manuscript, Section 5).
3. *Three forms at once.* The pole space of the master manuscript has dimension three, and its sphere map is a chart of the twistor fibre where it has rank three.

The round gives one statement for each and connects them.

## 3. Results

All are project statements, *working*, with no independent reading. Numbers are those of the manuscript.

**Lemma 7.1 (tamed disc).** Write \(F(v,w)=\langle fv+vg,w\rangle\) with \(f,g\in\operatorname{Im}\mathbb H\), the self-dual and anti-self-dual halves. Then \(F(v,\mathbf iv)\mathbf i+F(v,\mathbf jv)\mathbf j+F(v,\mathbf kv)\mathbf k=|v|^2f+vg\bar v\) and \(F(v,J_uv)=\langle u,|v|^2f+vg\bar v\rangle\). So the image of the unit sphere is the round sphere with centre \(f\) and radius \(|g|\); \(F\wedge F=2(|f|^2-|g|^2)\,dV\); and \(F\) tames \(J_u\) exactly when \(\langle u,f\rangle>|g|\). The tamed set is the open disc of the twistor line with centre \(f/|f|\) and angular radius \(\arccos(|F^-|/|F^+|)\), nonempty exactly when \(F\wedge F>0\).

**Remark 7.2 (potentials).** With \(a=A_0+A_1\mathbf i+A_2\mathbf j+A_3\mathbf k\), the hypercomplex form is \(\mathcal A(v)=a\bar v\), so \(d\mathcal A=da\wedge d\bar x\). Its real part is \(dA\) and its self-dual part is \(-(\tfrac12\operatorname{div}A+f)\,\Omega\). For \(a=D_R\Psi\): \(\operatorname{div}A=\Delta\operatorname{Re}\Psi\), \(f=\tfrac12\Delta\operatorname{Im}\Psi\) and \((d\mathcal A)^+=-\tfrac12(\Delta\Psi)\,\Omega\). In the encoding of the 08/02 manuscript, \(-2f=\operatorname{Im}D_L\bar a\) and \(-2g=\operatorname{Im}D_R\bar a\). For the standard primitive of \(\omega_u\) one gets \(\mathcal A=\tfrac12\,u\,x\,d\bar x\) and \(d\mathcal A=-u\,\Omega\).

**Proposition 7.4, Corollary 7.5 (canonical extension).** A closed two-form \(\varphi\) on a punctured ball that tames some \(J_u\) has exactly one extension to a closed current \(\varphi^\natural\) on the ball whose pairings with test forms cut off at scale \(\delta\) tend to zero. The extension is linear in \(\varphi\) and does not depend on \(u\); its regularizations \(\varphi^\natural*\varrho_\epsilon\) tame every \(J_u\) that \(\varphi\) tames. For \(u=\mathbf i\) they are the forms built in the proof of the removal theorem.

**Theorem 7.6 (simultaneous removal).** If \(\varphi_1,\varphi_2,\varphi_3\) are closed on the punctured ball and \(\sum_au_a\varphi_a\) tames \(J_u\) for every \(u\), the three can be changed inside a small ball into closed forms on the ball with the same property.

**Theorem 7.8 (twistor sections).** Let \(A\) be a twice-punctured solution on an integral homology four-sphere and \(J\) an orthogonal complex structure on a punctured ball about \(q\) in some smooth chart. If \(dA\) tames \(J\) there, then \(J\) extends over \(q\), the puncture fills, and \(M\cong S^4\). Nothing is assumed about \(J\) at \(q\).

**Theorem 7.10 (triples).** Twice-punctured triples (one-forms with values in \(\operatorname{Im}\mathbb H\), standard hyperkähler end, every component of positive square) exist on every integral homology four-sphere. If \(\langle u,d\mathbf A(v,uv)\rangle>0\) for all \(u\) and \(v\ne0\) on a punctured neighborhood of \(q\) in a chart, the triple fills. The three curvatures of a filling triple are a basis of the pole space of a conformal class on \(M\), every nonzero pole form is zero-free, the sphere map is a global chart of the twistor fibration, and \(M\cong S^4\).

The statement in the master manuscript is Theorem 1.6.

## 4. How the proofs go, and what was tried first

*Canonical extension.* The first attempt was to show that a triple as in Theorem 7.6 is integrable near the puncture, so that extension by zero and convolution would do. Positivity gives integrability of the anti-self-dual coefficient matrix and of the symmetric part of the self-dual one. It gives nothing for the antisymmetric part, and closedness determines that part only through a singular integral. The attempt was abandoned for a statement that needs no integrability: the \((2,0)\) part of one form extends as a distribution \(f_1+H\), where \(f_1\) is a second derivative of a Newtonian potential of the \((1,1)\) part and \(H\) is holomorphic, and the mass bound \(\mu(B_r)\le Cr^2\) gives the scale estimate \(|\langle f_1,\eta_\delta b\rangle|\le C\delta^2\). Uniqueness under the scale condition is one line, and it is what makes the extension linear and independent of the complex structure.

*Twistor sections.* The image of the section is a complex surface in an open subset of \(\mathbb{CP}^3\). Shiffman's theorem makes its closure analytic, because the twistor line of \(q\) has zero three-dimensional Hausdorff measure. Its line bundle has degree one on twistor lines. So either the closure meets the line of \(q\) in one point transversally, and \(J\) extends, or it contains that line. In the second case the closure is smooth along the line, which has self-intersection one in it. A metric of positive curvature on the line bundle of that line gives a strictly plurisubharmonic exhaustion toward \(q\), and its level sets are weakly convex cuts in the sense of Proposition 8.2 of the 08/02 manuscript, which excludes them.

Two things were tried and dropped here. A local exclusion of the second case is impossible: the pull-back of the flat Kähler form by quaternionic inversion tames the inverted structure \(J_{x\mathbf ix^{-1}}\) on a punctured ball. And minus the logarithm of the distance to the twistor line in \(\mathbb{CP}^3\), restricted to the surface, need not be plurisubharmonic, because the pull-back of the area form of the pencil of planes through the line stays bounded on the surface and can exceed the Fubini–Study form in some directions; the metric on the line bundle of the line inside the surface replaces it.

*Triples.* Existence repeats the proof of Theorem 2.2 of the 08/02 manuscript with three forms: the frame transports the three constant forms, and the relation "every nonzero combination of the three exterior derivatives is nondegenerate" is open and invariant under diffeomorphisms.

## 5. Checks

[`check_hypercomplex_form.py`](../../numerics/claude/check_hypercomplex_form.py) with [output](../../numerics/claude/run_hypercomplex_form.txt): the conventions for \(\omega_u\), \(\bar\omega_u\) and \(J_{\mathbf i}=J_0\); the identity of Lemma 7.1 symbolically and its range numerically; the Pfaffian; \(\Omega(v,uv)=|v|^2u\); the Fueter identities; the matrix form of the triple condition and the Gram matrix; the equation for the \((2,0)\) part; the kernel \(\partial^2|x|^{-2}/\partial z_k\partial z_l\); the polar model and the formula for the inverted structure; and the identities of Remark 7.2. All pass. They test formulas and conventions, not the theorems.

## 6. The two rules

*Bearing.* The first unproved implication is the existence, on an input not known to be standard, of a solution whose disc bundle contains a holomorphic section near \(q\), or of a triple with the inequality of Theorem 7.10. Its standing did not change. The round is a lemma: it widens the local test and gives it a form in the language of the pole space.

*Negative controls.* Everything runs on the spin of the Poincaré sphere and on a homology sphere with Higman's group. Triples exist there. What fails there, for every solution, chart and ball, is the existence of a complex section in the disc bundle, and the triple inequality.

## 7. Sources

Read through a web reader on 1 December 2026: Salamon and Viaclovsky, arXiv:0704.3422, introduction and Theorem 1.3 (an orthogonal complex structure of class \(C^1\) off a closed set of zero one-dimensional Hausdorff measure in \(\mathbb R^4\) is conformally constant; either constant or defined exactly off one point). Their Section 2.6 on surfaces and structures was not in the rendering read. Shiffman's theorem was taken from citations of it; the paper was not opened. McDuff's theorem enters through Proposition 8.2 of the 08/02 manuscript and was not read in the primary source. Donaldson's paper on two-forms was not opened. The [receipt](../../../../../references/claude/SOURCE_NOTES_TAM_CVX_FIRST_ROUND_20261201.md) has the records.

## 8. Open

1. An independent reading of Section 7, with the primary texts (task TAM-E11).
2. Theorem 7.8 for a metric near \(q\) that is not conformally flat. The twistor space is then not a complex manifold. For a metric with vanishing self-dual Weyl tensor it is, and the argument may go through; this was not examined.
3. The centre section. Every solution has the orthogonal almost complex structure with twistor point \(f/|f|\), which it tames with the largest margin; it is not integrable in general. Whether the Frobenius defect of twistor sections studied in the first series bounds the distance from the disc bundle to a holomorphic section was not examined (task TAM-B06).
4. Whether a triple whose components satisfy the one-form test separately, for unrelated charts, fills as a triple.
5. Whether a filling triple can be deformed to the flat one. This is Donaldson's question for hypersymplectic structures, here on the puncture with the flat end.
