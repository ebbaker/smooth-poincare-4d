# LCP-E19 · Independent replay of mixed degree at the core seam

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen task specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. The request base is `fe5ddadc2805`, the checkout is `7d7a0b949290`, and the request SHA-256 starts `ffab089c941e`. Inputs include the B13 prediction, the original birth and matching formulas, and E12's disk flux. The sector degree was reconstructed independently. The final estimate uses the constants of E17 for comparison. [Frozen request][request] · [Disk flux][flux] · [Bounded-correction replay][e17]

**Verdict.** A positive endpoint on the closed exact core, matching the full original form near its spherical seam, has signed mixed self-dual degree \((d_+,d_-)=(1,0)\) on every noncollapsed normal disk when \(\lambda>\sqrt2\). In particular there is a point on the central normal disk where the self-dual mixed coefficients both vanish and both pure coefficients are positive. Every correction preserving the entire pullback to that disk fails, including a cutoff of a constant mixed field's radial primitive at any amplitude. For arbitrary closed seam-matched corrections the bounded-size obstruction of E17 holds with its mixed derivative requirement removed.

## Positivity and the two degrees

Use dimensionless coordinates \((z,w)=\sqrt\epsilon(Z,W)\), put \(R=\sqrt2\), and divide the pullback of the physical form by \(\kappa\epsilon^2\), with \(\kappa=T^{-1}>0\) the matching factor. On the closed core \(K=\{|Z|^2+|W|^2\le R^2\}\) the original normalized form is
\[
 \omega_\lambda=c_0(\sigma_Z+\sigma_W)-\Im(A_0\,dZ\wedge dW),\qquad
 c_0=|Z|^2-|W|^2-1,\qquad A_0=\lambda W-\bar Z\bar W.
\]
Here \(\sigma_Z\) and \(\sigma_W\) are the standard oriented area forms, and \(\lambda=R_G/\sqrt\epsilon\). The argument uses the genuine form that agrees with this tensor on the entire closed core. Its analysis at any given \(\lambda\) fixes the matching and chart. [Gerig, arXiv v3, Example 1.7][gerig] · [Taubes, §2, (2.2), (2.5), (2.16)][taubes]

For any smooth real endpoint \(\Theta\) matching the original form near \(\partial K\), write uniquely
\[
 \Theta=a\sigma_Z+b\sigma_W
 -\Im(A\,dZ\wedge dW)-\Im(B\,dZ\wedge d\bar W).
\]
Use complex orientation \(V=\sigma_Z\wedge\sigma_W\). In the ordered real coordinate frames on the two complex planes, the first mixed block is the matrix with rows \((-\Im A,-\Re A)\) and \((-\Re A,\Im A)\). The second has rows \((-\Im B,\Re B)\) and \((-\Re B,-\Im B)\). The determinant of their sum is \(|B|^2-|A|^2\). The square of the form is therefore
\[
 \Theta^2=2\big(ab+|A|^2-|B|^2\big)V.
\]
At every zero of \(A\), strict positivity gives \(ab>|B|^2\ge0\), so \(a,b\) have the same strict sign. Use the sign of \(b\) to define the positive and negative sectors. A zero of \(A\) is a zero of the self-dual mixed block, and the other mixed block may be nonzero there.

For \(|Z|<R\) let \(D_Z=\{W: |W|\le r(Z)\}\), with \(r(Z)=\sqrt{R^2-|Z|^2}\), oriented by \(\sigma_W\). The seam condition gives \(A=A_0\) on \(\partial D_Z\). The map \(W\mapsto A_0(Z,W)\) is real linear, with determinant \(\lambda^2-|Z|^2>0\), so \(A\) is nonzero on \(\partial D_Z\) and its boundary winding about zero is \(+1\). The two sign sectors of \(A^{-1}(0)\cap D_Z\) are disjoint compact sets contained in the interior. For either sector, choose a neighborhood with smooth boundary inside \(D_Z\) containing only its zeros, and define its degree by the boundary winding of \(A\). Such neighborhoods can be made disjoint with boundaries avoiding all zeros by enclosing each compact set inside an open set disjoint from the other and smoothing there. For the empty sector use the empty neighborhood and degree zero. The winding is the integral of \((2\pi)^{-1}\Im(dA/A)\) on the oriented boundary. This one-form is closed wherever \(A\ne0\). Stokes on the zero-free region between nested neighborhoods gives independence of the choice, taking a common smaller neighborhood for arbitrary choices. It also gives \(d_++d_-=1\). This definition includes nonisolated and nontransverse zeros.

