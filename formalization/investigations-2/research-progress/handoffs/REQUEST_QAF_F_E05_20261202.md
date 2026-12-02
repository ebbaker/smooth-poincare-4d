# QAF-F-E05 · The supported gauge on the marked end

Request revision 1, 2 December 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra. Bounded implementation and replay routing is GPT-6.2 Sol/ultra. Actual serving telemetry unavailable. B04 fixed the end coordinates, the original exterior and the proof by degree-one exactness. This is one E packet at working checkout `273b32711d0171b65d4b7fadfbbd292b512460f5`. [B04 decision and manuscript versions](../../brainstorm/notes/02_SECOND_PUNCTURE_END_GAUGE_20261202.md) · [Owner register](../02_REGISTER.md)

**Assigned module** is `formalization/SmoothPoincare/QAF/SecondPunctureRecognition.lean`. The public theorem is `SmoothPoincare.QAF.normalizeEndGauge_restoreExterior`. The [frozen Lean file](QAF_F_E05_TYPE_20261202.lean) defines the radial forms, open exterior, normalized primitive and full conclusion. Its final `#check` is the exact requested type. Run it from `formalization/` with `lake env lean investigations-2/research-progress/handoffs/QAF_F_E05_TYPE_20261202.lean`. Inputs are Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`, [MarkedFilling](../../../SmoothPoincare/QAF/MarkedFilling.lean), [DyadicGauge](../../../SmoothPoincare/QAF/DyadicGauge.lean) and its [GaugeTransport](../../../SmoothPoincare/QAF/GaugeTransport.lean) import. Manuscript locators are 1.5(1–2) and 1.6(3), blueprint node `m2:second-end`.

In the notation of that file, with the implicit model, \(p,q\) and manifold instances displayed there, the public arguments are

```lean
{n : ℕ} (T : MarkedEnd I p) (D : Set M) (hD : IsClosed D)
(_hDX : D ⊆ (poleOpen p : Set M)) (hq : q ∈ interior D)
(hclear : T.neighborhood ≤ exterior p D hD)
(a : Fin n → Fin 3 → ℝ) (A : Fin n → DifferentialForm I (twicePunctured p q) 1)
(hcurv : ∀ i, restrictSmoothFormOfLE (hclear.trans (exterior_le_twice hD hq))
    (A i).exteriorDerivative = (radial T (a i)).exteriorDerivative) :
EndGaugeConclusion T D hD hq hclear a A
```

| Input or output | Meaning at the marked application |
| --- | --- |
| \(T,D,h_{\rm clear}\) | The actual smooth chart at \(p\) with nested radii chosen in the common constant-curvature tail. \(D\) is the closed image of the given ordinary ball. Its compactness gives closedness in \(M\). The local calculation uses only the indicated closed set containing \(q\) in its interior and missing the end. |
| \(a,A,h_{\rm curv}\) | For \(n=1\), one nonzero row giving the coefficients of the supplied constant self-dual form in the positive **unit** basis, with its actual norm. For \(n=3\), the three rows are the given single \(SO(3)\) matrix in order. The gauge identity works for all coefficient rows. The application supplies positivity or joint definiteness. The differential of the radial pullback is the pullback of that very raw form. |
| \(G,\chi,f,g\) | One open plateau containing the held tail and a single cutoff. For every component \(df_i=A_i|_N-\lambda_i\), and \(g_i\) extends \(\chi f_i\) by zero to \(X\). The normalized primitive equals \(\lambda_i\) on \(G\) and preserves its curvature on \(V\). |
| \(B\) and restoration | After choosing all gauges, take **any** tuple on \(X\) agreeing with the normalized tuple as smooth one-forms on the full \(W=X\setminus D\). Return \(B_i+dg_i\) through the explicit expressions in the conclusion, preserving \(dB_i\) throughout \(X\) and recovering \(A_i\) on \(W\). The consumer must construct one jointly positive tuple when definiteness is needed. |

**Finite acceptance test.** On the original marking check the first row against `T.endPrimitive`, the reflection on arbitrary pairs, and the polarized wedge for arbitrary coefficients. Derive exactness for \(N=T.\mathrm{neighborhood}\) via its punctured four-ball chart and a smooth cutoff with compact-side margin. Replay the public result at one and three rows and inspect the expanded conclusion for both curvature and primitive equality. Run the pinned package build, inspect the theorem and its axioms, and rebuild the blueprint after integration. The lead owns the register, the root import and the blueprint. No execution of a contact, taming, recognition or exterior-existence theorem is required.

**Return to B04** if the end data come only from a different chart without a verified pullback, if exact curvature holds only asymptotically, or if the proposed replacement has only equal curvatures on the exterior. For the last case an overlap primitive and matching germ must come from the appropriate filling supplier. For a failure in Lean, identify the first unconstructed map, cutoff or restriction with its actual domain. The [owner 01 packet](../../01_pole_space_and_recognition/research-plan/PLAN.md#recognition-after-filling-at-the-second-puncture) takes the supplied filled constant end at integral-homology scope.
