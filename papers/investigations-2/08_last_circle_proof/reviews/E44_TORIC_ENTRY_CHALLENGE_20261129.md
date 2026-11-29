# LCP-E44 · Independent replay of the toric entry challenge

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E44 request][request] (`69f093e9411f`) specifies a bounded non-author GPT-6.2 Sol/ultra replay. Actual serving model and effort are unavailable. Checkout `7d7a0b949290` with the [B28 toric proposal][round] and [E32 comparison][gauge] (`97a62162de54`). This review computes the separate toric model on the outward-oriented unit \(S^3\).

**Verdict.** At \(k=5/2\) the toric boundary form has positive helicity and positive transversality to the standard Hopf contact planes, yet admits a simple negative-action characteristic. It occurs on a genuine exact symplectic annulus with a finite extension to a standard round outer boundary. At \(k=2\) the sole minimizing orbit has a quartic transverse zero and identity linear return. As \(k\) increases past \(2\), the minimizing set becomes a torus of closed characteristics with a shearing return and a continuum of minimizing invariant probabilities.

## Smoothness, orientation and helicity

Use \(Z=\sqrt{1-x}\,e^{i\theta}\) and \(W=\sqrt{x}\,e^{i\phi}\), with \(x=|W|^2\) on the unit sphere. Put
\[
 \beta_0=(1-x)d\theta+x\,d\phi,\qquad
 \alpha_k=f\,d\theta+g\,d\phi,\qquad
 f=(1-x)\bigl(1-\tfrac{k}{2}(1-x)\bigr),\quad
 g=x(1+\tfrac{k}{2}x).
\]
This equals the requested \(f=w-g\), with \(w=1+k(x-1/2)\). Each angular coefficient contains the squared modulus of the coordinate whose argument it multiplies. Thus all one-forms extend smoothly across both axes by using the smooth planar angular forms \(\operatorname{Im}(\bar Z\,dZ)\) and \(\operatorname{Im}(\bar W\,dW)\). The form \(\beta_0\) is twice the restriction of the standard Euclidean radial primitive. Hence \(v=\beta_0\wedge d\beta_0\) has the outward orientation and equals \(d\theta\wedge dx\wedge d\phi\) on \(0<x<1\).

Define \(K_k\) by \(\iota_{K_k}v=d\alpha_k\). Contraction and \(\beta_0\)-evaluation give
\[
 K_k=g'\partial_\theta-f'\partial_\phi
     =(1+kx)\partial_\theta+(1-k+kx)\partial_\phi,\qquad
 \beta_0(K_k)=1 .
\]
These vector fields extend smoothly and the last identity holds also on the axes. The axial directions are \(+\partial_\theta\) at \(x=0\) and \(+\partial_\phi\) at \(x=1\). In particular the positive characteristic is transverse to \(\ker\beta_0\) everywhere, with \(\beta_0\wedge d\alpha_k=v>0\).

Write \(a=1-k/2\). The characteristic evaluation and helicity are
\[
 G_k=\alpha_k(K_k)=f g'-g f'=a+k a x+\tfrac{k^2}{2}x^2,\qquad
 \int_{S^3}\alpha_k\wedge d\alpha_k
  =4\pi^2(1-k^2/12).
\]
The helicity is independent of the choice of primitive of \(d\alpha_k\), since on \(S^3\) any difference is exact and Stokes applies. At \(k=5/2\) it is \(23\pi^2/12>0\). The axial orbit \(x=0\) has \(K_k\)-period \(2\pi\), mean \(a=-1/4\) at this \(k\), and action \(2\pi a=-\pi/2\). The period is in the specified volume convention. Every primitive of this two-form gives the same axial action, which excludes a positive contact primitive on this boundary. Positive helicity also excludes a primitive with everywhere negative contact sign.

## Minimizing invariant probabilities and the section return

The coordinate \(x\) is constant under the flow. Thus the minimum of \(G_k\) is attained by invariant probabilities on its minimum set, and all minimizing probabilities are supported there. For \(0<k<2\) the minimum is \(a>0\) and its unique minimizing probability is normalized time on \(x=0\). The same unique orbit minimizes at \(k=2\), now with \(G_2=2x^2\) and mean and action zero. In the smooth transverse coordinate \(W\) this evaluation is \(2|W|^4\). For \(k>2\) the minimum occurs on the torus
\[
 x_*=\tfrac12-\tfrac1k,\qquad
 G_k|_{x_*}=\frac{4-k^2}{8},\qquad
 K_k|_{x_*}=\tfrac{k}{2}(\partial_\theta-\partial_\phi).
\]
Its individual closed orbits have period \(4\pi/k\). The minimizing probabilities are exactly mixtures of normalized orbit time there, equivalently obtained from probabilities on the circle parametrized by \(\theta+\phi\) and uniform time on its fibers. For \(k=5/2\) the torus has \(x_*=1/10\), orbit period \(8\pi/5\), minimal mean \(-9/32\), and action \(-9\pi/20\) per orbit. The axial action \(-\pi/2\) is more negative than this torus action, while its mean \(-1/4\) is greater than the minimum. The minimization uses elapsed time.

