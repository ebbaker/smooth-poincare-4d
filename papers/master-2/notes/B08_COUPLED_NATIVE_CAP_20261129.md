# A coupled first-column trial and an obstruction from its exterior trace

29 November 2026, America/New_York. Prepared for Edward B. Baker III by OpenAI Codex. Selected lead retained, exact serving variant and effort unavailable. Base 7088ed5 with the working [01 atlas](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E07_MARKED_ATLAS.md), [signed comparison](B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md), [first-column correction](B08_FIRST_COLUMN_TAIL_20261129.md) and [frozen trial](../research-progress/handoffs/REQUEST_M2_COUPLED_JOIN_20261129.md). All fields refer to the original oriented smooth punctured minus boundary with its given conformally blown-up Riemannian metric \(h\). The pole coefficient throughout is \(u_1\).

## Matching the incoming field

Write \(\rho=|q|\) for the planar radius, \(\phi\) for colatitude, \(z=1-\cos\phi\), and \(D=\rho^2+2z\). On the retained sphere face use the chordal approximation to the inverted linear primitive
\[
 B=\frac{\chi(\rho)}{2\sqrt2 D^2}
    (X\,dY-Y\,dX-N_1\,dN_2+N_2\,dN_1),\qquad \chi=1-S(8\rho-1).
\]
Here \(S\) is the normalized smooth step in the freeze. The denominator is the fourth power of the ambient distance from the marked pole. This extends the first-column dipole into the region of the two attaching tubes. The planar cutoff is constant near the axis and vanishes before the rounded faces. In the inverted polar annulus \(16\le r\le32\), mix \(B\) with \(\lambda_{u_1}+a\) using \(S((r-16)/16)\). Beyond 32 use this corrected primitive. Its signs and logarithmic correction are those of the marked first column.

On the first cap and band use zero through \(s=1/8\), then join to \(B\) on \(1/8<s<3/16\). Write \(C=F^*(\iota_Z\gamma/2)\) in the second cap Cayley coordinates \(Z=(\xi,bn)\), with \(\gamma=(dZ^0\wedge dZ^1+dZ^2\wedge dZ^3)/\sqrt2\). Take \(A=C\) through \(s=1/16\) and \(A=(1-S(16s-1))C+S(16s-1)\Phi_2^*B\) until \(s=1/8\). Elsewhere \(A=B\). The step is flat at both endpoints. At the slot joint \(t=0,\ n=e_3\) the curve and its derivative vanish, \(B(\partial_\theta)=-\sin^2\phi/(2\sqrt2 D^2)\), and \(C(\partial_{n_2})=-b^2/(2\sqrt2)\) in the Cayley coordinates there. Both fields enter the same overlap. The regular-region calculation uses the actual interpolated metric in this band. [Compact-region bounds](E23_COUPLED_COMPACT_20261129.md) · [Pole blend and tail](E24_COUPLED_END_20261129.md)

## Signed samples and the residual

Set \(Q=P_h^+dA,\ E=\|P_h^-dA\|_2\). The identity \(\|Lu_1-Q\|_2=E\) concerns the global solution. On the whole native shell \(S_0=D_{17/16}\setminus\overline{D}_{15/16}\), \(Q\) is exactly the pullback of \(\gamma\). Its signed trial moments are therefore \(t_j=1\) for every center, including either side of the seam chart joins. Put
\[
 V(s)=4\pi^2\sinh^2s\,(\cosh^2s+\tfrac14\sinh^2s),\quad
 H^2=V(17/16)-V(15/16).
\]
Integrating \(4\pi b^2\,d\xi\,db\) over the profile disk of center \((0,\cosh s)\) and radius \(\sinh s\) gives \(V\). It is Euclidean four-volume in the flattened chart; conformal invariance identifies \(H^2\) with the physical shell energy. Use \(\ell=1/50<e^{-1}-e^{-17/16}\), and the [01 angular grid](../../investigations-2/01_chiral_transfer_and_pole_forms/notes/E08_SIGNED_COLLAR_MOMENTS.md) with \(2\cdot10^{11}\) equal intervals per angle. Its covering radius is bounded by \(\eta_0=\pi(\sinh1+3e/2)/(2\cdot10^{11})<10^{-10}\). The analytic evaluation of the moments applies to the entire grid without enumerating its vertices. The sufficient bracket is
\[
 b_A=1-c_0 E-\eta_0 c_1H,\qquad
 c_0={\sqrt{24/5}\over\pi\ell^2},\quad c_1={\sqrt{96/5}\over\pi\ell^3}.
\]
Here \(H\approx8.976,\ c_0\approx1743.455\), and the grid allowance is about \(0.0001292\) (less than \(0.00016\) even with \(\eta=10^{-10}\)).

