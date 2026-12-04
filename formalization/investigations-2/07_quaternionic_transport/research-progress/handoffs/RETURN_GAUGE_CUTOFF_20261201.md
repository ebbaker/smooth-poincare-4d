# QAF-F07-E01 · Exact gauge on the overlap and cutoff curvature

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E assignment specifies `gpt-6.2-sol` at ultra effort. Exact serving settings are unavailable. Baseline `d3a456c74437608f191a2c637e851ba4aa91aa0f`. The inspected quaternionic transport and main manuscript files have SHA-256 prefixes `7d03afb38ea1` and `ba6eae3868fe`. The overlap equation comes from the quaternionic transport section. The cutoff formula is in the main manuscript's discussion of integral continuation and a retained core. [Quaternionic transport manuscript](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_transport.tex) · [Main manuscript](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/quaternionic_annular_fillings.tex) · [Owner register](../02_REGISTER.md)

## Overlap gauge

Let $T$ be a smooth map from the simply connected source overlap into the target chart, and let $A_i,A_j$ be smooth real one-forms on those carriers. The checked theorem `curvature_pullback_gauge` gives
\[
dA_i=T^*dA_j
\quad\Longleftrightarrow\quad
\exists f\in C^\infty(U_i;\mathbb R),\quad T^*A_j=A_i+df.
\]
The equality uses the pinned smooth differential form and pullback, and $df$ is the derivative of the degree-zero form of the smooth real function. Pullback commutes with differentiation. The forward direction applies the pinned simply connected scalar primitive to the closed one-form $T^*A_j-A_i$. In the reverse direction $d^2f=0$. [Lean implementation](../../../../SmoothPoincare/QAF/GaugeTransport.lean) · [Existing degree-one primitive](../../../../SmoothPoincare/MasterTwo/PuncturedDegreeOnePrimitive.lean) · [Pinned pullback](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Tensor/Exterior/Pullback.lean)

The Lean source model is required to be boundaryless, `[I.Boundaryless]`, as in an ordinary open Euclidean chart, and the target carrier is boundaryless, `[BoundarylessManifold J N]`. The theorem allows any smooth $T$ of those types, including the actual transition. Extending the same statement to a boundaryless carrier presented inside a model with boundary would require a scalar primitive theorem for that weaker model hypothesis or a compatible change of atlas. The pinned `exists_global_potential` requires the boundaryless model. [Pinned global potential](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Tensor/Exterior/GlobalPoincare.lean)

## Cutoff formula and plateaus

For smooth real one-forms $A_0,A_1$, smooth real zero-form $\chi$ and smooth real function $f$ on a boundaryless carrier, put $B=A_1+df-A_0$. The theorem `cutoffCurvature` differentiates the actual primitive `cutoffPrimitive`, with the full identity
\[
d(A_0+\chi\wedge B)=dA_0+d\chi\wedge B+\chi\wedge(dA_1-dA_0).
\]
The reindexings in the graded Leibniz rule act trivially on the two slots at degrees $(0,1)$, and the sign is $(-1)^0=1$. The term $d\chi\wedge B$ uses the full difference of the given primitives including $df$. A geometric application must check positivity of the square of the displayed curvature. [Pinned Leibniz rule](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Tensor/Exterior/Leibniz.lean) · [Existing degree-zero reindexing precedent](../../../../SmoothPoincare/MasterTwo/CompactHodgeChartTests.lean)

The declarations `cutoffPrimitive_apply_of_zero` and `cutoffPrimitive_apply_of_one` check literal agreement with $A_0$ and $A_1+df$, respectively, at every point where the value of $\chi$ is zero or one. Applied at every point of an open plateau they give equality of the primitives throughout that plateau. [Lean implementation](../../../../SmoothPoincare/QAF/GaugeTransport.lean)

## Pinned verification

The checkout uses Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. From `formalization/`, `lake build SmoothPoincare.QAF.GaugeTransport` passed with 3,967 jobs. An external temporary file imported it and ran `#check`, `#print` and `#print axioms` on the five declarations above under `SmoothPoincare.QAF`. Each axiom report is `[propext, Classical.choice, Quot.sound]`. The source SHA-256 is `f6a94b4a3cb93fb716700382f213ca9f3ecff9b20526c5fbc442b67dc243d7d3`.
