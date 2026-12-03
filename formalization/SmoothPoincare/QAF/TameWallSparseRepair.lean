import SmoothPoincare.QAF.RoundRelativeRepair
import SmoothPoincare.QAF.TameWallFiniteVolumeRepair

/-! # Sparse outward helicity and repairs of one tame punctured germ

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
The primitive, complex structure and reference stay fixed. Each sparse test
sphere may use its own smooth scalar gauge and each repair its own neighborhood.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Filter MeasureTheory Metric Set
open SmoothPoincare.MasterTwo
open scoped ContDiff ENNReal RealInnerProductSpace Topology

namespace SmoothPoincare.QAF

local notation "V" => PoleModel
local notation "One" => V [⋀^Fin 1]→L[ℝ] ℝ

/-- One real lower bound for the outward helicity on cofinally many spheres.
The exact gauge may differ at every chosen sphere. -/
def HasSparseGaugedOutwardFluxLowerBound (A : V → One) (U : Set V) (R : ℝ) : Prop :=
  ∃ L : ℝ, ∀ r, 0 < r → r < R → ∃ s, 0 < s ∧ s ≤ r ∧
    ∃ (N : Set V) (f : V → ℝ), IsOpen N ∧ sphere 0 s ⊆ N ∧ N ⊆ U ∧
      ContDiffOn ℝ ∞ f N ∧
      L ≤ outwardRoundFlux (cartesianHelicityForm (A - cartesianGaugeDifferential f)) s

/-- A repair is smooth on a neighborhood of the closed test ball and agrees
literally with the given primitive on an open set containing its exterior. -/
def HasTameWallRelativeRepair (g : TameWallGeometry) (A : V → One) (r : ℝ) : Prop :=
  ∃ (P : V → One) (N O : Set V), IsOpen N ∧ closedBall 0 r ⊆ N ∧ ContDiffOn ℝ ∞ P N ∧
    IsOpen O ∧ (ball 0 r)ᶜ ⊆ O ∧ EqOn P A O ∧
      ∀ x ∈ closedBall 0 r, ∀ v ≠ 0, 0 < extDeriv P x ![v,g.J x v]

/-- The sparse, gauged test is equivalent to finite volume of the same
ungauged primitive, with the outward sign in the shell Stokes identity. -/
theorem finiteCurvatureSquareVolume_iff_sparseGaugedOutwardFlux_lowerBound
    {A : V → One} {U : Set V} {R : ℝ} (hU : IsOpen U) (hR : 0 < R)
    (hdom : {x | 0 < ‖x‖ ∧ ‖x‖ ≤ R} ⊆ U) (hA : ContDiffOn ℝ ∞ A U)
    (hnonnegative : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ R → 0 ≤ cartesianCurvatureSquareDensity A x) :
    cartesianCurvatureSquareMeasure A (roundShell 0 R) < ⊤ ↔
      HasSparseGaugedOutwardFluxLowerBound A U R := by
  rw [finiteCurvatureSquareVolume_iff_sparseOutwardFlux_lowerBound hU hR hdom hA hnonnegative]
  constructor
  · rintro ⟨L, hL⟩
    refine ⟨L, fun r hr hrR => ?_⟩
    obtain ⟨s, hs, hsr, hbound⟩ := hL r hr hrR
    have hS : sphere (0 : V) s ⊆ U := by
      intro x hx
      have hnx := mem_sphere_zero_iff_norm.mp hx
      exact hdom ⟨by simpa only [hnx] using hs, by simpa only [hnx] using hsr.trans hrR.le⟩
    refine ⟨s, hs, hsr, U, fun _ => 0, hU, hS, subset_rfl, contDiffOn_const, ?_⟩
    rw [outwardRoundFlux_cartesianHelicityForm_sub_gauge hU hS hA contDiffOn_const]
    exact hbound
  · rintro ⟨L, hL⟩
    refine ⟨L, fun r hr hrR => ?_⟩
    obtain ⟨s, hs, hsr, N, f, hN, hS, hNU, hf, hbound⟩ := hL r hr hrR
    rw [outwardRoundFlux_cartesianHelicityForm_sub_gauge hN hS (hA.mono hNU) hf] at hbound
    exact ⟨s, hs, hsr, hbound⟩

private theorem cartesianCurvatureSquareDensity_pos_of_tame (g : TameWallGeometry)
    {P : V → One} {x : V} (hx : x ∈ closedBall 0 g.radius)
    (hp : HasPositivePairedBasis (g.J x))
    (ht : ∀ v ≠ 0, 0 < extDeriv P x ![v,g.J x v]) :
    0 < cartesianCurvatureSquareDensity P x := by
  obtain ⟨b, hb01, hb23, hbpos⟩ := hp
  exact (tame_wedge_square_pos_and_antiInvariant_bound _ _ b (g.sq_neg x hx) hb01 hb23
    ht (EuclideanSpace.basisFun (Fin 4) ℝ) hbpos).1

