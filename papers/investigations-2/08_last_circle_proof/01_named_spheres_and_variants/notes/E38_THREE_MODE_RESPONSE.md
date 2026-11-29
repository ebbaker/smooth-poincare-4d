# NSV-E38 · Independent amplitudes and an exact vanishing coupling

29 November 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded packet designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. Working base 7d7a0b949290 plus E31 and E33 below. This is a producer result, pending non-author replay, for the original oriented smooth Riemannian background restored at \(3/16\), original pole \(p\), original residue \(u_1\), and period-one longitude. [Frozen request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [Masks and integration](E33_CONNECTED_GRAM.md) · [Pole pairing and cradle response](E31_SOURCE_AND_RESPONSE.md)

## Gram entries

Use the actual smoothed masks of E33. With \(A=PQ,\ B=P,\ C=VQ,\ L=\log(1+x)\), define the northern, bridge and southern scalar modes \(f_N=A\alpha,\ f_B=C\gamma,\ f_S=A\beta+B\beta L\). Here \(B=P\) denotes a planar scalar and the subscript \(B\) denotes the bridge mode. Put \(\sigma_i=f_i\omega_-\) with the E33 extension by zero. The compact energy Gram is \(G_{ij}=\langle\Delta\sigma_i,\Delta\sigma_j\rangle\). The source vector is \((\pi^2/2,0,0)\) by E31, because \(f_N=Q\) across the B11 source and the other two modes vanish on a neighborhood of that support.

The north and south Laplacians have disjoint support in \(x\). For the south–bridge pairing, \(P=1\) on a neighborhood of the planar support of \(C\), so
\[
 \langle\Delta_p A,\Delta_p C\rangle=(-1)\int \Delta_p C=0,\quad
 \langle\Delta_p B,\Delta_p C\rangle=0,\quad
 \langle\nabla B,\nabla C\rangle=0.
\]
The support of \(\beta'\) and its Laplacian is contained in the union of \([-4/5,-3/5]\) and \([-2/5,2/5]\), whereas the derivatives of \(\gamma\) lie in \([-3/5,-2/5]\) and \([3/5,3/4]\). This makes the spherical gradient and Laplacian pairings of \(\beta,\gamma\) zero. On the southern transition of \(\gamma\), \(\beta=1\) and \(\Delta_s(\beta L)=1\). On the northern transition, \(\beta L=0\). Thus \(\langle\Delta_s(\beta L),\Delta_s\gamma\rangle=2\pi\int_{-3/5}^{-2/5}\Delta_s\gamma\,dx=0\), since \(\gamma'\) vanishes at both endpoints. These identities prove \(G_{BS}=0\) exactly in the smooth problem.

The six entries, evaluated by the E33 separated formulas on the full product, are enclosed as follows. [Exact-rational evaluator](../numerics/e38_three_mode_response.py)

| Entry | Lower endpoint | Upper endpoint |
| --- | ---: | ---: |
| \(NN\) | \(774718.00911962\) | \(774718.00911963\) |
| \(NB\) | \(-0.63425617\) | \(-0.63425616\) |
| \(NS\) | \(0\) | \(0\) |
| \(BB\) | \(10418.01856280\) | \(10418.01856281\) |
| \(BS\) | \(0\) | \(0\) |
| \(SS\) | \(1343815.47739004\) | \(1343815.47739103\) |

For the entry bounds the degree-150 log approximation changes only the southern Laplacian by at most the E33 error \(26(20399e_0+26e_1+e_2)\). The E33 smoothing estimates on the separated terms bound the additional error for each mode by \(2\cdot10^{13}\eta\). This allows two terms for the southern mode, and at most one in each other mode. The evaluator verifies each polynomial-model Laplacian norm is below \(2000\), so if \(d_i,d_j\) are the stated norm errors the pairing error is bounded by \(2000(d_i+d_j)+d_i d_j\). The polynomial approximation to the log can introduce a small nonzero \(BS\) pairing. The proof above supplies its exact smooth value.

## Optimization and true flux

Write \(a=G_{NN},\,c=G_{NB},\,d=G_{BB},\,e=G_{BS},\,f=G_{SS}\), \(\tilde d=d-e^2/f\), and \(\tilde a=a-c^2/\tilde d\). The intervals ensure \(f,\tilde d,\tilde a>0\), proving strict positive definiteness. With \(b=\pi^2/2\), the optimum coefficients are
\[
 z_N=b/\tilde a,\qquad z_B=-cz_N/\tilde d,\qquad z_S=-ez_B/f .
\]
The respective intervals are \((6.369804422642023,6.369804422642106)\cdot10^{-6}\), \((3.877980893102031,3.877980954247992)\cdot10^{-10}\), and the singleton \(0\). In the squared residual \(\|R-\sum_i z_i\Delta\sigma_i\|^2\), the gain is
\[
 0.00003143372488189308\ \le b z_N\le\
 0.00003143372488189350 .
\]
Deleting the bridge gives \((z_N,z_S)=(b/a,0)\). Its gain lies in \([0.00003143372488032634,0.00003143372488032676]\). The bridge increases the gain by at least \(1.566738287\cdot10^{-15}\), from the formula \(b^2c^2/(a\tilde a\tilde d)\). The south still has zero amplitude.

For the compact correction use \(A_z=A^0-2\sum_i z_i d^*\sigma_i\). In the compact chart near \(p\) only the north contributes, with \(-2d^*\sigma_N=(X\,dY-Y\,dX)/\sqrt2\). To retain the exact end, multiply the added primitive by \(h_\eta((\rho-t)/t)\) for \(t=2^{-80}\). The transition leaves the trace on the cradle fixed. There \(|d\rho|=1\), \(|h_\eta'|\le3\), \(|-2d^*\sigma_N|\le\rho\), and its derivative has norm \(\sqrt2\). The change in ASD norm is at most \(80|z_N|t^2\), using \(8|z_N|\) as a pointwise derivative bound and \(\sqrt{\operatorname{Vol}(B_{2t})}<10t^2\). Its squared norm cost is at most \(10(80|z_N|t^2)+(80|z_N|t^2)^2\), since the uncut residual norm is below \(5\).

On \(W\), the B11 seed and the north and bridge corrections vanish, while the south unit curvature would be \(2\omega_+\) by E31. Since \(z_S=0\), both the optimized center flux and its outward boundary helicity are exactly zero. The positive-chiral error identity from B10 bounds the true restored flux by
\[
 \sqrt F\le \|P^+dA_z\|_{L^2(W)}+\|P^-dA_z\|_Y .
\]
The B11 seed bound \(21.886\), the positive Galerkin gain, and the exact-end cost then give \(F<21.88596856627511811\). This is an upper bound on the one restored field with the prescribed pole. The finite minimizer gives a zero trace center for both the three-mode fit and its bridge-deleted control.
