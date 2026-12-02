# Rigid and flexible at the second puncture

1 December 2026, America/New_York. Research note prepared for Edward B. Baker III by Claude (Anthropic, model `claude-fable-5-2`, Cowork session, reasoning effort max as configured, no subagents). Inputs: the branch at repository revision `9cef4638`, read as recorded in the [review](../../reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201.md). The statements are in the manuscript as [Section 8](../../manuscript/rigidity_and_tameness.tex). Sources and reading levels are in the [receipt](../../../../../../references/claude/SOURCE_NOTES_QAF_REVIEW_20261201.md).

Labels. *Import*: a published theorem, with the level at which I read it in the receipt. *Repo*: a statement of a linked repository file. *Working*: a project theorem proved here and read by nobody else. *Heuristic* and *open* mean what they say. Nothing in this note is replayed or established, and nothing in it proves the conjecture: Sections 3 to 9 say where its content lies in this formulation and remove hypotheses that were not needed.

## 1. Setting and summary

\(M\) is a closed oriented smooth homotopy four-sphere, \(p\) the marked pole, \(X=M\setminus\{p\}\), \(q\in X\) a second point, \(V=X\setminus\{q\}\). A *member* is a marked twice-punctured primitive: a smooth one-form \(A\) on \(V\) with \(F=dA\), \(F\wedge F>0\) and \(A=\lambda_\infty\) on the end tail (manuscript, Theorem 2.2). A *cut* is a smoothly embedded three-sphere \(S\subset V\) bounding a smooth closed ball \(D\subset X\) with \(q\in\operatorname{int}D\). It is oriented as \(\partial D\). \(W_S\) is the compact region between \(S\) and a marked end sphere \(H_R\). On \(S\) fix a positive volume form \(\nu\), put \(b=F|_{TS}\) and define the characteristic field by \(\iota_X\nu=b\). For an \(X\)-invariant Borel probability measure \(\mu\) and a primitive \(\gamma\) of \(b\), the *action* is \(\mathcal A(\mu)=\int\gamma(X)\,d\mu\). It does not depend on \(\gamma\) because \(H^1(S^3)=0\), and its sign does not depend on \(\nu\).

| # | Statement | Status |
| --- | --- | --- |
| 2 | Sections 2 to 4 of the manuscript hold on every integral homology four-sphere; with nontrivial fundamental group no marked filling exists | working |
| 3 | No cut is weakly convex | working, from one import |
| 4 | A cut of contact type is concave and tight, the ball fills, and \(M\cong S^4\) | working, from four imports |
| 5 | Every cut has an invariant measure of action \(\ge0\); all actions positive forces \(M\cong S^4\); the flux is one action | working |
| 6 | Tameness with bounded dilatation on a long shell fills the ball | working, with a numerical check |
| 7 | Members with an exact Lagrangian torus exist on every \(M\) and do not fill at any cut that leaves the torus outside | working |
| 8 | The flexible classification of contact ends is overtwisted to overtwisted | import |
| 9 | For a fixed almost complex structure the marked fillings taming it form a convex set, and they exist exactly when there is no compact complex cycle | working, from one import |
| 10 | A closed form taming the standard structure on a punctured ball has positive action on every complex line through the puncture; no closed form on the complement of a smooth point of a compact holomorphic curve tames the structure | working, no import, with a check of the identity used |

## 2. Homology spheres as negative controls

**Proposition 2.1 (working).** Let \(Y\) be a closed oriented smooth integral homology four-sphere, \(p\in Y\) with a positive chart, and \(K\) the complement of an open coordinate ball at \(p\).

1. \(TK\) is trivial and any two oriented framings of it are homotopic. The frame of the manuscript's Section 2 exists on \(Y\setminus\{p\}\) with literal agreement on the end tail.
2. Theorem 2.2, Propositions 3.2 and 3.4, Lemmas 3.1 and 3.3, Theorem 3.5, Corollary 4.1, the flux identity (4.1), Proposition 4.2 and Corollary 4.3 hold for \(Y\) with the same proofs, as do the statements of Section 4 that concern one member near one cut.
3. If \(\pi_1(Y)\neq1\), there is no marked filling on \(Y\setminus\{p\}\).

*Proof.* (1) \(K\) is a compact acyclic four-manifold with nonempty boundary. The obstructions to a framing of \(TK\) lie in \(H^k(K;\pi_{k-1}SO(4))\), \(1\le k\le4\), and the obstructions to a homotopy between two framings in \(H^k(K;\pi_kSO(4))\). All these groups vanish by the universal coefficient theorem. The clutching class of \(TY\) over the splitting \(Y=K\cup D\) is detected by the Euler number \(\chi(Y)=2\) and the Pontryagin number \(3\sigma(Y)=0\), which are those of \(S^4\); the manuscript's computation of the degrees \((1,-1)\) and its comparison with the reflected inversion frame use nothing else. (2) These proofs use the relative theorem for open invariant relations, with the exit at \(q\); Stokes' theorem; \(H^1(S^3)=H^2(S^3)=0\); connectedness of complements of balls and of sets with connected boundary; and constructions inside a chart at \(q\). None uses the fundamental group. (3) The recognition paragraph of the manuscript's Section 1 uses \(H_2(K;\mathbb Z)=0\) and Gromov's relative splitting, and concludes that the puncture is diffeomorphic to \(\mathbb R^4\). ∎

