import SmoothPoincare

/-! Independent public-interface checks for Edward B. Baker III, 30 November 2026.
OpenAI Codex assistance. Selected reviewer GPT-6.2 Astra/ultra. Actual serving
metadata unavailable. Inputs: checkout 01ac1ed919b0 and the working scalar modules. -/

noncomputable section

open DifferentialGeometry MeasureTheory Filter Set DeGiorgi
open DifferentialGeometry.Integral.Measure
open DifferentialGeometry.Analysis.Laplacian.MetricExtension
open DifferentialGeometry.Analysis.Sobolev.NirenbergEuclidean
open scoped Manifold ContDiff Topology
open SmoothPoincare.MasterTwo

namespace ScalarTranspositionReview

-- A spatially varying positive normalization produces a nonzero drift even
-- on an affine harmonic function along a Euclidean coordinate.
example (x : ℝ) :
    deriv (fun y : ℝ => Real.exp y * deriv (fun t : ℝ => t) y) x ≠ 0 := by
  simp [Real.exp_ne_zero]

-- Both copies of the first derivative enter the commutator of the ordinary
-- Laplacian with a cutoff. The computation uses their germs, here χ = v = x.
example (x : ℝ) :
    deriv (fun t : ℝ => deriv (fun y : ℝ => y * y) t) x = 2 := by
  have h (t : ℝ) : deriv (fun y : ℝ => y * y) t = 2 * t := by
    simp [two_mul]
  simp_rw [h]
  simp

section Euclidean

variable {n : ℕ} [NeZero n]
local notation "V" => EuclideanSpace ℝ (Fin n)

-- With an order-zero norm on ψ, the representing L² function has the
-- weak-derivative sign. No derivative of u appears among the assumptions.
example {Ω : Set V} (hΩ : IsOpen Ω) {u : V → ℝ}
    (hu : MemLp u 2 (volume.restrict Ω)) (C : Fin n → ℝ) (hC : ∀ i, 0 ≤ C i)
    (hb : ∀ i, ∀ ψ : V → ℝ, IsSmoothTestOn Ω ψ →
      |∫ x in Ω, u x * fderiv ℝ ψ x (EuclideanSpace.single i 1)| ≤
        C i * (eLpNorm ψ 2 (volume.restrict Ω)).toReal) (i : Fin n) :
    ∃ g : V → ℝ, MemLp g 2 (volume.restrict Ω) ∧
      ∀ ψ : V → ℝ, IsSmoothTestOn Ω ψ →
        (∫ x in Ω, u x * fderiv ℝ ψ x (EuclideanSpace.single i 1)) = -∫ x in Ω, g x * ψ x := by
  have hw := memW1p_two_of_testPartial_bound hΩ hu
    (fun j => ⟨C j, hC j, fun ψ hs hc ht => hb j ψ ⟨hs, hc, ht⟩⟩)
  obtain ⟨g, hg, hder⟩ := hw.2 i
  exact ⟨g, hg, fun ψ hψ => hder ψ hψ.1 hψ.2.1 hψ.2.2⟩

-- The positive scale belongs to the variational coefficient. The classical
-- equation for B has precisely ∂ᵢψ on the right, and one C works for all ψ, i.
example (hd : 2 ≤ n) {Ω U : Set V} (ho : IsOpen Ω) (hb : Bornology.IsBounded Ω)
    (hU : IsOpen U) (hK : IsCompact (closure U)) (hs : closure U ⊆ Ω)
    (B : SmoothEllipticBilinearForm n univ) (A : EllipticCoeff n Ω) {ρ : ℝ}
    (hρ : 0 < ρ) (hA : ∀ y ∈ Ω, ∀ i j, A.a y i j = ρ * B.a y i j) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (i : Fin n) (ψ : V → ℝ), IsSmoothTestOn Ω ψ →
      ∃ v : V → ℝ, ContDiffOn ℝ ∞ v U ∧
        (eLpNorm v 2 (volume.restrict U)).toReal +
            (eLpNorm (smoothGradField v) 2 (volume.restrict U)).toReal ≤
          C * (eLpNorm ψ 2 (volume.restrict Ω)).toReal ∧
        ∀ y ∈ U, scalarDivergence B.a v y = fderiv ℝ ψ y (EuclideanSpace.single i 1) := by
  obtain ⟨C, hC, lift⟩ := scalar_dirichlet_lift hd ho hb hU hK hs B A hρ hA
  refine ⟨C, hC, fun i ψ hψ => ?_⟩
  obtain ⟨v, hv, _, _, hnorm, hdiv⟩ := lift i ψ hψ
  exact ⟨v, hv, hnorm, hdiv⟩

end Euclidean

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}
  (d : RiemannianHodgeContract I g ν p s) (e : MarkedEndRadius I C)
  [SigmaCompactSpace (poleOpen p)]

