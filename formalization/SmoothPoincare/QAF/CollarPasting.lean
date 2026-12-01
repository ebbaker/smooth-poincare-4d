import SmoothPoincare.QAF.MarkedFilling

/-! # Pasting a supplied positive cap to the same retained exterior
For Edward B. Baker III, 1 December 2026, with OpenAI Codex assistance.
QAF thm:reduction, reverse-direction assembly after the local replacement.
-/

noncomputable section
open Bundle DifferentialGeometry Manifold Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.QAF

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

omit [I.Boundaryless] [T2Space M] in
/-- A cover by open sets of the ambient manifold descends smooth primitives on their union. -/
private theorem glueOnOpen {ι : Type*} {X : Opens M} (U : ι → Opens M)
    (hsub : ∀ i, U i ≤ X) (hcover : ∀ x : X, ∃ i, x.val ∈ U i)
    (a : ∀ i, DifferentialForm I (U i) 1)
    (hcompat : ∀ i j (x : M) (hi : x ∈ U i) (hj : x ∈ U j), a i ⟨x,hi⟩ = a j ⟨x,hj⟩) :
    ∃ A : DifferentialForm I X 1, ∀ i, restrictSmoothFormOfLE (hsub i) A = a i := by
  let V (i : ι) : Opens X := ⟨Subtype.val ⁻¹' (U i : Set M), (U i).isOpen.preimage continuous_subtype_val⟩
  let lift (i : ι) (x : V i) : U i := ⟨x.val.val, x.property⟩
  have hs (i : ι) : ContMDiff I I ∞ (lift i) := by
    apply (ContMDiff.subtypeVal_comp_iff (U i) (lift i)).mp
    exact (contMDiff_subtype_val (U := X) (I := I)).comp (contMDiff_subtype_val (U := V i))
  have hd (i : ι) (x : V i) : mfderiv I I (lift i) x = ContinuousLinearMap.id ℝ PoleModel := by
    rw [← DifferentialGeometry.mfderiv_subtypeVal_comp (lift i) x]
    change mfderiv I I ((Subtype.val : X → M) ∘ (Subtype.val : V i → X)) x = _
    rw [mfderiv_comp x ((hasMFDerivAt_subtype_val (I := I) X _).mdifferentiableAt)
      ((hasMFDerivAt_subtype_val (I := I) (V i) _).mdifferentiableAt), mfderiv_subtype_val, mfderiv_subtype_val]
    rfl
  let b i := (a i).pullback (lift i) (hs i)
  have hb i (x : V i) : b i x = a i (lift i x) := by
    ext v
    rw [show b i = _ from rfl, DifferentialForm.pullback_apply, hd]
    rfl
  obtain ⟨A, hA⟩ := exists_smoothForm_of_open_cover V hcover b (by
    intro i j x
    rw [hb, hb]
    exact hcompat i j _ _ _)
  refine ⟨A, fun i => ?_⟩
  apply ContMDiffSection.ext
  intro x
  let y : V i := ⟨⟨x.val, hsub i x.property⟩, x.property⟩
  rw [restrictSmoothFormOfLE_apply]
  exact ((restrictSmoothForm_apply (V i) A y).symm.trans (hA i y)).trans (hb i y)

/-- An actual replacement supplied by a local ball theorem. The two open
pieces cover X. Their entire intersection is an open region of literal
agreement. All retained values come from the specified exterior E. -/
structure CollarReplacement (T : MarkedEnd I p) (q : M)
    (E : MarkedPrimitive T (twicePunctured p q)) where
  cap : Opens M
  retained : Opens M
  cap_in : cap ≤ poleOpen p
  retained_in : retained ≤ twicePunctured p q
  center : q ∈ cap
  cover : ∀ x : poleOpen p, x.val ∈ cap ∨ x.val ∈ retained
  holds_end : T.neighborhood ≤ retained
  primitive : DifferentialForm I cap 1
  positive : ∀ x : cap, ∀ v : Fin 4 → TangentSpace I x.val, 0 < T.volume x.val v →
    0 < (primitive.exteriorDerivative.wedge primitive.exteriorDerivative) x v
  agrees : ∀ x : M, ∀ h : x ∈ cap, ∀ k : x ∈ retained,
    primitive ⟨x,h⟩ = E.form ⟨x,retained_in k⟩

