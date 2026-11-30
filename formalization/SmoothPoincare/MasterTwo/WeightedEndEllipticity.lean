import SmoothPoincare.MasterTwo.WeightedAnnularCoefficients
import SmoothPoincare.MasterTwo.WeightedMarkedDifferential

/-! # Ellipticity of the cylindrical comparison in the signed three-frame
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026. -/
noncomputable section
open Bundle DifferentialGeometry Filter Set Matrix
open scoped Manifold ContDiff Topology BigOperators Matrix.Norms.Elementwise
namespace SmoothPoincare.MasterTwo

/-- Principal rows on a scaled ordinary jet, in the scalar and projected three-frame. -/
def markedFramedJet (Q : PoleCartesianGram) (w : Fin 4 × Fin 4 → ℝ) : Fin 4 → ℝ :=
  Fin.cons (-(∑ i, ∑ j, cartesianCometric Q i j * w (i,j)))
    (cartesianChiralOutput Q (MarkedCartesianAtlas.alternatingJet w))

def markedFramedSymbol (Q : PoleCartesianGram) (ξ : Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.of fun i k => markedFramedJet Q (fun ij => ξ ij.1 * (Pi.single k 1 : Fin 4 → ℝ) ij.2) i

private theorem flat_cometric (i j : Fin 4) : cartesianCometric flatCartesianGram i j = if i=j then 1 else 0 := by
  have h : Matrix.of flatCartesianGram = 1 := by ext a b; rfl
  simp [cartesianCometric,h,Matrix.one_apply]

theorem markedFramedJet_flat_rankOne (ξ a : Fin 4 → ℝ) :
    markedFramedJet flatCartesianGram (fun ij => ξ ij.1 * a ij.2) = (flatWeightedSymbol ξ).mulVec a := by
  rw [flatWeightedSymbol_mulVec]
  funext i
  fin_cases i <;> simp [markedFramedJet,cartesianChiralOutput_flat,MarkedCartesianAtlas.alternatingJet,flat_cometric]

theorem markedFramedSymbol_flat (ξ : Fin 4 → ℝ) : markedFramedSymbol flatCartesianGram ξ = flatWeightedSymbol ξ := by
  ext i j
  change markedFramedJet flatCartesianGram (fun ij => ξ ij.1 * (Pi.single j 1 : Fin 4 → ℝ) ij.2) i = _
  rw [markedFramedJet_flat_rankOne ξ (Pi.single j 1)]
  simp [Matrix.mulVec,dotProduct,Pi.single_apply,mul_ite]

private theorem alternating_rankOne (ξ a : Fin 4 → ℝ) :
    MarkedCartesianAtlas.alternatingJet (fun ij => ξ ij.1 * a ij.2) = flatCoordinateWedgeCoefficients ξ a := rfl

private theorem wedge_smul (c : ℝ) (ξ a : Fin 4 → ℝ) :
    flatCoordinateWedgeCoefficients (c • ξ) a = c • flatCoordinateWedgeCoefficients ξ a := by
  funext i; fin_cases i <;> simp [flatCoordinateWedgeCoefficients] <;> ring

theorem markedFramedSymbol_smul (Q : PoleCartesianGram) (c : ℝ) (ξ : Fin 4 → ℝ) :
    markedFramedSymbol Q (c • ξ) = c • markedFramedSymbol Q ξ := by
  ext i k
  induction i using Fin.cases with
  | zero =>
    simp only [markedFramedSymbol,Matrix.of_apply,markedFramedJet,Fin.cons_zero,Matrix.smul_apply,Pi.smul_apply, smul_eq_mul]
    simp only [mul_neg,Finset.mul_sum]; congr 1
    apply Finset.sum_congr rfl; intro i _
    apply Finset.sum_congr rfl; intro j _; ring
  | succ i =>
    change cartesianChiralOutput Q (flatCoordinateWedgeCoefficients (c • ξ) (Pi.single k 1)) i =
      c * cartesianChiralOutput Q (flatCoordinateWedgeCoefficients ξ (Pi.single k 1)) i
    rw [wedge_smul, ← cartesianChiralCoefficientMatrix_mulVec, Matrix.mulVec_smul,
      cartesianChiralCoefficientMatrix_mulVec]
    rfl

/-- The cylinder covector (τ,η) pairs with the pushed Cartesian directions.
The angular covector is represented by its tangent Riesz vector. -/
def cylinderSymbolCovector (θ : PoleModel) (τ : ℝ) (η : PoleModel) : Fin 4 → ℝ :=
  fun i => τ * (endCylinderDirection θ (EuclideanSpace.single i 1)).1 +
    inner ℝ η (endCylinderDirection θ (EuclideanSpace.single i 1)).2

theorem cylinderSymbolCovector_eq (θ : PoleModel) (τ : ℝ) (η : PoleModel) (ht : inner ℝ η θ = 0) :
    cylinderSymbolCovector θ τ η = (τ • θ + η).ofLp := by
  funext i
  simp [cylinderSymbolCovector,endCylinderDirection,inner_sub_right,real_inner_smul_right,ht,
    EuclideanSpace.inner_single_right]

theorem cylinderSymbolCovector_ne_zero {θ : PoleModel} (hθ : ‖θ‖ = 1) {τ : ℝ} {η : PoleModel}
    (ht : inner ℝ η θ = 0) (hne : τ ≠ 0 ∨ η ≠ 0) : cylinderSymbolCovector θ τ η ≠ 0 := by
  rw [cylinderSymbolCovector_eq _ _ _ ht]
  intro h
  have hv : τ • θ + η = 0 := WithLp.ofLp_injective _ h
  have he := congrArg (fun v : PoleModel => inner ℝ v θ) hv
  have hτ : τ = 0 := by simpa [inner_add_left,real_inner_smul_left,real_inner_self_eq_norm_sq,hθ,ht] using he
  rw [hτ,zero_smul,zero_add] at hv
  exact hne.elim (fun hn => hn hτ) (fun hn => hn hv)

theorem flatCylinderSymbol_elliptic {θ : PoleModel} (hθ : ‖θ‖ = 1) {τ : ℝ} {η : PoleModel}
    (ht : inner ℝ η θ = 0) (hne : τ ≠ 0 ∨ η ≠ 0) :
    IsUnit (flatWeightedSymbol (cylinderSymbolCovector θ τ η)) :=
  flatWeightedSymbol_isUnit (cylinderSymbolCovector_ne_zero hθ ht hne)

/-- Interpolate in the same four target coordinates and on the same covector. -/
def markedComparisonSymbol (Q : PoleCartesianGram) (χ : ℝ) (ξ : Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (1-χ) • markedFramedSymbol Q ξ + χ • flatWeightedSymbol ξ

private theorem principal_continuous (ξ : Fin 4 → ℝ) :
    ContinuousAt (fun p : PoleCartesianGram × (Fin 4 → ℝ) => markedFramedSymbol p.1 p.2) (flatCartesianGram,ξ) := by
  apply continuousAt_pi.mpr; intro i
  apply continuousAt_pi.mpr; intro k
  induction i using Fin.cases with
  | zero =>
    change ContinuousAt (fun z : PoleCartesianGram × (Fin 4 → ℝ) =>
      -(∑ i, ∑ j, cartesianCometric z.1 i j * (z.2 i * (Pi.single k 1 : Fin 4 → ℝ) j))) _
    apply ContinuousAt.neg
    apply tendsto_finsetSum; intro i _
    apply tendsto_finsetSum; intro j _
    have ha : ContinuousAt (fun z : PoleCartesianGram × (Fin 4 → ℝ) => cartesianCometric z.1 i j) (flatCartesianGram,ξ) :=
      ContinuousAt.comp (f := Prod.fst) (g := fun Q => cartesianCometric Q i j) (x := (flatCartesianGram,ξ))
        (flatGram_cometric_smooth i j).continuousAt continuousAt_fst
    have hb : ContinuousAt (fun z : PoleCartesianGram × (Fin 4 → ℝ) => z.2 i * (Pi.single k 1 : Fin 4 → ℝ) j)
        (flatCartesianGram,ξ) := by fun_prop
    exact ha.mul hb
  | succ i =>
    change ContinuousAt (fun z : PoleCartesianGram × (Fin 4 → ℝ) =>
      cartesianChiralOutput z.1 (flatCoordinateWedgeCoefficients z.2 (Pi.single k 1)) i) _
    simp only [← cartesianChiralCoefficientMatrix_mulVec,Matrix.mulVec,dotProduct]
    apply tendsto_finsetSum; intro j _
    apply ContinuousAt.mul
    · change ContinuousAt (fun z : PoleCartesianGram × (Fin 4 → ℝ) => cartesianChiralOutput z.1 (Pi.single j 1) i) _
      exact ContinuousAt.comp (f := Prod.fst) (g := fun Q => cartesianChiralOutput Q (Pi.single j 1) i)
        (x := (flatCartesianGram,ξ)) (flatGram_chiralOutput_smooth (Pi.single j 1) i).continuousAt continuousAt_fst
    · fin_cases j <;> simp [flatCoordinateWedgeCoefficients] <;> fun_prop

set_option maxHeartbeats 1000000 in
private theorem near_flat_comparison :
    ∀ᶠ Q in 𝓝 flatCartesianGram, ∀ χ ∈ Icc (0:ℝ) 1, ∀ ξ : Fin 4 → ℝ, ‖ξ‖ = 1 →
      (markedComparisonSymbol Q χ ξ).det ≠ 0 := by
  let K := Icc (0 : ℝ) 1 ×ˢ Metric.sphere (0 : Fin 4 → ℝ) 1
  let U := {p : PoleCartesianGram × (ℝ × (Fin 4 → ℝ)) | (markedComparisonSymbol p.1 p.2.1 p.2.2).det ≠ 0}
  have hm : ({flatCartesianGram} : Set PoleCartesianGram) ×ˢ K ⊆ interior U := by
    rintro ⟨Q,χ,ξ⟩ ⟨hQ,hχ,hξ⟩
    obtain rfl : Q = flatCartesianGram := hQ
    have hξ' : ξ ≠ 0 := by
      intro h; simp [h] at hξ
    have hf : markedComparisonSymbol flatCartesianGram χ ξ = flatWeightedSymbol ξ := by
      rw [markedComparisonSymbol,markedFramedSymbol_flat, ← add_smul]; simp
    let p₀ : PoleCartesianGram × (ℝ × (Fin 4 → ℝ)) := (flatCartesianGram,χ,ξ)
    have hp : ContinuousAt (fun p : PoleCartesianGram × (ℝ × (Fin 4 → ℝ)) => (p.1,p.2.2)) p₀ := by fun_prop
    have ha : ContinuousAt (fun p : PoleCartesianGram × (ℝ × (Fin 4 → ℝ)) => markedFramedSymbol p.1 p.2.2) p₀ :=
      ContinuousAt.comp (f := fun p : PoleCartesianGram × (ℝ × (Fin 4 → ℝ)) => (p.1,p.2.2)) (g := fun p : PoleCartesianGram × (Fin 4 → ℝ) => markedFramedSymbol p.1 p.2) (x := p₀) (principal_continuous ξ) hp
    have hc : ContinuousAt (fun p : PoleCartesianGram × (ℝ × (Fin 4 → ℝ)) =>
        markedComparisonSymbol p.1 p.2.1 p.2.2) (flatCartesianGram,χ,ξ) := by
      apply ContinuousAt.add
      · exact (by fun_prop : ContinuousAt (fun p : PoleCartesianGram × (ℝ × (Fin 4 → ℝ)) => 1-p.2.1) _).smul
          ha
      · exact (continuousAt_fst.comp continuousAt_snd).smul
          (flatWeightedSymbol.toContinuousLinearMap.continuous.continuousAt.comp (f := fun p : PoleCartesianGram × (ℝ × (Fin 4 → ℝ)) => p.2.2) (continuousAt_snd.comp continuousAt_snd))
    exact mem_interior_iff_mem_nhds.mpr ((continuous_id.matrix_det.continuousAt.comp hc).eventually_ne (by change (markedComparisonSymbol flatCartesianGram χ ξ).det ≠ 0; rw [hf]; exact flatWeightedSymbol_det_ne_zero hξ'))
  obtain ⟨S,T,hS,_,h0,hK,hST⟩ := generalized_tube_lemma isCompact_singleton
    (isCompact_Icc.prod (isCompact_sphere (0 : Fin 4 → ℝ) 1)) isOpen_interior hm
  filter_upwards [hS.mem_nhds (h0 (mem_singleton _))] with Q hQ
  intro χ hχ ξ hξ
  have hp : (χ,ξ) ∈ K := ⟨hχ,by simpa [Metric.mem_sphere] using hξ⟩
  exact (interior_subset (s := U) (hST (a := (Q,χ,ξ)) ⟨hQ,hK hp⟩) : (Q,χ,ξ) ∈ U)

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [I.Boundaryless] [T2Space M]
  [T2Space (TangentBundle I M)] {p : M}

/-- One exterior works for every cutoff value and every nonzero covector. -/
theorem markedComparisonSymbol_eventually_elliptic (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (F : PoleModel ≃L[ℝ] TangentSpace I p) (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ χ ∈ Icc (0:ℝ) 1, ∀ ξ : Fin 4 → ℝ, ξ ≠ 0 →
      (markedComparisonSymbol (invertedCartesianGram g C x) χ ξ).det ≠ 0 := by
  obtain ⟨B,_,hb⟩ := invertedCartesianGram_bounds g C F hn ho
  have ht : Tendsto (invertedCartesianGram g C) poleCoordinateInfinity (𝓝 flatCartesianGram) := by
    rw [← tendsto_sub_nhds_zero_iff,tendsto_zero_iff_norm_tendsto_zero]
    apply squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) (hb.mono fun _ h => h.1)
    have ht0 : Tendsto (fun x : PoleModel => ‖x‖⁻¹) poleCoordinateInfinity (𝓝 0) :=
      tendsto_inv_atTop_zero.comp (tendsto_comap : Tendsto (fun x : PoleModel => ‖x‖) _ _)
    simpa using (ht0.pow 2).const_mul B
  filter_upwards [ht.eventually near_flat_comparison] with x hx
  intro χ hχ ξ hξ
  have hr := norm_pos_iff.mpr hξ
  have hdet := hx χ hχ (‖ξ‖⁻¹ • ξ) (by simp [norm_smul,hr.ne'])
  have hlin : markedComparisonSymbol (invertedCartesianGram g C x) χ (‖ξ‖⁻¹ • ξ) =
      ‖ξ‖⁻¹ • markedComparisonSymbol (invertedCartesianGram g C x) χ ξ := by
    simp only [markedComparisonSymbol,markedFramedSymbol_smul,map_smul,smul_add,smul_comm ‖ξ‖⁻¹]
  rw [hlin,Matrix.det_smul] at hdet
  exact right_ne_zero_of_mul hdet

end SmoothPoincare.MasterTwo
