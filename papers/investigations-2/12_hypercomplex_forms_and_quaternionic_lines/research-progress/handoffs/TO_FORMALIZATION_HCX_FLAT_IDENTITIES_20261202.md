# HCX-E04 · Formal statement request for the flat quaternionic dictionary

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI
Codex assistance. The runtime identifies GPT-6. Exact serving variant and
effort unavailable. The [issued packet](REQUEST_R03_E01_E04_20261202.md)
specifies the Sol 6.2/ultra routing. The input is
`273b32711d0171b65d4b7fadfbbd292b512460f5` and the targets are
Propositions 2.2, 2.4, 3.1$1$, 3.2 and identity (4.1) of the [HCX
draft](../../manuscript/quaternionic_lines_and_hypercomplex_forms.tex).
This is statement intake for the existing formalization owners. The result
is local and leaves the marked end and its literal primitive in the
[relative problem](../../../../../formalization/investigations-2/brainstorm/notes/02_MARKED_RESTRICTION_20261201.md).

## Common types and signs

Use $E=\mathbb H$ over $\mathbb R$, with ordered orthonormal basis
$e_0=1,e_1=\mathbf i,e_2=\mathbf j,e_3=\mathbf k$, Hamilton multiplication,
conjugation $\bar a$, inner product $\langle v,w\rangle=\operatorname{Re}(v\bar w)$,
and $dV=e^{0123}$. Write $e^{ab}=e^a\wedge e^b$, including $e^{31}=-e^{13}$.
Let $L_a(v)=av$ and $R_b(v)=vb$. For imaginary $u$ use the actual alternating forms
$\omega_u(v,w)=\langle L_uv,w\rangle$ and
$\bar\omega_u(v,w)=\langle R_uv,w\rangle$. The bar on $\bar\omega$ is a label.
The respective rows for $u=e_1,e_2,e_3$ are
$$
 (e^{01}+e^{23},\,e^{02}-e^{13},\,e^{03}+e^{12}),\qquad
 (e^{01}-e^{23},\,e^{02}+e^{13},\,e^{03}-e^{12}).
$$
They have star signs $+$ and $-$, respectively. For any real alternating
two-form $F$, take its unique imaginary halves $f,g$ from
$F(v,w)=\langle fv+vg,w\rangle$. The chiral projections are $(F\pm *F)/2$.
Unit halves correspond to forms of norm $\sqrt2$ in the standard wedge metric,
or norm one in the HCX coefficient metric. In particular
$F\wedge F=2(|f|^2-|g|^2)dV$. These are the conventions of [investigation
10, §7.1, Lemma 7.1 and Remark 7.2](../../../10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex).
The coordinate order is $01,02,03,12,13,23$. Reversing orientation for
the same metric exchanges the two star signs. The Euclidean star in
the formulas always uses the displayed orientation.

## Requested statements

### Proposition 2.2 · The two actions

1. On any oriented real Euclidean four-space $V$, define $H_\pm$ as
   $\mathbb R\operatorname{id}\oplus\{\alpha^\sharp:*\alpha=\pm\alpha\}$,
   with $\langle\alpha^\sharp v,w\rangle=\alpha(v,w)$. They are real
   subalgebras of $\operatorname{End}_{\mathbb R}V$ under composition.
   In a positive isometric identification $V\cong E$, they are the
   images of $L$ and $R$. Adjoints give conjugation and
   $A A^*=A^*A=|A|^2\operatorname{id}$. The map $a\mapsto L_a$ is a real
   algebra isomorphism onto $H_+$. For the raw coordinates of $H_-$,
   $R_aR_b=R_{ba}$, so $b\mapsto R_b$ is a real algebra isomorphism from
   $\mathbb H^{\mathrm{op}}$. An isomorphism from $\mathbb H$ itself is
   $b\mapsto R_{\bar b}$. Retain $R_u$, with the unbarred imaginary $u$,
   in the definitions of $\bar\omega_u$ and of the planes below.
2. The two subalgebras commute, and the multiplication map
   $H_+\otimes_{\mathbb R}H_-\to\operatorname{End}_{\mathbb R}V$,
   $A\otimes B\mapsto AB$, is an algebra isomorphism. The 16 maps
   $L_{e_a}R_{e_b}$ have Hilbert–Schmidt Gram matrix $4I_{16}$.
