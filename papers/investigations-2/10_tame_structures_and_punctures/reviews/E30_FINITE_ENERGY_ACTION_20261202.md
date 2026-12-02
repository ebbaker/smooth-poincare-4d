# TAM-E30 · Finite-energy removal and the boundary action

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded non-author analytical replay, classified E because the derivation, test class and completion test were fixed. The recommended routing is gpt-6.2-sol at ultra effort. The actual serving variant and effort are unavailable to this reader. Checkout 44c0369197dd90aa55b7dd208a9f2394049eaf0e with the R08 working tree and R09 freeze. The SHA-256 prefixes are 8b06a1518ba49b88 for revision 1 of the request, d6a647c31b188e14 for E13 and 4070b1c765459236 for E24. [Frozen request](../research-progress/handoffs/REQUEST_E27_E30_ISOLATED_SHELLS_20261202.md) · [E13](E13_RELATIVE_ACTION_20261202.md) · [E24](E24_CUBIC_ACTION_20261202.md) · [§11](../manuscript/removal_of_a_puncture.tex)

**Verdict.** The finite-energy action implication replays under the stated hypotheses. If the punctured tame curvature has a distributionally closed coefficient extension, its positive Hermitian part is integrable and its anti-invariant part is square integrable, the wall actions have a strict positive lower bound uniform over the E13 tests. Relative separation gives same-\(J\) replacement with literal primitive agreement on the prescribed collar. The shell actions are then nonnegative at every allowed radius. The derivation of the extension and integrability conditions from isolated good shells is the separate E29 premise.

## Fixed geometric data

Let \(K=\overline B_R\) be a smooth positively oriented coordinate ball in real dimension four, with its Euclidean auxiliary metric. Let \(J\) be a fixed smooth positive almost complex structure across the centre, \(I=J(0)\) Euclidean Hermitian, and shrink \(R\) so that the constant Kähler form \(\omega_*(v,w)=\langle Iv,w\rangle\) tames \(J\). Fix a smooth real primitive \(A\) off zero with \(F=dA\) strictly taming \(J\) there, including the wall. The collar germ and any exterior marking are held fixed. Let \(F=H+B\) be its decomposition into real \(J\)-invariant and \(J\)-anti-invariant parts. Use a smooth positive \(J\)-Hermitian metric \(g\) on the ball, uniformly equivalent to the Euclidean coordinate metric. Assume \(H\in L^1\) and \(B\in L^2\) near zero and that the \(L^1\) coefficient extension of \(F\) is distributionally closed. Its values at zero are immaterial. The real symmetric bilinear form \(h_y(u,w)=H_y(u,J(y)w)\) is positive definite off zero, as the anti-invariant part vanishes on \((u,J(y)u)\). Hence \(h_y\) is positive semidefinite almost everywhere on the full ball and \(\operatorname{tr}_{g_y}h_y\) is integrable.

For any fixed normalized positive order-zero test \(T\), write \(T(D)=\int D(\xi)/\omega_*(\xi)\,d\nu\) on the oriented unit \(J\)-plane bundle, with \(\nu\) a probability and \(\mu_T\) its spatial marginal. The fixed-wall action is \(W_T=T(dA_b)\) for any smooth extension \(A_b\) of the prescribed collar primitive. Interior closedness means \(T(d\beta)=0\) for every smooth compactly supported interior one-form \(\beta\). The use of the relative separation theorem is exactly E13's affine space \(dA_b+d\Omega_c^1(\operatorname{int}K)\).

## Quadratic mass at arbitrary interior centres

Fix a compact subball of interior centres. At a centre \(y\), use \(g_y\) as a constant inner product on the coordinate chart, and let \(s_y(x)=|x-y|_{g_y}\). Use the constant form \(\omega_y(v,w)=g_y(J(y)v,w)\). The metrics \(g_y\) are uniformly equivalent to the Euclidean metric. There is a uniform radius \(r_*>0\) such that the ellipsoids \(s_y<r_*\) lie in the interior of \(K\) for all these \(y\), and \(\omega_y\) tames \(J(x)\) there. For the last assertion, choose a \(g_y\)-unit \(v\) in a \(J(x)\)-line. The positive \(g_y\)-unit orthogonalization \(w\) of \(J(x)v\) against \(v\) obeys \(|w-J(y)v|_{g_y}\le C s_y\), by the uniform Lipschitz bound on \(J\). Then \(\omega_y(v,w)=1-|w-J(y)v|_{g_y}^2/2\). On the ellipsoids the two positive mass forms \(\omega_y\) and \(\omega_*\) therefore have uniformly comparable evaluations on the same orientated \(J(x)\)-planes.

