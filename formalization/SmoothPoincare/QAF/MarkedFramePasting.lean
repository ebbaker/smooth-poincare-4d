import SmoothPoincare.QAF.MarkedFilling
import SmoothPoincare.MasterTwo.PoleInversion

/-! # Pasting oriented tangent frames on the original marked puncture

Prepared for Edward B. Baker III with OpenAI Codex assistance on 1 December 2026.
QAF-F09-E02, component A, uses checkout `413b66d1f015` and the framing in
`relative_exterior.tex`, blob `181c26474d7c5067f30dff7da8b2f9e226ef5cf7`.
Actual serving model and effort are unavailable. The pasting theorem takes
the open frames and their literal overlap compatibility as inputs.
-/

noncomputable section

open Bundle DifferentialGeometry Manifold Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p : M}

/-- The ordered Cartesian columns with the fourth vector negated. -/
def reflectedCartesianColumn (i : Fin 4) : PoleModel :=
  if i = 3 then -(EuclideanSpace.basisFun (Fin 4) ℝ i) else EuclideanSpace.basisFun (Fin 4) ℝ i

namespace MarkedEnd

variable (T : MarkedEnd I p)

/-- The inverse of the given inverted coordinate on its raw image. -/
def inverseInvertedCoord : PoleModel → M :=
  T.poleChart.chart.symm ∘ poleInversion

@[simp] theorem inverseInvertedCoord_invertedCoord (x : T.neighborhood) :
    T.inverseInvertedCoord (T.invertedCoord x) = x.val := by
  change T.poleChart.chart.symm (poleInversion (poleInversion (T.poleChart.chart x.val))) = x.val
  rw [poleInversion_involutive]
  exact T.poleChart.chart.left_inv x.property.2.1

/-- The actual tangent column `∂/∂xᶦ`, with the last column negated, for the
inverted coordinates of `T` on its original enlarged tail. -/
def reflectedTangentColumn (x : T.neighborhood) (i : Fin 4) : TangentSpace I x.val :=
  mfderiv 𝓘₄ I T.inverseInvertedCoord (T.invertedCoord x) (reflectedCartesianColumn i)

private theorem chart_ne_zero (x : T.neighborhood) : T.poleChart.chart x.val ≠ 0 := fun h =>
  x.property.1 (T.poleChart.chart.injOn x.property.2.1 T.poleChart.pole_mem
    (h.trans T.poleChart.pole_eq_zero.symm))

private theorem invertedCoord_ne_zero (x : T.neighborhood) : T.invertedCoord x ≠ 0 := by
  intro h
  have heq := congrArg (poleInversion : PoleModel → PoleModel) h
  change poleInversion (poleInversion (T.poleChart.chart x.val)) = poleInversion 0 at heq
  rw [poleInversion_involutive] at heq
  exact T.chart_ne_zero x (by simpa [poleInversion_eq] using heq)

/-- The actual chain rule from raw columns to columns in the original chart. -/
theorem reflectedTangentColumn_eq_chart (x : T.neighborhood) (i : Fin 4) :
    T.reflectedTangentColumn x i =
      mfderiv 𝓘₄ I T.poleChart.chart.symm (T.poleChart.chart x.val)
        (fderiv ℝ poleInversion (T.invertedCoord x) (reflectedCartesianColumn i)) := by
  let C := T.poleChart.chart
  have hpoint : poleInversion (T.invertedCoord x) = C x.val :=
    poleInversion_involutive _
  have hC : MDifferentiableAt 𝓘₄ I C.symm (poleInversion (T.invertedCoord x)) := by
    rw [hpoint]
    exact (C.contMDiffOn_invFun.contMDiffAt (C.open_target.mem_nhds (C.map_source x.property.2.1))).mdifferentiableAt
      (by simp)
  have hI := (hasFDerivAt_poleInversion (T.invertedCoord_ne_zero x)).differentiableAt.mdifferentiableAt
  rw [reflectedTangentColumn, inverseInvertedCoord, mfderiv_comp _ hC hI]
  change (mfderiv 𝓘₄ I C.symm (poleInversion (T.invertedCoord x)))
      (mfderiv 𝓘₄ 𝓘₄ poleInversion (T.invertedCoord x) (reflectedCartesianColumn i)) = _
  rw [hpoint, mfderiv_eq_fderiv]
  rfl

end MarkedEnd

/-- A smooth frame on the open submanifold `U`, using its actual tangent
columns in the ambient tangent bundle and the volume of the marking. -/
structure PositiveTangentFrame (T : MarkedEnd I p) (U : Opens M) where
  column (x : U) (i : Fin 4) : TangentSpace I x.val
  smooth (i : Fin 4) : ContMDiff I I.tangent ∞
    (fun x : U => (⟨x.val, column x i⟩ : TangentBundle I M))
  positive (x : U) : 0 < T.volume x.val (column x)

namespace PositiveTangentFrame

variable {T : MarkedEnd I p} {U : Opens M}

omit [T2Space M] in
/-- Positive evaluation of the marked volume makes the columns a basis. -/
theorem isBasis (F : PositiveTangentFrame T U) (x : U) :
    LinearIndependent ℝ (F.column x) ∧ Submodule.span ℝ (Set.range (F.column x)) = ⊤ := by
  have hli : LinearIndependent ℝ (F.column x) := by
    by_contra h
    exact (ne_of_gt (F.positive x)) ((T.volume x.val).toAlternatingMap.map_linearDependent _ h)
  refine ⟨hli, hli.span_eq_top_of_card_eq_finrank' ?_⟩
  change Fintype.card (Fin 4) = Module.finrank ℝ (EuclideanSpace ℝ (Fin 4))
  simp

