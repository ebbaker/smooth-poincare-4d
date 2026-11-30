import SmoothPoincare.MasterTwo.WeightedMarkedFredholm
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-! # Complexification and real descent for the weighted operator
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input bcacf7aa and the reviewed smooth pencil. The continuous maps from a real
Hilbert space to ℂ form a complex Banach space. Real Riesz representation in
each slot identifies it topologically with two copies of the original space. -/

noncomputable section
open Set
open scoped RealInnerProductSpace Topology

namespace SmoothPoincare.MasterTwo

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]

/-- u + iv as a complex-valued real functional in Riesz coordinates. -/
def hilbertComplexPair (u v : E) : E →L[ℝ] ℂ :=
  Complex.ofRealCLM.comp (InnerProductSpace.toDual ℝ E u) +
    Complex.I • Complex.ofRealCLM.comp (InnerProductSpace.toDual ℝ E v)

theorem hilbertComplexPair_apply (u v w : E) :
    hilbertComplexPair u v w = (inner ℝ u w : ℂ) + Complex.I * (inner ℝ v w : ℂ) := rfl

private def complexRealPart (f : E →L[ℝ] ℂ) : E :=
  (InnerProductSpace.toDual ℝ E).symm (Complex.reCLM.comp f)

private def complexImagPart (f : E →L[ℝ] ℂ) : E :=
  (InnerProductSpace.toDual ℝ E).symm (Complex.imCLM.comp f)

private theorem realPart_inner (f : E →L[ℝ] ℂ) (x : E) :
    inner ℝ (complexRealPart f) x = (f x).re := by
  change InnerProductSpace.toDual ℝ E ((InnerProductSpace.toDual ℝ E).symm _) x = _
  rw [LinearIsometryEquiv.apply_symm_apply]
  rfl

private theorem imagPart_inner (f : E →L[ℝ] ℂ) (x : E) :
    inner ℝ (complexImagPart f) x = (f x).im := by
  change InnerProductSpace.toDual ℝ E ((InnerProductSpace.toDual ℝ E).symm _) x = _
  rw [LinearIsometryEquiv.apply_symm_apply]
  rfl

/-- The unweighted real and imaginary copies exhaust the complexification. -/
theorem hilbertComplexPair_surjective (f : E →L[ℝ] ℂ) :
    ∃ u v, hilbertComplexPair u v = f := by
  refine ⟨complexRealPart f, complexImagPart f, ?_⟩
  ext x
  rw [hilbertComplexPair_apply, realPart_inner, imagPart_inner, mul_comm Complex.I, Complex.re_add_im]

theorem hilbertComplexPair_inj {u v u' v' : E} :
    hilbertComplexPair u v = hilbertComplexPair u' v' ↔ u = u' ∧ v = v' := by
  constructor
  · intro h
    constructor
    · apply (InnerProductSpace.toDual ℝ E).injective
      ext x
      simpa [hilbertComplexPair_apply] using congrArg Complex.re (DFunLike.congr_fun h x)
    · apply (InnerProductSpace.toDual ℝ E).injective
      ext x
      simpa [hilbertComplexPair_apply] using congrArg Complex.im (DFunLike.congr_fun h x)
  · rintro ⟨rfl,rfl⟩
    rfl

private theorem continuous_hilbertComplexPair : Continuous (fun q : E × E => hilbertComplexPair q.1 q.2) := by
  let A := (ContinuousLinearMap.compL ℝ E ℝ ℂ Complex.ofRealCLM)
  have h := A.continuous.comp (InnerProductSpace.toDual ℝ E).continuous
  exact (h.comp continuous_fst).add ((h.comp continuous_snd).const_smul Complex.I)

/-- Splitting is a homeomorphism. Thus completing real and imaginary tests
commutes with putting the complex topology on their coefficients. -/
def hilbertComplexCoordinates : (E × E) ≃ₜ (E →L[ℝ] ℂ) where
  toFun q := hilbertComplexPair q.1 q.2
  invFun f := (complexRealPart f, complexImagPart f)
  left_inv q := by
    have H (f : E →L[ℝ] ℂ) : hilbertComplexPair (complexRealPart f) (complexImagPart f) = f := by
      ext x
      rw [hilbertComplexPair_apply, realPart_inner, imagPart_inner, mul_comm Complex.I, Complex.re_add_im]
    exact Prod.ext (hilbertComplexPair_inj.mp (H _)).1 (hilbertComplexPair_inj.mp (H _)).2
  right_inv f := by
    ext x
    rw [hilbertComplexPair_apply, realPart_inner, imagPart_inner, mul_comm Complex.I, Complex.re_add_im]
  continuous_toFun := continuous_hilbertComplexPair
  continuous_invFun := by
    apply Continuous.prodMk
    · exact (InnerProductSpace.toDual ℝ E).symm.continuous.comp
        (ContinuousLinearMap.compL ℝ E ℂ ℝ Complex.reCLM).continuous
    · exact (InnerProductSpace.toDual ℝ E).symm.continuous.comp
        (ContinuousLinearMap.compL ℝ E ℂ ℝ Complex.imCLM).continuous

/-- Complex-linear extension of a bounded real Hilbert operator. -/
def hilbertComplexOperator (T : E →L[ℝ] F) : (E →L[ℝ] ℂ) →L[ℂ] (F →L[ℝ] ℂ) where
  toFun f := f.comp T.adjoint
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  cont := ((ContinuousLinearMap.compL ℝ F E ℂ).flip T.adjoint).continuous

theorem hilbertComplexOperator_pair (T : E →L[ℝ] F) (u v : E) :
    hilbertComplexOperator T (hilbertComplexPair u v) = hilbertComplexPair (T u) (T v) := by
  ext x
  change hilbertComplexPair u v (T.adjoint x) = _
  simp only [hilbertComplexPair_apply, T.adjoint_inner_right]

theorem hilbertComplexOperator_range_pair (T : E →L[ℝ] F) (u v : F) :
    hilbertComplexPair u v ∈ (hilbertComplexOperator T).range ↔ u ∈ T.range ∧ v ∈ T.range := by
  constructor
  · rintro ⟨f,hf⟩
    obtain ⟨a,b,rfl⟩ := hilbertComplexPair_surjective f
    change hilbertComplexOperator T (hilbertComplexPair a b) = hilbertComplexPair u v at hf
    rw [hilbertComplexOperator_pair, hilbertComplexPair_inj] at hf
    exact ⟨⟨a,hf.1⟩,⟨b,hf.2⟩⟩
  · rintro ⟨⟨a,rfl⟩,⟨b,rfl⟩⟩
    exact ⟨_, hilbertComplexOperator_pair T a b⟩

/-- Only closed range from complex Fredholmness is needed to descend the
closed-range step of the bounded inverse argument. -/
theorem isClosed_real_range_of_complexFredholm (T : E →L[ℝ] F)
    (h : (hilbertComplexOperator T).IsFredholm) : IsClosed (T.range : Set F) := by
  have H : (T.range : Set F) = (fun u => hilbertComplexPair u 0) ⁻¹' (hilbertComplexOperator T).range := by
    ext u
    exact (hilbertComplexOperator_range_pair T u 0).trans (and_iff_left (zero_mem _)) |>.symm
  rw [H]
  exact h.isClosed_range.preimage (continuous_hilbertComplexPair.comp (continuous_id.prodMk continuous_const))

end SmoothPoincare.MasterTwo
