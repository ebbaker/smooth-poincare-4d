# SP4-TAM-E25 · Joining critical annular gauges and extending positive evaluations

2 December 2026, America/New_York. Prepared for Edward B. Baker III with
OpenAI Codex assistance. Actual serving variant and reasoning effort are
unavailable. Inputs are checkout 44c0369197dd90aa55b7dd208a9f2394049eaf0e
and the [R08 freeze](../research-progress/REGISTER.md#r08--2-december-2026--pre-execution-test-of-unrestricted-curvature-at-the-critical-primitive-size),
with register SHA-256 5ec7c146e82228125c4d7a153039f4ca50d4e32e59142556cb0641a7133d2e07
at intake. This bounded execution packet independently derives the two
local estimates assigned to E25. It uses no extension theorem for positive
currents.

**Verdict.** The gauges can be joined with pointwise size \(O(1/|x|)\).
Every smooth varying \(J\)-plane evaluation of the distributional derivative
is the nonnegative punctured density extended as a locally finite measure.
The measure has zero atom at the centre. Both conclusions hold without a
growth assumption on the curvature.

## Joining the gauges

Work on a positively oriented smooth coordinate ball \(B_R\subset\mathbb R^4\)
with the Euclidean coefficient norm and Lebesgue measure. Let \(A\) be a
smooth real one-form on \(B_R^*=B_R\setminus\{0\}\), let \(F=dA\) there,
and suppose one constant \(C<\infty\) bounds
\[
 r\inf_{h\in C^\infty(U_r,\mathbb R)}
     \|A-dh\|_{L^\infty(U_r)}\le C,
 \qquad U_r=\{x:r<|x|<2r\},
\]
for every sufficiently small \(r>0\). Take \(r_k=(2/3)^k r_0\), \(k\ge0\),
with \(2r_0<R\) and \(r_0\) within the stated range. Choose one smooth
near-minimizer \(h_k\) on \(U_{r_k}\) with
\(P_k=A-dh_k\) and \(\|P_k\|_{L^\infty(U_{r_k})}\le(C+1)/r_k\).
The annuli cover \(B_{2r_0}^*\). Only neighbors meet, with overlap
\(O_k=\{r_k<|x|<4r_k/3\}\) between \(k\) and \(k+1\).

Recursively add a constant to \(h_{k+1}\) so that its value equals that of
\(h_k\) at the point of radius \(7r_k/6\) on a fixed ray. Any point of \(O_k\)
can be joined to this basepoint inside \(O_k\) by a radial segment followed
by a shortest spherical arc of radius \(7r_k/6\), of total length at most
\((1/6+7\pi/6)r_k\). Along this path,
\[
 \|d(h_k-h_{k+1})\|_{L^\infty(O_k)}
 \le (C+1)(1+3/2)/r_k.
\]
Hence \(\|h_k-h_{k+1}\|_{L^\infty(O_k)}\le c_1(C+1)\) with the same
constant for every \(k\). Each new constant is determined by the preceding
shell.

Choose a smooth radial \(\chi_k\) which is zero near the inner edge of
\(O_k\), one near the outer edge, takes values in \([0,1]\), and satisfies
\(\|d\chi_k\|_\infty\le c_2/r_k\). Use the same rescaled transition on every
overlap. Define \(h=\chi_k h_k+(1-\chi_k)h_{k+1}\) on \(O_k\) and use the
assigned shell gauge on each region covered by one annulus. These choices
agree smoothly at each overlap edge. On \(O_k\),
\[
 P=A-dh=\chi_kP_k+(1-\chi_k)P_{k+1}
       -(h_k-h_{k+1})d\chi_k.
\]
This gives \(|P(x)|\le K/|x|\) throughout \(B_{2r_0}^*\), since \(|x|\)
is comparable to \(r_k\) on each annulus and the transition term has the
same size as the two shell terms. To retain \(A\) outside a prescribed small
ball, multiply the joined function by a smooth cutoff equal to one near
zero and supported in \(B_{2r_0}\), then extend the product by zero in the
exterior. Taking \(r_0\) small gives the required exterior agreement. The
construction uses the geometric sequence above with uniformly overlapping
shells. A bound given on an unspecified sequence with arbitrarily large
gaps does not supply these inputs.

## Positive distributional evaluations at the centre

Suppose that \(J\) is smooth across zero and that \(F(v,Jv)>0\) off zero
for every nonzero real tangent vector \(v\). Let \(V\) be any smooth vector
field on the coordinate ball and put \(B=V\wedge JV\). For a compactly
supported scalar test \(\varphi\), define the scalar distribution
\(\mu_V(\varphi)=\langle dP,\varphi B\rangle\) in coordinates, using
Lebesgue measure in the coefficient pairing. The bound on \(P\) gives
\(\int_{B_{2\epsilon}}|P|\le c_3K\epsilon^3\), so \(P\) has a locally
integrable extension. Its distributional exterior derivative is closed
and agrees with \(F\) on the punctured ball.

Choose a smooth nondecreasing radial profile \(\chi\) with values in
\([0,1]\), zero through radius one and one from radius two outward. Put
\(\chi_\epsilon(x)=\chi(|x|/\epsilon)\). Integrating by parts in the
coefficient derivative yields
\[
 \left|\big\langle dP,(1-\chi_\epsilon)\varphi B\big\rangle\right|
 \le c_4 K\left(
      \epsilon^3\|D(\varphi B)\|_\infty
      +\epsilon^2\|\varphi B\|_\infty\right).
\]
The derivative of \(B\), including that of \(J\), is included in the
first term. The second uses \(\|D\chi_\epsilon\|_\infty=O(1/\epsilon)\).
Thus, for \(\varphi\ge0\),
\[
 \mu_V(\varphi)=\lim_{\epsilon\downarrow0}
    \int_{B_R^*}\chi_\epsilon\,\varphi\,F(V,JV)\,dx
   =\int_{B_R^*}\varphi\,F(V,JV)\,dx\ge0.
\]
The second equality follows by monotone convergence. The left side is
finite, so positive tests equal to one on compact sets give local
integrability of the punctured density. The resulting measure represents
the distribution on all scalar tests by the same cutoff limit. In
particular, there is no delta contribution of either sign. Testing with
a rescaled nonnegative bump equal to one on \(B_\epsilon\) additionally
gives
\[
 \mu_V(B_\epsilon)\le c_5 K\left(
   \epsilon^2\|B\|_{L^\infty(B_{2\epsilon})}
   +\epsilon^3\|DB\|_{L^\infty(B_{2\epsilon})}\right).
\]
A local normalized smooth \(J\)-plane evaluation is covered by a
nonvanishing smooth generator and a positive smooth scalar multiplier.
The asserted measure property concerns these evaluations. Applying it to
the coefficient form as a whole or pairing \(dP\) with a singular
relative current would require further justification.

## Bearing and controls

The two estimates work in positive smooth charts on the spin of the
Poincaré homology sphere and on the integral homology four-sphere with
Higman's group. This is a local control. The remaining R08 sign estimate
against an arbitrary admissible relative current belongs to E26, with the
test class specified in [E13](E13_RELATIVE_ACTION_20261202.md). The native
existence gate remains a marked global member with the fixed extending
structure and the all-small-shell gauge bound.