end PositiveTangentFrame

omit [T2Space M] in
/-- Pointwise agreement on the intersections of an open cover pastes positive
tangent frames on that very cover. Each local frame is recovered columnwise. -/
theorem existsPositiveTangentFrame_of_open_cover {T : MarkedEnd I p} {X : Opens M}
    {ι : Type*} (U : ι → Opens M) (inc : ∀ i, U i ≤ X)
    (cover : ∀ x : X, ∃ i, x.val ∈ U i)
    (F : ∀ i, PositiveTangentFrame T (U i))
    (compatible : ∀ i j (x : M) (hi : x ∈ U i) (hj : x ∈ U j),
      (F i).column ⟨x, hi⟩ = (F j).column ⟨x, hj⟩) :
    ∃ G : PositiveTangentFrame T X, ∀ i (x : U i), G.column (Opens.inclusion (inc i) x) =
      (F i).column x := by
  classical
  let col (x : X) : Fin 4 → TangentSpace I x.val :=
    (F (cover x).choose).column ⟨x.val, (cover x).choose_spec⟩
  have agrees (i : ι) (x : X) (hx : x.val ∈ U i) : col x = (F i).column ⟨x.val, hx⟩ :=
    compatible (cover x).choose i x.val (cover x).choose_spec hx
  refine ⟨⟨col, ?_, fun x => (F (cover x).choose).positive ⟨x.val, (cover x).choose_spec⟩⟩,
    fun i x => agrees i (Opens.inclusion (inc i) x) x.property⟩
  intro j x
  obtain ⟨i, hx⟩ := cover x
  let V : Opens X := ⟨Subtype.val ⁻¹' (U i : Set M), (U i).isOpen.preimage continuous_subtype_val⟩
  let lift (z : V) : U i := ⟨z.val.val, z.property⟩
  have hlift : ContMDiff I I ∞ lift := by
    apply (ContMDiff.subtypeVal_comp_iff (U i) lift).mp
    exact (contMDiff_subtype_val (I := I) (U := X)).comp (contMDiff_subtype_val (U := V))
  change ContMDiffAt I I.tangent ∞ (fun z : X => (⟨z.val, col z j⟩ : TangentBundle I M)) x
  apply (contMDiffAt_subtype_iff (x := (⟨x, hx⟩ : V))).mp
  have heq : (fun z : V => (⟨z.val.val, col z.val j⟩ : TangentBundle I M)) =
      (fun z : V => (⟨(lift z).val, (F i).column (lift z) j⟩ : TangentBundle I M)) := by
    funext z
    rw [agrees i z.val z.property]
  rw [heq]
  exact ((F i).smooth j).comp hlift ⟨x, hx⟩

/-- Paste the supplied compact-side and collar-side frames on the original
puncture, retaining both restrictions and the literal reflected columns on
the specified open neighborhood of the entire held tail. -/
theorem existsFrame_eq_reflectedOnTail (T : MarkedEnd I p) {K V G : Opens M}
    (compact_in : K ≤ poleOpen p) (end_in : V ≤ poleOpen p)
    (cover : ∀ x : poleOpen p, x.val ∈ K ∨ x.val ∈ V)
    (compactFrame : PositiveTangentFrame T K) (endFrame : PositiveTangentFrame T V)
    (compatible : ∀ (x : M) (hk : x ∈ K) (hv : x ∈ V),
      compactFrame.column ⟨x, hk⟩ = endFrame.column ⟨x, hv⟩)
    (germ_in_end : G ≤ V) (germ_in_chart : G ≤ T.neighborhood)
    (holds_tail : T.heldTail ⊆ (G : Set M))
    (germ_columns : ∀ x : G, endFrame.column (Opens.inclusion germ_in_end x) =
      T.reflectedTangentColumn (Opens.inclusion germ_in_chart x)) :
    ∃ F : PositiveTangentFrame T (poleOpen p),
      (∀ x : K, F.column (Opens.inclusion compact_in x) = compactFrame.column x) ∧
      (∀ x : V, F.column (Opens.inclusion end_in x) = endFrame.column x) ∧
      T.heldTail ⊆ (G : Set M) ∧
      ∀ x : G, F.column (Opens.inclusion (germ_in_end.trans end_in) x) =
        T.reflectedTangentColumn (Opens.inclusion germ_in_chart x) := by
  let U : Bool → Opens M := fun i => if i then K else V
  let inc : ∀ i, U i ≤ poleOpen p
    | true => compact_in
    | false => end_in
  let F : (i : Bool) → PositiveTangentFrame T (U i)
    | true => compactFrame
    | false => endFrame
  obtain ⟨frame, hframe⟩ := existsPositiveTangentFrame_of_open_cover U inc
    (fun x => (cover x).elim (fun h => ⟨true, h⟩) (fun h => ⟨false, h⟩)) F (by
      intro i j x hi hj
      cases i <;> cases j
      · rfl
      · exact (compatible x hj hi).symm
      · exact compatible x hi hj
      · rfl)
  exact ⟨frame, hframe true, hframe false, holds_tail, fun x =>
    (hframe false (Opens.inclusion germ_in_end x)).trans (germ_columns x)⟩

end SmoothPoincare.QAF
