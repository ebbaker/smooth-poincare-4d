import SmoothPoincare.MasterTwo.WeightedAtlasRealization
import Mathlib.Analysis.Normed.Operator.Compact.Basic
import Mathlib.Analysis.SpecificLimits.Normed

/-! # Cutoff gluing at one weight of the marked gauge operator
Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
The core and cylinder analysis is expressed by local inverse and commutator
inputs on the same completed operator. -/

noncomputable section
open ContinuousLinearMap DifferentialGeometry Set
open scoped ContDiff Manifold Topology LinearMap.FiniteRangeSetoid

namespace SmoothPoincare.MasterTwo

section CompactErrors

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]

private theorem finiteRange_of_complexProjection (W : Submodule ℝ F) [FiniteDimensional ℝ W] :
    (hilbertComplexOperator W.starProjection).toLinearMap.HasFiniteRange := by
  let restrict : (F →L[ℝ] ℂ) →ₗ[ℂ] (W →L[ℝ] ℂ) :=
    { toFun f := f.comp W.subtypeL
      map_add' _ _ := rfl
      map_smul' _ _ := rfl }
  let lift : (W →L[ℝ] ℂ) →ₗ[ℂ] (F →L[ℝ] ℂ) :=
    { toFun f := f.comp W.orthogonalProjectionOnto
      map_add' _ _ := rfl
      map_smul' _ _ := rfl }
  have hAdj : W.starProjection.adjoint = W.starProjection :=
    isSelfAdjoint_iff_isSymmetric.mpr W.starProjection_isSymmetric
  have hEq : (hilbertComplexOperator W.starProjection).toLinearMap = lift.comp restrict := by
    ext f x
    change f (W.starProjection.adjoint x) = f (W.starProjection x)
    rw [hAdj]
  let : Module.Finite ℂ (W →L[ℝ] ℂ) := Module.Finite.of_restrictScalars_finite ℝ ℂ _
  rw [hEq]
  exact LinearMap.HasFiniteRange.of_finite_dom.comp_right restrict

/-- Compact errors into the actual Riesz complexification admit finite-rank
operator norm approximations, using a real orthogonal projection in both components. -/
theorem exists_finiteRange_near_complexified_compact (K : E →L[ℂ] (F →L[ℝ] ℂ))
    (hK : IsCompactOperator K) {ε : ℝ} (hε : 0 < ε) :
    ∃ L : E →L[ℂ] (F →L[ℝ] ℂ), L.toLinearMap.HasFiniteRange ∧ ‖K - L‖ < ε := by
  classical
  obtain ⟨S, hS, hKS⟩ := hK.image_closedBall_subset_compact 1
  obtain ⟨t, _, ht, hcover⟩ := hS.finite_cover_balls (show 0 < ε / 3 by positivity)
  choose u v huv using (fun f : F →L[ℝ] ℂ => hilbertComplexPair_surjective f)
  let W := Submodule.span ℝ (u '' t ∪ v '' t)
  let : FiniteDimensional ℝ W := FiniteDimensional.span_of_finite ℝ ((ht.image u).union (ht.image v))
  let P := hilbertComplexOperator W.starProjection
  have hP (f : F →L[ℝ] ℂ) : ‖P f‖ ≤ ‖f‖ := by
    change ‖f.comp W.starProjection.adjoint‖ ≤ ‖f‖
    have hAdj : ‖W.starProjection.adjoint‖ = ‖W.starProjection‖ :=
      ContinuousLinearMap.adjoint.norm_map W.starProjection
    calc
      _ ≤ ‖f‖ * ‖W.starProjection.adjoint‖ := opNorm_comp_le _ _
      _ ≤ ‖f‖ := by rw [hAdj]; exact mul_le_of_le_one_right (norm_nonneg _) W.starProjection_norm_le
  have hfix (f : F →L[ℝ] ℂ) (hf : f ∈ t) : P f = f := by
    have huW : u f ∈ W := Submodule.subset_span (Or.inl ⟨f, hf, rfl⟩)
    have hvW : v f ∈ W := Submodule.subset_span (Or.inr ⟨f, hf, rfl⟩)
    rw [← huv f, show P = hilbertComplexOperator W.starProjection from rfl,
      hilbertComplexOperator_pair, Submodule.starProjection_eq_self_iff.mpr huW,
      Submodule.starProjection_eq_self_iff.mpr hvW]
  refine ⟨P.comp K, (finiteRange_of_complexProjection W).comp_right K.toLinearMap, ?_⟩
  have hbound : ‖K - P.comp K‖ ≤ 2 * (ε / 3) := by
    apply opNorm_le_of_unit_norm (by positivity)
    intro x hx
    have hxS : K x ∈ S := hKS ⟨x, by simp [Metric.mem_closedBall, dist_zero_right, hx], rfl⟩
    obtain ⟨f, hf, hxf⟩ := mem_iUnion₂.mp (hcover hxS)
    have hdist : ‖K x - f‖ < ε / 3 := by simpa [Metric.mem_ball, dist_eq_norm] using hxf
    change ‖K x - P (K x)‖ ≤ _
    calc
      ‖K x - P (K x)‖ = ‖(K x - f) - P (K x - f)‖ := by rw [map_sub, hfix f hf]; congr 1; abel
      _ ≤ ‖K x - f‖ + ‖P (K x - f)‖ := norm_sub_le _ _
      _ ≤ 2 * (ε / 3) := by linarith [hP (K x - f)]
  exact hbound.trans_lt (by linarith)

private theorem complexified_id_add_compact_fredholm (K : (F →L[ℝ] ℂ) →L[ℂ] (F →L[ℝ] ℂ))
    (hK : IsCompactOperator K) : (1 + K).IsFredholm := by
  obtain ⟨L, hL, hsmall⟩ := exists_finiteRange_near_complexified_compact K hK zero_lt_one
  have hU : IsUnit (1 + (K - L)) := by
    have hn : ‖-(K - L)‖ < 1 := (norm_neg _).trans_lt hsmall
    have he : 1 - -(K - L) = 1 + (K - L) := by abel
    rw [← he]
    exact isUnit_one_sub_of_norm_lt_one (x := -(K - L)) hn
  have hB := isUnit_iff_bijective.mp hU
  have hFred : (1 + (K - L)).IsFredholm := (ContinuousLinearEquiv.ofBijective (1 + (K - L))
    (LinearMap.ker_eq_bot.mpr hB.1) (LinearMap.range_eq_top.mpr hB.2)).isFredholm
  have he : 1 + (K - L) + L = 1 + K := by abel
  rw [← he]
  exact hFred.add_hasFiniteRange hL

end CompactErrors

section LocalGluing

variable {E F U V : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F] [NormedAddCommGroup U] [NormedSpace ℂ U]
  [NormedAddCommGroup V] [NormedSpace ℂ V]

/-- Localized model operators and their two cutoff commutators. The two compact
model errors vanish for an exact inverse on the full comparison cylinder. -/
structure MarkedLocalParametrix (T : E →L[ℂ] F) (U V : Type*)
    [NormedAddCommGroup U] [NormedSpace ℂ U] [NormedAddCommGroup V] [NormedSpace ℂ V] where
  sourceCut : E →L[ℂ] U
  targetCut : F →L[ℂ] V
  sourceExtend : U →L[ℂ] E
  targetExtend : V →L[ℂ] F
  model : U →L[ℂ] V
  solve : V →L[ℂ] U
  leftModelError : IsCompactOperator (solve.comp model - (1 : U →L[ℂ] U))
  rightModelError : IsCompactOperator (model.comp solve - (1 : V →L[ℂ] V))
  cutCommutator : IsCompactOperator (targetCut.comp T - model.comp sourceCut)
  extendCommutator : IsCompactOperator (T.comp sourceExtend - targetExtend.comp model)

namespace MarkedLocalParametrix

/-- Cut and extend an exactly invertible local comparison. Only the cutoff
commutators need a compactness argument. -/
def ofEquiv {T : E →L[ℂ] F} (B : U ≃L[ℂ] V)
    (sourceCut : E →L[ℂ] U) (targetCut : F →L[ℂ] V)
    (sourceExtend : U →L[ℂ] E) (targetExtend : V →L[ℂ] F)
    (cutCommutator : IsCompactOperator (targetCut.comp T - B.toContinuousLinearMap.comp sourceCut))
    (extendCommutator : IsCompactOperator (T.comp sourceExtend - targetExtend.comp B.toContinuousLinearMap)) :
    MarkedLocalParametrix T U V where
  sourceCut := sourceCut
  targetCut := targetCut
  sourceExtend := sourceExtend
  targetExtend := targetExtend
  model := B.toContinuousLinearMap
  solve := B.symm.toContinuousLinearMap
  leftModelError := by
    have he : B.symm.toContinuousLinearMap.comp B.toContinuousLinearMap = 1 := by ext; simp
    rw [he, sub_self]
    exact isCompactOperator_zero
  rightModelError := by
    have he : B.toContinuousLinearMap.comp B.symm.toContinuousLinearMap = 1 := by ext; simp
    rw [he, sub_self]
    exact isCompactOperator_zero
  cutCommutator := cutCommutator
  extendCommutator := extendCommutator

variable {T : E →L[ℂ] F} (B : MarkedLocalParametrix T U V)

/-- Localize the input, apply the local inverse, and return to the original source. -/
def gluedPiece : F →L[ℂ] E := B.sourceExtend.comp (B.solve.comp B.targetCut)

private theorem left_error :
    IsCompactOperator (B.gluedPiece.comp T - B.sourceExtend.comp B.sourceCut) := by
  have he : B.gluedPiece.comp T - B.sourceExtend.comp B.sourceCut =
      (B.sourceExtend.comp B.solve).comp (B.targetCut.comp T - B.model.comp B.sourceCut) +
        B.sourceExtend.comp ((B.solve.comp B.model - (1 : U →L[ℂ] U)).comp B.sourceCut) := by
    ext x
    simp [gluedPiece]
  rw [he]
  exact (B.cutCommutator.clm_comp (B.sourceExtend.comp B.solve)).add
    ((B.leftModelError.comp_clm B.sourceCut).clm_comp B.sourceExtend)

private theorem right_error :
    IsCompactOperator (T.comp B.gluedPiece - B.targetExtend.comp B.targetCut) := by
  have he : T.comp B.gluedPiece - B.targetExtend.comp B.targetCut =
      (T.comp B.sourceExtend - B.targetExtend.comp B.model).comp (B.solve.comp B.targetCut) +
        B.targetExtend.comp ((B.model.comp B.solve - (1 : V →L[ℂ] V)).comp B.targetCut) := by
    ext x
    simp [gluedPiece]
  rw [he]
  exact (B.extendCommutator.comp_clm (B.solve.comp B.targetCut)).add
    ((B.rightModelError.comp_clm B.targetCut).clm_comp B.targetExtend)

end MarkedLocalParametrix

variable [CompleteSpace U]

/-- A fixed cylinder inverse absorbs a localized coefficient error that is small
in its graph norm. Applied on the full cylinder before cutoff gluing. -/
theorem bijective_comparison_add_of_small (B : U ≃L[ℂ] V) (P : U →L[ℂ] V)
    (hP : ‖B.symm.toContinuousLinearMap.comp P‖ < 1) :
    Function.Bijective (B.toContinuousLinearMap + P) := by
  have hU : IsUnit (1 + B.symm.toContinuousLinearMap.comp P) := by
    simpa [sub_neg_eq_add] using isUnit_one_sub_of_norm_lt_one
      (x := -(B.symm.toContinuousLinearMap.comp P)) (by simpa using hP)
  have hc : B.toContinuousLinearMap.comp (1 + B.symm.toContinuousLinearMap.comp P) =
      B.toContinuousLinearMap + P := by ext x; simp
  rw [← hc]
  exact B.bijective.comp (isUnit_iff_bijective.mp hU)

end LocalGluing

section FredholmGluing

variable {E F U₀ V₀ U₁ V₁ : Type*}
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [CompleteSpace F]
  [NormedAddCommGroup U₀] [NormedSpace ℂ U₀] [NormedAddCommGroup V₀] [NormedSpace ℂ V₀]
  [NormedAddCommGroup U₁] [NormedSpace ℂ U₁] [NormedAddCommGroup V₁] [NormedSpace ℂ V₁]

private theorem fredholm_of_localParametrices
    (T : (E →L[ℝ] ℂ) →L[ℂ] (F →L[ℝ] ℂ))
    (core : MarkedLocalParametrix T U₀ V₀) (cylinder : MarkedLocalParametrix T U₁ V₁)
    (sourcePartition : core.sourceExtend.comp core.sourceCut +
      cylinder.sourceExtend.comp cylinder.sourceCut = 1)
    (targetPartition : core.targetExtend.comp core.targetCut +
      cylinder.targetExtend.comp cylinder.targetCut = 1) : T.IsFredholm := by
  let P := core.gluedPiece + cylinder.gluedPiece
  have hleft : IsCompactOperator (P.comp T - (1 : (E →L[ℝ] ℂ) →L[ℂ] (E →L[ℝ] ℂ))) := by
    have he : P.comp T - 1 =
        (core.gluedPiece.comp T - core.sourceExtend.comp core.sourceCut) +
          (cylinder.gluedPiece.comp T - cylinder.sourceExtend.comp cylinder.sourceCut) := by
      rw [← sourcePartition, show P = core.gluedPiece + cylinder.gluedPiece from rfl, add_comp]
      abel
    rw [he]
    exact core.left_error.add cylinder.left_error
  have hright : IsCompactOperator (T.comp P - (1 : (F →L[ℝ] ℂ) →L[ℂ] (F →L[ℝ] ℂ))) := by
    have he : T.comp P - 1 =
        (T.comp core.gluedPiece - core.targetExtend.comp core.targetCut) +
          (T.comp cylinder.gluedPiece - cylinder.targetExtend.comp cylinder.targetCut) := by
      rw [← targetPartition, show P = core.gluedPiece + cylinder.gluedPiece from rfl, comp_add]
      abel
    rw [he]
    exact core.right_error.add cylinder.right_error
  have hLP : (P.comp T).IsFredholm := by
    have he : 1 + (P.comp T - 1) = P.comp T := by abel
    exact he ▸ complexified_id_add_compact_fredholm _ hleft
  have hRP : (T.comp P).IsFredholm := by
    have he : 1 + (T.comp P - 1) = T.comp P := by abel
    exact he ▸ complexified_id_add_compact_fredholm _ hright
  obtain ⟨L, hL⟩ := hLP.exists_isQuasiInverse
  obtain ⟨R, hR⟩ := hRP.exists_isQuasiInverse
  let l := (L.comp P).toLinearMap
  let r := (P.comp R).toLinearMap
  have hl : l.IsLeftQuasiInverse T.toLinearMap := hL.1
  have hr : r.IsRightQuasiInverse T.toLinearMap := hR.2
  have hlr : l ≈ r := calc
    l = l ∘ₗ LinearMap.id := by simp
    _ ≈ l ∘ₗ (T.toLinearMap ∘ₗ r) := by grw [hr.equiv]
    _ = (l ∘ₗ T.toLinearMap) ∘ₗ r := rfl
    _ ≈ LinearMap.id ∘ₗ r := by grw [hl.equiv]
    _ = r := by simp
  exact IsFredholm.of_isQuasiInverse (v := L.comp P) ⟨hl, hr.congr hlr (Setoid.refl _)⟩

end FredholmGluing

section Marked

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} [SigmaCompactSpace (poleOpen p)]
  {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I g ν p s} {e : MarkedEndRadius I C}
  {A : MarkedCartesianAtlas C e g}
  {U₀ V₀ U₁ V₁ : Type*}
  [NormedAddCommGroup U₀] [NormedSpace ℂ U₀] [NormedAddCommGroup V₀] [NormedSpace ℂ V₀]
  [NormedAddCommGroup U₁] [NormedSpace ℂ U₁] [NormedAddCommGroup V₁] [NormedSpace ℂ V₁]

/-- Fredholmness at one weight of the original complex marked operator from a
compact-core parametrix, a full-cylinder parametrix and compact cutoff commutators. -/
theorem MarkedFiniteAtlasNorms.complexOperator_fredholm_of_localParametrices
    (N : MarkedFiniteAtlasNorms d A) (δ : ℝ)
    (core : MarkedLocalParametrix (N.complexOperator δ) U₀ V₀)
    (cylinder : MarkedLocalParametrix (N.complexOperator δ) U₁ V₁)
    (sourcePartition : core.sourceExtend.comp core.sourceCut +
      cylinder.sourceExtend.comp cylinder.sourceCut = 1)
    (targetPartition : core.targetExtend.comp core.targetCut +
      cylinder.targetExtend.comp cylinder.targetCut = 1) :
    (N.complexOperator δ).IsFredholm :=
  fredholm_of_localParametrices (N.complexOperator δ) core cylinder sourcePartition targetPartition

end Marked

end SmoothPoincare.MasterTwo
