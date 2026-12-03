import SmoothPoincare

/-! Public replay of formal 03 R11 / owner 19 R04, 3 December 2026.
For Edward B. Baker III with OpenAI Codex assistance. CRV E01 and the
R10 canonical charts are the geometric inputs. Selected Astra/ultra lead
and bounded Sol 6.2/ultra helpers. Realized execution telemetry unavailable. -/

open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold
namespace M2FCStabilizedTransportReplay

#check carveImageChartedSpace
#print axioms carveImageChartedSpace
#check carveImage_isManifold
#print axioms carveImage_isManifold
#check carveImageDiffeomorph
#print axioms carveImageDiffeomorph
#check carveImageDiffeomorph_val
#print axioms carveImageDiffeomorph_val
#check carveImageDiffeomorph_symm_val
#print axioms carveImageDiffeomorph_symm_val
#check carveImage_chartAt_apply
#print axioms carveImage_chartAt_apply
#check carveImage_contMDiff_val
#print axioms carveImage_contMDiff_val
#check carveImage_boundary
#print axioms carveImage_boundary
#check carveImage_boundary_val
#print axioms carveImage_boundary_val
#check carveRoundedDiffeomorph
#print axioms carveRoundedDiffeomorph
#check carveRoundedDiffeomorph_values
#print axioms carveRoundedDiffeomorph_values
#check carveRoundedDiffeomorph_mfderiv
#print axioms carveRoundedDiffeomorph_mfderiv
#check carveOrderedProductTransport
#print axioms carveOrderedProductTransport
#check carveOrderedProductRims
#print axioms carveOrderedProductRims
#check standardTwoCarveTransportedCollar
#print axioms standardTwoCarveTransportedCollar
#check standardTwoCarveTransportedCollar_eq_lift
#print axioms standardTwoCarveTransportedCollar_eq_lift
#check standardTwoCarveTransportedCollar_contMDiffOn
#print axioms standardTwoCarveTransportedCollar_contMDiffOn
#check standardTwoCarveTransportedCollar_inverse
#print axioms standardTwoCarveTransportedCollar_inverse
#check standardTwoCarveTransportedCollar_first
#print axioms standardTwoCarveTransportedCollar_first
#check standardTwoCarveTransportedCollar_second
#print axioms standardTwoCarveTransportedCollar_second
#check standardTwoCarveTransportedCollar_off_charts
#print axioms standardTwoCarveTransportedCollar_off_charts
#check standardTwoCarveTransportedCollar_flatten
#print axioms standardTwoCarveTransportedCollar_flatten
#check standardTwoCarveTransportedFlatten_unchanged
#print axioms standardTwoCarveTransportedFlatten_unchanged
#check standardTwoCarveTransportedCollar_faces
#print axioms standardTwoCarveTransportedCollar_faces
#check standardTwoCarveTransportedCollar_mem_exterior_iff
#print axioms standardTwoCarveTransportedCollar_mem_exterior_iff
#check standardTwoCarveTransportedCollar_boundary
#print axioms standardTwoCarveTransportedCollar_boundary
#check standardTwoCarveTransportedCollar_restrict
#print axioms standardTwoCarveTransportedCollar_restrict
#check CarveSignedMark
#print axioms CarveSignedMark
#check CarveInwardMark
#print axioms CarveInwardMark
#check carveInwardCollarPoint
#print axioms carveInwardCollarPoint
#check carveRoundedPieces
#print axioms carveRoundedPieces
#check carveRoundedPieces_image
#print axioms carveRoundedPieces_image
#check carveRoundedPieces_graph
#print axioms carveRoundedPieces_graph
#check CarveInwardCollarImage
#print axioms CarveInwardCollarImage
#check carveCollarSeam
#print axioms carveCollarSeam
#check carveCollarExtension
#print axioms carveCollarExtension
#check carveCollarExtension_compact
#print axioms carveCollarExtension_compact
#check carveCollarExtension_signed
#print axioms carveCollarExtension_signed
#check carveCollarExtension_seam
#print axioms carveCollarExtension_seam
#check carveCollarExtension_compact_iff
#print axioms carveCollarExtension_compact_iff
#check carvePlacedDiffeomorph
#print axioms carvePlacedDiffeomorph
#check carveSignedChartChange
#print axioms carveSignedChartChange
#check carveSignedChartChange_mark
#print axioms carveSignedChartChange_mark
#check carveProduct_normal_frame
#print axioms carveProduct_normal_frame

