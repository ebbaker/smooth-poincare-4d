# Return M2F-01-E01-NATURALITY · revision 1

29 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Delegated execution is reported as `gpt-6.2-sol` at
ultra reasoning effort. Lead serving settings are unavailable to the helper.
[Frozen request and source versions](REQUEST_M2F_01_NATURALITY_20261129.md)

## Checked fibre statement

[HodgeNaturality.lean](../../../../SmoothPoincare/MasterTwo/HodgeNaturality.lean)
proves that if a real covector isometry `L` preserves a nonsingular bilinear
form `B`, then its exterior-square map satisfies
`star (map 2 L η) = σ • map 2 L (star η)` for the pinned mathlib star,
where the top-volume functional transforms by `σ`. The theorem uses the
same bilinear form and volume on both sides. It is pointwise linear algebra
in real dimension four. The proof does not require symmetry or positivity
of the bilinear form or normalization of the volume trivialization.

The induced bilinear form is checked on two decomposable inputs using
the determinant of the matrix of their pairings, then extended in each
slot by the universal property of the exterior power. Wedge naturality
follows from the exterior algebra's multiplicative map. The star's
defining pairing is evaluated against every image under `map 2 L`,
which is surjective. Nondegeneracy then gives the displayed identity.

The lead's [ExteriorTopDet.lean](../../../../SmoothPoincare/MasterTwo/ExteriorTopDet.lean)
supplies the actual top-volume law for `σ = LinearMap.det L.toLinearMap`.
Together with induced top-degree pairing invariance, nonsingularity forces
the determinant to be `1` or `-1`. The sign corollaries apply to both
eigenvalues `1` and `-1`. The checked algebraic rule can be specialized
directly to `PoleFibreScale.star`. The smooth-bundle realization, physical
inversion pullback, star-square, eigenspace ranks and full growth space
are separate remaining obligations.

## Build and interface verification

The pinned Lean `4.35.0-rc3` build used the requested mathlib and
DifferentialGeometry revisions. Module SHA-256 at verification was
`65884acc5a32b8898afc8677e4c217452c019e2b62efb2c8e3ffb1094bccb3aa`.
The imported determinant bridge had SHA-256
`a21e880b366c7223bd942043eff22da9d7cf7364252635d6d914149570664e1e`.
The pinned Hodge and bilinear-form files keep their convenience lemmas
private. The implementation used the public `hodgeStar_apply` and
`pairingDual_ιMulti_ιMulti` to recover their equations. It transports the
linear map underlying the volume equivalence when identifying top degrees,
matching the form in `wedgePairing`.

```text
$ lake build SmoothPoincare.MasterTwo.HodgeNaturality
✔ [1903/1903] Built SmoothPoincare.MasterTwo.HodgeNaturality (2.7s)
Build completed successfully (1903 jobs).
```

The `lake env lean --stdin` audit imported both `HodgeNaturality` and
`PoleData`, and opened `Module exteriorPower SmoothPoincare.MasterTwo`.
An exact type assignment with the request's primitive volume hypothesis
elaborated. The following separate specialization also elaborated.

```lean
example (g : PoleFibreScale) (L : PoleCovector ≃ₗ[ℝ] PoleCovector)
    (hL : ∀ u v, g.dualMetric (L u) (L v) = g.dualMetric u v)
    (η : CovariantPoleTensor) :
    g.star (map 2 L.toLinearMap η) =
      LinearMap.det L.toLinearMap • map 2 L.toLinearMap (g.star η) :=
  hodgeStar_map_det g.dualMetric g.nonsingular g.volume (by simp [PoleCovector, PoleModel]) L hL η
```

`#check` and `#print axioms` on the eight declarations returned the following.