private theorem cartesianCurvatureSquareDensity_nonneg_of_tame (g : TameWallGeometry)
    {A : V → One} (hp : ∀ x ∈ closedBall 0 g.radius, HasPositivePairedBasis (g.J x))
    (ht : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ g.radius → ∀ v ≠ 0, 0 < extDeriv A x ![v,g.J x v]) :
    ∀ x, 0 < ‖x‖ → ‖x‖ ≤ g.radius → 0 ≤ cartesianCurvatureSquareDensity A x := by
  intro x hx hxR
  have hxB : x ∈ closedBall (0 : V) g.radius := mem_closedBall_zero_iff.mpr hxR
  exact (cartesianCurvatureSquareDensity_pos_of_tame g hxB (hp x hxB) (ht x hx hxR)).le

/-- The sparse lower bound gives a repair on the original closed ball. -/
theorem sparseGaugedOutwardFlux_tameWallRelativeRepair (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (hI : g.J 0 = j.I)
    (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    {A : V → One} {U W : Set V} (hU : IsOpen U) (hW : IsOpen W)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ g.J W)
    (hAdom : {x | 0 < ‖x‖ ∧ ‖x‖ ≤ g.radius} ⊆ U) (hJdom : closedBall 0 g.radius ⊆ W)
    (hp : ∀ x ∈ closedBall 0 g.radius, HasPositivePairedBasis (g.J x))
    (ht : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ g.radius → ∀ v ≠ 0, 0 < extDeriv A x ![v,g.J x v])
    (hsparse : HasSparseGaugedOutwardFluxLowerBound A U g.radius) :
    HasTameWallRelativeRepair g A g.radius :=
  finiteVolume_tameWallRelativeRepair g j hI href hU hW hA hJ hAdom hJdom hp ht
    ((finiteCurvatureSquareVolume_iff_sparseGaugedOutwardFlux_lowerBound hU g.radius_pos hAdom hA
      (cartesianCurvatureSquareDensity_nonneg_of_tame g hp ht)).2 hsparse)

private def restrictTameWallRadius (g : TameWallGeometry) {r : ℝ}
    (hr : 0 < r) (hrR : r ≤ g.radius) : TameWallGeometry where
  radius := r
  J := g.J
  reference := g.reference
  radius_pos := hr
  continuousOn_J := g.continuousOn_J.mono (closedBall_subset_closedBall hrR)
  sq_neg := fun x hx => g.sq_neg x (closedBall_subset_closedBall hrR hx)
  reference_pos := fun x hx => g.reference_pos x (closedBall_subset_closedBall hrR hx)

private theorem positiveSquareRepair_of_sameTameRepair (g : TameWallGeometry)
    {A : V → One} {r : ℝ} (hrR : r ≤ g.radius)
    (hp : ∀ x ∈ closedBall 0 g.radius, HasPositivePairedBasis (g.J x))
    (hrep : HasTameWallRelativeRepair g A r) :
    ∃ (P : V → One) (N : Set V), IsOpen N ∧ closedBall 0 r ⊆ N ∧ ContDiffOn ℝ ∞ P N ∧
      (∀ x ∈ sphere (0 : V) r, P =ᶠ[𝓝 x] A) ∧
      ∀ x ∈ ball (0 : V) r, 0 < cartesianCurvatureSquareDensity P x := by
  obtain ⟨P, N, O, hN, hNdom, hP, hO, hOdom, hmatch, hstrict⟩ := hrep
  refine ⟨P, N, hN, hNdom, hP, ?_, ?_⟩
  · intro x hx
    have hnx := mem_sphere_zero_iff_norm.mp hx
    have hxO : x ∈ O := hOdom (fun hxB => (mem_ball_zero_iff.mp hxB).ne hnx)
    exact hmatch.eventuallyEq_of_mem (hO.mem_nhds hxO)
  · intro x hx
    have hxB : x ∈ closedBall (0 : V) r := ball_subset_closedBall hx
    have hxg := closedBall_subset_closedBall hrR hxB
    exact cartesianCurvatureSquareDensity_pos_of_tame g hxg (hp x hxg) (hstrict x hxB)

/-- On these fixed tame data, finite volume is equivalent to repairs for
every smaller positive radius. The reverse direction evaluates Stokes with
the repair's literal germ on the corresponding outward sphere. -/
theorem finiteVolume_iff_arbitrarilySmallTameWallRelativeRepairs (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (hI : g.J 0 = j.I)
    (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    {A : V → One} {U W : Set V} (hU : IsOpen U) (hW : IsOpen W)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ g.J W)
    (hAdom : {x | 0 < ‖x‖ ∧ ‖x‖ ≤ g.radius} ⊆ U) (hJdom : closedBall 0 g.radius ⊆ W)
    (hp : ∀ x ∈ closedBall 0 g.radius, HasPositivePairedBasis (g.J x))
    (ht : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ g.radius → ∀ v ≠ 0, 0 < extDeriv A x ![v,g.J x v]) :
    cartesianCurvatureSquareMeasure A (roundShell 0 g.radius) < ⊤ ↔
      ∀ r, 0 < r → r < g.radius → HasTameWallRelativeRepair g A r := by
  constructor
  · intro hfinite r hr hrR
    let g' := restrictTameWallRadius g hr hrR.le
    have hsub : closedBall (0 : V) r ⊆ closedBall (0 : V) g.radius :=
      closedBall_subset_closedBall hrR.le
    have hfinite' : cartesianCurvatureSquareMeasure A (roundShell 0 r) < ⊤ :=
      (measure_mono fun x (hx : x ∈ roundShell 0 r) =>
        (show x ∈ roundShell 0 g.radius from ⟨hx.1, hx.2.trans hrR⟩)).trans_lt hfinite
    exact finiteVolume_tameWallRelativeRepair g' j hI href hU hW hA hJ
      (fun _ hx => hAdom ⟨hx.1, hx.2.trans hrR.le⟩) (hsub.trans hJdom)
      (fun x hx => hp x (hsub hx)) (fun x hx hxR => ht x hx (hxR.trans hrR.le)) hfinite'
  · intro hrep
    exact roundShell_finiteVolume_of_relativeRepairs hU g.radius_pos hAdom hA
      (cartesianCurvatureSquareDensity_nonneg_of_tame g hp ht)
      (fun r hr hrR => positiveSquareRepair_of_sameTameRepair g hrR.le hp (hrep r hr hrR))

/-- Equivalence of the sparse gauged criterion and arbitrarily small
same-structure repairs, with one original primitive and its actual germs. -/
theorem sparseGaugedOutwardFlux_iff_arbitrarilySmallTameWallRelativeRepairs (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (hI : g.J 0 = j.I)
    (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    {A : V → One} {U W : Set V} (hU : IsOpen U) (hW : IsOpen W)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ g.J W)
    (hAdom : {x | 0 < ‖x‖ ∧ ‖x‖ ≤ g.radius} ⊆ U) (hJdom : closedBall 0 g.radius ⊆ W)
    (hp : ∀ x ∈ closedBall 0 g.radius, HasPositivePairedBasis (g.J x))
    (ht : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ g.radius → ∀ v ≠ 0, 0 < extDeriv A x ![v,g.J x v]) :
    HasSparseGaugedOutwardFluxLowerBound A U g.radius ↔
      ∀ r, 0 < r → r < g.radius → HasTameWallRelativeRepair g A r :=
  (finiteCurvatureSquareVolume_iff_sparseGaugedOutwardFlux_lowerBound hU g.radius_pos hAdom hA
    (cartesianCurvatureSquareDensity_nonneg_of_tame g hp ht)).symm.trans
    (finiteVolume_iff_arbitrarilySmallTameWallRelativeRepairs g j hI href hU hW hA hJ
      hAdom hJdom hp ht)

/-- The requirement of finding a repair at some radius below each positive
test radius is already sufficient. In particular it upgrades to repairs at
every smaller radius. -/
theorem sparseGaugedOutwardFlux_iff_cofinallySmallTameWallRelativeRepairs (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (hI : g.J 0 = j.I)
    (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    {A : V → One} {U W : Set V} (hU : IsOpen U) (hW : IsOpen W)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ g.J W)
    (hAdom : {x | 0 < ‖x‖ ∧ ‖x‖ ≤ g.radius} ⊆ U) (hJdom : closedBall 0 g.radius ⊆ W)
    (hp : ∀ x ∈ closedBall 0 g.radius, HasPositivePairedBasis (g.J x))
    (ht : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ g.radius → ∀ v ≠ 0, 0 < extDeriv A x ![v,g.J x v]) :
    HasSparseGaugedOutwardFluxLowerBound A U g.radius ↔
      ∀ r, 0 < r → r < g.radius → ∃ s, 0 < s ∧ s ≤ r ∧ HasTameWallRelativeRepair g A s := by
  constructor
  · intro h r hr hrR
    exact ⟨r, hr, le_rfl, (sparseGaugedOutwardFlux_iff_arbitrarilySmallTameWallRelativeRepairs
      g j hI href hU hW hA hJ hAdom hJdom hp ht).1 h r hr hrR⟩
  · intro h
    have hnonnegative := cartesianCurvatureSquareDensity_nonneg_of_tame g hp ht
    apply (finiteCurvatureSquareVolume_iff_sparseGaugedOutwardFlux_lowerBound hU g.radius_pos
      hAdom hA hnonnegative).1
    refine (finiteCurvatureSquareVolume_iff_sparseOutwardFlux_lowerBound hU g.radius_pos
      hAdom hA hnonnegative).2 ⟨0, ?_⟩
    intro r hr hrR
    obtain ⟨s, hs, hsr, hrep⟩ := h r hr hrR
    obtain ⟨P, N, hN, hNdom, hP, hagree, hpos⟩ :=
      positiveSquareRepair_of_sameTameRepair g (hsr.trans hrR.le) hp hrep
    exact ⟨s, hs, hsr,
      (outwardRoundFlux_cartesianHelicityForm_pos_of_relativeRepair
        hs hN hNdom hP hagree hpos).le⟩

end SmoothPoincare.QAF
