import SmoothPoincare.QAF.TameMovingWallMass

/-! # A uniform outer contribution on the original wall

Prepared for Edward B. Baker III, 3 December 2026, with OpenAI Codex assistance.
Strict taming at the wall is an explicit input. A possible wall point mass is
included in the outer integral; radial dividing spheres may carry mass.
-/
noncomputable section
open Metric Set MeasureTheory ContinuousAlternatingMap DifferentialGeometry SmoothPoincare.MasterTwo
open scoped ContDiff RealInnerProductSpace
namespace SmoothPoincare.QAF
local notation "V" => PoleModel

def tameWallOuterLines (g : TameWallGeometry) (s : ℝ) : Set (TameWallLine g) :=
  {p | s ≤ ‖p.point‖}

theorem isClosed_tameWallOuterLines (g : TameWallGeometry) (s : ℝ) :
    IsClosed (tameWallOuterLines g s) :=
  isClosed_le continuous_const (TameWallLine.continuous_point g).norm

/-- At one fixed positive radius, every normalized admissible test places at
least half its mass in the compact exterior up to and including the wall. -/
theorem TameWallGeometry.exists_half_mass_on_outer (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    (hJ : ContDiffOn ℝ ∞ g.J (closedBall 0 g.radius)) :
    ∃ s : ℝ, 0 < s ∧ s < g.radius ∧ ∀ T : TameWallTest g,
      1/2 ≤ T.measure.real (tameWallOuterLines g s) := by
  obtain ⟨k,C,hk,hC,hall⟩ := g.exists_uniform_movingCentre_mass j href hJ
    (r := 0) le_rfl g.radius_pos
  let s := min (min k (g.radius/2)) (min 1 (1/(2*(C+1))))
  have hs : 0 < s := by dsimp [s]; have := g.radius_pos; positivity
  have hsk : s ≤ k := (min_le_left ..).trans (min_le_left ..)
  have hsR : s ≤ g.radius/2 := (min_le_left ..).trans (min_le_right ..)
  have hs1 : s ≤ 1 := (min_le_right ..).trans (min_le_left ..)
  have hhalf : s ≤ 1/(2*(C+1)) := (min_le_right ..).trans (min_le_right ..)
  have hcs : C*s^2 ≤ 1/2 := by
    have hh := (le_div_iff₀ (by positivity)).mp hhalf
    nlinarith only [hh,hs,mul_nonneg (mul_nonneg hC hs.le) (sub_nonneg.mpr hs1)]
  refine ⟨s,hs,by linarith [g.radius_pos],?_⟩
  intro T
  have hb := (hall T 0 (mem_closedBall_self le_rfl) s hs hsk).trans hcs
  have hmb := T.spatialMarginal_apply (measurableSet_closedBall (x := (0:V)) (ε := s))
  have hsub : (tameWallOuterLines g s)ᶜ ⊆ TameWallLine.point ⁻¹' closedBall (0:V) s := by
    intro p hp
    exact mem_closedBall_zero_iff.mpr (le_of_not_ge hp)
  have hm := measureReal_mono (μ := T.measure) hsub
  change T.spatialMarginal.real (closedBall 0 s) ≤ _ at hb
  rw [Measure.real,hmb] at hb
  have htot := measureReal_add_measureReal_compl (μ := T.measure)
    (isClosed_tameWallOuterLines g s).measurableSet
  rw [probReal_univ] at htot
  change T.measure.real (tameWallOuterLines g s)ᶜ ≤ (T.measure _).toReal at hm
  linarith

/-- The positive annular minimum for the given field and the half-mass bound
combine into a strictly positive uniform outer contribution. -/
theorem TameWallGeometry.exists_positive_outer_integral (g : TameWallGeometry)
    (j : TameOrthogonalComplex) (href : ∀ u v, g.reference ![u,v] = ⟪j.I u,v⟫)
    (hJ : ContDiffOn ℝ ∞ g.J (closedBall 0 g.radius)) {F : V → PoleTwoForm}
    (hF : ContinuousOn F {x | 0 < ‖x‖ ∧ ‖x‖ ≤ g.radius})
    (htame : ∀ x, 0 < ‖x‖ → ‖x‖ ≤ g.radius → ∀ v ≠ 0, 0 < F x ![v,g.J x v]) :
    ∃ s c : ℝ, 0 < s ∧ s < g.radius ∧ 0 < c ∧
      (∀ p ∈ tameWallOuterLines g s, c ≤ g.normalizedEvaluation F p) ∧
      ∀ T : TameWallTest g, 1/2 ≤ T.measure.real (tameWallOuterLines g s) ∧
        c/2 ≤ ∫ p in tameWallOuterLines g s, g.normalizedEvaluation F p ∂T.measure := by
  obtain ⟨s,hs,hsR,hmass⟩ := g.exists_half_mass_on_outer j href hJ
  let S := tameWallOuterLines g s
  have hc : IsCompact S := (isClosed_tameWallOuterLines g s).isCompact
  have hclosed := isClosed_tameWallOuterLines g s
  have he : ContinuousOn (g.normalizedEvaluation F) S := by
    have hfp : ContinuousOn (fun p : TameWallLine g => F p.point) S :=
      hF.comp (TameWallLine.continuous_point g).continuousOn fun p hp =>
        ⟨hs.trans_le hp,mem_closedBall_zero_iff.mp p.point_mem⟩
    exact (continuous_snd.comp continuous_subtype_val).continuousOn.clm_apply hfp
  obtain ⟨c,hcpos,hmin⟩ := hc.exists_forall_le' he (a := 0) (by
    intro p hp
    obtain ⟨q,rfl⟩ := g.exists_markPlane p
    rw [g.normalizedEvaluation_markPlane]
    exact div_pos (htame _ (hs.trans_le hp) (mem_closedBall_zero_iff.mp q.point_mem) _ q.vector_ne_zero)
      (g.reference_pos _ q.point_mem _ q.vector_ne_zero))
  refine ⟨s,c,hs,hsR,hcpos,hmin,?_⟩
  intro T
  refine ⟨hmass T,?_⟩
  have hi := setIntegral_mono_on (μ := T.measure) (integrable_const c).integrableOn
    (he.integrableOn_compact hc) hclosed.measurableSet hmin
  rw [setIntegral_const,smul_eq_mul] at hi
  nlinarith only [hi,mul_le_mul_of_nonneg_right (hmass T) hcpos.le]

