import SmoothPoincare.MasterTwo.WeightedNegativeTargetEnergy
import SmoothPoincare.MasterTwo.WeightedEndDual

/-! # The product-density transpose on the marked end
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input bcacf7aa and the reviewed physical frame. The scalar plus three chiral
slots here are coefficients of physical forms in that frame. -/
noncomputable section
open Bundle DifferentialGeometry Filter
open scoped Manifold Topology ContDiff BigOperators

namespace SmoothPoincare.MasterTwo

/-- Coefficients paired with rD in the unweighted product density. -/
def markedProductAdjointField (Q : PoleCartesianGram) (r f : ℝ) (b : Fin 3 → ℝ) :
    ℝ × (Fin 3 → ℝ) :=
  (cartesianVolumeRatio Q * r^3 * f,
    fun i => cartesianVolumeRatio Q * r^3 * ∑ j, cartesianNegativeTargetGram Q i j * b j)

/-- Test the two different volume pairings before integrating. -/
theorem markedProductAdjointField_pair (Q : PoleCartesianGram) (r u f : ℝ) (a b : Fin 3 → ℝ) :
    let w := markedProductAdjointField Q r f b
    (r * u) * w.1 + ∑ i, (r * a i) * w.2 i =
      cartesianVolumeRatio Q * r ^ 4 *
        (u * f + ∑ i, a i * ∑ j, cartesianNegativeTargetGram Q i j * b j) := by
  dsimp [markedProductAdjointField]
  simp only [mul_add, Finset.mul_sum]
  congr 1
  · ring
  · apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring

/-- In the cylinder dual norm the weight is r^δ. The product-density
transpose contributes r³ before applying the bounded frame and density. -/
theorem markedProductAdjointField_weight (δ r : ℝ) (hr : 0 < r) :
    r ^ δ * r ^ (3 : ℕ) = r ^ (-endAdjointWeight δ) := by
  rw [← Real.rpow_natCast, ← Real.rpow_add hr]
  congr 1
  unfold endAdjointWeight
  push_cast
  ring

/-- In the physical frame the bilinear contraction used above is exactly the
scalar product of the synthesized negative forms, including mixed slots. -/
theorem physicalFrame_pair_of_gram (t : PoleFibreScale) (Q : PoleCartesianGram)
    (v : Fin 3 → PoleTwoForm)
    (h : ∀ i j, t.formMetric (v i) (v j) = cartesianNegativeTargetGram Q i j)
    (a b : Fin 3 → ℝ) :
    t.formMetric (∑ i, a i • v i) (∑ j, b j • v j) =
      ∑ i, a i * ∑ j, cartesianNegativeTargetGram Q i j * b j := by
  simp only [map_sum, _root_.sum_apply, map_smul, _root_.smul_apply, smul_eq_mul,
    h, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [T2Space (TangentBundle I M)] {p : M} {g : SmoothRiemannianMetric I M}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

/-- Mixed test pairing on one common exterior in the original signed frame.
Both triples vary freely over the physical negative fibre in that frame. -/
theorem RiemannianHodgeContract.eventually_productAdjointPair
    (d : RiemannianHodgeContract I g ν p s) (C : SmoothPoleChart I M p) (e : MarkedEndRadius I C)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (hpos : 0 < poleTopFrameValue ν F) :
    ∀ᶠ x in poleCoordinateInfinity,
      ∃ (hx : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) (q : poleOpen p),
        q.val = C.chart.symm (poleInversion x) ∧
        ∀ (u f : ℝ) (a b : Fin 3 → ℝ),
          let Q := invertedCartesianGram g C x
          let frame := d.physicalProjectedNegativeFrame C x hx hC
          let t := (d.scale q.val).conformal (e.logFactor q)
          let w := markedProductAdjointField Q ‖x‖ f b
          (‖x‖ * u) * w.1 + ∑ i, (‖x‖ * a i) * w.2 i =
            cartesianVolumeRatio Q * ‖x‖^4 *
              (u*f + t.formMetric (∑ i, a i • frame i) (∑ j, b j • frame j)) := by
  filter_upwards [d.eventually_atInfinity_physicalProjectedNegativeEnergy C e F hn ho hpos] with x h
  obtain ⟨hx,hC,q,hq,hgram,_⟩ := h
  refine ⟨hx,hC,q,hq,?_⟩
  intro u f a b
  dsimp only
  rw [physicalFrame_pair_of_gram _ _ _ hgram a b]
  exact markedProductAdjointField_pair _ _ _ _ _ _

end SmoothPoincare.MasterTwo