The squared residual splits over the regular compact region, the compact pole blend, and the end \(r\ge32\). An upper enclosure for the first is \(2\cdot10^{18}\). The compact blend costs less than \(31/500\). E24 uses the corrected tail pointwise constant \(7/100\) to bound the remaining integral by \(49\pi^2/(20000\cdot32^4)<2.31\cdot10^{-8}\), improving the original \(\pi^2/(200\cdot32^4)\) allowance. All three enter the square root before multiplying by \(c_0\). These estimates give, conservatively, \(b_A>-2.47\cdot10^{12}\). The mixed compact band dominates this lower enclosure. The following lower bound on the *actual* residual decides the sign of the bracket even under exact integration.

## How much energy can the exterior trace support?

Let \(U\) be the second cap with its signed collar through \(s=1/8\). Its positive outward boundary agrees with the boundary orientation of the restored solid cradle \(W=\Phi_2(S^1\times B^3_{9/8})\) in the undeleted sphere face. Both orientations are \(dt\wedge dA_n\). The trace from outside \(U\) is \(B\) on this same boundary. Write \(\mathcal H=\int_{\partial U}B\wedge dB\). For any smooth interior extension with this tangential trace, Stokes gives
\[
 \|P_h^+dA\|_{L^2(U)}^2-\|P_h^-dA\|_{L^2(U)}^2
 =\mathcal H=\int_W dB\wedge dB,\qquad |\mathcal H|<3.
\]
For example, \(D>2\) on \(W\); on the support \(\rho\le1/4\) the numerator one-form has norm \(<5/4\), its derivative \(<3\) and \(|d\chi|<64\). The product rule gives \(|dB|<11\) for the ambient product metric. In \((t,w)\) its cradle volume is at most \((8\pi^2/3)(9/128)^3<1/100\), using the triangular coordinate Jacobian and \(\sin\phi\le1\). Thus the absolute integral is less than \(121/100\); the weaker bound 3 suffices. These bounds use the smooth extension into the restored cradle solely to evaluate its boundary integral. [Orientation and independent flux calculation](../reviews/E25_CAP_FLUX_20261129.md)

In the coupled trial the cap already carries energy \(V(17/16)\) on \(D_{17/16}\), about \(194.079\). Consequently
\[
 E^2\ge V(17/16)-3,\qquad
 b_A\le 1-c_0\sqrt{V(17/16)-3}-\eta_0c_1H <0.
\]
In particular exact quadrature or a better estimate for the pole tail cannot make this trial certify the native cap.

## Allowing arbitrary changes inside the outer trace

There is a stronger obstruction throughout the allowed range of kernel radii. It allows every smooth trial on \(U\), even one that changes every signed moment. Retain the outer tangential data \(B\) up to exact gauge and keep \(dA=dB\) on the single exterior patch
\[
 J=\{3/32\le\rho\le1/8,\quad 1/12\le\phi\le1/8\}
\]
with both angles unrestricted. The patch avoids both tubes and the pole blend. In the original product metric, with unit planar and sphere area forms \(e_q,e_S\), the coefficient of \(dB\) along \((e_q-e_S)/\sqrt2\) is
\[
 -\frac{z\rho^2}{2D^3}.
\]
Indeed the diagonal coefficients before projection are \((1-2\rho^2/D)/(\sqrt2 D^2)\) and \((-\cos\phi+2\sin^2\phi/D)/(\sqrt2 D^2)\). On \(J\), \(z>1/300,\ D<1/32\) apart from possible endpoint equality in the coarse estimate, and \(\rho^2\ge9/1024\), so the magnitude is at least \(0.48\). The volume is \(\pi(7/1024)2\pi\int_{1/12}^{1/8}\sin\phi\,d\phi>0.00049\) using \(\sin\phi\ge0.9\phi\). Conformal invariance gives \(E^2>10^{-4}\). The originally specified patch at \(\phi\in[1/4,1/3]\) gives a second, weaker positive floor. [Exterior checks](../reviews/E25_CAP_FLUX_20261129.md)

