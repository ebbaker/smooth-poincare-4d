# TAM-E27 · Isolated good shells and the limiting action

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. This is a bounded non-author analytical replay. The task classification is E because the structure, data, comparison and completion test were fixed before execution. The recommended routing is `gpt-6.2-sol` at ultra effort. The actual serving variant and effort are unavailable to this reader.

Checkout `44c0369197dd90aa55b7dd208a9f2394049eaf0e` with the R08 working tree and R09 freeze. Input SHA-256 prefixes are `51c7455691ee6efe` for the R09 heading and freeze through the opposed predictions, `d6a647c31b188e14` for E13, `225e3ad2bdddcc59` for the §11 TeX excerpt through the opening bibliography group, `42674dcaeb233e69` for the R08 continuation, and `f518881409506f8a` for the R08 owner handoff. [R09 freeze](../research-progress/REGISTER.md#r09--2-december-2026--isolated-good-shells-pre-execution-freeze-tam-b05) · [E13](E13_RELATIVE_ACTION_20261202.md) · [§11](../manuscript/removal_of_a_puncture.tex) · [R08 continuation](../continuation-notes/AFTER_CRITICAL_SHELL_R08_20261202.md) · [R08 owner handoff](../research-progress/handoffs/TO_QAF_LCP_DEC_FORMALIZATION_CRITICAL_GAUGES_20261202.md)

**Verdict.** Bounded critical gauges on any sequence tending to zero imply a finite, strictly positive punctured trace for each fixed normalized test. The limiting shell action exists through all radii, and its absolute value is bounded by twice the product of the current's quadratic density and the lower limit of the scaled gauge sizes on the good sequence. A zero-density test has positive wall action and nonnegative shell action at every radius. A scalar example saturates the bound and allows nonpositive wall action at positive density. The geometric sign for positive-density tests remains open in this packet.

## Fixed data and radial mass

Let \(K=\overline B_R\subset\mathbb R^4\) be a smooth positively oriented coordinate ball with its Euclidean metric. Set \(s=|x|\) and \(U_r=\{r<s<2r\}\) for \(0<2r<R\). Fix a smooth positive almost complex structure \(J\) on a neighborhood of \(K\), with \(J(0)=I\) the Euclidean Hermitian structure. Shrink \(R\) so that the constant Kähler form \(\omega_*(v,w)=\langle Iv,w\rangle\) strictly tames \(J\). Fix a smooth real primitive \(A\) off zero whose curvature \(F=dA\) strictly tames \(J\) on \(K\setminus\{0\}\), including the wall. Hold the prescribed outer collar primitive and any global marking fixed. Let \(A_b\) be a smooth extension of that collar primitive. All norms on forms below are Euclidean.

Fix one positive order-zero \(J\)-current \(T\) of dimension two on \(K\), normalized by \(T(\omega_*)=1\) and satisfying \(T(d\beta)=0\) for every \(\beta\in\Omega_c^1(\operatorname{int}K)\). In the E13 representation, a probability \(\nu\) on oriented unit simple \(J\)-plane bivectors \(\xi\) gives \(T(G)=\int G(\xi)/a\,d\nu\) with \(a=\omega_*(\xi)>0\). Put \(\sigma(x,\xi)=s\), \(\mu=\sigma_*\nu\), and \(m(s)=\mu([0,s])\), using the right-continuous closed-ball representative. Choose a unit \(v\) in a \(J\)-line and let \(w\) be the positive normalization of the component of \(Jv\) orthogonal to \(v\). Smoothness of \(J\) gives \(w=Iv+O(s)\) and \(a=1-|w-Iv|^2/2\). Consequently \(a^{-1}\le 1+Cs^2\) uniformly after shrinking.

Put \(\lambda_*=\iota_x\omega_*/2\). Testing \(d(h(s)\lambda_*)\), where \(h(s)=\int_s^R k(t)\,dt\) for \(k\in C_c^\infty((0,R))\), gives the signed measure identity \(m(s)\,ds=(s/2)\sigma_*(b\nu)\) on \((0,R)\), with \(b=2(ds\wedge\lambda_*)(\xi)/(s a)\) for \(s>0\). The term from \(h\omega_*\) is \(\int k(s)m(s)\,ds\) by Fubini and the other term is \(-\int k(s)(ds\wedge\lambda_*)(\xi)/a\,d\nu\). The test is smooth at the centre because \(h\) is constant there. Since \(|b|\le 1+Cs^2\) and \(dm=\mu\) on the interior radial interval,

\[
 m(s)\,ds\le \frac{s}{2}(1+Cs^2)\,dm(s),\qquad
 d\!\left[(s^{-2}+C)m(s)\right]\ge0.
\]

For any fixed \(s_0<R\), this gives \(m(s)\le C_0s^2\) on \(s\le s_0\) with \(C_0=s_0^{-2}+C\), uniformly over the normalized currents. In particular \(\mu(\{0\})=0\) and the finite density

\[
 \Theta_T=\lim_{s\downarrow0}\frac{m(s)}{s^2}\ge0
\]

exists. The computation admits singular radial measures and mass at the wall. The resulting uniform bound is the E13 bound. Relative separation is used in the E13 formulation with the fixed collar and interior exact variations. Sullivan's Theorem I.7 is the absolute cone-separation precedent. Its compact-base and closed-subspace argument was read in the primary archive preprint, Part I, internal p. 4. [E13 relative separation and mass](E13_RELATIVE_ACTION_20261202.md) · [Sullivan's primary text](https://repo-archives.ihes.fr/FONDS_IHES/I_Prepublications/SULLIVAN/1974-1995/M_76_136/M_76_136.pdf#page=13)

## Exact cutoff accounting, including the gaps

Let \(\tau_T=\sigma_*((F(\xi)/a)\nu|_{s>0})\) be the positive radial curvature trace on \((0,R]\). It is finite away from zero by smoothness and may initially have infinite total mass. Fix a smooth nondecreasing profile \(\chi\) equal to zero on \([0,1]\) and one on \([2,\infty)\), with \(\kappa=\chi'\) compactly supported in \((1,2)\). Set \(\chi_r(s)=\chi(s/r)\) and define

\[
 W_T=T(dA_b),\qquad B_T(r)=\int\chi_r\,d\tau_T,\qquad
 D_T(r)=T(d\chi_r\wedge A).
\]

The one-form \(\chi_r A\) extends smoothly by zero and differs from \(A_b\) by an interior variation. Therefore \(W_T=B_T(r)+D_T(r)\) for all \(0<2r<R\). For every smooth scalar \(h\) on \(U_r\),

\[
 d\chi_r\wedge dh=-d(h\,d\chi_r),\qquad
 D_T(r)=T(d\chi_r\wedge(A-dh)).
\]

The one-form \(h\,d\chi_r\) extends by zero with compact interior support. This accounts for every exact annular gauge without matching gauge choices between shells.

For \(0<t<r\), \(D_T(r)-D_T(t)=\int(\chi_t-\chi_r)\,d\tau_T\ge0\). When \(2t\le r\), the identity explicitly includes the whole gap:

\[
 D_T(r)-D_T(t)=
 \int_{(t,2t)}\chi_t\,d\tau_T
 +\tau_T([2t,r])
 +\int_{(r,2r)}(1-\chi_r)\,d\tau_T .
 \tag{1}
\]

The closed middle interval preserves atoms at its endpoints. For the frozen \(r_i=R2^{-2^{i+1}}\), the logarithmic gap is \(\log(r_i/(2r_{i+1}))=(2^{i+1}-1)\log2\). Summing (1) from \(i=n\) through \(N-1\) gives the exact identity for the full region between the cutoff at \(r_n\) and the cutoff at \(r_N\), including the curvature trace at all radii in every intervening gap. At each intermediate shell the weights \(\chi_{r_i}\) and \(1-\chi_{r_i}\) add to one.

## Bounded action and convergence at all radii

For \(g(r)=r\inf_{h\in C^\infty(U_r)}\|A-dh\|_{L^\infty(U_r)}\), the wedge comass bound and the estimate for \(a^{-1}\) give the following upper bound after taking the infimum over the gauge:

\[
 |D_T(r)|\le
 g(r)\,r^{-2}\int_{(r,2r)}\kappa(s/r)(1+Cs^2)\,d\mu(s).
 \tag{2}
\]

For each gauge separately the same inequality holds with \(g(r)\) replaced by \(r\|A-dh\|_{L^\infty(U_r)}\). The mass estimate bounds the factor multiplying \(g(r)\) in (2) by \(4C_0(1+4Cr^2)\|\kappa\|_\infty\) for \(2r\le s_0\), uniformly in the normalized tests.

In particular, bounded \(g(r_i)\) bounds \(|D_T(r_i)|\) and, by the fixed wall identity, bounds \(B_T(r_i)\). The bound is uniform over \(T\) on this fixed ball, since the smooth evaluation of \(dA_b\) on the compact normalized plane bundle also bounds \(|W_T|\). As \(r\) decreases to zero, \(B_T(r)\) increases to \(\mathcal I_T=\tau_T((0,R])\) by monotone convergence. Its subsequence bound makes \(\mathcal I_T\) finite. The sequence hypothesis used here is only a sequence tending to zero with a bounded gauge subsequence. Separation of the shells is needed only for the explicit three-term gap identity (1). Choose \(0<\delta<s_0\) with \(C_0\delta^2\le1/2\), so \(m(\delta)\le1/2\) for all normalized tests. Compactness and strict taming give a minimum normalized evaluation \(c>0\) of \(F\) on the region \(\delta\le s\le R\). Hence \(\mathcal I_T\ge c/2>0\), and \(B_T(r)\ge c/2\) for \(2r<\delta\).

With \(D_T^0=W_T-\mathcal I_T\), the full-radius statement is

\[
 D_T(r)-D_T^0=\int(1-\chi_r)\,d\tau_T,\qquad
 0\le D_T(r)-D_T^0\le \tau_T((0,2r])\longrightarrow0.
 \tag{3}
\]

These bounds also hold when the smooth cutoff varies from radius to radius within the same zero, one and range conditions, so the limit is independent of the profile. In particular the sum in (1) over all \(i\ge n\) equals \(D_T(r_n)-D_T^0\) and has vanishing tail as \(n\to\infty\). This controls the *integrated current trace* across uncontrolled gaps without a bound on curvature coefficients or primitives there.

## Density and the necessary obstruction cost

Let \(L=\liminf_i g(r_i)<\infty\). For each smooth test \(f\) compactly supported in \((1,2)\), integration by parts with the radial cumulative mass gives

\[
 r^{-2}\int f(s/r)\,d\mu(s)
 =-\int_1^2 f'(u)\frac{m(ru)}{r^2}\,du
 \longrightarrow 2\Theta_T\int_1^2 u f(u)\,du .
\]

The uniform quadratic bound allows dominated convergence. This calculation accommodates atoms at finite radii. In (2), the correction \(Cs^2\) adds a term tending to zero in the factor multiplying \(g(r)\). Along a subsequence where \(g(r_i)\to L\), (2) and (3) therefore give \(|D_T^0|\le 2\Theta_T L\int_1^2 u\kappa(u)\,du\). The limit \(D_T^0\) is unchanged when choosing different fixed smooth increasing profiles. Taking their nonnegative derivatives, each of integral one, supported ever closer to \(u=1\) gives

\[
 |D_T^0|\le 2\Theta_T L . \tag{4}
\]

When \(\Theta_T=0\) or \(L=0\), equations (3)–(4) give \(D_T^0=0\), \(D_T(r)\ge0\) at every radius, and \(W_T=\mathcal I_T>0\). The \(L=0\) conclusion applies to every test and recovers E13's little-o removal result by relative separation. In general an obstructing test has \(W_T\le0\), so for each sufficiently small radius \(D_T(r)\le -B_T(r)\le -c/2\), including radii inside the gaps. It must have \(\Theta_T>0\) and \(L>0\), with

\[
 0<\mathcal I_T\le \mathcal I_T-W_T=-D_T^0\le 2\Theta_T L . \tag{5}
\]

In particular \(\mathcal I_T>2\Theta_T L\) suffices for positive wall action for that test. The sign in (1) makes \(D_T\) decrease inward. It measures the size of this decrease and leaves its limiting value to be controlled by further information about the geometric data.

## Sharpness for the scalar inequalities

Choose \(\Theta=R^{-2}\), \(L>0\) and \(0<\epsilon\le 2\Theta L\). On \((0,R]\) take the probability \(d\mu=2\Theta s\,ds\), the strictly positive trace \(d\tau=\epsilon\,d\mu\), and the real wall value \(W=\epsilon-2\Theta L\). Here \(m(s)=\Theta s^2\) even at the wall. The exact radial mass identity holds with \(b=1\). For a cutoff \(\chi_r\) in the preceding class set

\[
 q(s)=-2\Theta L+\epsilon\Theta s^2,\qquad
 D(r)=\int_{(0,R)}\chi_r'(s)q(s)\,ds .
\]

Then \(q'(s)\,ds=d\tau\) and \(q(R)=W\). Integration by parts gives \(W=\int\chi_r\,d\tau+D(r)\). Thus (1) and (3) hold for all radii with \(\mathcal I=\epsilon\). Each frozen gap has strictly positive mass \(\epsilon\Theta(r_i^2-4r_{i+1}^2)\). Relative to \(d\mu\), the magnitude of the signed coefficient in the cutoff pairing is \(|q(s)|/(2\Theta s)=L/s-\epsilon s/2\), a decreasing function on \((0,R)\). Hence taking the scalar size bound

\[
 g_{\rm sc}(r)=r\sup_{s\in(r,2r)}\frac{|q(s)|}{2\Theta s}
 =L-\epsilon r^2/2
\]

gives (2) for every profile with \(C=0\), and \(g_{\rm sc}(r_i)\to L\). The limiting shell value is \(-2\Theta L\), attaining (4). Taking \(\epsilon=2\Theta L\) gives zero wall action, and smaller \(\epsilon\) gives negative wall action. These are scalar measures and an envelope for a signed radial pairing. The example supplies no geometric realization by a smooth \(J\), a punctured tame curvature and its exact primitive, or a positive interior-closed test for those data. In particular \(g_{\rm sc}\) is a scalar envelope, with no asserted interpretation as an infimum over geometric gauges. Its boundedness even at all scales is consistent with §11, whose proof uses geometric compatibility and derivative estimates beyond these scalar relations. [§11](../manuscript/removal_of_a_puncture.tex)

## Controls and scope

The argument works in coordinate balls on both the spin of the Poincaré homology sphere and the integral homology four-sphere with Higman's group. On either control, any global marked twice-punctured member meeting the isolated-shell premises and having positive action for every test would give a local replacement with the literal prescribed collar primitive, then a marked filling by gluing. The inherited recognition implication would contradict the control's nontrivial fundamental group. Relative separation thus requires some nonpositive-wall-action test whenever such a marked member meets the local premises on either control. By (5) that test must have positive density and enough limiting gauge size. A global marked member for which every test has zero density, or for which the gauge lower limit vanishes, is excluded on both controls by the same implication. The inherited recognition uses Gromov's §§2.4.A₁–A₂, read in the published primary text at p. 337. The compactification and original marking are those checked in E09. [E09](E09_REMOVAL_20261202.md) · [Gromov's primary text](https://www.ihes.fr/~gromov/wp-content/uploads/2018/08/945.pdf#page=31)

The R09 sign question at positive density remains geometric. This packet gives an exact local accounting and a sharp limitation of that accounting. Neither the scalar example nor the zero-density result supplies a native changed core, a global qualifying member, or a change in the first existence implication on a smooth type of unknown standardness. The packet has paper-level evidence.
