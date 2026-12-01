import SmoothPoincare.QAF.MarkedClutchSmoothing

/-! Public type, axiom and marked application checks, 1 December 2026.
Prepared for Edward B. Baker III with OpenAI Codex. QAF-F09-E02, input c6c8e6e9.
Selected lead GPT-6.2 Astra/ultra, independent serving settings unavailable.
Run from the pinned formalization package. -/

open SmoothPoincare.QAF

-- The angular parameter and ordered degrees
#check clutchParameter
#print axioms clutchParameter
#check clutchParameter_coe
#print axioms clutchParameter_coe
#check reflectedClutchLeftFactor
#print axioms reflectedClutchLeftFactor
#check reflectedClutchRightFactor
#print axioms reflectedClutchRightFactor
#check reflectedClutchLeftFactor_coe
#print axioms reflectedClutchLeftFactor_coe
#check reflectedClutchRightFactor_coe
#print axioms reflectedClutchRightFactor_coe
#check reflectedClutchLeftFactor_contMDiff
#print axioms reflectedClutchLeftFactor_contMDiff
#check reflectedClutchRightFactor_contMDiff
#print axioms reflectedClutchRightFactor_contMDiff
#check clutchFactors_homotopic_of_characteristicNumbers
#print axioms clutchFactors_homotopic_of_characteristicNumbers

-- The relative approximation
#check Continuous.exists_contMDiff_approx_and_eqOn
#print axioms Continuous.exists_contMDiff_approx_and_eqOn
#check exists_smoothClutchFactor_close
#print axioms exists_smoothClutchFactor_close
#check exists_smoothClutchFactor
#print axioms exists_smoothClutchFactor

-- Ordered matrix action and its sign
#check clutchSpinMatrix
#print axioms clutchSpinMatrix
#check clutchSpinMatrix_mulVec
#print axioms clutchSpinMatrix_mulVec
#check clutchSpinMatrix_mulVec_of_unit
#print axioms clutchSpinMatrix_mulVec_of_unit
#check clutchSpinMatrix_contDiff
#print axioms clutchSpinMatrix_contDiff
#check clutchSpinMatrix_det_pos
#print axioms clutchSpinMatrix_det_pos
#check clutchSpinMatrix_eq_reflectedClutchMatrix
#print axioms clutchSpinMatrix_eq_reflectedClutchMatrix

-- The matrix path and original marked frame
#check exists_smoothClutchMatrix_of_factorHomotopies
#print axioms exists_smoothClutchMatrix_of_factorHomotopies
#check MarkedEnd.existsFrame_of_clutchSpinDegrees
#print axioms MarkedEnd.existsFrame_of_clutchSpinDegrees

#print exists_smoothClutchFactor
#print clutchSpinMatrix
#print exists_smoothClutchMatrix_of_factorHomotopies
#print MarkedEnd.existsFrame_of_clutchSpinDegrees

noncomputable section

open Manifold Matrix Metric TopologicalSpace SmoothPoincare.MasterTwo SmoothPoincare.QAF
open scoped ContDiff Manifold Matrix.Norms.Elementwise Quaternion

local notation "S³" => Metric.sphere (0 : PoleModel) 1
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘₄" => 𝓘(ℝ, PoleModel)
local notation "Mat₄" => Matrix (Fin 4) (Fin 4) ℝ
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

-- Evaluate the two closed plateau rims and test the compact endpoint on an arbitrary vector.
example (a b : C(S³, ClutchSphere))
    (ha : ContMDiff 𝓘₃ 𝓘(ℝ, ℍ) ∞ (fun n => (a n : ℍ)))
    (hb : ContMDiff 𝓘₃ 𝓘(ℝ, ℍ) ∞ (fun n => (b n : ℍ)))
    (left : reflectedClutchLeftFactor.Homotopic a)
    (right : reflectedClutchRightFactor.Homotopic b) :
    ∃ P : ℝ × S³ → Mat₄, (∀ n, P (1/4, n) = reflectedClutchMatrix (quatInclusion n)) ∧
      ∀ n v, P (3/4, n) *ᵥ (Quaternion.linearIsometryEquivTuple v : Fin 4 → ℝ) =
        (Quaternion.linearIsometryEquivTuple ((a n : ℍ) * v * (b n : ℍ)⁻¹) : Fin 4 → ℝ) := by
  obtain ⟨P, _, _, start, finish⟩ := exists_smoothClutchMatrix_of_factorHomotopies a b ha hb left right
  refine ⟨P, start _ le_rfl, ?_⟩
  intro n v
  rw [finish _ le_rfl]
  exact clutchSpinMatrix_mulVec_of_unit (mem_sphere_zero_iff_norm.mp (b n).property) v

-- Independent extraction from the integrated theorem on the original open sets.
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p : M} (T : MarkedEnd I p)

example {r s : ℝ} (hr : T.held < r) (hrs : r < s) (hs : s < T.outer)
    (K : PositiveTangentFrame T (T.outerFrameDomain s hs.le)) (g : S³ → Mat₄)
    (flat : ∀ (x : T.neighborhood) (hx : x.val ∈ T.outerFrameDomain s hs.le),
      K.column ⟨x.val, hx⟩ = T.compactClutchColumn g x)
    (a b : C(ClutchSphere, ClutchSphere))
    (ha : ContMDiff 𝓘₃ 𝓘(ℝ, ℍ) ∞ (fun n => (a (clutchParameter n) : ℍ)))
    (hb : ContMDiff 𝓘₃ 𝓘(ℝ, ℍ) ∞ (fun n => (b (clutchParameter n) : ℍ)))
    (lift : ∀ n, clutchSpinMatrix (a (clutchParameter n)) (b (clutchParameter n)) = g n)
    (hEuler : clutchSphereDegree a - clutchSphereDegree b = 2)
    (hPontryagin : 2 * (clutchSphereDegree a + clutchSphereDegree b) = 0) :
    ∃ F : PositiveTangentFrame T (poleOpen p),
      (∀ x : T.outerFrameDomain s hs.le, F.column (Opens.inclusion
        (T.outerFrameDomain_le_poleOpen hs (T.held_pos.trans (hr.trans hrs)).le) x) = K.column x) ∧
      T.heldTail ⊆ (T.innerFrameCollar r : Set M) ∧
      ∀ x : T.innerFrameCollar r,
        F.column (Opens.inclusion (T.innerFrameCollar_le_poleOpen r) x) 3 =
          mfderiv 𝓘₄ I T.poleChart.chart.symm (T.poleChart.chart x.val)
            (fderiv ℝ poleInversion (poleInversion (T.poleChart.chart x.val))
              (-(EuclideanSpace.basisFun (Fin 4) ℝ 3))) := by
  obtain ⟨F, hK, hheld, hinner⟩ :=
    T.existsFrame_of_clutchSpinDegrees hr hrs hs K g flat a b ha hb lift hEuler hPontryagin
  refine ⟨F, hK, hheld, fun x => (congrFun (hinner x) 3).trans ?_⟩
  simpa [reflectedCartesianColumn, MarkedEnd.invertedCoord] using
    T.reflectedTangentColumn_eq_chart (⟨x.val, x.property.1⟩ : T.neighborhood) 3

end
