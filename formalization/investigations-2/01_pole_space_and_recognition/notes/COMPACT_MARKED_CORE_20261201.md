# Compact-core parametrices and localization on the marked operator

1 December 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Bounded E packet. Helper dispatch configured as
`gpt-6.2-sol`, ultra. Starting checkout `726be8d23549b549f8fafc3fc5456986183eab08`.
Pins are Lean `v4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. Evidence includes the
following written construction on the actual marked completions and
a partial Lean implementation.
[Handoff](../../continuation-notes/WHOLE_FORMALIZATION_AFTER_SINGLE_WEIGHT_20261201.md) ·
[Earlier construction](SINGLE_WEIGHT_20261201.md#finite-flat-tori-for-the-compact-core) ·
[Lean packet](../../../SmoothPoincare/MasterTwo/CompactMarkedCore.lean)

## Local models

Fix the original puncture \(X=M\setminus\{p\}\) of the smooth compact
oriented boundaryless Riemannian four-manifold, the positive normal germ,
the physically oriented rescaled metric \(h\), the marked radius \(r\),
and one real weight \(\delta\). The source and target bundles are complex
one-forms and \((\mathbb R\oplus\Lambda^-_h)\otimes\mathbb C\).
The source order is one at \(\delta\). The target order is zero at
\(\delta+1\), incorporating the radius multiplication in
\(A=r(d_h^*,\sqrt{2}P_h^-d)\). These are the exact domains of
`N.complexOperator δ`. A real and imaginary pair of compact smooth
global sections determines each complex test. Either the Hermitian test
norm or the equivalent completed Riesz norm gives the same bounded maps.
[Physical symbol and Leibniz identity](../../../SmoothPoincare/MasterTwo/WeightedPhysicalEllipticity.lean) ·
[Complex test norm and density](../../../SmoothPoincare/MasterTwo/WeightedComplexTestClosure.lean)

Near each point of the truncated core, choose coordinate one-forms for
the source and the scalar and three smooth projected physical negative
columns for the target. In those frames
\(A_i=\sum_j M_{ij}(x)\partial_j+C_i(x)\). The symbol in direction \(dx^j\)
is \(M_{ij}\), and the \(k\)-th column of \(C_i\) is the readout of \(A\)
on the \(k\)-th local basis section. Smoothness and Leibniz give this
expression on every smooth local section. A smaller coordinate cube
injects into \(\mathbb T^4=\mathbb R^4/\mathbb Z^4\) after translation.
The frozen symbol \(M_i(\xi)=\sum_j M_{ij}(x_i)\xi_j\) satisfies
\(\|M_i(\xi)v\|\ge c_i|\xi|\|v\|\) for some \(c_i>0\) by
ellipticity and compactness of the unit spheres. The complex estimate
sums the squared real estimates for the real and imaginary parts.
[Smooth negative frame and coefficient readout](../../../SmoothPoincare/MasterTwo/WeightedCoreTargetTrivialization.lean)

With normalized Haar measure put \(U_i=H^1(\mathbb T^4;\mathbb C^4)\)
and \(V_i=L^2(\mathbb T^4;\mathbb C^4)\), each the completion of smooth
periodic fields in its stated norm. Integration by parts gives
\(\widehat{\partial_j u}(k)=2\pi i k_j\hat u(k)\). Parseval identifies
\(U_i\) with \(\ell^2\) in normalized coordinates \(w_k\hat u(k)\) where
\(w_k=(1+4\pi^2|k|^2)^{1/2}\), and \(V_i\) with \(\ell^2\) in
coordinates \(\hat f(k)\). All finite sequences come from trigonometric
polynomials, giving surjectivity on the completions. It follows that the
inclusion \(J_i:U_i\to V_i\) is compact. Truncation at \(|k|\le L\)
has finite rank and operator-norm error at most
\((1+4\pi^2L^2)^{-1/2}\).
[Pinned Fourier basis](https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/Mathlib/Analysis/Fourier/AddCircleMulti.lean)

Let \(\Pi_0\) identify the source and target mean coefficients, a map of
complex rank four. The bounded frozen equivalence
\(B_i=\sum_j M_{ij}(x_i)\partial_j+\Pi_0:U_i\to V_i\) acts on the mean
by the identity. Its normalized forward and inverse multipliers at
\(k\ne0\) are \(w_k^{-1}2\pi i M_i(k)\) and
\(w_k(2\pi iM_i(k))^{-1}\). The forward multiplier norm is bounded by the
sum of the matrix norms, and the inverse multiplier norm is bounded by
\(c_i^{-1}\sqrt{1+(2\pi)^{-2}}\) since \(|k|\ge1\). The two inverse
identities hold first on polynomials, then on the whole spaces.

Shrink the patch until
\(\sum_j\sup_x\|M_{ij}(x)-M_{ij}(x_i)\|<\|B_i^{-1}\|^{-1}\).
Use a smooth \(0\le\zeta_i\le1\) supported compactly in the patch and
equal to one near the eventual localization support. Extend the
coefficient products below to the torus with zero. Set
\[
 E_i=\sum_j\zeta_i(M_{ij}-M_{ij}(x_i))\partial_j,\quad
 Z_i=(\zeta_i C_i)J_i,\quad
 Q_i=B_i+E_i+Z_i-\Pi_0 .
\]
The first-derivative bound gives \(\|B_i^{-1}E_i\|<1\). The bounded
Neumann inverse \(G_i=(B_i+E_i)^{-1}:V_i\to U_i\) then has defects
\[
 G_iQ_i-I_{U_i}=G_i(Z_i-\Pi_0),\qquad
 Q_iG_i-I_{V_i}=(Z_i-\Pi_0)G_i .
\]
Both are compact by the inclusion \(J_i\) and the finite-rank mean map.
The means cancel in \(Q_i\), so its differential agrees with \(A_i\) on
the prescribed neighborhood. The derivative term \(E_i\) is handled by
smallness in operator norm. Where a principal coefficient is nonzero
in some direction \(\xi\), the tests \(n^{-1}\phi e^{in\xi\cdot x}v\)
stay bounded in \(H^1\) and yield weakly null leading outputs whose norms
have a positive limit. This distinguishes the role of the compact
cutoff supports from the role of the order-lowering defects.
[Primary cutoff argument, Lockhart–McOwen §2, pp. 420–421](https://www.numdam.org/article/ASNSP_1985_4_12_3_409_0.pdf#page=13)

## Localization and the two partition identities

Choose a smooth radial end bump \(b_\infty\), zero up to a large
\(z=\log r\) and one beyond a later threshold, with support where the
cylinder model agrees with \(A\). Cover the closed truncated core
through the later threshold by finitely many of the smaller patches
above with compactly supported bumps \(b_i\). Ensure their positive sets
cover that core. Normalize every bump, including the end bump, by the
positive smooth factor \((\sum_i b_i^2+b_\infty^2)^{1/2}\) to obtain
\(\chi_j\). The normalized supports equal the original supports and
\(d\chi_\infty\) has compact support on the end. The localization cover
may refine \(N\)'s cover. All maps below act on the same \(N\) completions.

In each bundle cut a section by reading the coefficients of \(\chi_i a\)
and extending by zero to the torus. Extend torus data by multiplying by
\(\chi_i\), synthesizing in the same frame and extending by zero on
\(X\). Both maps preserve smooth tests. At every compact overlap,
the smooth density, radius weights, coordinate Jacobian and frame
Gram are bounded above and below. The source derivative changes by
the bounded transition matrix for first derivatives and a bounded
coefficient term from differentiating the frame. Multiplying by a smooth
cutoff also adds only a bounded coefficient term at order one. For the
bound on cutting, expand a global test using \(N\)'s partition and apply
these estimates to the compact intersections of the supports. For the
bound on extension, apply the same estimates to the pieces of the
synthesized section. On a compact overlap with an angular chart the
same estimates apply. For the end cut and extension, work in the
original cylindrical frames with product density and \(e^{-\delta z}\)
in each order, also using the bounds for \(d\chi_\infty\).
The cutoff operations therefore extend continuously to both marked
completions. The weight already occurs in each norm and \(r\) already
occurs in the differential, so the coefficient maps are plain cutoff
readout and synthesis.
[Original source comparison](../../../SmoothPoincare/MasterTwo/WeightedGlobalChartSobolev.lean) ·
[Original target comparison](../../../SmoothPoincare/MasterTwo/WeightedGlobalTargetSobolev.lean)

Use \(C_{E,j},C_{F,j}\) for source and target cuts and \(S_{E,j},S_{F,j}\)
for extensions. The compact-chart identities on tests are
\[
 C_{F,i}A-Q_iC_{E,i}=-\sum_j M_{ij}(\partial_j\chi_i)\operatorname{read}_i,
 \qquad
 AS_{E,i}-S_{F,i}Q_i=
 \operatorname{synth}_i\bigl(\sum_j M_{ij}(\partial_j\chi_i)(\cdot)\bigr).
\]
The first equality uses a source readout after an auxiliary compact
cutoff equal to one near \(\operatorname{supp}d\chi_i\), the compact
\(J_i\) and bounded multiplication. The second equality uses \(J_i\),
bounded localized multiplication and physical target synthesis.
These factorizations hold on smooth tests by Leibniz, then on the
completed spaces by density. The two end defects have the same
opposite signs with the end symbol. Cover the compact support of
\(d\chi_\infty\) by finitely many chart cutoffs and repeat these
factorizations chart by chart. This proves end commutator compactness
independently of solving the cylinder model.

In each bundle extension after cut is multiplication by \(\chi_j^2\)
on the original smooth tests, because readout and synthesis are inverse
in the chosen frame. Consequently the normalization gives both
\[
 \sum_i S_{E,i}C_{E,i}+S_{E,\infty}C_{E,\infty}=I,\qquad
 \sum_i S_{F,i}C_{F,i}+S_{F,\infty}C_{F,\infty}=I .
\]
Equality of the smooth sections also gives equality of the differentiated
source tests. Each identity extends by density and boundedness on the
corresponding complex carrier. In the finite direct sum of core spaces
the model and inverse act diagonally, the cut maps take tuples, and
the extension maps sum the localized pieces. Each compact error
is a finite sum of compact compositions with bounded projections
and injections. These are the compact-core data and the two partitions
required by the marked single-weight gluing theorem. The end solve
and the two distinct closed-segment gain obligations are separate inputs.
[Marked gluing theorem](../../../SmoothPoincare/MasterTwo/MarkedSingleWeight.lean)

## Checked Lean scope

The module builds on the pinned toolchain. The Fourier-side equivalence
`compactCoreFrozenFourierEquiv` takes uniformly bounded normalized
fibre maps and inverses. The concrete four-dimensional lattice
supplies both `isCompactOperator_compactCoreTorusInclusion` and
`isCompactOperator_compactCoreTorusMean`. The compact-model constructor
`MarkedLocalParametrix.ofCompactModel` proves both model errors and
both cutoff commutators compact from the indicated bounded factorizations.
The smooth normalization preserves topological supports.
`compactCore_potential_partition_test` and
`compactCore_target_partition_test` check the squared reconstruction on
the actual one-form tests and the actual scalar and negative two-form
tests, respectively. `MarkedFiniteAtlasNorms.complexPartitions_of_tests`
checks the density step for both complex carriers separately.

Public signature and axiom checks for those declarations and
`exists_compactCore_normalized_cutoffs` passed. Their axiom dependencies
are `propext`, `Classical.choice` and `Quot.sound`. The Lean module
takes the bounds for the normalized frozen symbol, the compact cutoff
factorization identities and their bounded maps, and the agreement of
the bounded reconstructions on smooth complex tests as inputs. The
geometric details above supply those steps in the mathematical proof.
The Euclidean torus test-completion identification and construction of
the cut and extension maps in the atlas completions remain to be
formalized.
