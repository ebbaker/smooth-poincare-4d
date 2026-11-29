# LCP-E48 · Phase selection and an ordered-pair obstruction

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request][request] specifies a bounded non-author GPT-6.2 Sol/ultra replay. Actual serving model and effort are unavailable. Working input `7d7a0b949290` with [round 26][round] and [E44's exact toric annulus][annulus]. This calculation uses the separate E44 model, the outward complex orientation, and angular variables of period \(2\pi\). The selection and counterexample were reconstructed independently of E47.

**Verdict.** The four strict phase inequalities suffice for a smooth toric graph agreeing with the prescribed end germs on open neighborhoods of the seams. On an actual exact annulus there are positive end graphs and strict endpoint inequalities while a pair of interior slices reverses the admissible phase order. This obstruction applies to every admissible toric graph with any primitive, and to noninvariant graphs using the inherited primitive or a torus-invariant ambient exact gauge. Unrestricted exact gauges on noninvariant graphs require a separate obstruction.

## Sign and smooth selection with fixed germs

On the open tori let \(x=|W|^2\), \(\theta=\arg Z\), \(\phi=\arg W\), and \(\nu=d\theta\wedge dx\wedge d\phi\), the outward-positive volume of E44. For a toric height \(r(x)\) on the compact middle strip \([a,b]\), write \(P(x)=F(x,r(x))\), \(Q(x)=G(x,r(x))\), and let \(\psi(x)=\Theta(x,r(x))\) be the fixed lift of the argument. With \(\alpha=P\,d\theta+Q\,d\phi\) its characteristic is \(X=Q'\partial_\theta-P'\partial_\phi\) in volume \(\nu\). Its evaluation is
\[
 \alpha(X)=P Q'-Q P'=(P^2+Q^2)\psi'.
\]
At each interior torus the oriented characteristic is a nonzero constant translation. Its invariant Haar probability gives the same mean for any other primitive on the graph, which differs by an exact form on \(S^3\). Strict positivity is therefore equivalent to \(\psi'>0\) on the middle, with positivity on the prescribed end pieces. A point with \(\psi'\le0\) obstructs a positive contact primitive for this toric graph independent of gauge.

The height boundaries determine continuous ordered phases \(L(x)<U(x)\), with the ordering taken after applying the strictly monotone height-phase map. The end germs give increasing smooth functions \(\psi_-,\psi_+\) defined across \(a,b\), respectively, interior to the phase bands near those seams, and with seam values \(A,B\). A strictly increasing selection requires
\[
 A<B,\qquad A<U(y),\qquad L(x)<B,\qquad L(x)<U(y)
 \quad(a\le x\le y\le b),
\]
since its values lie strictly between the walls. The seam values also lie strictly between their pointwise walls by the germ hypothesis.

For sufficiency take \(m>0\) less than one eighth of the minimum of these compact gaps, including the four seam-to-wall gaps. Choose \(a'>a\), \(b'<b\) inside small end neighborhoods so \(A'=\psi_-(a')\) and \(B'=\psi_+(b')\) differ from \(A,B\) by less than \(m\). Take those neighborhoods small enough that the walls vary by less than \(m\) from their respective seam values. On \([a',b']\) set
\[
 H_0(s)=\max\{A',\ \max_{a'\le u\le s}(L(u)+2m)\}.
