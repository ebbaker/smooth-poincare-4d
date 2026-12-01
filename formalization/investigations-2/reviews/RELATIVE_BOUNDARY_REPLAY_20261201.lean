import SmoothPoincare

/-! Independent E applications for Edward B. Baker III with OpenAI Codex
assistance, 1 December 2026, America/New_York. Starting checkout `6945e9e9`
with the simplex Stokes and projected first-cap working inputs. Lead selection
GPT-6.2 Astra/ultra, requested E routing GPT-6.2 Sol/ultra. Exact serving
settings unavailable. -/

noncomputable section

open AlgebraicTopology CategoryTheory CategoryTheory.Limits Convexity DifferentialGeometry
open DifferentialGeometry.Topology.SingularPair
open Filter InnerProductSpace MeasureTheory Metric Set
open scoped ContDiff ContinuousMap InnerProductSpace Manifold Simplicial Topology

namespace SmoothPoincare.MasterTwo.RelativeBoundaryReplay

universe u

section ActualChains

local notation "I₄" => (𝓡 4)

/-- The monomorphism premise on the original carrier gives a filling of the
specified smooth chain, starting from its actual continuous boundary. -/
theorem first_edition_smooth_filling_of_actual_boundary
    (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    (hinclusion : Mono (HomologicalComplex.homologyMap
      (smoothRealSingularInclusion I₄ M.Carrier) 2))
    (z : (smoothRealSingularChains I₄ M.Carrier).X 2)
    (c : (continuousRealSingularChains M.Carrier).X 3)
    (hboundary : (smoothRealSingularInclusion I₄ M.Carrier).f 2 z =
      (continuousRealSingularChains M.Carrier).d 3 2 c) :
    ∃ b : (smoothRealSingularChains I₄ M.Carrier).X 3,
      (smoothRealSingularChains I₄ M.Carrier).d 3 2 b = z :=
  (mono_smoothRealSingularHomologyMap_two_iff.mp hinclusion) z c hboundary

/-- On the original compact first-edition carrier, no smoothing or chart
replacement premise is needed to fill the prescribed smooth boundary. -/
theorem first_edition_compact_smooth_filling
    (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    (z : (smoothRealSingularChains I₄ M.Carrier).X 2)
    (c : (continuousRealSingularChains M.Carrier).X 3)
    (hboundary : (smoothRealSingularInclusion I₄ M.Carrier).f 2 z =
      (continuousRealSingularChains M.Carrier).d 3 2 c) :
    ∃ b : (smoothRealSingularChains I₄ M.Carrier).X 3,
      (smoothRealSingularChains I₄ M.Carrier).d 3 2 b = z := by
  exact (smoothBoundaryFillingTwo_of_compact (I := I₄) (M := M.Carrier)) z c hboundary

/-- On the same compact carrier, period detection alone fills the period
data and transfers the genuine sphere homology to smooth de Rham cohomology. -/
theorem first_edition_deRham_two_of_period_detection
    (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    (hdetect : ∀ (b : DifferentialForm I₄ M.Carrier 2), b.exteriorDerivative = 0 →
      (smoothRealSingularChains I₄ M.Carrier).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0 →
      ∃ a : DifferentialForm I₄ M.Carrier 1, a.exteriorDerivative = b) :
    IsZero (DifferentialForm.deRhamCohomology (IM := I₄) (M := M.Carrier) 2) := by
  obtain ⟨sphereType⟩ := M.homotopySphere
  exact ((compactDegreeTwoPeriodData_of_detection I₄ M.Carrier hdetect).isZero_deRham_two
    (isZero_compact_singularHomology_two sphereType compactPeriodRealCoefficients))

/-- A zero boundary of the rejected remainder suffices for projection to
fill the given boundary. A nonzero measured defect prevents that projection
itself from filling it. -/
theorem projection_boundary_controls (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    (z : (smoothRealSingularChains I₄ M.Carrier).X 2)
    (c : (continuousRealSingularChains M.Carrier).X 3)
    (hboundary : (smoothRealSingularInclusion I₄ M.Carrier).f 2 z =
      (continuousRealSingularChains M.Carrier).d 3 2 c) :
    let projectedBoundary := (smoothRealSingularChains I₄ M.Carrier).d 3 2
      (smoothRealSingularProjection I₄ M.Carrier 3 c)
    ((continuousRealSingularChains M.Carrier).d 3 2
        (nonsmoothRealSingularRemainder I₄ M.Carrier 3 c) = 0 → projectedBoundary = z) ∧
    (relativeBoundaryDefect I₄ M.Carrier c ≠ 0 → projectedBoundary ≠ z) := by
  dsimp only
  constructor
  · intro hremainder
    have h := (nonsmoothRealSingularRemainder_boundary_of_smooth_boundary I₄ M.Carrier c z hboundary).symm
    rw [hremainder] at h
    have hzero := congrArg (fun x => smoothRealSingularProjection I₄ M.Carrier 2 x) h
    rw [← ModuleCat.comp_apply, smoothRealSingularInclusion_comp_projection, ModuleCat.id_apply,
      map_zero] at hzero
    exact smooth_boundary_replacement_of_defect_zero I₄ M.Carrier c z hboundary hzero
  · intro hdefect heq
    exact hdefect (by rw [relativeBoundaryDefect_of_smooth_boundary I₄ M.Carrier c z hboundary,
      heq, sub_self])

/-- On a rejected tetrahedron with just faces 0 and 1 smooth, the defect
keeps the first face positively and the second negatively. -/
theorem actual_mixed_faces_have_opposite_signs (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    (σ : (TopCat.toSSet.obj (TopCat.of M.Carrier)) _⦋3⦌)
    (hσ : σ ∉ (smoothSingularSubcomplex I₄ M.Carrier).obj (Opposite.op ⦋3⦌))
    (h0 : (TopCat.toSSet.obj (TopCat.of M.Carrier)).δ 0 σ ∈
      (smoothSingularSubcomplex I₄ M.Carrier).obj (Opposite.op ⦋2⦌))
    (h1 : (TopCat.toSSet.obj (TopCat.of M.Carrier)).δ 1 σ ∈
      (smoothSingularSubcomplex I₄ M.Carrier).obj (Opposite.op ⦋2⦌))
    (h2 : (TopCat.toSSet.obj (TopCat.of M.Carrier)).δ 2 σ ∉
      (smoothSingularSubcomplex I₄ M.Carrier).obj (Opposite.op ⦋2⦌))
    (h3 : (TopCat.toSSet.obj (TopCat.of M.Carrier)).δ 3 σ ∉
      (smoothSingularSubcomplex I₄ M.Carrier).obj (Opposite.op ⦋2⦌)) :
    (TopCat.toSSet.obj (TopCat.of M.Carrier)).ιChainComplex (R := compactPeriodRealCoefficients.{u}) σ ≫
      relativeBoundaryDefect I₄ M.Carrier =
    (smoothSingularSubcomplex I₄ M.Carrier : SSet).ιChainComplex (R := compactPeriodRealCoefficients.{u})
      ⟨(TopCat.toSSet.obj (TopCat.of M.Carrier)).δ 0 σ, h0⟩ -
    (smoothSingularSubcomplex I₄ M.Carrier : SSet).ιChainComplex (R := compactPeriodRealCoefficients.{u})
      ⟨(TopCat.toSSet.obj (TopCat.of M.Carrier)).δ 1 σ, h1⟩ := by
  classical
  rw [simplex_comp_relativeBoundaryDefect_of_nonsmooth I₄ M.Carrier σ hσ]
  norm_num [Fin.sum_univ_four, h0, h1, h2, h3, sub_eq_add_neg]

/-- Even a repeated face of the very same tetrahedron cancels when its two
orders have opposite signs. The finite packet must compare all incidences. -/
theorem finite_repeated_faces_cancel (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    {T : Finset ((TopCat.toSSet.obj (TopCat.of M.Carrier)) _⦋3⦌)}
    {B : Finset ((smoothSingularSubcomplex I₄ M.Carrier : SSet) _⦋2⦌)}
    (F : FiniteSmoothTetrahedra I₄ M.Carrier T B) (σ : T)
    (h : (TopCat.toSSet.obj (TopCat.of M.Carrier)).δ 0 σ.val =
      (TopCat.toSSet.obj (TopCat.of M.Carrier)).δ 1 σ.val) :
    let S : SSet := smoothSingularSubcomplex I₄ M.Carrier
    S.ιChainComplex (R := compactPeriodRealCoefficients.{u}) (F.tetra σ) ≫
      (smoothRealSingularChains I₄ M.Carrier).d 3 2 =
      S.ιChainComplex (R := compactPeriodRealCoefficients.{u}) (S.δ 2 (F.tetra σ)) -
      S.ιChainComplex (R := compactPeriodRealCoefficients.{u}) (S.δ 3 (F.tetra σ)) := by
  dsimp only
  rw [SSet.ιChainComplex_d, Fin.sum_univ_four, F.commonFace σ σ 0 1 h]
  norm_num [sub_eq_add_neg]

/-- Keep the original bottom and each prescribed lateral face of a
tetrahedron cylinder on the same first-edition carrier. -/
theorem actual_tetrahedron_cylinder_extension (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    (f : simplexCylinderBoundary 3 → M.Carrier)
    (bottom : ContinuousOn f {p | p.val.2.val = 0})
    (lateral : ∀ i, ContinuousOn f {p | p.val.1.weights i = 0}) :
    ∃ F : C(ClosedSimplexCylinder 3, M.Carrier),
      (∀ x (h : x.2.val = 0), F x = f ⟨x, Or.inl h⟩) ∧
      (∀ x (i : Fin 4) (h : x.1.weights i = 0), F x = f ⟨x, Or.inr ⟨i, h⟩⟩) := by
  obtain ⟨F, hF⟩ := exists_simplexCylinder_extension_of_faces f bottom lateral
  exact ⟨F, fun x h => hF ⟨x, Or.inl h⟩, fun x i h => hF ⟨x, Or.inr ⟨i, h⟩⟩⟩

/-- The slanted face and the second coordinate face meet where neither of
them supplies a positive slack coordinate. Use vertex 1 for slack and
retain the given values on both original faces. -/
theorem vector_extension_on_slanted_and_coordinate_faces
    (c : Fin 3 → ℝ) (f g : (Fin 3 → ℝ) → PoleModel)
    (hSlack : 0 < barycentricWeights c (1 : Fin 4))
    (hSlanted : barycentricWeights c (0 : Fin 4) = 0)
    (hCoordinate : barycentricWeights c (2 : Fin 4) = 0)
    (hf : ContDiff ℝ ∞ f) (hg : ContDiff ℝ ∞ g)
    (hfg : EqOn f g ((reducedBarycentricSimplex 3) ∩
      {x | barycentricWeights x (0 : Fin 4) = 0 ∧ barycentricWeights x (2 : Fin 4) = 0})) :
    ∃ (W : Set (Fin 3 → ℝ)) (k : (Fin 3 → ℝ) → PoleModel),
      IsOpen W ∧ c ∈ W ∧ ContDiffOn ℝ ∞ k W ∧
      EqOn k f ((W ∩ reducedBarycentricSimplex 3) ∩ {x | barycentricWeights x (0 : Fin 4) = 0}) ∧
      EqOn k g ((W ∩ reducedBarycentricSimplex 3) ∩ {x | barycentricWeights x (2 : Fin 4) = 0}) := by
  let F : Fin 4 → (Fin 3 → ℝ) → PoleModel := fun i => if i = 0 then f else g
  let T : Finset (Fin 4) := {0, 2}
  have hT {i : Fin 4} (hi : i ∈ T) : i = 0 ∨ i = 2 := by simpa [T] using hi
  have hzero (i : Fin 4) (hi : i ∈ T) : barycentricWeights c i = 0 := by
    rcases hT hi with rfl | rfl
    exacts [hSlanted, hCoordinate]
  have hSmooth (i : Fin 4) (_ : i ∈ T) : ContDiffOn ℝ ∞ (F i) univ := by
    by_cases hi : i = 0
    · simpa [F, hi] using hf.contDiffOn (s := univ)
    · simpa [F, hi] using hg.contDiffOn (s := univ)
  have hCompat (i : Fin 4) (hi : i ∈ T) (j : Fin 4) (hj : j ∈ T) :
      EqOn (F i) (F j) (((univ ∩ univ) ∩ reducedBarycentricSimplex 3) ∩
        {x | barycentricWeights x i = 0 ∧ barycentricWeights x j = 0}) := by
    intro x hx
    rcases hT hi with rfl | rfl <;> rcases hT hj with rfl | rfl
    · rfl
    · simpa [F] using hfg ⟨hx.1.2, hx.2⟩
    · simpa [F] using (hfg ⟨hx.1.2, hx.2.2, hx.2.1⟩).symm
    · rfl
  obtain ⟨W, k, hW, hc, hk, _, heq⟩ := exists_contDiffOn_eqOn_reducedSimplexFaces
    c 1 T (fun _ => univ) F hSlack hzero (fun _ _ => isOpen_univ) (fun _ _ => mem_univ _) hSmooth hCompat
  exact ⟨W, k, hW, hc, hk, by simpa [F] using heq 0 (by simp [T]),
    by simpa [F] using heq 2 (by simp [T])⟩

/-- A tetrahedron whose four actual faces already extend smoothly can be
smoothed relative to all four boundary faces in the original carrier.
Inspect the four face equalities separately, including the slanted face. -/
theorem first_edition_tetrahedron_approximation_relative_to_faces
    (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (σ : (TopCat.toSSet.obj (TopCat.of M.Carrier)) _⦋3⦌)
    (embed : M.Carrier → F) (hEmbed : ContMDiff I₄ 𝓘(ℝ, F) ∞ embed)
    {U : Set F} (hU : IsOpen U) (r : F → M.Carrier)
    (hR : ContMDiffOn 𝓘(ℝ, F) I₄ ∞ r U)
    (hTube : range embed ⊆ U) (hLeft : Function.LeftInverse r embed)
    (hFaces : ∀ i : Fin 4, (TopCat.toSSet.obj (TopCat.of M.Carrier)).δ i σ ∈
      (smoothSingularSubcomplex I₄ M.Carrier).obj (Opposite.op ⦋2⦌)) :
    let X := TopCat.toSSet.obj (TopCat.of M.Carrier)
    ∃ τ : (smoothSingularSubcomplex I₄ M.Carrier : SSet) _⦋3⦌,
      X.δ 0 τ.val = X.δ 0 σ ∧ X.δ 1 τ.val = X.δ 1 σ ∧
      X.δ 2 τ.val = X.δ 2 σ ∧ X.δ 3 τ.val = X.δ 3 σ ∧
      (reducedContinuousSingularMap σ).HomotopicRel (reducedContinuousSingularMap τ.val)
        {x | x.val ∈ closedSimplexFaces 3} := by
  dsimp only
  obtain ⟨τ, ht, hom⟩ := exists_relative_smooth_singular_simplex (k := 2)
    σ hU embed hEmbed r hR hTube hLeft hFaces
  exact ⟨τ, ht 0, ht 1, ht 2, ht 3, hom⟩

/-- Use the relative approximation on a finite presentation with entirely
smooth two-faces, keeping the given ordinary boundary equality and weights. -/
theorem finite_chain_with_smooth_faces_replaces_prescribed_boundary
    (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (embed : M.Carrier → F) (hEmbed : ContMDiff I₄ 𝓘(ℝ, F) ∞ embed)
    {U : Set F} (hU : IsOpen U) (r : F → M.Carrier)
    (hR : ContMDiffOn 𝓘(ℝ, F) I₄ ∞ r U)
    (hTube : range embed ⊆ U) (hLeft : Function.LeftInverse r embed)
    (T : Finset ((TopCat.toSSet.obj (TopCat.of M.Carrier)) _⦋3⦌))
    (hFaces : ∀ (σ : T) (i : Fin 4), (TopCat.toSSet.obj (TopCat.of M.Carrier)).δ i σ.val ∈
      (smoothSingularSubcomplex I₄ M.Carrier).obj (Opposite.op ⦋2⦌))
    (a : (TopCat.toSSet.obj (TopCat.of M.Carrier)) _⦋3⦌ → compactPeriodRealCoefficients.{u})
    (z : (smoothRealSingularChains I₄ M.Carrier).X 2)
    (hBoundary : (continuousRealSingularChains M.Carrier).d 3 2
      (∑ σ ∈ T, ((TopCat.toSSet.obj (TopCat.of M.Carrier)).ιChainComplex
        (R := compactPeriodRealCoefficients.{u}) σ) (a σ)) =
        (smoothRealSingularInclusion I₄ M.Carrier).f 2 z) :
    ∃ c : (smoothRealSingularChains I₄ M.Carrier).X 3,
      (smoothRealSingularChains I₄ M.Carrier).d 3 2 c = z := by
  let S : SSet := smoothSingularSubcomplex I₄ M.Carrier
  obtain ⟨B, weights, hB⟩ := exists_finite_simplex_presentation S (n := 2) z
  obtain ⟨replacement⟩ := finiteSmoothTetrahedra_of_smooth_faces hU embed hEmbed r hR hTube hLeft T B hFaces
  refine ⟨∑ σ : T, (S.ιChainComplex (R := compactPeriodRealCoefficients.{u}) (replacement.tetra σ)) (a σ.val), ?_⟩
  exact (replacement.boundary_sum a weights (by rw [hB]; exact hBoundary)).trans hB

/-- A genuine continuous tetrahedron with a cusp in its interior and
unchanged affine values on its whole boundary. -/
private def cuspTetrahedron : (TopCat.toSSet.obj (TopCat.of ℝ)) _⦋3⦌ :=
  ((TopCat.of ℝ).toSSetObjEquiv _).symm
    ⟨fun x : StdSimplex ℝ (Fin 4) =>
      x.weights 1 + (∏ i : Fin 4, x.weights i) * abs (x.weights 1 - 1/4), by
      have hw (i : Fin 4) := StdSimplex.continuous_weights_apply ℝ i
      exact (hw 1).add ((continuous_finsetProd _ fun i _ => hw i).mul
        (((hw 1).sub continuous_const).abs))⟩

/-- For the concrete cusp, delete the zero weight in each singular face.
The product term vanishes and the original first-weight affine map survives. -/
private theorem cuspTetrahedron_face_is_smooth (i : Fin 4) :
    (TopCat.toSSet.obj (TopCat.of ℝ)).δ i cuspTetrahedron ∈
      (smoothSingularSubcomplex 𝓘(ℝ, ℝ) ℝ).obj (Opposite.op ⦋2⦌) := by
  let f (x : Fin 3 → ℝ) := simplexAmbientMap i.succAbove x (1 : Fin 4)
  have hf : ContDiff ℝ ∞ f := by
    dsimp [f, simplexAmbientMap]
    fun_prop
  refine ⟨univ, f, isOpen_univ, fun _ => mem_univ _, hf.contMDiff.contMDiffOn, ?_⟩
  intro x
  rw [TopCat.toSSetObjEquiv_δ_apply, cuspTetrahedron, Equiv.apply_symm_apply]
  let y := StdSimplex.map i.succAbove x
  have hy : y.weights i = 0 := by
    exact (congrFun (standardSimplex_face_weights i x) i).trans (Fin.insertNth_apply_same ..)
  have hp : ∏ j : Fin 4, y.weights j = 0 := Finset.prod_eq_zero (Finset.mem_univ i) hy
  change f x.weights = y.weights 1 + (∏ j : Fin 4, y.weights j) * abs (y.weights 1 - 1/4)
  rw [hp, zero_mul, add_zero]
  exact congrFun (simplexAmbientMap_weights i.succAbove x) 1

/-- Apply relative smoothing to the cusp itself in the given real target,
using the identity smooth retract. All four singular face maps persist. -/
theorem cusp_tetrahedron_smooths_relative_to_its_affine_faces :
    ∃ τ : (smoothSingularSubcomplex 𝓘(ℝ, ℝ) ℝ : SSet) _⦋3⦌,
      (∀ i : Fin 4, (TopCat.toSSet.obj (TopCat.of ℝ)).δ i τ.val =
        (TopCat.toSSet.obj (TopCat.of ℝ)).δ i cuspTetrahedron) ∧
      (reducedContinuousSingularMap cuspTetrahedron).HomotopicRel
        (reducedContinuousSingularMap τ.val) {x | x.val ∈ closedSimplexFaces 3} :=
  exists_relative_smooth_singular_simplex (k := 2) cuspTetrahedron
    (U := univ) isOpen_univ id contMDiff_id id contMDiff_id.contMDiffOn
    (subset_univ _) (fun _ => rfl) cuspTetrahedron_face_is_smooth

/-- Apply the local prism to a potentially nonzero, supported defect of
the original boundary equation, keeping the resulting boundary exact. -/
theorem supported_defect_repairs_original_boundary
    (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
    (z : (smoothRealSingularChains I₄ M.Carrier).X 2)
    (c : (continuousRealSingularChains M.Carrier).X 3)
    (hBoundary : (smoothRealSingularInclusion I₄ M.Carrier).f 2 z =
      (continuousRealSingularChains M.Carrier).d 3 2 c)
    {U : Set M.Carrier} (hU : SmoothLocalContraction I₄ U)
    (v : (smoothSupportedRealSingularChains I₄ M.Carrier U).X 2)
    (hDefect : (smoothSupportedRealSingularInclusion I₄ M.Carrier U).f 2 v =
      relativeBoundaryDefect I₄ M.Carrier c) :
    ∃ w : (smoothRealSingularChains I₄ M.Carrier).X 3,
      (smoothRealSingularChains I₄ M.Carrier).d 3 2 w = z :=
  smooth_boundary_replacement_of_supported_defect c z hBoundary hU v hDefect

/-- A smooth boundary supported in the actual radius-two convex model ball
can be filled there even when the supplied continuous filling is ambient. -/
theorem convex_ball_replaces_ambient_continuous_boundary (center : PoleModel)
    (z : (smoothSupportedRealSingularChains I₄ PoleModel (closedBall center 2)).X 2)
    (y : (continuousRealSingularChains PoleModel).X 3)
    (h : (continuousRealSingularChains PoleModel).d 3 2 y =
      (smoothSupportedRealSingularInclusion I₄ PoleModel (closedBall center 2) ≫
        smoothRealSingularInclusion I₄ PoleModel).f 2 z) :
    ∃ c : (smoothSupportedRealSingularChains I₄ PoleModel (closedBall center 2)).X 3,
      (smoothSupportedRealSingularChains I₄ PoleModel (closedBall center 2)).d 3 2 c = z ∧
      (continuousRealSingularChains PoleModel).d 3 2
        ((smoothSupportedRealSingularInclusion I₄ PoleModel (closedBall center 2) ≫
          smoothRealSingularInclusion I₄ PoleModel).f 3 c) =
        (continuousRealSingularChains PoleModel).d 3 2 y :=
  exists_smoothSupported_boundary_two_of_continuous_boundary
    (SmoothLocalContraction.ofConvex (closedBall center 2) center
      (mem_closedBall_self (by norm_num)) (convex_closedBall center 2)) z y h

end ActualChains

section OriginalCarrierInverse

local notation "I₄" => (𝓡 4)

variable (M : SmoothPoincare.OrientedHomotopyFourSphere.{u})
  {p : M.Carrier} [T2Space (TangentBundle I₄ M.Carrier)] [SigmaCompactSpace (poleOpen p)]
  [NoncompactSpace (poleOpen p)] {g : SmoothRiemannianMetric I₄ M.Carrier}
  {C : SmoothPoleChart I₄ M.Carrier p}
  {ν : DifferentialForm I₄ M.Carrier (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  {d : RiemannianHodgeContract I₄ g ν p s} {e : MarkedEndRadius I₄ C}
  {A : MarkedCartesianAtlas C e g}

set_option maxHeartbeats 800000 in
/-- The finite replacement premise feeds the original same-carrier inverse
at −1. The application keeps period detection and both weighted analytic
premises separate and tests the unique preimage of an arbitrary target. -/
theorem first_edition_relative_boundary_inverse_at_neg_one (N : MarkedFiniteAtlasNorms d A)
    (replace : ∀ (T : Finset ((TopCat.toSSet.obj (TopCat.of M.Carrier)) _⦋3⦌))
      (B : Finset ((smoothSingularSubcomplex I₄ M.Carrier : SSet) _⦋2⦌)),
        Nonempty (FiniteSmoothTetrahedra I₄ M.Carrier T B))
    (hdetect : ∀ (b : DifferentialForm I₄ M.Carrier 2), b.exteriorDerivative = 0 →
      (smoothRealSingularChains I₄ M.Carrier).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0 →
      ∃ a : DifferentialForm I₄ M.Carrier 1, a.exteriorDerivative = b)
    (fredholm : (-1 : ℝ) ∉ flatAngularExceptionalWeights → (N.complexOperator (-1)).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3/2 : ℝ) 1, -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e (-(3/2) : ℝ) ∧
      N.formalAdjointNullTests (-1) ⊆ N.formalAdjointNullTests (-(3/2) : ℝ))
    (F : PoleModel ≃L[ℝ] TangentSpace I₄ p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hFrame : (poleFrameBasis F).orientation = M.orientation.orientation p)
    (hVolume : d.poleTopOrientation = M.orientation.orientation p)
    (target : PoleGaugeL2Completion I₄ d e (-1)) :
    ∃! a : PoleGaugeSobolevCompletion I₄ e g (-1), markedGaugeRealization d e (-1) a = target := by
  obtain ⟨sphereType⟩ := M.homotopySphere
  have hpos := (d.poleTopOrientation_eq_iff M.orientation F hFrame).mp hVolume
  have hfill := smoothBoundaryFillingTwo_of_finite_replacement replace
  have hseg : (∀ σ ∈ uIcc (3/2 : ℝ) (-(-1)), -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e (-(3/2) : ℝ) ∧
      N.formalAdjointNullTests (-1) ⊆ N.formalAdjointNullTests (-(3/2) : ℝ) := by
    simpa only [neg_neg] using stability
  obtain ⟨E, hE⟩ := N.inverse_of_relative_boundary_on_normal_end (-1)
    (by norm_num) (by norm_num) fredholm hseg F hn ho hpos sphereType hfill hdetect
  have hRealization (a : PoleGaugeSobolevCompletion I₄ e g (-1)) :
      markedGaugeRealization d e (-1) a = E a := by
    exact congrArg (fun T : PoleGaugeSobolevCompletion I₄ e g (-1) →L[ℝ]
      PoleGaugeL2Completion I₄ d e (-1) => T a) hE.symm
  refine ⟨E.symm target, (hRealization _).trans (E.apply_symm_apply target), ?_⟩
  intro a ha
  exact E.injective ((hRealization a).symm.trans (ha.trans (E.apply_symm_apply target).symm))

set_option maxHeartbeats 800000 in
/-- The compact smoothing theorem now supplies the original carrier's
relative boundary argument. A target still needs primitive detection and
the two distinct analytic inputs for the original inverse at weight −1. -/
theorem first_edition_compact_inverse_at_neg_one (N : MarkedFiniteAtlasNorms d A)
    (hdetect : ∀ (b : DifferentialForm I₄ M.Carrier 2), b.exteriorDerivative = 0 →
      (smoothRealSingularChains I₄ M.Carrier).iCycles 2 ≫ integrateSmoothRealSingularChains b = 0 →
      ∃ a : DifferentialForm I₄ M.Carrier 1, a.exteriorDerivative = b)
    (fredholm : (-1 : ℝ) ∉ flatAngularExceptionalWeights → (N.complexOperator (-1)).IsFredholm)
    (stability : (∀ σ ∈ uIcc (3/2 : ℝ) 1, -σ ∉ flatAngularExceptionalWeights) →
      markedPrimalNullValues d e (-1) ⊆ markedPrimalNullValues d e (-(3/2) : ℝ) ∧
      N.formalAdjointNullTests (-1) ⊆ N.formalAdjointNullTests (-(3/2) : ℝ))
    (F : PoleModel ≃L[ℝ] TangentSpace I₄ p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (hFrame : (poleFrameBasis F).orientation = M.orientation.orientation p)
    (hVolume : d.poleTopOrientation = M.orientation.orientation p)
    (target : PoleGaugeL2Completion I₄ d e (-1)) :
    ∃! a : PoleGaugeSobolevCompletion I₄ e g (-1), markedGaugeRealization d e (-1) a = target := by
  obtain ⟨sphereType⟩ := M.homotopySphere
  have hpos := (d.poleTopOrientation_eq_iff M.orientation F hFrame).mp hVolume
  obtain ⟨E, hE⟩ := N.inverse_of_period_detection_on_normal_end (-1)
    (by norm_num) (by norm_num) fredholm (by simpa only [neg_neg] using stability)
    F hn ho hpos sphereType hdetect
  have hRealization (a : PoleGaugeSobolevCompletion I₄ e g (-1)) :
      markedGaugeRealization d e (-1) a = E a := by
    exact congrArg (fun T : PoleGaugeSobolevCompletion I₄ e g (-1) →L[ℝ]
      PoleGaugeL2Completion I₄ d e (-1) => T a) hE.symm
  refine ⟨E.symm target, (hRealization _).trans (E.apply_symm_apply target), ?_⟩
  intro a ha
  exact E.injective ((hRealization a).symm.trans (ha.trans (E.apply_symm_apply target).symm))

end OriginalCarrierInverse

section RoundSphereControl

open FirstOrderTwistor DifferentialGeometry.Topology.Manifold

local notation "V₅" => EuclideanSpace ℝ (Fin 5)
local instance : Fact (Module.finrank ℝ V₅ = 4 + 1) := ⟨by simp⟩

private def roundSphereAnchor : StandardFourSphere :=
  ⟨EuclideanSpace.single (0 : Fin 5) (1 : ℝ), by simp [EuclideanSpace.single]⟩

/-- The actual standard sphere has the smooth retraction data via the
usual radial direction on the open complement of the origin in ℝ⁵. -/
theorem roundSphere_relative_smoothing_data :
    let U : Set V₅ := {0}ᶜ
    let e : StandardFourSphere → V₅ := Subtype.val
    let r : V₅ → StandardFourSphere := sphereDirection roundSphereAnchor
    IsOpen U ∧ ContMDiff (𝓡 4) 𝓘(ℝ, V₅) ∞ e ∧
      ContMDiffOn 𝓘(ℝ, V₅) (𝓡 4) ∞ r U ∧ range e ⊆ U ∧ Function.LeftInverse r e := by
  dsimp only
  refine ⟨isOpen_compl_singleton, contMDiff_coe_sphere,
    contMDiffOn_sphereDirection (n := 4) roundSphereAnchor, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact ne_zero_of_mem_unit_sphere x
  · intro x
    simpa only [one_smul] using sphereDirection_pos_smul roundSphereAnchor x (show (0 : ℝ) < 1 by norm_num)

end RoundSphereControl

section PhysicalFrontier

open BoundaryAction

variable {H M : Type*} [MetricSpace H] [TopologicalSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin 3)) H] [IsManifold (𝓡 3) ∞ H]
  [ChartedSpace PoleModel M] [IsManifold (𝓡 4) ∞ M]
  [CompactSpace H] [Nonempty H] [MeasurableSpace H] [BorelSpace H]
  {D : PhysicalBoundary H} {C : EnclosingBoundaryCollar (M := M) D}

/-- Check both signs against the same actual frontier and original collar
two-form. These inputs state physical mean bounds; a pointwise adverse
evaluation alone would not supply the second input. -/
theorem fixed_frontier_positive_and_negative_means (S : EnclosingOutwardFrames C)
    (hH : IsZero (DifferentialForm.deRhamCohomology (IM := 𝓡 3) (M := H) 1)) :
    let outward : Prop := ∃ α : DifferentialForm (𝓡 4) C.collar 1,
      α.exteriorDerivative = C.primitive.exteriorDerivative ∧
      ∀ x, ∃ L : PoleModel,
        (∀ w, C.primitive.exteriorDerivative (C.boundary x) ![L, w] =
          α (C.boundary x) (fun _ => w)) ∧
        (0 : ℝ) < mfderiv (𝓡 4) 𝓘(ℝ) S.level (C.boundary x) L
    ((∀ μ : invariantProbabilities D.flow, 1/32 ≤ ∫ x, observable D x ∂(μ.val : Measure H)) →
      outward) ∧
    ((∃ μ : invariantProbabilities D.flow, (∫ x, observable D x ∂(μ.val : Measure H)) ≤ -1/64) →
      ¬ outward) := by
  dsimp only
  have h := S.positiveAction_iff_exists_outwardCollarPrimitive hH
  constructor
  · intro hpositive
    exact h.mp (fun μ => (by norm_num : (0 : ℝ) < 1/32).trans_le (hpositive μ))
  · rintro ⟨μ, hnegative⟩ hout
    exact (not_lt_of_ge (hnegative.trans (by norm_num))) (h.mpr hout μ)

end PhysicalFrontier

section MixedObservation

/-- The explicit narrow bump rectangle lies in the signed physical patch,
including its own boundary edges. -/
theorem original_chordal_direction_sign_on_bump_support {ρ φ : ℝ}
    (hρ : ρ ∈ Icc (7/64 : ℝ) (15/128)) (hφ : φ ∈ Icc (3/32 : ℝ) (7/64)) :
    -exteriorChordalPolarOperator ρ φ < 0 :=
  exteriorChordalPolarOperator_neg_on_patch ⟨by linarith [hρ.1], by linarith [hρ.2]⟩
    ⟨by linarith [hφ.1], by linarith [hφ.2]⟩

/-- Independently compare the rational energy reserve on the exterior
rectangle with the amount charged to the split residual estimate. -/
theorem unused_exterior_energy_rational_floor :
    (1 : ℝ) / 1000000 < (12/25)^2 * (9 * 1313 / 2147483648) := by norm_num

/-- For the same kernel on both B08 faces an exterior support reserve gives
a strictly positive gap, so zero is strictly inside the interval. -/
theorem b08_mixed_gap_from_unused_energy
    (K : PilotProductChart → ℝ) {E N a b p : ℝ}
    (hN : 0 < N) (hb : 0 < b) (hNorm : N ^ 2 = a ^ 2 + b ^ 2)
    (hp : p ^ 2 ≤ (E ^ 2 - 1/1000000) * b ^ 2)
    (hK : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace, 0 < K z)
    (hq : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      pilotProperPatchTrial z ^ 2 ≤ K z ^ 2 * a ^ 2) :
    ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      abs (p * pilotProperPatchTrial z / N ^ 2) <
        exteriorCoupledObservationRadius E (K z) N p (pilotProperPatchTrial z) := by
  intro z hz
  have hGap := exteriorCoupledObservation_gap_of_unused_energy hN hNorm
    (by norm_num : (0 : ℝ) ≤ 1/1000000) hp (hq z hz)
  have hPositive : (0 : ℝ) < K z ^ 2 * (1/1000000) * b ^ 2 / N ^ 2 := by
    have := hK z hz
    positivity
  apply abs_lt_of_sq_lt_sq (by linarith only [hGap, hPositive])
  unfold exteriorCoupledObservationRadius
  positivity

/-- Use the physical kernel pairing of the true retained readout on the two
given B08 faces. The mixed projected interval encloses both that readout and
zero under the three support orthogonalities. -/
theorem b08_actual_readout_and_zero_in_mixed_interval
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (cap ext R : V) (K : PilotProductChart → V) (retained : PilotProductChart → ℝ)
    (hCap : cap ≠ 0) (hSep : ⟪cap, ext⟫_ℝ = 0) (hResidual : ⟪cap, R⟫_ℝ = 0)
    (hKernel : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace, ⟪ext, K z⟫_ℝ = 0)
    (hRetained : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      retained z = ⟪K z, R⟫_ℝ)
    {z : PilotProductChart} (hz : z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace) :
    let N := ‖cap + ext‖
    let p := ⟪ext, R⟫_ℝ
    let q := ⟪cap, K z⟫_ℝ
    let radius := exteriorCoupledObservationRadius ‖R‖ ‖K z‖ N p q
    abs (retained z - p * q / N ^ 2) ≤ radius ∧ p * q / N ^ 2 - radius ≤ 0 ∧
      0 ≤ p * q / N ^ 2 + radius := by
  dsimp only
  obtain ⟨hActual, hZero⟩ :=
    exteriorCoupledObservation_disjointDirections cap ext R (K z) hCap hSep hResidual (hKernel z hz)
  rw [hRetained z hz]
  obtain ⟨hLower, hUpper⟩ := abs_le.mp hZero
  exact ⟨hActual, sub_nonpos.mpr hUpper, by linarith only [hLower]⟩

/-- In the original first-cap geometry the mixed direction can shift the
centre on both closed faces, with zero still in each projected interval.
The physical normalization and split support supply the two squared bounds. -/
theorem b08_mixed_centres_nonzero_but_enclose_zero
    (K : PilotProductChart → ℝ) {t P E N a b : ℝ}
    (hN : 0 < N) (ht : t ≠ 0) (hP : P ≠ 0)
    (hNorm : N ^ 2 = a ^ 2 + b ^ 2) (hp : (-t * P) ^ 2 ≤ E ^ 2 * b ^ 2)
    (hq : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      pilotProperPatchTrial z ^ 2 ≤ K z ^ 2 * a ^ 2) :
    ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      let q := pilotProperPatchTrial z
      let centre := -t * P * q / N ^ 2
      let radius := exteriorCoupledObservationRadius E (K z) N (-t * P) q
      centre ≠ 0 ∧ centre - radius ≤ 0 ∧ 0 ≤ centre + radius := by
  intro z hz
  dsimp only
  have hFrontier : z ∈ frontier pilotProperPatch := pilotProperPatch_frontier ▸ hz
  have hPositive := firstCapLocalizedTrial_half_lt z (frontier_subset_closure hFrontier)
  have hNonzero : pilotProperPatchTrial z ≠ 0 := by linarith
  have hEnclosure := exteriorCoupledObservation_absCentre_le_radius hN hNorm hp (hq z hz)
  obtain ⟨hLower, hUpper⟩ := abs_le.mp hEnclosure
  exact ⟨exteriorCoupledObservation_centre_ne_zero hN ht hP hNonzero,
    sub_nonpos.mpr hUpper, by linarith only [hLower]⟩

/-- A common sign and separate post-interpolation minima on the two actual
B08 faces cannot overcome projected intervals that each contain zero. This
also applies at their common corner. -/
theorem b08_mixed_signed_faces_still_fail
    (centre radius : PilotProductChart → ℝ) {ε diskMargin angularMargin charge : ℝ}
    (hSign : |ε| = 1)
    (hEnclosure : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace, |centre z| ≤ radius z)
    (hCharge : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace, radius z ≤ charge)
    (hDisk : ∀ z ∈ pilotProperPatchDiskFace, diskMargin ≤ ε * centre z)
    (hAngular : ∀ z ∈ pilotProperPatchAngularFace, angularMargin ≤ ε * centre z)
    {z : PilotProductChart} (hz : z ∈ pilotProperPatchCorner) :
    min diskMargin angularMargin - charge - 1/256 < 0 := by
  have hSigned : ∀ z ∈ pilotProperPatchDiskFace ∪ pilotProperPatchAngularFace,
      |ε * centre z| ≤ radius z := by
    intro w hw
    simpa only [abs_mul, hSign, one_mul] using hEnclosure w hw
  exact exteriorCoupledObservation_noStrictFaceMargin hSigned hCharge hDisk hAngular (Or.inl hz.1)

/-- With simultaneous saturation zero can be an interval endpoint. If the
pairings come from a common direction with overlapping supports, the split
assumptions need not hold and the projected interval can be strictly signed. -/
theorem mixed_norm_saturation_and_overlap_controls :
    exteriorCoupledObservationRadius 2 2 5 8 6 = (48 : ℝ) / 25 ∧
    exteriorCoupledObservationRadius 1 1 1 1 1 = 0 ∧
    ¬ ∃ a b : ℝ, 1 = a ^ 2 + b ^ 2 ∧ 1 ≤ b ^ 2 ∧ 1 ≤ a ^ 2 := by
  have hSat := (exteriorCoupledObservation_radius_eq_absCentre_iff
    (E := 2) (K := 2) (N := 5) (a := 3) (b := 4) (p := 8) (q := 6)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).mpr
      ⟨by norm_num, by norm_num⟩
  refine ⟨by norm_num at hSat ⊢; exact hSat,
    by norm_num [exteriorCoupledObservationRadius], ?_⟩
  rintro ⟨a, b, hn, hp, hq⟩
  linarith only [hn, hp, hq]

end MixedObservation

#check @EnclosingOutwardFrames.positiveAction_iff_exists_outwardCollarPrimitive
#check @SmoothBoundaryFillingTwo
#check @mono_smoothRealSingularHomologyMap_two_iff
#check @relativeBoundaryDefect
#check @simplex_comp_relativeBoundaryDefect_of_nonsmooth
#check @smooth_boundary_replacement_of_defect_zero
#check @smooth_boundary_replacement_of_supported_defect
#check @exists_finite_simplex_presentation
#check @FiniteSmoothTetrahedra.boundary_sum
#check @exists_simplexCylinder_extension_of_faces
#check @exists_contDiffOn_eqOn_reducedSimplexFaces
#check @exists_smooth_extension_of_smoothSingularFaces
#check @smoothRelativeApproximation_of_boundary_trace
#check @exists_relative_smooth_singular_simplex
#check @finiteSmoothTetrahedra_of_smooth_faces
#check @exists_smoothSupported_boundary_two_of_continuous_boundary
#check @smoothBoundaryFillingTwo_of_finite_replacement
#check @smoothBoundaryFillingTwo_of_compact
#check @mono_smoothRealSingularHomologyMap_two_of_compact
#check @compactDegreeTwoPeriodData_of_detection
#check @MarkedFiniteAtlasNorms.inverse_of_relative_boundary_on_normal_end
#check @MarkedFiniteAtlasNorms.inverse_of_period_detection_on_normal_end
#check @exteriorCoupledObservation_radiusSq_sub_centreSq
#check @exteriorCoupledObservation_absCentre_le_radius
#check @exteriorCoupledObservation_gap_of_unused_energy
#check @exteriorCoupledObservation_radius_eq_absCentre_iff
#check @exteriorCoupledObservation_centre_ne_zero
#check @exteriorCoupledObservation_disjointDirections
#check @exteriorCoupledObservation_noStrictFaceMargin
#check @exteriorChordalPolarOperator_neg_on_patch
#print axioms EnclosingOutwardFrames.positiveAction_iff_exists_outwardCollarPrimitive
#print axioms mono_smoothRealSingularHomologyMap_two_iff
#print axioms relativeBoundaryDefect
#print axioms simplex_comp_relativeBoundaryDefect_of_nonsmooth
#print axioms smooth_boundary_replacement_of_defect_zero
#print axioms smooth_boundary_replacement_of_supported_defect
#print axioms exists_finite_simplex_presentation
#print axioms FiniteSmoothTetrahedra.boundary_sum
#print axioms exists_simplexCylinder_extension_of_faces
#print axioms exists_contDiffOn_eqOn_reducedSimplexFaces
#print axioms exists_smooth_extension_of_smoothSingularFaces
#print axioms smoothRelativeApproximation_of_boundary_trace
#print axioms exists_relative_smooth_singular_simplex
#print axioms finiteSmoothTetrahedra_of_smooth_faces
#print axioms exists_smoothSupported_boundary_two_of_continuous_boundary
#print axioms smoothBoundaryFillingTwo_of_finite_replacement
#print axioms smoothBoundaryFillingTwo_of_compact
#print axioms mono_smoothRealSingularHomologyMap_two_of_compact
#print axioms compactDegreeTwoPeriodData_of_detection
#print axioms MarkedFiniteAtlasNorms.inverse_of_relative_boundary_on_normal_end
#print axioms MarkedFiniteAtlasNorms.inverse_of_period_detection_on_normal_end
#print axioms exteriorCoupledObservation_radiusSq_sub_centreSq
#print axioms exteriorCoupledObservation_absCentre_le_radius
#print axioms exteriorCoupledObservation_gap_of_unused_energy
#print axioms exteriorCoupledObservation_radius_eq_absCentre_iff
#print axioms exteriorCoupledObservation_centre_ne_zero
#print axioms exteriorCoupledObservation_disjointDirections
#print axioms exteriorCoupledObservation_noStrictFaceMargin
#print axioms exteriorChordalPolarOperator_neg_on_patch
#print axioms first_edition_smooth_filling_of_actual_boundary
#print axioms first_edition_compact_smooth_filling
#print axioms first_edition_deRham_two_of_period_detection
#print axioms projection_boundary_controls
#print axioms actual_mixed_faces_have_opposite_signs
#print axioms finite_repeated_faces_cancel
#print axioms actual_tetrahedron_cylinder_extension
#print axioms vector_extension_on_slanted_and_coordinate_faces
#print axioms first_edition_tetrahedron_approximation_relative_to_faces
#print axioms finite_chain_with_smooth_faces_replaces_prescribed_boundary
#print axioms cusp_tetrahedron_smooths_relative_to_its_affine_faces
#print axioms supported_defect_repairs_original_boundary
#print axioms convex_ball_replaces_ambient_continuous_boundary
#print axioms first_edition_relative_boundary_inverse_at_neg_one
#print axioms first_edition_compact_inverse_at_neg_one
#print axioms roundSphere_relative_smoothing_data
#print axioms fixed_frontier_positive_and_negative_means
#print axioms original_chordal_direction_sign_on_bump_support
#print axioms unused_exterior_energy_rational_floor
#print axioms b08_mixed_gap_from_unused_energy
#print axioms b08_actual_readout_and_zero_in_mixed_interval
#print axioms b08_mixed_centres_nonzero_but_enclose_zero
#print axioms b08_mixed_signed_faces_still_fail
#print axioms mixed_norm_saturation_and_overlap_controls

end SmoothPoincare.MasterTwo.RelativeBoundaryReplay
