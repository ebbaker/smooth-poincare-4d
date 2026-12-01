import SmoothPoincare.MasterTwo.WeightedRescaledInteriorEstimate

/-! # The coefficient slots of the marked rescaled annular rows

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
M2F-01-COEFF, working input `fa997b9bb68cafb27f677c09934a5c328163dd79`.
Selected lead GPT-6.2 Astra/ultra. Bounded helper configured GPT-6.2 Sol/ultra.
Actual serving settings unavailable.
-/

noncomputable section

open DifferentialGeometry Filter Set
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  {p : M} (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)

/-- A scalar coefficient of the actual rescaled operator, including the fixed-scale drift. -/
def rescaledAnnularRow (R : ℝ) (k : MarkedCoefficientSlot) (y : PoleModel) : ℝ :=
  annularRowFactor k y * markedEndCoefficient g C k (R • y)

def frozenAnnularRow (k : MarkedCoefficientSlot) (y : PoleModel) : ℝ :=
  annularRowFactor k y * frozenMarkedCoefficient k

theorem frozenAnnularRow_eq_const (k : MarkedCoefficientSlot) :
    frozenAnnularRow k = fun _ => frozenMarkedCoefficient k := by
  funext y
  cases k <;> simp [frozenAnnularRow, annularRowFactor, frozenMarkedCoefficient]

def rescaledAnnularRowDifference (R : ℝ) (k : MarkedCoefficientSlot) (y : PoleModel) : ℝ :=
  rescaledAnnularRow g C R k y - frozenAnnularRow k y

omit [I.Boundaryless] [T2Space M] in
/-- The coefficient difference enters precisely the inverse metric and drift
slots of the scalar row. -/
theorem rescaledAnnularOperator_sub_flat_scalar (R : ℝ) (w : AnnularColumn) :
    (fun y => (rescaledAnnularOperator g C R w y - rescaledAnnularFlatOperator w y) 0) =
      fun y => -(∑ i : Fin 4, ∑ j : Fin 4, rescaledAnnularRowDifference g C R (.inverseMetric i j) y *
        rescaledOrdinaryJet w y (i,j)) +
        ∑ j : Fin 4, rescaledAnnularRowDifference g C R (.drift j) y * w y j := by
  funext y
  simp only [rescaledAnnularOperator, rescaledAnnularFlatOperator, markedFourRows, markedFramedJet,
    Pi.sub_apply, Pi.add_apply, Fin.cons_zero, Pi.zero_apply, zero_mul, Finset.sum_const_zero,
    add_zero, rescaledAnnularRowDifference, rescaledAnnularRow, frozenAnnularRow,
    annularRowFactor, markedEndCoefficient, frozenMarkedCoefficient, one_mul, mul_zero, sub_zero,
    sub_mul, Finset.sum_sub_distrib]
  ring

def annularJetPairs : Fin 6 → (Fin 4 × Fin 4) := ![(0,1), (0,2), (0,3), (1,2), (1,3), (2,3)]

theorem annularAlternatingJet (w : AnnularColumn) (y : PoleModel) (j : Fin 6) :
    MarkedCartesianAtlas.alternatingJet (rescaledOrdinaryJet w y) j =
      rescaledOrdinaryJet w y (annularJetPairs j) -
        rescaledOrdinaryJet w y (annularJetPairs j).swap := by
  fin_cases j <;> rfl

omit [I.Boundaryless] [T2Space M] in
/-- Each chiral row uses the actual signed frame and the alternating ordinary jet. -/
theorem rescaledAnnularOperator_sub_flat_chiral (R : ℝ) (w : AnnularColumn) (i : Fin 3) :
    (fun y => (rescaledAnnularOperator g C R w y - rescaledAnnularFlatOperator w y) i.succ) =
      fun y => ∑ j : Fin 6, rescaledAnnularRowDifference g C R (.chiral i j) y *
        MarkedCartesianAtlas.alternatingJet (rescaledOrdinaryJet w y) j := by
  funext y
  simp only [rescaledAnnularOperator, rescaledAnnularFlatOperator, markedFourRows, markedFramedJet,
    Pi.sub_apply, Pi.add_apply, Fin.cons_succ, Pi.zero_apply, add_zero]
  rw [← cartesianChiralCoefficientMatrix_mulVec, ← cartesianChiralCoefficientMatrix_mulVec]
  simp only [Matrix.mulVec, dotProduct, rescaledAnnularRowDifference, rescaledAnnularRow, frozenAnnularRow,
    annularRowFactor, markedEndCoefficient, frozenMarkedCoefficient, one_mul, sub_mul,
    Finset.sum_sub_distrib]


