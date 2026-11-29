# E36 · Local period lifts in an actual outward collar

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded non-author packet designates GPT-6.2 Sol/ultra. Actual serving variant and effort were unavailable. Base `7d7a0b949290` with the current B23/B24 register and the assessed E18, E20 and E29 results. This is an independent collar derivation and a test on the fixed shifted Gerig control. [Frozen packet](../research-progress/handoffs/REQUEST_E35_E36_COLLAR_REALIZATION_20261129.md) · [Earlier moving-kernel replay](E18_COLLAR_REPLAY_20261129.md)

**Verdict.** Closed clocks on disjoint orbit tubes give exact local period lifts on constant levels of a realized collar. A finite-width criterion must pay for the initial pointwise deficit on the cores and the change of characteristic direction in the transition and complement. If the initial primitive is pointwise nonnegative and all zero-mean invariant probabilities are supported where the clocks are closed and positive, every sufficiently near positive level admits an outward primitive. That argument requires neither hyperbolicity nor a second-jet condition. On the fixed shifted Gerig sphere, a short realized collar carrying a positive closed clock can retain the negative orbit on every constant level.

## Clock selection and the measured ambient collar

Fix the actual outward-oriented boundary \(H\cong S^3\) of the smooth enclosing four-ball \(B\). Let \(\omega\) be closed and positive on a given compact smooth two-sided collar disjoint from the fixed cap and all zeros. Write \(\tau=\omega|_{TH}\), choose \(d_H\alpha=\tau\), and define the positive characteristic \(X\) by \(\iota_Xv=\tau\) for a positive volume \(v\) on \(H\). Use an auxiliary metric on \(H\) with volume \(v\) for all tensor norms. On disjoint product tubes about finitely many simple periodic characteristics, take the angle \(\theta_i\in\mathbb R/\mathbb Z\) to increase once around the oriented orbit. The circle has a trivial oriented normal two-plane bundle in \(H\). The closed one-form \(\beta_i=c_i\,d\theta_i\), \(c_i>0\), is positive on \(X\) throughout a sufficiently small tube by compactness of the orbit.

Choose a smooth global \(\beta_0\) with \(\beta_0(X)=1\), and tube cutoffs \(\chi_i\) equal to one on the core and zero outside the larger tube. The form

\[
 \beta=\beta_0+\sum_i\chi_i(\beta_i-\beta_0)
\]

is smooth, has \(\beta(X)>0\) everywhere and is closed on the clock cores. Disjoint supports and \(0\le\chi_i\le1\) give the positivity by convexity. On a transition tube the exact derivative is

\[
 d_H\beta=(1-\chi_i)d_H\beta_0+d_H\chi_i\wedge(\beta_i-\beta_0).
\]

In particular a narrow cutoff can add a large tilt even when \(d_H\beta_i=0\).

Write the pullback of the original \(\omega\) by the given collar \(\Psi\) as \(\Omega=\tau_t+dt\wedge\nu_t\) on \(|t|\le w\), with \(\tau_0=\tau\). The parameter points outward and the product orientation is \(dt\wedge v\). Closedness gives \(\partial_t\tau_t=d_H\nu_t\). Put \(\Theta=\tau+d(t\beta)\) and interpolate \(\Omega_u=(1-u)\Omega+u\Theta\), \(0\le u\le1\). Its tangential characteristic \(X_{u,t}\) and normal covector \(\nu_{u,t}\) satisfy

\[
 \iota_{X_{u,t}}v=(1-u)\tau_t+u(\tau+t\,d_H\beta),\qquad
 \nu_{u,t}=(1-u)\nu_t+u\beta,\qquad
 \Omega_u^2/2=\nu_{u,t}(X_{u,t})\,dt\wedge v.
\]

Here \(m_0=\min_H\min\{\nu_0(X),\beta(X)\}>0\). Define

\[
 A=\sup_{|t|\le w}|\partial_t\nu_t|,\qquad
 N=\max\{\sup_{|t|\le w}|\nu_t|,\|\beta\|_\infty\},\qquad
 L=\max\{\sup_{|t|\le w}|d_H\nu_t|,\|d_H\beta\|_\infty\}.
\]

All suprema include \(H\). Thus \(|X_{u,t}-X|\le |t|L\) and

\[
 \nu_{u,t}(X_{u,t})\ \ge\
 m_0-|t|\bigl(A\|X\|_\infty+NL\bigr).
\]