/-- Two disjoint radial thresholds yield the E30 action reserve. The candidate
primitive must already match the original extension on an actual two-sided
collar. The annulus includes whichever boundary circles carry atoms. -/
theorem TameWallTest.wallAction_lower_of_matched_primitive (g : TameWallGeometry)
    (T : TameWallTest g) {A P : V → V [⋀^Fin 1]→L[ℝ] ℝ} {U : Set V}
    (hU : IsOpen U) (hdom : closedBall 0 g.radius ⊆ U)
    (hA : ContDiffOn ℝ ∞ A U) (hP : ContDiffOn ℝ ∞ P U)
    {r t : ℝ} (hr : 0 ≤ r) (hrR : r < g.radius) (ht : 0 < t)
    (hcollar : EqOn A P {x | r < ‖x‖ ∧ ‖x‖ < g.radius + t})
    {δ s c : ℝ} (hδs : δ < s) (hc : 0 < c)
    (houter : ∀ p ∈ tameWallOuterLines g s, c/2 ≤ g.normalizedEvaluation (extDeriv P) p)
    (hmass : 1/2 ≤ T.measure.real (tameWallOuterLines g s))
    (hmiddle : ∀ p : TameWallLine g, δ < ‖p.point‖ → ‖p.point‖ < s →
      0 ≤ g.normalizedEvaluation (extDeriv P) p)
    (hloss : (∫ p in TameWallLine.point ⁻¹' closedBall (0 : V) δ,
      max 0 (-g.normalizedEvaluation (extDeriv P) p) ∂T.measure) ≤ c/8) :
    c/8 ≤ T.wallAction A := by
  classical
  let f := g.normalizedEvaluation (extDeriv P)
  let S := tameWallOuterLines g s
  let D := TameWallLine.point (g := g) ⁻¹' closedBall (0 : V) δ
  have hS : MeasurableSet S := (isClosed_tameWallOuterLines g s).measurableSet
  have hD : MeasurableSet D := (TameWallLine.continuous_point g).measurable measurableSet_closedBall
  have hf : Integrable f T.measure := T.integrable_normalizedEvaluation ((DifferentialForm.contDiffOn_extDeriv_infty P hP hU).continuousOn.mono hdom)
  have hneg : Integrable (fun p => max 0 (-f p)) T.measure := (integrable_const (0 : ℝ)).sup hf.neg
  have hbound (p : TameWallLine g) : S.indicator (fun _ => c/2) p ≤
      f p + D.indicator (fun p => max 0 (-f p)) p := by
    by_cases ha : p ∈ S
    · have hb : p ∉ D := fun h => hδs.not_ge ((show s ≤ ‖p.point‖ from ha).trans (mem_closedBall_zero_iff.mp h))
      simpa only [indicator_of_mem ha,indicator_of_notMem hb,add_zero] using houter p ha
    · by_cases hb : p ∈ D
      · rw [indicator_of_notMem ha,indicator_of_mem hb]
        linarith only [le_max_right (0:ℝ) (-f p)]
      · rw [indicator_of_notMem ha,indicator_of_notMem hb,add_zero]
        exact hmiddle p (lt_of_not_ge (fun h => hb (mem_closedBall_zero_iff.mpr h))) (lt_of_not_ge ha)
  have hi := integral_mono ((integrable_const (c/2)).indicator hS) (hf.add (hneg.indicator hD)) hbound
  change (∫ p, S.indicator (fun _ => c/2) p ∂T.measure) ≤
    ∫ p, f p + D.indicator (fun p => max 0 (-f p)) p ∂T.measure at hi
  rw [integral_indicator hS,setIntegral_const,smul_eq_mul,
    integral_add hf (hneg.indicator hD),integral_indicator hD] at hi
  rw [T.wallAction_eq_of_collar hU hdom hA hP hr hrR ht hcollar]
  change c/8 ≤ ∫ p, f p ∂T.measure
  dsimp only [S,D,f] at hi ⊢
  nlinarith only [hi,hloss,mul_le_mul_of_nonneg_right hmass hc.le]

end SmoothPoincare.QAF