Both sector degrees are locally constant as functions of \(Z\) for \(|Z|<R\). Trivialize the disks by \(W=r(Z)\xi\), \(|\xi|\le1\). At any base point choose disjoint neighborhoods of the two zero sets in this fixed disk, with the corresponding signs of \(b\) throughout their closures. The sign condition is possible by compactness and strict positivity at zeros. Away from these neighborhoods \(|A|\) has a positive minimum. For nearby base points the boundaries stay zero-free, all zeros stay in the chosen neighborhoods, and the signs remain as chosen. The winding integrals on the fixed boundaries are unchanged by homotopy. The open base disk is connected, so it suffices to compute the two degrees near its rim. Since \(\Theta\) equals the complete tensor \(\omega_\lambda\) on a collar of the sphere, for \(|Z|\) sufficiently close to \(R\) the whole \(D_Z\) is in that collar. There \(A=A_0\) has only \(W=0\) as a zero, of degree \(+1\), and \(b(Z,0)=|Z|^2-1>0\). Hence \((d_+,d_-)=(1,0)\) at every \(|Z|<R\). The degree \(d_-=0\) allows cancelling negative-sector zeros. The result supplies at least one positive-sector zero in every such fiber, without a continuous choice of it. The rim fibers themselves are single points, with \(A=0\) and \(a=b=1\).

## Consequences for corrections

Write \(\Theta=\omega_\lambda+\eta\) in normalized units and let \(j(W)=(0,W)\) on the central disk. At a positive-sector zero \(W_*\) there, the original pure coefficients are both \(-1-|W_*|^2\). The correction's two pure coefficients at that point must each exceed \(1+|W_*|^2\), so in particular \(j^*\eta\) is strictly positive at \(W_*\). Thus the positive endpoint is impossible if \(j^*\eta=0\), or even if its coefficient everywhere on the central disk is at most \(1\). This implication uses seam matching and pointwise positivity. If the correction is closed, the same seam Stokes argument used below gives \(\int_{D_0}j^*\eta=0\), so this correction must take both signs on the central disk.

For a constant mixed two-form \(\tau\), its radial primitive is \(P_\tau=\tfrac12\iota_{\mathcal R}\tau\), where \(\mathcal R\) is the ambient radial vector field. The field is tangent along the central disk and \(\tau\) vanishes when both arguments are tangent there. Therefore \(j^*P_\tau=0\). For any smooth cutoff \(\chi\) supported in the interior of \(K\) and any real amplitude \(q\), \(j^*d(q\chi P_\tau)=d(j^*(q\chi P_\tau))=0\). The same holds for sums of such terms. The result covers arbitrary cutoff dependence and either mixed block. A changed primitive gauge after multiplication by a cutoff only falls under this conclusion when the resulting correction still preserves the central pullback.

## Size estimate without a mixed derivative bound

For the following estimate assume \(\eta\) is also closed. Put \(F=A-A_0\), \(h=\eta(\partial_{\Re Z},\partial_{\Im Z})\), and use
\[
 P=\|F\|_\infty,\qquad N=\|D_W h\|_\infty,\qquad L=2R+\|D_Z h\|_\infty.
\]
These suprema and real operator norms are on the closed normalized core. The planar pure coefficient \(f(Z)=|Z|^2-1+h(Z,0)\) on the full \(Z\)-disk has zero integral. The original contribution is zero because \(R^2=2\), and the extended closed correction has zero integral by Stokes, since it has a global primitive and the primitive restricts to a closed one-form on the seam sphere with \(H^1(S^3;\mathbb R)=0\). As \(f=1\) on the rim and \(f\) is \(L\)-Lipschitz, it is at least \(1/2\) in the annulus of width \(1/(2L)\). This annulus occupies at least the area fraction \(1/(2RL)\). From the zero integral, \(f(Z_0)\le -1/(4RL)\) somewhere in the interior. [Disk flux][flux] · [Area estimate in E17][e17]

Under a positive endpoint, choose a positive-sector mixed zero \(W_0\) on the fiber at this one \(Z_0\). The equation \(A=0\) and \(|A_0(Z_0,W_0)|\ge(\lambda-|Z_0|)|W_0|\) imply \(|W_0|\le P/(\lambda-R)\). The segment in the same fiber from \(0\) to \(W_0\) stays in the core. Therefore
\[
 0<a(Z_0,W_0)=f(Z_0)-|W_0|^2+h(Z_0,W_0)-h(Z_0,0)
 \le -\frac{1}{4RL}+\frac{NP}{\lambda-R}.
\]
This is impossible whenever
\[
 \boxed{\lambda>R,\qquad \lambda-R\ge 4RLNP.}
\]
These conditions retain the pure-coefficient size and derivative bounds from E17 and require only a mixed amplitude bound. With Euclidean bounds \(\max(\|\eta\|_\infty,\|D\eta\|_\infty)\le K_1\), the explicit sufficient condition becomes \(\lambda>\sqrt2\) and \(\lambda-\sqrt2\ge4(2\sqrt2+K_1)K_1^2\). The derivative of the mixed coefficient may be arbitrarily large when using the separate bounds \(P,N,L\). The signed flux step still needs a bound on the variation of the pure coefficient across a normal disk. The remaining direct endpoint question concerns corrections that change the central normal pullback and evade the size estimate, or use support beyond the seam.

[request]: ../research-progress/handoffs/REQUEST_E19_E20_FINITE_AND_DEGREE_20261129.md
[flux]: E12_ENDPOINT_REPLAY_20261129.md
[e17]: E17_MIXED_REPLAY_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://doi.org/10.4310/MRL.2006.V13.N4.A6
