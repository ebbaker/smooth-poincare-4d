import SmoothPoincare.MasterTwo.WeightedGaugeCoefficients
import SmoothPoincare.MasterTwo.WeightedFlatProjection

/-! # Chiral coefficients in the projected negative frame
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The Gram matrix is that of the physical metric in the inverted coordinates.
The six increasing pairs are in the order 01, 02, 03, 12, 13, 23. -/
noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Analysis Filter Matrix
open scoped Manifold ContDiff Topology Matrix.Norms.Elementwise BigOperators

namespace SmoothPoincare.MasterTwo

private def leftIndex : Fin 6 → Fin 4 := ![0,0,0,1,1,2]
private def rightIndex : Fin 6 → Fin 4 := ![1,2,3,2,3,3]

/-- Second exterior power of the actual inverse Gram matrix in increasing pairs. -/
def cartesianExteriorCometric (Q : PoleCartesianGram) (a b : Fin 6) : ℝ :=
  cartesianCometric Q (leftIndex a) (leftIndex b) * cartesianCometric Q (rightIndex a) (rightIndex b) -
  cartesianCometric Q (leftIndex a) (rightIndex b) * cartesianCometric Q (rightIndex a) (leftIndex b)

/-- On the orientation-reversing chart the physical negative projection is
one half of the identity *plus* the density times the ordinary coordinate
star times the second exterior power of the cometric. -/
def cartesianEndNegativePart (Q : PoleCartesianGram) (u : Fin 6 → ℝ) : Fin 6 → ℝ :=
  fun a => (u a + cartesianVolumeRatio Q * flatCoordinateStar
    (fun i => ∑ b, cartesianExteriorCometric Q i b * u b) a) / 2

private def rawPositive (k : Fin 3) : Fin 6 → ℝ :=
  ![![1,0,0,0,0,1], ![0,1,0,0,-1,0], ![0,0,1,1,0,0]] k

private def topSlot (i : Fin 3) : Fin 6 := i.castLE (by decide)

/-- Three leading components of the projections of the three frozen raw
basis vectors. The norm of each frozen raw vector in the Euclidean metric is √2. -/
def cartesianProjectedFrame (Q : PoleCartesianGram) : Matrix (Fin 3) (Fin 3) ℝ :=
  Matrix.of fun i j => cartesianEndNegativePart Q (rawPositive j) (topSlot i)

/-- Coordinates of √2 times the projection, in the projected normalized basis.
The two factors of √2 account for the operator and the basis normalization. -/
def cartesianChiralOutput (Q : PoleCartesianGram) (u : Fin 6 → ℝ) : Fin 3 → ℝ :=
  (2 : ℝ) • (cartesianProjectedFrame Q)⁻¹.mulVec (fun i => cartesianEndNegativePart Q u (topSlot i))

/-- The Euclidean degree-two cometric is the identity on increasing pairs. -/
theorem cartesianExteriorCometric_flat (a b : Fin 6) :
    cartesianExteriorCometric flatCartesianGram a b = if a = b then 1 else 0 := by
  have h : Matrix.of flatCartesianGram = 1 := by ext i j; rfl
  fin_cases a <;> fin_cases b <;>
    norm_num [cartesianExteriorCometric, cartesianCometric, h, Matrix.one_apply, leftIndex, rightIndex]

theorem cartesianEndNegativePart_flat (u : Fin 6 → ℝ) :
    cartesianEndNegativePart flatCartesianGram u = flatCoordinatePositiveProjection u := by
  have h : Matrix.of flatCartesianGram = 1 := by ext i j; rfl
  funext a
  simp [cartesianEndNegativePart, cartesianVolumeRatio, h, cartesianExteriorCometric_flat, flatCoordinatePositiveProjection,
    ite_mul, div_eq_inv_mul]