**Examples (imports).** *Tier 1.* The spin of the Poincaré homology three-sphere is an integral homology four-sphere whose group is the binary icosahedral group of order 120. *Tier 2.* Kervaire proved that every perfect group with a presentation of deficiency zero is the group of a smooth homology four-sphere. Higman's group \(\langle a,b,c,d\mid a^{-1}ba=b^2,\ b^{-1}cb=c^2,\ c^{-1}dc=d^2,\ d^{-1}ad=a^2\rangle\) is such a group; it is infinite and has no nontrivial finite quotient, hence no nontrivial finite-dimensional linear representation over any field. Write \(Y_H\) for a homology sphere with this group.

**Rule.** A step proposed as universal is first run on these two inputs. A step that uses finite covers or flat bundles with compact structure group can fail on the first and still run on the second.

## 3. No weakly convex cut

**Proposition 3.1 (working).** Let \(A\) be a member on \(M\) or on a homology sphere \(Y\). Let \(N\subset V\) be a closed hypersurface which together with \(H_R\) bounds a compact region \(W'\). There is no contact structure \(\xi\) on \(N\), positive for the orientation of \(N\) as boundary of \(W'\), with \(F|_\xi>0\). In particular no cut is of contact type with Liouville field pointing into \(D\).

*Proof.* \(H_R\) is a boundary component of \(W'\) of contact type with outward Liouville field \(E/2\) and the standard contact structure. With such a \(\xi\), \((W',F)\) would be a compact symplectic four-manifold whose boundary components are all weakly convex, one of them the standard contact sphere. Its boundary would then be connected (import: McDuff 1991, Theorem 1.2, in the form of Geiges and Zehmisch, Corollary 3.1). ∎

## 4. A cut of contact type recognizes the sphere

**Theorem 4.1 (working).** Let \(A\) be a member on a homotopy sphere \(M\) and \(S=\partial D\) a cut. Suppose there is a vector field \(Z\) near \(S\), transverse to \(S\) and pointing out of \(D\), with \(\mathcal L_ZF=F\). Then the contact structure \(\xi=\ker(\iota_ZF|_{TS})\) is tight, \(D\) carries a positive exact filling that agrees with \(A\) near \(S\) and outside, and \(M\cong S^4\).

*Proof.* *Exactness.* Put \(\alpha=\iota_ZF\) near \(S\). Then \(d\alpha=F\), so \(A-\alpha=df\) near \(S\). Replacing \(A\) by \(A-d(\chi f)\) with a cutoff \(\chi\) near \(S\) changes nothing at the end. So \((W_S,dA)\) is an exact symplectic cobordism from \((S,\xi)\), its concave end, to the standard contact sphere \(H_R\), its convex end.

*Tightness.* \(W_S\) is \(M\) with two open balls removed, a simply connected integral homology cobordism between three-spheres. By Echeverria's naturality (import: Theorem 1 of Echeverria 2020, with \(\mathbb F_2\) coefficients), the map induced by the reversed cobordism \(W_S^\dagger\) sends the contact class of \(H_R\) to the contact class of \((S,\xi)\). The class of the standard sphere is nonzero (ibid., Corollary 4). The map is an isomorphism: on \(\overline{HM}\) a negative definite cobordism with \(b_1=0\) between rational homology spheres induces an isomorphism (import: Kronheimer and Mrowka, Proposition 39.1.2); its grading shift \(\tfrac14(c_1^2-2\chi-3\sigma)\) vanishes here; and for the three-sphere \(\widecheck{HM}\) is the image of \(\overline{HM}\), with one-dimensional graded pieces. So the class of \(\xi\) is nonzero and \(\xi\) is not overtwisted (ibid., Corollary 2; Mrowka and Rollin). A tight contact structure on \(S^3\) is isotopic to the standard one (import: Eliashberg 1992).

*Filling.* Choose an orientation-preserving diffeomorphism \(\varphi:S^3\to S\) with \(\varphi^*\alpha=h\alpha_0\), \(h>0\), where \(\alpha_0\) is the standard form on the unit sphere. Since \(D\) is a ball and orientation-preserving diffeomorphisms of \(S^3\) are isotopic to the identity (import: Cerf), \(\varphi\) extends to a diffeomorphism \(\Phi\) from the closed unit ball to \(D\). The star-shaped primitive \(A_c=k^2\alpha_0\) of the manuscript's Proposition 3.4 has boundary curvature \(d(h\alpha_0)\). Its push-forward by \(\Phi\) is a positive exact form on \(D\) with the tangential curvature of \(A\) on \(S\). The collar argument of the manuscript's Lemma 3.3 is local at the hypersurface and applies to \(S\). The result is a marked filling, and Section 1 of the manuscript gives \(M\cong S^4\). ∎

