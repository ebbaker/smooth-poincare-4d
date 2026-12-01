# DLP-E07 · The round Coulomb trace on the matched translated spheres

1 December 2026, for Edward B. Baker III with OpenAI Codex assistance. Base `6945e9e9c890`. The bounded packet requested GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable. This calculation uses the [frozen request][request] (`e07a9936d810`) and the [marked pair][pair] (`e6edd1af3b87`). It tests the one prescribed point on each original sphere with the same dyadic displacement and the original physical clock.

The unique round Coulomb primitive of the actual tangential two-form has physical rate less than \(-2^{-158}d^2\) at the marked point on **both** spheres. The outward-positive primitive already certified on \(H_+\) therefore belongs to a different gauge. The calculation uses the inverse-curl bound \(2\), with a direct estimate from the kernel below.

## The centered homotopy gives the raw Coulomb representative

Work in the scaled Euclidean coordinates \(Z=x+iy, W=u+iv\), with complex orientation. Write \(\omega_c\) for the raw polynomial two-form, \(\omega_G=\omega_c+d(b(Q)\alpha_0)\) for the actual normalized form on the two spheres, and \(P=\kappa\epsilon^2\) for the positive physical factor. The constants are \(\lambda=2^{80}\), \(\kappa=2^{-80}\), and \(\epsilon=2^{-60}\). For either member write \(h=h_\pm\), \(s=\sqrt{2+h}\) and \(i_s(z,w)=(sz,d+sw)\). Put \(c=(0,0,d,0)\) and \(\xi=(x,y,u-d,v)\). The chosen unit round metric on the boundary is \(s^{-2}g_{\mathrm E}|_{TH}\), where \(g_{\mathrm E}\) is the scaled-chart Euclidean metric. The frozen bounds give \(0<d<1/256\), \(0\le h<3d^2/2\) and \(\sqrt 2\le s<3/2\). Indeed \(k=\sqrt2\lambda>100\) gives \(a+\delta=1+4/(k^2-12)+1/(100k)<3/2\). [Marked geometry and dyadic selection][pair]

