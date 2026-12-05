# E03d · Punctured and closed geometric controls

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E execution at checkout `4181028aab6d` with issue blob `f5645643228f` and E28 geometry blob `86cafc1b51f9`. The issue specifies gpt-6.2-sol/ultra for the independent reader. Actual serving settings are unavailable for independent verification. [Frozen issue](28_ISSUE_E03_PUNCTURE_CAP.md) · [E28 marked closing](../../../../master-3/research-progress/handoffs/08_E28_P9_GEOMETRY.md)

## The puncture and the closed tangent datum

Let \(M\) be a closed connected oriented smooth homotopy four-sphere and \(p\in M\). The complement \(X=M\setminus\{p\}\) is path connected, since a path can detour around \(p\) in a coordinate ball. Van Kampen applied to \(X\) and that ball gives \(\pi_1(X)=\pi_1(M)=0\), since their intersection retracts to \(S^3\). Excision gives \(H_k(M,X;\mathbb Z)=0\) for \(k\ne4\) and \(H_4(M,X;\mathbb Z)=\mathbb Z\). The fundamental class of \(M\) maps to the local orientation generator, so the long exact sequence gives \(\widetilde H_*(X;\mathbb Z)=0\). The smooth manifold has CW type, and Hurewicz and Whitehead give contractibility. In particular \(TX\) is trivial and admits a smooth frame. This argument applies at each \(p\).

Hirsch's 1961 Theorem 4.7 supplies an immersion of a noncompact parallelizable manifold without boundary into Euclidean space of the same dimension. Here the original convention is \(C^1\). Strong \(C^1\) approximation of immersions on the open source gives a smooth immersion \(D:X\to\mathbb R^4\). Equivalently, the approximation tolerances can be taken pointwise below the smallest singular value of the original differential in any auxiliary metric. The inverse function theorem makes \(D\) a local diffeomorphism. Composing with a reflection if necessary makes it orientation-preserving. [Hirsch (1961), §2 and Theorem 4.7, pp. 566 and 571](https://scispace.com/pdf/on-imbedding-differentiable-manifolds-in-euclidean-space-4i2w061ghu.pdf) · [Hirsch, Differential Topology, Theorems 2.6–2.7, pp. 49–50](https://virtualmath1.stanford.edu/~ralph/math215b/Hirsch.pdf#page=59)

The smooth positive metric \(g_X=D^*g_{\mathrm{eucl}}\) is flat on all of \(X\). The pulled back Euclidean spin structure agrees with the restriction of the unique spin structure of \(M\), since \(H^1(X;\mathbb Z/2)=0\). The oriented local isometry pulls back a constant unit Euclidean positive half-spinor to a unit parallel section of \(S^+(X,g_X)\), in the convention in which self-dual two-forms act on \(S^+\). In particular the twistor operator annihilates the section on \(X\).

For every compact \(K\subset X\), choose \(\eta\in C^\infty_c(X;[0,1])\) equal to one on a neighborhood of \(K\). The metric \(g_K=\eta g_X+(1-\eta)g_{\mathrm{aux}}\), with \(g_{\mathrm{aux}}\) smooth and positive on \(M\), is smooth and positive on \(M\) and flat near \(K\). Both chiral Weyl integrals on \(K\) vanish. For any proper compact \(K\subset M\), take \(p\in M\setminus K\). With \(p\) fixed the entire region outside an arbitrarily small coordinate ball at \(p\) can be kept flat. The construction supplies no curvature bound in that ball. In fact a smooth positive metric agreeing with \(g_X\) even just on a punctured neighborhood of \(p\) would patch with \(g_X\) to a smooth flat metric on the closed \(M\), which contradicts \(\chi(M)=2\) by Chern–Gauss–Bonnet.

For a smooth degree-one map \(F:M\to S^4\) with positively oriented target, one has
\[
 \langle e(TM),[M]\rangle
 =\langle e(F^*TS^4),[M]\rangle=2,\qquad
 p_1(TM)=p_1(F^*TS^4)=0 .
\]
The Euler numbers come from Euler characteristic and degree. For \(TM\), \(\langle p_1(TM),[M]\rangle=3\sigma(M)=0\), and \(H^4(M;\mathbb Z)=\mathbb Z\) identifies the class with its number. The target tangent bundle is stably trivial and both second Stiefel–Whitney classes vanish. For the oriented rank-four bundles, Dold–Whitney's \(W_4\) is the integral Euler obstruction. Equality of this class gives \(d_2=0\) in their difference formula. Equality of \(p_1\) then gives \(4d_1=0\), hence \(d_1=0\) on this torsion-free base. This yields an oriented bundle isomorphism \(A:TM\to F^*TS^4\). A continuous representative can be smoothed as a section of the bundle of homomorphisms while preserving positive determinant. Such an \(F\) exists by taking a degree-one homotopy equivalence to the sphere and smoothing the map. [Hirzebruch (1953), §3, Theorem 3.1](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/hirzpnas.pdf#page=3) · [Dold–Whitney (1959), Theorem 1(b) and Theorem 2(b), pp. 671–672](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/doldwhit.pdf#page=6)

