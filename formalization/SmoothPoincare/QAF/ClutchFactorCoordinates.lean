import SmoothPoincare.QAF.ClutchDegrees
import SmoothPoincare.QAF.SphereAmbientRestriction

/-! # The ordered clutch factors in the marked angular coordinates

Prepared for Edward B. Baker III with OpenAI Codex assistance on 1 December 2026.
QAF-F09-E02 uses checkout `c6c8e6e9` and section `sec:relative` at manuscript
blob `181c2647`. The bounded execution slot was designated GPT-6.2 Sol/ultra.
Independent serving metadata is unavailable.
-/

noncomputable section

open Manifold Metric SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Quaternion

namespace SmoothPoincare.QAF

local notation "S³" => Metric.sphere (0 : PoleModel) 1
local notation "𝓘₃" => 𝓘(ℝ, EuclideanSpace ℝ (Fin 3))
local notation "𝓘ℍ" => 𝓘(ℝ, ℍ)
local instance : Fact (Module.finrank ℝ PoleModel = 3 + 1) := ⟨by simp [PoleModel]⟩

/-- The marked angular parameter, with its values restricted to unit quaternions. -/
def clutchParameter : C(S³, ClutchSphere) :=
  ⟨fun n => ⟨quatInclusion n, mem_sphere_zero_iff_norm.mpr (quatInclusion_norm n)⟩,
    quatInclusion_contMDiff.continuous.subtype_mk _⟩

@[simp] theorem clutchParameter_coe (n : S³) :
    (clutchParameter n : ℍ) = quatInclusion n := rfl

/-- The left factor of the reflected clutch in the marked angular coordinates. -/
def reflectedClutchLeftFactor : C(S³, ClutchSphere) :=
  (clutchSphereMap reflectedClutchLeftLinear).comp clutchParameter

/-- The right factor of the reflected clutch in the marked angular coordinates. -/
def reflectedClutchRightFactor : C(S³, ClutchSphere) :=
  (clutchSphereMap reflectedClutchRightLinear).comp clutchParameter

@[simp] theorem reflectedClutchLeftFactor_coe (n : S³) :
    (reflectedClutchLeftFactor n : ℍ) = quatInclusion n * clutchQuaternionK := rfl

@[simp] theorem reflectedClutchRightFactor_coe (n : S³) :
    (reflectedClutchRightFactor n : ℍ) = -(star (quatInclusion n)) * clutchQuaternionK := rfl

theorem reflectedClutchLeftFactor_contMDiff :
    ContMDiff 𝓘₃ 𝓘ℍ ∞ (fun n => (reflectedClutchLeftFactor n : ℍ)) :=
  reflectedClutchLeftLinear.contDiff.contMDiff.comp quatInclusion_contMDiff

theorem reflectedClutchRightFactor_contMDiff :
    ContMDiff 𝓘₃ 𝓘ℍ ∞ (fun n => (reflectedClutchRightFactor n : ℍ)) :=
  reflectedClutchRightLinear.contDiff.contMDiff.comp quatInclusion_contMDiff

/-- The compact-to-ball characteristic-number equations give homotopies from
the reflected factors to the supplied factors in the same marked coordinates. -/
theorem clutchFactors_homotopic_of_characteristicNumbers
    (a b : C(ClutchSphere, ClutchSphere))
    (hEuler : clutchSphereDegree a - clutchSphereDegree b = 2)
    (hPontryagin : 2 * (clutchSphereDegree a + clutchSphereDegree b) = 0) :
    reflectedClutchLeftFactor.Homotopic (a.comp clutchParameter) ∧
      reflectedClutchRightFactor.Homotopic (b.comp clutchParameter) := by
  obtain ⟨ha, hb⟩ := clutchSphere_factors_homotopic_to_reflected a b hEuler hPontryagin
  exact ⟨ha.symm.comp (.refl clutchParameter), hb.symm.comp (.refl clutchParameter)⟩

end SmoothPoincare.QAF