Define the raw comparison primitive by radial homotopy about \(c\), using the polynomial on the whole scaled chart,
\[
 \gamma_{c+\xi}(Y)=\int_0^1 t\,\omega_c(c+t\xi)(\xi,Y)\,dt.
\]
The raw polynomial is closed and Euclidean self-dual, so the homotopy gives \(d\gamma=\omega_c\). Its Euclidean divergence vanishes since
\[
 \sum_j \partial_j\gamma_j(c+\xi)
 =\int_0^1 t^2\sum_{i,j}\xi^i\,(\partial_j(\omega_c)_{ij})(c+t\xi)\,dt=0.
\]
The derivative on \(\xi\) traces an alternating matrix. Since \(\gamma(\xi)=0\) on every ray, the radial term of its divergence vanishes separately. Thus the tangential restriction \(\gamma_H\) is co-closed on the radius-\(s\) sphere, and constant metric rescaling gives round co-closure. This proves it is the round Coulomb primitive of \(\omega_c|_H\). A closed co-closed difference would be exact on \(S^3\), and integration of the scalar Laplacian shows that the difference vanishes. [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938#page=3) · [Taubes, (2.2), (2.5)–(2.7)](https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3)

## Exact signed raw contribution at the test point

At the marked point \(W=-d/4\), \(Z=x=\sqrt{s^2-25d^2/16}>0\), one has \(Q=2+h-3d^2/2<2\). The actual two-form equals the raw form there. Along its homotopy segment, \(Z_t=tx\) and \(W_t=d(1-5t/4)\) are both real. Write the raw polynomial as \(F\sigma+\operatorname{Re}(i(\lambda W-\bar Z\bar W)dZ\wedge dW)\), with \(F=|Z|^2-|W|^2-1\). On this segment the coefficient of \(\operatorname{Re}(dZ\wedge dW)\) is zero and the coefficient of \(-\operatorname{Im}(dZ\wedge dW)\) is \(G=(\lambda-tx)d(1-5t/4)\). The endpoint and weighted coefficients are
\[
\begin{aligned}
 F &=1+h-13d^2/8, & G &=-(\lambda-x)d/4,\\
 \bar F&=\int_0^1 t F(c+t\xi)\,dt=h/4-43d^2/96, &
 \bar G&=\int_0^1 t G(c+t\xi)\,dt=d(4\lambda-x)/48 .
\end{aligned}
\]
In particular \(F>0\), \(\bar F<-7d^2/96\) and the antiholomorphic term gives the displayed \(x\)-corrections in \(G,\bar G\).

Let \(X\) solve \(\iota_X\nu_{\mathrm E}=\omega_G|_H\) for the scaled-chart outward Euclidean volume. At this point \(X=A\xi/s\), where \(\langle Av,w\rangle_{\mathrm E}=\omega_c(v,w)\), by self-duality and the outward normal \(\xi/s\). The endomorphisms associated with \(\sigma\) and \(-\operatorname{Im}(dZ\wedge dW)\) are orthogonal complex structures and anticommute. Hence their images of \(\xi\) are orthogonal with length \(s\). As \(\gamma^\sharp=\bar A\xi\) for the weighted form, this gives
\[
 \gamma_H(X)=s(F\bar F+G\bar G)
 < -\frac{s d^2(\lambda-x)(4\lambda-x)}{192}
 < -\frac{\lambda^2d^2}{128}.
\]
The last bound uses \(s>1\), \(x<s<3/2\), \(\lambda-x>\lambda/2\) and \(4\lambda-x>3\lambda\). In the same Euclidean norm \(|X|\le |F|+|G|<2+\lambda d/4<\lambda\).

## The global matching correction

Set \(\eta=i_s^*d(b(Q)\alpha_0)\) on the unit round \(S^3\). Its closedness makes \((*\eta)^\sharp\) divergence-free. For a smooth divergence-free vector field \(V\) on the unit round sphere, the parallel-transport Biot–Savart operator gives its divergence-free inverse curl. Its kernel has radial factor \(\phi(r)=-(\pi-r)\csc r/(4\pi^2)\) at distance \(r\). By the isometry of parallel transport and the cross-product bound, the operator norm from \(C^0\) to \(C^0\) is bounded above by
\[
 \int_0^\pi 4\pi\sin^2r\,|\phi'(r)|\,dr
 =\frac1\pi\int_0^\pi\big(\sin r+(\pi-r)\cos r\big)\,dr
 =\frac4\pi<2.
\]
Here \(\sin r+(\pi-r)\cos r\ge0\) follows by taking \(t=\pi-r\) and differentiating \(\sin t-t\cos t\). With curl convention \(\operatorname{curl}V=(*dV^\flat)^\sharp\), the dual of this inverse applied to \((*\eta)^\sharp\) is precisely the unique co-closed primitive of \(\eta\). Denote by \(\beta_m\) its pushforward to the scaled sphere. Then \(\|i_s^*\beta_m\|_{C^0}\le2\|\eta\|_{C^0}\) in the unit round metric, and the total physical Coulomb primitive is \(\beta_{\rm C}=P(\gamma_H+\beta_m)\). [DeTurck–Gluck, Theorem 2(2) and AMPÈRE'S LAW in §2](https://arxiv.org/abs/math/0510388) · [Preprint text](https://www.academia.edu/88486704/Electrodynamics_and_the_Gauss_linking_integral_on_the_3_sphere_and_in_hyperbolic_3_space)

The maximum on the full sphere is \(Q\le(s+d)^2<3\). Wherever its cutoff is active, \(0<Q/2-1\le sd+(h+d^2)/2<2d\). Let \(C=2e^{16/3}<2^{11}\), using \(e<3\). With \(b(Q)=\beta(Q/2)/\epsilon\), the prescribed bump and its integral give
\[
 0\le b\le 2d\,C\epsilon^{-1}e^{-1/(2d)},\qquad
 0\le b'\le \tfrac12 C\epsilon^{-1}e^{-1/(2d)}.
\]
Indeed the bump has \(p_0(t)\le e^{-1/t}\) and its normalizing integral is at least \(e^{-16/3}/2\). Both inequalities continue onto the zero plateau. In the Euclidean chart \(|dQ|=2\sqrt Q\), \(|\alpha_0|=\sqrt Q/2\) and \(|\sigma|=\sqrt2<2\). Including \(db\wedge\alpha_0\) and the two factors of \(s\) on tangential pullback gives
\[
 \|\eta\|_{C^0}\le s^2\sup_H(2b+Qb')<5 C\epsilon^{-1}e^{-1/(2d)} .
\]
The pushed-forward correction acts on the scaled vector \(X\) with the conversion \(|(di_s)^{-1}X|=|X|/s\). At the test point,
\[
 |\beta_m(X)|<10 C\epsilon^{-1}\lambda e^{-1/(2d)}
 \le 10 C\epsilon^{-1}\lambda\,48d^3
 < 2^{12}\epsilon^{-1}\lambda d^2
 =\frac{\lambda^2d^2}{256}.
\]
The exponential bound uses \(e^t\ge t^3/6\) at \(t=1/(2d)\), and \(48d<3/16\) follows from the original bound \(d<1/256\). [Frozen cutoff and input bounds][pair]

## Physical rate and what it measures

In the scaled chart the physical volume is \(\epsilon^{3/2}\nu_{\mathrm E}\), so the physical characteristic is \(K=P\epsilon^{-3/2}X=\kappa\sqrt\epsilon\,X\). Combining the raw contribution and the matching correction at the specified point gives
\[
 \beta_{\rm C}(K)<-P\kappa\sqrt\epsilon\,\lambda^2 d^2/256=-2^{-158}d^2
\]
on each member. The positive sphere retains its certified least invariant mean \(\ge 3P\delta d^2/(8\tau)>0\) with \(\tau=\pi\sqrt2/(\kappa\sqrt\epsilon)\). An exact gauge difference integrates to zero against every invariant probability. The negative sphere retains its separate negative closed-orbit integral over its own positive period. The pointwise bound concerns the particular round Coulomb representative and gives a false negative as a test for existence of an everywhere-positive primitive on \(H_+\). [Original gauge, physical step, and negative closed orbit][actions]

[request]: ../research-progress/handoffs/DLP_R05_TRANSLATED_HODGE_REQUEST_20261201.md
[pair]: TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres
[actions]: TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#signed-graph-genuine-adverse-passages-and-the-negative-control
