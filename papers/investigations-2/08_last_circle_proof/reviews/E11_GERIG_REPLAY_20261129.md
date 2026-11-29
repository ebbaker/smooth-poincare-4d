# LCP-E11 · Independent replay of the Gerig enclosing-ball test

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request](../research-progress/handoffs/REQUEST_E10_E11_GERIG_20261129.md) gives GPT-6.2 Sol/ultra for bounded dispatch. Actual serving model and effort are unavailable. Checkout `fe5ddadc2805`, request SHA-256 prefix `44d72df09268`. Reconstructed from Gerig's form independently of the E10 proof.

**Verdict.** Accept [E10](../notes/E10_GERIG_BALLS_20261129.md) at the stated scope. Every smooth closed four-ball contained in Gerig's unmodified core, invariant under \((z,w)\mapsto(z,-w)\), and enclosing the whole zero circle in its interior has a closed positive characteristic of action at most zero. Equality for the characteristic exhibited here holds precisely when the outer boundary of the relevant fixed-plane component is the core's equator. The action rules out outward contact type for these boundaries.

## Exact form and characteristic orientation

Use the complex orientation on \(\mathbb C^2\), write \(z=x+iy\), \(w=u+iv\), and set \(a=\sqrt{\epsilon}\), \(\delta=\sqrt{2\epsilon}\). Gerig's final smooth closed form \(\Omega\) equals \(\kappa\omega_\epsilon\), for some \(\kappa>0\), on the closed Euclidean ball of radius \(\delta\). Its only zero circle is \(Z=\{|z|=a,\ w=0\}\). On the fixed plane \(F=\{w=0\}\), the mixed terms of \(\omega_\epsilon\) vanish as ambient two-forms because their coefficients are linear in \(w,\bar w\). Thus at every point of \(F\) in the core,

\[
\Omega=\kappa(|z|^2-\epsilon)(dx\wedge dy+du\wedge dv).
\]

The closed-core formula includes its boundary by smooth matching. The exterior form equals \(dx\wedge dy+du\wedge dv\) beyond radius \(32\delta\). [Gerig, arXiv:1905.10938v3, Example 1.7, p. 3](https://arxiv.org/pdf/1905.10938#page=3) · [Taubes, §2, (2.2), (2.5) and (2.16)](https://doi.org/10.4310/MRL.2006.V13.N4.A6)

Let \(B\) be a ball as in the verdict, and orient \(H=\partial B\) outward. At a point of \(H\cap F\), the involution is an isometry fixing the point and preserving the inside of \(B\), so it fixes the outward Euclidean unit normal \(n\). Its \(+1\) eigenspace is \(TF\). Hence the intersection is transverse and \(B\cap F\) is a compact planar domain with smooth boundary, possibly with several components or holes. At any boundary circle \(\gamma\) of this slice,

\[
T H|_\gamma=T\gamma\oplus\operatorname{span}(\partial_u,\partial_v).
\]

In particular, the kernel of \(\Omega|_{TH}\) along \(\gamma\) is \(T\gamma\). Give the characteristic the sign specified by \(\iota_X\nu=\Omega|_{TH}\), where \(\nu\) is a positive boundary volume form. If \(|z|>a\) on \(\gamma\), then \(\Omega(\partial_u,\partial_v)>0\). The positive direction is therefore the slice-boundary direction \(\tau\) for which \((n,\tau,\partial_u,\partial_v)\) is positively oriented.

## The outer Jordan disk and the action bound

Let \(U\) be the component of \(\operatorname{int}(B)\cap F\) containing \(Z\). The entire circle lies in \(U\) by connectedness. Let \(\gamma\) be the outer boundary of \(U\), and let \(D\) be the bounded Jordan domain enclosed by \(\gamma\). To see that such a boundary component exists, maximize the coordinate \(x\) on \(\overline U\). The boundary circle through a maximizing point is contained in the corresponding closed half-plane, as is its bounded Jordan side. At that point both \(U\) and the Jordan domain lie on the inward side of the common boundary curve. Connectedness gives \(U\subset D\), and along that entire boundary component the outward normal of the slice agrees with that of \(D\). Other boundary circles of \(U\) can enclose holes inside \(D\).

Since \(Z\subset D\), the entire closed disk \(\{|z|\leq a\}\) lies in \(D\). A point of that disk in the complement of \(D\) would be connected there to infinity, contradicting separation by \(Z\). The complement of \(D\) is path connected by the Jordan curve theorem and the smooth boundary collar. In particular \(\gamma\subset\{|z|>a\}\), and its positive characteristic orientation is the counterclockwise orientation of \(\partial D\). Also \(D\subset D_\delta=\{|z|<\delta\}\), because \(\gamma\subset\{|z|\leq\delta\}\) and points outside the closed core disk connect to infinity without meeting \(\gamma\).

Choose a smooth global primitive \(d\alpha=\Omega\) on \(\mathbb C^2\). Stokes applies to \(\overline D\) in the ambient space, including any part of that disk missing from the planar slice. The omitted holes in the slice therefore contribute no terms to the action of this one orbit. The difference \(D_\delta\setminus D\) is contained in \(\{|z|>a\}\), where the planar coefficient is strictly positive. It follows that

\[
\int_\gamma\alpha
=\kappa\int_D(|z|^2-\epsilon)\,dx\,dy
\leq \kappa\int_{D_\delta}(|z|^2-\epsilon)\,dx\,dy
=\kappa\pi(\delta^4/2-\epsilon\delta^2)=0.
\]

If \(\gamma\) has a point strictly inside the core disk, its exterior side contains an open patch in \(D_\delta\setminus D\), giving strict inequality. Otherwise \(\gamma\) is the entire circle \(\{|z|=\delta\}\) and equality holds. This equality constrains the planar outer boundary.

Every primitive \(\lambda\) near \(H\cong S^3\) has this same action, since the restriction of \(\lambda-\alpha\) to \(H\) is closed and hence exact. An outward Liouville field \(W\) defined by \(\iota_W\Omega=\lambda\) would give \(\lambda\wedge\Omega|_{TH}=\iota_W(\Omega^2/2)|_{TH}>0\). In the positive characteristic orientation this is \(\lambda(X)\nu>0\), which would give strictly positive action on \(\gamma\). Zero action at the endpoint thus still obstructs outward contact type.

## Round checks and scope

For a centered round sphere of radius \(a<s\leq\delta\) the same positive characteristic is the counterclockwise fixed-plane circle \(|z|=s\). Its action is exactly

\[
\kappa\,2\pi\int_0^s(r^2-\epsilon)r\,dr
=\frac{\kappa\pi}{2}s^2(s^2-2\epsilon).
\]

For \(s>32\delta\), the centered sphere lies in a collar with the standard Euclidean symplectic form. The radial primitive \(\frac12(x\,dy-y\,dx+u\,dv-v\,du)\) has strictly outward radial Liouville field \(\frac12(x\partial_x+y\partial_y+u\partial_u+v\partial_v)\). In the inherited outward orientation each simple Hopf orbit has action \(\pi s^2>0\). [Gerig's matched exterior](https://arxiv.org/pdf/1905.10938#page=3) · [Exact Euclidean-end check](E05_ORBIT_ACTION_20261129.md#gerigs-exact-euclidean-end)

The obstruction uses the symmetry of the chosen ball to obtain the characteristic and the closed core to bound its action. A ball without that symmetry or with boundary in the transition region lies outside this result. The test concerns outward contact type of the specified boundary.
