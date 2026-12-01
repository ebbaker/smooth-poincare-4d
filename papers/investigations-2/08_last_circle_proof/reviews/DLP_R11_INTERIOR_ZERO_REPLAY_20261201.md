# DLP-E17 · Independent replay of the interior-zero barrier

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E check. Actual serving variant and effort unavailable. Repository base `6945e9e9c890`. Frozen working-tree inputs were the [B11 request](../research-progress/handoffs/DLP_R11_INTERIOR_ZERO_REQUEST_20261201.md) (`e0aa9578a86b`), the [B09 marking and boundary coefficients](../research-progress/handoffs/DLP_R09_BOUNDARY_REQUEST_20261201.md) (`e9aabd43764e`), the [B10 quaternionic normalization](../research-progress/handoffs/DLP_R10_MARKED_MOMENTS_REQUEST_20261201.md) (`90de8c602bc6`) and the [round boundary conventions](../notes/DLP_HEIGHTS_AND_BOUNDARY_HODGE_20261201.md) (`1529f8a8f6f9`). The boundary algebra and maximum-principle calculation below were reconstructed from these inputs.

## Outward star and coefficient norm

Let \(F:D^4\to V\) be a smooth orientation-preserving parametrization of the actual closed ball, and let \(j:S^3\hookrightarrow D^4\) be inclusion. All stars, norms and derivatives on the parameter domain are Euclidean, with the unit sphere given its outward boundary orientation and round metric. Suppose the smooth form \(\tau=F^*\Omega\) vanishes at \(x_0\in\operatorname{int}D^4\). Write
\[
\tau=\tau_++\tau_-,\qquad
\tau_+=\sum_i f_i\sigma_i,\qquad
\tau_-=\sum_i g_i\bar\sigma_i .
\]
The constant bases have \(\langle\sigma_i,\sigma_j\rangle=\langle\bar\sigma_i,\bar\sigma_j\rangle=2\delta_{ij}\).

At a boundary point \(x\), put \(\nu=x\). For a two-form \(\xi=\nu^\flat\wedge u+v\) with \(u,v\) tangential, \(u=\iota_\nu\xi\) and \(v=j^*\xi\). The identity \(dV_4=\nu^\flat\wedge dV_3\) gives
\[
*_4\left(\nu^\flat\wedge u+v\right)=*_3u+\nu^\flat\wedge *_3v .
\]
Consequently \(*_3j^*\xi=\iota_\nu\xi\) on \(\Lambda^+\), and \(*_3j^*\xi=-\iota_\nu\xi\) on \(\Lambda^-\). On each summand separately \(|\xi|^2=2|\iota_\nu\xi|^2\), since its normal and tangential parts have equal norms. The three one-forms \(H_i=\iota_\nu\sigma_i\) form the round orthonormal positive Hopf coframe, and \(A_i=-\iota_\nu\bar\sigma_i\) form another round orthonormal coframe. For example \(\sigma_1=dx^1\wedge dx^2+dx^3\wedge dx^4\) gives \(H_1^\sharp=(iz,iw)\) in the standard complex coordinates.

Put \(\eta=j^*\tau\) and write \(*_3\eta=\sum_i G_iH_i\). Both coframes span all tangential one-forms and
\[
G(x)=f(x)+Q(x)g(x),\qquad
Q_{ij}(x)=\langle H_i,A_j\rangle,qquad Q(x)\in O(3).
\]
Thus \(|G-f|=|g|=|\tau_-|/\sqrt2\) on the sphere. The trace combines the two chiral parts with this exact cancellation allowance, and its three components are all represented. These are round coefficient norms.

## Signed scalar estimate

