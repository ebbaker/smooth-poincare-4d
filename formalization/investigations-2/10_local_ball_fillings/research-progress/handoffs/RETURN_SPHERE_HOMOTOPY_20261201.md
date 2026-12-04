# QAF-F10-E01a · Cylinder homotopy and smooth parameter averaging

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The two bounded E assignments specify `gpt-6.2-sol` at ultra effort. Exact serving settings are unavailable. Baseline `d3a456c74437608f191a2c637e851ba4aa91aa0f`. The 1 December ball-filling section has Git blob `4a3643f7b428e49e70e662b4ac0bc6f01343a342`. [Manuscript, averaged primitive](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/ball_filling.tex) · [Owner register](../02_REGISTER.md)

## Cylinder homotopy identity

For an open set $U$ in a real normed space $E$, take a smooth real two-form field $\eta$ on $U\times\mathbb R$ with $d\eta=0$. For a fixed $x$ define the one-form $K_x$ by the actual Bochner integral of $v\mapsto\eta_{(x,t)}((0,1),(v,0))$ over $0\le t\le1$. The first argument of the two-form is the time vector. Tangential restriction at time $t$ uses two inputs $(v,0)$. The checked declarations `contDiffOn_cylinderHomotopyIntegral` and `extDeriv_cylinderHomotopyIntegral` prove smoothness on $U$ and
\[
 dK_x=\eta_{(x,1)}|_{E\times0}-\eta_{(x,0)}|_{E\times0}.
\]
The proof expands the alternating derivative of the closed two-form on $((0,1),(u,0),(v,0))$. This equates the spatial exterior derivative of the contracted one-form with the time derivative of the spatial two-form. Compact-parameter differentiation and the interval fundamental theorem then give the displayed sign. [Lean implementation](../../../../SmoothPoincare/QAF/SphereHomotopy.lean) · [Pinned compact differentiation](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Analysis/Integration/Measure/Parametric/FiniteIntegral.lean)

This is a product-coordinate theorem. For a smooth rotation sweep on a Euclidean annulus, the closed product two-form to which it applies is the pullback of the ambient closed extension by the sweep. An intrinsic implementation on $\mathbb R\times S^3$ would additionally need the coordinate compatibility of the bundle-valued integral. The geometric sphere and Haar-logarithm construction is a separate supplier.

## Compact-parameter averaging

Let $K\subseteq P$ be compact, $P$ a real normed space with its Borel measurable structure, $\mu$ a finite measure on the subtype $K$, and $U\subseteq V$ open. Let $F$ be a real alternating-form field of degree $n$, smooth on an open set $\Omega\subseteq V\times P$ with $U\times K\subseteq\Omega$. The declarations `averageModelForm` and `contDiffOn_averageModelForm` form its Bochner average and prove smoothness on $U$. With $P$ second countable, `extDeriv_averageModelForm_eq_integral` commutes the spatial exterior derivative with the actual integral, using the spatial Fréchet derivative and the continuous linear alternatization map. The corollary `extDeriv_averageModelForm_eq_zero` treats closed spatial slices, including degree two. These statements take the parameter measure and the jointly smooth family as inputs. [Lean implementation](../../../../SmoothPoincare/QAF/SphereParameterIntegral.lean)

## Pinned verification

The checkout uses Lean `v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. From `formalization/`, `lake build SmoothPoincare.QAF.SphereHomotopy` and `lake build SmoothPoincare.QAF.SphereParameterIntegral` passed with 3,519 and 2,720 jobs, respectively. An external Lean replay imported both modules and ran `#check`, `#print`, and `#print axioms` on the ten initial public declarations. The subsequent radial replay also checked `hasDerivAt_cylinderHorizontal_of_closed`, which exposes the mixed derivative identity used in the cylinder proof. Each reported `[propext, Classical.choice, Quot.sound]`. [Radial verification](RETURN_DYADIC_RADIAL_PRIMITIVE_20261201.md)

| Module | Public declarations | Source SHA-256 |
| --- | --- | --- |
| `SphereHomotopy` | `contractCylinderTime`, `contractCylinderTime_apply`, `cylinderHomotopyIntegral`, `contDiffOn_cylinderHomotopyIntegral`, `cylinderHorizontal`, `hasDerivAt_cylinderHorizontal_of_closed`, `extDeriv_cylinderHomotopyIntegral` | `0d801fb47a5e3c4efc18b3e2cd4df5341084c49f17007f06f6a7d5cab99f99d5` |
| `SphereParameterIntegral` | `averageModelForm`, `contDiffOn_averageModelForm`, `extDeriv_averageModelForm_eq_integral`, `extDeriv_averageModelForm_eq_zero` | `0080cfa84f3b79703cac49d8f1e267c11cd4a491a4c217529bb8f5c321792788` |
