# SP4-M3-E16 · Replay of the marked stellar calibration

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E execution of the fixed R04 certificate, with helper configuration gpt-6.2-sol/ultra. The realized serving variant and effort were unavailable for independent verification. Checkout `1c7c4dc8b301` plus the working R04 entry. RTF-B02 and RTS-B02 source SHA-256 prefixes `7a267d312c1b` and `36dea36573bd`, respectively. [R04 freeze](../03_PROGRESS.md#r04--b11-boundary-contract-and-e16-issue--4-december-2026) · [Set 03 plan](../../research-plan/03_PLAN.md)

The labelled inverse stellar return has rank \(10\to6\). The flat ordered primitives have outer error \(0\) and inner margin \(+1\). Reversing the second and third components preserves the wedge matrix and produces inner margin \(-1\) and an outer error exceeding the cutoff bound. The separate round rotation moves its simple zero while the rank stays \(10\). The replay found no discrepancy with the freeze.

## Labelled PL return

Write \(T_j=[0,\ldots,\widehat j,\ldots,4]\) for \(0\le j\le4\), in ascending order, and orient the original sphere by \(\partial[0,1,2,3,4,5]\). Its facet opposite 5 has coefficient \(-1\). The oriented chains for the subdivided side, exterior, returned facet and auxiliary cap are

\[
 B=\sum_{j=0}^4(-1)^{j+1}[T_j,6],\qquad
 E=\sum_{j=0}^4(-1)^j[T_j,5],\qquad
 F_{\mathrm{ret}}=-[0,1,2,3,4],\qquad C=+[0,1,2,3,4]_{\mathrm{cap}}.
\]

For instance, coning \(\partial F_{\mathrm{ret}}\) from 6 gives the displayed chain because putting 6 last crosses four vertices. Within B, pair the two faces on each \([T_i\cap T_j,6]\) by their labels. E has the analogous pairs with 5. Their shared seam is the identity of the four ascending labels on every \(T_j\). Deleting the last vertex contributes sign \(+1\), so the B and E incidence coefficients of \(T_j\) are \((-1)^{j+1}\) and \((-1)^j\). The returned facet and cap induce these same respective coefficients. Thus the seam permutation is the identity in the sorted labels and reverses the **induced boundary orientations**. All checks use these labels, with the cap a separate copy.

The five affine cones partition the original simplex with disjoint interiors. Send B to the original affine simplex by its underlying identity map, and glue it to the identity on E. A common subdivision witnesses the PL property of the map. The returned presentation uses one four-simplex on that side. All twenty-five old facet pairs are accounted for by ten internal pairs on each side and five seam pairs. The returned table has fifteen pairs, ten internal to E and the same five seam pairs. The two counts are \((|E|,|B|)=(5,5)\) and \((|E|,|F_{\mathrm{ret}}|)=(5,1)\). The comparison subdivision and the separate auxiliary cap do not occur in the returned table. No exterior or collar subdivision is required. A one-off Python 3.10.0 enumeration of the five deletions in each cell checked two opposite incidences per tetrahedron in each closed table, with cell and facet-pair counts \((10,25)\), \((6,15)\), and \((6,15)\) for the old, returned, and capped tables.

## Smooth match, cap and charts

Use the chosen smoothing on B and transport it to the rounded returned simplex by the PL identification. In the common bicollar transport the same collar coordinates on the B side and use the given coordinates on E. With these smoothings the identification is the identity in those coordinates, so the glued map is smooth and fixes the exterior and the collar. There are no interior decorations to carry. Use the oriented ball parametrization \(h\) on this rounded simplex, with image \(D_2^4\) and \(h(q)=0\), and the same boundary parametrization on the auxiliary cap. A boundary point with simplex labels and coordinate \(2u\), \(u\in S^3\), has the same \(2u\) on the opposite side. The labels are carried by \(h|_{\partial B}\). This parametric identification is relative to the chosen bicollar and the cap embedding.

In affine coordinates on the capped carrier \(Z=B\cup C\), take \(x=h\) on B and \(x=4h_C/|h_C|^2\) on the cap away from its centre, where \(h_C\) denotes the mirrored copy's ball parameters measured in the **B** orientation. The cap centre is \(p\). In collars the common angular variable is \(u\) and the signed collar coordinate is \(\tau=\log(r/2)\), with \(r=|x|\). On B this is \(\log(|h|/2)\le0\) and on the cap it is \(-\log(|h_C|/2)\ge0\), which makes the matching through \(r=2\) smooth. The inversion \(x\mapsto 4x/|x|^2\) fixes the seam and reverses orientation, as the opposite cap orientation requires. In the pole chart \(y=x^{-1}=\bar x/|x|^2\) one has \(y=\overline{h_C}/4\), smooth at \(p\). The affine transition \(x\mapsto x^{-1}\) has Jacobian determinant \(r^{-8}>0\), from two orientation reversals, quaternionic conjugation and radial inversion.

The outward unit sphere realizes this atlas explicitly via
\[
 x\longmapsto \left(\frac{4x}{4+r^2},\frac{4-r^2}{4+r^2}\right)\in S^4\subset\mathbb R^4\times\mathbb R.
\]
The ordered \(x\) frame is positive at the north pole and hence on its entire affine domain. The first hemisphere contains \(0<r\le1\) on the B side and the second contains \(4\le r\le5\) on the cap side. The prescribed tail \(r\ge5\) lies farther inside the cap, with \(|y|\le1/5\). The cap is precisely the southern disk under this map. Removing it and using the same marked coordinates on the returned simplex recovers the relative ball and collar of the PL return. The affine exterior for the form observer lies inside the auxiliary cap. The original exterior E is the piece fixed by the closed replacement.

## Ordered primitives and the two margins

On \(Z\setminus\{p,q\}\) use the positive Euclidean frame \((1,i,j,k)\) of the prescribed \(x\) chart. For \(u\in\mathbb R^3\) write \(J_u=L_{u_1i+u_2j+u_3k}\) and \(\beta_u=\sum_i u_i\beta_i\). With \(x=(x_0,x_1,x_2,x_3)\), the three forms are \(dx_0\wedge dx_1+dx_2\wedge dx_3\), \(dx_0\wedge dx_2+dx_3\wedge dx_1\), and \(dx_0\wedge dx_3+dx_1\wedge dx_2\). In the orientation given they are self-dual and obey \(\beta_i\wedge\beta_j=2\delta_{ij}\,dV_0\). They are also self-dual for the conformally Euclidean round metric in this chart. For the Euler vector field \(\mathcal R=x\cdot\partial_x\), dilation gives \(\mathcal L_{\mathcal R}\beta_i=2\beta_i\), so the global primitive \(A_i=\frac12\iota_{\mathcal R}\beta_i\) has \(dA_i=\beta_i\) and extends smoothly across \(q\). Every nonzero combination has positive square \(2|u|^2dV_0\).

For unit \(u,v\) the native q-observer evaluates \(\beta_u(v,J_uv)=1\) at every point of \(0<r\le1\). Thus the infimum over the whole punctured ball and its prescribed unit directions is \(m=1\). The r-band \([4,5]\) has primitive error \(h_i=0\) in the RTF cutoff formula with width \(w=1\). Its annular bound is \(\delta=0\) and the ordered primitives already agree exactly on the tail. These are the frozen RTF-B02 hypotheses in the same chart, and the flat forms here already give a filling through q. [RTF-B02, prescribed cutoff and frame example](../../../investigations-3/06_real_time_dynamics/02_two_puncture_form_flows/notes/03_B02_RELATIVE_CUTOFF.md) · [TAM manuscript, Triples at the second puncture, items (2)–(4)](../../../investigations-2/10_tame_structures_and_punctures/manuscript/removal_of_a_puncture.tex#L379)

For the negative control let \(D=\operatorname{diag}(1,-1,-1)\) act on the primitive indices. The curvature for direction \(u\) becomes \(\beta_{Du}\), still with positive square for \(u\ne0\), and the normalized wedge matrix is still the identity. Holding \(J_u\) fixed gives
\[
 \beta_{Du}(v,J_uv)=\langle (Du)v,uv\rangle=\langle Du,u\rangle|v|^2
   =(u_1^2-u_2^2-u_3^2)|v|^2.
\]
Here multiplication on the right by \(v\) scales Euclidean inner products by \(|v|^2\). The infimum is \(-1\), attained for unit \(u\) with \(u_1=0\) at every point of the q-ball. Independently, on the p-collar the second component differs by \(-2\beta_2\), whose evaluation on a unit pair \((v,J_2v)\) is \(-2\). Any primitive for that difference has \(\|d h_2\|_\infty\ge2\), so \(\delta\ge2\) and the prescribed ordered tail fails. The q test uses the actual negated forms even though the outer condition fails.

## Rotation on the unchanged ten-cell presentation

Place the original ten labelled cells once on the outward-oriented unit round \(S^4\). For example, project radially from the boundary of a positively ordered affine five-simplex with its barycentre at the origin, after subdividing the designated facet. Each ray has a unique intersection with that boundary, and the original labels and facet matches descend to the image. Retain this triangulation in the original smooth marking for all \(t\ge0\).

Use the RTS-B02 round spinor on the unique spin structure, in the positive chirality convention. Let \(g_0\) have curvature one and volume \(V_4=8\pi^2/3\). The normalized positive projection \(\psi\) of the round Killing spinor has zero twistor defect and \(|\psi|^2=(1+X_5)/V_4\), where \(X_5\) is the fifth ambient coordinate. Its zero is simple at \(p_0=-e_5\). For the rotation \(f_s\) generated by \(X_1\partial_5-X_5\partial_1\) and the continuous spin lift, the solution from the child is \(g(t)=g_0,\ z(t)=f_{-s(t)}^*\psi,\ s(t)=1-e^{-t}\). Thus its zero is at the forward image
\[
 p(t)=f_{s(t)}p_0=\sin(s(t))e_1-\cos(s(t))e_5,
\]
with initial velocity \(e_1\). The derivative of the spin representation has square \(-1/4\) on this orbit, so \(s''+s'=0\) yields \(z''+z'=-(s')^2z/4\), the damped unit-norm spinor equation on the given round metric. The full metric equation is inherited from the child's exact background verification. Throughout, the spinor is pulled back as a field and its zero is observed at a point. No vertex, face pairing or cell needs to move. The count is \(10\) even at the smooth limit \(s=1\). [RTS-B02, §§1, 5](../../../investigations-3/06_real_time_dynamics/05_dirac_twistor_evolution/notes/02_RTS_B02_MOVING_SIMPLE_ZERO_20261204.md) · [Bär, §2, (1) and Lemma 1](https://www.jstage.jst.go.jp/article/jmath1948/48/1/48_1_69/_pdf/-char/en#page=2)

## Evidence and boundary of the comparison

The direct relative PL certificate supplies the boundary identification, unchanged exterior and net saving of four pentachora. The form observer supplies an exact positive ordered filling of the supplied capped standard model and discriminates between two ordered q-frame alignments with the same wedge matrix. Its identification with the returned ball uses the very same marked hemisphere model that came from the affine simplex. A generic recognition of a closed carrier would still owe the cap embedding and the relative boundary match. E18 still needs an independently supplied native region and its geometric witness. The rotating example shows that motion of an analytic zero alone provides no rank decrease. Its exact existence is on the round spin carrier, and nearby nonlinear well-posedness and a route to such a slice on an unknown type remain open. This bounded calculation changes no named case. [Set 03 scope](../../research-overview/03_OVERVIEW.md)