/-- The pasted primitive is positive everywhere, has the original open end
germ, and retains the actual forms on both pieces. -/
theorem existsMarkedFilling_of_collarReplacement (E : MarkedPrimitive T (twicePunctured p q))
    (R : CollarReplacement T q E) :
    ∃ A : MarkedPrimitive T (poleOpen p),
      restrictSmoothFormOfLE R.cap_in A.form = R.primitive ∧
      restrictSmoothFormOfLE (R.retained_in.trans inf_le_left) A.form =
        restrictSmoothFormOfLE R.retained_in E.form := by
  let U : Bool → Opens M := fun i => bif i then R.cap else R.retained
  let inc (i : Bool) : U i ≤ poleOpen p := by
    cases i
    exact R.retained_in.trans inf_le_left
    exact R.cap_in
  let a : (i : Bool) → DifferentialForm I (U i) 1
    | true => R.primitive
    | false => restrictSmoothFormOfLE R.retained_in E.form
  obtain ⟨A, hA⟩ := glueOnOpen U inc (fun x => (R.cover x).elim
    (fun h => ⟨true, h⟩) (fun h => ⟨false, h⟩)) a (by
    intro i j x hi hj
    cases i <;> cases j
    · rfl
    · exact (restrictSmoothFormOfLE_apply _ _ _).trans (R.agrees x hj hi).symm
    · exact (R.agrees x hi hj).trans (restrictSmoothFormOfLE_apply R.retained_in E.form ⟨x,hj⟩).symm
    · rfl)
  have hder (i : Bool) (x : U i) : A.exteriorDerivative (Opens.inclusion (inc i) x) =
      (a i).exteriorDerivative x := by
    rw [← hA i, curvature_restrict, restrictSmoothFormOfLE_apply]
  refine ⟨⟨A, ?_, ?_⟩, hA true, hA false⟩
  · intro x v hv
    rcases R.cover x with hc | he
    · have heq := hder true ⟨x.val, hc⟩
      change A.exteriorDerivative x = R.primitive.exteriorDerivative ⟨x.val, hc⟩ at heq
      change 0 < ContinuousAlternatingMap.wedgeProduct (A.exteriorDerivative x)
        (A.exteriorDerivative x) (ContinuousLinearMap.mul ℝ ℝ) v
      rw [heq]
      exact R.positive _ v hv
    · have heq := hder false ⟨x.val, he⟩
      change A.exteriorDerivative x = (restrictSmoothFormOfLE R.retained_in E.form).exteriorDerivative _ at heq
      rw [curvature_restrict, restrictSmoothFormOfLE_apply] at heq
      change 0 < ContinuousAlternatingMap.wedgeProduct (A.exteriorDerivative x)
        (A.exteriorDerivative x) (ContinuousLinearMap.mul ℝ ℝ) v
      rw [heq]
      exact E.positive _ v hv
  · obtain ⟨G, hg, hge, held, hE⟩ := E.agreement
    refine ⟨G, hg, hge.trans inf_le_left, held, ?_⟩
    apply ContMDiffSection.ext
    intro x
    let y : R.retained := ⟨x.val, R.holds_end (hg x.property)⟩
    have hx := congrArg (fun F : DifferentialForm I R.retained 1 => F y) (hA false)
    have hy := congrArg (fun F : DifferentialForm I G 1 => F x) hE
    change restrictSmoothFormOfLE _ A y = restrictSmoothFormOfLE _ E.form y at hx
    simp only [restrictSmoothFormOfLE_apply] at hx hy ⊢
    exact hx.trans hy

end SmoothPoincare.QAF