theorem cartesianProjectedFrame_flat : cartesianProjectedFrame flatCartesianGram = 1 := by
  ext i j
  change cartesianEndNegativePart flatCartesianGram _ _ = _
  rw [cartesianEndNegativePart_flat]
  fin_cases i <;> fin_cases j <;>
    norm_num [flatCoordinatePositiveProjection, flatCoordinateStar, rawPositive, topSlot, Matrix.one_apply]

theorem cartesianChiralOutput_flat (u : Fin 6 → ℝ) :
    cartesianChiralOutput flatCartesianGram u = ![u 0 + u 5, u 1 - u 4, u 2 + u 3] := by
  simp only [cartesianChiralOutput, cartesianProjectedFrame_flat, inv_one, one_mulVec,
    cartesianEndNegativePart_flat]
  funext i
  fin_cases i <;> norm_num [topSlot, flatCoordinatePositiveProjection, flatCoordinateStar, vecHead, vecTail] <;> ring

/-- Reading the leading three slots recovers any supplied coefficients of the
full projected form when the projected frame minor is nonsingular. -/
theorem cartesianChiralOutput_of_representation (Q : PoleCartesianGram) (u : Fin 6 → ℝ)
    (c : Fin 3 → ℝ) (h : IsUnit (cartesianProjectedFrame Q).det)
    (hc : ∀ a, cartesianEndNegativePart Q u a =
      ∑ k, c k * cartesianEndNegativePart Q (rawPositive k) a) :
    cartesianChiralOutput Q u = (2 : ℝ) • c := by
  have he : (fun i => cartesianEndNegativePart Q u (topSlot i)) =
      (cartesianProjectedFrame Q).mulVec c := by
    funext i; rw [hc]; simp [Matrix.mulVec, dotProduct, cartesianProjectedFrame, mul_comm]
  rw [cartesianChiralOutput, he, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ h, one_mulVec]

/-- The projected components depend smoothly on the Gram matrix near the flat metric. -/
theorem contDiffAt_cartesianEndNegativePart (u : Fin 6 → ℝ) (a : Fin 6) :
    ContDiffAt ℝ ∞ (fun Q => cartesianEndNegativePart Q u a) flatCartesianGram := by
  have h : Matrix.of flatCartesianGram = 1 := by ext i j; rfl
  have hentry (i j : Fin 4) : ContDiffAt ℝ ∞ (fun Q => cartesianCometric Q i j) flatCartesianGram :=
    contDiffAt_inv_of_entries _ (by intro k l; change ContDiff ℝ ∞ fun G : PoleCartesianGram => G k l; fun_prop)
      (by simp [h]) i j
  have hden : ContDiffAt ℝ ∞ cartesianVolumeRatio flatCartesianGram :=
    (contDiff_det_of_entries Matrix.of (by intro i j; change ContDiff ℝ ∞ fun G : PoleCartesianGram => G i j; fun_prop)).contDiffAt.sqrt
      (by simp [h])
  have he (i j : Fin 6) : ContDiffAt ℝ ∞ (fun Q => cartesianExteriorCometric Q i j) flatCartesianGram :=
    ((hentry _ _).mul (hentry _ _)).sub ((hentry _ _).mul (hentry _ _))
  have hu : ContDiffAt ℝ ∞ (fun Q i => ∑ b, cartesianExteriorCometric Q i b * u b) flatCartesianGram :=
    contDiffAt_pi.mpr fun i => ContDiffAt.sum (fun b _ => (he i b).mul contDiffAt_const)
  have hS := (flatCoordinateStar.toContinuousLinearMap.contDiff.contDiffAt.comp flatCartesianGram hu)
  exact ((contDiffAt_const.add (hden.mul (contDiffAt_pi.mp hS a))).div_const 2)

private theorem smoothFrame : ContDiffAt ℝ ∞ cartesianProjectedFrame flatCartesianGram :=
  contDiffAt_pi.mpr fun i => contDiffAt_pi.mpr fun j => contDiffAt_cartesianEndNegativePart (rawPositive j) (topSlot i)

