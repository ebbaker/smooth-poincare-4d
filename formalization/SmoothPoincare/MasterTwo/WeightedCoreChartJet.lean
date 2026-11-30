import SmoothPoincare.MasterTwo.WeightedPartitionCover
import DifferentialGeometry.Analysis.Integration.Measure.Parametric.Chart
import DifferentialGeometry.Analysis.Integration.Measure.Chart.MeasureComparison

/-! # The physical first jet and volume on the compact chart pieces
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 5d8c849 and the reviewed physical partition. -/
noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Integral.Measure DifferentialGeometry.Analysis.Sobolev.Chart
  MeasureTheory Filter Set
open scoped Bundle Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {C : SmoothPoleChart I M p} (e : MarkedEndRadius I C) (g : SmoothRiemannianMetric I M)
private local instance : MeasurableSpace PoleModel := borel _
private local instance : BorelSpace PoleModel := ⟨rfl⟩
private local instance : MeasurableSpace (poleOpen p) := borel _
private local instance : BorelSpace (poleOpen p) := ⟨rfl⟩
local notation "hₑ" => poleEndMetric I g p e.logFactor e.smooth_logFactor

/-- Weighted value and covariant derivative in an original compact-core chart. -/
def coreCoordinateSourceEnergy (δ : ℝ) (a : DifferentialForm I (poleOpen p) 1)
    (c : poleOpen p) (x : PoleModel) : ℝ :=
  let Φ := (PartialDiffeomorph.extChartAt I ∞ c).symm
  let G := parametricCartesianGram hₑ Φ
  let Q := cartesianCometric (G x)
  let u := parametricCartesianCovector hₑ Φ (polePotentialSharp I hₑ a)
  let J := fun ij : Fin 4 × Fin 4 =>
    fderiv ℝ (fun y => u y ij.2) x (EuclideanSpace.single ij.1 1) -
      ∑ l, parametricCartesianChristoffel G x l ij.1 ij.2 * u x l
  let r := e.radius (Φ x)
  r ^ (-4 : ℝ) * (r ^ (-δ)) ^ 2 * cartesianContraction Q (u x) +
    r ^ (-4 : ℝ) * (r ^ (-(δ - 1))) ^ 2 *
      cartesianContraction (fun i j : Fin 4 × Fin 4 => Q i.1 j.1 * Q i.2 j.2) J

theorem coreCoordinateSourceEnergy_eq (δ : ℝ) (a : DifferentialForm I (poleOpen p) 1)
    (c : poleOpen p) {x : PoleModel} (hx : x ∈ (extChartAt I c).target) :
    coreCoordinateSourceEnergy e g δ a c x =
      poleGaugeSobolevIntegrand I e g δ a a ((extChartAt I c).symm x) := by
  let Φ := (PartialDiffeomorph.extChartAt I ∞ c).symm
  have hx' : x ∈ Φ.source := hx
  let b := parametricCartesianBasis Φ hx'
  let A : ContMDiffSection I PoleModel ∞ (TangentSpace I : poleOpen p → Type _) :=
    ⟨polePotentialSharp I hₑ a, contMDiff_polePotentialSharp I hₑ a⟩
  let G := parametricCartesianGram hₑ Φ
  have hb (i j) : G x i j = (hₑ).inner (Φ x) (b i) (b j) := by
    simp only [b, parametricCartesianBasis_apply]; rfl
  let T := leviCivitaConnectionOfMetric (I := I) hₑ A (Φ x)
  have hval := physicalFrameContraction hₑ (Φ x) b (G x) hb (A (Φ x)) (A (Φ x))
  have hjet := physicalFrameJetContraction hₑ (Φ x) b (G x) hb T
  have hslot (ij : Fin 4 × Fin 4) :
      (hₑ).inner (Φ x) (T (b ij.1)) (b ij.2) =
      fderiv ℝ (fun y => parametricCartesianCovector hₑ Φ A y ij.2) x (EuclideanSpace.single ij.1 1) -
        ∑ l, parametricCartesianChristoffel G x l ij.1 ij.2 * parametricCartesianCovector hₑ Φ A x l := by
    simpa only [b, parametricCartesianBasis_apply, T] using
      parametricCartesianCovectorJet Φ hₑ A hx' ij.1 ij.2 G Filter.EventuallyEq.rfl
  simp_rw [hslot] at hjet
  simp only [b, parametricCartesianBasis_apply] at hval
  unfold coreCoordinateSourceEnergy poleGaugeSobolevIntegrand
  dsimp only
  apply congrArg₂ (· + ·)
  · exact congrArg₂ (· * ·) rfl hval.symm
  · exact congrArg₂ (· * ·) rfl hjet.symm