Let \(a>0\), let \(e\in\mathbb R^3\) be a unit vector, and suppose \(\|G-ae\|_{\infty,S^3}\le a/4\). For \(q=e\cdot f\) the coframe relation gives
\[
q=e\cdot G-e\cdot Qg\ \ge\ \tfrac34a-|g|\qquad\text{on }S^3 .
\]
Use \(\Delta_{\rm sc}=\sum_{j=1}^4\partial_j^2\) and put \(M=\|(\Delta_{\rm sc}q)_+\|_{\infty,D^4}\), where \(s_+=\max(s,0)\). The smooth function \(q+M(1-|x|^2)/8\) has scalar Laplacian \(\Delta_{\rm sc}q-M\le0\). Its boundary values are \(q\), so the minimum principle and \(q(x_0)=0\) give
\[
\boxed{\quad\tfrac34 a\ \le\ \|g\|_{\infty,S^3}
     + \frac{1-|x_0|^2}{8}\,\|(\Delta_{\rm sc}(e\cdot f))_+\|_{\infty,D^4}.\quad}
\]
The eight comes from \(\Delta_{\rm sc}|x|^2=8\). The scalar comparison is attained by \(q(x)=c(|x|^2-|x_0|^2)\) for \(c\ge0\).

The opposite Laplacian sign fails even for closed forms with exact Hopf trace. Set \(e=(1,0,0)\), \(R=\sum_j x^j\partial_j\), \(\alpha=\iota_R\sigma_1/2\) and \(\tau=d(|x|^2\alpha)\). Then \(d\alpha=\sigma_1\), \(\tau(0)=0\) and \(j^*\tau=j^*\sigma_1\), so \(G=e\) and \(a=1\) is admissible. For \(r=|x|>0\), \(\tau=r^2(\sigma_1+\nu^\flat\wedge\iota_\nu\sigma_1)\) with \(\nu=x/r\). The additional term in parentheses has self-dual projection \(\sigma_1/2\) and anti-self-dual norm \(1/\sqrt2\). Hence \(q=3r^2/2\), \(\|g\|_{\infty,S^3}=1/2\) and \(\Delta_{\rm sc}q=12\). Using the negative part of the scalar Laplacian would yield \(3/4\le1/2\).

## Closedness and the conformal case

For closed \(\tau\) in the parameter ball, put \(\delta=-*_4d*_4\) and \(\Delta_H=d\delta+\delta d=-\Delta_{\rm sc}\) on constant-frame coefficients. Since \(*_4\tau=\tau-2\tau_-\), closedness gives \(\delta\tau=2\delta\tau_-\) and \(-\Delta_{\rm sc}\tau=2d\delta\tau_-\). With \(\sigma_e=\sum_i e_i\sigma_i\), we have \(q=\langle\tau,\sigma_e\rangle/2\) and therefore
\[
\Delta_{\rm sc}q=-\langle d\delta\tau_-,\sigma_e\rangle,qquad
M\le\sqrt2\,\|(d\delta\tau_-)^+\|_{\infty,D^4}.
\]
This is control by a second-order operator on the flat anti-self-dual part. Its amplitude alone gives no such Laplacian bound from closedness. For instance the closed form \(2\varepsilon\sin(kx^1)\,dx^1\wedge dx^2\) has \(\|g\|_\infty\le\varepsilon\), while the positive part of \(\Delta_{\rm sc}f_1\) attains \(\varepsilon k^2\) for \(k>\pi/2\).

If \(g\equiv0\) throughout the ball, both terms on the right of the boxed estimate vanish. In this case \(q\) is harmonic and \(q|_{S^3}=e\cdot G\). For each unit \(e\), the value \(q(x_0)=0\) implies \(e\cdot G(y_e)\le0\) at some boundary point \(y_e\). There \(|G-ae|^2\ge a^2+|G|^2\), so every finite-scale fit has \(\|G-ae\|_{\infty,S^3}/a\ge1\) for \(a>0\). The inequality is strict for each such fit when \(G\) is nowhere zero, as when \(\Omega\) is symplectic in a neighborhood of the boundary.

If \(\Omega\) is self-dual for the ambient Riemannian metric \(h\) and \(F^*h=\lambda^2g_{\mathrm{Eucl}}\) for a smooth positive \(\lambda\) throughout \(D^4\), the two-form Hodge star is conformally invariant and \(g\equiv0\) in this oriented marking. An arbitrary oriented marking preserves self-duality relative to \(F^*h\). The barrier uses the flat star and flat Laplacian, whose anti-self-dual term may then be present. Vanishing of \(g\) on the boundary alone leaves the interior Laplacian term.

The exclusion concerns the uniform Hopf comparison in the specified marking of an already supplied ball. It imposes no action sign on all boundary primitives, and it supplies no enclosing-ball existence or smooth-type conclusion.
