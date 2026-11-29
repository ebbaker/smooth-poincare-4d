# M2-E22 · Replay of the first-column tail and separated trial

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with OpenAI Codex assistance. Non-author reader, serving variant and reasoning effort unavailable. Base `7088ed5` with the working inputs below. [Frozen E22 request](../research-progress/handoffs/REQUEST_M2_E22_FIRST_COLUMN_20261129.md)

**Verdict.** The physical first-column residual bound \(7r^{-4}/100\) holds on \(r\ge16\) where the primitive is the corrected end primitive. The stated squared-tail allowance \(\pi^2/(200T^4)\) follows for every such truncation \(T\ge16\). The signed estimator has a nonpositive bracket for a separated trial satisfying the stated support conditions. These bounds leave the compact residual, actual shell moments and zero-freeness of the first column open.

| Inspected input | SHA-256 |
| --- | --- |
| [First-column calculation](../notes/B08_FIRST_COLUMN_TAIL_20261129.md) | `93d9960ab434dc306bf2af97f3462353c065529bc4cf9216daac1a35364344c7` |
| [B04 metric and pole frame](../../investigations-2/01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) | `d87dc4f71886074e2087db3b24343890fca51e32e6124446e885ff841945e666` |
| [B08 signed estimator](../notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md) | `79989fb63cebb03f68d08acb4bb57b34c6199621227cca73e315ba62938e0e2a` |

## Hodge star and the correction

In the marked product-normal chart, write \(y=x/r^2\), \(r=|x|\), \(\theta=x/r\) and \(w=y_3^2+y_4^2=p/r^2\) for \(p=\theta_3^2+\theta_4^2\). The sphere angular direction is perpendicular to \(\theta\), so the reflection in the derivative of inversion fixes that axis. The end rescaling cancels the radial power in the pulled-back metric. On tangent vectors, the resulting metric has eigenvalue \(\sigma^2\) along that axis and eigenvalue one on its Euclidean orthogonal complement, with \(\sigma=\operatorname{sinc}\sqrt w\). At \(w=0\) the metric is Euclidean by continuity. Using the reflected physical orientation and rotating within the 34-plane gives
\[
 *_h dx^{12}=-\sigma dx^{34},\qquad *_h dx^{34}=-\sigma^{-1}dx^{12}.
\]
Thus \(\beta=(dx^{12}-dx^{34})/\sqrt2\), the first leading coefficient in the inverted chart, is physically flat self-dual. With \(C=(dx^{12}+dx^{34})/\sqrt2\), the exact projection and its leading term are
\[
 P_h^-\beta=\frac{(1-\sigma^{-1})dx^{12}+(\sigma-1)dx^{34}}{2\sqrt2},
 \qquad r^{-2}q=-\frac{w}{12}C.
\]

Let \(P\) be Euclidean projection onto the 34-plane and \(v=(P-pI)\theta\). Since \(\nabla p=2v/r\), differentiating gives
\[
 r^2\nabla^2p=2(P-pI)-4(v\otimes\theta+\theta\otimes v).
\]
The bounds \(\|P-pI\|\le1\) and \(|v|^2=p(1-p)\le1/4\) give \(\|\nabla^2p\|\le6/r^2\). The eigenvalues of \(r^2\nabla^2\log r\) are \(-1,1,1,1\). For
\[
 f=-\frac{\log r}{24\sqrt2}+\frac{\sqrt2}{96}(p-1/2),
 \qquad a=\sqrt2\,d_0^*(fC),
\]
these give \(\|\nabla^2 f\|\le(6\sqrt2 r^2)^{-1}\). With \(H=\nabla^2 f\), the flat codifferential gives \(da=-\sqrt2 H^{[2]}C\). The two-slot action has norm at most \(2\|H\|\), hence \(|da|_{\rm E}\le1/(3r^2)\). In an orthonormal eigenbasis of \(H\), the two eigenvalues of the slot action on complementary wedge monomials sum to \(\operatorname{tr}H\). Since \(C\) is physically flat anti-self-dual, \(P_0^-da=(\Delta_0 f)C/\sqrt2\) with the nonnegative Laplacian. On the punctured flat end, \(\Delta_0\log r=-2/r^2\) and \(\Delta_0(p-1/2)=8(p-1/2)/r^2\). This gives \(P_0^-da=wC/12=-r^{-2}q\).

## Residual and squared tail

For \(0\le w\le1\), the alternating sine series gives \(\sigma=1-w/6+\epsilon\) with \(0\le\epsilon\le w^2/120\) and \(\sigma\ge5/6\). Put \(\delta=1-\sigma\). The identity \(\sigma^{-1}-1-w/6=\delta^2/\sigma-\epsilon\) bounds its absolute value by \((1/120+1/(36\sigma))w^2\le w^2/20\). Both coordinate errors in the projection are thereby bounded by \(w^2/20\) before the factor \(1/(2\sqrt2)\). Hence \(|P_h^-\beta+w C/12|_{\rm E}\le w^2/40\).

The two star multipliers relative to the flat physical star are \(\sigma^{-1}\) for a component containing the short tangent axis and \(\sigma\) for a complementary component. They follow from the volume multiplier \(\sigma\) and the inverse metric multiplier \(\sigma^{-2}\) in the short direction. It follows that
\[
 \|P_h^--P_0^-\|_{{\rm E}\to{\rm E}}\le(\sigma^{-1}-1)/2\le w/10,
 \qquad |b|_h\le\sigma^{-1}|b|_{\rm E}
\]
for a two-form \(b\). Applying \(d\lambda_{u_1}=\beta\), the flat cancellation and \(w\le r^{-2}\), the physical residual is bounded by
\[
 |P_h^-d(\lambda_{u_1}+a)|_h
 \le\tfrac65(\tfrac1{40}+\tfrac1{30})r^{-4}
 =\tfrac7{100}r^{-4}.
\]
The volume density in inverted coordinates is \(\sigma\le1\). Using the relaxed constant \(1/10\), integration in four dimensions costs at most \(2\pi^2(1/10)^2\int_T^\infty r^{-5}\,dr=\pi^2/(200T^4)\) in squared norm.

## Separated support

For \(A=A_e+A_c\) with the stipulated corrected exterior end, disjoint supports of the two negative-chiral defects give
\[
 E^2=\|P_h^-dA_e\|_2^2+\|P_h^-dA_c\|_2^2.
\]
Equivalently, orthogonality of those defects in \(L^2\) suffices. Compact support of \(A_c\) gives \(\int dA_c\wedge dA_c=0\) by Stokes. Hence \(\|P_h^+dA_c\|_2=\|P_h^-dA_c\|_2\le E\). On the open shell \(A_e=0\), so \(Q=P_h^+dA_c\) there. The unit pointwise test form, the conformal invariance of two-form energy in four dimensions and Cauchy–Schwarz give \(|t_j|\le c_0E\) at each center. The remaining term \(\eta c_1H\) in the estimator is nonnegative. Exact quadrature for any trial satisfying these support conditions therefore cannot yield a strictly positive bracket. The conclusion concerns the estimator for these trials. The true signed field on the native cap still requires an enclosure.
