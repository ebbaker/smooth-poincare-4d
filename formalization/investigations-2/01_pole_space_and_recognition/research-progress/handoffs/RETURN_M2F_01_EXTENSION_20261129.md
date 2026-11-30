# M2F-01-E06-local-extension · Checked return

29 November 2026 (America/New_York) for Edward B. Baker III. OpenAI Codex
execution helper configured as `gpt-6.2-sol`, effort `ultra`.
[Request revision 1](REQUEST_M2F_01_EXTENSION_20261129.md), Git blob
`1635cfb24ccbda18bd5434adedb6f40a3c1fb615`, fixes the evidence inputs and pins.
[Checked Lean module](../../../../SmoothPoincare/MasterTwo/PoleExtension.lean),
Git blob `c7067d67c069e96d89fff0b802ddec25a9612060`.

## Local extension

The marked points are in smooth Hausdorff real manifolds with arbitrary
model dimensions. The partial germ is an `OpenPartialHomeomorph` whose
maps are smooth on its open source and target. This uses the public
manifold API. The pinned library describes its bundled
`PartialDiffeomorph` as auxiliary to the local-diffeomorphism API.
The hypotheses include smoothness of the two filled maps on their open
punctures and forward agreement with the germ on the entire punctured
source of the germ.

`fillPuncture` gives the marked point the prescribed value and uses the
punctured map elsewhere. The punctured equivalence laws and the marked
values give the inverse laws for the two filled maps. Forward agreement
with the germ extends to `p` by its prescribed value. For any `y` in the
open target, the partial inverse sends `y` to the open source. The
forward filled map sends this preimage to `y`, so injectivity identifies
it with the inverse filled map at `y`. This proves inverse germ agreement
through `q` without assuming it. The open source and target now supply
smooth neighborhoods at `p` and `q`, while the puncture hypotheses yield
smoothness at all other points. The resulting `Diffeomorph` sends `p`
to `q` and restricts to the starting equivalence.

The statement checks the gluing at the end of `prop:recognition-pole`
once its exact inverted-coordinate expression supplies a smooth partial
diffeomorphism and the punctured equivalence is available. The analytic
cutoff, product-cap construction, relative splitting and prescribed
original-end agreement remain inputs to the full recognition argument.

## Pinned verification

The sole import is `Mathlib.Geometry.Manifold.Diffeomorph`. On Lean
`4.35.0-rc3` and the pinned dependency manifest, the following checks ran
from `formalization/`.

- `lake env lean SmoothPoincare/MasterTwo/PoleExtension.lean` passed without warnings.
- `lake build +SmoothPoincare.MasterTwo.PoleExtension` passed with 2444 jobs.
- `lake env lean` on a temporary module importing the result printed the following `#check` and `#print axioms` output. `pp.funBinderTypes` displays the type of the existential witness.

```text
SmoothPoincare.MasterTwo.existsSmoothPunctureExtension.{u_1, u_2, u_3, u_4, u_5, u_6} {E : Type u_1} {F : Type u_2}
  {H : Type u_3} {G : Type u_4} {M : Type u_5} {N : Type u_6} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [TopologicalSpace H] [TopologicalSpace G] {I : ModelWithCorners ℝ E H}
  {J : ModelWithCorners ℝ F G} [TopologicalSpace M] [ChartedSpace H M] [T2Space M] [TopologicalSpace N]
  [ChartedSpace G N] [T2Space N] [IsManifold I ∞ M] [IsManifold J ∞ N] {p : M} {q : N}
  (f : { x : M // x ≠ p } ≃ { y : N // y ≠ q })
  (hForward : ContMDiffOn I J ∞ (SmoothPoincare.MasterTwo.fillPuncture p q fun (x : { x : M // x ≠ p }) => ↑(f x)) {p}ᶜ)
  (hInverse :
    ContMDiffOn J I ∞ (SmoothPoincare.MasterTwo.fillPuncture q p fun (y : { x : N // x ≠ q }) => ↑(f.symm y)) {q}ᶜ)
  (e : OpenPartialHomeomorph M N) (hp : p ∈ e.source) (heq : ↑e p = q) (heForward : ContMDiffOn I J ∞ (↑e) e.source)
  (heInverse : ContMDiffOn J I ∞ (↑e.symm) e.target) (hAgree : ∀ x ∈ e.source, ∀ (hx : x ≠ p), ↑(f ⟨x, hx⟩) = ↑e x) :
  ∃ (Φ : M ≃ₘ⟮I, J⟯ N), Φ p = q ∧ ∀ (x : { x : M // x ≠ p }), Φ ↑x = ↑(f x)
'SmoothPoincare.MasterTwo.existsSmoothPunctureExtension' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The first elaboration exposed a dependent conditional on the forward
value in the inverse-law proof. Rewriting the forward evaluation first
then the inverse evaluation with `dite_eq_right` resolved it. The type
and hypotheses stayed fixed. The local extension is ready for lead
integration. Full E06 still requires the geometric premises above.
