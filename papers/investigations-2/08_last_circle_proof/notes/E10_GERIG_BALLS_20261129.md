# LCP-E10 · Enclosing balls in Gerig’s exact core

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request][request] specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Base `fe5ddadc280501b96af2b4d930a818c9c1528fdf`, with the boundary convention from [the enclosing-ball note][criterion]. Gerig’s primary Example 1.7 and Taubes’s matching equations were checked on this date.

**Result on the specified control.** Let \(\Omega_\epsilon\) be Gerig’s completed one-circle form on complex-oriented \(\mathbb C^2\). Every smoothly embedded closed four-ball invariant under \((z,w)\mapsto(z,-w)\), contained in \(|z|^2+|w|^2\le 2\epsilon\), and with the entire zero circle in its interior has a simple positive boundary characteristic of nonpositive primitive action. The action is strictly negative unless its planar Jordan domain is the full radius-\(\sqrt{2\epsilon}\) disk. In either case the ball boundary fails the outward contact-type condition.

## Exact form and the planar boundary

Put \(r_*=\sqrt{2\epsilon}\), \(\Pi=\{w=0\}\), and write \(dA_z\) and \(dA_w\) for the usual oriented area forms on the two complex planes. In the whole closed core ball the form is the positive multiple \(\kappa\omega_\epsilon\) of the birth model, with \(\kappa=T^{-1}\) in the matching construction. The terms involving \(dz\wedge dw\) and its conjugate vanish as ambient tensors at every point of \(\Pi\), since their coefficients vanish there. Thus at \((z,0)\) in this ball the ambient value is
\[
 \Omega_\epsilon\big|_{(z,0)}=\kappa(|z|^2-\epsilon)(dA_z+dA_w).
\]
The completed form has exactly the one zero circle \(Z=\{w=0,\ |z|^2=\epsilon\}\). The ambient tensor formula applies also at the outer radius of the closed core by smooth matching. [Gerig, arXiv v3, Example 1.7, p. 3][gerig] · [Taubes, §2, (2.2), (2.5), (2.16)][taubes]

Let \(B\) be an admissible ball and \(H=\partial B\). At a fixed point of the involution in \(H\), its derivative preserves the Euclidean outward unit normal \(n\): it is an isometry preserving \(B\), so it preserves the outward side. Hence \(n\in T\Pi\) and
\[
 T_{(z,0)}H=(T_{(z,0)}H\cap T_{(z,0)}\Pi)\oplus T_0\mathbb C_w,
 \qquad \dim(T_{(z,0)}H\cap T_{(z,0)}\Pi)=1.
\]
The intersection with the plane is transverse. The slice \(B\cap\Pi\) is a compact smooth planar domain with boundary \(H\cap\Pi\) and with \(Z\) in its interior. Its boundary has finitely many disjoint smooth circles. Let \(S\) be the connected component of the slice containing \(Z\), let \(\Gamma\) be its outer boundary, and let \(\Delta\) be the bounded Jordan domain of \(\Gamma\). Existence of the outer boundary follows by the nesting of the finitely many disjoint Jordan curves bounding a compact connected planar domain. Near \(\Gamma\) the slice and \(\Delta\) have the same inward side. If \(S\) is nested in a hole of another slice component, its own outer boundary already suffices. One can also choose an outermost enclosing boundary of the full slice by taking the maximal enclosing Jordan domain among the outer boundaries of its components.

Writing \(D_r=\{(z,0):|z|\le r\}\), we have \(D_{\sqrt\epsilon}\subset\Delta\) and \(\overline\Delta\subset D_{r_*}\). Indeed, \(Z\) is inside \(\Gamma\) and disjoint from it. A Jordan curve meeting the interior of \(D_{\sqrt\epsilon}\) and disjoint from \(Z\) would lie wholly in that interior and could not enclose \(Z\). The unbounded region outside \(D_{r_*}\) misses \(\Gamma\), so belongs to its unbounded complementary component. In particular \(|z|>\sqrt\epsilon\) everywhere on \(\Gamma\). This argument allows arbitrary holes in \(S\). The Jordan domain used to compute the action can include portions of those holes.

