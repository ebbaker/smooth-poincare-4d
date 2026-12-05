# The physical twistor defect on the given pair

5 December 2026 (America/New_York), prepared for Edward B. Baker III with OpenAI Codex. Lead gpt-6.2-astra / ultra. The [frozen E packets](../research-progress/handoffs/12_MS_E01_CLIFFORD_TRACE_ISSUE.md) used gpt-6.2-sol / ultra on disjoint modules. Inputs were checkout `2e38be1099cb` with the working-tree M3 return, the pinned DifferentialGeometry and Mathlib dependencies, and the set 03 manuscript edition. The costs and factors are those of Master §7.2 and NMS eq:costs. [Source hashes and pins](../research-overview/03_OVERVIEW.md#source-edition-and-dependencies) · [Master §7.2](../../../papers/master-3/manuscript/normalized_twistor_selection.tex) · [NMS](../../../papers/investigations-3/07_normalized_metric_spinor/manuscript/normalized_metric_spinor.tex)

## The two symbols in every marked chart

Fix a connected closed oriented smooth Riemannian four-manifold in universe zero and its specified spin lift. For a marked oriented orthonormal basis \(e_0,\ldots,e_3\), let \(v=\sum_j g(X,e_j)u_j\) with \((u_0,u_1,u_2,u_3)=(1,i,j,k)\). If the right transition is \((l,r)\) from chart \(a\) to \(b\), then \(v_a=lv_br^{-1}\), while evaluated spinors satisfy \(w_a^+=lw_b^+\) and \(w_a^-=rw_b^-\). These are the evaluations of the actual associated fibers under the native inverse-right principal convention. The chart symbols are
\[
 c^+(X)w^+=-\bar v w^+,\qquad c^-(X)w^-=v w^- .
\]
For example \(-\overline{lv_br^{-1}}lw_b^+=r(-\bar v_b w_b^+)\). This identity and its negative-half counterpart allow evaluation at any marked frame to define the same fiber map. Both symbols respect right multiplication by complex scalars. Their two compositions equal \(-g(X,X)\) times the identity. [Marked tangent quaternion](../../SmoothPoincare/Master3/RealTime/MarkedTangentQuaternion.lean) · [Clifford action](../../SmoothPoincare/Master3/RealTime/MetricCliffordAction.lean) · [Squares and complex scalars](../../SmoothPoincare/Master3/RealTime/MetricCliffordIdentities.lean)

The oriented product \(c_0c_1c_2c_3\) acts by −Id on the positive half and +Id on the negative half. The marked self-dual generator \(e^0\wedge e^1+e^2\wedge e^3\) acts on the positive coordinate by left multiplication by \(2i\) and annihilates the negative half. [Chirality tests on the associated fibers](../../SmoothPoincare/Master3/RealTime/MetricCliffordChirality.lean)

## Trace and projection

Take any actual normalized pair \(p=(g,\psi)\), with volume \(8\pi^2/3\) and \(\int |\psi|^2\,dV_g=1\). For a positive spinor-valued linear one-form \(L\) at \(x\), its negative Clifford trace is \(D_L=\sum_j c^+(e_j)L(e_j)\). The diagonal sum of the bilinear map \((X,Y)\mapsto c^+(X)L(Y)\) is invariant under orthonormal change of basis. Insert the M3 covariant derivative of \(\psi\) to get the smooth negative section \(D_g^+\psi\). If \(w\) is the positive spinor coordinate and \(A^+\) the first component of the Levi–Civita lift in the marked chart, the coordinate of \(\nabla_X\psi\) is \(d w(X)+A^+(X)w\). [09's connection decision](../09_dirac_twistor_evolution/notes/04_DESCENDED_SPIN_CONNECTION.md) · [Basis contraction](../../SmoothPoincare/Master3/RealTime/MarkedFrameContraction.lean) · [Physical Dirac trace](../../SmoothPoincare/Master3/PhysicalDiracTrace.lean)

The twistor projection is \(P(L)(X)=L(X)+\tfrac14c^-(X)D_L\). Each unit column contributes \(-D_L/4\) to the trace of its correction. The sum therefore cancels \(D_L\), and applying the projection twice gives the same one-form. In every marked chart the quaternion coordinate of \(P_g\psi(X)\) is \(dw(X)+A^+(X)w+v(D_g^+\psi)_a/4\). This is smooth as a section of the bundle of positive spinor-valued one-forms on the original carrier. [Physical projection](../../SmoothPoincare/Master3/PhysicalTwistorProjection.lean)

## Integral and scope

The Hilbert–Schmidt square at \(x\) is \(\sum_j\|P_g\psi(e_j)\|^2\). The norm on each positive fiber is its descended metric norm, which equals the quaternion norm at any marked spin frame. Parseval gives equality of these sums for every marked orthonormal basis. A smooth local frame thus proves continuity of the density, even if the pointwise frames used to express the integral have no regularity. The density is nonnegative and integrable by compactness and local finiteness of the Riemannian measure. Hence
\[
 F(g,\psi)=\tfrac12\int_M\sum_{j=0}^3\|P_g\psi(e_j)\|^2\,dV_g
\]
is a finite nonnegative real number for each specified pair. [Physical squared norm](../../SmoothPoincare/Master3/PhysicalSpinorFormNorm.lean) · [Integration](../../SmoothPoincare/Master3/PhysicalTwistorDefect.lean) · [Public replay](../research-progress/handoffs/13_MS_M4_PUBLIC_CHECK.lean)

Branch 11 requires small-defect recovery at **every** normalized background, at every positive threshold and tolerance, with curvature excess \(32\pi^2\). Branch 12 fixes a background with trivial positive twistor kernel and a specified isometric Euclidean ball. For each positive gap below the curvature excess \(32\pi^2\), its sharp lower bound must hold for every smooth inflation factor \(f\ge1\) equal to one off that ball and **all** unit positive spinors for the normalized inflated metric. Branch 13 requires **some** unrestricted near-minimizing sequence whose metrics, after marking-preserving smooth spin pullbacks, converge uniformly and strongly in \(W^{1,4}\) to a smooth positive metric on the original marked smooth type. These geometric and analytic hypotheses remain with the respective owners. [11 register](../11_variational_curvature_cost/research-progress/REGISTER.md) · [12 register](../12_conformal_chart_inflation/research-progress/REGISTER.md) · [13 register](../13_compact_metric_selection/research-progress/REGISTER.md)
