import SmoothPoincare

/-! # M2F-C independent partial-carve replay

Prepared for Edward B. Baker III with OpenAI Codex assistance on 3 December 2026.
Owner 19-B01 and E01, opening checkout `d1485f68`. Bounded routing was Sol 6.2/ultra.
Independent serving telemetry is unavailable. These tests use the public
`SmoothPoincare` import, concrete finite labelled slots, and the unrounded
marked cocore carrier.
-/

open SmoothPoincare.MasterTwo SmoothPoincare.QAF
open PartialCarveSide (upper lower)

namespace M2FCPartialCarveReplay

#check PartialCarveSide
#print axioms PartialCarveSide
#check PartialCarveSide.other
#print axioms PartialCarveSide.other
#check partialCarveIntactPairs
#print axioms partialCarveIntactPairs
#check partialCarveSinglePairs
#print axioms partialCarveSinglePairs
#check partialCarveFullPairs
#print axioms partialCarveFullPairs
#check partialCarveSurvivors
#print axioms partialCarveSurvivors
#check partialCarveSwapSide
#print axioms partialCarveSwapSide

#check partialCarve_pairPartition
#print axioms partialCarve_pairPartition
#check partialCarve_pairCounts
#print axioms partialCarve_pairCounts
#check partialCarve_survivorCount
#print axioms partialCarve_survivorCount
#check partialCarve_swapSide_survivors
#print axioms partialCarve_swapSide_survivors
#check partialCarve_swapSinglePair
#print axioms partialCarve_swapSinglePair
#check partialCarve_control_emptyFamily
#print axioms partialCarve_control_emptyFamily
#check partialCarve_control_onePair_neither
#print axioms partialCarve_control_onePair_neither
#check partialCarve_control_onePair_upper
#print axioms partialCarve_control_onePair_upper
#check partialCarve_control_onePair_lower
#print axioms partialCarve_control_onePair_lower
#check partialCarve_control_onePair_both
#print axioms partialCarve_control_onePair_both

private def counts {ι : Type} [Fintype ι] [DecidableEq ι]
    (carved : Finset (ι × PartialCarveSide)) : ℕ × ℕ × ℕ × ℕ :=
  ((partialCarveIntactPairs carved).card, (partialCarveSinglePairs carved).card,
    (partialCarveFullPairs carved).card, (partialCarveSurvivors carved).card)

-- Empty family and all four choices on one labelled pair.
example : counts (∅ : Finset (Fin 0 × PartialCarveSide)) = (0, 0, 0, 0) := by decide
example : counts (∅ : Finset (Fin 1 × PartialCarveSide)) = (1, 0, 0, 2) := by decide
example : counts ({(0, upper)} : Finset (Fin 1 × PartialCarveSide)) = (0, 1, 0, 1) := by decide
example : counts ({(0, lower)} : Finset (Fin 1 × PartialCarveSide)) = (0, 1, 0, 1) := by decide
example : counts ({(0, upper), (0, lower)} : Finset (Fin 1 × PartialCarveSide)) =
    (0, 0, 1, 0) := by decide

example : partialCarveSurvivors ({(0, upper)} : Finset (Fin 1 × PartialCarveSide)) =
    {(0, lower)} := by decide
example : partialCarveSurvivors ({(0, lower)} : Finset (Fin 1 × PartialCarveSide)) =
    {(0, upper)} := by decide

-- The same number of removals distributed across different pairs changes the
-- pair counts while preserving the residual handle count.
private def together : Finset (Fin 3 × PartialCarveSide) := {(1, upper), (1, lower)}
private def across : Finset (Fin 3 × PartialCarveSide) := {(0, lower), (2, upper)}

example : counts together = (2, 0, 1, 4) := by decide
example : counts across = (1, 2, 0, 4) := by decide
example : partialCarveFullPairs together = {1} := by decide
example : partialCarveSinglePairs across = {0, 2} := by decide
example : partialCarveSurvivors across = {(0, upper), (1, upper), (1, lower), (2, lower)} := by decide

-- One example with all three pair types and one opposite-labelled single.
private def mixed : Finset (Fin 4 × PartialCarveSide) :=
  {(0, upper), (1, upper), (1, lower), (2, lower)}

example : counts mixed = (1, 2, 1, 4) := by decide
example : partialCarveIntactPairs mixed = {3} := by decide
example : partialCarveSinglePairs mixed = {0, 2} := by decide
example : partialCarveFullPairs mixed = {1} := by decide
example : partialCarveSurvivors mixed = {(0, lower), (2, upper), (3, upper), (3, lower)} := by decide
example : counts (partialCarveSwapSide mixed 0 upper) = (1, 2, 1, 4) := by decide
example : partialCarveSurvivors (partialCarveSwapSide mixed 0 upper) =
    {(0, upper), (2, upper), (3, upper), (3, lower)} := by decide
example : partialCarveSwapSide (partialCarveSwapSide mixed 0 upper) 0 lower = mixed := by decide

example : Disjoint (partialCarveIntactPairs mixed) (partialCarveSinglePairs mixed) :=
  (partialCarve_pairPartition mixed).1

example : (partialCarveIntactPairs mixed).card + (partialCarveSinglePairs mixed).card +
    (partialCarveFullPairs mixed).card = 4 :=
  partialCarve_pairCounts mixed

example : (partialCarveSurvivors mixed).card =
    2 * (partialCarveIntactPairs mixed).card + (partialCarveSinglePairs mixed).card :=
  partialCarve_survivorCount mixed

example : (0, upper) ∈ partialCarveSurvivors (partialCarveSwapSide mixed 0 upper) ∧
    (0, lower) ∉ partialCarveSurvivors (partialCarveSwapSide mixed 0 upper) :=
  (partialCarve_swapSinglePair mixed 0 upper (by decide) (by decide)).2.2.2.2.2.2

