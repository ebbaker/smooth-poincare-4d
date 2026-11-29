# LCP-E05 · Characteristic action on a retained tube orbit

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [bounded request](../research-progress/handoffs/REQUEST_E03_E04_E05_20261129.md) specifies GPT-6.2 Sol/ultra for dispatch. Actual serving model and effort are unavailable. Checkout `fe5ddadc2805`. The request and [master's exact-model input](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md) have SHA-256 prefixes `d9a4797fb648` and `65ba47652506`. This check concerns an exact retained tube of the marked capped input and, separately, the exact end of Gerig's standard example.

## Sign and strictness on the marked input

Let \(V=Y\setminus L_\infty\) be the cap-line complement, and write \(d\alpha=\bar\omega\) on \(V\). In the prepared tube normalize \(t\) to have period \(\ell\) on the oriented zero circle \(Z\). The normal double cover has period \(2\ell\), orientation \(dt\wedge dx\wedge dy\wedge dz\) and deck transformation \((t,x,y,z)\mapsto(t+\ell,x,-y,-z)\). Set

\[
\rho^2=x^2+y^2,\qquad N^2=\rho^2+z^2,\qquad
f=\rho^2/2-z^2,\qquad h=z\rho^2,\qquad \phi=\arg(x+iy).
\]

The normalized model is \(\bar\omega=dt\wedge df+d\phi\wedge dh\) and
\(\beta=-f\,dt-z(x\,dy-y\,dx)=-f\,dt-h\,d\phi\) is a smooth deck-invariant primitive that vanishes on \(Z\). This sign and coorientation use the model as written, with \(\bar\omega^2=2(\rho^2+4z^2)\,dt\wedge dx\wedge dy\wedge dz\). Since the tube retracts to \(Z\), its global-primitive restriction has the form

\[
\alpha=\beta+(P/\ell)\,dt+dF,\qquad P=\int_Z\alpha>0.
\]

The period \(P\) is intrinsic to the specified form and orientation because \(H^1(V;\mathbb R)=0\). The signed meridian is the outward boundary of an oriented normal ball, and the supplied marked current \(C\) intersects it with number \(+1\) and satisfies \(C(\bar\omega)=P\). [Taubes, local model (1.1)–(1.3)](https://arxiv.org/pdf/math/9901142#page=2) · [Signed current input](../../../master-2/reviews/E13_CURRENT_AND_SIGNS_20261127.md#marked-current-and-signs) · [Period identity](../../03_lines_and_broken_fibrations/notes/CORE_PERIOD.md)

Orient \(Y_R=\{N=R\}\) as the outer boundary of \(\{N<R\}\), with \(R>0\). Where \(\rho>0\), the ambient volume form is \(N\,dt\wedge dN\wedge d\phi\wedge dz\), so the induced boundary volume form is \(-R\,dt\wedge d\phi\wedge dz\). At \(z=0\), the restriction of \(\bar\omega\) is \(R^2\,d\phi\wedge dz\). For an oriented hypersurface with volume form \(\nu\), define the positive characteristic by \(\iota_X\nu=\bar\omega|_{TY_R}\). Here \(X=-R\partial_t\) at the equator. At \(\phi=0\) and at \(\phi=\pi\) the deck transformation preserves the normal point, so each of these two oriented orbits \(\gamma\) traverses \(t\) once in the negative direction downstairs. On either orbit, \(\int_\gamma dt=-\ell\) and \(\beta=-R^2dt/2\). Therefore

\[
\mathcal A_\alpha(\gamma)=\int_\gamma\alpha=\frac{\ell R^2}{2}-P.
\]

For strictness choose \(R'>R\) inside the retained exact tube on which \(C\) uses the adapted model. On the punctured tube the projection \((t,N)\) to the cylinder with orientation \(dt\wedge dN\) is proper over compact radial annuli. It pushes the boundaryless integration current there to one copy of the cylinder. Indeed it has no boundary in the open cylinder, and its coefficient is the signed intersection with a transverse meridian fiber, which is \(+1\) in the ambient orientation ordered by \(dt,dN\) and then by the meridian orientation. Critical values can be discarded in this degree computation using the proper smooth normalizations. In the product metric \(N\,dt\wedge dN\) has comass \(N\), whereas \(\bar\omega\) on the positively oriented unit tangent two-vector of \(C\) equals \(\sqrt{\rho^2+4z^2}\geq N\). Integrate the pointwise inequality against nonnegative compactly supported radial cutoffs tending to one on \(0<N<R'\). The projection identity gives

\[
P\ \geq\ C(\mathbf 1_{\{0<N<R'\}}\bar\omega)\
\geq\ \ell\int_0^{R'}N\,dN=\frac{\ell(R')^2}{2}
>\frac{\ell R^2}{2}.
\]

Thus both actions are strictly negative at every such \(R\). The proof uses the actual marked current, including its total energy and signed meridian, and permits exceptional points at \(Z\).

## The boundary of a ball retaining the orbit

Suppose a smooth embedded four-ball \(B\subset V\) has boundary \(S\) in the symplectic region and retains either entire orbit \(\gamma\) with the same cooriented tangent hyperplane as \(Y_R\) along \(\gamma\). This holds if the hypersurface germs agree there with the same outward side. The tangent hyperplane condition also follows if both boundaries have \(\gamma\) as a characteristic, since the hyperplane is the symplectic orthogonal of the characteristic line. The curve then has the same positive characteristic orientation on \(S\).

Any primitive \(\lambda\) of \(\bar\omega\) defined near \(S\) differs from \(\alpha\) by a closed one-form, whose restriction to \(S\cong S^3\) is exact. In particular \(\int_\gamma\lambda=\mathcal A_\alpha(\gamma)\). If the Liouville field \(W\) given by \(\iota_W\bar\omega=\lambda\) were outward along \(S\), then

\[
\left.\lambda\wedge\bar\omega\right|_{TS}
=\left.\iota_W(\bar\omega^2/2)\right|_{TS}>0.
\]

For the positive characteristic \(X\) on \(S\), the left side equals \(\lambda(X)\nu\) with \(\nu\) any positive boundary volume form and \(X\) defined using it. Positivity gives \(\int_\gamma\lambda>0\), contradicting the fixed negative action. Thus no primitive on a collar of this sphere makes it outward contact type. A shared curve alone, without the tangent condition, does not identify the two characteristic lines.

The tube boundary has different primitive freedom. Its collar has \(H^1\cong\mathbb R[dt]\), so adding \(a\,dt\) to \(\alpha\) changes the action by \(-a\ell\). In fact \(\beta\) itself is outward contact on \(Y_R\). On \(Y_R\), write \(f=(R^2-3z^2)/2\) and \(h=z(R^2-z^2)\), which give

\[
\beta\wedge d\beta
=(-fh'+hf')\,dt\wedge d\phi\wedge dz
=-\frac{R^4+3z^4}{2}\,dt\wedge d\phi\wedge dz.
\]

This is positive in the boundary orientation and extends positively to the poles, since its ratio to the induced volume form extends there as \((R^4+3z^4)/(2R)\). The negative action concerns the period forced by the cap complement or by a sphere collar retaining the orbit.

## Gerig's exact Euclidean end

In Gerig's Example 1.7 the final one-circle form agrees with
\(\omega_{\rm std}=dq_1\wedge dq_2+dq_3\wedge dq_4\) outside the Euclidean ball of radius \(32\sqrt{2\epsilon}\). Use the complex orientation on \(q\)-space. For a centered sphere of radius \(s>32\sqrt{2\epsilon}\), the form in a whole collar has the primitive

\[
\lambda_{\rm std}
=\tfrac12(q_1\,dq_2-q_2\,dq_1+q_3\,dq_4-q_4\,dq_3).
\]

Its Liouville field is \(\frac12\sum_i q_i\partial_{q_i}\), which is strictly outward. Positive characteristics are Hopf circles \(q(\theta)=e^{i\theta}q(0)\), \(0\leq\theta\leq2\pi\), with \(\lambda_{\rm std}(\dot q)=s^2/2\) and action \(\pi s^2\). This action is the same for every primitive near the sphere, by \(H^1(S^3;\mathbb R)=0\). The known standard ball in the example gives a smooth positive endpoint by taking \(\omega_{\rm std}\) on its interior and retaining the existing exterior, with agreement on the collar. [Gerig, arXiv:1905.10938v3, Example 1.7, p. 3](https://arxiv.org/pdf/1905.10938#page=3)

The obstruction applies to the outward-contact gluing criterion on a ball boundary retaining a whole tube orbit with the specified first-order data. Other boundaries and replacement mechanisms require their own analysis.
