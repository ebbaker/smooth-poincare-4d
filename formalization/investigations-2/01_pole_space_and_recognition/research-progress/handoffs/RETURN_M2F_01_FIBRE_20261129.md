# M2F-01-E01-FIBRE · Covariant exterior fibre bridge · Checked return

29 November 2026 (America/New_York), for Edward B. Baker III. OpenAI Codex
execution helper configured as `gpt-6.2-sol`, effort `ultra`.
[Request revision 1](REQUEST_M2F_01_FIBRE_20261129.md), Git blob
`b0cc4bc5e5a3e72de3f6bb24b0630addc67f6d45`, fixes the inputs and pins.
[Checked Lean module](../../../../SmoothPoincare/MasterTwo/CovariantExteriorBridge.lean),
Git blob `359f2da64c5cd18436327a6648071c0148d25a9a`.

## Fibre calculation

For each natural degree and each finite-dimensional real normed space,
`covariantExteriorBridge` composes three linear equivalences. The first
has forward map mathlib's `exteriorPower.pairingDual` and inverse from its
finite-free bijectivity theorem. The second uses the universal property of
the exterior power. The third equips an alternating map with continuity.
For this last step, expanding its arguments in a finite basis expresses
evaluation as a finite sum of products of continuous real coordinate
functions. The inverse forgets the continuity proof, and the inverse
laws follow by extensionality of the underlying evaluations.

The formula `covariantExteriorBridge_apply` characterizes the map on
all tensors by the pairing with the decomposable tangent tensor. For a
decomposable covariant tensor `ιMulti ℝ n f`, the matrix on a tuple `v`
has entry `f j (v i)` in row `i`, column `j`, and evaluation is its
literal determinant. For a continuous linear `A : E →L[ℝ] F`, the two
pullback expressions are linear in the original covariant tensor. Their
values agree on exterior generators by the determinant formula and
`A.toLinearMap.dualMap f j` evaluated as precomposition. Extensionality
on those generators proves naturality for every covariant tensor, with
no invertibility requirement on `A`.

This calculation identifies the existing degree-two `CovariantPoleTensor`
with continuous alternating forms on the four-dimensional `PoleModel`.
It gives the fibre change-of-variables rule for arbitrary continuous
linear maps. The metric Hodge identities and the smooth bundle operation
remain separate requirements of B01 and full E01.

## Pinned verification

The imports are `Mathlib.Analysis.Normed.Module.FiniteDimension`,
`Mathlib.LinearAlgebra.ExteriorPower.Basis` and
`Mathlib.Topology.Algebra.Module.Alternating.Basic`. The following checks
passed from `formalization/` with Lean `4.35.0-rc3`.

- `lake env lean SmoothPoincare/MasterTwo/CovariantExteriorBridge.lean` passed without warnings.
- `lake build +SmoothPoincare.MasterTwo.CovariantExteriorBridge` passed with 2373 jobs.
- A temporary audit module imported the bridge and `PoleData`, checked the four names below, and verified both inverse laws for the degree-two specialization on `PoleModel` using `LinearEquiv.symm_apply_apply` and `LinearEquiv.apply_symm_apply`.

```text
SmoothPoincare.MasterTwo.covariantExteriorBridge.{u_3} (E : Type u_3) [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] (n : ℕ) : ↥(⋀[ℝ]^n (Module.Dual ℝ E)) ≃ₗ[ℝ] E [⋀^Fin n]→L[ℝ] ℝ
SmoothPoincare.MasterTwo.covariantExteriorBridge_apply.{u_1} {E : Type u_1} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] {n : ℕ} (η : ↥(⋀[ℝ]^n (Module.Dual ℝ E))) (v : Fin n → E) :
  ((covariantExteriorBridge E n) η) v = ((exteriorPower.pairingDual ℝ E n) η) ((exteriorPower.ιMulti ℝ n) v)
SmoothPoincare.MasterTwo.covariantExteriorBridge_apply_ιMulti.{u_1} {E : Type u_1} [NormedAddCommGroup E]
  [NormedSpace ℝ E] [FiniteDimensional ℝ E] {n : ℕ} (f : Fin n → Module.Dual ℝ E) (v : Fin n → E) :
  ((covariantExteriorBridge E n) ((exteriorPower.ιMulti ℝ n) f)) v = (Matrix.of fun i j => (f j) (v i)).det
SmoothPoincare.MasterTwo.covariantExteriorBridge_pullback.{u_1, u_2} {E : Type u_1} {F : Type u_2}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [FiniteDimensional ℝ F] {n : ℕ} (A : E →L[ℝ] F) (η : ↥(⋀[ℝ]^n (Module.Dual ℝ F))) :
  (covariantExteriorBridge E n) ((exteriorPower.map n (↑A).dualMap) η) =
    ((covariantExteriorBridge F n) η).compContinuousLinearMap A
```

Each `#print axioms` returned exactly `[propext, Classical.choice,
Quot.sound]`. The first elaboration needed explicit eta expansion at
the continuity goal and definitional reduction of the alternating and
multilinear map coercions. The statement stayed fixed. The finite-fibre
result is ready for lead integration and independent review.