\]
This is continuous and nondecreasing, equals \(A'\) near \(a'\), and satisfies \(L(s)+2m\le H_0(s)\le U(s)-6m\) and \(H_0(s)\le B'-5m\). Choose a smooth nondecreasing ramp from \(A'\) to \(B'\) whose derivative is supported near \(b'\) inside the right end neighborhood. There \(U>B'+6m\). The maximum of \(H_0\) and the ramp is nondecreasing, has a strict wall margin, equals \(A'\) near \(a'\), and equals \(B'\) near \(b'\). Join this function to the original germs at \(a',b'\) by their common boundary values. This yields a continuous nondecreasing function agreeing exactly with the original germs on the retained end intervals, and with a positive uniform wall margin.

Extend by the germs a little past \(a,b\) and convolve with a smooth nonnegative mollifier. The result is nondecreasing and uniformly close. Splice back to the original germs on smaller end intervals by smooth cutoffs whose transitions lie entirely in regions where the continuous function already equals a smooth germ. Convolution converges in \(C^1\) on those transition intervals, so the derivatives there and outward from them remain strictly positive. On the remaining middle the derivative is nonnegative. Add a small smooth correction which vanishes near the seams and is a small positive multiple of an affine function of slope one throughout this remaining middle. Place its cutoff transitions in regions with a strict derivative bound. A sufficiently small multiplier retains the phase wall margins and all previously strict derivative bounds, and makes the derivative strictly positive on the whole closed strip. The resulting smooth phase has positive minima of both wall gaps and its derivative on \([a,b]\).

Invert the phase-height map to obtain a smooth height inside the open bounds. Its nonzero height derivative gives a smooth inverse on the compact strip, and uniqueness gives exact agreement with the prescribed height germs near both seams. Thus the axis germs glue smoothly and keep their original positivity. The middle contact margin is bounded below by \(\min(P^2+Q^2)\min\psi'\) in volume \(\nu\).

## Explicit reversed pair on an actual collar

Use E44 at \(k=5/2\). In its radial coordinate \(t>-1\) the primitive is
\[
 \Lambda=(1-x)(t-\tfrac14+\tfrac54x)\,d\theta
            +x(1+t+\tfrac54x)\,d\phi .
\]
It is smooth across both axes since the coefficients have the appropriate squared-modulus factors. With \(\beta_0=(1-x)d\theta+x\,d\phi\), its positive symplectic volume is \((d\Lambda)^2/2=(1+t)\,dt\wedge\nu\), by \(\beta_0(X_t)=1+t\) for the characteristic on the fixed level \(t\). The radial embedding is \((t,Z,W)\mapsto\sqrt{2(1+t)}(Z,W)\), so this is an actual exact annulus in the oriented \(\mathbb C^2\). For \(t>1/4\), the level primitive \((1+t)\alpha_{(5/2)/(1+t)}\) is positive contact by the E44 polynomial evaluation with effective parameter less than two. Its phase is consequently strictly increasing with \(x\) on \(0<x<1\). Throughout the height range below, \(F,G>0\) in the open tori and the lift is \(\arctan(G/F)\). The height derivative has numerator
\[
 F G_t-G F_t=-\tfrac54 x(1-x)<0 .
\]

Set \(a=1/16\), \(b=3/4\), and let \(\rho\) be the smooth bump supported on \([5/16,7/16]\) with \(\rho(3/8)=1\), \(0\le\rho\le1\). Explicitly, with \(v=16(x-3/8)\), take \(\rho=\exp(1-1/(1-v^2))\) for \(|v|<1\) and zero otherwise. Let the allowed heights be
\[
 l(x)<t<u(x),\qquad l(x)=\tfrac38+\tfrac{13}{8}\rho(x),\qquad
 u(x)=l(x)+\tfrac18 .
\]
Equivalently, set \(s=t-l(x)\). This gives an actual two-sided outward collar of the star-shaped sphere at \(s=0\), bounding a smooth ball, with available positive height \(0<s<1/8\). Translation by the smooth radial function leaves the volume \((1+l(x)+s)ds\wedge\nu\). To parametrize the ball set \(R(x)=\sqrt{2(1+l(x))}\) and \(R_0=\min R\). From the radius-\(R_0\) ball use the radial map \(r\mapsto r+\chi(r)(R(x)-R_0)\), with \(\chi\) smooth nondecreasing, zero near the origin and one near \(R_0\). Its radial derivative is at least one and it is the identity near the origin. The ends at \(t_*=7/16\), equivalently \(s=1/16\) there, fit strictly inside the allowed widths near the seams and through both axes. They are positive by the constant-level calculation.

Since height increases make phase decrease, \(L(x)=\Theta(x,u(x))\), \(U(x)=\Theta(x,l(x))\). The seam values are \(A=\Theta(a,t_*)\), \(B=\Theta(b,t_*)\), so \(A<B\). For all \(x\in[a,b]\),
\[
 L(x)\le\Theta(x,1/2)\le\Theta(b,1/2)< B.
\]
Outside the bump \(U(x)=\Theta(x,3/8)\ge\Theta(a,3/8)>A\). On the bump \(U(x)\ge\Theta(5/16,2)>A\), since both constant-height phase functions are increasing and
\[
 \tan\Theta(5/16,2)=\frac{1085}{1507}>
 \frac{97}{255}=\tan A.
\]
The pointwise phase intervals have positive width and contain the prescribed seam germs. In contrast, take \(x_*=1/4<y_*=3/8\). The ordered-pair test fails strictly:
\[
 \tan L(x_*)=\frac{29}{27}>
 \frac{333}{355}=\tan U(y_*).
\]
The angle lift lies in the first quadrant. Every admissible toric height has \(\psi(x_*)>\psi(y_*)\), so \(\psi'<0\) at an interior point. The invariant torus there gives negative mean action for every primitive of the restricted ambient form. These signs hold on the same actual exact collar and despite the available positive ends.

## Noninvariant graphs and the limit of the argument

For a general height \(h(x,\theta,\phi)\), the pulled-back primitive is still \(\alpha_h=P\,d\theta+Q\,d\phi\), now with angular dependence in \(P=F(x,h)\), \(Q=G(x,h)\). Its oriented characteristic is
\[
 X_h=Q_x\partial_\theta+(P_\phi-Q_\theta)\partial_x-P_x\partial_\phi,
 \qquad \alpha_h(X_h)=(P^2+Q^2)\partial_x\Theta(x,h).
\]
The latter derivative holds the two angles fixed. Thus the phase reversal excludes all such graphs for the inherited primitive by applying the one-dimensional inequality on each fixed angular ray.

An independent angular-average argument also excludes every exact gauge pulled back from a torus-invariant ambient function \(U_0(x,t)\), evaluated on the graph as \(f=U_0(x,h)\). Using partial derivatives of \(F,G,U_0\) at fixed ambient height or fixed \(x\) as appropriate,
\[
 X_h f = (U_{0,x}F_t-U_{0,t}F_x)\,h_\phi
          +(U_{0,t}G_x-U_{0,x}G_t)\,h_\theta.
\]
On each fixed \(x\), division by \(P^2+Q^2\) makes each coefficient a smooth function of \(h\). Each summand is the angular derivative of a scalar antiderivative in \(h\), so its integral over the angular torus is zero. Were \(\alpha_h+df\) positive, the torus average of \(\partial_x\Theta(x,h)\) would be strictly positive. The mean phase still reverses between \(x_*\) and \(y_*\), since the phase-band inequalities hold at every angle. This is a contradiction.

An unrestricted gauge \(f(x,\theta,\phi)\) lacks that vanishing average, and the characteristic generally leaves the coordinate tori. For example, on the E44 collar take \(h=h_0+\varepsilon\cos\theta\) near \(x=c\) with \(0<c<1\), inside the width for small \(\varepsilon>0\). The local gauge \(f=(x-c)\sin\theta\) has \(X_h f=c\varepsilon\sin^2\theta\) on that torus, with strictly positive angular mean even after division by \(P^2+Q^2\). The local choice extends with cutoffs. Thus the ordered-pair argument alone does not give a gauge-independent obstruction for arbitrary noninvariant graphs. This calculation supplies no positive example in that full class.

A strict positive graph does have a separate perturbation test on an actually identified sphere. If its primitive is \(\lambda\), its trace is \(\omega=d\lambda\), and the new oriented trace differs by \(\delta\) with round comass norm \(D\), [E37][primitive] gives a primitive \(R\delta\) of norm at most \(C_H D\), \(C_H=4/\pi\). The change of the contact-volume coefficient of \(\lambda+R\delta\) in round volume is bounded by
\[
 D\bigl(\|\lambda\|_\infty+C_H\|\omega\|_\infty\bigr)+C_HD^2.
\]
If this is below the original positive minimum, the actual new trace admits a positive primitive, including on a noninvariant graph. This test presupposes the genuine graph embedding, the oriented identification, and its measured trace error. The explicit adverse collar above is separate from the original marked Gerig sphere and from any universally constructed enclosing ball.

[request]: ../research-progress/handoffs/REQUEST_E47_E48_PHASE_SELECTION_20261129.md
[round]: ../research-progress/REGISTER.md#third-session--b21-before-the-translated-critical-return
[annulus]: E44_TORIC_ENTRY_CHALLENGE_20261129.md#actual-exact-collar-and-finite-width-to-the-standard-exterior
[primitive]: E37_AVERAGED_PRIMITIVE_20261129.md
