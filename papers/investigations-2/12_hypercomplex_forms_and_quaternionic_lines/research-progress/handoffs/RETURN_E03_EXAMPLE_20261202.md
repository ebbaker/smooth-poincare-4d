# HCX-E03 return · A developing immersion with identity boundary matrix

2 December 2026, America/New_York. Prepared for Edward Baker with OpenAI Codex assistance (GPT-6, actual variant and effort unavailable). Bounded execution under the [R03 request](REQUEST_R03_E01_E04_20261202.md) and [predictions](../REGISTER.md#round-r03--activation-and-predictions-2-december-2026). Frozen inputs at `273b32711d0171b65d4b7fadfbbd292b512460f5`. The distinction tested is between filling a specified map and choosing a smooth class or a replacement filling on the same standard sphere.

## 1. The planar example

**Proof.** The smooth planar circle parametrized by `t mod 2π` as
\[
  \gamma(t)=(\sin t,\sin 2t),\qquad
  \gamma'(t)=(\cos t,4\cos^2t-2)
\]
is immersed because the components of its derivative never vanish simultaneously. The unit tangent map factors through \(\cos t\in[-1,1]\), so its degree is zero. Whitney uses total angle, which is \(2\pi\) times this integer degree. [Whitney, *On regular closed curves in the plane*, p. 279](https://www.numdam.org/item/CM_1937__4__276_0.pdf#page=5)

Suppose a smooth immersion \(G\colon D^2\to\mathbb R^2\), of full rank up to the boundary, restricted to this circle. Write \(n(t)=(\cos t,\sin t)\), and let \(J\) rotate the plane by \(\pi/2\). The normalized vectors \(dG_{s n(t)}(J n(t))\), for \(0\le s\le1\), give a homotopy of circle maps from the normalized image of the unit tangent by the fixed invertible map \(dG_0\) to the unit tangent of \(\gamma\). The first degree is \(\operatorname{sgn}\det dG_0\in\{-1,1\}\), since each component of \(GL(2,\mathbb R)\) deforms to the corresponding component of \(O(2)\). This contradicts degree zero. An orientation-preserving or orientation-reversing change of the boundary parameter leaves zero degree zero. The obstruction here requires full rank at the boundary as well as in the interior. The disk argument is direct and uses no classification of immersed disk boundaries.

## 2. An explicit held-end immersion in dimension four

**Proof.** Take the oriented smooth \(S^4=\mathbb H\cup\{p\}\), with affine coordinate \(x\), \(q=0\), and held end chart \(x=y^{-1}\) for the oriented smooth chart \(y\) near \(p\). Quaternionic inversion is the composition of spherical inversion and quaternionic conjugation, each of which reverses the real four-dimensional orientation. Use left multiplication for positive chirality.

For \(a<b\) introduce the smooth cutoff
\[
 h(s)=\begin{cases}e^{-1/s}&s>0,\\0&s\le0,\end{cases}
 \qquad
 \chi_{a,b}(r)=\frac{h(b-r)}{h(b-r)+h(r-a)} .
\]
It is nonincreasing, equals one for \(r\le a\), equals zero for \(r\ge b\), and satisfies \(\chi_{a,b}(a+b-r)=1-\chi_{a,b}(r)\). Define two radial profiles
\[
 f(r)=r\bigl(1-\tfrac14\chi_{1,3}(r)\bigr),\qquad
 \rho(r)=r+\tfrac12\int_r^\infty\chi_{1/2,1}(t)\,dt .
\]
Then \(f'\ge3/4\), \(\rho'\ge1/2\), \(f(r)=3r/4\) for \(r\le1\), \(f(r)=r\) for \(r\ge3\), and \(\rho(r)=r\) for \(r\ge1\). The cutoff symmetry gives \(\int_0^\infty\chi_{1/2,1}(t)\,dt=3/4\), so \(\rho(r)=3/8+r/2\) for \(0<r\le1/2\).

Write \(n=x/|x|\) and set
\[
 F(rn)=f(r)n,\quad F(0)=0,\quad F(p)=p,\qquad
 \phi(rn)=f(\rho(r))n\quad(0<r<\infty).
\]
For a positive radial profile \(s(r)\) the derivative has eigenvalues \(s'(r)\) in the radial direction and \(s(r)/r\) in the three tangential directions. Thus \(\phi\) is a smooth orientation-preserving immersion, in fact a diffeomorphism onto \(\{z:|z|>9/32\}\). The map \(F\) is a smooth orientation-preserving diffeomorphism of the closed sphere because it is a positive homothety at \(0\) and the identity on the end. We have \(\phi=F\) for \(r\ge1\) and \(\phi=x\) on the entire held tail \(r\ge3\). The radii can be rescaled together to put all changes inside a prescribed tail in this affine model.

For fixed \(n\), \(\lim_{r\downarrow0}\phi(rn)=(9/32)n\). The distinct limits along different rays preclude even a continuous extension across \(q\), with either \(\mathbb H\) or its one-point compactification as target. In particular the specified \(\phi\) has no smooth extension. Near \(q\) its radial eigenvalue is \(3/8\) and its tangential eigenvalues are \(9/(32r)+3/8\). Its operator-norm distortion \(\|d\phi\|_{\rm op}^4/\det d\phi=1+3/(4r)\) is unbounded there. The example therefore makes no use of the bounded-dilatation assertion of HCX Proposition 6.6. The smooth map \(F\) replaces \(\phi\) inside a ball while keeping the measuring collar and held tail fixed.

## 3. The adapted class, actual pole triple and measurement

**Proof.** Let \(c=F^*c_{\rm rd}\) for the round conformal class. It is smooth at both punctures. On \(X\) it is represented by \(F^*|dx|^2\). In the \(y\) chart at \(p\) this is \(|y|^{-4}|dy|^2\), and \(c\) has a smooth representative equal to \(|dy|^2\) near \(p\). Take \(B=\{|x|\le2\}\) and \(N=S^4\setminus\operatorname{int}B\). On the larger region \(r>1\), \(c\) equals the class of \(\phi^*|dx|^2\), as required by HCX Proposition 6.5. At the measuring sphere, \(\chi_{1,3}(2)=1/2\) and \(\chi'_{1,3}(2)=-1/2\). The radial and tangential eigenvalues of \(dF\) there are \(9/8\) and \(7/8\), respectively. In particular \(c\) differs there from the original round class in the fixed \(x\) chart.

Write \(dx^{ij}=dx_i\wedge dx_j\). The end forms in the convention of HCX and TAM §7 are
\[
 \beta_1=dx^{01}+dx^{23},\qquad
 \beta_2=dx^{02}+dx^{31},\qquad
 \beta_3=dx^{03}+dx^{12},\qquad
 \Omega=\sum_{a=1}^3\beta_a e_a .
\]
The actual canonical triple normalized to these coefficients at the held end is
\[
 \omega_b=F^*\beta_b\quad (b=1,2,3).
\]
Each form is closed, positive-chirality self-dual for \(c\), smooth on \(X\) including \(q\), and exactly \(\beta_b\) on the end. In the oriented \(y\) chart it equals \(I^*(C^*\beta_b)\) near \(p\), where \(I(y)=y/|y|^2\) and \(C(y)=\bar y\). The coefficient \(C^*\beta_b=-\bar\omega_{e_b}\) is the negative of the corresponding right-multiplication form, hence anti-self-dual. The exact compact-coordinate pole is \(|y|^{-4}R_y^*(C^*\beta_b)\), with \(R_y\) the hyperplane reflection of master Proposition 1.2. That proposition identifies the leading coefficient and its normalized pole solution. There is also an elementary check of exhaustiveness in this example. In the global \(F\) coordinate, every member of \(\mathcal H_p(c)\) is a bounded closed Euclidean self-dual two-form on \(\mathbb H\). Its three coefficients are harmonic because closedness and self-duality give co-closedness. Boundedness follows from the order-four growth condition near \(p\) after the inverse chart conformal factor on two-forms, and from smoothness on compact sets. Each coefficient is constant by the harmonic mean-value property and its gradient estimate, so the three exhibited forms exhaust the space and the prescribed end coefficient fixes each of them.

**Exact certificate.** On \(N\setminus\{p\}\), \(\omega_b=\phi^*\beta_b\). In particular the coefficient matrix defined by \(\omega_b=\sum_a E_{ab}\phi^*\beta_a\) is
\[
 E\big|_{\partial B}=I_3,\qquad
 \max_{x\in\partial B}\max_{a,b}|E_{ab}(x)-\delta_{ab}|=0 .
\]
For a component check in the original affine frame, put \(\alpha=n^\flat\), \(\lambda_r=9/8\) and \(\lambda_t=7/8\) on \(\partial B\). Each measured form, both \(F^*\beta_b\) and \(\phi^*\beta_b\), is
\[
 \lambda_t^2\beta_b+
 \lambda_t(\lambda_r-\lambda_t)\alpha\wedge\iota_n\beta_b
 =\tfrac{49}{64}\beta_b+\tfrac7{32}\alpha\wedge\iota_n\beta_b .
\]
There is no rounding tolerance or sampled sphere. To reproduce the calculation, differentiate \(f\) and \(\rho\), use the radial and tangential derivative projectors, and pull the three displayed \(\beta_b\) back by the resulting linear map. At \(q\) the three smooth pole forms equal \((9/16)\beta_b\). The frame \(\phi^*\Omega\) is used for \(E\) only on the adapted exterior.

The \(\beta_b\) have ordinary Euclidean two-form norm \(\sqrt2\) and satisfy \(\beta_a\wedge\beta_b=2\delta_{ab}\,dV\). HCX calls them unit in its coefficient norm. For a Euclidean orthonormal triple in the master's norm, divide both the pole forms and the developed frame by \(\sqrt2\). Likewise the TAM §7 curvature \(\kappa\phi^*\Omega\) has a matching pole normalization \(\kappa F^*\beta_b\), giving the same identity matrix. Keeping end coefficients \(\beta_b\) when only the developed frame is scaled by \(\kappa\) gives \(\kappa^{-1}I_3\).

## 4. Outcome, control tests and sources

**Bearing.** This realizes the R03 alternative of identity boundary matrix with failure of extension of the chosen map, even at the continuous level. It rules out a strictly positive lower bound for the boundary error imposed by nonextension of the given map. The filling here uses the explicit global \(F\). This remains a standard-sphere control under the bearing rule. For a homotopy sphere of unknown smooth type, the comparison between a boundary estimate and a filling remains open.

**Negative controls.** The test was applied to the conclusions on the spin of the Poincaré homology sphere and on the integral homology four-sphere with Higman's group. Their nontrivial fundamental groups, as stipulated in the project controls, rule out the global substitution \(F\) used above. On either control a smooth immersive extension of an end-fixed map over \(q\) would, after the extension at \(p\), be a local diffeomorphism from a compact connected manifold to \(S^4\), hence a covering and a diffeomorphism. A local-homeomorphism extension at \(q\) would yield the analogous topological contradiction. Under TAM Theorem 7.10(3) and the master's recognition theorem a filling triple or a globally full-rank pole triple is ruled out on either control. Exterior rank could coexist with a loss of rank inside \(B\). The missing comparison between a boundary estimate and an interior conclusion is for B03. [Project control definitions](../../../10_tame_structures_and_punctures/research-overview/OVERVIEW.md#the-two-rules-every-round-must-pass) · [HCX overview](../../research-overview/OVERVIEW.md#the-two-rules-every-round-must-pass)

**Inspection and imports.**

| Source | Inspection and use |
| --- | --- |
| [Whitney, *On regular closed curves in the plane*, Compositio Math. 4 (1937), 276–284](https://numdam.org/item/CM_1937__4__276_0/) | Checked primary scan, pp. 276 and 279, through the Numdam extraction and a second scan rendering. Used for the convention relating total turning to the degree. The disk obstruction is proved above. |
| [HCX draft](../../manuscript/quaternionic_lines_and_hypercomplex_forms.tex) | Checked §6, Propositions 6.4–6.6, for the developing-map definition, adapted-class condition, matrix convention and scope of the bounded-dilatation statement. |
| [TAM draft](../../../10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex) | Checked §7 quaternionic notation and Theorem 7.10 with its proof. The global filling obstruction for the controls is an inherited project result. |
| [Second master draft](../../../../master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) | Checked the pole-space definition, Proposition 1.2 and its normalization, and Proposition 1.3 as cited by TAM. No general pole-existence theorem is needed for the explicit model. |
| [HCX source receipts, R01](../../../../../references/claude/SOURCE_NOTES_HCX_FIRST_ROUND_20261202.md) and [R02](../../../../../references/claude/SOURCE_NOTES_HCX_SECOND_ROUND_20261202.md) | Checked the provenance and the stated access limits. External quaternionic, relative-immersion and removability theorems are unnecessary for these two examples. No primary access failure affected the return. |

Both examples are direct proofs. The matrix is an exact calculation and the general research implications remain as stated above. No numerical or heuristic estimate is used.
