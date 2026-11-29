# E42 · The comass cost of two coordinate Hopf periods

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded non-author packet designates GPT-6.2 Sol/ultra. Actual serving variant and effort were unavailable. Working base `7d7a0b949290` plus round 23 and the working E30, E32 and E38 returns. This calculation uses the fixed unit round sphere and only the period functionals of its two oriented coordinate circles. [Frozen packet](../research-progress/handoffs/REQUEST_E39_E42_SHARP_PERIOD_COST_20261129.md) · [Fixed-domain convention](E38_DISTANCE_REPLAY_20261129.md#fixed-domain-and-units)

**Verdict.** For real weights \(p,q\), the dual comass norm is

\[
 \|pL_Z+qL_W\|
 =2\pi\int_0^{\pi/2}\sqrt{p^2\cos^2 s+q^2\sin^2 s}\,ds.
\]

Requiring each period to increase by at least \(G>0\) has comass infimum \(2G/\pi^2\). The two periods therefore cost \(4/\pi\) times the maximum of their separate prices in this model. For any nonzero pair of weights the norm has smooth approximations but no smooth maximizing form.

## Averaging and the signed periods

Use the outward-oriented \(H=S^3\subset\mathbb C^2\) with its unit round metric. The circle \(\gamma_Z=\{W=0\}\) has increasing \(\theta=\arg Z\), and \(\gamma_W=\{Z=0\}\) has increasing \(\varphi=\arg W\). For a smooth closed two-form \(\eta\) on \(H\), let \(d\alpha=\eta\). Such a primitive exists by \(H^2(H;\mathbb R)=0\). Define \(L_Z\eta=\int_{\gamma_Z}\alpha\) and \(L_W\eta=\int_{\gamma_W}\alpha\), which are independent of the primitive by \(H^1(H;\mathbb R)=0\).

Average \(\alpha\) under independent rotations of \(Z,W\). Differentiation commutes with averaging, each rotation preserves the two oriented circles and the metric, and comass is convex. Thus the average has both original periods and derivative norm at most that of \(\eta\). The supremum over smooth forms of comass at most one can be computed on invariant primitives. On \(0<s<\pi/2\) write

\[
 Z=\cos s\,e^{i\theta},\qquad W=\sin s\,e^{i\varphi},\qquad
 \bar\alpha=a(s)d\theta+b(s)d\varphi+c(s)ds.
\]

The metric is \(ds^2+\cos^2s\,d\theta^2+\sin^2s\,d\varphi^2\). The derivative is \(ds\wedge(a'd\theta+b'd\varphi)\), of comass \(\bigl((a'/\cos s)^2+(b'/\sin s)^2\bigr)^{1/2}\). Smoothness at the collapsing circles gives \(a(\pi/2)=b(0)=0\). Consequently

\[
 L_Z\eta=2\pi a(0)=-2\pi\int_0^{\pi/2}a'(s)\,ds,\qquad
 L_W\eta=2\pi b(\pi/2)=2\pi\int_0^{\pi/2}b'(s)\,ds.
\]

The same signs follow from the round hemispheres with \(\arg W=0\) and \(\arg Z=0\), oriented respectively by \(-ds\wedge d\theta\) and \(ds\wedge d\varphi\) on their regular parts. Each has area \(2\pi\). They give the separate bounds \(|L_Z\eta|,|L_W\eta|\le2\pi\|\eta\|_\infty\), where the norm is sup comass.

## Sharpness and the two endpoints

If \(\|\eta\|_\infty\le1\), pair the unit-ball vector \((a'/\cos s,b'/\sin s)\) with \((-p\cos s,q\sin s)\). Cauchy–Schwarz gives the claimed upper bound, including opposite signs of the weights. For \((p,q)\ne(0,0)\) put \(m(s)=\sqrt{p^2\cos^2s+q^2\sin^2s}\). The equality profile on \(0<s<\pi/2\) would have

\[
 a'(s)=-p\cos^2s/m(s),\qquad
 b'(s)= q\sin^2s/m(s).
\]

These formulas implement the period signs directly. Choose smooth \(0\le\chi_\delta\le1\) that vanish on neighborhoods of the two endpoints and tend to one at each interior point as \(\delta\downarrow0\). Multiply both derivatives by \(\chi_\delta\) and integrate with \(a(\pi/2)=b(0)=0\). Near \(s=0\) this gives \(a\) constant and \(b=0\). Near \(s=\pi/2\) it gives \(a=0\) and \(b\) constant. Each primitive is therefore smooth across both axes. Its derivative has comass \(\chi_\delta(s)\) on the whole regular region and vanishes near the endpoints. The weighted periods tend to \(2\pi\int_0^{\pi/2}m(s)\,ds\) by bounded convergence. This construction also works for a single nonzero weight, when \(m\) may vanish at an endpoint. In particular the separate norm is exactly \(2\pi\), and either sign combination of two unit weights has norm \(\pi^2\).

An exact smooth maximizer, if it existed, would have an invariant average attaining equality in the integral Cauchy–Schwarz estimate. Continuity on the regular interval forces the equality profile there. Near \(s=0\), the smooth scalar \(a=\bar\alpha(\partial_\theta)\) is radially even through the \(W=0\) axis, hence \(a'(0)=0\). If \(p\ne0\) the equality profile has \(a'(0^+)=-\operatorname{sgn}p\). Likewise, smoothness and rotations of \(Z\) require \(b'(\pi/2)=0\), whereas \(q\ne0\) forces \(b'((\pi/2)^-)=\operatorname{sgn}q\). At least one contradiction applies for every nonzero pair. The smooth approximations take the cutoff limit only after evaluating their periods.

## Equal simultaneous gains

If \(L_Z\eta,L_W\eta\ge G\), apply the support bound at \(p=q=1\) to obtain \(2G\le \pi^2\|\eta\|_\infty\). At these weights use a cutoff symmetric under \(s\mapsto\pi/2-s\). The gains of the resulting smooth derivative are both

\[
 G_\delta=2\pi\int_0^{\pi/2}\chi_\delta(s)\cos^2s\,ds
 \ \longrightarrow\ \pi^2/2 .
\]

Multiplication by \(G/G_\delta\) gives both requested gains exactly at cost approaching \(2G/\pi^2\). The infimum is the same for strict gains by an additional scaling tending to one. Attaining the infimum under the weak inequalities would attain the nonzero support bound in direction \((1,1)\), which the endpoint check excludes.

These are period functionals on the fixed round boundary under the normalized units of the packet. No characteristic field or positive contact target is imposed in this calculation. In the translated Gerig calculation the limiting \(Z\)-circle is tied to a particular marginal return by its characteristic equation. The coordinate pair here supplies a linked geometric test for the coupled norm, while a simultaneous contact repair on a given boundary needs its own actual orbits, signed deficits, global primitive control and collar. [Actual translated return](E31_TRANSLATED_RETURN_REPLAY_20261129.md) · [Global primitive and excursion control](E33_GLOBAL_PRIMITIVE_REPLAY_20261129.md)
