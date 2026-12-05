# 13 · SP4-M3-E29 r1 · Signed sheets on the labelled \(Q\) seam

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. The issue specifies a bounded gpt-6.2-sol/ultra reader, with serving model and realized effort unavailable to the reader. Baseline b23a684e7b0d, issue blob 341792f23027, E18 freeze 9d6a6b2ffe63, E18 replay 89a5209809b0, E17 native table 4d52f1c969b8 and priced subdivision script 9fd2e717847e. This is an exact incidence and relative degree check on one smooth oriented capped carrier with five fixed slots. [E29 issue](12_ISSUE_E29_Q_SEAM_DEGREE.md) · [E18 charts and orientations](06_E18_REFINED_FORMS_REPLAY.md) · [E17 native pairings](../../../investigations-3/03_census_spheres/notes/01_E17_NATIVE_Q.md) · [Stellar convention](../../numerics/refined_q.py)

The smooth seam and both end observers pass. The seam flux is \(16\pi^2\) for every unit combination. The held \(q\) chart and cell \(0.0.1.3\) give two positive sheets near the same target origin. The seam gives degree \(+1\) there, so every smooth common-map interpolation preserving these data has a negative sheet. This obstruction holds despite positive integrated square on both sides of the seam.

## Incidences and affine signs

The native pairings \(F_1,F_2\) identify the first four slots of cell \(0\). Pairing \(F_0\) carries this class to the first four of cell \(1\). Pairings \(F_3,F_5\) carry it to the first four of \(2\) and identify slot \(4\) of \(1\) with slot \(4\) of \(2\). Pairing \(F_8\) identifies the last four slots of \(2\) with the last four of \(3\). In \(F_6\) the first four slots of \(2\) go to \(1,4,0,2\) in \(3\), so all of \(3\), including slot \(4\), belongs to the common class. Checking the whole native table leaves the other class at slot \(4\) of \(0\) alone.

In the stellar rule, child \(j\) has the new barycentre at slot \(j\), and other slots keep their values. Its oriented affine determinant relative to the parent is \(1/5\). The three successive subdivisions of \(0,0.0,0.0.1\) insert the new vertices in the slots \(0,1,2\) of \(D\). Label those new vertices \(0,1,2\), the common native class \(3\), and the isolated native slot \(4\) class \(4\). Every vertex is now a vertex of \(D\). For the new internal facets the maps exchange the two child slots. For inherited facets the old map takes the source omitted slot to the target omitted slot. Applying these rules gives the following table.

| Cell | Five-slot word | Orientation in slot order | Colour rank | Full-rank sign |
| --- | --- | --- | ---: | --- |
| \(C\) in place of \(D=0.0.1.2\) | 01234 | \(+\) | 4 | \(-\) for the affine comparator |
| \(0.0.0\) | 13334 | \(+\) | 2 | |
| \(0.0.1.0\) | 21334 | \(+\) | 3 | |
| \(0.0.1.1\) | 02334 | \(+\) | 3 | |
| \(0.0.1.3\) | 01324 | \(+\) | 4 | \(+\) |
| \(0.0.1.4\) | 01332 | \(+\) | 3 | |
| \(0.0.2\) | 03134 | \(+\) | 3 | |
| \(0.0.3\) | 03314 | \(+\) | 3 | |
| \(0.0.4\) | 03331 | \(+\) | 2 | |
| \(0.1\) | 30334 | \(+\) | 2 | |
| \(0.2\) | 33034 | \(+\) | 2 | |
| \(0.3\) | 33304 | \(+\) | 2 | |
| \(0.4\) | 33330 | \(+\) | 1 | |
| \(1\) | 33333 | \(-\) | 0 | |
| \(2\) | 33333 | \(+\) | 0 | |
| \(3\) | 33333 | \(-\) | 0 | |

The rank is the number of distinct colours minus one, by affine independence of the five target vertices. Before reflection \(P\), the ordered vertex difference matrix has columns \(e_j+\boldsymbol{1}\), so it is \(I+\boldsymbol{1}\boldsymbol{1}^{\mathsf T}\) of determinant \(5\). Reflection changes this to \(-5\). The source \(0.0.1.3\) is positive and its colour word exchanges \(2,3\), so \(L_{0.0.1.3}\) has positive determinant. The actual \(C\) map is the smooth inversion chart. In native \(3\) the actual \(q\)-end map is the oriented \(z\) chart, distinct from its rank-zero colour map.

