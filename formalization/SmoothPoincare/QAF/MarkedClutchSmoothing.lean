import SmoothPoincare.QAF.ClutchFactorCoordinates
import SmoothPoincare.QAF.ClutchSpinMatrix
import SmoothPoincare.QAF.MarkedClutchExtension
import SmoothPoincare.QAF.RelativeClutchSmoothing

/-! # The marked frame from smooth ordered spin factors

For Edward B. Baker III with OpenAI Codex, 1 December 2026. QAF-F09-E02, input
`c6c8e6e9`, manuscript §2 (`relative_exterior.tex`, blob `181c2647`).
Selected lead GPT-6.2 Astra/ultra. Independent serving settings unavailable.
The compact frame, its flattening, the identification of its lift and the
two characteristic-number equations are geometric inputs to the application.
-/

noncomputable section

open Manifold Metric Set TopologicalSpace SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Matrix.Norms.Elementwise Quaternion

namespace SmoothPoincare.QAF

set_option backward.isDefEq.respectTransparency false

local notation "S³" => Metric.sphere (0 : PoleModel) 1
local notation "Mat₄" => Matrix (Fin 4) (Fin 4) ℝ
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘cyl" => ModelWithCorners.prod 𝓘(ℝ, ℝ) 𝓘₃
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

/-- Smooth two continuous factor homotopies and project them in the ordered tangent basis.
The resulting positive matrix path is stationary on neighborhoods of both endpoint slices. -/
theorem exists_smoothClutchMatrix_of_factorHomotopies (a b : C(S³, ClutchSphere))
    (ha : ContMDiff 𝓘₃ 𝓘(ℝ, ℍ) ∞ (fun n => (a n : ℍ)))
    (hb : ContMDiff 𝓘₃ 𝓘(ℝ, ℍ) ∞ (fun n => (b n : ℍ)))
    (left : reflectedClutchLeftFactor.Homotopic a)
    (right : reflectedClutchRightFactor.Homotopic b) :
    ∃ P : ℝ × S³ → Mat₄, ContMDiff 𝓘cyl 𝓘(ℝ, Mat₄) ∞ P ∧
      (∀ z, 0 < (P z).det) ∧
      (∀ t ≤ (1 : ℝ) / 4, ∀ n, P (t, n) = reflectedClutchMatrix (quatInclusion n)) ∧
      ∀ t : ℝ, 3 / 4 ≤ t → ∀ n, P (t, n) = clutchSpinMatrix (a n) (b n) := by
  obtain ⟨A, hA, unitA, startA, endA⟩ :=
    exists_smoothClutchFactor reflectedClutchLeftFactor_contMDiff ha left
  obtain ⟨B, hB, unitB, startB, endB⟩ :=
    exists_smoothClutchFactor reflectedClutchRightFactor_contMDiff hb right
  have pairSmooth : ContMDiff 𝓘cyl 𝓘(ℝ, ℍ × ℍ) ∞ (fun z => (A z, B z)) :=
    hA.prodMk_space hB
  have smooth : ContMDiff 𝓘cyl 𝓘(ℝ, Mat₄) ∞ (fun z => clutchSpinMatrix (A z) (B z)) :=
    ContDiff.comp_contMDiff (I := 𝓘cyl) (f := fun z : ℝ × S³ => (A z, B z))
      (g := fun p : ℍ × ℍ => clutchSpinMatrix p.1 p.2) clutchSpinMatrix_contDiff pairSmooth
  refine ⟨fun z => clutchSpinMatrix (A z) (B z), smooth,
    fun z => clutchSpinMatrix_det_pos (unitA z) (unitB z), ?_, ?_⟩
  · intro t ht n
    change clutchSpinMatrix (A (t, n)) (B (t, n)) = _
    rw [startA t ht n, startB t ht n, reflectedClutchLeftFactor_coe,
      reflectedClutchRightFactor_coe]
    exact clutchSpinMatrix_eq_reflectedClutchMatrix (quatInclusion_norm n)
  · intro t ht n
    change clutchSpinMatrix (A (t, n)) (B (t, n)) = _
    rw [endA t ht n, endB t ht n]

namespace MarkedEnd

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p : M} (T : MarkedEnd I p)

/-- Extend the specified compact frame from its smooth ordered lift and the two integer
equations on that lift. The returned frame retains every column on the original open sets. -/
theorem existsFrame_of_clutchSpinDegrees {r s : ℝ}
    (hr : T.held < r) (hrs : r < s) (hs : s < T.outer)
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
      ∀ x : T.innerFrameCollar r, F.column (Opens.inclusion (T.innerFrameCollar_le_poleOpen r) x) =
        T.reflectedTangentColumn (Opens.inclusion (show T.innerFrameCollar r ≤ T.neighborhood
          from inf_le_left) x) := by
  obtain ⟨left, right⟩ := clutchFactors_homotopic_of_characteristicNumbers a b hEuler hPontryagin
  obtain ⟨P, smooth, positive, start, finish⟩ :=
    exists_smoothClutchMatrix_of_factorHomotopies (a.comp clutchParameter) (b.comp clutchParameter)
      ha hb left right
  exact T.existsFrame_of_clutchHomotopy hr hrs hs K g flat P smooth.contMDiffOn
    (fun t _ n => positive (t, n)) (start 0 (by norm_num))
    (fun n => (finish 1 (by norm_num) n).trans (lift n))

end MarkedEnd
end SmoothPoincare.QAF