```text
SmoothPoincare.MasterTwo.exteriorPower_bilinForm_map_eq.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V]
  (B : LinearMap.BilinForm ℝ V) (n : ℕ) (f : V →ₗ[ℝ] V) (hf : ∀ (u v : V), (B (f u)) (f v) = (B u) v)
  (x y : ↥(⋀[ℝ]^n V)) : ((B.exteriorPower n) ((map n f) x)) ((map n f) y) = ((B.exteriorPower n) x) y
SmoothPoincare.MasterTwo.exteriorPower_wedge_map.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V] (f : V →ₗ[ℝ] V)
  {k l : ℕ} (x : ↥(⋀[ℝ]^k V)) (y : ↥(⋀[ℝ]^l V)) :
  (map (k + l) f) (((wedge ℝ V k l) x) y) = ((wedge ℝ V k l) ((map k f) x)) ((map l f) y)
SmoothPoincare.MasterTwo.exteriorPower_wedgePairing_map.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V]
  (vol : ↥(⋀[ℝ]^(finrank ℝ V) V) ≃ₗ[ℝ] ℝ) {k l : ℕ} (hkl : k + l = finrank ℝ V) (f : V →ₗ[ℝ] V) (σ : ℝ)
  (hvol : ∀ (ξ : ↥(⋀[ℝ]^(finrank ℝ V) V)), vol ((map (finrank ℝ V) f) ξ) = σ * vol ξ) (x : ↥(⋀[ℝ]^k V))
  (y : ↥(⋀[ℝ]^l V)) : ((wedgePairing vol hkl) ((map k f) x)) ((map l f) y) = σ * ((wedgePairing vol hkl) x) y
SmoothPoincare.MasterTwo.hodgeStar_map_of_volume.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V]
  [FiniteDimensional ℝ V] (B : LinearMap.BilinForm ℝ V) (hB : Function.Bijective ⇑B)
  (vol : ↥(⋀[ℝ]^(finrank ℝ V) V) ≃ₗ[ℝ] ℝ) (h22 : 2 + 2 = finrank ℝ V) (L : V ≃ₗ[ℝ] V)
  (hL : ∀ (u v : V), (B (L u)) (L v) = (B u) v) (σ : ℝ)
  (hvol : ∀ (ξ : ↥(⋀[ℝ]^(finrank ℝ V) V)), vol ((map (finrank ℝ V) ↑L) ξ) = σ * vol ξ) (η : ↥(⋀[ℝ]^2 V)) :
  (hodgeStar B hB vol h22) ((map 2 ↑L) η) = σ • (map 2 ↑L) ((hodgeStar B hB vol h22) η)
SmoothPoincare.MasterTwo.hodgeStar_map_det.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]
  (B : LinearMap.BilinForm ℝ V) (hB : Function.Bijective ⇑B) (vol : ↥(⋀[ℝ]^(finrank ℝ V) V) ≃ₗ[ℝ] ℝ)
  (h22 : 2 + 2 = finrank ℝ V) (L : V ≃ₗ[ℝ] V) (hL : ∀ (u v : V), (B (L u)) (L v) = (B u) v) (η : ↥(⋀[ℝ]^2 V)) :
  (hodgeStar B hB vol h22) ((map 2 ↑L) η) = LinearMap.det ↑L • (map 2 ↑L) ((hodgeStar B hB vol h22) η)
SmoothPoincare.MasterTwo.hodgeStar_map_preserves_eigenvalue.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V]
  [FiniteDimensional ℝ V] (B : LinearMap.BilinForm ℝ V) (hB : Function.Bijective ⇑B)
  (vol : ↥(⋀[ℝ]^(finrank ℝ V) V) ≃ₗ[ℝ] ℝ) (h22 : 2 + 2 = finrank ℝ V) (L : V ≃ₗ[ℝ] V)
  (hL : ∀ (u v : V), (B (L u)) (L v) = (B u) v)
  (hvol : ∀ (ξ : ↥(⋀[ℝ]^(finrank ℝ V) V)), vol ((map (finrank ℝ V) ↑L) ξ) = vol ξ) (η : ↥(⋀[ℝ]^2 V)) (ε : ℝ)
  (hη : (hodgeStar B hB vol h22) η = ε • η) : (hodgeStar B hB vol h22) ((map 2 ↑L) η) = ε • (map 2 ↑L) η
SmoothPoincare.MasterTwo.hodgeStar_map_negates_eigenvalue.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V]
  [FiniteDimensional ℝ V] (B : LinearMap.BilinForm ℝ V) (hB : Function.Bijective ⇑B)
  (vol : ↥(⋀[ℝ]^(finrank ℝ V) V) ≃ₗ[ℝ] ℝ) (h22 : 2 + 2 = finrank ℝ V) (L : V ≃ₗ[ℝ] V)
  (hL : ∀ (u v : V), (B (L u)) (L v) = (B u) v)
  (hvol : ∀ (ξ : ↥(⋀[ℝ]^(finrank ℝ V) V)), vol ((map (finrank ℝ V) ↑L) ξ) = -vol ξ) (η : ↥(⋀[ℝ]^2 V)) (ε : ℝ)
  (hη : (hodgeStar B hB vol h22) η = ε • η) : (hodgeStar B hB vol h22) ((map 2 ↑L) η) = -ε • (map 2 ↑L) η
SmoothPoincare.MasterTwo.bilinForm_isometry_det_eq_one_or_neg_one.{u_1} {V : Type u_1} [AddCommGroup V] [Module ℝ V]
  [FiniteDimensional ℝ V] (B : LinearMap.BilinForm ℝ V) (hB : Function.Bijective ⇑B)
  (vol : ↥(⋀[ℝ]^(finrank ℝ V) V) ≃ₗ[ℝ] ℝ) (L : V ≃ₗ[ℝ] V) (hL : ∀ (u v : V), (B (L u)) (L v) = (B u) v) :
  LinearMap.det ↑L = 1 ∨ LinearMap.det ↑L = -1
'SmoothPoincare.MasterTwo.exteriorPower_bilinForm_map_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmoothPoincare.MasterTwo.exteriorPower_wedge_map' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmoothPoincare.MasterTwo.exteriorPower_wedgePairing_map' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmoothPoincare.MasterTwo.hodgeStar_map_of_volume' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmoothPoincare.MasterTwo.hodgeStar_map_det' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmoothPoincare.MasterTwo.hodgeStar_map_preserves_eigenvalue' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmoothPoincare.MasterTwo.hodgeStar_map_negates_eigenvalue' depends on axioms: [propext, Classical.choice, Quot.sound]
'SmoothPoincare.MasterTwo.bilinForm_isometry_det_eq_one_or_neg_one' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
```

The determinant law and primitive volume law are ready for the lead's
independent scope review and public-import integration.
