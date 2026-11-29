# E20 · Independent replay of the signed residual test

29 November 2026, for Edward B. Baker III, with OpenAI Codex assistance. Independent reader, serving variant and reasoning effort unavailable. Base `7088ed5`. [Frozen request](../research-progress/handoffs/REQUEST_M2_E20_SIGNED_REPLAY_20261129.md) · [B08 deduction](../notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md).

**Verdict.** Replayed project theorem on the fixed smooth, oriented Riemannian pilot. The explicit end correction makes the residual square integrable. Its norm equals the global \(L^2\) error of the projected trial, with the normalization in B08. The finite shell inequality and its equivalence for a fixed scalar projection hold on the native radius-one second cap. The outer trace test at \(17/16\) has its own boundary formula. The actual trial moments, residual bounds and signed margins on this specimen remain to be supplied.

## End expansion and correction

Let \(y=x/r^2\) and \(\theta=x/r\). In the two spherical normal directions, \(g\) has radial eigenvalue one and angular eigenvalue \(\operatorname{sinc}^2(\sqrt{y_3^2+y_4^2})\). The angular vector \(v=(0,0,-\theta_4,\theta_3)\) is orthogonal to \(\theta\). Inversion therefore fixes that eigendirection under its radial reflection. On \(r\ge16\) the other three eigenvalues of \(h\) are one, and expanding the fourth gives \(h=I-v\otimes v/(3r^2)+O_\infty(r^{-4})\). This formula continues across \(v=0\) because \((\operatorname{sinc}^2 s-1)/s^2\) is smooth and even. The \(x\)-chart reverses the physical orientation. Thus the marked anti-self-dual coefficient in the oriented normal chart becomes a constant physically self-dual form \(\beta\) in the flat inverted chart. [E07, §4](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#4-marked-chart-and-compact-cover) · [A1, §1](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#1-statement-and-the-asymptotically-euclidean-end).

For a Euclidean perturbation \(H\), differentiating the inverse metric in both covariant slots and the volume density gives \(\dot *\beta=*_0[(\operatorname{tr}H)\beta/2-H^{[2]}\beta]\). For \(H=-v\otimes v/3\), the covariant-slot term is \(-v^\flat\wedge\iota_v\beta/3\). Since \(P^-=(1-*)/2\), the \(r^{-2}\) coefficient of \(P_h^-\beta\) is

\[
 q=*_0\left(\frac{|v|^2}{12}\beta-\frac16v^\flat\wedge\iota_v\beta\right).
\]

Differentiation of \(*^2=1\) puts \(q\) in the physical flat negative chirality. As a direct sign check, for the recorded \(u_1\) one obtains \(q=-|v|^2(dx^{12}+dx^{34})/(12\sqrt2)\), with spherical average \(1/2\) for \(|v|^2\). All components are restrictions of quadratic polynomials and split into a constant mean \(\bar q\) and degree two. With the nonnegative Laplacian on \(\mathbb R^4\), \(\Delta_0\log r=-2/r^2\) and \(\Delta_0(q-\bar q)=8(q-\bar q)/r^2\). Hence

\[
 B=(\bar q/\sqrt2)\log r-(\sqrt2/8)(q-\bar q),\qquad
 \Delta_0B=-\sqrt2\,r^{-2}q.
\]

The flat identity \(D_0D_0^*=\Delta_0\) gives \(P_0^-da=-q/r^2\) for \(a=D_0^*(0,B)=\sqrt2\,d_0^*B\). In particular \(a=O_\infty(r^{-1})\) and \(da=O_\infty(r^{-2})\). The difference \(P_h^--P_0^-=O_\infty(r^{-2})\) contributes only \(O_\infty(r^{-4})\) on \(da\). Cartan's formula gives \(d(\tfrac12\iota_{x\cdot\partial_x}\beta)=\beta\), so the \(r^{-2}\) terms cancel with the sign stated in B08.

## Global trials and exact error

Take any smooth global one-form \(A\) agreeing with \(\tfrac12\iota_{x\cdot\partial_x}\beta+a\) on a sufficiently far end. A cutoff extends it, and compactly supported smooth variations are arbitrary. Its residual \(P_h^-dA\) has order \(-4\) and lies in \(W^{k,2}_{-5/2}\) for each \(k\), since the differentiated weighted integrands decay as \(r^{-3}\,dr/r\) in A1's convention. A1 §2 gives the inverse at source weight \(-3/2\). Its rescaled annular estimate bounds the correction \(b\) in each differentiated pointwise norm by the contributions \(O(r^{-3/2})\) from its weighted norm and \(O(r^{-3})\) from the data. Thus \(d(A+b)=Lu\) by self-duality, closedness, matching leading coefficient and A1 uniqueness. This step uses the midpoint isomorphism already deduced in A1. The primary Fredholm theorem and nullspace stability are Lockhart–McOwen, Theorem 6.2 and Lemma 7.1, pp. 434–435. [A1, §§2–3](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md#2-weighted-invertibility) · [Primary journal scan](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf).

Since \(db=O_\infty(r^{-5/2})\), its energy is integrable and the integral of \(b\wedge db\) on a sphere of radius \(T\) is \(O(T^{-1})\). Stokes therefore gives \(\int_X db\wedge db=0\). The oriented four-dimensional splitting gives \(db\wedge db=(|P_h^+db|^2-|P_h^-db|^2)dV_h\), and the correction equation gives \(P_h^-db=-P_h^-dA\) and \(P_h^+db=Lu-P_h^+dA\). This proves equality of the two norms in B08 (1). For a tail estimate with \(|P_h^-dA|_h\le C r^{-4}\) on \(r\ge T\ge16\), the exact angular eigenvalue gives \(dV_h\le d^4x\). The squared tail is bounded by \(2\pi^2C^2\int_T^\infty r^{-5}dr=\pi^2C^2/(2T^4)\).

For the same admissible class take \(A_T=A+\chi_T b\) with \(\chi_T=1\) through \(T\) and zero beyond \(2T\). Its residual is the sum of \((1-\chi_T)P_h^-dA\) and \(P_h^-(d\chi_T\wedge b)\). The first tends to zero in \(L^2\), and the second has norm \(O(T^{-1/2})\) by its \(O(T^{-5/2})\) bound on an annulus of volume \(O(T^4)\). These approximants depend on the true correction. An actual enclosure uses an explicitly supplied trial and a verified residual bound.

## Signed projection on the two cap domains

The Cayley map from the oriented disk to \((\xi,b)\) is holomorphic, and \((\xi,b,n)\mapsto(\xi,bn)\) preserves disk-then-outward-sphere orientation. In these coordinates \(h=b^{-2}g_{\rm E}\). The middle-degree star and two-form energy are conformally invariant. Closedness and Euclidean self-duality therefore make \(f=\langle Lu,\gamma\rangle_{\rm E}\) harmonic for a single constant Euclidean unit self-dual \(\gamma\). The Euclidean shell distances from \(\partial D_1\) are bounded below by \(e^{-15/16}-e^{-1}\) on the inside and \(d=e^{-1}-e^{-17/16}\) on the outside, by projecting to \((\xi,|Y|)\) and subtracting the Euclidean profile radii and center separation. The inner gap is larger. Thus every radius-\(\ell\) kernel support is contained in the physical product shell for \(0<\ell<d\). [E07, §2](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md#2-cartesian-caps-and-signed-seams) · [E08 shell](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_SIGNED_COLLAR_MOMENTS.md).

For \(k_\ell=A_\ell(1-|z|^2/\ell^2)_+^2\), \(A_\ell=12/(\pi^2\ell^4)\), the substitution \(s=|z|^2/\ell^2\) gives the mass and squared norm from \(\int_0^1s(1-s)^2ds=1/12\) and \(\int_0^1s(1-s)^4ds=1/30\). Hence the mass is one and \(\|k_\ell\|_2^2=24/(5\pi^2\ell^4)\). The average of a squared coordinate on the unit \(S^3\) is \(1/4\). In the derivative integral this gives \(16A_\ell^2\ell^{-4}(2\pi^2/4)(\ell^6/2)\int_0^1s^2(1-s)^2ds=96/(5\pi^2\ell^6)\). The kernel is \(C^1\) and the latter norm bounds the difference between translates by their separation times \(c_1\), in \(L^2(\mathbb R^4)\).

First use the radial mean at any native seam point and replace the true field by \(Q=P_h^+dA\) there at a cost \(c_0E\). Then move the trial kernel to the nearest net point at cost \(\eta c_1 H\), using the trial scalar extended by zero off \(S\). This order yields B08 (2), and requires support in \(S\) only for the endpoint kernels. If the true seam minimum is \(m>0\), the certificate bracket is at least \(m-2c_0E-\eta c_1(\|Lu\|_{L^2(S)}+E)\). Fixing \(\ell\), the admissible sequence above and sufficiently fine finite nets make this positive. The converse is B08 (2). On the closed native cap the minimum principle preserves the scalar margin, and \(|Lu|_h=b^2|Lu|_{\rm E}\) with \(b\ge e^{-1}\) gives the factor \(e^{-2}\).

At the outer radius \(a=17/16\), two self-dual forms have Euclidean inner product twice the inner product of their tangential restrictions, since their normal contractions determine the tangential parts by the three-dimensional star. On the marked boundary the tangential two-form inner product in the induced metric is \(b^4\) times the Euclidean one. The same scalar is therefore \(2b^{-4}\langle j^*Lu,j^*\gamma\rangle_{h_\partial}\). A positive minimum on this boundary gives the physical factor \(e^{-2a}=e^{-17/8}\) by harmonicity on the inside and continuity at the interface. Here the exterior metric can change beyond the interface. The native centered-shell argument uses the product germ on both sides and its conclusion covers radius one. [E08 outer test](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_MARKED_RESULT.md).

The inequalities use the same fixed \(u\) from the pole to each tested point. Even a verified positive margin on one second-cap domain would leave the first cap, transitions and remaining compact pieces for that \(u\) before A2 can be applied.

## Input fingerprints

| Input | SHA-256 |
| --- | --- |
| [E20 request](../research-progress/handoffs/REQUEST_M2_E20_SIGNED_REPLAY_20261129.md) | `913b2f9508fc97c9daa2a95222dd5fa5707f84b2433e825e4cbae107bd6c910c` |
| [B08](../notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md) | `79989fb63cebb03f68d08acb4bb57b34c6199621227cca73e315ba62938e0e2a` |
| [A1](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md) | `db13563024da1a55899c724c3ba0034e9b98beda2549afa4a5cdfe455ec0accd` |
| [E07 atlas](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md) | `ea60a02278bd296ad8d7c31976b724ca4d7d94c18cc829eb168cd58cf4f82372` |
| [E08 shell](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_SIGNED_COLLAR_MOMENTS.md) | `46e7747882aab77f00eba960d853b561e0ba35eb3477a7d76fc4b96191e8b062` |
| [E08 marked result](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_MARKED_RESULT.md) | `02035ad11662e28bbe1f47bf2cf2710153c86b7d437c1d650af04cc02e89938d` |
