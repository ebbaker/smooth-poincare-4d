# Enclosing the signed trace on the original second cap

29 November 2026, for Edward B. Baker III. OpenAI Codex lead (serving variant and effort unavailable), base `7088ed5`. B08 deduction on the original [B04 pilot](../../investigations-2/01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md), using the [A1 weighted inverse, §§1–3](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md) and the [E08 shell and kernel](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_SIGNED_COLLAR_MOMENTS.md). The input is a single unit coefficient in the marked pole frame, initially \(u_1\). The second cap is the hyperbolic disk times the round sphere. The first cap has the original connection metric. All norms and chiral projections use the physical orientation. The construction gives a verifiable sufficient inequality for the second cap. Its signed data on this specimen have yet to be evaluated.

## A finite-energy comparison on the actual end

Write \(D_h=(d_h^*,\sqrt2 P_h^-d)\). In the inverted end coordinates \(x=r\theta\), let \(\beta_u\) be the constant pole coefficient and let \(\lambda_u=\tfrac12\iota_{x\cdot\partial_x}\beta_u\). The raw coordinate orientation is reversed, so \(\beta_u\) is self-dual for the physical flat star \(*_0\). A linear primitive alone has a chiral defect of order \(r^{-2}\), at the borderline for finite energy. The following correction only needs the known metric near the pole.

Let \(v=(0,0,-\theta_4,\theta_3)\). In the original normal chart the only nonunit eigenvalue is \(\operatorname{sinc}^2(\sqrt{\theta_3^2+\theta_4^2}/r)\), in the sphere's angular direction. The radial reflection fixes \(v\). Thus in inverted Cartesian coefficients
\[
 h=I-\frac{v\otimes v}{3r^2}+O_\infty(r^{-4}),\qquad
 P_h^-\beta_u=r^{-2}q(\theta)+O_\infty(r^{-4}),\quad
 q=*_0\left(\frac{|v|^2}{12}\beta_u-\frac{1}{6}v^\flat\wedge\iota_v\beta_u\right).
\]
Indeed the first variation of the Hodge star for a perturbation \(H\) is \(*_0((\operatorname{tr}H)\beta_u/2-H^{[2]}\beta_u)\), by differentiating the inverse metric in each index and the volume determinant. Here \(H^{[2]}\) acts in both covariant slots. Differentiating the projector identity shows \(q\) takes values in the physical flat anti-self-dual subspace. It is quadratic in \(\theta\). Each component therefore has only its spherical mean \(\bar q\) and a degree-two spherical harmonic. With the nonnegative Laplace sign put
\[
 B=\frac{\bar q}{\sqrt 2}\log r-\frac{\sqrt 2}{8}(q-\bar q),
 \qquad a=D_0^*(0,B)=\sqrt2\,d_0^* B .
\]
The coefficientwise flat Laplacian sends \(\log r\) to \(-2/r^2\) and sends \(q-\bar q\) to \(8(q-\bar q)/r^2\), by the polar Laplacian on trace-free quadratic polynomials. Since \(D_0D_0^*=\Delta_0\), one has \(P_0^-da=-q/r^2\). The primitive \(a=O_\infty(r^{-1})\) gives \(P_h^-d(\lambda_u+a)=O_\infty(r^{-4})\). All coefficients here come from the marked metric and the input at the pole.

Take any smooth global trial one-form \(A\) on the puncture equal to \(\lambda_u+a\) sufficiently far out. A radial cutoff supplies one such extension and any smooth compactly supported one-form may be added to couple the trial across the handles. Set
\[
 Q=P_h^+dA,\qquad E=\|P_h^-dA\|_{L^2(X,h)} .
\]
The end correction makes \(E\) finite. A calculation using a truncated end must enclose its tail. For example a verified \(|P_h^-dA|_h\le C r^{-4}\) on \(r\ge T\ge16\) costs at most \(\pi^2 C^2/(2T^4)\) in squared norm, since \(dV_h\le d^4x\) there. For the true A1 form \(Lu\) the exact error is
\[
                      \|Lu-Q\|_{L^2(X,h)}=E.                    \tag{1}
\]
Indeed A1 solves \(D_h b=(0,-\sqrt2 P_h^-dA)\) at weight \(-3/2\). The order \(-4\) data lie in each required target space at weight \(-5/2\). Its annular estimates give \(b=O_\infty(r^{-3/2})\) and \(db=O_\infty(r^{-5/2})\). Then \(d(A+b)\) is self-dual, closed and has leading coefficient \(u\), so A1 identifies it with \(Lu\). Stokes on \(r\le T\) gives \(\int_X db\wedge db=0\) because \(\int_{r=T} b\wedge db=O(T^{-1})\). The two chiral parts of \(db\) have equal squared norms, \(P_h^-db=-P_h^-dA\) and \(P_h^+db=Lu-Q\). The difference in (1) is square integrable even though each of its two terms has a constant leading term. In particular, cutoff approximations \(A+\chi_T b\), with \(\chi_T=1\) through \(T\) and zero beyond \(2T\), have \(E\to0\): the omitted tail of \(db\) tends to zero in \(L^2\) and \(\|d\chi_T\wedge b\|_2=O(T^{-1/2})\). This is an existence statement about approximants. A numerical certificate must supply an actual trial and rigorous bounds.