3. The imaginary unit spheres of $H_\pm$ are precisely the orthogonal
   complex structures inducing the given and opposite orientations,
   respectively. For each $v\ne0$, evaluation $A\mapsto A(v)$ is a
   real linear isomorphism from either algebra to $V$. The unique
   $A$ taking $v$ to $w$ has norm $|w|/|v|$ and is $L_{wv^{-1}}$
   or $R_{v^{-1}w}$, respectively. Equivalently $V$ is a left rank-one
   module over either endomorphism algebra, and in the coordinates for the
   second action it is a right rank-one module over the ordinary $\mathbb H$.
4. The pointwise statements transport by conjugation under positive
   orthonormal frame changes. On an oriented smooth Riemannian four-manifold
   the resulting algebra subbundles are smooth and depend only on the
   orientation and the conformal class. For $g'=\lambda^2g$, the star
   on two-forms stays the same and $\sharp_{g'}=\lambda^{-2}\sharp_g$
   on the alternating forms regarded as skew maps, preserving each image.

### Proposition 2.4 · Quaternion-valued covector

For $A\in V^*$ real and $v\in V$, define
$$
 \mathcal A_A(v)=A(v)\operatorname{id}+\sum_{\ell=1}^3 A(J_\ell v)J_\ell
 \quad\in H_+ ,
$$
using an oriented orthonormal basis of imaginary units in $H_+$ in its
coefficient norm. In $E$, with $a=A^\sharp$, this is $L_{a\bar v}$.
Prove frame independence and $\mathcal A_A(v)(v)=|v|^2A^\sharp$. For $v\ne0$
this characterizes $\mathcal A_A(v)=|v|^2(A^\sharp:v)_+$. At $v=0$ use
$\mathcal A_A(0)=0$. The factors $|v|^2$ and $A^\sharp$ scale inversely
under a conformal change, so their product is unchanged. As a two-form,
the imaginary part is $2(v^\flat\wedge A)^+$, with the identification
$B\mapsto\langle B\,\cdot,\cdot\rangle$ for skew $B\in H_+$.

For all $h\in H_+$, $\mathcal A_A(hv)=\mathcal A_A(v)h^*$, and
$|\mathcal A_A(v)|=|A|\,|v|$. The real-part map is the inverse of the
real-linear isomorphism from real covectors to real-linear maps
$B:V\to H_+$ satisfying $B(hv)=B(v)h^*$. In particular the
whole map vanishes exactly when $A=0$.

For the Widdows identification in a flat hypercomplex frame write
$I_\ell A=-A\circ L_{e_\ell}$. The representative of $A$ in his lower
summand $B$ is $4\pi_B(A)=A-\sum_\ell(I_\ell A)e_\ell$. This follows
from Lemma 6.2.3 and the criterion for membership in $B$ immediately
after Definition 6.2.5. The printed coefficient formula (6.9) on that page
has the opposite sign from the criterion. With $A=e^0$ and
$e^\ell=I_\ell e^0$, the coefficients of $4\pi_B(A)$ are
$(1,-\mathbf i,-\mathbf j,-\mathbf k)$, hence $q_\ell e_\ell=1=q_0$.
Use the projection and preceding criterion as the checked source
conventions. [Oxford thesis, printed pp. 87–88](https://people.maths.ox.ac.uk/joyce/theses/WiddowsDPhil.pdf#page=92)

### Proposition 3.1(1) · The two first-order rows

Let $U\subset E$ be open and $A=\sum_m A_m\,dx_m$ a real $C^1$ one-form.
At a point of differentiability set $J_{mn}=\partial_m A_n$ and
$C_{mn}=J_{mn}-J_{nm}=(dA)(e_m,e_n)$. For each cyclic
$(\ell,j,k)=(1,2,3),(2,3,1),(3,1,2)$, the halves satisfy
$2f_\ell=C_{0\ell}+C_{jk}$ and $2g_\ell=C_{0\ell}-C_{jk}$.
For $a=\sum_m A_me_m$, use
$$
 D_LH=\sum_{m=0}^3 e_m\partial_m H,\qquad
 D_RH=\sum_{m=0}^3 (\partial_m H)e_m,\qquad
 D_L\bar a=\operatorname{tr}(J)-2f,\qquad
 D_R\bar a=\operatorname{tr}(J)-2g .
$$
Here the trace is $\operatorname{div}(A^\sharp)=-d^*A$ for the standard
codifferential. State the identities first for every real $4\times4$ jet
and then on the actual differential form, with $C_{jk}=C_{31}$ for
$\ell=2$. The right row and its identification with $dA$ belong to the
already queued QAF-F07-E02. In its notation the encoded field called $a$
is the field called $\bar a$ here. The left row is its companion.

### Proposition 3.2 · The oriented plane and the two-form function

Let $S\subset\operatorname{Im}\mathbb H$ be the unit sphere. For every
$(u,w)\in S\times S$, set $\Pi_{u,w}=\ker(L_u-R_w)$. The involution
$L_uR_w$ is symmetric with trace zero, and its $-1$ eigenspace is
$\Pi_{u,w}$, of real dimension two. The $+1$ eigenspace is
$\Pi_{u,-w}$. Orient each plane by $(v,uv)$ for $v\ne0$ in that plane.
This gives a bijection with oriented two-planes. For an oriented
orthonormal frame $(v_1,v_2)$ of a plane the inverse is
$u=v_2\bar v_1, w=\bar v_1v_2$, independent of the chosen oriented frame.
The pair $(-u,-w)$ reverses the orientation of the same plane.
Use the orthogonal projections $(1\mp L_uR_w)/2$ for the two summands.

For each $F$, each $(u,w)\in S\times S$, and each
$v\in\Pi_{u,w}\setminus\{0\}$, prove
$$
 \widehat F(u,w)=\frac{F(v,uv)}{|v|^2}=\langle f,u\rangle+\langle g,w\rangle .
$$
The linear map $F\mapsto\widehat F$ is an isomorphism onto functions of
the displayed form and $F$ is self-dual exactly when that function is
independent of $w$. For fixed $u$, every $w\in S$ occurs by taking
a nonzero $v\in\Pi_{u,w}$, and every nonzero $v$ gives
$w=v^{-1}uv$. Thus $F(v,uv)>0$ for all $v\ne0$ if and only if the
whole fibre has $\widehat F(u,w)>0$, equivalently
$\langle f,u\rangle>|g|$. A positive fibre exists exactly when
$|f|>|g|$, including the cases $f=0$ and $g=0$ in the equivalence.

If $f,g\ne0$, the maximum is $|f|+|g|$ at
$\Pi=\Pi_{f/|f|,g/|g|}$ and
$F=(|f|+|g|)\operatorname{vol}_{\Pi}+(|f|-|g|)\operatorname{vol}_{\Pi^\perp}$.
Here each area form is extended by the orthogonal projection onto its
plane. Orient the complement by $L_{f/|f|}$, making the direct sum
positive. For any pairs $(u,w),(u',w')$, the signed determinant of two
concatenated *oriented orthonormal* plane frames is
$\tfrac12(\langle u,u'\rangle-\langle w,w'\rangle)$.
Transversality is equivalent to its being nonzero. Its sign is the
intersection sign. One way to compute it is to evaluate the complementary
area form $(\omega_{u'}-\bar\omega_{w'})/2$ on the first plane.

### Identity (4.1) · Flat spinor first jet

Treat $S^+$ and $S^-$ in the flat chart as right quaternionic lines.
The output of the quadratic map is an imaginary quaternion representing
a left endomorphism of $S^+$, or the corresponding self-dual form. At
$x\in U$ take the value $p=\psi(x)\ne0$ of a differentiable section
and the arbitrary first jet $t_m=\partial_m\psi(x)$. Set
$$
 Q(p)=p\mathbf i\bar p,\qquad
 b_m=-\frac{\langle t_m,p\mathbf i\rangle}{|p|^2},\qquad
 \bar D_L H=\sum_m\bar e_m\partial_m H,\qquad
 D_b\psi=\sum_m\bar e_m(t_m+b_mp\mathbf i).
$$
All $b_m$ are real, the $\mathbf i$ defining the twist acts on the right,
and each $\bar e_m$ acts on the left. In this chart prove the exact
identity
$$
 \sum_m\bar e_m(t_m\mathbf i\bar p+p\mathbf i\bar t_m)
 = 2(D_b\psi)\mathbf i\bar p .
$$
The bilinear identity
$p\mathbf i\bar t-t\mathbf i\bar p=2\langle t,p\mathbf i\rangle\,1$
and $p\bar p=|p|^2$ remove the denominator in the proof. The order
of the right factor $\mathbf i\bar p$ is part of the type. The product
rule gives (4.1) on the actual $C^1$ field wherever it is nonzero.
For the first-series Clifford convention $c_{-\to+}(v)=L_v$,
$c_{+\to-}(v)=-L_{\bar v}$, the positive-source Dirac row, including
its twist, is the negative of the HCX row in a common frame. Thus the
right side is $-2(D_b^{\mathrm{Cl}}\psi)\mathbf i\bar\psi$ if the left
side remains $\bar D_L Q(\psi)$. A curved spinor theorem is a separate
intake for the covariant owners.

## Ownership and acceptance

| Area | Existing owner and reuse |
| --- | --- |
| Chiral signs, projections and wedge | MasterTwo 01 owns `PoleFibreScale.formStar` and the normalization and exterior bridge. Use `flatCoordinateStar`, `flatCoordinateTopWedge` and `flatCoordinatePositiveProjection` on the actual six ordered coefficients. The positive coordinate eigenspace on the inverted end is the geometric negative target there. [Normalized Hodge](../../../../../formalization/SmoothPoincare/MasterTwo/NormalizedHodge.lean) · [Flat projection](../../../../../formalization/SmoothPoincare/MasterTwo/WeightedFlatProjection.lean) |
| Real curvature and right Fueter | QAF-F07 uses MasterTwo's `PoleTwoForm` in its existing curvature interface and owns the queued request `rightFueter_coefficients`. Reuse the actual exterior derivative and refer to `qaf:fueter` for the right row. [Owner and status](../../../../../formalization/investigations-2/07_quaternionic_transport/research-progress/02_REGISTER.md) · [Real curvature](../../../../../formalization/SmoothPoincare/QAF/RealCurvature.lean) · [Blueprint](../../../../../formalization/blueprint-2/src/quaternionic_fillings.tex) |
| Quaternionic actions and plane evaluation | Reuse Mathlib's real quaternions and `Quaternion.linearIsometryEquivTuple` in the QAF model. Existing `QuaternionTwoForm` and endpoint actions also use actual alternating maps. The tamed-disc specialization is already present as `m2:tamed-disc` in the working blueprint for the second puncture. Share the one evaluation lemma with that statement. The owner scan found no declaration for the full oriented-plane bijection or signed determinant. [Existing alternating form type](../../../../../formalization/SmoothPoincare/QAF/SphereRotationAverage.lean) · [Working blueprint](../../../../../formalization/blueprint-2/src/second_puncture.tex) |
| Covariant Clifford sign | FirstOrderTwistor Route 04 owns `positiveCliffordVector`, `negativeCliffordVector` and the graded Clifford multiplication. Reuse these conventions through the sign translation above. The owner scan found no declaration of this quadratic first-jet identity. [Frame symbols](../../../../../formalization/FirstOrderTwistor/SpinNormalFrame.lean) · [Graded action](../../../../../formalization/FirstOrderTwistor/SpinGradedClifford.lean) · [Route 04](../../../../../formalization/investigations/04_dirac_collar_transmission/README.md) |

For later proof intake use the pinned toolchain `leanprover/lean4:v4.35.0-rc3`,
Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. Compare each elaborated public
type with the quantifiers above, build the pinned package and record
`#print axioms`. The finite acceptance cases are as follows.

1. Compute the $16\times16$ Gram matrix of $L_{e_a}R_{e_b}$ from the
   four images of each basis element. Check all six star signs, the two
   $3\times3$ signed wedge Gram matrices and the zero mixed matrix. For
   $v=\mathbf j,w=\mathbf k$, the two quotients are $L_{\mathbf i}$
   and $R_{-\mathbf i}$. For $A=e^1,v=1$, the imaginary two-form
   is $\omega_{\mathbf i}$, twice $(e^0\wedge e^1)^+$.
2. Check the two Fueter rows on all 16 elementary jets
   $A=x_r dx_s$. This includes the real row $A=x_0dx_0$, and
   $A=x_2dx_3$ with left output $-\mathbf i$ and right output
   $+\mathbf i$. Evaluate the Widdows projection of $e^0$ in the
   coframe above.
3. Use $\Pi_{\mathbf i,\mathbf i}=\operatorname{span}(1,\mathbf i)$
   as first plane. Test $\Pi_{\mathbf i,-\mathbf i}$,
   $\Pi_{-\mathbf i,\mathbf i}$ and $\Pi_{\mathbf j,\mathbf j}$
   as the second plane for signed determinants $+1,-1,0$, respectively.
   For $f=2\mathbf i,g=\mathbf i$, check fibre values $3$ and $1$
   on the two opposite $w$ inputs with $u=\mathbf i$, using $v=2$
   in the first numerator to keep the denominator visible. Test square
   densities $2,-2,0$ on $\omega_{\mathbf i}$, $\bar\omega_{\mathbf i}$
   and $\omega_{\mathbf i}+\bar\omega_{\mathbf i}$, respectively.
4. Test the bilinear spinor identity on all 16 pairs $(p,t)$ in the
   ordered quaternion basis. Test $p=1,t_0=\mathbf i$ with other jets
   zero, so $b_0=-1$ and both sides vanish. Test
   $p=2,t_0=3+4\mathbf i+5\mathbf j$ with other jets zero, so
   $b_0=-2$ and both sides are $12\mathbf i-20\mathbf k$. For a spatial
   jet take $p=1+\mathbf j$, $t_2=1+2\mathbf i+3\mathbf j+4\mathbf k$
   and other jets zero. Then $b_2=1$ and both sides are
   $12+8\mathbf i-4\mathbf k$.

## Evidence, source scope and bearing

- **Project statements, working.** The finite proof routes are real
  multilinear algebra and the product rule. The draft and manuscript 10
  §7 are available in the frozen tree. Their SHA-256 digests are
  `f30b95fb5123e350ee0beef9c8133565b2e3a1532e1aadd4f1150d19d9f4408a`
  and
  `6aa556392ad1e31934122c0133be42d9ca84336049275cf997b98251b5273b18`.
  The formal owner scan used the named plans, source declarations and
  blueprint nodes.
- **Source comparison.** Checked Widdows's thesis §6.2, Lemma 6.2.3 and
  its following printed criterion and (6.9), including the page image.
  Checked the real double complex's Definition 4.4 and Example 4.6 for
  the chiral convention, as context for the neighboring Proposition
  3.1(2). The AHS publisher DOI did not open. The Oxford record exposed
  metadata, and the prior project receipt records §1, pp. 428–430, and
  §6, pp. 444–445 from the author-supplied copy. The AHS reading is
  inherited here. No external theorem is a premise of the requested
  flat identities. [Double complex, §4.2](https://arxiv.org/pdf/math/0012062#page=13)
  · [AHS publisher DOI](https://doi.org/10.1098/rspa.1978.0143)
  · [First receipt](../../../../../references/claude/SOURCE_NOTES_HCX_FIRST_ROUND_20261202.md)
  · [Second receipt](../../../../../references/claude/SOURCE_NOTES_HCX_SECOND_ROUND_20261202.md)
- **Finite arithmetic check.** Recomputed the Gram matrices, basis
  covector and first-jet identities, signed determinants and spinor
  examples in Python 3.10.0 with integers and `fractions.Fraction`.
  The finite inputs and expected values are listed above. The draft's
  [R02 script](../../numerics/claude/check_quaternionic_lines.py) checks
  the same conventions in groups 1–6. Some of its plane and action
  checks are floating diagnostics. The original interpreter lacked
  SymPy, so the independent check used only the standard library and
  this packet makes no claim of replaying the full R02 script.
- **Escalation to HCX-B03.** Record the $v\ne0$ guards in the quotient
  and plane evaluation and the opposite-algebra convention explicitly
  if the draft is edited. Flag the discrepancy in Widdows (6.9) as
  above. Any dependency on a curved bundle construction, a choice
  changing the marked chart, or a replacement of the ordinary
  right-action coordinate convention calls for lead review.
- **Bearing and two controls.** The same pointwise arguments hold on
  the spin of the Poincaré sphere and on a homology sphere with
  Higman's group, using local positive orthonormal frames. They supply
  no global zero-free pole form, extension at $q$, or control of
  the first unproved implication on an input of unknown smooth type.
