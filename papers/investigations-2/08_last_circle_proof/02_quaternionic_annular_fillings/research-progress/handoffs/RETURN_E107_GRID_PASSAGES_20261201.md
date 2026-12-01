# QAF-E107 · Signed relative actions for the grid passages

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Independent analytical replay under B23 on **43da255e4eda** plus the R44 working files. The [frozen R44 request](REQUEST_R44_E107_E108_20261201.md) is **a329cb3a7b4a**, the inspected [lead proof](../../manuscript/grid_passages.tex) is **b35b44232d75**, and the [B23 choice](../../brainstorm/notes/B23_GRID_PASSAGES_20261201.md) is **65b1c9905baa**. The request designates gpt-6.2-sol/ultra. Exact serving settings are unavailable. The replay uses [E94](RETURN_E94_MIDDLE_ARC_REPLAY_20261201.md), [E95](RETURN_E95_SURFACE_TRANSPORT_20261201.md), [E98](RETURN_E98_MESH_AND_CHORD_GAUGE_20261201.md) and [E101](RETURN_E101_LAYERED_MIDDLE_CELLS_20261201.md).

The passage construction works for the chosen grid-face crossings and for any finite disjoint family whose intersections with protected cell neighborhoods are its two endpoint segments. One gauge carries all the previously certified trimmed cells and open two-sided neighborhoods of the chosen passages. A connecting arc that meets an additional protected cell segment requires an independent relative action test between each pair of consecutive held components. For finitely many separated crossings with a free subarc in each gap, the same construction applies one gap at a time. The region certified by the replay consists of cells and chosen passages, with positive width depending on the finite family.

## Tracking the actual cell and comparison endpoints

Keep the smooth oriented twice-punctured minus Miller–Schupp specimen, the fixed [E38 exterior](RETURN_E38_MATCHED_COMPLEMENT_20261201.md) \(A'\), the same [E57 ball](RETURN_E57_ONE_DISK_REPLAY_20261201.md) \(B_U\) after [E59 placement](RETURN_E59_INLET_FACTORIZATION_20261201.md), and the unamended [E64/E70 path](RETURN_E70_ISOFLUX_PATH_20261201.md) \(A_v\) from \(B_U\) to \(A'\). Write \(u=1-v\), \(F_v=d_x A_v\), \(I=r^2/2\), \(I_0=(1/128)^2/2\), with \(dI\wedge dt\wedge dx\wedge dy\) positive in the physical E59 chart and \(\dot A=\partial_v A_v\). The given real curvature square remains strictly positive. The original end and pole, both framed attachments and cap germs, comparison center and full rounded \(C\) stay fixed. The later physical slot and the literal E59 face, side and corner germs, including the old curved restrictions \(\eta\mp I_0da_b\), lie outside this construction.

Let \(\Psi_u\) be the E101 retraced embedding of a true compact reference product \(\mathcal Q\), on \(a\le u\le b\) strictly within the E78/E79 end intervals at the corresponding ends. Let \(f_u^0\) be the single physical E101 gauge. Its reference field \(Y^0\) satisfies
\[
 \iota_{Y^0}\Psi_u^*F_{1-u}
  =\Psi_u^*\bigl(\dot A_{1-u}
       -\iota_{(\partial_u\Psi_u)\circ\Psi_u^{-1}}F_{1-u}
       -d_x f_u^0\bigr).
\]
Take a smooth space-time cutoff equal to one on an open neighborhood of the compact sorted-cell tubes, zero near the spatial boundaries of the reference product. The field \(Y^0\) itself vanishes on the held literal angular collars. Its compactly cut-off field has a complete flow \(L_u\) from \(a\) to \(u\), a diffeomorphism of \(\mathcal Q\) onto itself. The trajectories of the certified cell tubes are unchanged by uniqueness. Use a slightly smaller selection of the trimmed cells than the one already certified, to give an open product neighborhood of each endpoint label in which this agreement holds. The enlarged compact cell tracks and the cutoff plateau have an open margin. Put \(J_u=\Psi_u\circ L_u\).

