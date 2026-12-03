import SmoothPoincare.MasterTwo.StandardRoundedCarve

/-! # The explicit first carve fixes the second attachment

The direction/level carrier records the unit angular direction and signed
level of the auxiliary charts. The attached carrier adds the actual second
bidisk along the level-zero second attachment. The formulas on this carrier
assert the representative identities, with smoothness in the verified
charts.
-/

open Filter Set DifferentialGeometry.Topology
open scoped ComplexConjugate Topology

namespace SmoothPoincare.MasterTwo

noncomputable section

private def inFirstCarveChart (x : ℂ × ℂ) : Prop :=
  x ∈ roundedCarveFirstSector ∧ ‖x.2‖ < 1 / 2

private def firstCarvePhase (x : ℂ × ℂ) : ℂ := x.1 / (‖x.1‖ : ℂ)

private def firstCarveNormal (x : ℂ × ℂ) : ℂ := (8 : ℝ) • conj x.2

/-- Physical flattening on direction and level. It uses the first angular
chart and is the identity on its complement. -/
def standardCarveDirectionLevelFlatten (p : (ℂ × ℂ) × ℝ) : (ℂ × ℂ) × ℝ := by
  classical
  exact if inFirstCarveChart p.1 then
    let q := standardRoundedCarve.shellFlatten (firstCarveNormal p.1, p.2)
    (roundedCarveFirstAttachment (firstCarvePhase p.1) q.1, q.2)
  else p

private theorem firstCarveNormal_attachment (θ w : ℂ) :
    firstCarveNormal (roundedCarveFirstAttachment θ w) = w := by
  change (8 : ℝ) • conj ((1 / 8 : ℝ) • conj w) = w
  have h : conj ((1 / 8 : ℝ) • conj w) = (1 / 8 : ℝ) • w := by
    simp only [Complex.real_smul, map_mul, Complex.conj_ofReal, Complex.conj_conj]
  rw [h, smul_smul, show (8 : ℝ) * (1 / 8) = 1 by norm_num, one_smul]

