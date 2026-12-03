# SP4-CRV-E06 r1 · Peripheral data of one Hopf trace

2 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The frozen request records gpt-6.2-sol/ultra for the helper and gpt-6.2-astra/ultra for the lead. Actual serving model, executed effort and service tier are unavailable. Activation base: `cf64966eb4d2a835fc98a1dacf6ff0387a61a717`. The [frozen request](../research-progress/handoffs/REQUEST_E06_PERIPHERAL.md) has SHA-256 `c40edd422b7bb7fb77fde169c39bb6198fc0983614a1385e0b6dfb9b1bbc156f`. Scope: one ordered zero-framed Hopf attachment in the smooth oriented category, and the boundary comparison conditional on a supplied oriented one-stabilization diffeomorphism.

## Incoming link and handle convention

Orient \(S^3\subset\mathbb C^2\) as the outward boundary of the complex-oriented ball. Use
\[
 (z_1,z_2)=(\cos t\,e^{ix},\ \sin t\,e^{iy}),\qquad
 0\le t\le\pi/2.
\]
The first component \(K_1\) is \(t=0\), oriented by \(+x\). The second \(K_2\) is \(t=\pi/2\), oriented by \(+y\). Remove the two open solid tori cut off at \(t=\epsilon\) and \(t=\pi/2-\epsilon\), for \(0<\epsilon<\pi/4\), leaving \(E=T^2\times[\epsilon,\pi/2-\epsilon]\). The orientation on \(E\) is \(-dt\wedge dx\wedge dy\) up to a positive factor. Denote the positive meridian by \(\mu\) and the oriented Seifert longitude by \(\lambda\). At each torus use the following labelled slopes.

| Component | \(\mu_i\) | \(\lambda_i\) |
| --- | --- | --- |
| \(K_1\) | \(+y\) | \(+x\) |
| \(K_2\) | \(+x\) | \(+y\) |

Near \(K_1\) the positive normal coordinate is \(z_2\), and near \(K_2\) it is \(z_1\). The longitude on each torus has zero winding in the phase of that normal coordinate. This phase measures linking with that component in its one-component exterior. In the two-component exterior the longitudes therefore read \(\lambda_1=\mu_2\), \(\lambda_2=\mu_1\), consistent with linking \(+1\). Both boundary tori include by homotopy equivalences into \(E\) and the labelled elements give the complete peripheral maps on \(\pi_1(E)\cong\mathbb Z^2\).

Use the complex product orientation on each handle \(D^2_{u_i}\times D^2_{v_i}\). On its attaching face \(\partial D^2_{u_i}\times D^2_{v_i}\), map the \(u_i\) angle to the increasing longitude of \(K_i\), and map the \(v_i\) disk by complex conjugation into the indicated normal disk. The map reverses the face orientation and has zero framing. Thus its seam sends \(\theta_{u_i}\) to \(\lambda_i\) and \(\theta_{v_i}\) to \(-\mu_i\). With the oriented exterior \(E\) fixed, the outgoing boundary is obtained by filling with \(D^2_{u_i}\times\partial D^2_{v_i}\). Give the proper cocore \(\{0\}\times D^2_{v_i}\) its complex orientation and the normal disk its \(u_i\)-orientation. The outgoing face has positive orientation \(d\theta_{v_i}\wedge dr_{u_i}\wedge d\theta_{u_i}\) away from the core, up to a positive factor. Hence the boundary of the cocore has the positive \(\theta_{v_i}\) orientation, and its positive meridian and product longitude on the seam are
\[
 \mu_i^\vee=+\theta_{u_i}=\lambda_i,\qquad
 \ell_i^\vee=+\theta_{v_i}=-\mu_i .
\]

## Outgoing sphere and ordered dual link