Near \(a\), \(L_u\) is the identity, so \(J_u\) is the actual zero-gauge native flow. Reserve an additional open interval in this true flow before the E101 sorting begins for the zero-action initialization below. It can be taken after an open initial join by taking a shorter sorting interval in the available E101 native-flow extension. Near \(b\), \(L_u\) is constant and \(J_u=\Phi^0_{u,1}\circ L_b\). Thus its parameter velocity there is the true zero-gauge comparison velocity, with a fixed material relabeling \(L_b\). In particular \(J_b(\mathcal Q)=\Phi^0_{b,1}(\mathcal Q)\) lies strictly inside the open genuine E79 comparison-reachable collar. An arriving arc need only be contained in this collar. No undoing of \(L_b\), arc deformation, or absolute return to the original trace is required. The entire \(J_u(\mathcal Q)\) is strictly inside the two actual physical radial limits and the held spatial margins at every \(u\). These properties use the whole buffered E101 product and the E79 zero-gauge interval. [E78](RETURN_E78_TERMINAL_INTERVAL_20261201.md) · [E79](RETURN_E79_COLLAR_CONTINUATION_20261201.md) · [E101 reference collar](RETURN_E101_LAYERED_MIDDLE_CELLS_20261201.md#a-genuine-material-interval-for-the-layering)

The chosen adjacency arcs can be smooth in the native three-dimensional cut, with endpoints distinct and inside cells. Each can meet the specified common face at its chosen interior point. Choose the short approaches locally to meet that face transversally at the prescribed point, and join to distinct endpoint germs inside the two adjacent cubes. The finitely many approaches in each cube can be taken disjoint by perturbing the arc interiors in three dimensions, while fixing collars of their prescribed entrances, exits and face points. There is a smaller free open subarc in a guard available for the action change. For the general finite-family version use the assumed disjointness and free subarcs. If an additional prescribed track is part of the protected configuration, keep the varying supports away from its full spacetime trace. For a smaller stationary overlap, the physical support separation follows from the E83 distance estimate used in E101.

## Recomputing the relative actions

Put \(\lambda_u=J_u^*A_{1-u}\), \(G_u=d_z\lambda_u\), \(V=(\partial_u J_u)\circ J_u^{-1}\), and
\[
 \alpha=J_u^*(\dot A_{1-u}-\iota_VF_{1-u}-d_x f_u^0),\qquad
 b_u=J_u^*(A_{1-u}(V)-f_u^0).
\]
Differentiating the pullback with \(v=1-u\) gives \(\partial_u\lambda_u=-\alpha+d_z b_u\). On the open selected cell neighborhoods \(V=\Xi^{f^0}_u\) by the equality of flows, hence the full \(\alpha\) vanishes there. It also vanishes throughout the product on both parameter end germs, so \(\partial_uG_u=0\) there. The primitive \(\lambda_u\) may change by an exact form on those intervals.

Let \(l_u\) be the proposed material representative of one oriented connecting arc \(e\), exactly equal to \(e\) on its endpoint germs. Both endpoints are therefore fixed as material labels. A reference correction \(g\) requires the full jet \(d_zg=\zeta_u:=\alpha-\iota_{\partial_u l_u}G_u\) on \(l_u\), since the physical addition is \(g\circ J_u^{-1}\). For its tangent integral,
\[
 \frac d{du}\int_{l_u}\lambda_u
      =-\int_{l_u}\zeta_u+[b_u]_{\rm in}^{\rm out},\qquad
 \frac d{du}\int_e\lambda_u
      =-\int_e\alpha+[b_u]_{\rm in}^{\rm out}.
\]
The endpoint velocity term for \(l_u\) is zero in the material coordinates. Subtracting the equations shows that the two zero-valued cell anchors are compatible precisely when the derivative of \(\int_{l_u}\lambda_u-\int_e\lambda_u\) equals \(\int_e\alpha\). With \(l_{u_0}=e\) at the initial join, the target is therefore the signed function
\[
                   B_e(u)=\int_{u_0}^u\int_e\alpha_w\,dw.
 \tag{1}
\]
It is smooth and bounded on the compact interval for the given path. It vanishes on the initial true flow interval and is constant on the comparison end interval. The action equation is imposed on each individual edge, so it gives no assumed cancellation of signed defects among edges.

## Smooth signed realization within the true widths

Over a short extended compact guard subarc, write \(z\) for its oriented parameter. For every \(u\), complete the tangent to a smooth symplectic frame for \(G_u\). For example, choose the second vector by the Euclidean dual of the first vector's \(G_u\)-contraction, normalized to have pairing one. The remaining symplectic complement is a smooth two-plane bundle on a parameter rectangle. Start a smooth frame along the initial \(z\)-interval and transport it in \(u\) by a connection from Euclidean projection onto that two-plane. This projection and transport are stationary where \(G_u\) is stationary. Normalize the remaining pair's symplectic area to one with the initial positive ordering. The tubular parametrization given by the frame matches the full tensor \(dz\wedge dp+dX\wedge dY\) on \((z,0,0,0)\). Radial homotopy in \((p,X,Y)\) gives a primitive of the closed tensor difference, vanishing on the arc. The line segment of the two tensors is symplectic on a sufficiently small common tube by their equality on the compact arc. The relative Moser vector field fixes the arc and stays in the tube on a smaller tube through the bounded interpolation interval. Its construction is jointly smooth in \(u\) and stationary where the tensors are stationary. Use the short extension of the subarc at both ends for fixed chart margins. This verifies the compact parametric application of the relative argument in the cited proof. [Cannas da Silva, Lectures on Symplectic Geometry, §7.3, Theorem 7.4, printed p. 45](https://people.math.ethz.ch/~acannas/Papers/lsg.pdf#page=53)

In the resulting coordinates, leave \(z\) unchanged and set \(p=0\). On a smaller free subinterval take a nonzero smooth supported bump \(\rho(z)\) and replace the transverse pair by
\[
       (X,Y)=(a(u)\rho(z)\cos(Nz),\,d(u)\rho(z)\sin(Nz)).
\]
The source tube is injective, and the unchanged \(z\) makes the new arc embedded with the original oriented endpoint germs. The difference between the pullback of \(\lambda_u\) to the tube and \(-p\,dz+(X\,dY-Y\,dX)/2\) is a closed form on a contractible tube and hence exact. Both arcs have the same endpoints in the tube, so the exact contributions cancel. The derivative terms containing \(\rho'\) cancel in \(X\,dY-Y\,dX\). Thus the signed action change is exactly
\[
             \frac N2 a(u)d(u)\int \rho(z)^2\,dz .
 \tag{2}
\]
Choose \(a_0>0\) small enough for uniform transverse clearance. Raise \(a\) smoothly from zero to \(a_0\) after the first true join and before sorting, with \(d=0\) on that interval. Since (1) is zero there, this motion meets the prescribed zero action. After this initialization put \(d(u)=2B_e(u)/(N a_0\int\rho^2)\). The transition is smooth because the initialization ends inside an open interval with \(B_e=0\). Both signs of \(B_e\) are obtained by the sign of \(d\), without any singularity at zero. A finite positive \(N\) makes \(\sup_u |d(u)|\) as small as needed for the common tube. Choose the source tubes mutually disjoint and apart from held tracks, other arcs and the cell neighborhoods except for the unchanged endpoint germs. The prescriptions are then simultaneous. At the comparison end \(B_e,a,d\) and the Darboux chart are stationary, so \(l_u\) is stationary there in material coordinates. Its physical image follows the genuine E79 field.

## Full jets, additional anchors and relative primitive

On every deformed arc \(\zeta_u\) integrates to zero by (1) and (2). Integrate it along the arc from its incoming endpoint to obtain one tangential scalar. The full \(\zeta_u\) is zero on an open germ of each endpoint, since \(\alpha=0\) there and the material arc is stationary there. The two scalar endpoint germs are zero because the entire directed integral is zero. Add the linear normal expression of \(\zeta_u\) in moving tubular coordinates to the scalar. Its full ambient differential along the arc has exactly the prescribed tangential and normal components. Compactness supplies joint tubular coordinates after shrinking, and the finite disjoint supports allow extension by cutoffs equal to one on every possibly nonzero prescribed jet. The extension is identically zero near the protected cells where the arc has its fixed endpoint germs. It also vanishes near the two original parameter joins, since \(\alpha=0\) and \(l_u\) is stationary there. Pushing the finite sum forward by \(J_u\) and adding it to \(f^0\) gives one smooth physical gauge.

The general-family wording needs the anchor qualification when an arc meets an endpoint cell again or has another protected component. The proof with a single bump and a single total integral fixes only two scalar anchor values. On an interval with several held components, each free gap between two consecutive zero-valued components needs zero directed residual separately. Two nonzero opposite gap integrals can have zero total while the scalar disagrees with the intervening held value. Require the arc to meet its protected set only in two connected endpoint segments, or use (1) and (2) independently for each of finitely many separated gaps with available free subarcs. The chosen adjacency arcs meet the first condition. The adjacency graph itself can contain cycles since the potential is already zero on each incident cell germ and each edge meets both anchor conditions individually. On a required surface representation outside these open tubes, the E95 mixed condition and anchored periods remain separate tests. [E95 mixed compatibility](RETURN_E95_SURFACE_TRANSPORT_20261201.md#obstruction-to-joining-only-leafwise-tests)

For the resulting physical gauge \(f\), the true Moser flow \(\Phi_{u,0}^f\) tracks the actual cells and the deformed arcs by the full jets. The tracked finite compact union has both strict radial margins and lands strictly inside the genuine \(O\) at \(b\). Smooth dependence gives a single open ambient neighborhood of the whole union following the same gauge and the two unchanged endpoint flows. Compactness then gives strictly positive widths on both sides of the native cut for this finite union. Along that neighborhood,
\[
 \partial_u(\Phi_{u,0}^f)^* A_{1-u}
   =d_x\bigl[(\Phi_{u,0}^f)^*
                 (A_{1-u}(\Xi_u^f)-f_u)\bigr].
\]
Integration gives a full primitive difference, including the radial coefficient. Taking \(d_x\) proves the full curvature pullback. The exact primitive correction vanishes on the unchanged held open collars, where the field and gauge vanish. The signed flux transfer for any actual moving patch is the oriented edge integral of \((A_{1-u}(\Xi_u^f)-f_u)F_{1-u}\). Shared edges within the true transport contribute opposite signs. Mixed curvature coefficients on the actual transported neighborhoods are preserved by the same pullback.

The finite family of neighborhoods realizes an open passage through each chosen initial face crossing and connects cell neighborhoods according to the chosen grid adjacency graph. It gives no uniform lower bound for passage thickness as families or frequencies change. The full intervening face strips, a common gauge on every first-box label, and E40/E41 still require further evidence. [Sole register](../REGISTER.md)