private local instance : MeasurableSpace M := borel _
private local instance : BorelSpace M := ⟨rfl⟩
local notation "X" => poleOpen p
private local instance : MeasurableSpace X := borel _
private local instance : BorelSpace X := ⟨rfl⟩
local notation "μ" => poleGaugeVolume I e g
local notation "mid" => (-(3/2) : ℝ)
local notation "D" => Module.finrank ℝ PoleModel
local notation "V" => EuclideanSpace ℝ (Fin D)
local notation "h" => poleEndMetric I g p e.logFactor e.smooth_logFactor
private local instance : NeZero D := ⟨by simp [PoleModel]⟩

-- Both inner coefficient choices act on the same chart pullback. For either
-- choice the variational equation includes zero-trace tests of arbitrary sign.
example (f : X → ℝ) (β : X → PoleTwoForm)
    (hw : IsPoleGaugeWeakAdjointNull I d e mid f β) (q : X) (z : V) {r R : ℝ}
    (hr : 0 < r) (hgap : r < R) (ht : closure (Metric.ball z R) ⊆ chartTargetEuclid (I := I) q)
    (A : Bool → EllipticCoeff D (Metric.ball z r)) (k : Bool → ℝ)
    (hk : ∀ b, 0 < k b) (hA : ∀ b y, y ∈ Metric.ball z r → ∀ i j,
      (A b).a y i j = k b * weightedInvGramOnEuclid (I := I) h q i j y) :
    let u : V → ℝ := fun y => f ((extChartAt I q).symm ((toEuclidean (E := PoleModel)).symm y))
    ∀ b, IsHomogeneousWeakSolution (A b) u := by
  intro u b
  exact (midpoint_adjoint_scalar_weak_on_nested_balls (e := e) (d := d) (f := f) (β := β)
    hw q hr hgap ht (A b)
    (hk b) (hA b)).isHomogeneousWeakSolution Metric.isOpen_ball

-- The physical measure and the same β give a smooth scalar representative
-- that still solves the original mixed equation.
example (f : X → ℝ) (β : X → PoleTwoForm)
    (hw : IsPoleGaugeWeakAdjointNull I d e mid f β) :
    ∃ F : C^∞⟮I, X; ℝ⟯, f =ᵐ[μ] F ∧ IsPoleGaugeWeakAdjointNull I d e mid F β := by
  obtain ⟨F, hF⟩ := midpoint_adjoint_scalar_regular d e f β hw
  exact ⟨F, hF, hw.congr_scalar hF⟩

-- Replacing the original scalar by zero preserves the very same two-form
-- in all mixed tests, prior to any smoothness or topology assumption on β.
example [T2Space (TangentBundle I M)] [CompactSpace M] [PreconnectedSpace X]
    (A : MarkedCartesianAtlas C e g) (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (f : X → ℝ) (β : X → PoleTwoForm) (hw : IsPoleGaugeWeakAdjointNull I d e mid f β) :
    IsPoleGaugeWeakAdjointNull I d e mid 0 β := by
  exact hw.congr_scalar (midpoint_adjoint_scalar_ae_zero d e A F₀ hn ho f β hw)

-- At δ = −3/2 the two distribution spaces compare to themselves. The actual
-- Fredholm operator at this weight, the primal and compact suppliers, finite
-- annular estimates, and the two distinct de Rham zero objects are still used.
example [T2Space (TangentBundle I M)] [CompactSpace M] [PreconnectedSpace X] [NoncompactSpace X]
    (A : MarkedCartesianAtlas C e g) (N : MarkedFiniteAtlasNorms d A)
    (fredholm : (N.complexOperator mid).IsFredholm)
    (F₀ : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F₀).chart)
    (ho : ∀ v w, g.inner p (F₀ v) (F₀ w) = inner ℝ v w)
    (primal : MarkedPrimalInteriorEntry d e) (hpos : 0 < poleTopFrameValue ν F₀)
    (annular : MarkedAnnularEuclideanInputs g C)
    (compactReg : ∀ W : M → PoleTwoForm, CompactPoleL1WeakNegative d W →
      ∃ B : DifferentialForm I M 2, (fun q => (B q : PoleTwoForm)) =ᵐ[riemannianVolumeMeasure I M g] W ∧
        B.exteriorDerivative = 0)
    (h₁ : CategoryTheory.Limits.IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := X) 1))
    (h₂ : CategoryTheory.Limits.IsZero (DifferentialForm.deRhamCohomology (IM := I) (M := M) 2))
    (y : PoleGaugeL2Completion I d e mid) : ∃! z, markedGaugeRealization d e mid z = y := by
  obtain ⟨E, hE⟩ := N.inverse_of_primal_and_compact_inputs mid (by norm_num) (by norm_num)
    (fun _ => fredholm) (fun _ => ⟨Subset.rfl, Subset.rfl⟩)
    F₀ hn ho primal hpos annular compactReg h₁ h₂
  rw [← hE]
  exact ⟨E.symm y, E.apply_symm_apply y,
    fun z hz => E.injective (hz.trans (E.apply_symm_apply y).symm)⟩

end ScalarTranspositionReview
