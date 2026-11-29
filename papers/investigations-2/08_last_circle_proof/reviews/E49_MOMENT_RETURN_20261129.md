# LCP-E49 · Negative action on every anti-diagonal graph

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request][request] specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Working input `7d7a0b949290` with [round 27][round] and the actual [E48 collar and height bounds][pair] in [E44's exact form][annulus]. The exterior continuation is outside the strip used here. Coordinates and action refer to this separate oriented model, with both angles of period \(2\pi\).

**Verdict.** Every admissible smooth graph \(t=h(x,\theta+\phi)\) with the prescribed end germs has a simple, positively oriented periodic characteristic of action \(<-\pi/16\). This holds for every primitive of the graph trace, including arbitrary angular gauges, and for a degenerate minimum. The same ordered pair gives a negative orbit for a closed interval of rational circle slopes.

## Moment on the actual graph

On the E48 strip the original primitive and symplectic form are
\[
 \Lambda=F\,d\theta+G\,d\phi,\quad \Omega=d\Lambda,\qquad
 F=(1-x)(t-\tfrac14+\tfrac54x),\quad
 G=x(1+t+\tfrac54x).
\]
With \(\nu=d\theta\wedge dx\wedge d\phi\), an outward-positive volume on the parametrizing sphere, \(\Omega^2/2=(1+t)dt\wedge\nu\). An admissible smooth height is a graph in this fixed collar. The height direction is outward also after translating its origin by the E48 lower wall \(l(x)\). The two axes are handled by the given end germs. All orbit calculations below take place where \(0<x<1\).

The generator \(Y=\partial_\theta-\partial_\phi\) leaves \(x\) and \(\psi=\theta+\phi\) fixed and preserves the graph. Its moment \(J=\Lambda(Y)=F-G\) obeys \(\iota_Y\Omega=-dJ\) by invariance of \(\Lambda\) and Cartan's formula. Therefore on the graph
\[
 \iota_Y\omega_H=-d_H J,\qquad d_HJ(X)=0,\qquad
 \iota_X\nu=\omega_H=\Omega|_{TH}.
\]
Here \(J\) is evaluated on the graph and \(X\) is the positive characteristic. In particular, at a critical point of the reduced function \(J(x,\psi)\), the whole circle orbit is characteristic, since \(Y\) is a nonzero tangent vector in the one-dimensional kernel of \(\omega_H\).

At the left seam \(a=1/16\) the imposed height \(t_*=7/16\) gives \(J(a,\psi)=79/512\). At \(x_*=1/4\) the upper wall is \(1/2\) and
\[
 J(x_*,\psi)=\tfrac12 h(x_*,\psi)-\tfrac9{32}<-\tfrac1{32}.
\]
At \(y_*=3/8\) the lower wall is \(2\), where the ambient expression \(F-G\) equals \(11/128\). Since \(J_t=1-2x\), all heights at \(y_*\) give \(J(y_*,\psi)>11/128\). These are the strict E48 phase reversal across \(\pi/4\) and the left positive seam with a numerical action margin. A global minimum over the compact reduced cylinder \([a,y_*]\times S^1_\psi\) is consequently attained in its interior and satisfies \(J<-1/32\). Its differential vanishes regardless of the degeneracy of the minimum.

## Full characteristic, period and gauge

On the graph write \(P=F(x,h)\), \(Q=G(x,h)\). The full characteristic in the stated volume is
\[
 X=Q_x\partial_\theta+(P_\phi-Q_\theta)\partial_x-P_x\partial_\phi,
\]
where these are derivatives of the graph coefficients. At the chosen minimum \(P_x=Q_x\) and \(P_\phi-Q_\theta=J_t h_\psi=0\). To determine the remaining sign use \(J_t=1-2x>0\) for \(a<x<y_*<1/2\), and the critical equation \(h_x=-J_x/J_t\), with the right side using ambient derivatives. The actual collar formulas give
\[
 G_x F_t-G_t F_x=1+t,\qquad
 Q_x=G_x+G_t h_x=\frac{1+t}{1-2x}>0 .
\]
Thus \(X=(1+t)(1-2x)^{-1}Y\) along the whole critical circle, in the positive direction of \(Y\). This circle is a simple closed orbit with no stabilizer, as both complex coordinates are nonzero. The return time for \(X\) is \(2\pi(1-2x)/(1+t)\). Its action is
\[
 \int_\gamma\alpha=2\pi J<-\pi/16,\qquad
 \alpha=\Lambda|_{TH}.
\]
The action uses the orientation of the actual forward flow. Every other primitive on the graph three-sphere differs by an exact form and has this action. The normalized elapsed-time orbit probability therefore has negative mean for every primitive evaluated on \(X\). In the stated volume, the mean is \(J(1+t)/(1-2x)<-11/224\), using \(t>3/8\) and \(x>a\). This supplies a gauge-independent obstruction to any outward-positive contact primitive or uniform positive finite-time average on these graphs.

## Other rational symmetries

Let \(p,q>0\) be coprime integers and assume the graph is invariant under \(Y_{p,q}=p\partial_\theta-q\partial_\phi\), equivalently depends on the angle \(q\theta+p\phi\) on the open tori. Its moment is \(J_{p,q}=pF-qG\). The same three slices force a positive left seam, a negative \(x_*\), and a positive \(y_*\) whenever
\[
 \frac{333}{355}\ \le\ \frac pq\ \le\ \frac{29}{27}.
\]
Indeed the seam ratio \(G/F\) is \(97/255\). At \(x_*\), the ratio is strictly greater than \(29/27\) because it decreases with height and the upper endpoint is excluded. At \(y_*\) it is strictly less than \(333/355\) by the lower endpoint. Thus both rational endpoints are included in the test with strict signs for every admissible graph. This is the exact interval certified by these two fixed slice inequalities alone, since outside it one of the necessary endpoint signs for this argument can be lost when the corresponding height approaches its wall.

Throughout \([a,y_*]\) the quantity \(J_{p,q,t}=p(1-x)-qx\) is positive because \(p/q\ge333/355>3/5\ge x/(1-x)\). At an interior negative minimum, the contraction identity implies that \(X\) is parallel to \(Y_{p,q}\). Eliminating \(h_x\) from \(Q_x\) by the critical equation gives \(Q_x=p(1+t)/J_{p,q,t}\), so
\[
 X=\frac{1+t}{p(1-x)-qx}\,Y_{p,q}.
\]
Coprimality and both coordinates nonzero give simple period \(2\pi\) for \(Y_{p,q}\), with the stated positive orientation. The action at the minimum satisfies
\[
 \mathcal A=2\pi J_{p,q}
 <2\pi\,J_{p,q}(x_*,1/2)=\frac{\pi}{32}(27p-29q)\le0 .
\]
When the upper slope is attained this pair gives strict negative action for each graph, with zero as the uniform upper bound from that slice. Its conclusion is an obstruction within each specified symmetry class and height window.

For a height with two unrestricted angular modes the same scalar is generally not a first integral. In fact the full characteristic satisfies \(X(J_{p,q})=(1+h)(p h_\theta-q h_\phi)\), by the determinant above, even though that expression vanishes at a minimum of the graph moment. The minimum argument uses the entire preserved symmetry circle to get a periodic characteristic. A pointwise minimum alone does not supply such an orbit for unrestricted graphs. This calculation does not identify the E48 model with the marked Gerig or chamber input.

[request]: ../research-progress/handoffs/REQUEST_E49_E50_MOMENT_RETURN_20261129.md
[round]: ../research-progress/REGISTER.md#follow-through-from-the-ordered-pair-test
[pair]: E48_PHASE_REPLAY_20261129.md#explicit-reversed-pair-on-an-actual-collar
[annulus]: E44_TORIC_ENTRY_CHALLENGE_20261129.md#actual-exact-collar-and-finite-width-to-the-standard-exterior