**Remarks.** (a) This is the argument of Proposition 5.1 of the [parent manuscript](../../../manuscript/last_circle_and_smooth_recognition.tex) and of Proposition A of the [review of 08](../../../reviews/claude/REVIEW_08_LAST_CIRCLE_PROOF_20261129.md), applied at \(q\) to a member instead of at an enclosing sphere of the zero circle. (b) Theorem 3.5 and Proposition 3.4 of the manuscript are special cases: their hypotheses produce a contact primitive, and they add an explicit filling. The constant \(1/10\) is not a threshold of the problem. (c) Tightness does not need \(D\) to be a ball. (d) On a homology sphere with nontrivial group the same proof runs and ends in a contradiction with Proposition 2.1. So there no cut of any member is of contact type, with either co-orientation.

## 5. The actions of invariant measures

**Import (McDuff 1987).** For an exact maximally nondegenerate \(b\) on a closed three-manifold, there is a primitive \(\alpha\) with \(\alpha(X)>0\) everywhere if and only if \(\mathcal A(\mu)>0\) for every invariant probability measure \(\mu\).

A primitive with \(\alpha(X)>0\) is a contact form positive for \(\partial D\), and the Liouville field it defines points out of \(D\). A primitive with \(\alpha(X)<0\) gives a Liouville field pointing into \(D\).

**Corollary 5.1 (working).** For every member on a homotopy sphere \(M\) and every cut:

1. some invariant measure has \(\mathcal A\ge0\) (otherwise the cut would be convex, against Proposition 3.1);
2. if every invariant measure has \(\mathcal A>0\), then \(M\cong S^4\) (Theorem 4.1);
3. if \(M\not\cong S^4\), there are invariant measures \(\mu_\pm\) with \(\mathcal A(\mu_-)\le0\le\mathcal A(\mu_+)\). The same holds on a homology sphere with nontrivial group.

So the conjecture is equivalent to: on every homotopy sphere some member has a cut all of whose invariant measures have positive action.

**The flux is one action.** The volume \(\nu\) is invariant, because \(\mathcal L_X\nu=d\iota_X\nu=db=0\), and \(\gamma\wedge b=\gamma(X)\,\nu\). Hence the helicity of the manuscript's Section 4.1 is \(\mathcal H(b)=\nu(S)\,\mathcal A(\nu/\nu(S))\). Rounds R08 and R09 prescribe this number. It is one linear functional of the trace, which is why soft methods reach it. The periodic orbit of Proposition 4.4 is a second invariant measure, with negative action, and by item 3 such measures are unavoidable on a nonstandard input.

## 6. A long tame shell fills the ball

Use a positive chart \(x\) at \(q\) with its Euclidean metric, \(r=|x|\). Let \(J_0\) be a linear complex structure, orthogonal for this metric and compatible with the orientation, \(\omega_0(u,v)=\langle J_0u,v\rangle\) and \(\lambda_0=\tfrac12\iota_E\omega_0\).

**Proposition 6.1 (working).** Let \(A_e\) be a smooth one-form on the shell \(r_a\le r\le r_b\) with curvature \(F\), and suppose
\[
 F(v,J_0v)\ \ge\ c\,|v|^2,\qquad |F(u,v)|\le C\,|u|\,|v| ,\qquad \Lambda=C/c .
\]
If
\[
 \log\frac{r_b}{r_a}\ >\ \tfrac12\log(4+8\pi\Lambda)+2.1\,\Lambda^2+\log 2 ,
\]
there is a smooth one-form \(A'\) on the ball \(r\le r_b\) with \(dA'(v,J_0v)\ge\tfrac c{64}|v|^2\) everywhere, \(A'=\tfrac c4\lambda_0\) near the center and \(A'=A_e\) near \(r=r_b\). In particular \(dA'\wedge dA'>0\).

*Proof.* *Radial gauge.* Write \(F=dr\wedge p+b\). Let \(a_0\) be a primitive of \(F|_{S_{r_a}}\) with \(|a_0|\le\pi r_aC\) (manuscript, Lemma 3.1), pulled back radially, and \(A_b=a_0+\int_{r_a}^rp\). Then \(dA_b=F\) and \(A_b(\partial_r)=0\). For a unit vector \(u\) tangent to \(S_r\) at \(x=r\hat x\),
\[
 A_b(u)=\frac{r_a}{r}\,a_0(u)+\frac1r\int_{r_a}^r s\,F_{s\hat x}(\hat x,u)\,ds .
\]
Put \(N^2=4+8\pi\Lambda\). For \(r\ge Nr_a\) the two hypotheses give
\[
 A_b(J_0\partial_r)\ \ge\ r\Big[\frac c2-\frac{c/2+\pi C}{N^2}\Big]=\frac{3c}{8}\,r=:\alpha r,
 \qquad
 |A_b(u)|\ \le\ rC\Big[\frac12+\frac{\pi-1/2}{N^2}\Big]\le 0.6\,C\,r=:\beta r .
\]
*Pointwise algebra.* Decompose \(v=a\,\partial_r+b\,J_0\partial_r+w\) with \(w\) orthogonal to both, and put \(\rho^2=a^2+b^2\). Since \(A_b(\partial_r)=0\),
\[
 (dr\wedge A_b)(v,J_0v)=\rho^2A_b(J_0\partial_r)+a\,A_b(J_0w)+b\,A_b(w)\ \ge\ \alpha r\rho^2-\sqrt2\,\beta r\,\rho|w| ,
\]
and \((dr\wedge\lambda_0)(v,J_0v)=\tfrac r2\rho^2\).

