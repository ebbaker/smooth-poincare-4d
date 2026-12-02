# HCX-E06 — Quaternionic algebra and the realized pole space

2 December 2026, for Edward B. Baker III. Independent reading of the frozen
[R03 request](REQUEST_R03_E05_E07_20261202.md) and
[draft](../../manuscript/quaternionic_lines_and_hypercomplex_forms.tex) at
`273b32711d0171b65d4b7fadfbbd292b512460f5`. OpenAI Codex, GPT-6 family.
The exact model variant and effort were unavailable to this reader. This
is a passage-level audit of Proposition 8.6, Remark 8.7 and Proposition 8.8,
with local smooth Riemannian proofs and an actual round pole-space check.
Left quaternionic multiplication gives positive chirality. Write
\(\theta_i=g(I_i\,\cdot,\cdot)\), of ordinary two-form length \(\sqrt2\),
and \(I_i\alpha=-\alpha\circ I_i\) on covectors.

## Proposition 8.6

**(1) Confirmed.** The map \(q\otimes\alpha\mapsto q\cdot\alpha\) is left
\(\mathbb H\)-linear, using the \(I_i\) on \(T^*U\). Thus
\(D_I f=df_0+\sum_i I_i df_i\) is left-linear for constant scalars, even
for an almost hypercomplex frame. Its symbol at \(\xi\ne0\) sends the
standard real basis of \(\mathbb H\) to
\((\xi,I_1\xi,I_2\xi,I_3\xi)\), a scaled orthonormal basis.
The identity \(*(\alpha\wedge\theta_i)=I_i\alpha\) verifies the claimed
closedness formula on imaginary functions. In the product of two regions
the two equations act on the two tangent factors. On the diagonal the
chain rule adds them. Joyce formulates the construction on hypercomplex
manifolds. This proof also supplies its first-order version for a fixed
smooth almost hypercomplex frame. The polar frame of the draft is
available on \(X_+\). [Joyce, §3.1, (14)–(15) and Lemma 3.1.1, pp. 27–29](https://arxiv.org/pdf/math/0010079#page=28) ·
[Widdows, §6.1 and §6.2, (6.4), (6.6)–(6.7), pp. 84–87](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=89)

**(2) Correct the sign and normalization.** With the ordinary form
metrics, the adjoint of \((d^*,d^+)\) is
\((\phi,\eta)\mapsto d\phi+d^*\eta\), and its imaginary kernel is the
closed self-dual forms. In the given frame the expression is
\[
df_0-\sum_i I_i\,df_i-\sum_i f_i*d\theta_i,\qquad
\eta=\sum_i f_i\theta_i .
\]
The change \(\eta\mapsto-\eta\) matches the principal part to \(D_I\).
For example, the flat function \(x_0\mathbf i-x_1\) solves \(D_I f=0\)
while \(d(-x_1)+d^*(x_0\theta_1)=-2\,dx_1\). Therefore the three
operators agree at a closed orthonormal frame after this identification.
In addition, \(d^+d^*=\tfrac12\Delta\) on self-dual forms, since the
Hodge star interchanges \(dd^*\) and \(d^*d\) on two-forms. The raw
composition has diagonal \((\Delta,\tfrac12\Delta)\). One Dirac
normalization is \((d^*,2d^+)\) with the form summand given half its
ordinary squared norm. Its adjoint is then still \(d+d^*\) on the stated
summands and the composition is \((\Delta,\Delta)\). The first-order
operators make sense without spin. The spinor description is an
identification of those tensor operators after the chirality, signs and
weights are chosen. [Earlier AHS §6, pp. 444–445 reading receipt](../../../../../references/claude/SOURCE_NOTES_HCX_SECOND_ROUND_20261202.md)

**(3) Confirmed with the nonzero scaling convention.** For the closed
frame the symbol is obtained by composing the frame symbol with
\(1\oplus K\), where \(K\) expresses its columns in an orthonormal basis.
The diagonal argument and the imaginary closedness statement follow
directly. In the constant flat case let \(E=s\oplus K\), \(s\ne0\).
The linear solutions \(c e_m x_0-c x_m\) of \(D_R\) show that every
constant real-linear endomorphism of values preserving the kernel
commutes with right multiplication by \(e_m\). Applying this to
\(EL_qE^{-1}\) shows that left invariance is equivalent to
\(s^{-1}E\) being a unital quaternion algebra automorphism, or
\(K=sR\) for \(R\in SO(3)\). For oriented frames take the positive
scaling. This argument concerns the kernel in the tested constant-frame
case.

## Remark 8.7 and the pole-space test for K4

**(1) Correct the evaluation and the claimed realization.** The residue
\(\mathcal H_p(c)\simeq\Lambda^-_p\) identifies the abstract pair
\((\mathbb R\oplus\mathcal H_p(c),\mathcal H_p(c))\) with the tensor unit
\((\mathbb H,\operatorname{Im}\mathbb H)=U_0\), after transporting the
algebra action. Here the real vector subspace is the three-dimensional
space of *imaginary* quaternions. In any fixed quaternionic frame
\(A'=\{f\in A:f(x)\in\operatorname{Im}\mathbb H\text{ for every }x\}\)
for Joyce's module of q-holomorphic functions. It is the distinguished
real subspace of \(A\). Left-linearity together with preservation of the
distinguished subspace is required of an AH-morphism. Evaluation on
genuine q-holomorphic functions satisfies these conditions and respects
the Joyce product. [Widdows, Definitions 4.1.1 and 5.1.3, pp. 43, 66, and Lemma 6.1.1, pp. 80–81](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=48) ·
[Joyce, Definitions 1.1.1–1.1.2 and Lemma 1.1.5, pp. 4–6, Definition 2.1.2, p. 20, and §§3.2, 3.4, pp. 29–32, 35](https://arxiv.org/pdf/math/0010079#page=4)

The residue-based evaluation \(1\oplus K_x\) is a real map of pairs. On
\(X_+\), write \(K_x=\lambda I_xP_x\). As a map of **ordinary unital
real quaternion algebras** it is multiplicative exactly when \(\lambda=1\)
and \(P_x=1\) in the chosen scales. The normalized
\(1\oplus\lambda^{-1}K_x\) is an ordinary algebra isomorphism exactly
when \(P_x=1\). In fixed quaternion coordinates an AH-unit morphism from
\(\mathbb H\) to \(\mathbb H\) is the identity, since \(T(q)=qT(1)\).
An ordinary quaternion automorphism rotating the imaginary basis is
equivariant for a corresponding rotation of the scalar action.

For the realization, let \(U\subset X\) be a nonempty region with a
hypercomplex frame \(\theta\) and common Lee form \(a\). Write \(f_w\)
for the imaginary coefficients of the actual pole form of residue \(w\)
in that frame, and \(S=\{f_w\}\subset(P_I^a)'\) for the resulting real
subspace. The restriction to \(U\) is injective. Indeed, a closed
self-dual form has \(d\omega=d^*\omega=0\). If it vanishes on \(U\), the
strong unique continuation theorem for forms applies on the connected
smooth Riemannian \(X\), and the residue is zero. When \(a=0\), this
gives an injective real map of pairs \((t,w)\mapsto t+f_w\) into
\((P_I,P_I')\). It is an AH-embedding with its stated unit and fixed
marking exactly when \(f_w\) is the corresponding constant imaginary
quaternion for each \(w\), since \(T(q)=qT(1)\).
[Aronszajn–Krzywicki–Szarski, theorem, Ark. Mat. 4 (1962), pp. 417–453](https://doi.org/10.1007/BF02591624) ·
[Joyce, Definition 1.1.2, p. 4, and Definition 3.2.1, pp. 29–30](https://arxiv.org/pdf/math/0010079#page=29)

More generally on connected \(U\) with scalar connection \(d+a\), an
AH-map \(T:U_0\to P_I^a\) must be \(T(q)=qs\). The three conditions
\(e_i s\in\operatorname{Im}\mathbb H\) force \(s=T(1)\) to be real.
The section equation then gives \(ds+sa=0\). A nonzero such map makes
\(s\) nowhere zero by the ODE along curves and forces
\(a=-d\log|s|\). To have distinguished image \(S\) the pole columns must
be \(s\) times one fixed marked quaternionic basis. This condition
requires more than pointwise similarity. The inclusion of real vector
spaces and its dimension give no AH-product on \(S\).

**Actual flat constant control.** Take the round conformal \(S^4\),
hold the oriented stereographic end \(x\in\mathbb H\), and mark residues
so the pole form of \(w\in\operatorname{Im}\mathbb H\) is the constant
Euclidean form \(\omega_w\). These constants pull back with the specified
order-four pole and exhaust the three-dimensional space. In the
Euclidean frame their coefficients are the constants \(w\). Thus the
real pair embeds as the constant \(U_0\) and its Joyce tensor product is
the unit identification \(U_0\otimes_{\mathbb H}U_0\simeq U_0\).

On the same pole space and with the same end, work on
\(U=\{1<|x|<2\}\) in the closed orthonormal frame
\(\theta_i=F^*\omega_i\) of \(F^*g_{\rm E}\) for
\(F(x)=x^{-1}\). The derivative \(-x^{-1}v x^{-1}\) is
orientation preserving and a similarity of scale \(\rho=|x|^{-2}\).
For \(u=x/|x|\),
\(\theta_i=\rho^2\omega_{u e_i\bar u}\), so the **actual** pole
coefficients are \(f_w(x)=\rho^{-2}\bar u w u\). These are q-holomorphic
in the new closed frame, and every \(w\mapsto f_w(x)\) is a positive
similarity. The coefficients vary and the real map of pairs remains
injective. Its primed image consists of nonconstant functions except
for zero, which rules out the proposed unital AH realization. This
calculation retains the same conformal class and the actual pole space.

**(2) Confirm the dimensions and qualify the tensor comparison.**
\(Z\simeq U_1\), \(Z\otimes_{\mathbb H}Z\simeq4U_2\), and
\(S^2_{\mathbb H}Z\simeq3U_2\) follow from the cited primary results.
The total/primed dimensions are \((32,20)\), \((24,15)\), and
\((8,5)\) for the antisymmetric summand. More generally \(U^{(k)}\)
has total/primed real dimensions \(2(k+1)(k+2)\) and \((k+1)(k+3)\).
For the Laurent filtration of Proposition 9.1 it is the **successive
quotient** that has the primed dimension for degree \(k\), under the
flat-near-\(p\) hypothesis. The whole filtered space has the sum of
these dimensions. This gives homogeneous model information and no
identification of realized global products. [Widdows, Theorem 5.2.1, p. 71, Example 5.4.2, p. 77, and Example 6.1.8, p. 85](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=76) ·
[Joyce, Theorem 1.2.6 and Proposition 1.2.8, pp. 13–15, and Examples 4.1.1–4.1.2 and 4.1.4, pp. 41–44](https://arxiv.org/pdf/math/0010079#page=13)

Joyce's \(A\otimes_{\mathbb H}B\) has a canonical injection into
functions of two variables. Its elements contract the two evaluation
functionals. For finite-dimensional AH-submodules it is an
isomorphism onto functions whose slices lie in the two designated
submodules, as in the linear-polynomial case. The two-variable
injection alone gives no injectivity after restricting to the diagonal.
For symmetric bilinear functions polarization recovers the two-variable
function from the diagonal, and differentiating a homogeneous
q-holomorphic quadratic produces the required linear slices. Joyce's
multiplication is restriction to the diagonal after the tensor map.
This product is symmetric, and arbitrary pointwise quaternion products
give a different operation. For example, on flat \(\mathbb H\) the
imaginary function \(f=x_0\mathbf i+x_2\mathbf k\) solves \(D_R f=0\);
its ordinary square is the nonconstant real function
\(-x_0^2-x_2^2\), which fails the q-holomorphic equation. [Joyce, Proposition 3.2.2, Definition 3.2.4 and Theorem 3.2.5, pp. 30–32](https://arxiv.org/pdf/math/0010079#page=30) ·
[Widdows, Definition 6.1.6, (6.2)–(6.3), and Theorem 6.1.7, pp. 84–85](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=89)

**(3) Confirm the potential with the sign above.** In the flat frame
the real part of \(4\bar\delta\) on functions is \(D_I\). To get that
formula from \(A=d\phi+d^*\eta\) use
\(\eta=-\sum_i h_i\theta_i\) and \(\phi=h_0\).
The covariant identity \(d^\pm A=d^\pm d^*\eta\) follows from \(d^2=0\).
[Widdows, Lemma 6.2.3 and Proposition 6.2.4, p. 87](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=92)

**(4) Confirm the algebraic splitting. Qualify the differential
import.** In the positive frame the self-dual degree-two part splits
into \(F_{2,2}\simeq Y\) and the line \(\mathbb H\Psi\), with
\(\Psi=\sum_i e_i\theta_i\). For \(Q=\sum q_i\theta_i\), the line
component is \(-\tfrac13(\sum_i q_i e_i)\Psi\). For the symmetric
\(P\), the cross terms in \(\sum_{i,m}P_{im}e_me_i\) cancel, leaving
\(-\operatorname{tr}P\). This proves the asserted distortion
decomposition, pointwise also in an almost hypercomplex frame. The
four-dimensional real complex is the self-dual/anti-self-dual
decomposition. Widdows's quaternion-valued differential complex is on
a hypercomplex manifold and uses its torsion-free Obata connection and
ordinary exterior derivative. Its square-zero relations do not
establish the draft's last sentence for the Levi–Civita coefficient
bundle. In a moving frame Levi–Civita need not preserve the specified
left quaternion action. A generic identification of the projected
operators and their squares with the twisted Dirac/twistor operators
requires a separate derivation. A parallel hyperkähler frame has the
stated trivial positive coefficient connection locally.
[Widdows, double-complex paper, Definition 4.4 and Example 4.6, pp. 13–15](https://arxiv.org/pdf/math/0012062#page=13) ·
[Widdows thesis, Examples 5.4.1 and 7.1.8, pp. 76 and 105, and Theorem 7.1.5, p. 103](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=108)

**(5) Confirm as a representation of the abstract modules.** Widdows
relates \(U_{2n}\) to \(\mathcal O(2n)\) and \(U_{2n-1}\) to
\(\mathcal O(2n-1)\otimes\mathbb H\) with its real structure. For even
index \(k\), \(U_k'\) has the real form of
\(H^0(\mathcal O(k+2))\) as its representation. Via the marked residue,
the complexified order-four pole space is the \(k=0\) representation
on \(Z_{-,p}\). This identifies representation spaces and does not
supply a multiplication on the realized pole space. Quillen was
checked through Widdows's presentation. [Widdows, §4.5.1, (4.13), p. 59, and §§5.1.4–5.1.5, Definition 5.1.3 and (5.7), pp. 66–68](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=64)

## Proposition 8.8 and Remark 8.7(6)

**(1)–(2) Confirmed.** Wedge by each \(\theta_i\) is an isomorphism
from one-forms to three-forms, and the Hodge identity used in
Proposition 8.6 gives the closedness equation. Relative to \(I_1\),
\(\sigma=\theta_2+i\theta_3\) spans the \((2,0)\) line. The
\((1,2)\) component of \(d\sigma\) measures the Nijenhuis tensor in
complex dimension two. Writing \(\sigma\) as a local product of two
\((1,0)\) forms makes the two coefficients of that component exactly
the two \((0,2)\) obstructions to involutivity. In the Lee formula
the component is
\(\tfrac12(a_2-a_3)^{1,0}\wedge\bar\sigma\), which vanishes exactly
when \(a_2=a_3\). Applying this to all three structures gives the
common Lee condition. Once \(a\) is common, \(d\theta_i=a\wedge\theta_i\)
holds for every constant \(SO(3)\) rotation of the frame, which also
gives integrability for the entire sphere of structures.
[Boyer, Theorem 2, Lemma 1 and (2.3), pp. 161–162](https://doi.org/10.2307/2046051) ·
[Dunajski, §1, Proposition 1, p. 1, convention \(A=-a\)](https://arxiv.org/pdf/math/9808137#page=1)

**(3) Confirmed at the stated operator scope.** A left-linear
endomorphism of \(\mathbb H\) acts by right multiplication. It
preserves the imaginary subspace only when its multiplier is real.
Thus AH-connections in this fixed trivial bundle have the form
\(d+a\), and their real and imaginary components have the same
connection term. Equality of the imaginary operators forces
\(I_i(a_i-a)=0\) for every \(i\), hence \(a_i=a\).
The curvature is \(da\), and \(d^2\theta_i=0\) implies
\(da\wedge\theta_i=0\) for each \(i\); hence \(da\) is anti-self-dual.
Widdows proves that on an integrable hypercomplex manifold an
AH-connection defines the compatible sphere of holomorphic structures
exactly when its \((0,2)\) curvature vanishes for every complex
structure in that sphere. In this dimension the intersection of
their real \((1,1)\) spaces is \(\Lambda^-\), which gives the stated
curvature criterion. The section equation is his (6.12).
[Widdows, Definition 6.3.4, p. 91, Proposition 6.4.2 and Theorem 6.4.3 with proof, pp. 93–94, and Definition 6.4.7, p. 95](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=96)

The diagonal statement with one unweighted factor and one weighted
factor is valid by the chain rule. In the AH-bundle construction the
tensor connection adds the real one-forms. Thus the mixed product has
target \(P_I^a\), and the product of two \(P_I^a\) factors has target
\(P_I^{2a}\). This is a product of compatible sections with the specified
tensor connection. An identification back to the original pole space
would require a gauge and a separate argument controlling the pole and
global matching. [Widdows, Lemma 6.3.5, pp. 91–92, Theorem 6.4.11 and Definition 6.4.12, pp. 98–99](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=97)

For the Weyl claim, the torsion-free Obata connection preserves the
three \(I_i\). They determine a conformal class in real dimension
four, so it is Weyl for \(c\) and flat on the bundle of positive
skew endomorphisms spanned by the \(I_i\). The corresponding Weyl
curvature block has trace-free symmetric part \(W_+\), which therefore
vanishes. Boyer's separate twistor proof gives the same conclusion in
the orientation induced by the structures. \(W_+=0\) here is a
necessary condition for the hypercomplex frame. [Boyer, Theorem 2 and proof, p. 161](https://doi.org/10.2307/2046051) ·
[Apostolov–Gauduchon, §3.1, pp. 214–215, Weyl-connection proof and curvature conditions](https://www.numdam.org/item/ASNSP_2002_5_1_1_203_0.pdf#page=12)

**(4) Confirmed.** On the Euclidean frame each Hessian column is
the imaginary gradient of a harmonic function \(u=\partial_m h\).
The real and imaginary parts of its \(D_R\) are \(-\Delta u\) and
the curl, both zero. The trace-free, nonconstant Hessian of
\(x_1x_2x_3\) gives the stated nonconstant distortion on a ball of
positivity. This is a local example of a closed frame.

## Disposition and source receipt

Retain the Lee-form characterization, the module and diagonal
calculations, and the dimensions with their stated hypotheses. Correct
the normalization and sign in Proposition 8.6(2), distinguish the two
algebras and the realized embedding in Remark 8.7(1), and narrow the
last differential assertion in 8.7(4) to an established identification.
The available product maps do not give a new constraint on the actual
global \(\mathcal H_p(c)\) by this mechanism. The flat constant case
exhibits a realization, and the alternate flat frame refutes its
deduction from dimension and pointwise similarity alone. These
first-order and representation arguments require no simple
connectivity. They apply under the same local hypotheses on the
spun Poincaré homology sphere and the Higman-group homology sphere.
They give no mechanism to impose the needed global hypotheses on an
unknown smooth homotopy sphere and do not change the first unproved
implication. Return these findings to HCX-B03.

The Widdows reading used the 124-page Oxford DPhil PDF (submitted Hilary
Term 2000, title-page date 5 June 2006); the PDF page number is the
printed number plus five. Joyce is arXiv:math/0010079v1, 9 October
2000, with printed pages cited above. Widdows's double-complex paper is
arXiv:math/0012062v1. These were direct primary-PDF passage readings on
2 December 2026, together with the indicated Dunajski and
Apostolov–Gauduchon PDFs and the publisher-text reproduction of Boyer.
For Aronszajn–Krzywicki–Szarski the introduction's theorem statement
was checked on the primary scan. The earlier AHS receipt supplied
the section pointer, and the operator signs and squared normalization
were computed above. No source file was retained and no byte hashes
were taken. The computations in this return are analytic.