/-- The scalar and three chiral rows assembled from their coefficient slots. -/
def annularOperatorFromRows (a : MarkedCoefficientSlot → PoleModel → ℝ)
    (w : AnnularColumn) : AnnularColumn :=
  fun y => Fin.cons
    (-(∑ i : Fin 4, ∑ j : Fin 4, a (.inverseMetric i j) y * rescaledOrdinaryJet w y (i,j)) +
      ∑ j : Fin 4, a (.drift j) y * w y j)
    (fun i => ∑ j : Fin 6, a (.chiral i j) y *
      MarkedCartesianAtlas.alternatingJet (rescaledOrdinaryJet w y) j)

omit [I.Boundaryless] [T2Space M] in
theorem rescaledAnnularOperator_eq_fromRows (R : ℝ) (w : AnnularColumn) :
    rescaledAnnularOperator g C R w = annularOperatorFromRows (rescaledAnnularRow g C R) w := by
  funext y i
  induction i using Fin.cases with
  | zero => simp [annularOperatorFromRows, rescaledAnnularOperator, markedFourRows, markedFramedJet,
      rescaledAnnularRow, annularRowFactor, markedEndCoefficient]
  | succ i =>
    simp only [annularOperatorFromRows, rescaledAnnularOperator, markedFourRows, markedFramedJet,
      Pi.add_apply, Fin.cons_succ, Pi.zero_apply, add_zero]
    rw [← cartesianChiralCoefficientMatrix_mulVec]
    simp [Matrix.mulVec, dotProduct, rescaledAnnularRow, annularRowFactor, markedEndCoefficient]

omit [I.Boundaryless] [T2Space M] in
theorem rescaledAnnularOperator_sub_flat (R : ℝ) (w : AnnularColumn) :
    rescaledAnnularOperator g C R w - rescaledAnnularFlatOperator w =
      annularOperatorFromRows (rescaledAnnularRowDifference g C R) w := by
  funext y i
  induction i using Fin.cases with
  | zero => exact congrFun (rescaledAnnularOperator_sub_flat_scalar g C R w) y
  | succ i => exact congrFun (rescaledAnnularOperator_sub_flat_chiral g C R w i) y

omit [I.Boundaryless] [T2Space M] in
private theorem coefficientSlotFinite : Finite MarkedCoefficientSlot := by
  apply Finite.of_surjective (fun k : (Fin 4 × Fin 4) ⊕ (Fin 3 × Fin 6) ⊕ Fin 4 =>
    match k with
    | .inl (i,j) => .inverseMetric i j
    | .inr (.inl (i,j)) => .chiral i j
    | .inr (.inr j) => .drift j)
  rintro (⟨i,j⟩ | ⟨i,j⟩ | j)
  · exact ⟨.inl (i,j),rfl⟩
  · exact ⟨.inr (.inl (i,j)),rfl⟩
  · exact ⟨.inr (.inr j),rfl⟩

private theorem compact_rescaledClosedAnnulus : IsCompact rescaledClosedAnnulus := by
  apply (isCompact_closedBall (0 : PoleModel) 4).of_isClosed_subset
  · exact (isClosed_le continuous_const continuous_norm).inter
      (isClosed_le continuous_norm continuous_const)
  · intro y hy
    exact Metric.mem_closedBall.mpr (by simpa using hy.2)

private theorem rescaledClosedAnnulus_away {y : PoleModel} (hy : y ∈ rescaledClosedAnnulus) :
    y ≠ 0 := by
  rintro rfl
  have h := hy.1
  norm_num at h