Now take seven profile angles \(k\pi/12,\ 3\le k\le9\) in \((\xi,b)=(\sinh1\cos t,\cosh1+\sinh1\sin t)\). Each sphere \(S^2(b)\) has radius \(b>2\). A maximal \(1/20\)-separated set on it has at least 6,400 points: spherical caps of chord radius \(1/20\), each of area \(\pi/400\), cover total area \(4\pi b^2\). Across slices the distance is at least \(2\sinh1\sin(\pi/24)>1/5\). Moving each point to its nearest grid center leaves all 44,800 chosen balls of radius \(1/50\) disjoint in the native shell.

For any unit flat test form, a positive bracket would require \(t_j>c_0E\) on every ball. The kernel norm is \(c_0\), so each ball would contain strictly more than \(E^2\) of \(Q\)-energy. Stokes on \(U\) would then require
\[
 \mathcal H>(44{,}800-1)E^2>4.4799.
\]
This contradicts the measured upper bound on \(\mathcal H\). The conclusion is a failure of this sufficient certificate for **every trial retaining both pieces of exterior data**, for the specified radius and net, on this \(u_1\). A gauge change of the trace preserves \(\mathcal H\) by boundary Stokes. The argument also gives a necessary inequality \(\mathcal H>(m-1)E^2\) for any candidate with \(m\) disjoint sample balls. It gives a direct way to screen other exterior approximations before fitting their interiors. [Independent replay](../reviews/E26_COUPLED_REPLAY_20261129.md)

### Every admissible radius and finite net

Write \(t_\ell(z)=\int_{S_0} k_\ell(Z-z)\langle Q,\gamma\rangle_{\rm E}\,d^4Z\) for the trial moment at an arbitrary seam center. For **each** \(0<\ell<d=e^{-1}(1-e^{-1/16})\), **each** finite seam net with verified covering radius \(\eta\), and **each** constant Euclidean unit self-dual \(\gamma\), a positive charged bracket implies \(t_\ell(z)>c_0(\ell)E\) everywhere on the seam. Indeed, for a nearest sample \(z_j\), Cauchy–Schwarz and translation of the kernel in \(L^2(\mathbb R^4)\) give
\[
 |t_\ell(z)-t_\ell(z_j)|\le |z-z_j|\,c_1(\ell)H\le\eta c_1(\ell)H.
\]
The physical shell contains both endpoint balls. Only the translated kernel norm uses all of flat space. Now use the original packed points *as centers*. Since \(d<1/(16e)<1/40\), every pair of their balls is disjoint for every admissible \(\ell\). No shift to a nearby net vertex is needed. The energy required on each ball is again strictly greater than \(E^2\), so the same Stokes contradiction follows. Thus **changing the smoothing radius or resampling the seam cannot rescue this signed estimator for any trial that retains the trace and exterior patch**. The explicit moment and budget calculations above used \(\ell=1/50\); this extension follows from their method's kernel bounds for the full interval. [Independent radius and net check](../reviews/E27_ALL_RADII_REPLAY_20261129.md)

**Implication for B08.** The true signed trace on the native cap remains undecided. A further trial can change the incoming trace, reduce the residual on the exterior patch, or do both. Its full residual and signed moments still need enclosure. A positive margin would cover only the original second cap. The adjoining strip, first cap, both bands, residual exterior and marked-end overlap still require positive physical norm for the same \(u_1\) across the 223-piece cover.
