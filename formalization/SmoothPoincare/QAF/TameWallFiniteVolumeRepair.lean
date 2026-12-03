import SmoothPoincare.QAF.TameWallMatchedAction
import SmoothPoincare.QAF.TameWallMatchedAnnulus
import SmoothPoincare.QAF.TameWallMatchedPrimitive

/-! # Finite volume, uniform test action and relative repair on the original wall

For Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
The reference-normalized chart is the fixed chart of TAM E13/E30.
The strict-taming hypothesis includes the original wall. The exterior
primitive and every point of its wall neighborhood agree literally.
-/
noncomputable section
open Set Metric MeasureTheory Filter DifferentialGeometry ContinuousAlternatingMap
open SmoothPoincare.MasterTwo
open scoped Topology ContDiff RealInnerProductSpace
namespace SmoothPoincare.QAF
local notation "V" => PoleModel
local notation "One" => V [⋀^Fin 1]→L[ℝ] ℝ

/-- Any smooth extension with this zero core and collar value has a positive
action reserve uniform over every normalized admissible test. -/
theorem tameCoefficient_uniform_wallAction (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    {A Ab : V → One} {G : V → PoleTwoForm} {U W : Set V} (hU : IsOpen U)
    (hA : ContDiffOn ℝ ∞ A U) (hAdom : {x | 0 < ‖x‖ ∧ ‖x‖ ≤ g.radius} ⊆ U)
    (hW : IsOpen W) (hAb : ContDiffOn ℝ ∞ Ab W) (hK : closedBall 0 g.radius ⊆ W)
    (hnear : EqOn Ab 0 (ball 0 (g.radius/4))) (hmatch : EqOn Ab A {x | g.radius/2 ≤ ‖x‖})
    (hJ : ContDiffOn ℝ ∞ g.J (closedBall 0 g.radius))
    (ht : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ g.radius → ∀ v ≠ 0, 0 < extDeriv A x ![v,g.J x v])
    (hG : EqOn G (extDeriv A) (roundShell 0 g.radius))
    (hGi : IntegrableOn G (ball 0 g.radius) volume)
    (hH : IntegrableOn (fun x => tameInvariantPart (g.J x) (G x)) (ball 0 g.radius) volume)
    (hB : MemLp (fun x => tameAntiInvariantPart (g.J x) (G x)) 2 (volume.restrict (ball 0 g.radius))) :
    ∃ k > 0, ∀ T : TameWallTest g, k ≤ T.wallAction Ab := by
  obtain ⟨hDi,hcut,hweak⟩ := tameWall_relativeDefect_data g.radius_pos hU hA
    (fun x hx => hAdom ⟨hx.1,hx.2.le⟩) hW hAb hK hmatch hG hGi
  have hout := g.exists_relativeSmoothing_outer_middle_of_cutoff j href hJ
    hU hA hAdom hW hAb hK ht hG hcut hmatch
  have hS : MeasurableSet (roundShell 0 g.radius) :=
    ((isOpen_lt continuous_const continuous_norm).inter
      (isOpen_lt continuous_norm continuous_const)).measurableSet
  have htae : ∀ᵐ x ∂volume.restrict (ball (0 : V) g.radius), ∀ v, 0 ≤ G x ![v,g.J x v] := by
    rw [← Measure.restrict_congr_set (roundShell_ae_eq_ball g.radius)]
    filter_upwards [ae_restrict_mem (μ := volume) hS] with x hx v
    by_cases hv : v = 0
    · subst v
      rw [_root_.map_zero,(G x).map_eq_zero_of_eq (i := (0 : Fin 2)) (j := 1) _ rfl (by decide)]
    · rw [hG hx]
      exact (ht x hx.1 hx.2.le v hv).le
  apply uniform_wallAction_of_relativeSmoothing g hW hK hAb hnear
    (fun ε hε heR => exists_tameWallRelativeSmoothing_primitive g.radius_pos hε heR hW hAb hK
      hDi hcut hweak) hout
  intro η hη
  obtain ⟨d,hd,hl⟩ := uniform_inner_negative_action_of_coefficients g j href hJ hGi hH hB htae η hη
  exact ⟨d,hd,fun δ hδ hδd T ε hε heδ => (hl δ hδ hδd T ε hε heδ).2⟩

/-- Relative repair at the E30 coefficient exponents for the actual exact
punctured curvature and any representative agreeing there. -/
theorem tameCoefficient_tameWallRelativeRepair (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    {A : V → One} {G : V → PoleTwoForm} {U : Set V} (hU : IsOpen U)
    (hA : ContDiffOn ℝ ∞ A U) (hAdom : {x | 0 < ‖x‖ ∧ ‖x‖ ≤ g.radius} ⊆ U)
    (hJ : ContDiffOn ℝ ∞ g.J (closedBall 0 g.radius))
    (ht : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ g.radius → ∀ v ≠ 0, 0 < extDeriv A x ![v,g.J x v])
    (hG : EqOn G (extDeriv A) (roundShell 0 g.radius))
    (hGi : IntegrableOn G (ball 0 g.radius) volume)
    (hH : IntegrableOn (fun x => tameInvariantPart (g.J x) (G x)) (ball 0 g.radius) volume)
    (hB : MemLp (fun x => tameAntiInvariantPart (g.J x) (G x)) 2 (volume.restrict (ball 0 g.radius))) :
    ∃ (P : V → One) (N O : Set V), IsOpen N ∧ closedBall 0 g.radius ⊆ N ∧ ContDiffOn ℝ ∞ P N ∧
      IsOpen O ∧ (ball 0 g.radius)ᶜ ⊆ O ∧ EqOn P A O ∧
      ∀ x ∈ closedBall 0 g.radius, ∀ v ≠ 0, 0 < extDeriv P x ![v,g.J x v] := by
  obtain ⟨Ab,N,hN,hK,hAb,hnear,hmatch⟩ := exists_tameWall_collarExtension g.radius_pos hU hA hAdom
  obtain ⟨k,hk,hall⟩ := tameCoefficient_uniform_wallAction g j href hU hA hAdom hN hAb hK
    hnear hmatch hJ ht hG hGi hH hB
  obtain ⟨P,O,hO,hKO,he,hP,htP⟩ := exists_tameWall_repair_of_uniform_action g
    hN hK hAb hmatch (fun T => hk.trans_le (hall T))
  exact ⟨P,N,O,hN,hK,hP,hO,hKO,he,htP⟩

/-- A single finite unhalved square on the given punctured germ gives a smooth
primitive strictly taming the given structure throughout the original closed
ball and literally equal to the original primitive across its outer wall. -/
theorem finiteVolume_tameWallRelativeRepair (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (hI : g.J 0 = j.I)
    (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    {A : V → One} {U W : Set V} (hU : IsOpen U) (hW : IsOpen W)
    (hA : ContDiffOn ℝ ∞ A U) (hJ : ContDiffOn ℝ ∞ g.J W)
    (hAdom : {x : V | 0 < ‖x‖ ∧ ‖x‖ ≤ g.radius} ⊆ U) (hJdom : closedBall 0 g.radius ⊆ W)
    (hp : ∀ x ∈ closedBall 0 g.radius, HasPositivePairedBasis (g.J x))
    (ht : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ g.radius → ∀ v ≠ 0, 0 < extDeriv A x ![v,g.J x v])
    (hfinite : cartesianCurvatureSquareMeasure A (roundShell 0 g.radius) < ⊤) :
    ∃ (P : V → One) (N O : Set V), IsOpen N ∧ closedBall 0 g.radius ⊆ N ∧ ContDiffOn ℝ ∞ P N ∧
      IsOpen O ∧ (ball 0 g.radius)ᶜ ⊆ O ∧ EqOn P A O ∧
      ∀ x ∈ closedBall 0 g.radius, ∀ v ≠ 0, 0 < extDeriv P x ![v,g.J x v] := by
  obtain ⟨hGi,hH,hB,_⟩ := finiteVolume_wallCoefficientInput hU hW g.radius_pos hA hJ hAdom hJdom
    g.sq_neg hp (by rw [hI]; exact j.orth) (fun x hx => ht x hx.1 hx.2.le) hfinite
    (G := extDeriv A) (fun _ _ => rfl)
  exact tameCoefficient_tameWallRelativeRepair g j href hU hA hAdom (hJ.mono hJdom) ht
    (G := extDeriv A) (fun _ _ => rfl) hGi hH hB

end SmoothPoincare.QAF