*Profiles.* Choose \(r_4=Nr_a<r_5=r_2\) with \(\log(r_5/r_4)=2.1\Lambda^2\) and \(2r_2<r_b\). Let \(\eta\) be smooth and nondecreasing, \(0\) for \(r\le r_4\), \(1\) for \(r\ge r_5\), with \(r\eta'\le(0.98\cdot2.1\,\Lambda^2)^{-1}\); a function of \(\log r\) whose derivative is a plateau bump does this. Let \(\psi\) be the flat step from \(1\) at \(r_2\) to \(0\) at \(2r_2\), with \(|\psi'|\le2/r_2\). Put \(\delta=c/4\) and
\[
 A'=\eta A_b+\delta\psi\lambda_0,\qquad
 dA'=\eta F+\eta'\,dr\wedge A_b+\delta\psi\,\omega_0+\delta\psi'\,dr\wedge\lambda_0 .
\]
*Positivity.* For \(r\le r_4\), \(dA'=\delta\omega_0\). For \(r_4\le r\le r_5\), using \(\sqrt2\beta\rho|w|\le\alpha\rho^2+\beta^2|w|^2/(2\alpha)\),
\[
 dA'(v,J_0v)\ \ge\ \delta\rho^2+\Big(\delta-\frac{r\eta'\beta^2}{2\alpha}\Big)|w|^2 ,