-- A real four-dimensional diffeomorphism carries the entire first chart
-- into the second standard patch, with its original phase and parameter.
private noncomputable def swapPlanes : (ℂ × ℂ) ≃ₘ[ℝ] (ℂ × ℂ) :=
  (ContinuousLinearEquiv.prodComm ℝ ℂ ℂ).toDiffeomorph

example (θ w : ℂ) :
    swapPlanes (roundedCarveFirstAttachment θ w) = roundedCarveSecondAttachment θ w ∧
    swapPlanes.symm (roundedCarveSecondAttachment θ w) = roundedCarveFirstAttachment θ w :=
  ⟨rfl, rfl⟩

-- At every phase and normal parameter in the first chart the two target
-- choices differ. Even their enlarged patches are disjoint.
example {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) :
    swapPlanes (roundedCarveFirstAttachment θ w) ≠ roundedCarveFirstAttachment θ w := by
  intro he
  have h := (roundedCarveSecondAttachment_margin hθ hw).1
  change roundedCarveSecondAttachment θ w = _ at he
  rw [he] at h
  exact (standardCarveDirectionLevel_charts_disjoint (standardCarveFirstChartPoint θ w hθ hw 0))
    ⟨(roundedCarveFirstAttachment_margin hθ hw).1, h⟩

-- The entire signed first-chart lift is carried into the second physical
-- patch, and reading back through the inverse recovers the same first patch.
example {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) (s : ℝ) :
    let q := standardRoundedCarve.shellExpand (w, -s)
    standardTwoCarveTransportedCollar swapPlanes id (roundedCarveFirstAttachment θ w, s) =
      (1 + q.2) • roundedCarveSecondAttachment θ q.1 ∧
    swapPlanes.symm (standardTwoCarveTransportedCollar swapPlanes id
      (roundedCarveFirstAttachment θ w, s)) = (1 + q.2) • roundedCarveFirstAttachment θ q.1 := by
  dsimp only
  rw [standardTwoCarveTransportedCollar_first swapPlanes id hθ hw s]
  exact ⟨rfl, rfl⟩

-- At the proper cocore rim (z,w)=(0,1), the two real normal frame
-- vectors land in the second complex plane. Read them back from the same
-- transported slice; the coordinate w stays fixed on the old belt face.
example (v : ℂ) :
    fderiv ℝ (fun z : ℂ ↦ swapPlanes (z, 1)) 0 v = (0, v) ∧
    fderiv ℝ (fun z : ℂ ↦ swapPlanes.symm (swapPlanes (z, 1))) 0 v = (v, 0) := by
  have h₀ := hasFDerivAt_const (𝕜 := ℝ) (x := (0 : ℂ)) (1 : ℂ)
  have h₁ := hasFDerivAt_id (𝕜 := ℝ) (0 : ℂ)
  constructor
  · exact congrArg (fun f : ℂ →L[ℝ] ℂ × ℂ ↦ f v) (h₀.prodMk h₁).fderiv
  · exact congrArg (fun f : ℂ →L[ℝ] ℂ × ℂ ↦ f v) (h₁.prodMk h₀).fderiv

-- One map on both sides of the zero slice, with opposite compact membership.
example (x : {z : ℂ × ℂ // ‖z.1‖ ^ 2 + ‖z.2‖ ^ 2 = 1}) :
    let T := ((swapPlanes ∘ id) ∘ standardCarveDirectionLevelPhysical) '' standardTwoCarveExterior
    standardTwoCarveTransportedCollar swapPlanes id (x.val, 1/128) ∈ T ∧
      standardTwoCarveTransportedCollar swapPlanes id (x.val, -(1/128)) ∉ T := by
  constructor
  · exact (standardTwoCarveTransportedCollar_mem_exterior_iff swapPlanes id
      Function.injective_id (x, 1/128) (by change |(1/128 : ℝ)| < 1/64; norm_num)).2 (by norm_num)
  · intro h
    have := (standardTwoCarveTransportedCollar_mem_exterior_iff swapPlanes id
      Function.injective_id (x, -(1/128)) (by change |-(1/128 : ℝ)| < 1/64; norm_num)).1 h
    norm_num at this

end M2FCStabilizedTransportReplay