/-- At every prescribed finite order, all coefficient slots are regular everywhere
on the fixed closed annulus once the marked radius is sufficiently large. -/
theorem eventually_rescaledAnnularRow_smooth [T2Space (TangentBundle I M)]
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) (n : ℕ) :
    ∀ᶠ R : ℝ in atTop, ∀ (k : MarkedCoefficientSlot) (x : PoleModel),
      x ∈ rescaledClosedAnnulus → ContDiffAt ℝ n (rescaledAnnularRow g C R k) x := by
  let : Finite MarkedCoefficientSlot := coefficientSlotFinite
  apply Filter.eventually_all.mpr
  intro k
  let B := fun z : ℝ × PoleModel => annularRowFactor k z.2 * markedAnnularCoefficient g C k z
  let U := {z : ℝ × PoleModel | ContDiffAt ℝ n B z}
  have hU : IsOpen U := isOpen_iff_mem_nhds.mpr fun z hz =>
    (show ContDiffAt ℝ n B z from hz).eventually (by simp)
  have hK : ({0} : Set ℝ) ×ˢ rescaledClosedAnnulus ⊆ U := by
    rintro ⟨t,y⟩ ⟨ht,hy⟩
    obtain rfl : t = 0 := ht
    have h0 := rescaledClosedAnnulus_away hy
    have hf : ContDiffAt ℝ ∞ (annularRowFactor k) y := by
      cases k with
      | inverseMetric => exact contDiffAt_const
      | chiral => exact contDiffAt_const
      | drift => exact (contDiffAt_norm ℝ h0).inv (norm_ne_zero_iff.mpr h0)
    have hs : ContDiffAt ℝ ∞ B (0,y) :=
      (hf.comp (f := Prod.snd) (0,y) contDiffAt_snd).mul
        (markedAnnularCoefficient_smooth g C F hn ho k y h0)
    exact contDiffAt_infty.mp hs n
  obtain ⟨S,T,hS,_,h0,hT,hST⟩ := generalized_tube_lemma isCompact_singleton
    compact_rescaledClosedAnnulus hU hK
  have hlim := (tendsto_inv_atTop_zero (𝕜 := ℝ)).eventually (hS.mem_nhds (h0 (mem_singleton _)))
  filter_upwards [hlim, eventually_gt_atTop (0 : ℝ)] with R hR hpos
  intro y hy
  have hh : ContDiffAt ℝ n B (R⁻¹,y) := hST (a := (R⁻¹,y)) ⟨hR,hT hy⟩
  have hslice : ContDiffAt ℝ n (fun z : PoleModel => B (R⁻¹,z)) y :=
    hh.comp y (contDiffAt_const.prodMk contDiffAt_id)
  have heq : (fun z : PoleModel => B (R⁻¹,z)) = rescaledAnnularRow g C R k := by
    funext z
    simp only [B, rescaledAnnularRow, markedEndCoefficient_rescale g C k (inv_pos.mpr hpos), inv_inv]
  rwa [heq] at hslice

/-- The fixed two-jet table is eventually close at every positive tolerance. -/
theorem eventually_markedAnnularCoefficientClose [T2Space (TangentBundle I M)]
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ R : ℝ in atTop, MarkedAnnularCoefficientClose g C R ε := by
  let : Finite MarkedCoefficientSlot := coefficientSlotFinite
  let T := MarkedCoefficientSlot × (Σ n : Fin 3, Fin n.val → Fin 4)
  have h := marked_annular_coefficients_uniform g C F hn ho
    (K := rescaledClosedAnnulus) compact_rescaledClosedAnnulus
    (fun _ hy => rescaledClosedAnnulus_away hy)
    (fun i : T => i.1) (fun i : T => List.ofFn fun j => EuclideanSpace.single (i.2.2 j) 1) hε
  exact h.mono fun R hR k n ds y hy => hR (k,⟨n,ds⟩) y hy

end SmoothPoincare.MasterTwo