private theorem firstCarvePhase_attachment {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4) :
    firstCarvePhase (roundedCarveFirstAttachment θ w) = θ := by
  let r := Real.sqrt (1 - (1 / 8 : ℝ) ^ 2 * ‖w‖ ^ 2)
  have hn : ‖θ * (r : ℂ)‖ = r := by
    rw [norm_mul, hθ, one_mul, Complex.norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg _)]
  have hr : 0 < r := by
    have h := (roundedCarveFirstAttachment_margin hθ hw).2
    change 1 / 2 < ‖θ * (r : ℂ)‖ at h
    rw [hn] at h
    linarith
  change θ * (r : ℂ) / (‖θ * (r : ℂ)‖ : ℂ) = θ
  rw [hn, mul_div_cancel_right₀ _ (by exact_mod_cast hr.ne')]

/-- Agreement with the checked physical flattening on every valid first chart
point and at every level of its formula. -/
theorem standardCarveDirectionLevelFlatten_first {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4)
    (t : ℝ) :
    let q := standardRoundedCarve.shellFlatten (w, t)
    standardCarveDirectionLevelFlatten (roundedCarveFirstAttachment θ w, t) =
      (roundedCarveFirstAttachment θ q.1, q.2) := by
  have h : inFirstCarveChart (roundedCarveFirstAttachment θ w) :=
    ⟨roundedCarveFirstAttachment_mem_sector hθ hw, (roundedCarveFirstAttachment_margin hθ hw).1⟩
  simp only [standardCarveDirectionLevelFlatten, ite_eq_left h, firstCarveNormal_attachment,
    firstCarvePhase_attachment hθ hw]

/-- The physical deformation leaves the entire open second sector stationary. -/
theorem standardCarveDirectionLevelFlatten_eq_self_of_second {p : (ℂ × ℂ) × ℝ}
    (hp : p.1 ∈ roundedCarveSecondSector) : standardCarveDirectionLevelFlatten p = p := by
  have h : ¬ inFirstCarveChart p.1 :=
    fun h => Set.disjoint_left.mp roundedCarveSectors_disjoint h.1 hp
  simp only [standardCarveDirectionLevelFlatten, ite_eq_right h]

/-- Every enlarged second attachment point has an open stationary
neighborhood, allowing the signed level to vary in that neighborhood. -/
theorem standardCarveDirectionLevelFlatten_second {θ w : ℂ} (hθ : ‖θ‖ = 1) (hw : ‖w‖ < 4)
    (t : ℝ) :
    standardCarveDirectionLevelFlatten (roundedCarveSecondAttachment θ w, t) =
      (roundedCarveSecondAttachment θ w, t) ∧
    standardCarveDirectionLevelFlatten =ᶠ[𝓝 (roundedCarveSecondAttachment θ w, t)] id := by
  have h := roundedCarveSecondAttachment_mem_sector hθ hw
  refine ⟨standardCarveDirectionLevelFlatten_eq_self_of_second h, ?_⟩
  filter_upwards [isOpen_roundedCarveSecondSector.preimage continuous_fst |>.mem_nhds h]
    with p hp
  exact standardCarveDirectionLevelFlatten_eq_self_of_second hp

private theorem norm_standardCarvePhysicalFlatten_le (p : ℂ × ℝ) :
    ‖(standardRoundedCarve.shellFlatten p).1‖ ≤ ‖p.1‖ := by
  let q := RoundedCarveProfile.shellShear p
  have ht := standardRoundedCarve.flatten_snd_le_target q
  have hn (r : ℝ) : ‖Real.exp r • q.1‖ = Real.exp r * ‖q.1‖ := by
    rw [norm_smul, Real.norm_of_nonneg (Real.exp_nonneg _)]
  have hp := congrArg Prod.fst (RoundedCarveProfile.shellUnshear_shear p)
  change Real.exp q.2 • q.1 = p.1 at hp
  change ‖Real.exp (standardRoundedCarve.flatten q).2 • (standardRoundedCarve.flatten q).1‖ ≤ ‖p.1‖
  rw [standardRoundedCarve.flatten_fst, ← hp, hn, hn]
  exact mul_le_mul_of_nonneg_right (Real.exp_le_exp_of_le ht) (norm_nonneg _)

/-- The ambient formula preserves the unit-direction equation. -/
theorem standardCarveDirectionLevelFlatten_unit (p : (ℂ × ℂ) × ℝ)
    (hp : ‖p.1.1‖^2 + ‖p.1.2‖^2 = 1) :
    ‖(standardCarveDirectionLevelFlatten p).1.1‖^2 +
      ‖(standardCarveDirectionLevelFlatten p).1.2‖^2 = 1 := by
  unfold standardCarveDirectionLevelFlatten
  by_cases h : inFirstCarveChart p.1
  · rw [ite_eq_left h]
    apply roundedCarveFirstAttachment_norm_sq
    · have hx : 0 < ‖p.1.1‖ := (norm_nonneg p.1.2).trans_lt h.1
      rw [firstCarvePhase, norm_div, Complex.norm_real, Real.norm_of_nonneg hx.le, div_self hx.ne']
    · refine (norm_standardCarvePhysicalFlatten_le _).trans_lt ?_
      have hy := h.2
      change ‖p.1.2‖ < 1 / 2 at hy
      rw [firstCarveNormal, norm_smul, Complex.norm_conj, Real.norm_of_nonneg (by norm_num)]
      linarith
  · rw [ite_eq_right h]
    exact hp

/-- The auxiliary carrier with a unit direction and signed level. -/
abbrev StandardCarveDirectionLevel :=
  {x : ℂ × ℂ // ‖x.1‖^2 + ‖x.2‖^2 = 1} × ℝ

/-- Restrict the explicit physical formula to unit directions. -/
def standardCarveFlattenOnDirectionLevel (p : StandardCarveDirectionLevel) :
    StandardCarveDirectionLevel :=
  let q := standardCarveDirectionLevelFlatten (p.1.val, p.2)
  (⟨q.1, standardCarveDirectionLevelFlatten_unit (p.1.val, p.2) p.1.property⟩, q.2)

/-- The attached spectator is the entire product of two closed unit disks. -/
abbrev StandardCarveSpectatorBidisk := {z : ℂ // ‖z‖ ≤ 1} × {w : ℂ // ‖w‖ ≤ 1}

/-- The spectator's attaching face, with unit phase and closed normal disk. -/
abbrev StandardCarveSpectatorFace := {θ : ℂ // ‖θ‖ = 1} × {w : ℂ // ‖w‖ ≤ 1}

def standardCarveSpectatorFaceInclusion (p : StandardCarveSpectatorFace) :
    StandardCarveSpectatorBidisk :=
  (⟨p.1.val, p.1.property.le⟩, p.2)

/-- The actual second attaching torus at the old ball's level zero. -/
def standardCarveSpectatorSeam (p : StandardCarveSpectatorFace) : StandardCarveDirectionLevel :=
  (⟨roundedCarveSecondAttachment p.1.val p.2.val,
    roundedCarveSecondAttachment_norm_sq p.1.property
      (p.2.property.trans_lt (by norm_num))⟩, 0)

@[simp] theorem standardCarveFlattenOnDirectionLevel_seam (p : StandardCarveSpectatorFace) :
    standardCarveFlattenOnDirectionLevel (standardCarveSpectatorSeam p) =
      standardCarveSpectatorSeam p := by
  have h := (standardCarveDirectionLevelFlatten_second p.1.property
    (p.2.property.trans_lt (by norm_num)) 0).1
  refine Prod.ext (Subtype.ext ?_) ?_
  · exact congrArg (fun q : (ℂ × ℂ) × ℝ => q.1) h
  · exact congrArg (fun q : (ℂ × ℂ) × ℝ => q.2) h

/-- Auxiliary direction/level with the second bidisk attached. -/
abbrev StandardCarveWithSpectator :=
  AdjunctionSpace standardCarveSpectatorFaceInclusion standardCarveSpectatorSeam

/-- The direction/level map and the identity on the actual spectator bidisk
agree at every seam representative. -/
def standardCarveFlattenWithSpectator : StandardCarveWithSpectator → StandardCarveWithSpectator :=
  Quot.lift (Sum.elim (adjunctionCell standardCarveSpectatorFaceInclusion standardCarveSpectatorSeam)
    (adjunctionLower standardCarveSpectatorSeam ∘ standardCarveFlattenOnDirectionLevel))
    (by
      rintro a b ⟨u, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩
      · change adjunctionCell _ _ _ = adjunctionLower _
          (standardCarveFlattenOnDirectionLevel (standardCarveSpectatorSeam u))
        rw [standardCarveFlattenOnDirectionLevel_seam, adjunction_coherence]
      · change adjunctionLower _ (standardCarveFlattenOnDirectionLevel (standardCarveSpectatorSeam u)) =
          adjunctionCell _ _ _
        rw [standardCarveFlattenOnDirectionLevel_seam, adjunction_coherence])

@[simp] theorem standardCarveFlattenWithSpectator_handle (p : StandardCarveSpectatorBidisk) :
    standardCarveFlattenWithSpectator
      (adjunctionCell standardCarveSpectatorFaceInclusion standardCarveSpectatorSeam p) =
      adjunctionCell standardCarveSpectatorFaceInclusion standardCarveSpectatorSeam p := rfl

@[simp] theorem standardCarveFlattenWithSpectator_directionLevel (p : StandardCarveDirectionLevel) :
    standardCarveFlattenWithSpectator (adjunctionLower standardCarveSpectatorSeam p) =
      adjunctionLower standardCarveSpectatorSeam (standardCarveFlattenOnDirectionLevel p) := rfl

end
end SmoothPoincare.MasterTwo
