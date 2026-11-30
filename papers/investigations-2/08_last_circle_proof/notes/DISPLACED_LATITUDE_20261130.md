# Negative closed orbits after an outward displacement of the swept-disk ball

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Lead thread configured as GPT-6.2 Astra/ultra, input revision `2369602547e4`. This is a smooth geometric calculation on each fixed original prepared input satisfying the hypotheses below. Two bounded readers checked the geometry and the action separately. [Issued packet](../research-progress/handoffs/REQUEST_DISPLACED_LATITUDE_20261130.md) · [Independent action replay](../reviews/DISPLACED_LATITUDE_REPLAY_20261130.md)

**Result.** A measured outward deformation puts every point of the old \(R/4\) torus and every point of the critical torus strictly inside the new ball. One old negative periodic orbit survives at \(|z|=R/7\). On the displaced part of the boundary itself, a torus of simple closed characteristics recovers the original \(R/4\) winding. Each has action \(<-583P/512\), where \(P>0\) is the original oriented primitive period on the zero circle. Either orbit obstructs a nonnegative primitive on this ball.

## One deformation of the known compact side

Fix the handoff's smooth marked homotopy four-sphere, the original puncture \(p\), signed pole coefficient \(u\in\Lambda^-_p\) in its inverted frame, Riemannian preparation, cap, line and attaching collar. The complete zero set of the closed self-dual form \(\Omega=d\alpha\) is its twisted circle \(Z\). Fix the handoff's disk \(\Delta\), rounded ball \(V\), parametrization of its compact side, and radius \(R=12\ell/(13\pi n)\), where \(\ell\) is the base length, \(n\ge1\), \(a=P/\ell\), and \(R^2\le a/2\). Its boundary \(H\) has the outward round shell germ off the attachment footprint \(|z|<R/8\). These are hypotheses on an actual prepared pair and its previously constructed ball. [Original disk, ball and signed normalization](SWEPT_TUBE_BALL_20261130.md) · [Signed period on the core](../../03_lines_and_broken_fibrations/notes/CORE_PERIOD.md)

On the twisted double cover use \(N^2=x^2+y^2+z^2\), \(q=|z|/N\), \(t\bmod 2\ell\), \(\phi=\arg(x+iy)\). The deck transformation is \((t,x,y,z)\mapsto(t+\ell,x,-y,-z)\). Set \(A=\{N=R,\ 1/6\le q\le3/4\}\) on the quotient. The larger patch \(W=\{N=R,\ 7/48<q<7/8\}\) is open in \(H\). The following first-intersection formula specifies a single displacement even if a distant part of the handle approaches this shell. Let \(F\) be the union of \(H\setminus W\), the original closed disk handle, \(\Delta\), and the protected cap with its attaching collar. These sets are closed and miss \(A\) by the original footprint and disk-collar separation. In the original exact chart, write \(E(x,s)\) for radial displacement by signed length \(s\) at fixed \(t\) and unit normal direction from \(x\in A\). The old construction put \(2R\) inside that chart. Set
\[
 c=\min\big(\{R/2\}\cup
       \{|s|:x\in A,\ |s|\le R/2,\ E(x,s)\in F\}\big),
 \qquad \delta=\min(R/8,c/2).
 \tag{1}
\]
Compactness and \(A\cap F=\varnothing\) give \(c>0\), including when no ray hits \(F\) in the sampled interval. Thus (1) defines a length for the given embedding, with no lower thickness assumption on its handle. The handoff supplies a geometric input rather than numerical coordinates for a particular embedding, so the length is specified intrinsically. The sign bounds below are uniform over every value returned by (1).

For an explicit profile use the smooth step \(b(s)=e(s)/(e(s)+e(1-s))\), where \(e(s)=\exp(-1/s)\) for \(s>0\) and zero otherwise. Put
\[
 \beta(q)=b\big(30(q-1/6)\big)\, b\big((3/4-q)/(3/20)\big).
\]
It is positive exactly on \(1/6<q<3/4\) and equal to one on \([1/5,3/5]\). Define \(H'\) on this patch by \(N=R+\delta\beta(q)\). To parametrize its compact side, flow the original embedding for time \(\delta\) along \(\beta(q)\eta((N-R)/\delta)\partial_N\), where \(0\le\eta\le1\) is smooth, equal to one on \([-1,1]\), and supported in \((-3/2,3/2)\). Extend the field by zero. It descends under the deck map and is smooth across the cutoff. Its radial support has half-width at most \(3\delta/2<c\). In that support the original boundary is \(N=R\) and its inside is the decreasing-\(N\) side. The flow attaches precisely the slabs \(R<N\le R+\delta\beta(q)\). Its image \(V'\supset V\) is a smoothly parametrized ball with \(Z\subset\operatorname{int}V\). On the constant part alone the added product-metric volume is \(8\pi\ell((R+\delta)^3-R^3)/15\), from the two latitude bands over one base period. The field fixes the handle, disk, rounding and cap. Only the embedding is deformed. All evaluations use the original \(\Omega\), primitive class, metric and outward boundary orientation.

## Coverage on the old shell