example : partialCarveSurvivors (partialCarveSwapSide mixed 2 lower) =
    insert (2, lower) ((partialCarveSurvivors mixed).erase (2, upper)) :=
  partialCarve_swapSide_survivors mixed 2 lower

section CocoreCarrier

open DifferentialGeometry.Topology Set

#check interior_cocoreProduct
#print axioms interior_cocoreProduct
#check interior_image_cocoreProduct
#print axioms interior_image_cocoreProduct
#check cocoreCarveCarrier
#print axioms cocoreCarveCarrier
#check mem_cocoreCarveCarrier_on_product
#print axioms mem_cocoreCarveCarrier_on_product
#check cocoreCarveHomeomorph
#print axioms cocoreCarveHomeomorph
#check cocoreCarveHomeomorph_values
#print axioms cocoreCarveHomeomorph_values

-- The relative interior deletes the entire middle of the old belt face.
example {r : ℝ} (hr : 0 < r) (hsmall : r < 1) (w : CellBoundary 2) :
    (closedCellCenter 2, cellBoundaryInclusion 2 w) ∈
      interior {p : Handle.StandardHandle 2 2 | ‖p.1.val‖ ≤ r} := by
  rw [interior_cocoreProduct hr hsmall]
  simpa [closedCellCenter] using hr

variable {σ X Y : Type*} (product : σ → Handle.StandardHandle 2 2 → X)
  (hcharts : Function.Injective (fun s : σ × Handle.StandardHandle 2 2 => product s.1 s.2))
  (carved : Finset σ) {r : ℝ} {i : σ}

example (hi : i ∈ carved) (hr : 0 < r) (w : CellBoundary 2) :
    product i (closedCellCenter 2, cellBoundaryInclusion 2 w) ∉
      cocoreCarveCarrier product carved r := by
  rw [mem_cocoreCarveCarrier_on_product product hcharts carved r i]
  simp [hi, closedCellCenter, not_le.mpr hr]

example (z : ClosedCell 2) (w : CellBoundary 2) (hrim : ‖z.val‖ = r) :
    product i (z, cellBoundaryInclusion 2 w) ∈ cocoreCarveCarrier product carved r :=
  (mem_cocoreCarveCarrier_on_product product hcharts carved r i _).2 (Or.inr hrim.ge)

variable [TopologicalSpace X] [TopologicalSpace Y]

example (e : Handle.StandardHandle 2 2 → X) (he : Continuous e) (hinj : Function.Injective e)
    (hopen : IsOpenMap (fun p : {q : Handle.StandardHandle 2 2 // ‖q.1.val‖ < 1} => e p.val))
    (hr : 0 < r) (hsmall : r < 1) (w : CellBoundary 2) :
    e (closedCellCenter 2, cellBoundaryInclusion 2 w) ∈
      interior (e '' {p | ‖p.1.val‖ ≤ r}) := by
  rw [interior_image_cocoreProduct e he hinj hopen hr hsmall]
  exact ⟨(closedCellCenter 2, cellBoundaryInclusion 2 w), by simpa [closedCellCenter] using hr, rfl⟩

-- Read the ambient map and its inverse on a retained normal rim point.
example (φ : X ≃ₜ Y) (z : ClosedCell 2) (w : CellBoundary 2) (hrim : ‖z.val‖ = r) :
    let x : cocoreCarveCarrier product carved r :=
      ⟨product i (z, cellBoundaryInclusion 2 w),
        (mem_cocoreCarveCarrier_on_product product hcharts carved r i _).2 (Or.inr hrim.ge)⟩
    let ψ := cocoreCarveHomeomorph φ product carved r
    (ψ x).val = φ (product i (z, cellBoundaryInclusion 2 w)) ∧
      (ψ.symm (ψ x)).val = product i (z, cellBoundaryInclusion 2 w) := by
  intro x ψ
  refine ⟨(cocoreCarveHomeomorph_values φ product carved r).1 x, ?_⟩
  rw [ψ.symm_apply_apply]

end CocoreCarrier

end M2FCPartialCarveReplay

#check integral_roundShell_dyadicWeighted_eq_outwardFlux_sub_transition
#print axioms integral_roundShell_dyadicWeighted_eq_outwardFlux_sub_transition
#check dyadicCutoffTransition_sub_cartesianGaugeDifferential
#print axioms dyadicCutoffTransition_sub_cartesianGaugeDifferential
#check abs_dyadicCutoffTransition_sub_gauge_le_traceMass_add_half_square
#print axioms abs_dyadicCutoffTransition_sub_gauge_le_traceMass_add_half_square
#check finiteCurvatureSquareVolume_of_finiteDyadicGaugeLiminf
#print axioms finiteCurvatureSquareVolume_of_finiteDyadicGaugeLiminf
#check exists_relativeTamingRepair_of_finiteGaugeLiminf
#print axioms exists_relativeTamingRepair_of_finiteGaugeLiminf
#check sparseGaugedOutwardFlux_iff_cofinallySmallTameWallRelativeRepairs
#print axioms sparseGaugedOutwardFlux_iff_cofinallySmallTameWallRelativeRepairs

#print HasSparseGaugedOutwardFluxLowerBound
#print HasTameWallRelativeRepair
#check sparseGaugedOutwardFlux_tameWallRelativeRepair
#print axioms sparseGaugedOutwardFlux_tameWallRelativeRepair

#check SmoothPoincare.transportedClosedAssemblyHomeomorph
#print axioms SmoothPoincare.transportedClosedAssemblyHomeomorph
#check SmoothPoincare.diffeomorphToS4OfSmoothMarkedSeam
#print axioms SmoothPoincare.diffeomorphToS4OfSmoothMarkedSeam
