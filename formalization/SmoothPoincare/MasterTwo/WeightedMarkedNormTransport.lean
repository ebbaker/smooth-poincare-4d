import SmoothPoincare.MasterTwo.WeightedMarkedOverlap
import SmoothPoincare.MasterTwo.WeightedMarkedSourceNorm

/-! # Transport of the test pairing across the marked core/end overlap
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026. -/
noncomputable section
open Bundle DifferentialGeometry Filter Set
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {V : Type*} [AddCommGroup V] [Module ℝ V]

/-- The overlap uses the physical pairing away from the support of its smooth
cutoff and the specified Cartesian pairing on an entire far end. -/
def IsMarkedProductNorm (A : MarkedCartesianAtlas C e g) {P : IntegratedTestPairing (poleOpen p) V}
    (O : OverlapTestPairing P) (B : PoleModel → V →ₗ[ℝ] V →ₗ[ℝ] ℝ) : Prop :=
  ∃ L T : ℝ, A.R ≤ L ∧ L < T ∧ ContMDiff I 𝓘(ℝ) ∞ O.cutoff ∧
    tsupport O.cutoff ⊆ A.param '' {x | L < ‖x‖} ∧ HasCompactSupport (fun q => 1 - O.cutoff q) ∧
    (∀ x, T ≤ ‖x‖ → O.cutoff (A.param x) = 1) ∧
    (∀ x, L < ‖x‖ → O.endPairing (A.param x) = B x)

theorem IsMarkedProductNorm.far_pairing {A : MarkedCartesianAtlas C e g}
    {P : IntegratedTestPairing (poleOpen p) V} {O : OverlapTestPairing P}
    {B : PoleModel → V →ₗ[ℝ] V →ₗ[ℝ] ℝ} (h : IsMarkedProductNorm A O B) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ a b, O.pairing.pairing (A.param x) a b = B x a b := by
  obtain ⟨L,T,_,hlt,_,_,_,h1,hB⟩ := h
  filter_upwards [Filter.Eventually.comap (eventually_gt_atTop T) (fun x : PoleModel => ‖x‖)] with x hx
  intro a b
  simp [OverlapTestPairing.pairing_apply, h1 x hx.le, hB x (hlt.trans hx)]

theorem MarkedCartesianAtlas.existsProductNorm (A : MarkedCartesianAtlas C e g)
    (P : IntegratedTestPairing (poleOpen p) V) (B : PoleModel → V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    {K : ℝ} (hK : 1 ≤ K) (h : ∀ᶠ x in poleCoordinateInfinity,
      (∀ a b, ContinuousAt (fun y => B y a b) x ∧ B x a b = B x b a) ∧
      ∀ a, B x a a ≤ K * P.pairing (A.param x) a a ∧ P.pairing (A.param x) a a ≤ K * B x a a) :
    ∃ O : OverlapTestPairing P, IsMarkedProductNorm A O B := by
  obtain ⟨r, hc⟩ := eventually_atTop.mp (eventually_comap.mp h)
  let L := max r A.R
  have he (x : PoleModel) (hx : L < ‖x‖) := hc ‖x‖ ((le_max_left ..).trans hx.le) x rfl
  obtain ⟨O,T,hT,hs,hU,hc',h1,hB⟩ := A.overlapOfEnd P L (le_max_right ..) B
    (fun a b x hx => ((he x hx).1 a b).1.continuousWithinAt)
    (fun x hx a b => ((he x hx).1 a b).2) K hK (fun x hx => (he x hx).2)
  exact ⟨O,L,T,le_max_right ..,hT,hs,hU,hc',h1,hB⟩

theorem MarkedCartesianAtlas.existsSourceProductNorm [I.Boundaryless] [T2Space (TangentBundle I M)]
    (A : MarkedCartesianAtlas C e g) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (δ : ℝ) :
    ∃ O : OverlapTestPairing (poleGaugePotentialPairing I e g δ),
      IsMarkedProductNorm A O (A.sourceEndPairing δ) := by
  obtain ⟨_, _, hρ⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  apply A.existsProductNorm _ _ (K := 132) (by norm_num)
  filter_upwards [hρ, A.sourceEndPairing_bounds F hn ho,
    Filter.Eventually.comap (eventually_gt_atTop A.R) (fun x : PoleModel => ‖x‖)] with x hr he hx
  refine ⟨fun a b => ⟨A.sourceEndPairing_continuousAt δ a b hx
    (ne_of_gt (lt_of_lt_of_le (by norm_num) hr.1)), ?_⟩, he δ⟩
  simp only [A.sourceEndPairing_apply δ (A.source_mem x hx)]
  simp only [mul_comm]

end SmoothPoincare.MasterTwo