Choose \(0<\ell<w\) with \(\ell(A\|X\|_\infty+NL)\le m_0/2\). An independently checked lower bound \(m>0\) for \(\nu_{u,t}(X_{u,t})\) throughout \(|t|\le\ell\) also works. The displayed estimate gives \(m=m_0/2\).

The tangential one-form \(\sigma(t)=\int_0^t(\beta-\nu_r)\,dr\) vanishes as a covector on \(H\) and obeys \(d\sigma=\Theta-\Omega\). In the Moser equation \(\iota_{V_u}\Omega_u=-\sigma\), evaluation on \(X_{u,t}\) gives

\[
  dt(V_u)=-\frac{\sigma(X_{u,t})}{\nu_{u,t}(X_{u,t})},
  \qquad |dt(V_u)|\le C|t|,\qquad
  C=\frac{\sup_{|r|\le\ell}|\beta-\nu_r|\,(\|X\|_\infty+\ell L)}{m}.
\]

The field fixes \(H\) pointwise. Forward and backward flows starting at \(|t|\le r_*=\tfrac12\ell e^{-C}\) stay in \(|t|\le\ell/2\), by the differential inequality, and preserve the sign of \(t\). The remaining coordinates stay in the compact \(H\). With \(\phi_u^*\Omega_u=\Omega\), the map \(F=\Psi\circ\phi_1^{-1}\) on this strip satisfies \(F^*\omega=\Theta\). It is a genuine embedded outward collar fixing the marked inner hypersurface. Its levels are nested and attach \(F(H\times[0,t])\) to \(B\). A monotone reparametrization of an extended interval gives an ordinary ambient isotopy carrying \(B\) to the enlarged ball, with support in the collar and original zeros inside. The ambient form is held fixed. On the product \(\alpha+t\beta\) is a primitive, and its difference from the pulled-back original primitive is exact since \(H^1(H\times[-r_*,r_*];\mathbb R)=0\). [Relative collar method and scope](E27_CRITICAL_RIM_REPLAY_20261129.md) · [Enclosing domain and markings](E18_COLLAR_REPLAY_20261129.md)

## Finite conditions on a level

Put \(\iota_Yv=d_H\beta\), \(g=\alpha(X)\). The positive characteristic at constant level \(t\) is \(X_t=X+tY\), and its primitive evaluation is exactly

\[
 g_t=g+t\{\beta(X)+\alpha(Y)\}+t^2\beta(Y).
\]

On the clock core \(C_i\), \(Y=0\). The reference orbit has the same parametrization by \(X_t\) in product coordinates, and its action increases by \(t c_i\). To certify all points on the new level, fix a measured available model width \(r>0\), for example \(r=r_*\), and a positive reference scale \(G\) in units of \(g\). For the closed cores, transitions and complement use the same \(\alpha,\beta,v\). Take \(\theta=t/r\in(0,1)\). On each \(C_i\) let \(d_i\ge0\) satisfy \(g\ge-d_i\), and set \(P_i=r\inf_{C_i}\beta(X)/G\). On a transition or complement region \(J\), set

\[
 A_J=\inf_J g/G,\qquad P_J=r\inf_J\beta(X)/G,\qquad
 E_J=r\sup_J[-\alpha(Y)]_+/G,\qquad
 F_J=r^2\sup_J[-\beta(Y)]_+/G .
\]

The three region tests, with \(J\) taken separately on the transition and complement, are

\[
 \theta P_i>d_i/G\quad\text{for each core},\qquad
 A_J+\theta(P_J-E_J)-\theta^2F_J>0
       \quad\text{on transition and complement}.
\]

They are dimensionless sufficient inequalities. Each follows by taking signed lower bounds in the exact polynomial, including the \(d_H\chi_i\) term where it occurs. They allow a negative initial bound when the available width and lift pay for it. They ensure pointwise positive primitive evaluation on the entire actual new sphere. By the identity \((\alpha+t\beta)\wedge(\tau+t\,d_H\beta)=g_t v\), the primitive is positive contact and its collar Liouville vector is strictly outward. [Outward action convention](../notes/ENCLOSING_BALL_AND_ACTION_20261129.md) · [McDuff, §5 Theorem 5.2 and Note 5.3](https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf)

