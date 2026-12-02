# TAM-E06 · A scale-covariant tame shell

2 December 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen non-author assignment requested `gpt-6.2-sol` at ultra effort. The runtime exposes the GPT-6 family, with no independent confirmation of the exact variant or effort. Input checkout `273b32711d0171b65d4b7fadfbbd292b512460f5` and the [frozen request](../research-progress/handoffs/REQUEST_E01_E04_E05_E06_20261202.md).

**Working project theorem.** The curvature and primitive bounds in this note are analytic. The [reproducible check](../numerics/e06_scale_shell.py) and its [output](../numerics/e06_run.txt) are floating-point diagnostics on two explicit radial models. This packet independently reconstructs QAF Proposition 8.5's annular homotopy and derives a sufficient estimate for scale-dependent margins. Its local proof uses no external theorem. Inputs opened at the point of dependence were [QAF Proposition 8.5](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/rigidity_and_tameness.tex), [QAF Lemma 3.1 and the Section 3 radial control](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex), the [preceding derivation](../../08_last_circle_proof/02_quaternionic_annular_fillings/notes/claude/RIGID_AND_FLEXIBLE_AT_THE_SECOND_PUNCTURE_20261201.md#6-a-long-tame-shell-fills-the-ball), and the [preceding numerical check](../../08_last_circle_proof/02_quaternionic_annular_fillings/reviews/claude/REVIEW_02_QUATERNIONIC_ANNULAR_FILLINGS_20261201_checks/check_long_tame_shell.py).

## Statement

Let \(0<a<b\) in an oriented Euclidean chart in real dimension four. Let \(J_0\) be constant, orthogonal and compatible with the orientation, and define \(\omega_0(u,v)=\langle J_0u,v\rangle\), \(\lambda_0=\tfrac12\iota_E\omega_0\) with \(E=x\). Write \(r=|x|\), \(n=x/r\), and \(\alpha=j_1^*\lambda_0\) for the one-form on the unit sphere, using its radial pullback when writing angular forms. Then \(\lambda_0=r^2\alpha\) and \(d\lambda_0=\omega_0\).

