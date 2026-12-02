# HCX-E07 return · A quadratic isolated zero of Hopf class zero

2 December 2026, America/New_York. Prepared for Edward Baker with OpenAI Codex assistance. Assigned gpt-6.2-sol/ultra, with no independent runtime variant or effort readout. [Frozen request](REQUEST_R03_E05_E07_20261202.md), [R03 predictions](../REGISTER.md#round-r03--activation-and-predictions-2-december-2026), baseline `273b32711d0171b65d4b7fadfbbd292b512460f5`. The objects are smooth real two-forms in the Euclidean positive orientation of \(\mathbb H=\mathbb C^2\), with left multiplication of positive chirality and the Hopf map \(x\mapsto x\mathbf i\bar x\) of \(S^3\) assigned class \(+1\).

## 1. Exact quadratic counterexample

**Proof and exact certificate.** Put
\[
 a=|z_1|^2,\quad b=|z_2|^2,\quad
 \omega_{\mathbf i}=\tfrac i2(dz_1\wedge d\bar z_1+dz_2\wedge d\bar z_2),\quad
 D=a-b,\quad g=-i\bar z_1\bar z_2+2z_1^2 .
\]
The smooth homogeneous quadratic closed positive-chirality form is
\[
  F_2=D\,\omega_{\mathbf i}+\operatorname{Re}(g\,dz_1\wedge dz_2).
\]
Its imaginary quaternion half is \(D\mathbf i+(iz_1z_2+2\bar z_1^2)\mathbf j\). The coefficient norm squared is \(D^2+|g|^2\), so \(F_2\wedge F_2=2(D^2+|g|^2)\,dV\). Self-duality follows from the constant basis \(\omega_{\mathbf i},\operatorname{Re}(dz_1\wedge dz_2),\operatorname{Im}(dz_1\wedge dz_2)\). Real \(D\) and complex \(g\) of this form give closedness precisely when
\[
 \partial_{\bar z_1}g=i\partial_{z_2}D,\qquad
 \partial_{\bar z_2}g=-i\partial_{z_1}D .
\]
These equations are the two \((2,1)\) coefficients of the exterior derivative, and their conjugates are the \((1,2)\) coefficients. Substituting gives \(-i\bar z_2\) and \(-i\bar z_1\), respectively, on both sides. In particular the holomorphic summand contributes no derivative. This verifies the form directly without the polynomial-span claim in the draft.

If \(D=0\) off the origin, then \(a=b>0\). At such a point the size of \(2z_1^2\) is \(2a\) and that of \(-i\bar z_1\bar z_2\) is \(a\). Thus \(F_2\) vanishes exactly at the origin, at order two. The same strict domination applies along the homotopy \(g_s=-si\bar z_1\bar z_2+2z_1^2\), \(0\le s\le1\). On the unit sphere the normalized endpoint at \(s=0\) factors through the closed unit disk by projection to \(z_1\), since \(D=2|z_1|^2-1\) there and \(g_0=2z_1^2\). The corresponding map of the disk to \(S^2\) is defined everywhere. Therefore
\[
 h(F_2;B_R)=0\qquad\text{for every }R>0.
\]
The homotopy is used solely in the space of nowhere-zero sections on the sphere. Closedness of its intermediate terms is unnecessary. In fact the original normalized half omits \(+\mathbf i\). If \(D>0\), then \(a>b\) and \(2a>\sqrt{ab}\), so \(g\ne0\).

For a uniform exact certificate along the homotopy, on \(S^3\) either \(a\notin[3/8,5/8]\), when \(|D|\ge1/4\), or \(a\in[3/8,5/8]\), when \(|g_s|\ge 2a-s\sqrt{ab}\ge3/4-1/2=1/4\). The maximum coefficient norm is bounded by \(\sqrt{29}/2\) there from \(|D|\le1\) and \(|g_s|\le5/2\). Homogeneity transfers these bounds with factor \(R^2\) to every sphere. The counterexample refutes both the universal quadratic class \(+1\) and the strict positivity conjecture for isolated zeros of smooth closed self-dual forms. It leaves the possibility of a smaller nonnegative range open. [Draft §9 and Remark 9.4(2)](../../manuscript/quaternionic_lines_and_hypercomplex_forms.tex)

## 2. One bounded quartic family

**Proof and exact certificate.** In the same basis put
\[
 D_4=a^2-4ab+b^2,\qquad
 g_{4,\lambda}=2i\bar z_1\bar z_2(b-a)+\lambda z_1^4,\qquad
 12\le\lambda\le13 .
\]
The two closure equations above now have right and left sides equal to \(i(2b-4a)\bar z_2\) and \(i(4b-2a)\bar z_1\), respectively. The result is a bounded parameter family of smooth homogeneous quartic closed self-dual forms. On \(D_4=0\) off the origin one has \(a>0\) and \(t=b/a=2\pm\sqrt3\). On both tori the nonholomorphic summand has size \(2a^2\sqrt t\,|t-1|<12a^2\), since \(0<t<4\) and \(|t-1|<3\). The holomorphic summand has size \(\lambda a^2\ge12a^2\). The quartic forms are nonzero off the origin, and scaling the first summand of \(g_{4,\lambda}\) to zero gives a homotopy through nonzero sections on \(S^3\). At its endpoint \(b=1-a\), and both coefficients depend only on \(z_1\) and define a map on the closed disk. Thus the class is zero throughout the specified interval. The certificate is analytic and uses no sampling or numerical threshold.

## 3. Higher-order principal part and the marked end

**Proof.** In an oriented smooth chart \(y\) at \(p\), let \(I(y)=y/|y|^2\) and let \(C(y)=\bar y\). Both reverse the orientation, so the held affine coordinate \(x=C(I(y))=y^{-1}\) is oriented. For the quadratic polynomial the source coefficient is the smooth homogeneous anti-self-dual form \(\beta_2=C^*F_2\) in the flat \(y\) model, and the positive-chirality principal part at \(p\) is
\[
 I^*\beta_2=(C\circ I)^*F_2 .
\]
Its norm has exact order \(|y|^{-6}\) by the coefficient bounds. It is nonzero on the punctured chart and has Hopf class zero in the oriented constant frame of the inverted end, as required by the stated necessary condition in Proposition 9.5. In the smooth \(y\)-ball frame the class of this model on a small positively oriented sphere is \(+1\), accounting for the pole transition. Indeed the end-normalized direction is null-homotopic by the disk argument, so after pullback it can be deformed to the pullback of a constant left complex structure. For quaternionic inversion the latter is the polar structure with lift \(y/|y|\). The same statements hold for each quartic model, with pole order eight.

On the standard sphere, \(F_2-\varepsilon\omega_{\mathbf i}\) for \(\varepsilon>0\) is already a globally smooth closed self-dual form on the affine chart \(X=\mathbb H\) with no zeros. If its first coefficient vanishes, then \(a=b+\varepsilon>0\) and \(2a>\sqrt{ab}\), so its other coefficients cannot vanish there. The round conformal compactification gives an actual zero-free order-six pole form with the explicit leading polynomial and an order-four lower term. One can also fill the exact homogeneous exterior in a standard ball by \(F_2-\varepsilon d(\chi\lambda_{\mathbf i})\), where \(d\lambda_{\mathbf i}=\omega_{\mathbf i}\) and \(\chi=1\) near zero and zero beyond a fixed annulus. The interior is symplectic by the preceding check and the annulus is symplectic for small enough \(\varepsilon\) by compactness and strict positivity of \(F_2\) there. On the homogeneous exterior \(\iota_{r\partial_r}F_2/4\) is a Liouville primitive, because \(L_{r\partial_r}F_2=4F_2\). This constructs a symplectic filling of its boundary germ on the known standard ball.

On an arbitrary integral homology four-sphere with a chosen class flat near \(p\), this supplies a new admissible marked *principal part*. In fact, with a compactly supported cutoff \(\vartheta\) equal to one near \(p\), \(d(\vartheta I^*\beta_2)\) is a smooth closed three-form on \(M\). Since \(H^3(M;\mathbb R)=0\), choose smooth \(\mu\) with \(d\mu=d(\vartheta I^*\beta_2)\). The operator \(d^-\) surjects onto the smooth anti-self-dual two-forms by Hodge theory and \(H^2(M;\mathbb R)=0\). Thus \(\eta=\mu-dA\) can be made self-dual with \(d^-A=\mu^-\). The global pole \(\vartheta I^*\beta_2-\eta\) has the specified principal part and a smooth compact-coordinate correction, so it is zero-free sufficiently far out the end. The proof is the construction in Proposition 9.1(3). It gives no bound against zeros in the compact core, and without a further correction it specifies a principal part rather than equality to the polynomial on an entire marked collar. The symplectic cutoff filling on the explicitly standard ball supplies no choice of core on a sphere of unknown smooth type. [Draft Propositions 9.1 and 9.5](../../manuscript/quaternionic_lines_and_hypercomplex_forms.tex)

## 4. Relative parity and the controls

**Import and project proof.** The local parity proposed in Remark 9.4(1) follows for a smooth four-ball with nonzero boundary value and transverse zero circles. The required Perutz input is the *proof* of Theorem 1.8, §5.3, Steps 1–5 and Lemmas 5.5–5.7, not its closed-manifold statement alone. Here is a relative application.

Let \(n_0\) count even circles with orientable distinguished eigenline, and \(n_1\) count odd ones, all inside the ball. Cap the underlying ball by a second ball to obtain the standard \(S^4\), using a smooth extension of the metric. Carry the normalized section over the cap collar and radially over the cap punctured at its centre. This is an extension of the section, without a closed-form requirement on the cap. Write \(h=h(F;B)\) and let \(h_{\rm cap}\) be the obstruction at the centre of the cap. For a constant section in the original ball's positive frame, the cap obstruction is \(1\) modulo two by Perutz's Step 1 on \(S^4\). Under the actual boundary section it changes by \(h\) modulo two. To see this, lift the boundary section to a map \(S^3\to S^3\) and the transition of positive frames from \(SO(3)\) to \(SU(2)\). Such lifts exist since \(H^2(S^3)=0\) and \(S^3\) is simply connected. Multiplication adds their degrees and reversing boundary orientation affects the sign only. Thus \(h_{\rm cap}\equiv1+h\) modulo two.

Perform Perutz's framed surgeries only on the zero circles inside the original ball. His Steps 2–3 give \(\beta(X')=1+n_0+n_1\), where \(\beta=1-b_1+b_2^+=(\chi+\sigma)/2\). His Steps 4–5 extend the old unit section across the replacement pieces except for a small ball in each, with Hopf class odd exactly for an odd original circle. The construction uses just the near-symplectic form near each original circle and its induced section on the complement. In particular the independent cap puncture is left unchanged. The closed obstruction in Step 1 on \(X'\) gives
\[
 1+n_0+n_1\equiv h_{\rm cap}+n_1\equiv1+h+n_1\pmod2 ,
 \qquad h\equiv n_0\pmod2 .
\]
This computes parity of the obstruction of the whole ball. Its hypotheses cover transverse circles and do not apply directly to the isolated quadratic and quartic zeros above. The parity type of the prescribed zero circle uses the distinguished real line over that circle defined immediately before Perutz Theorem 1.8. [Perutz v2, §5.3, PDF pp. 16–18](https://arxiv.org/pdf/math/0601320v2#page=16)

Branches 02 and 03 instead match a standard symplectic collar and apply Perutz's closed theorem after capping a pole core by the product cap or a projective line cap. They have \(b_1=0\), \(b_2^+=1\), preserve the transverse jets, and obtain even total \(n_0\). Corollary 9.3's \(h=0\) for a ball containing the full zero set gives the same result if such a ball is available. The closed cap arguments do not need all zero circles to lie in one ball. Both versions leave cancellation of a single odd circle unanswered. [02 capped replay](../../../02_zero_circles/reviews/B02_E03_REPLAY.md) · [03 primary source and line cap](../../../03_lines_and_broken_fibrations/research-progress/handoffs/LINE_E03_RETURN.md)

**Bearing and controls.** The explicit models overturn HCX-K5's quadratic prediction and supply the missing leading coefficient on the known standard sphere and as a local principal part on any input. The same local leading-part construction works on the spin of the Poincaré sphere and on the integral homology four-sphere with Higman's group. On either control the conclusion of Proposition 9.5 would contradict the nontrivial fundamental group, so its global zero-free hypothesis must fail if the other hypotheses hold. The local and bounded-family certificates do not change the first global unproved implication on any sphere of unknown smooth type. [Controls and bearing rule](../../research-overview/OVERVIEW.md#the-two-rules-every-round-must-pass)

## 5. Inspection and reproducibility

The frozen [draft §9](../../manuscript/quaternionic_lines_and_hypercomplex_forms.tex), [exploration algorithm](../../numerics/claude/explore_hopf_quadratic.py), [02 replay](../../../02_zero_circles/reviews/B02_E03_REPLAY.md) and [03 return](../../../03_lines_and_broken_fibrations/research-progress/handoffs/LINE_E03_RETURN.md) were checked at the passages used above. The older exploration's sample observations are historical evidence about those samples. The exact counterexample resolves the universal assertion independently of their numerical values.

Checked Perutz's primary text, *Zero-sets of near-symplectic forms*, arXiv:math/0601320v2 dated 15 January 2007, Definition 1.1, the parity definition preceding Theorem 1.8, Theorem 1.8, and the steps and lemmas identified above. The arXiv HTML and an old publisher PDF URL did not open directly. The arXiv primary PDF and the publisher's replacement PDF route were accessible. No third-party reading copy was stored. [Perutz preprint](https://arxiv.org/pdf/math/0601320v2) · [Journal version](https://doi.org/10.4310/JSG.2006.v4.n3.a1)

The two closedness tests reduce to the displayed Wirtinger derivatives. Nonvanishing and the null-homotopies use the explicit disk quotients and strict inequalities. There is no sampling error, fitting tolerance or heuristic step in either certificate. No classification of other quadratic or quartic isolated zeros is claimed.