## A signed lower enclosure with no global inverse constant

On the native seam \(\Gamma_1=\partial D_1\), use the actual shell \(S=D_{17/16}\setminus\overline{D}_{15/16}\), oriented flat product-cap coordinates and the constant Euclidean unit self-dual form \(\gamma\) of the chosen test. Let \(k_\ell=(12/\pi^2\ell^4)(1-|z|^2/\ell^2)_+^2\), \(0<\ell<e^{-1}-e^{-17/16}\). For an \(\eta\)-net of centers \(z_j\) on that seam, transport \(Q\) as a two-form into these coordinates and compute
\[
 t_j=\int_S k_\ell(z-z_j)\langle Q,\gamma\rangle_{\rm E}\,d^4z,\quad
 H=\|Q\|_{L^2(S)},\quad
 c_0=\frac{\sqrt{24/5}}{\pi\ell^2},\qquad c_1=\frac{\sqrt{96/5}}{\pi\ell^3}.
\]
For the true scalar component \(f=\langle Lu,\gamma\rangle_{\rm E}\) one has
\[
  \min_{\Gamma_1} f\ \ge\ \min_j t_j-c_0 E-\eta c_1 H.             \tag{2}
\]
At every seam point harmonicity gives the exact radial mean \(f(z)=(k_\ell*f)(z)\). Replacing the field there by \(Q\) costs at most \(\|k_\ell\|_2 E=c_0 E\) by (1) and conformal invariance of the two-form energy. Translating the kernel of the trial from that point to its nearest center costs at most \(\eta\|\partial_e k_\ell\|_2 H=\eta c_1H\), with \(e\) its unit direction. Both endpoint balls lie in the physical shell. The derivative estimate uses all of Euclidean space for the kernel norm. Radial integration gives \(\|k_\ell\|_2^2=24/(5\pi^2\ell^4)\), and the [owner calculation](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_SIGNED_COLLAR_MOMENTS.md) gives the directional derivative norm. The harmonic minimum principle and \(b\ge e^{-1}\) in \(h=b^{-2}g_{\rm E}\) give the physical lower bound \(e^{-2}(\min_j t_j-c_0E-\eta c_1H)\) on the closed original second cap when the bracket is positive.

For a fixed \(u,\gamma\), a strictly positive true minimum on the seam is equivalent to existence of a positive bracket among these trials and nets. Fix one admissible \(\ell\), approximate as above, and refine the net: each true sample differs from its trial sample by at most \(c_0 E\) and \(H\le\|Lu\|_{L^2(S)}+E\). Conversely (2) gives positivity. Failure for a trial, or for this scalar projection, leaves A2's vector condition open. Using only the cutoff end trial supported away from the cap gives \(t_j=0\); (2) then supplies no positive margin. The test calls for a trial capturing the incoming signed response.

## Decision on the complete cover

The [outer trace test](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_MARKED_RESULT.md) asks for a positive lower bound on \(2b^{-4}\langle j^*Lu,j^*\gamma\rangle_{h_\partial}\) at the marked radius \(17/16\), with \(\gamma\) pulled back in the same flat coordinates. It covers the enlargement and gives physical factor \(e^{-17/8}\). Equation (2) uses the *two-sided* collar and certifies only radius one. Its trial needs known signed moments and a verified residual, both absent from the received pilot. The fibre projection, integrated positive Gram matrix and disjoint-source inverse bound in E08 retain exactly their proven scopes.

For a single fixed unit \(u\), the remainder of the [223-piece cover](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) must cover the first cap, both signed seams and transition bands, the side and rounded faces, residual exterior and marked chart into the end overlap. The native-cap version also owes the exterior strip up to the outer test interface. Coefficient coordinates at the pole stay fixed when target frames transform by \(\Lambda^+Q_{jk}\). The end already has \(|Lu|_h\ge1/2\) for every unit \(u\) at the sufficient B04 radius, whose column constants remain unevaluated. The cover requires each compact piece's physical norm to have positive minimum for this same \(u\). A common choice of local output projection across unrelated charts is unnecessary. The missing signed exterior field, whole-cover margins and independent energy-entry hypothesis are distinct.
