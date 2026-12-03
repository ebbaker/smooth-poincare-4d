# 14-E08 · Round-shell measure return

3 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded execution requested Sol 6.2/ultra. Effective serving telemetry is unavailable to this helper. Input checkout `fbe7858f6ab0` and request SHA-256 prefix `00e99d8814ea`. [Request](REQUEST_14_E08_ROUND_SHELL_BUDGET_20261203.md)

The measure component is checked as `SmoothPoincare.QAF.roundShell_finiteVolume_iff_lowerBound`. It fixes one measure \(\mu\) on \(\mathbb R^4\), one real flux function \(h\) and one wall radius \(R>0\). It assumes the outward budget \(\mu(\{r<\|x\|<R\})=\operatorname{ofReal}(h(R)-h(r))\) at every \(0<r<R\). Under that hypothesis the punctured-ball measure is finite exactly when one real lower bound works at every such radius. The reverse implication uses \(R/(n+2)\) and proves that the union of those open shells is exactly \(\{0<\|x\|<R\}\). [Module](../../../../SmoothPoincare/QAF/TameFiniteVolume.lean)

`lake build SmoothPoincare.QAF.TameFiniteVolume` succeeded on Lean `v4.35.0-rc3`, mathlib `c55e6e786f49` and DifferentialGeometry `788efe978944`. A separate `lake env lean` check printed the declaration's all-radius quantifiers and reported axioms `propext`, `Classical.choice` and `Quot.sound`. Dirac controls verified that the puncture and the outer endpoint are excluded, and an interior atom with step flux verifies the outer-minus-inner sign, including equality at the inner shell boundary.

The next geometric obligation is the signed Stokes identity for the unhalved square-volume measure of the actual fixed \(F=dA\) and the outward round restrictions of its primitive. The coefficient-to-repair implication is a separate dependency. [Owner plan](../../research-plan/02_PLAN.md)
