# F3-RTS-B02 · Levi–Civita on the actual associated halves

4–5 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex. The lead chat reports gpt-6.2-astra / ultra. Bounded E helpers ran with gpt-6.2-sol / ultra. Checkout `efd244b627af`, Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49` and DifferentialGeometry `788efe978944`. The five scientific sources, toolchain and lock match the SHA-256 prefixes in the [set 03 source edition](../../research-overview/03_OVERVIEW.md#source-edition-and-dependencies). The target is the untwisted Riemannian spin derivative in [master §7.2](../../../../papers/master-3/manuscript/normalized_twistor_selection.tex) and [NMS, definitions of the costs](../../../../papers/investigations-3/07_normalized_metric_spinor/manuscript/normalized_metric_spinor.tex). The input atlas and its native torsor convention are fixed at [M2](03_MARKED_METRIC_SPIN_ATLAS.md). [E issues](../../research-progress/handoffs/10_MS_B02_CONNECTION_ISSUE.md) · [Public Lean audit](../../research-progress/handoffs/11_MS_M3_PUBLIC_CHECK.lean)

## The columns being differentiated

Fix any universe-zero closed connected oriented smooth four-manifold V, its specified spin lift s, and any smooth positive metric g. For each M2 marked section a over U, project its value in the given spin cover and take column j of the resulting orthonormal basis. To apply the carrier's pinned Levi–Civita operator, extend this column by zero off U. At every x in the open set U its germ is exactly the projected smooth tangent field. The pointwise matrix is
\[
   \Omega^a_{ij}(X)=g_x(e_i^a,\nabla_X^g e_j^a).
\]
It is linear in X and gives a smooth matrix-valued one-form there. Metric compatibility applied to the constant inner products of a's columns proves skewness. On an overlap set R equal to the matrix of the actual signed transition k taking a to b. From M2, its entries are the cross inner products. Differentiating each and expanding both connection terms in orthonormal bases gives
\[
   dR(X)=-\Omega^a(X) R+R\Omega^b(X).
\]
Here X is a tangent vector to the open overlap. The derivative of its inclusion sends X to the same carrier tangent vector used in both Levi–Civita coefficients. [Projected columns, skewness, regularity and ordinary overlap](../../../SmoothPoincare/Master3/RealTime/MarkedLeviCivita.lean)

## The two quaternion factors

Use (1,i,j,k) in that order and R(v)=l v r⁻¹. Write
\(m=(\Omega_{01},\Omega_{02},\Omega_{03})\) and
\(n=(\Omega_{23},\Omega_{31},\Omega_{12})\) in the same direction X. The imaginary coordinates of the positive coefficient are \(-(m+n)/2\), and those of the negative coefficient are \((m-n)/2\). Their infinitesimal action \(v\mapsto\alpha v-v\beta\) recovers every entry of the skew matrix. Uniqueness follows by evaluating the difference at 1. The common difference then commutes with i and j and is imaginary, so it vanishes. The positive coefficient agrees definitionally with the earlier spin lift. [Quaternion lift and injectivity](../../../SmoothPoincare/Master3/RealTime/QuaternionConnectionLift.lean)

For the actual smooth k=(l,r), set \(u=l^{-1}dl(X)\), \(w=r^{-1}dr(X)\). Differentiating the two unit equations shows that u,w are imaginary. Differentiating the rotation gives \(dR(X)v=R(uv-vw)\) for every fixed quaternion v. Its coordinate derivative agrees with the entrywise derivative above on all four columns. Uniqueness of the imaginary lift then yields, for every pair of marked charts and every overlap direction,
\[
 \alpha_b=l^{-1}\alpha_a l+u,\qquad
 \beta_b=r^{-1}\beta_a r+w.
\]
Both derivatives come from the signed M2 transition itself. [Ambient differentiation](../../../SmoothPoincare/Master3/RealTime/SpinRotationDerivative.lean) · [Comparison on the marked overlap](../../../SmoothPoincare/Master3/RealTime/MarkedSpinConnection.lean)

## Evaluation on the native associated fibers

In the native left torsor, b.section divided by a.section is h=k⁻¹. A spinor in either associated fiber is an equivariant function on this torsor. Write its value in quaternion coordinates via the real isometry from the right-complex model. In the two chiralities the values satisfy \(\psi_a=t\psi_b\) with t=l or r. The derivative in an a-frame is
\[
  (\nabla_X\psi)_a=d\psi_a(X)+A_a(X)\psi_a,
  \qquad A=\alpha\ \text{or}\ \beta .
\]
The native division satisfies \(dh(X)h^{-1}=-k^{-1}dk(X)\) componentwise. Thus the potential subtracted in the native left convention is −A, transforming as \(-A_b=\operatorname{Ad}(h)(-A_a)+dh\,h^{-1}\). [Native division and its differentiated law](../../../SmoothPoincare/Master3/RealTime/NativeSpinConnectionLaw.lean) Inserting the lifted law into the product rule for \(t\psi_b\) gives \((\nabla_X\psi)_a=t(\nabla_X\psi)_b\). The terms containing dt are required even if a parallel frame has zero connection matrix. [Native coordinates](../../../SmoothPoincare/Master3/RealTime/MarkedHalfSpinCoordinates.lean) · [Differentiated spinor values](../../../SmoothPoincare/Master3/RealTime/MarkedSpinorDifferential.lean)

The implementation assembles the derivative directly on the native associated vector bundles. It selects one marked chart through each point to define a value, checks additivity and the real Leibniz rule, then proves the displayed evaluation in **every** marked chart at every differentiable section germ. Evaluation at a marked frame is injective on the associated fiber. This proves independence of the defining choices wherever the covariant derivative laws apply. The lifted coefficient one-forms are smooth sections of the tangent-Hom bundle. The all-chart formula gives the pinned `ContMDiffCovariantDerivative` at ∞ for both literal M2 complex representations, with the real covariant-derivative API. [Constructor](../../../SmoothPoincare/Master3/RealTime/AssociatedChartDerivative.lean) · [All-chart descent and physical application](../../../SmoothPoincare/Master3/RealTime/MetricHalfSpinConnection.lean)

## Return to the physical problem

For \(p:\texttt{NormalizedMetricSpinorPair}\ s\) the positive derivative acts on p's actual smooth section in the metric p.1. Its derivative is a smooth positive-spinor-valued one-form, and its unit normalization is in that metric's own volume, with total volume \(8\pi^2/3\). Formal 09 returns this supplier to parent E01. The next comparison there is the Clifford contraction on the associated fibers, with the Dirac trace from positive to negative, \(P_{g,X}=\nabla_X+\tfrac14 c(X)D_g^+\), and \(F=\tfrac12\int |P_g\psi|^2dV_g\). [Physical pair](../../../SmoothPoincare/Master3/PhysicalMetricSpinor.lean) · [Parent register](../../research-progress/03_REGISTER.md)

Branch 11's geometric recovery asks for a trial over every normalized background, every positive defect threshold and arbitrarily small positive cost slack. Branch 12's one-sided lower bound fixes a kernel-free background Euclidean on the specified ball and allows every normalized spinor for each permitted inflation, with excess at most \(32\pi^2-\kappa\) for \(0<\kappa<32\pi^2\). Its conformal subtraction still takes equality of the integrated Euler densities as input. Branch 13 asks for **some** unrestricted near-minimizing sequence whose spin pullbacks retain a smooth positive metric on the given smooth carrier. Their geometric estimates and extraction hypotheses remain with their respective owners. [11](../../11_variational_curvature_cost/research-progress/REGISTER.md) · [12](../../12_conformal_chart_inflation/research-progress/REGISTER.md) · [13](../../13_compact_metric_selection/research-progress/REGISTER.md)