On \(E\) use the map
\[
 (t,x,y)\ \longmapsto\ (t',x',y')=(t,-y,x)
\]
to the exterior of the coordinate link in a second complex-oriented \(S^3\). The phase change has determinant \(+1\), so the map preserves orientation. Put \(a=\sin\epsilon\) and give the \(u_i\)-disks unit radius. The map extends across the two filling tori by
\[
\begin{aligned}
 (u_1,e^{i\theta_{v_1}})&\longmapsto
 \left(\sqrt{1-a^2|u_1|^2}\ e^{i\theta_{v_1}},\ a u_1\right),\\
 (u_2,e^{i\theta_{v_2}})&\longmapsto
 \left(a\overline{u_2},\ \sqrt{1-a^2|u_2|^2}\ e^{-i\theta_{v_2}}\right).
\end{aligned}
\]
At the seams these formulas have the prescribed phases and send the tori to the corresponding \(t'\)-levels. Using the target radial coordinates as collar coordinates across the seams gives a smooth glued diffeomorphism after rounding. The two filling cores go to the first and second coordinate circles in that order, with orientations \(+x'\) and \(-y'\). Thus the actual outgoing link is a Hopf link with linking number \(-1\) for these cocore orientations. A push-off at fixed nonzero \(u_i\) has fixed phase in the normal coordinate to its axis, so the product longitude is the oriented Seifert longitude on each component. Its slope \(-\mu_i\) on the common exterior fills back to the original meridian \(\mu_i\) as an unoriented slope. The inverse surgery is therefore \(0,0\) and restores the incoming oriented boundary by restoring its two original solid tori along \(E\).

With vectors of slope classes written as columns in \(H_1(E;\mathbb Z)\), the signed surgery matrices in the chosen ordered orientations are
\[
 \boldsymbol\lambda
  = A\boldsymbol\mu,\qquad A=\begin{pmatrix}0&1\\[2pt]1&0\end{pmatrix},
 \qquad
 \boldsymbol\ell^\vee
  =-A^{-1}\boldsymbol\mu^\vee,\qquad
 A^\vee=-A^{-1}=\begin{pmatrix}0&-1\\[2pt]-1&0\end{pmatrix}.
\]
The negative off-diagonal entries refer to the outward boundary and the product cocore orientations used above. With the ambient orientation held fixed one may independently reorient either core, reversing both its positive meridian and its oriented longitude. The signed matrix then changes by conjugation by the corresponding diagonal sign matrix. Reversing exactly one core makes the ordered Hopf link positive and leaves each unoriented inverse filling slope and its zero coefficient intact. The order of the two components is fixed throughout.

## Transport and the remaining geometric input

Let \(P\) have outward boundary diffeomorphic to \(S^3\), and choose the indicated positive framed Hopf model in that outward boundary and in \(\partial B^4\). Write \(P_1,B_1\) for the stabilized manifolds. The choice of incoming surgery coordinates on \(\partial P\) is separate from its prescribed puncture collar. In the coordinates of an orientation-preserving ball embedding deleted to obtain \(P\), the outward orientation of \(\partial P\) is the negative of the ball's boundary orientation. Given any oriented diffeomorphism \(\phi:P_1\to B_1\), use its restriction \(\phi_\partial\) to transport the ordered cocore boundary circles with their product solid tori, normal frames and slopes. If \(f_P:\partial P_1\to S^3\) and \(f_B:\partial B_1\to S^3\) are the identifications above for the respective canonical pairs, then
\[
 f_B^{-1}\circ f_P\circ\phi_\partial^{-1}:\partial B_1\longrightarrow\partial B_1
\]
identifies the transported link and its peripheral framings with the canonical pair in \(\partial B_1\). In particular the sign and zero inverse slopes agree under a single ordered oriented boundary identification, for every such \(\phi\). Its value in a separately prescribed boundary parametrization depends on \(\phi_\partial\).

The original collar is a marking of the four-dimensional remainder after carving the transported product neighborhoods, carried using the carve-back identification. The boundary map above compares the link exteriors and their filling tori. The first open implication is to obtain from the comparison a map of the four-dimensional marked presentations that takes both whole framed carving neighborhoods to their canonical counterparts and identifies the specified collars of the carved complements. A supplied map with this property would restrict to a diffeomorphism of the marked carved remainders. To test a specific supported slide in the named case, one still needs the joint disk placements, their framed neighborhoods and the collar. These geometric choices and any ambient extension belong to B02.

The calculation supports the predicted abstract framed boundary identification. The sign reversal is accounted for by the explicit outward model, and the inverse slopes have no twist. Gabai supplies the abstract transport construction for a smooth Poincaré ball using sufficiently many split zero-framed Hopf pairs. Here the one-pair conclusion is conditional on the indicated one-stabilization map, supplied existentially for the named case by the scoped SHC input. [Gabai, arXiv:2212.02004v2, Definition 13.11, Remark 13.12 and Theorem 13.13](https://arxiv.org/pdf/2212.02004v2#page=64) · [SHC E14](../../notes/E14_COLUMN.md) · [SHC E09](../../notes/E09_PUNCTURE.md) · [Branch overview](../research-overview/OVERVIEW.md)