The omitted slots \(0,1,2,3,4\) of \(C\) meet \(0.0.1.0,0.0.1.1,0.0.2,0.0.1.3,0.0.1.4\) by 21034, 02134, 02134, 01324, 01432 respectively. The cap incidences in its slots are \(+,-,+,-,+\). Pullback of the \(B\) incidences by the five matching maps gives the opposite list. In particular the odd slot exchange 01324 at the face between \(C\) and \(0.0.1.3\) agrees with the full-rank cell sign above. The proposed negative replacement gives the opposite incidences to \(D\) by the slot identity on each face. I checked the words and all reverse facet maps by propagating the E17 permutations through the three stellar replacements and identifying the retained vertex slots. [E18 seam table](06_E18_REFINED_FORMS_REPLAY.md#marked-input-cap-signs-and-charts)

## Smooth overlaps, end observers and flux

The \(\beta_T\) are smooth in the cell-interior charts and vanish wherever some barycentric coordinate is at most \(1/20\). Their extensions are identically zero on a neighbourhood of the skeleton. They equal one wherever every coordinate is at least \(1/10\), which includes an open neighbourhood of each barycentre. Thus \(F_0\) is smooth and equals the affine colour map on these neighbourhoods. In the rounded \(\xi\) collar, \(k=1\) through radius \(9/16\) and \(k=0\) from \(11/16\), with flat transitions at those endpoints. The cap and side use the same inversion formula through an open seam collar. The \(q\) cutoff is one through \(|z|=1\) and zero from \(|z|=2\), also with flat endpoints. Its support misses the collar and the barycentre patch of \(0.0.1.3\), since the \(z\) ball lies in native \(3\). The inverse coordinate and radial cutoffs are smooth on their open overlaps, and the \(q\) germ extends through \(q\). The map and the ordered pullback primitives are smooth on the twice-punctured carrier.

For \(u\in\mathbb R^3\) let \(\beta_u^{\mathrm{flat}}=\sum_i u_i\beta_i^{\mathrm{flat}}\) and \(\alpha_u=\tfrac12\iota_{\mathcal R}\beta_u^{\mathrm{flat}}\) in the Euclidean target, with Euler vector \(\mathcal R\). Then \(d\alpha_u=\beta_u^{\mathrm{flat}}\), and the ordered left-quaternionic forms satisfy
\[
 (\beta_u^{\mathrm{flat}})^2=2|u|^2\,\mathrm dV,\qquad
 (dA_u)^2=2|u|^2F^*(\mathrm dV),\qquad A_u=F^*\alpha_u .
\]
On \(|x|\ge4\), \(\xi=y\) and \(F=x=y^{-1}\), so the held exterior error is zero. On \(0<|z|\le1\), \(F=z\) and the held taming margin is one, since left multiplication by a unit imaginary quaternion is orthogonal and \(\beta_u^{\mathrm{flat}}(v,L_uv)=1\) for unit \(u,v\). Near the seam the Jacobian of \(F=\bar{\xi}/|\xi|^2\) is positive. Both radial inversion and quaternionic conjugation reverse the four-dimensional orientation. All nonzero combinations have positive square on the seam collar. [Held E18 observers](06_E18_REFINED_FORMS_REPLAY.md#end-bounds-and-failure-in-the-transition)

For the outward orientation of the target sphere of radius \(r\), the flux of \(\alpha_u\wedge\beta_u^{\mathrm{flat}}\) is \(\pi^2|u|^2r^4\), by integrating its derivative \(2|u|^2\,\mathrm dV\) on the four-ball. On the seam \(F=\xi^{-1}\) takes \(|\xi|=1/2\) to the sphere \(|w|=2\). On that three-sphere the angular map is conjugation, of degree \(-1\) in the ball-outward orientation of \(\xi\). The outward orientation of \(B\) at the seam is opposite to the ball-outward orientation of \(C\). Hence \(F|_{\partial B}\) has degree \(+1\) to the target sphere with its usual outward orientation. The \(q\) boundary sphere taken with its ball-outward orientation has degree \(+1\) to \(|w|=\varepsilon\) for \(0<\varepsilon<1\). For unit \(u\) the fluxes and Stokes differences are
\[
\begin{aligned}
 \int_{\partial B}A_u\wedge dA_u &=16\pi^2,&
 \int_{|z|=\varepsilon}^{\mathrm{ball\ outward}} A_u\wedge dA_u
 &=\pi^2\varepsilon^4,\\
 \int_{B\setminus\{|z|<\varepsilon\}}(dA_u)^2
 &=\pi^2(16-\varepsilon^4),&
 \int_{C\setminus\{|y|<1/R_x\}}(dA_u)^2
 &=\pi^2(R_x^4-16),\quad R_x\ge4 .
\end{aligned}
\]
The \(p\) exterior piece maps by inversion to \(2\le |w|\le R_x\). Its \(C\)-seam flux is \(-16\pi^2\), and the outward flux at the excised \(p\) ball, as a boundary of the shell, is \(+\pi^2R_x^4\). For the held radius \(R_x=4\) this difference is \(240\pi^2\). On the combined truncation of the twice-punctured carrier the seam flux cancels and the integral is \(\pi^2(R_x^4-\varepsilon^4)\). These signs hold across the smooth rounded seam with the five slots tracked by the chart.

## Relative degree and the marked count

The sum of the five reflected target vertices is zero. Thus the barycentre of \(0.0.1.3\) maps to \(0\) under its full-rank affine map. The collar and \(q\) patches leave this map unchanged near that barycentre. It supplies one positive sheet over a neighbourhood of \(0\). The \(z\)-chart patch around \(q\) supplies another positive sheet there. These two patches in \(B\) are disjoint.

For any smooth common map \(G\) on \(B\) that agrees with inversion on the seam and with both held local maps on their respective neighbourhoods, the relative degree about every target point \(|w|<2\) is \(+1\). Indeed radial projection about \(w\) carries the target boundary sphere with degree one to the sphere of directions, and the boundary map of \(B\) has degree one on that sphere. Choose a nonzero regular value in the common target neighbourhood of the two fixed germs, inside \(|w|<2\). Sard's theorem gives such a value, and compactness of \(B\) and absence of boundary preimages make its preimage finite. The sum of the Jacobian signs is \(+1\). At least two summands are \(+1\), so at least one is \(-1\). At that point \((G^*\beta_u^{\mathrm{flat}})^2\) is negative for every nonzero \(u\). Choosing a nonzero target excludes \(q\) itself, even when working on the punctured side. This proof needs only the boundary map and the two germs, regardless of the particular interpolation. The frozen map also has zero square on untouched open sets, for example near the barycentre of native \(1\), where \(F_0\) is constant.

The shared-map argument requires two overlapping positively oriented local images in the degree-one chamber. For independently chosen primitives there is no such common map required, though the ordinary Stokes flux constraint still applies. Translation of a local target map by \(a\) preserves its flat two-forms and changes the flat primitives by the exact linear contribution \(\tfrac12\beta_i^{\mathrm{flat}}(a,\mathrm dw)\). Translating one germ can remove the overlap while retaining those local curvature forms. With the seam held fixed, an overlapping pair still forces a negative sheet, and even one positive sheet at a regular value outside \(|w|=2\) forces a negative sheet there because the degree outside is zero. For two disjoint translated images inside the sphere, this comparison alone gives no obstruction. Such translated germs differ from E29's held map data.

The achieved count in this check is the preprocessing \(4\to8\to12\to16\). The 15-cell \(B\) has the five labelled tetrahedra on its boundary. Replacing \(B\) by the negative one-cell filling would give \(16\to2\) and a saving of two relative to native \(Q\) if supplied with the required marked relative identification and compatible smoothing. The two-cell candidate has signature cPkbbbbaaaaaaaa as in E18. The common-map obstruction supplies no such identification, so the two-cell return remains conditional for this test. [E18 candidate and count](06_E18_REFINED_FORMS_REPLAY.md#actual-and-conditional-counts)