\]
which is at least \(\tfrac c{64}|v|^2\) because \(r\eta'<0.486/\Lambda^2\) and \(2\alpha\delta/\beta^2\ge0.5208/\Lambda^2\), so the second coefficient is at least \(0.066\,\delta\). For \(r_2\le r\le2r_2\), \(\eta=1\) and \(dA'(v,J_0v)\ge c|v|^2-2\delta\rho^2\ge\tfrac c2|v|^2\). For \(r\ge2r_2\), \(dA'=F\). *Gauge.* \(A_e-A_b\) is closed on the shell, hence \(df\); add \(d(\zeta f)\) with \(\zeta=1\) near \(r\ge2r_2\) and \(\zeta=0\) for \(r\le r_2\). ∎

The check script `check_long_tame_shell.py` of the review verifies the constants for five values of \(\Lambda\) and runs the construction on three random forms with oscillations at all scales from \(1\) to \(10^{-10}\) and \(\Lambda\) between \(1.4\) and \(3.2\). The minimum of \(dA'(v,J_0v)/|v|^2\) over 120,000 sample points is the inner value \(\delta=c/4\) in all three runs, above the guaranteed \(c/64\).

**Remarks.** (a) The hypothesis is convex in \(F\) and asks for no closeness to a constant form. Proposition 3.2 of the manuscript asks for closeness on one dyadic shell; its hypothesis implies tameness for the complex structure of \(F_0\). (b) The constants are not sharp. (c) The proposition is stated for constant bounds. A version with bounds that scale along the shell, with pointwise dilatation \(\Lambda\) and a doubling condition, should hold by the same proof and would cover the control \(Q^*\lambda=r^6\alpha\) of the manuscript's Section 3. It is not proved here. (d) For a linear complex structure that is not orthogonal in the chart metric, apply the proposition in linear coordinates adapted to it.

**Corollary 6.2 (working).** Suppose that on a punctured neighborhood of \(q\) a member's curvature satisfies \(F(v,Jv)\ge c|v|^2\) and \(\lVert F\rVert\le C\) for an almost complex structure \(J\) that is continuous at \(q\) and constants \(0<c\le C\), in the metric of a chart. Then \(M\cong S^4\). (Where \(\lVert J-J(q)\rVert\le c/(2C)\) the curvature tames the constant structure \(J(q)\), with \(F(v,J(q)v)\ge\tfrac c2|v|^2\). A linear change of coordinates makes \(J(q)\) orthogonal and changes the two constants by bounded factors. Proposition 6.1 then applies on a long shell.)

**Corollary 6.3 (working).** If \(M\not\cong S^4\), or on a homology sphere with nontrivial group, then for every member, every positive chart at \(q\), every orthogonal \(J_0\) and every \(\Lambda\ge1\): on every shell of logarithmic thickness \(\tfrac12\log(4+8\pi\Lambda)+2.1\Lambda^2+\log2\) contained in the chart, \(\sup\lVert F\rVert>\Lambda\,\inf_{|v|=1}F(v,J_0v)\).

This is a quantitative form of the observation that a member on a nonstandard input cannot be measured into submission near \(q\): its twisting relative to every fixed complex structure is unbounded at every scale.

## 7. Members with an exact Lagrangian torus

**Proposition 7.1 (working).** Let \(M\) be any homotopy sphere, the standard one included, with held data as in the manuscript's Corollary 4.1, and let \(U\) be a coordinate ball in the free region, disjoint from enlarged held sets. There is a member, with the same held data, that has an exact Lagrangian torus \(T\subset U\). For such a member no cut \(S=\partial D\) with \(T\cap D=\varnothing\) admits a positive exact filling of \(D\) agreeing with the member near \(S\).

*Proof.* In complex coordinates on \(U\) let \(T=\{|z_1|=|z_2|=\epsilon\}\), \(\sigma\) the standard form and \(\lambda\) its radial primitive. On a neighborhood of \(T\) the one-form \(\lambda_T=\kappa\big(\lambda-\tfrac{\epsilon^2}2(d\theta_1+d\theta_2)\big)\) satisfies \(d\lambda_T=\kappa\sigma\) and \(\lambda_T|_T=0\). Homotope the positive formal tensor to \(\kappa\sigma\) on \(U\), as in the proof of Corollary 4.1, and hold the primitive \(\lambda_T\) on a closed neighborhood of \(T\) with boundary \(T^3\). The free complement is connected and keeps its exit at \(q\). The relative theorem gives a member equal to \(\lambda_T\) near \(T\). If a cut with \(T\) outside \(D\) could be filled, the resulting marked filling would be symplectomorphic near its compact part to a subset of a polydisk in standard \(\mathbb R^4\), by the splitting of Section 1, and \(T\) would be a closed exact Lagrangian there: the filling agrees with the member outside \(D\), so its primitive vanishes on \(T\), and on the contractible polydisk any two primitives differ by an exact form. That contradicts Gromov's theorem (import: Gromov 1985, 2.3.B). ∎

So on the standard sphere, with the standard second point and any held germs, there are members that fill at no cut inside a prescribed neighborhood of \(q\). Whether a member fills is decided by the symplectic topology of its whole exterior.

## 8. The flexible side

**Import (Eliashberg and Murphy, Theorem 1.1 and Proposition 1.10).** An almost symplectic cobordism between nonempty contact manifolds, overtwisted at the negative end and, in dimension four, also at the positive end, carries a Liouville structure in its formal class. In dimension four the condition on the positive end is essential.

For the cobordism \(W\) obtained from \(M\) by removing open balls at \(p\) and \(q\), with contact-type ends:

| Concave end at \(q\) | Convex end at \(p\) | Existence |
| --- | --- | --- |
| overtwisted | overtwisted | always, in each admissible formal class (import) |
| tight | tight | if and only if \(M\cong S^4\) (the filling step of Theorem 4.1, then Geiges and Zehmisch, Corollary 3.2, and Cerf; conversely the standard shell) |
| overtwisted | tight | never (the tightness step of Theorem 4.1) |
| tight | overtwisted | never (fill the concave end by Theorem 4.1's last step; a filling of an overtwisted structure contradicts Gromov and Eliashberg) |

The branch's target is the second row. The h-principle it uses lives on the open manifold \(V\) and gives ends at \(q\) that are not of contact type at all.

## 9. A fixed almost complex structure: convexity and compact cycles

Write \(\beta=d\lambda_\infty\) for the standard form of the marked end (the manuscript's \(\beta_1\)). Say that an almost complex structure \(J\) on \(X\) is *standard at infinity* if on an end tail it equals the constant complex structure \(J_1\) of the end chart with \(\beta(u,J_1v)=\langle u,v\rangle/\sqrt2\), for which \(\beta\) is a Kähler form. A *complex cycle* is a closed two-current \(T\) with \(T(\varphi)>0\) for every two-form \(\varphi\) with \(\varphi(v,Jv)>0\) for all \(v\ne0\). Closed \(J\)-holomorphic curves and foliation cycles of \(J\)-holomorphic laminations are examples.

**Proposition 9.1 (working; one import).** Let \(J\) be standard at infinity. The following are equivalent.

1. There is a one-form \(A\) on \(X\) with \(dA(v,Jv)>0\) for \(v\neq0\) and \(dA=\kappa\beta\) on an end tail, for some \(\kappa>0\).
2. \(X\) carries no nonzero complex cycle with compact support.

When they hold, \(M\cong S^4\). For fixed \(J\) and \(\kappa\), the forms in (1) are a convex set.

*Proof.* Convexity is clear. (1) implies (2): a compactly supported cycle bounds a compactly supported three-current because \(H_2(X)=0\), so \(T(dA)=0\), against positivity. (2) implies (1): add the line at infinity to get a closed almost complex manifold \(\widehat X\) containing a holomorphic sphere \(L_\infty\). Let \(\phi=|x|^2\) on the end and \(\Theta=dd^cg(\log(1+\phi))\) with \(g\) convex, nondecreasing, zero below a level and affine above a higher one. \(\Theta\) is a closed semipositive form on \(\widehat X\), strictly positive near \(L_\infty\). If \(T\) is a nonzero null-homologous complex cycle on \(\widehat X\), then \(T(\Theta)=0\), so \(T\) has no mass near \(L_\infty\) and is a compactly supported cycle in \(X\), which (2) excludes. By Sullivan's theorem (import: Sullivan 1976, Theorem III.2, as stated by Cattalani, Proposition 1.1), \(\widehat X\) has a symplectic form \(\hat\omega\) taming \(J\). On \(X\) write \(\hat\omega=d\theta\) and put
\[
 \omega''=d\big((1-\chi(\phi))\,\theta\big)+N\,dd^c g_1(\phi),
\]
with \(\chi\) a cutoff rising from \(0\) to \(1\) on \([\phi_1,\phi_2]\) and \(g_1\) convex, zero below \(\phi_0<\phi_1\), strictly convex on \([\phi_1,\phi_2]\) and affine beyond \(\phi_3>\phi_2\). Since \(dd^cg_1(\phi)=g_1'\,dd^c\phi+g_1''\,d\phi\wedge d^c\phi\) and \((d\phi\wedge d^c\phi)(v,Jv)=d\phi(v)^2+d\phi(Jv)^2\), the term \(\chi'\,d\phi\wedge\theta\) is dominated for large \(N\), and \(\omega''\) tames \(J\), equals \(\hat\omega\) on the compact part and a constant multiple of \(\beta\) at infinity. *Recognition.* Pull \(\omega''\) back by a diffeomorphism of \(X\) that is a dilation near infinity; the result is a marked filling, and Section 1 of the manuscript applies. ∎

**Corollary 9.2 (reformulation).** The conjecture holds for \(M\) if and only if \(X\) has an almost complex structure, standard at infinity, without compact complex cycles. On a homology sphere with nontrivial group, every almost complex structure standard at infinity has a nonzero compact complex cycle.

As the working rules require, this is a reformulation and no progress on existence. Its use is that it replaces the existential member by a dichotomy for each explicit \(J\): a taming form, found in a convex set, or an obstruction current. In the closed manifold \(\widehat X\) tameness follows if any two points are joined by a closed connected holomorphic curve (import: Cattalani, Theorem 1, case (c), with \(L_\infty\) as the embedded rational curve). Conversely a tamed structure has a holomorphic line through any two points (import, from memory: Gromov's compactness argument for the class of the line, whose curves are embedded, regular, of least area, and meet pairwise once).

**Proposition 9.3 (working; a rigid form of the one-point reduction).** Let \(J\) be an almost complex structure on \(X\), standard at infinity, and suppose a closed two-form on \(X\setminus\{q\}\) tames \(J\) there. Then every nonzero compact complex cycle of \(J\) in \(X\) contains \(q\) in its support.

*Proof.* A cycle with \(q\) outside its support bounds a three-current with compact support in \(X\setminus\{q\}\), because removing a point does not change \(H_2\). ∎

The converse would give a controlled replacement for the members of Theorem 2.2: if every compact cycle of \(J\) passes through \(q\), a taming exact form on \(X\setminus\{q\}\), standard at infinity, with all wildness at \(q\) carried by the cycles through \(q\). When this section was written the converse was open. Section 10 shows that it fails whenever one of the cycles is a holomorphic curve.

## 10. A puncture on a holomorphic curve

Added after the first pass of the session, in answer to the question left open in Section 9. Let \(B^*=\{0<|z|<r_0\}\subset\mathbb C^2\) with the standard complex structure \(J_0\), and \(S_r\) the sphere of radius \(r\). Because \(H^2(B^*)=H^1(B^*)=0\), a closed two-form on \(B^*\) has a primitive, and the integral of a primitive over a closed curve does not depend on the primitive.

**Theorem 10.1 (working; no import).** Let \(\varphi\) be a closed two-form on \(B^*\) with \(\varphi(v,J_0v)>0\) for \(v\ne0\), and \(\theta\) a primitive. For every complex line \(L\) through the origin and every \(r<r_0\),
\[
 \mathcal A_L(r)=\oint_{L\cap S_r}\theta>0 ,
\]
the circle being oriented as the boundary of the disk \(L\cap\{|z|\le r\}\).

*Proof.* *Reduction to invariant forms.* The action \(z\mapsto e^{it}z\) is holomorphic and preserves \(L\), the spheres and the circle \(L\cap S_r\). Averaging \(\varphi\) and \(\theta\) over it keeps closedness, the taming inequality, which is a convex condition, and the number \(\mathcal A_L(r)\). So assume both are invariant.

*A coframe.* Let \(E=r\partial_r\), let \(R=J_0E\) be the generator of the action, \(e_1=\partial_r\), \(e_2=J_0\partial_r=R/r\), and \(\xi\) the field of complex lines orthogonal to the radial complex lines. Let \(\eta\) be the one-form with \(\eta(R)=1\), \(\eta(E)=0\), \(\eta|_\xi=0\). With \(\pi\colon\mathbb C^2\setminus\{0\}\to\mathbb{CP}^1\), one has \(d\eta=\pi^*\omega_P\), where \(\omega_P=2\,dx\wedge dy/(1+x^2+y^2)^2\) in the affine coordinate \(x+iy\); \(d\eta\) vanishes on \(e_1,e_2\) and \(d\eta(w,J_0w)=2|w|^2/r^2\) for \(w\in\xi\). Every invariant one-form is
\[
 \theta=u\,\eta+g\,dr+\pi^*\tau_r
\]
with invariant functions \(u,g\) and a one-form \(\tau_r\) on \(\mathbb{CP}^1\) depending on \(r\). The circle \(L\cap S_r\) is an orbit of \(R\), so \(\mathcal A_L(r)=2\pi\,u(r,[L])\).

*The quadratic form.* Write \(v=a\,e_1+b\,e_2+w\) with \(w\in\xi\) and \(\rho^2=a^2+b^2\), so that \(dr(v)=a\), \(dr(J_0v)=-b\), \(\eta(v)=b/r\), \(\eta(J_0v)=a/r\). Evaluating the terms of \(d\theta=u_r\,dr\wedge\eta+d_Hu\wedge\eta+u\,d\eta+dg\wedge dr+dr\wedge\partial_r\tau_r+\pi^*d\tau_r\) (here \(d_H\) is the differential along \(\mathbb{CP}^1\)) gives
\[
 d\theta(v,J_0v)=\frac{u_r}{r}\,\rho^2+\pi^*\kappa_r(w,J_0w)+a\,\epsilon(J_0w)+b\,\epsilon(w),
 \tag{10.1}
\]
with \(\kappa_r=u\,\omega_P+d\tau_r=:k\,\omega_P\) on \(\mathbb{CP}^1\), \(\epsilon=\pi^*\bar\epsilon_r\) and \(\bar\epsilon_r=\partial_r\tau_r-dg-\tfrac1r\,du\circ J\). The coefficient of \(a\) is \(\epsilon(J_0w)\) because \(du\circ J\circ J=-du\). For fixed \(w\) the last two terms are bounded below by \(-\rho\,|\epsilon|_w\), with equality for one direction of \((a,b)\), where \(|\epsilon|_w^2=\epsilon(w)^2+\epsilon(J_0w)^2=|\bar\epsilon_r|^2\,d\eta(w,J_0w)\) and the norm of \(\bar\epsilon_r\) is taken in the metric of area form \(\omega_P\). So (10.1) is positive for all \(v\ne0\) exactly when \(u_r>0\), \(k>0\) and \(|\bar\epsilon_r|^2<4(u_r/r)\,k\). With \(s=\log r\) and \(e=r\,\bar\epsilon_r\) this reads
\[
 u_s>0,\qquad k>0,\qquad |e|^2<4\,u_s\,k .
 \tag{10.2}
\]

*Closedness read on the base.* From the definitions, \(\partial_r\kappa_r=u_r\,\omega_P+d\,\partial_r\tau_r=u_r\,\omega_P+d\bar\epsilon_r+\tfrac1r\,d(du\circ J)\), and \(d(du\circ J)=-(\Delta u)\,\omega_P\) for the Laplacian of the metric with area form \(\omega_P\). Writing \(de=(\operatorname{curl}e)\,\omega_P\),
\[
 k_s=u_s-\Delta u+\operatorname{curl}e .
 \tag{10.3}
\]
Since \(\int d\tau_r=0\), also \(\int k\,\omega_P=\int u\,\omega_P=:m(s)\). It is positive by (10.2) and increasing in \(s\).

*The contradiction.* Suppose \(u(s_0,w_0)\le0\). Because \(u_s>0\), for any \(s_1<s_0\) we have \(u(s_1,w_0)<0\), so there are \(c>0\) and a function \(\psi\ge0\) supported near \(w_0\) with \(\int\psi\,\omega_P=1\) and \(\int u(s_1,\cdot)\,\psi\,\omega_P=-c\); then \(\int u(s,\cdot)\,\psi\,\omega_P\le-c\) for all \(s\le s_1\). Let \(\Psi\ge0\) solve \(\Delta\Psi=\psi-1/\!\int\omega_P\) and put \(I(s)=\int(k-u)\,\Psi\,\omega_P\). Adding a constant to \(\Psi\) does not change \(I\), which is why \(\Psi\ge0\) may be assumed.

Lower bound: for \(s\le s_1\), \(I(s)\ge-\int u(s,\cdot)\Psi\,\omega_P\ge-\int u(s_1,\cdot)\Psi\,\omega_P\), since \(k>0\), \(\Psi\ge0\) and \(u\) decreases as \(s\) decreases.

Growth: by (10.3), \(\tfrac{d}{ds}I=\int(-\Delta u+\operatorname{curl}e)\Psi\,\omega_P=-\int u\,\psi\,\omega_P+m/\!\int\omega_P+\int\Psi\,de\ge c-\lVert d\Psi\rVert_\infty\int|e|\,\omega_P\). By (10.2) and the Cauchy–Schwarz inequality, \(\int|e|\,\omega_P\le2(\int u_s\,\omega_P)^{1/2}m^{1/2}\), and \(\int_s^{s_1}\!\int u_s\,\omega_P\,ds'=m(s_1)-m(s)\le m(s_1)\). Hence \(\int_s^{s_1}\!\int|e|\,\omega_P\,ds'\le2\,m(s_1)\,(s_1-s)^{1/2}\) and
\[
 I(s)\le I(s_1)-c\,(s_1-s)+2\,\lVert d\Psi\rVert_\infty\,m(s_1)\,(s_1-s)^{1/2}\ \longrightarrow\ -\infty\quad(s\to-\infty),
\]
against the lower bound. So \(u>0\) everywhere. ∎

The script `check_puncture_positivity.py` of the review's checks folder verifies identity (10.1) for a random invariant one-form at twelve points (the left side from a symbolic exterior derivative in Cartesian coordinates), the convention \(d(du\circ J)=-(\Delta u)\,\omega_P\), and the positivity of the actions in two examples. It tests the formulas used. It does not test the theorem, which is a statement about the whole punctured ball.

**Corollary 10.2 (working).** \(\mathcal A_L\) is increasing in \(r\), and every punctured complex line has finite area: \(\int_{L\cap\{0<|z|<r\}}\varphi=\mathcal A_L(r)-\lim_{\rho\to0}\mathcal A_L(\rho)\le\mathcal A_L(r)\). (By Stokes' theorem the area of the annulus of \(L\) between radii \(\rho\) and \(r\) is \(\mathcal A_L(r)-\mathcal A_L(\rho)>0\). The limit exists and is nonnegative by Theorem 10.1. It is zero for a form that is smooth across the puncture.)

**Corollary 10.3 (working).** Let \(J\) be an almost complex structure on \(X\), integrable near \(q\), and \(Z\subset X\) a compact \(J\)-holomorphic curve through \(q\) that is a single embedded disk near \(q\). Then no closed two-form on \(X\setminus\{q\}\) tames \(J\). The same holds on an integral homology sphere.

*Proof.* In holomorphic coordinates at \(q\) in which \(Z\) is a line \(L\) near \(q\), a closed form \(\varphi\) on \(X\setminus\{q\}\) is exact, \(\varphi=d\theta\), because \(H^2(X\setminus\{q\})=0\). Stokes' theorem on \(Z\) minus the disk gives \(\int_{Z\setminus\{|z|<r\}}\varphi=-\mathcal A_L(r)<0\), while taming makes the left side positive. ∎

**What this decides.** (a) The converse of Proposition 9.3 fails when one of the cycles is a holomorphic curve through \(q\) of this kind: then there is no closed taming form on \(X\setminus\{q\}\) at all, whatever the other cycles do. Deleting a point of an obstruction curve never gives a twice-punctured solution that tames \(J\). (b) For members: if the curvature of a member tames an almost complex structure defined on all of \(X\) and integrable near \(q\), no compact holomorphic curve of that structure passes through \(q\) as an embedded disk. (c) In the example \(\omega_{\rm std}+c\,dd^c\log(|z_1|^4+|z_2|^2)\) the limits \(\lim_{r\to0}\mathcal A_L(r)/2\pi\) are \(4c\) on the line \(z_2=0\) and \(2c\) on every other line, so the limit can depend on the direction.

**Open, and not claimed.** *Removal of the puncture.* If a closed two-form on \(X\setminus\{q\}\) tames a structure that is integrable near \(q\), is there one on \(X\)? Equivalently, can the punctured ball be filled, or filled after adding an exceptional sphere, with agreement near the outer sphere? If yes, a member can tame a structure that extends over \(q\) only on the standard sphere, and the wildness of members at \(q\) is exactly the failure of every tamed structure to extend. *Heuristics for it, none of them proved here:* the limits of Corollary 10.2 should agree for almost every line, because the averages of \(u\) over \(s\) are weakly harmonic on \(\mathbb{CP}^1\); the \((1,1)\) part of \(\varphi\) should be integrable near the puncture, by Theorem 10.1 and the positivity of the form; for forms of type \((1,1)\) the filling follows by regularizing a potential; and by a separation argument the filling over the blown-up ball should exist exactly when no positive closed current of bidimension \((1,1)\) on \(B^*\) has nonpositive action on the outer sphere. The case of a structure that is not integrable near \(q\), and of cycles that are not curves near \(q\), are also open. These questions are contest TAM-K1 of [sub-investigation 10](../../../../10_tame_structures_and_punctures/README.md).

## 11. What this does and does not give

It gives the exact location of the difficulty in the branch's formulation, three hypotheses that can be dropped (the Hopf pinching constant, the dyadic closeness, any assumption of tightness), two families of necessary conditions on every member of a nonstandard input (actions of both signs at every cut; unbounded dilatation on long shells), a formulation with a convex primal problem, and a positivity theorem at a puncture which shows that a second puncture on a holomorphic curve does not help. It does not give a mechanism that uses simple connectivity. Every statement above holds on \(Y_H\) as well, where the conclusion is that no filling exists. The step that separates a homotopy sphere from \(Y_H\) is still missing here, as it is in the parent and in the decision program (contest K3).

Requests for the next sessions, in order: an independent replay of Sections 2 to 7, 9 and 10; a formal-statement request for Theorem 4.1 with its four imports listed in the ledger, and for Theorem 10.1, which has none; the scale-covariant version of Proposition 6.1; the removal of the puncture. They are tasks of [sub-investigation 10](../../../../10_tame_structures_and_punctures/README.md). A second frame, in which simple connectivity enters at the first step, is proposed in [sub-investigation 11](../../../../11_contact_convexity_and_open_books/README.md).