/-- Positive chart Jacobian against model Haar measure, with both jet slots. -/
theorem coreCoordinateSourceEnergy_lintegral [SigmaCompactSpace (poleOpen p)]
    (δ : ℝ) (a : DifferentialForm I (poleOpen p) 1) (c : poleOpen p)
    {B : Set PoleModel} (hB : MeasurableSet B) (hs : B ⊆ (extChartAt I c).target) :
    ∫⁻ q in (extChartAt I c).symm '' B, ENNReal.ofReal (poleGaugeSobolevIntegrand I e g δ a a q)
        ∂poleGaugeVolume I e g =
    ∫⁻ x in B, ENNReal.ofReal (chartDensity hₑ c ((extChartAt I c).symm x)) *
      ENNReal.ofReal (coreCoordinateSourceEnergy e g δ a c x) ∂modelHaar (E := PoleModel) := by
  have he := riemVol_param_lint hₑ (PartialDiffeomorph.extChartAt I 1 c).symm
    (fun q => ENNReal.ofReal (poleGaugeSobolevIntegrand I e g δ a a q)) hB hs
  refine he.trans (setLIntegral_congr_fun hB fun x hx => ?_)
  rw [paramDensity_extChartAt_symm hₑ c (hs hx), coreCoordinateSourceEnergy_eq e g δ a c (hs hx)]
  rfl

/-- The derivative of the cutoff contributes the value times its true chart derivative. -/
theorem coreCoordinateSourceJet_localize (a : DifferentialForm I (poleOpen p) 1)
    (c : poleOpen p) (χ : C^∞⟮I, poleOpen p; ℝ⟯) {x : PoleModel}
    (hx : x ∈ (extChartAt I c).target) (i j : Fin 4) :
    let Φ := (PartialDiffeomorph.extChartAt I ∞ c).symm
    let G := parametricCartesianGram hₑ Φ
    let u := parametricCartesianCovector hₑ Φ (polePotentialSharp I hₑ a)
    let v := EuclideanSpace.single i (1 : ℝ)
    let f := fun y => χ (Φ y)
    fderiv ℝ (fun y => f y * u y j) x v -
        (∑ l, parametricCartesianChristoffel G x l i j * (f x * u x l)) =
      f x * (hₑ).inner (Φ x) (leviCivitaConnectionOfMetric (I := I) hₑ
        (polePotentialSharp I hₑ a) (Φ x) (parametricCartesianVector Φ x i)) (parametricCartesianVector Φ x j) +
        fderiv ℝ f x v * u x j := by
  let Φ := (PartialDiffeomorph.extChartAt I ∞ c).symm
  let A : ContMDiffSection I PoleModel ∞ (TangentSpace I : poleOpen p → Type _) :=
    ⟨polePotentialSharp I hₑ a, contMDiff_polePotentialSharp I hₑ a⟩
  have hx' : x ∈ Φ.source := hx
  have hf := (χ.contMDiff.comp_contMDiffOn Φ.contMDiffOn).contMDiffAt (Φ.open_source.mem_nhds hx')
  have hu := contDiffAt_parametricCartesianCovector Φ hₑ A hx' j
  have hd := parametricCartesianCovectorJet Φ hₑ A hx' i j _ Filter.EventuallyEq.rfl
  let f := fun y => χ (Φ y)
  let u := parametricCartesianCovector hₑ Φ A
  let Γ := parametricCartesianChristoffel (parametricCartesianGram hₑ Φ) x
  let v := EuclideanSpace.single i (1 : ℝ)
  change fderiv ℝ (fun y => f y * u y j) x v - ∑ l, Γ l i j * (f x * u x l) =
    f x * ((hₑ).inner (Φ x) (leviCivitaConnectionOfMetric (I := I) hₑ A (Φ x)
      (parametricCartesianVector Φ x i)) (parametricCartesianVector Φ x j)) + _
  have hf' : DifferentiableAt ℝ f x := hf.contDiffAt.differentiableAt (by simp)
  have hu' : DifferentiableAt ℝ (fun y => u y j) x := hu.differentiableAt (by simp)
  rw [hd, localizedCoefficient_fderiv hf' hu', mul_sub, Finset.mul_sum]
  have he (l) : Γ l i j * (f x * u x l) = f x * (Γ l i j * u x l) := by ring
  simp_rw [he]
  change f x * (fderiv ℝ (fun y => u y j) x v) + fderiv ℝ f x v * u x j -
      (∑ l, f x * (Γ l i j * u x l)) =
    f x * (fderiv ℝ (fun y => u y j) x v) - (∑ l, f x * (Γ l i j * u x l)) +
      fderiv ℝ f x v * u x j
  ring

end SmoothPoincare.MasterTwo