private theorem smoothOutput (u : Fin 6 → ℝ) (i : Fin 3) :
    ContDiffAt ℝ ∞ (fun Q => cartesianChiralOutput Q u i) flatCartesianGram := by
  let Id : Matrix (Fin 3) (Fin 3) ℝ → Matrix (Fin 3) (Fin 3) ℝ := id
  have hInv (j : Fin 3) : ContDiffAt ℝ ∞ (fun Q => (cartesianProjectedFrame Q)⁻¹ i j) flatCartesianGram :=
    (contDiffAt_inv_of_entries Id (by intro a b; dsimp [Id]; fun_prop)
      (x₀ := cartesianProjectedFrame flatCartesianGram) (by simp [Id, cartesianProjectedFrame_flat]) i j).comp _ smoothFrame
  change ContDiffAt ℝ ∞ (fun Q => (2 : ℝ) * ∑ j, (cartesianProjectedFrame Q)⁻¹ i j *
    cartesianEndNegativePart Q u (topSlot j)) flatCartesianGram
  exact contDiffAt_const.mul (ContDiffAt.sum (fun j _ => (hInv j).mul (contDiffAt_cartesianEndNegativePart u (topSlot j))))

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M}
  [I.Boundaryless] [T2Space M] [T2Space (TangentBundle I M)]

/-- At infinity the projected-frame minor is invertible and each coefficient of
the chiral row on a fixed Cartesian wedge input has the Euclidean limit and the
orders O(r⁻²), O(r⁻³) for its value error and derivative. -/
theorem markedChiralCoefficient_bounds (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
    (u : Fin 6 → ℝ) (i : Fin 3) :
    let G := invertedCartesianGram g C
    ∃ K : ℝ, 0 ≤ K ∧ ∀ᶠ x in poleCoordinateInfinity,
      IsUnit (cartesianProjectedFrame (G x)).det ∧
      |cartesianChiralOutput (G x) u i - ![u 0 + u 5, u 1 - u 4, u 2 + u 3] i| ≤ K * ‖x‖⁻¹ ^ 2 ∧
      ‖fderiv ℝ ((fun Q => cartesianChiralOutput Q u i) ∘ G) x‖ ≤ K * ‖x‖⁻¹ ^ 3 := by
  obtain ⟨K, hK, h⟩ := smooth_invertedGram_bounds g C F hn ho _ ((smoothOutput u i).of_le (by simp))
  obtain ⟨B, _, hb⟩ := smooth_invertedGram_bounds g C F hn ho (fun Q => (cartesianProjectedFrame Q).det)
    ((Matrix.contDiff_det.contDiffAt.comp _ smoothFrame).of_le (by simp))
  have hsmall : ∀ᶠ x in poleCoordinateInfinity, B * ‖x‖⁻¹ ^ 2 < 1 := by
    have ht : Tendsto (fun x : PoleModel => ‖x‖⁻¹) poleCoordinateInfinity (𝓝 0) :=
      tendsto_inv_atTop_zero.comp tendsto_comap
    exact (show Tendsto (fun x : PoleModel => B * ‖x‖⁻¹ ^ 2) poleCoordinateInfinity (𝓝 0) by
      simpa using (ht.pow 2).const_mul B).eventually_lt_const zero_lt_one
  refine ⟨K, hK, ?_⟩
  filter_upwards [h, hb, hsmall] with x hx bx sx
  have he := bx.1.trans_lt sx
  simp only [cartesianProjectedFrame_flat, Matrix.det_one, Real.norm_eq_abs, abs_lt] at he
  exact ⟨isUnit_iff_ne_zero.mpr (by linarith [he.1]), by simpa only [cartesianChiralOutput_flat, Real.norm_eq_abs] using hx⟩

end SmoothPoincare.MasterTwo
