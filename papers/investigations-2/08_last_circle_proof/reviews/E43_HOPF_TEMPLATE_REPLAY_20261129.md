# LCP-E43 · Constant Hopf trials and the optimal collar cutoff

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Independent bounded reconstruction for the [E43 packet][request] (`6c00d1855011`), which specifies GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Working checkout `7d7a0b949290` with [E28][rim] (`90e1f7ed7a42`), [E35][collar] (`392437d2880d`), [E37][distance] (`41993fedcd86`), and the normalization of [E39][units] (`68c57e3da7da`). The input is a fixed oriented parametrized ball with an actual two-sided symplectic collar. The model comparison uses the original marked Gerig form and the whole first matching.

**Result.** The best constant Hopf mismatch is the radius of the smallest enclosing Euclidean ball of the moving restriction coefficients. The optimized uniform collar bound uses \(\inf C_\chi=\csc(w/c)\) for \(w<2\), and \(\inf C_\chi=1\) for \(w\ge 2\), where \(c=4/\pi\) and \(w\) is the two-sided half-width in the chosen product coordinate. On the centered normalized Gerig rim the entire constant family fails this uniform budget: its minimum mismatch exceeds \(2\sqrt2\lambda\), and the collar's least singular value is at most \(\sqrt2\).

## The finite Hopf trial

Use the given boundary identification by the unit round \(H=S^3\subset\mathbb R^4\) with its outward sphere orientation. In the Euclidean self-dual space choose a basis \(\Sigma_i\) orthonormal for half the usual two-form coefficient inner product, and write \(\Sigma_u=\sum u_i\Sigma_i\). Its Euclidean comass is \(|u|\). Along \(H\), put \(j_x(u)=\Sigma_u|_{T_xH}\) and \(\eta_u=\iota_x\Sigma_u|_{T_xH}\). Self-duality and the outward orientation give
\[
  \Sigma_u=x^\flat\wedge\eta_u+*_g\eta_u,
  \qquad j_x(u)=*_g\eta_u,
  \qquad |\eta_u|=|u| .
\]
Hence \(j_x\) is an isometry from \(\mathbb R^3\) to tangential two-forms with comass. With the ambient Euler field \(E\), take \(\ell_u=\tfrac12\iota_E\Sigma_u|_{TH}\). The Euler homogeneity gives \(d\ell_u=j_x(u)\), and \(\ell_u\wedge d\ell_u=(|u|^2/2)\,dV_g>0\) for \(u\ne0\).

Write \(\omega_H(x)=j_x(f(x))\). The mismatch is \(D(u)=\max_{x\in H}|f(x)-u|\). The compact image \(f(H)\) has a smallest enclosing Euclidean ball with center \(u_*\) and radius \(R_*\). Existence follows from continuity and coercivity of \(D\). The identity for squared distances to the midpoint of two candidate centers forces uniqueness. The center lies in the convex hull of its active farthest points: otherwise a strict separating vector moves it toward every active point, and compactness supplies a uniform gap outside a neighborhood of the active set, so a sufficiently short move decreases the radius. Conversely, a convex combination of active points with mean \(u_*\) certifies optimality, since the corresponding average squared distance to any \(u\) is \(R_*^2+|u-u_*|^2\). In three dimensions it suffices to use at most four active points in the convex combination, by removing affine dependencies. If \(u_*=0\), the infimum over contact trials is still \(R_*\) and is approached by nonzero centers. For a strict positive allowance one can use any sufficiently small nonzero center in this case.

Use a certified round \(\rho\)-net \(x_i\) of \(H\) and a Lipschitz constant \(L\) for \(f\). One valid choice is
\[
 L=\|\nabla\omega_H\|_\infty+\|\omega_H\|_\infty,
\]
with the covariant derivative measured on a unit direction and its value in comass. Indeed on the unit sphere \((\nabla_v\eta_u)(b)=\Sigma_u(v,b)\) for tangent \(v,b\), since the normal part of the ambient derivative of \(b\) is a multiple of \(x\). The round Hodge star is parallel, so \(\|\nabla_v j\|\le |v|\). Differentiating the coefficient map therefore yields the stated Lipschitz constant. If measured vectors \(\widetilde f_i\) have error at most \(e\) and their smallest enclosing radius is \(\widetilde R\), then
\[
 \max(0,\widetilde R-e)\le R_*\le \widetilde R+e+L\rho.
\]
The upper bound is realized as a verified bound for the finite center as a trial when that center is nonzero. If the center is zero, adding a nonzero shift of norm \(s\) costs at most \(s\). The same bound with the computed maximum of sampled distances works for any trial center. Interval error in a numerical finite optimization can be included in the one-sided bounds on \(\widetilde R\). Checking a trial used in the sufficient inequality requires only an upper bound for its radius and a certified lower bound on the collar singular value as in E37.

## Cost of the best smooth cutoff

