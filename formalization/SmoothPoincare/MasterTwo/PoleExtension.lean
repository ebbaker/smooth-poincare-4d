import Mathlib.Geometry.Manifold.Diffeomorph

/-! # Smooth extension across a marked point -/

open Function Set
open scoped ContDiff Manifold

namespace SmoothPoincare.MasterTwo

/-- Fill the missing value of a map on a one-point puncture. -/
noncomputable def fillPuncture {M N : Type*} (p : M) (q : N)
    (f : {x : M // x ≠ p} → N) (x : M) : N := by
  classical
  exact if hx : x = p then q else f ⟨x, hx⟩

private theorem fillPuncture_of_ne {M N : Type*} {p : M} {q : N}
    {f : {x : M // x ≠ p} → N} {x : M} (hx : x ≠ p) :
    fillPuncture p q f x = f ⟨x, hx⟩ := by
  classical
  exact dite_eq_right hx

private theorem fillPuncture_leftInverse {M N : Type*} {p : M} {q : N}
    (f : {x : M // x ≠ p} ≃ {y : N // y ≠ q}) :
    LeftInverse (fillPuncture q p (fun y => (f.symm y).val))
      (fillPuncture p q (fun x => (f x).val)) := by
  intro x
  by_cases hx : x = p
  · subst x
    simp [fillPuncture]
  · have hfx := (f ⟨x, hx⟩).property
    rw [fillPuncture_of_ne hx, fillPuncture_of_ne hfx]
    exact congrArg Subtype.val (f.symm_apply_apply ⟨x, hx⟩)

/-- A smooth equivalence on the punctures extends over the marked points when it agrees
there with the forward map of a smooth partial diffeomorphism germ. -/
theorem existsSmoothPunctureExtension {E F H G M N : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    [TopologicalSpace H] [TopologicalSpace G] {I : ModelWithCorners ℝ E H}
    {J : ModelWithCorners ℝ F G} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]
    [TopologicalSpace N] [ChartedSpace G N] [T2Space N] [IsManifold I ∞ M] [IsManifold J ∞ N]
    {p : M} {q : N} (f : {x : M // x ≠ p} ≃ {y : N // y ≠ q})
    (hForward : ContMDiffOn I J ∞ (fillPuncture p q (fun x => (f x).val)) ({p}ᶜ : Set M))
    (hInverse : ContMDiffOn J I ∞ (fillPuncture q p (fun y => (f.symm y).val)) ({q}ᶜ : Set N))
    (e : OpenPartialHomeomorph M N) (hp : p ∈ e.source) (heq : e p = q)
    (heForward : ContMDiffOn I J ∞ e e.source)
    (heInverse : ContMDiffOn J I ∞ e.symm e.target)
    (hAgree : ∀ x ∈ e.source, ∀ hx : x ≠ p, (f ⟨x, hx⟩).val = e x) :
    ∃ Φ : M ≃ₘ⟮I, J⟯ N, Φ p = q ∧ ∀ x : {x : M // x ≠ p}, Φ x.val = (f x).val := by
  let forward := fillPuncture p q (fun x => (f x).val)
  let inverse := fillPuncture q p (fun y => (f.symm y).val)
  have hLeft : LeftInverse inverse forward := fillPuncture_leftInverse f
  have hRight : RightInverse inverse forward := fillPuncture_leftInverse f.symm
  have hForwardAgree : EqOn forward e e.source := by
    intro x hx
    by_cases hxp : x = p
    · subst x
      simpa [forward, fillPuncture] using heq.symm
    · simpa only [forward, fillPuncture_of_ne hxp] using hAgree x hx hxp
  have hInverseAgree : EqOn inverse e.symm e.target := by
    intro y hy
    apply hLeft.injective
    calc
      forward (inverse y) = y := hRight y
      _ = e (e.symm y) := (e.right_inv hy).symm
      _ = forward (e.symm y) := (hForwardAgree (e.map_target hy)).symm
  have hq : q ∈ e.target := by
    rw [← heq]
    exact e.map_source hp
  have hSmoothForward : ContMDiff I J ∞ forward := by
    intro x
    by_cases hx : x = p
    · subst x
      exact (heForward.congr fun _ hx => hForwardAgree hx).contMDiffAt (e.open_source.mem_nhds hp)
    · exact hForward.contMDiffAt (isClosed_singleton.isOpen_compl.mem_nhds (by simpa using hx))
  have hSmoothInverse : ContMDiff J I ∞ inverse := by
    intro y
    by_cases hy : y = q
    · subst y
      exact (heInverse.congr fun _ hy => hInverseAgree hy).contMDiffAt (e.open_target.mem_nhds hq)
    · exact hInverse.contMDiffAt (isClosed_singleton.isOpen_compl.mem_nhds (by simpa using hy))
  let Φ : M ≃ₘ⟮I, J⟯ N :=
    { toEquiv := ⟨forward, inverse, hLeft, hRight⟩
      contMDiff_toFun := hSmoothForward
      contMDiff_invFun := hSmoothInverse }
  refine ⟨Φ, ?_, ?_⟩
  · change forward p = q
    simp [forward, fillPuncture]
  · intro x
    change forward x.val = (f x).val
    simp [forward, fillPuncture, x.property]

end SmoothPoincare.MasterTwo