The E13 computation applies in the constant \(g_y\) coordinates using \(m_y(t)=T(\mathbf1_{\{s_y\le t\}}\omega_y)\) and the primitive \(\iota_{x-y}\omega_y/2\). Its radial test is an allowed smooth interior variation at each \(y\), and its measure inequality is

\[
 m_y(t)\,dt\le (t/2)(1+Ct^2)\,dm_y(t).
\]

The coefficient \(C\) is uniform by the preceding orthogonalization. Global normalization by \(\omega_y\) is unnecessary because \(m_y(r_*/2)\le C\mu_T(\{s_y\le r_*/2\})\le C\). The integrating factor \((t^{-2}+C)\) as in E13 gives \(m_y(t)\le C't^2\) for \(t<r_*/2\). Comparing the two mass forms and enclosing a Euclidean ball of radius \(t\) in a \(g_y\)-ellipsoid of radius at most \(C''t\) proves

\[
 \mu_T(\overline B_t(y))\le C_1t^2
\]

for all sufficiently small \(t\), with constants uniform over the interior centres and over \(T\). The proof uses the closed-ball representative and permits singular measures. The centres stay a fixed positive distance from the wall.

## Changed-plane estimate and inner loss

Let \(\rho_\varepsilon(z)=\varepsilon^{-4}\rho(z/\varepsilon)\) for a smooth nonnegative kernel \(\rho\) of integral one supported in \(B_1\), and use the Euclidean coefficient convolution \(G_\varepsilon=F*\rho_\varepsilon\) in the interior. For \(|x-y|\le\varepsilon\) and a Euclidean unit \(v\), put \(d=-J(y)(J(x)-J(y))v\). Then \(J(x)v=J(y)(v+d)\), \(|d|\le C\varepsilon\), and

\[
 H_y(v,J(x)v)
 =h_y(v,v)+h_y(v,d)
 =h_y(v+d/2,v+d/2)-\tfrac14h_y(d,d)
 \ge -C\varepsilon^2\operatorname{tr}_{g_y}h_y .
\]

The sign of the squared term uses Hermitian positivity. The anti-invariant term satisfies \(B_y(v,J(y)v)=0\) and therefore \(B_y(v,J(x)v)\ge-C\varepsilon|B_y|\). Divide by the positive \(\omega_*(v,J(x)v)\), uniformly bounded below for Euclidean unit \(v\). This estimates the normalized evaluation of \(F_y\) on the fixed \(J(x)\)-plane. After convolution, the normalized evaluation of \(G_\varepsilon\) at any such plane is bounded below by

\[
 -C\big[\varepsilon^2(\operatorname{tr}_{g}h*\rho_\varepsilon)(x)
      +\varepsilon(|B|*\rho_\varepsilon)(x)\big].
 \tag{1}
\]

For \(\varepsilon<\delta\) and \(\delta\) in a fixed small interior subball, set

\[
 w_{\varepsilon,T,\delta}(y)=
 \int_{\overline B_\delta}\rho_\varepsilon(x-y)\,d\mu_T(x).
\]

This weight is supported on \(\overline B_{\delta+\varepsilon}\). By the moving-centre estimate and the bound \(\|\rho_\varepsilon\|_\infty\le C\varepsilon^{-4}\), it has \(\|w_{\varepsilon,T,\delta}\|_\infty\le C\varepsilon^{-2}\), and by Fubini it has \(\|w_{\varepsilon,T,\delta}\|_1=\mu_T(\overline B_\delta)\le C\delta^2\). Thus \(\|w_{\varepsilon,T,\delta}\|_2\le C\varepsilon^{-1}\delta\). Tonelli's theorem on the nonnegative terms in (1), followed by Cauchy–Schwarz for \(B\), bounds the integrated negative part by

\[
 C\int_{B_{2\delta}}\operatorname{tr}_g h\,dy
       +C\delta\,\|B\|_{L^2(B_{2\delta})}.
 \tag{2}
\]

This tends to zero as \(\delta\downarrow0\), uniformly over \(T\) and \(\varepsilon<\delta\). The two powers of \(\varepsilon\) in the Hermitian estimate are required for (2) at the stated \(L^1\) regularity. The \(L^2\) estimate uses both bounds on the weight, rather than its supremum alone. Neither step requires a regular density of \(T\) with respect to four-dimensional volume.

## Matching the closed form and collar primitive

The coefficient extension is closed in distributions, so \(dG_\varepsilon=0\) in the interior where convolution is defined. Choose a fixed annulus well inside the wall and separated from zero, and a slightly larger annulus where every translation used below is defined for small \(\varepsilon\). The translation homotopy gives \(G_\varepsilon-F=db_\varepsilon\) on the matching annulus with

\[
 b_\varepsilon
 = \int \rho_\varepsilon(z)\int_0^1
     \tau_{-tz}^*(\iota_{-z}F)\,dt\,dz ,
 \qquad \tau_{-tz}(x)=x-tz .
\]

Indeed the derivative of \(\tau_{-tz}^*F\) is \(d\,\tau_{-tz}^*(\iota_{-z}F)\) there by closedness, and the formula follows by integration in \(t\). Smoothness on the larger annulus gives \(b_\varepsilon\to0\) with every derivative on the matching annulus. With \(\zeta\) equal to one on the inner side and zero on the outer side, use \(F+d(\zeta b_\varepsilon)\) to match \(G_\varepsilon\) inside to \(F\) outside. The resulting smooth closed two-form \(D_\varepsilon\) converges smoothly to \(F\) on compact punctured sets and equals \(F\) near the wall.

By the Poincaré formula \(D_\varepsilon\) has a smooth primitive on the ball. Its difference from \(A\) is a closed one-form on the wall collar with a smooth scalar potential, since the collar retracts to \(S^3\). Extend that potential with an interior cutoff equal to one near the wall and subtract its differential from the primitive. The corrected primitive \(P_\varepsilon\) equals the given \(A\) literally near the wall. Then \(P_\varepsilon-A_b\) is a compactly supported interior variation and \(T(D_\varepsilon)=W_T\) for every test. This is the exact matching used in E24 and §11.

## Two-scale positivity and shell sign

Choose \(s_0>0\) with \(\mu_T(\overline B_{s_0})\le1/2\) uniformly in \(T\). On \(s_0\le |x|\le R\), the normalized evaluations of \(F\) on the compact plane bundle have a positive minimum \(c\). For all sufficiently small \(\varepsilon\) the patched \(D_\varepsilon\) has evaluation at least \(c/2\) there, contributing at least \(c/4\). Next choose \(\delta<s_0\) with \(\overline B_{2\delta}\) inside the region where the patch equals \(G_\varepsilon\) and with (2) less than \(c/8\). With this \(\delta\) fixed, take \(\varepsilon<\delta\) sufficiently small for nonnegative evaluation on \(\delta\le |x|\le s_0\). This follows from smooth convergence on that compact punctured set and its positive minimum for \(F\). Integrate over the disjoint regions \(|x|<\delta\), \(\delta\le |x|<s_0\) and \(s_0\le |x|\) to give \(W_T=T(D_\varepsilon)\ge c/8\) for all normalized tests. This permits atoms at either dividing radius. The patched forms serve as tests for wall action. The same-\(J\) smooth tame replacement is supplied by the separate E13 separation step.

Every smaller prescribed ball inherits the coefficient hypotheses. For a cutoff \(\chi_r\) vanishing on \(B_r\) and equal to one from \(B_{2r}\) outward, where \(0\le\chi_r\le1\) and \(2r<R\), take a smooth relative replacement primitive \(A'\) agreeing with \(A\) outside \(B_r\). The derivative support lies in \(U_r\), and \((1-\chi_r)A'\) is a smooth interior test. Consequently

\[
 T(d\chi_r\wedge A)=T(d\chi_r\wedge A')=T((1-\chi_r)dA')\ge0
\]

on the original ball for every such \(r\). This also bounds the full punctured trace of \(F\) by \(W_T\) by taking a fixed increasing cutoff profile and using monotone convergence as \(r\downarrow0\).

## Controls and evidence scope

The local implication runs in coordinate balls on the spin of the Poincaré homology sphere and on the integral homology four-sphere with Higman's group. A global marked twice-punctured member with a germ satisfying the hypotheses would glue to a marked filling by exact collar agreement. The inherited marked recognition would contradict the nontrivial fundamental group on either control. The first failed premise there is production of such a globally marked member. On an unknown simply connected smooth type, this paper calculation gives a local sufficient condition and leaves the existence of a qualifying global member open. Gromov §§2.4.A₁–A₂, printed p. 337, supplies the relative product splitting in the inherited recognition, with the period and marked-end hypotheses documented in E09. The local proof uses the directly verified E13 relative separation, whose absolute precedent is Sullivan's primary Theorem I.7. The needed passages were inspected in the published Gromov article and the IHÉS Sullivan preprint. [E09](E09_REMOVAL_20261202.md) · [Gromov's primary text](https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/945.pdf#page=31) · [Sullivan's primary text](https://repo-archives.ihes.fr/FONDS_IHES/I_Prepublications/SULLIVAN/1974-1995/M_76_136/M_76_136.pdf#page=13)