The bundle map defines a smooth positive inner product \(A^*g_{\mathrm{round}}\) on \(TM\). The characteristic class comparison provides no differential relation \(A=dF\) and no curvature transfer from the round sphere. An everywhere invertible \(dF\) would make \(F\) a proper local diffeomorphism and hence a one-sheeted covering by degree. Likewise, a smooth positive extension of the punctured **conformal class** would have \(W=0\) everywhere by continuity. Since \(M\) is simply connected, its conformal developing map would be a local diffeomorphism to \(S^4\), and compactness would make this a diffeomorphism. On a standard carrier stereographic projection gives an immersion whose conformal class extends, so existence of some immersion with this extension is equivalent to standardness. The open immersion theorem supplies no such extension or control of the end. [Schoen–Yau, §1, conformal development](https://math.jhu.edu/~js/Math646/schoen-yau.conformal.pdf#page=4)

## The cap on the original marked \(P_9\) closing

Use the original E28 cap \(D^2\times S^2\), with \(\theta=2\pi t_0\) of period \(2\pi\), \(b=10^6\), and the original radius \(a>0\) of the round sphere in the product collar. Write \(g_{S^2}\) for the unit round metric. In the cap choose the disk radial coordinate \(s\) ranging from zero to \(S=a\,\operatorname{arsinh}(b/(2\pi a))\). This is a radial reparametrization of the same smooth disk, with linear coordinate change near the centre and the original boundary labels. Set
\[
 f(s)=a\sinh(s/a),\qquad h=\frac{f'(S)}{f(S)}=a^{-1}\coth(S/a),\qquad
 \bar g=ds^2+f(s)^2d\theta^2+a^2g_{S^2},\qquad
 g=u^2\bar g,\quad u=1+\frac{h(S^2-s^2)}{6S}.
\]
Here \(f\) is smooth odd at the centre with \(f'(0)=1\), and \(u\) is a smooth positive function of \(s^2\) there, with \(u\ge1\) on the cap. The boundary metric is \((b/2\pi)^2d\theta^2+a^2g_{S^2}=b^2dt_0^2+a^2g_{S^2}\). The boundary identification remains \((e^{2\pi i t_0},v)\leftrightarrow(t_0,v_{\rm fib})\) with \(v=v_{\rm fib}\) in the original ordered fibre chart, and the cap orientation is \(-ds\wedge d\theta\wedge dA_{S^2}\). The same marked smooth cap induces the same bounding spin on the framed longitude. [E28 attaching chart, orientation and product germ](../../../../master-3/research-progress/handoffs/08_E28_P9_GEOMETRY.md#embeddedness-and-the-exact-attaching-chart) · [E02h spin restriction](18_RETURN_E02_P9_CAP.md#smooth-join-and-the-original-spin-marking)

The product sectional curvatures are \(-f''/f=-a^{-2}\) on the disk, \(a^{-2}\) on the sphere and zero on mixed planes. Thus \(R_{\bar g}=0\) and rotation to either chiral block gives zero Weyl, since the sum of each pair of complementary sectional curvatures is zero. Conformal invariance yields \(W_g=0\) as well. With \(\Delta=\operatorname{div}\nabla\), the four-dimensional scalar law gives
\[
 \Delta_{\bar g}u=u''+\frac{f'}{f}u'
 =-\frac{h}{3S}\left(1+s\frac{f'}{f}\right),
 \qquad
 R_g=\frac{2h}{S u^3}\left(1+s\frac{f'}{f}\right)>0 .
\]
The parenthesis tends to two at the centre, so the strict inequality holds through the centre and up to the boundary. [Lee–Parker, (1.1) and §2, scalar law and Weyl invariance](https://users.math.msu.edu/users/parker/YamabeProblem.pdf#page=2)

Use \(II(Y,Z)=g(\nabla_Y\nu,Z)\) for the outward unit normal. In \(\bar g\) the outward principal curvatures are \((h,0,0)\). In the normal coordinate with \(d\ell=u\,ds\) for \(g\), the boundary tangential metric has circle radius \(uf\) and sphere radius \(ua\). Their outward logarithmic derivatives at \(S\), using \(u(S)=1\) and \(u'(S)=-h/3\), give the principal curvatures
\[
 \left(\frac{2h}{3},-\frac h3,-\frac h3\right),\qquad
 \operatorname{tr}II=0,\qquad |II^\circ|^2=\frac{2h^2}{3}>0 .
\]
The unchanged exterior product germ has \(II=0\) with either choice of normal. A \(C^1\) matched metric requires equality of the full second fundamental forms for a common normal. The discrepancy persists under a boundary reparametrization, and positive smooth conformal changes scale the trace-free second fundamental form without turning a nonzero one into zero. The proposed cap gives a zero-Weyl positive-scalar metric with the prescribed induced metric and minimal boundary on the original marked cap. The unchanged collar cannot be joined to this cap even in \(C^1\). The E28 lower bound assumes a geodesic disk boundary and a product with a sphere of fixed radius. Here \(f'(S)>0\) and the conformal metric has varying sphere radius. A changed collar or another cap ansatz requires its own seam and energy calculation.