## Characteristic orientation and action

Orient \(H\) as the boundary looking out of \(B\), and set \(\nu=\iota_n(dA_z\wedge dA_w)|_{TH}\). A positive characteristic vector field is defined by \(\iota_X\nu=\Omega_\epsilon|_{TH}\). At any point of \(\Gamma\), the restriction to \(TH\) is \(\kappa(|z|^2-\epsilon)dA_w\), so its kernel is the line tangent to \(\Gamma\). Orient \(\Gamma\) as the counterclockwise boundary of \(\Delta\) and take a positively oriented tangent \(T\). Because \(n\) is outward for the planar slice and for \(\Delta\) along that component, \(dA_z(n,T)>0\). On the tangent space of \(H\), contraction of \(\nu\) with \(T\) gives \(dA_z(n,T)dA_w\). Hence \(X\) is a positive multiple of \(T\) everywhere on \(\Gamma\). This gives a simple positive closed characteristic. [Boundary action convention][criterion]

Take a smooth global primitive \(\alpha\) with \(d\alpha=\Omega_\epsilon\) on \(\mathbb C^2\). The orientation just computed is the one in Stokes’s formula on \(\Delta\). Since \(\int_{D_{r_*}}(|z|^2-\epsilon)dA_z=0\),
\[
 \mathcal A(\Gamma)=\int_\Gamma\alpha
 =\kappa\int_\Delta (|z|^2-\epsilon)\,dA_z
 =-\kappa\int_{D_{r_*}\setminus\Delta} (|z|^2-\epsilon)\,dA_z\le 0.
\]
Every point of the omitted set has radius greater than \(\sqrt\epsilon\). If \(\Gamma\) has a point strictly inside \(D_{r_*}\), an exterior planar collar there omits an open set with strictly positive integrand. The only other possibility is \(\Gamma=\partial D_{r_*}\), since an embedded circle contained in that circle equals it. In the equality case the orbit has zero action. The equality determines the planar outer boundary, and occurs even for the ellipsoid \(|z|^2/r_*^2+|w|^2/b^2\le1\) with \(0<b<r_*\).

Any primitive on a collar of \(H\cong S^3\) gives the same period on \(\Gamma\), since the difference restricts to a closed one-form on \(H\) and \(H^1(H;\mathbb R)=0\). A strictly outward Liouville vector field would give \(\lambda\wedge\Omega_\epsilon|_{TH}>0\) for its primitive \(\lambda\), forcing \(\lambda(X)>0\) and positive action. Thus even equality obstructs that boundary criterion. [Boundary action test][criterion]

## Round controls

On a centered round sphere of core radius \(\sqrt\epsilon<r\le r_*\), the planar orbit \(\Gamma_r=\{|z|=r,\ w=0\}\) has exact action
\[
 \mathcal A(\Gamma_r)=2\pi\kappa\int_0^r (s^2-\epsilon)s\,ds
 =\pi\kappa r^2(r^2/2-\epsilon).
\]
It is negative on the open interval and vanishes at \(r=r_*\). The lower endpoint \(r=\sqrt\epsilon\) puts the zero circle on the sphere and is outside the hypothesis. On a centered sphere of radius \(r>32r_*\) in the exact end, the form is \(dA_z+dA_w\) on a whole collar. The standard radial primitive has strictly outward Liouville field and every positively oriented simple Hopf orbit has action \(\pi r^2>0\). If the cap is cut at a larger radius, this round enclosing sphere lies inside the fixed cut. The argument for arbitrary shapes uses the invariance of \(B\) and containment in the closed birth core. Shape-dependent actions in the matching region and on nonsymmetric balls remain open here. [Gerig, Example 1.7][gerig] · [Exact end calculation][end]

[request]: ../research-progress/handoffs/REQUEST_E10_E11_GERIG_20261129.md
[criterion]: ENCLOSING_BALL_AND_ACTION_20261129.md#two-spheres-with-different-jobs
[gerig]: https://arxiv.org/pdf/1905.10938#page=3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf
[end]: ../reviews/E05_ORBIT_ACTION_20261129.md#gerigs-exact-euclidean-end