For the section \(\theta=0\) near the \(x=0\) axis, \(x=|W|^2\) is constant during the forward angular circuit and its return map is
\[
 W\longmapsto \exp\!\left(2\pi i\,\frac{1-k+k|W|^2}{1+k|W|^2}\right)\,W .
\]
The linear multiplier is the planar rotation by \(2\pi(1-k)\). In particular at \(k=5/2\) the simple return has derivative \(-I\), so it is nondegenerate in the sense of having no eigenvalue \(1\). This is a semisimple period-doubling resonance with no expanding or contracting normal direction, and the second iterate has identity derivative. At \(k=2\) the first derivative is the identity and the first nonzero angular twist is \(8\pi |W|^2+O(|W|^4)\) after deleting the integral full rotation. At \(x=x_*\) for \(k>2\), the section coordinates \((x,\phi)\) give the return \(x\mapsto x\) and \(\phi\mapsto\phi+2\pi(1-k+kx)/(1+kx)\). Its derivative is a shear with off-diagonal entry \(8\pi\) and both eigenvalues \(1\).

For \(k<2\) close to \(2\), the axis has a strictly positive normal Hessian \(k(2-k)I\) in \(W\) and a nondegenerate simple return. This satisfies the nonzero-minimum version of [E32][gauge] on a parameter neighborhood of each such \(k\). At \(k=2\) both hypotheses degenerate. No exact gauge can restore a strictly positive quadratic pointwise lower bound there. On each nearby torus the normalized invariant angular area measure has mean \(2x^2\), which is smaller than any fixed positive multiple of the squared transverse radius \(x\) as \(x\downarrow0\). Exact gauges leave that mean unchanged. At \(k>2\) the global minimizing invariant set has many orbits, and the axial evaluation has a negative quadratic term near \(x=0\).

## Actual exact collar and finite width to the standard exterior

On \((-1,\infty)\times S^3\) first use \(\Lambda_t=\alpha_k+t\beta_0\) and \(\Omega=d\Lambda_t\), with \(d\) the full exterior differential. Its volume is
\[
 \Omega^2/2=dt\wedge\beta_0\wedge(d\alpha_k+t\,d\beta_0)
           =(1+t)dt\wedge v .
\]
Thus \(t\) is an actual outward collar parameter with two-sided positive width about \(0\). The primitive can be written \((1+t)\alpha_{k/(1+t)}\). With \(v\) fixed, the boundary characteristic scales by the same positive factor. For \(k=5/2\), on the uncut collar every \(0\le t<1/4\) still has a negative axial action, which equals \(2\pi(1-k/2+t)\). The level \(t=1/4\) is marginal with a zero covector along the axis and quartic transverse evaluation. Every level \(t>1/4\) has a positive contact primitive. This gives the strict width threshold in this collar coordinate for its constant levels. The marginal covector condition also gives the short outward repair by [E29][outward] without appealing to nondegenerate return.

For a literal standard exterior, write
\[
 \alpha_k=\beta_0+k\eta,\qquad
 \eta=\tfrac12\{x^2d\phi-(1-x)^2d\theta\},\qquad
 \Lambda_t=(1+t)\beta_0+k\chi(t)\eta .
\]
Take a smooth nonincreasing \(0\le\chi\le1\), one for \(t\le1\) and zero from \(T\) onward, with \(\sup|\chi'|<2/k\). A fixed smooth step \(\zeta\) which goes from one to zero on \([0,1]\) yields such a cutoff by rescaling to \([1,T]\) with \(T-1>k\sup|\zeta'|/2\). Put \(s=1+t\) and \(l=k\chi(t)/s\). The boundary field in volume \(v\) is \(s K_l\). Compute
\[
 \eta(K_l)=x-\tfrac12-\tfrac l2x(1-x)\le\tfrac12,\qquad
 \frac{(d\Lambda_t)^2}{2}
   =s\bigl(1+k\chi'(t)\eta(K_l)\bigr)\,dt\wedge v
   \ge s(1-\tfrac{k}{2}|\chi'(t)|)\,dt\wedge v>0 .
\]
The sign uses \(k>0\), \(l\ge0\) and the decreasing cutoff. For \(k=5/2\) all levels during and beyond this cutoff are already positive contact, since \(l\le k/(1+t)\le5/4<2\) when \(t\ge1\).

The radial embedding \((t,Z,W)\mapsto\sqrt{2(1+t)}(Z,W)\) realizes the product as an ordinary annulus in \(\mathbb C^2\) with the displayed exact symplectic form. It identifies \(s\beta_0\) with the standard radial primitive \(r^2\beta_0/2\). The form therefore equals the standard symplectic form at and beyond the finite round level \(r=\sqrt{2(1+T)}\). The exact cobordism is an outward extension from the prescribed toric slice, which has a non-contact-type inner boundary for \(k=5/2\). This construction asserts an annular realization for the separate toric form. Identifying that slice with an enclosing boundary in the original Gerig preparation or with a boundary selected by a chamber current would require further input.

[request]: ../research-progress/handoffs/REQUEST_E43_E44_ENTRY_TRIALS_20261129.md
[round]: ../research-progress/REGISTER.md
[gauge]: ../notes/E32_GLOBAL_PRIMITIVE_20261129.md
[outward]: E29_OUTWARD_REPAIR_REPLAY_20261129.md#outward-displacement-of-an-arbitrary-actual-enclosing-sphere