Suppose a smooth one-form \(A_e\) on \(a\le r\le b\) has curvature \(F=dA_e\), and at every point on the shell and all vectors \(v\),
\[
 F(v,J_0v)\ge c(r)|v|^2,\qquad \|F\|_{\rm op}\le\Lambda c(r),\qquad c(r)>0,\quad \Lambda\ge1.
\]
Here \(\|F\|_{\rm op}=\sup_{|u|=|v|=1}|F(u,v)|\). Smoothness on the closed shell is understood as extension to a neighborhood. The positive comparison function \(c\) needs no regularity or doubling property. If
\[
 \log(b/a)> \frac{\Lambda}{2}\log(2+4\pi\Lambda^2)+6\Lambda^2,
\]
there is a smooth one-form \(A'\) on the closed ball \(r\le b\) with \(A'=A_e\) on an outer collar, \(A'=\Lambda c(a)\lambda_0\) near the center, and
\[
 dA'(v,J_0v)\ \ge\ \begin{cases}
 \Lambda c(a)|v|^2,&0\le r<a,\\
 \tfrac12c(r)|v|^2,&a\le r\le b.
 \end{cases}
\]
In particular \((dA')^2\) is positive in the chart orientation. The linear homotopy from \(\omega_0\) to any two-form taming \(J_0\) consists of nondegenerate forms, so the orientation sign follows from that of \(\omega_0^2\).

## Radial primitive and the averaged Hopf action

Write the polar pullback of \(F\) as \(dr\wedge p(r)+b(r)\) in angular forms on the unit sphere and denote by \(j_r(n)=rn\) the physical sphere parameterization. Closedness gives \(d_{S^3}b(r)=0\) and \(b'(r)=d_{S^3}p(r)\). On the inner physical sphere choose a primitive \(a_0\) of the tangential curvature with \(\|a_0\|_\infty\le\pi a\Lambda c(a)\), using QAF Lemma 3.1. The lemma's sign follows from averaging the homotopy formula \(g^*b-b=dK_g b\) over rotations. The average of \(g^*b\) vanishes by the point isotropy, so the primitive is \(-\operatorname{avg}_g K_gb\). Principal rotation paths have speed at most \(\pi a\) on \(S_a\).

Define \(A_b=j_a^*a_0+\int_a^r p(s)\,ds\), with zero radial component. Then \(dA_b=F\). For a physical tangential unit vector \(u\in n^\perp\), regarded also as the same Euclidean vector at \(an\),
\[
 A_b(u)_{rn}=\frac{a}{r}(a_0)_{an}(u)+\frac1r\int_a^r s F_{sn}(n,u)\,ds. \tag{1}
\]
The factor \(s\) is from \(dj_s\); \(1/r\) converts the angular covector to its physical value. Equation (1) is the QAF radial normalization and preserves the sign of \(F(n,J_0n)\) in the outward integral.

Put \(R=J_0n\) on the unit sphere and write \(d\nu\) for its round measure with outward orientation. In the oriented orthonormal frame \((R,e,J_0e)\), the unit horizontal vector \(e\) may be chosen locally, \(\alpha(R)=1/2\) and \(d\alpha(e,J_0e)=1\). Hence \(a\wedge d\alpha=a(R)d\nu\) for any angular one-form \(a\). If \(P(r)\) is the normalized spherical average of \(A_b(R)\) in angular coordinates, Stokes on \(S^3\) gives
\[
 P(r)=\frac{\int_{S^3} A_b\wedge d\alpha}{\operatorname{vol}(S^3)}
     =\frac{\int_{S^3} j_r^*F\wedge\alpha}{\operatorname{vol}(S^3)}
     =\tfrac{r^2}{2}\operatorname{avg}_n F_{rn}(e,J_0e),\qquad
 P'(r)=r\operatorname{avg}_n F_{rn}(n,J_0n).
\]
The first two integrals use angular forms. The identity for \(P'\) follows from \(\partial_r A_b=p(r)\), with \(p(r)(R)=r F_{rn}(n,J_0n)\). Thus \(P\) is smooth and
\[
 \tfrac12 r^2c(r)\le P(r)\le\tfrac12\Lambda r^2c(r),\qquad
 rc(r)\le P'(r)\le \Lambda rc(r),\qquad
 P'(r)\ge\tfrac{2}{\Lambda r}P(r). \tag{2}
\]
In particular \(P(r)\ge P(a)(r/a)^{2/\Lambda}\). Equation (2) also gives \(F_{sn}(n,J_0n)\ge P'(s)/(\Lambda s)\) and \(|F_{sn}(n,u)|\le\Lambda P'(s)/s\) pointwise, so the integrals in (1) satisfy
\[
 \int_a^r sF_{sn}(n,J_0n)\,ds\ge\frac{P(r)-P(a)}{\Lambda},\qquad
 \left|\int_a^r sF_{sn}(n,u)\,ds\right|\le\Lambda(P(r)-P(a)). \tag{3}
\]

The first issue with substituting \(c(r)\) into the original constant-scale proof is the radial integral. For arbitrary doubled profiles the ratio \(\int_a^r s c(s)\,ds/(r^2c(r))\) can diverge with shell length. For example, it is \(\log(r/a)\) for \(c(r)=r^{-2}\). Equations (2)–(3) supply the needed comparison from the geometry of an actual tame closed form. They also exclude the profile \(r^{-2}\) on shells with \((b/a)^{2/\Lambda}>\Lambda\), since \(P(a)\ge1/2\) and \(P(b)\le\Lambda/2\). The averaged action is positive even when the primitive in (1) has negative values on individual Hopf tangent vectors at the inner radius.

## Cutoffs and the cap

Let \(N=2+4\pi\Lambda^2\) and take radii \(r_4=a N^{\Lambda/2}\), \(r_5=r_4\exp(2\Lambda^2)\) and \(r_6=r_5\exp(4\Lambda^2)<b\). For \(r\ge r_4\), \(P(r)\ge NP(a)\) and \(\pi a^2\Lambda c(a)\le2\pi\Lambda P(a)\). Equation (1) yields
\[
 A_b(J_0n)\ge\frac{P(r)-(1+2\pi\Lambda^2)P(a)}{\Lambda r}\ge\frac{P(r)}{2\Lambda r},\qquad
 |A_b|\le\frac{\Lambda[P(r)+(2\pi-1)P(a)]}{r}\le\frac{2\Lambda P(r)}{r}. \tag{4}
\]
With \(v=xn+yJ_0n+w\), \(w\perp n,J_0n\) and \(\rho^2=x^2+y^2\),
\[
 \begin{split}
 (dr\wedge A_b)(v,J_0v)
 &=\rho^2 A_b(J_0n)+A_b(xJ_0w+yw)\\
 &\ge \frac{P(r)}{r}\bigl(\rho^2/(2\Lambda)-2\Lambda\rho|w|\bigr)
 \ge -\frac{2\Lambda^3P(r)}{r}|w|^2.
 \end{split} \tag{5}
\]
Here \(|xJ_0w+yw|=\rho|w|\) and the last inequality completes the square.

Extend \(P\) across \([0,a]\) to a smooth increasing function \(P_*\) for \(r>0\), with \(P_*=P\) for \(r\ge a\) and \(P_*=c(a)r^2/4\) near zero. For an explicit extension, set \(P_*(r)=\int_0^r s f(s)\,ds\) below \(a\). Begin with \(f=c(a)/2\) away from a short left collar of \(a\), blending there to the smooth continuation of \(P'(s)/s\) from the shell. Equation (2) and continuity allow collar values between \(c(a)/2\) and \(2\Lambda c(a)\). With width less than \(a/(32\Lambda)\), the preliminary integral is at most \(5a^2c(a)/16<P(a)\). Add an appropriately normalized nonnegative smooth bump to \(f\) in \((a/4,a/2)\) to make the integral at \(a\) equal \(P(a)\). This gives literal equality with the continued \(P\) near \(a\), and \(P_*(r)/r^2\ge c(a)/4\), \(P_*'(r)/(2r)\ge c(a)/4\) on \(0<r<a\).

Choose smooth cutoff functions \(\eta\) increasing from zero to one on \([r_4,r_5]\) and \(\psi\) decreasing from one to zero on \([r_5,r_6]\), with constant plateaus off those intervals and \(r|\eta'|\le1/\Lambda^2\), \(r|\psi'|\le1/(2\Lambda^2)\). One explicit choice in normalized log radius \(t\in[0,1]\) uses the step \(S(t)=j(t)/(j(t)+j(1-t))\), where \(j(t)=\exp(-1/t)\) for \(t>0\) and \(j(t)=0\) otherwise. For \(x=2t-1\), \(S'(t)=2(1+x^2)/[(1-x^2)^2\cosh^2(2x/(1-x^2))]\le2\), using \(\cosh^2 y\ge1+y^2\). Use \(S\) for \(\eta\) and \(1-S\) for \(\psi\).

Set \(\widetilde A=\eta A_b+4\Lambda\psi P_*\alpha\). For any smooth scalar profile \(k=k(r)\), the contribution from \(d(k\alpha)\) to the taming quadratic form is
\[
 d(k\alpha)(v,J_0v)=\frac{k'(r)}{2r}\rho^2+\frac{k(r)}{r^2}|w|^2. \tag{6}
\]
Indeed \(d(k\alpha)=k' dr\wedge\alpha+k\,d\alpha\) and the physical Hopf tangent is \(J_0n\), with \(\alpha(J_0n)=1/(2r)\). In particular the derivative term has the positive sign for an increasing profile. For \(r\le r_4\), formula (6) and the bounds on \(P_*\) and \(P\) give the asserted curvature bounds. On \([r_4,r_5]\), \(\eta F\) is nonnegative on \((v,J_0v)\). From (5), the possible loss in the horizontal coefficient from \(\eta'dr\wedge A_b\) is at most \(2\Lambda P/r^2\). The cap contributes \(4\Lambda P/r^2\) horizontally and \(2\Lambda P'/r\) radially. The total is at least \(\Lambda c(r)|v|^2\). On \([r_5,r_6]\) the exterior curvature is fully present and only the \(\psi'\) term can be negative. Its loss is at most
\[
 \frac{4\Lambda|\psi'|P}{2r}\le\frac{P}{\Lambda r^2}\le\frac{c(r)}2
\]
by (2). Outside \(r_6\), \(d\widetilde A=F\).

On the shell \(A_e-A_b=df\) since it is closed and the shell retracts onto \(S^3\), which has zero first de Rham cohomology. With \(\chi=1-\psi\) set \(A'=\widetilde A+d(\chi f)\), extending the correction by zero inside \(r_5\). It has the same curvature and equals \(A_e\) as a one-form for \(r\ge r_6\). This concludes the local proof.

## Controls and bearing

For QAF's model \(A_e=r^6\alpha=Q^*\lambda_0\) with \(Q(x)=r^2x\), (6) gives the radial complex-plane coefficient \(3r^4\) and the horizontal coefficient \(r^4\), with no mixed blocks. Thus \(c(r)=r^4\), \(\Lambda=3\), \(P(r)=r^6/2\), and \(F\wedge F=6r^8\,d^4x\). The sufficient logarithmic thickness is about \(61.119\). The check includes a deliberately large exact term in \(a_0\) that reverses the Hopf sign somewhere at \(r=a\) while respecting the QAF bound. It checks the full primitive at both plateaus, the skew-matrix quadratic form during both ramps and the bounds in (4). A second radial control \(A_e=r^{1/2}\alpha\) has a decreasing profile \(c(r)=r^{-3/2}/4\) with \(\Lambda=4\), which is also covered. The inner comparison profiles used in the check are explicit specializations of the extension above.

The argument inside a chart has the same hypotheses on the spin of the Poincaré homology sphere and on the integral homology sphere with Higman's group. For a marked twice-punctured primitive, literal agreement glues this cap to the exterior. The resulting marked filling would imply a standard puncture by QAF §1, using zero integral \(H_2\) of the compact side and the relative splitting. In the primary text Gromov, *Invent. Math.* **82** (1985), p. 337, §§2.4.A₁–A₂, the two embedded symplectic spheres have trivial normal bundle, a single positive transverse intersection, common area generating the sphere periods, and a product germ for the relative assertion. QAF's cap in the product of equal-area spheres satisfies those premises. Thus on both controls the shell hypothesis itself fails for every marked twice-punctured primitive, since each has a nontrivial fundamental group. The local lemma applies on both as a conditional, while selecting a marked exterior with such a shell on a smooth type of unknown standardness remains open. [QAF §1](../../08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_annular_fillings.tex) · [Gromov, primary journal text](https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/945.pdf#page=31)