Stay in the product metric \(dt^2+g\) on \([-w,w]\times H\), with \(w>0\) fixed. The E37 cost for a cutoff \(\chi\) equal to one near zero with support in \((-w,w)\) is
\[
 C_\chi=\max_t\sqrt{\chi^2+c^2(\chi')^2},\qquad c=4/\pi.
\]
Put \(M=C_\chi\), so \(M\ge1\). For any \(M'>M\), the phase \(\arcsin(\chi/M')\) has absolute derivative at most \(1/c\), by the defining cost inequality. On the positive half of the collar choose \(0<t_a<t_b<w\) with \(\chi(t_a)=1\) and \(\chi(t_b)=0\). Sending \(M'\) down to \(M\) yields \(c\arcsin(1/M)\le t_b-t_a <w\). This also treats sign changes or overshoots of the cutoff. Therefore the infimum is at least
\[
 C_*(w)=\begin{cases}
      \csc(w/c),&0<w<\pi c/2=2,\\
      1,&w\ge\pi c/2=2.
    \end{cases}
\]

Conversely, choose \(M\ge1\) with \(cA<w\), where \(A=\arcsin(1/M)\). Choose a smooth nonnegative speed \(b\) compactly supported in \((0,w)\), bounded by \(1/c\) and of integral \(A\). Such a speed follows by a cutoff supported in that open interval with integral sufficiently close to \(w\), then multiplying by a scalar. Set \(\theta(t)=\int_t^w b(s)\,ds\) and \(\chi(t)=M\sin\theta(t)\) for \(0\le t\le w\), with even extension. Both endpoint plateaus are smooth. The defining expression for its cost is at most \(M^2\), since \(c|\theta'|\le1\). This proves the infimum and shows that it is attained for \(w>2\). For \(w\le2\) the two plateaus force the displayed strict width bound and exclude attainment at the infimum.

Let \(m_*\) be the minimum least singular value of the contraction map of the actual collar form in this same metric. The strict sufficient fit inequality optimized over cutoffs is
\[
  R_* C_*(w)<m_* .
\]
If it holds, choose a nonzero center and then a smooth cutoff within the available strict margin. E37 gives the actual outward-positive contact boundary for the original symplectic collar. A fixed trial and a finite certified fit bound can be used in place of the infimum. A universal application requires construction of a suitable fit on each smooth type.

## The marked Gerig critical rim

In the scaled \((Z,W)\) coordinates of E28, divide by the physical pullback factor \(\kappa\epsilon^2\) and fix \(\lambda=R_G/\sqrt\epsilon\ge100\). Gerig's Example 1.7 identifies the birth polynomial and matching beyond the critical radius. At \(Q=|Z|^2+|W|^2=2\), the matching term and its first cutoff derivative vanish, as in E28. The ambient form there is
\[
 (-1+|Z|^2-|W|^2)\sigma+
 \operatorname{Re}\bigl(i(\lambda W-\bar Z\bar W)dZ\wedge dW\bigr),
 \qquad \sigma=d\operatorname{Re}Z\wedge d\operatorname{Im}Z+
                  d\operatorname{Re}W\wedge d\operatorname{Im}W .
\]
The common unit-domain parametrization is \((Z,W)=\sqrt2\,x\). Its differential contributes a factor two on tangent pairs. Use \(\sigma,\operatorname{Re}(i\,dZ\wedge dW),\operatorname{Re}(dZ\wedge dW)\) as the constant self-dual basis, where the third coefficient has sign opposite the imaginary part of \(\lambda W-\bar Z\bar W\). At the two points \((0,\pm\sqrt2)\) the round-frame coefficient vectors are \((-6,\pm 2\sqrt2\lambda,0)\). This gives the direct lower bound \(R_*\ge2\sqrt2\lambda\). [Gerig, arXiv v3, Example 1.7, p. 3][gerig] · [Matching and normalization][rim]

The exact fit on this rim can also be computed. For \(r=|Z|\in[0,\sqrt2]\), the first coefficient is \(4r^2-6\). The largest mixed coefficient norm at this \(r\) is \(B(r)=2(\lambda+r)\sqrt{2-r^2}\), attained by phase alignment. The transformation \((Z,W)\mapsto(e^{-2i\theta}Z,e^{i\theta}W)\) rotates the mixed coefficient and preserves the first coefficient, so an entire mixed coefficient circle of radius \(B(r)\) occurs at each \(r\). Its maximum is at
\[
 r_*=(\sqrt{\lambda^2+16}-\lambda)/4,\qquad 2-2r_*^2-\lambda r_*=0.
\]
The mixed circle at \(r_*\) gives the lower bound \(B(r_*)\). The squared distance to the proposed center \((4r_*^2-6,0,0)\) at each \(r\) is at most
\[
 P(r)=16(r^2-r_*^2)^2+4(\lambda+r)^2(2-r^2).
\]
Here \(P'(r_*)=0\) and \(P''(r)=16-8\lambda^2-48\lambda r+144r^2-64r_*^2<0\) throughout the interval for \(\lambda\ge100\). This center thus contains the entire coefficient image in radius \(B(r_*)\), and is nonzero. It proves \(R_*=B(r_*)>2\sqrt2\lambda\).

For the concrete collar take \((t,x)\mapsto(\sqrt2+t)x\), with \(t\) increasing outward and a half-width for which the genuine matching is symplectic on the collar. At \(t=0\), \(x=(1,0)\) in complex coordinates, the normalized form is \(\sigma\). In the product orthonormal coframe \(dt,e^2,e^3,e^4\) aligned with angular \(Z\) and the two real \(W\) directions, its pullback is \(\sqrt2\,dt\wedge e^2+2e^3\wedge e^4\). The two singular values counted once per skew block are \(\sqrt2\) and \(2\), so \(m_*\le\sqrt2\) for every admissible width in this coordinate. The antipodal lower bound already defeats the uniform E37 sufficient inequality for every constant center and every cutoff, since \(C_\chi\ge1\). The same actual Gerig form has positive boundaries at nearby outward levels by the matched calculation in E28. This comparison tests the constant Hopf fit with the specified uniform budget on the fixed rim.

[request]: ../research-progress/handoffs/REQUEST_E43_E44_ENTRY_TRIALS_20261129.md
[rim]: ../notes/E28_CRITICAL_PRIMITIVE_20261129.md
[units]: ../notes/E39_SHARP_DISTANCE_20261129.md
[collar]: E35_COLLAR_REALIZATION_20261129.md
[distance]: E37_AVERAGED_PRIMITIVE_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
