import SmoothPoincare.MasterTwo.WeightedAnnularCoefficients

/-! # Coefficient convergence on translated cylindrical chart supports
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The same statement tests first-order and zeroth-order entries. -/
noncomputable section
open Bundle DifferentialGeometry Filter Set
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo

/-- Ordinary mixed chart derivatives along a prescribed list of coordinate directions. -/
def coefficientDerivatives {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (f : E → ℝ) :
    List E → E → ℝ
  | [] => f
  | v :: vs => fun u => fderiv ℝ (coefficientDerivatives f vs) u v

private theorem slice_derivatives {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (B : ℝ × E → ℝ) (t : ℝ) (vs : List E) :
    (fun y => annularDerivatives B vs (t,y)) = coefficientDerivatives (fun y => B (t,y)) vs := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    funext y
    change fderiv ℝ (fun u => annularDerivatives B vs (t,u)) y v = _
    rw [ih]; rfl

def frozenMarkedCoefficient : MarkedCoefficientSlot → ℝ
  | .inverseMetric i j => cartesianCometric flatCartesianGram i j
  | .chiral i j => cartesianChiralCoefficientMatrix flatCartesianGram i j
  | .drift _ => 0

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M}
  (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)

def markedEndCoefficient : MarkedCoefficientSlot → PoleModel → ℝ
  | .inverseMetric i j, x => cartesianCometric (invertedCartesianGram g C x) i j
  | .chiral i j, x => cartesianChiralCoefficientMatrix (invertedCartesianGram g C x) i j
  | .drift j, x => cylindricalGaugeDrift (invertedCartesianGram g C) j x

theorem markedEndCoefficient_rescale (k : MarkedCoefficientSlot) {t : ℝ} (ht : 0 < t) (u : PoleModel) :
    markedAnnularCoefficient g C k (t,u) = markedEndCoefficient g C k (t⁻¹ • u) := by
  cases k with
  | inverseMetric i j => exact congrArg (fun Q => cartesianCometric Q i j) (annularGram_rescale g C t ht u)
  | chiral i j => exact congrArg (fun Q => cartesianChiralCoefficientMatrix Q i j) (annularGram_rescale g C t ht u)
  | drift j => exact annularDrift_rescale g C j ht u

variable [I.Boundaryless] [T2Space M] [T2Space (TangentBundle I M)]
  (F : PoleModel ≃L[ℝ] TangentSpace I p)
  (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
  (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
include hn ho

theorem markedEndCoefficient_frozen (k : MarkedCoefficientSlot) (u : PoleModel) :
    markedAnnularCoefficient g C k (0,u) = frozenMarkedCoefficient k := by
  cases k with
  | inverseMetric i j => exact congrArg (fun Q => cartesianCometric Q i j) (annularGram_zero g C F hn ho u)
  | chiral i j => exact congrArg (fun Q => cartesianChiralCoefficientMatrix Q i j) (annularGram_zero g C F hn ho u)
  | drift j => exact annularDrift_zero g C F hn ho j u

/-- Lockhart–McOwen (6.5) on a compact patch of a translated cylinder.
In product coordinates φ(z,ω)=exp(z)θ(ω); translating the origin by L
multiplies φ by exp(L). Smooth angular multipliers b encode local coordinate
changes. The empty list gives the base Sobolev order. -/
theorem markedEndCoefficient_translated_limit {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (k : MarkedCoefficientSlot) (φ : E → PoleModel) (b : E → ℝ) {K : Set E} (hK : IsCompact K)
    (hφ : ∀ y ∈ K, ContDiffAt ℝ ∞ φ y ∧ φ y ≠ 0) (hb : ∀ y ∈ K, ContDiffAt ℝ ∞ b y)
    (vs : List E) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ L : ℝ in atTop, ∀ y ∈ K,
      ‖coefficientDerivatives (fun z => b z * markedEndCoefficient g C k (Real.exp L • φ z)) vs y -
        coefficientDerivatives (fun z => b z * frozenMarkedCoefficient k) vs y‖ < ε := by
  let B := fun p : ℝ × E => b p.2 * markedAnnularCoefficient g C k (p.1,φ p.2)
  have ht : Tendsto (fun L : ℝ => Real.exp (-L)) atTop (𝓝 0) :=
    Real.tendsto_exp_atBot.comp tendsto_neg_atTop_atBot
  filter_upwards [ht.eventually (markedAnnularCoefficient_patch g C F hn ho k φ b hK hφ hb vs hε)] with L hL
  have hpos : (fun y => B (Real.exp (-L),y)) =
      (fun z => b z * markedEndCoefficient g C k (Real.exp L • φ z)) := by
    funext z
    change b z * markedAnnularCoefficient g C k (Real.exp (-L),φ z) = _
    rw [markedEndCoefficient_rescale g C k (Real.exp_pos _),Real.exp_neg,inv_inv]
  have hzero : (fun y => B (0,y)) = (fun z => b z * frozenMarkedCoefficient k) := by
    funext z
    change b z * markedAnnularCoefficient g C k (0,φ z) = _
    rw [markedEndCoefficient_frozen g C F hn ho]
  intro y hy
  have hh := hL y hy
  change ‖annularDerivatives B vs (Real.exp (-L),y) - annularDerivatives B vs (0,y)‖ < ε at hh
  rw [congrFun (slice_derivatives B (Real.exp (-L)) vs) y, congrFun (slice_derivatives B 0 vs) y, hpos, hzero] at hh
  exact hh

end SmoothPoincare.MasterTwo