On the sheet \(z=R/4\) let \(s=t/(2\ell)\) and \(v=\phi/(2\pi)\). Each old periodic leaf is a fiber of \(v-ns\bmod1\). The displacement on **every point** of this sheet is \(\delta>0\). The actual alteration therefore projects onto the entire phase circle. The same holds on its deck mate. For the old zero of the action density let \(\sigma=a/R^2\) and
\[
 q_*^2=-\sigma+\sqrt{\sigma^2+(2\sigma-1)/3}.
\]
The old profile gives \(1/4<q_*<1/\sqrt3<3/5\). Both sheets at \(q_*\), and a band on either side, also move outward by exactly \(\delta\). The old tori at \(1/4\) and \(q_*\) lie in \(\operatorname{int}V'\), independently of whether the critical flow is periodic. The plateau passes both old coverage tests. [Old phase and critical-latitude calculation](SWEPT_TUBE_BALL_20261130.md#how-much-of-the-old-shell-must-be-changed)

## Outward clock on the surviving and displaced parts

On a constant-radius patch \(N=L\), use the positive sheet \(z=Lq\). The original local form is \(dt\wedge df+d\phi\wedge dh\), with \(f=(N^2-3z^2)/2\), \(h=z(N^2-z^2)\). A primitive there is \((a-f)\,dt-h\,d\phi\), up to an exact differential, since its period on the tube core is \(P\). In ambient orientation \(dt\wedge dx\wedge dy\wedge dz\), contraction with the outward radial unit vector gives \(\nu_L=-L\,dt\wedge d\phi\wedge dz\). Thus
\[
 \Omega|_{N=L}=-3z\,dt\wedge dz+(L^2-3z^2)d\phi\wedge dz,\qquad
 \iota_{K_L}\nu_L=\Omega|_{N=L},\qquad
 K_L=-L(1-3q^2)\partial_t-3q\,\partial_\phi .
 \tag{2}
\]
Here exactness of the model and the product metric on this patch are part of the given preparation. [Taubes, equation (1.1), p. 222](https://arxiv.org/pdf/math/9901142#page=2) · [Marked exact preparation](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md)

For \(0<q<1/\sqrt3\) a decrease of \(2\ell\) in \(t\) takes physical time \(T_L(q)=2\ell/[L(1-3q^2)]\), with angular increment \(-2\pi m_L(q)\), where
\[
 m_L(q)=\frac{3\ell q}{\pi L(1-3q^2)}.
\]
If \(k m_L(q)\in\mathbb Z\), integration of the primitive over \(k\) traversals gives
\[
 \oint\alpha=k\left[-2P+\ell L^2\,\frac{1+3q^4}{1-3q^2}\right].
 \tag{3}
\]
Indeed a traversal in the displayed local gauge contributes \(-2P+2\ell f+2\pi m_L(q)h\). The exact correction cancels on the closed return. The positive sheet maps injectively to the quotient, so taking the least such positive integer \(k\) gives the simple orbit there.

**An old orbit survives.** At \(q=1/7\), strictly between \(1/8\) and \(1/6\), the original round germ is still present and \(L=R\). The rotation per traversal is \(91n/184\). With \(k=184/\gcd(n,184)\), equation (3) gives action \(\le-1653kP/1127\), using \(R^2\le a/2\). This closed orbit alone settles the sign on \(H'\).

**The displaced patch also has negative action.** Now take \(L=R+\delta\) and \(\lambda=L/R\). Restoring the original winding \(m_L(q)=n\) requires
\[
 \frac{q}{1-3q^2}=\frac{4\lambda}{13}.
 \tag{4}
\]
The left side is strictly increasing from zero to infinity on \([0,1/\sqrt3)\). Its value at \(1/4\) is \(4/13\), and at \(\lambda/4\) it is at least \(4\lambda/13\). Hence the unique root satisfies
\[
 1/4<q\le\lambda/4\le9/32,\qquad q^2<1/12 .
\]
This entire torus lies on the new round plateau. For every initial phase the trajectory stays there, closes simply after \(T=2\ell/[L(1-3q^2)]\), and has increments \((-2\ell,-2\pi n)\). With \(L^2\le81a/128\) and \((1+3q^4)/(1-3q^2)<49/36\), equation (3) yields
\[
 \oint\alpha < \left(-2+\frac{81}{128}\frac{49}{36}\right)P
              =-\frac{583}{512}P,\qquad
 \frac{1}{T}\oint\alpha<-\frac{1749}{4096}aR .
 \tag{5}
\]
The rate uses \(T<8\ell/(3R)\) in the original metric. This certificate follows a true leaf on the replacement face, even though its initial old latitude was swallowed by the ball.

The time probability on either closed orbit is invariant on the whole \(H'\). Since \(H'\cong S^3\), every other primitive differs on \(H'\) by an exact form and has the same closed action. In every closed cover, with all edges realized by the time-\(T\) map and all overlap choices allowed, each cell meeting the new periodic torus has an actual self-transition with integral (5). Any valid lower edge weight is at most that integral. At any other physical step \(\tau>0\), integrating the step action against the same probability gives \(\tau\oint\alpha/T<0\). No estimate on the handle faces, disk collar, rounding, or further transitions can yield a positive least action for this ball. Existence of a different positive-action ball on the same smooth type remains open. [Independent replay](../reviews/DISPLACED_LATITUDE_REPLAY_20261130.md) · [Return and next geometry](../continuation-notes/DISPLACED_PERIODIC_LATITUDE_20261130.md)