For a separate displacement graph \(t=f(x)\) with \(0\le f<r\), the exact added term in the evaluation is \(\alpha(Z_f)\), where \(\iota_{Z_f}v=d_H f\wedge\beta\) and \(\beta(Z_f)=0\). This follows by pulling back the product two-form to the graph and expanding \((\alpha+f\beta)(X+fY+Z_f)\). Thus one can take \(f\) constant on each core and zero in the complement when \(g\) is already strictly positive there. A sufficient transition bound is that the infimum of the corresponding quadratic at \(\theta(x)=f(x)/r\) exceed \(\|\alpha\|_J\|\beta\|_J\|d_H f\|_J/G\). This allowance accounts for the gradient term, which can occur even where \(d_H\beta=0\). A graph with some \(f=0\) is an outward enlargement with fixed parts, via an interval isotopy moving \(0\) to \(f(x)\) on each fiber and fixed near the collar ends.

## Zero mean with no nondegeneracy requirement

Suppose \(g\ge0\) on \(H\) and every \(X\)-invariant probability with \(\int g\,d\mu=0\) is supported in the union of the exact-clock regions where \(Y=0\) and \(\beta(X)>0\). For such a probability the linear coefficient \(h=\beta(X)+\alpha(Y)\) has strictly positive mean. If some invariant probability \(\mu_j\) of \(X_{t_j}\), \(t_j\downarrow0\), has nonpositive mean of \(g_{t_j}\), take a weak limit \(\mu\) on compact \(H\). Because \(\int X_{t_j}\varphi\,d\mu_j=0\) for all smooth \(\varphi\) and the fields converge uniformly, \(\mu\) is \(X\)-invariant. Uniform convergence \(g_{t_j}\to g\) and \(g\ge0\) imply \(\int g\,d\mu=0\). For sufficiently large \(j\), \(\int h\,d\mu_j\) is strictly positive and bounded away from zero, so

\[
 \int g_{t_j}\,d\mu_j
 \ \ge\ t_j\bigl(\int h\,d\mu_j-t_j\|\beta(Y)\|_\infty\bigr)>0,
\]

a contradiction. Thus all invariant means are positive for all sufficiently small positive levels. A uniform finite-time positive average and the smooth exact time-averaging correction give an outward contact primitive on each such level. No persistence theorem for the individual zero-mean orbits enters this argument. The pointwise sign of \(g\) is used on the varying measures, and the plateau condition controls \(h\). The conclusion only needs the more general condition \(\int h\,d\mu>0\) on the original zero-mean invariant probabilities. For the prepared puncture with the original symplectic exterior and marked standard end, the separately replayed filling theorem then applies. [Finite-time correction and filling](E09_ACTION_REPLAY_20261129.md) · [Moving-field invariant probability replay](E29_OUTWARD_REPAIR_REPLAY_20261129.md)

## A positive clock with insufficient width on the fixed control

Use the actual shifted Gerig sphere \(|Z|^2+|W-1/8|^2=(5/4)^2\) on the original capped standard control, with its original pole, signed residue, fixed matching and \(\lambda=R_G/\sqrt\epsilon\ge100\) in the genuine regime. E13/E20 give a simple periodic characteristic \(\Gamma\) with increasing \(\arg Z\) and physical signed action \(\mathcal A_0<-\kappa\epsilon^2\pi/4\). The physical scaling is essential here. Take the normalized local clock \(\beta_i=d\arg Z/(2\pi)\) on a sufficiently small tube around this orbit, so \(\int_\Gamma\beta_i=1\), and extend as above. The entire initial sphere lies strictly inside the raw core and misses its zero circle, allowing a small collar on both sides. Realize the affine collar there and restrict its model width to at most \(\kappa\epsilon^2\pi/4\). On every available constant level the orbit survives in product coordinates because \(d_H\beta=0\) on its tube, and its signed action is \(\mathcal A_0+t<0\). Its invariant probability excludes an outward primitive on every such level. This refutes a conclusion based only on positivity of the local clock and symplecticity of an arbitrarily short collar. Larger widths, a different collar and other graph motions remain open on that test. Rescaling the entire \(\beta\) by \(c>0\) with \(t\) divided by \(c\) leaves both the actual model and the physical action gain unchanged. [Actual orbit and marking](../notes/E13_SHIFTED_RETURN_20261129.md) · [Finite action replay](E20_FINITE_RETURN_REPLAY_20261129.md) · [Gerig v3, Example 1.7](https://arxiv.org/pdf/1905.10938v3#page=3) · [Taubes, §2](https://doi.org/10.4310/MRL.2006.V13.N4.A6)
