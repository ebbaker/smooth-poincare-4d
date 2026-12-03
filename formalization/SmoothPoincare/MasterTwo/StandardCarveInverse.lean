import SmoothPoincare.MasterTwo.StandardCarveOrder

/-! # Injectivity and preimages of the joint standard flattening

Injectivity holds on the full direction/level carrier. For target levels
at most zero, the physical shell inverses remain inside their enlarged
charts and give preimages on the same carrier.
-/

open scoped ComplexConjugate

namespace SmoothPoincare.MasterTwo

noncomputable section

/-- Expansion from a nonpositive level stays in the enlarged normal disk.
Off the radial support it is the identity. On the support its expanded
level is at most the height bound (1/2). -/
theorem norm_standardRoundedCarve_shellExpand_lt_four {w : ℂ} (hw : ‖w‖ < 4)
    {t : ℝ} (ht : t ≤ 0) :
    ‖(standardRoundedCarve.shellExpand (w, t)).1‖ < 4 := by
  let p : ℂ × ℝ := (w, t)
  let q := RoundedCarveProfile.shellShear p
  by_cases h : Real.exp (1 / 32 : ℝ) ≤ ‖q.1‖
  · have he := (standardRoundedCarve.shellMaps_eq_self p
      (Or.inr (standardRoundedCarve_outer q.1 h))).1
    show ‖(standardRoundedCarve.shellExpand p).1‖ < 4
    rw [he]
    exact hw
  · have hu : ‖q.1‖ < 2 := (lt_of_not_ge h).trans roundedCarve_exp_delta_lt_two
    have hl := standardRoundedCarve.fiber_le_add_height q.1 t
    have hh := standardRoundedCarve_height_le q.1
    have htop : standardRoundedCarve.fiber q.1 t < 5 / 8 := by linarith
    exact roundedCarve_shear_norm_lt_four q.1 _ hu htop

/-- The first flattening is injective on every signed level. -/
theorem standardCarveFlattenOnDirectionLevel_injective :
    Function.Injective standardCarveFlattenOnDirectionLevel := by
  intro p q he
  have region (x : StandardCarveDirectionLevel) :
      ‖(standardCarveFlattenOnDirectionLevel x).1.val.2‖ < 1 / 2 ↔ ‖x.1.val.2‖ < 1 / 2 := by
    refine ⟨fun h => ?_, standardCarveFlattenOnDirectionLevel_preserves_first⟩
    by_contra hn
    rw [standardCarveFlattenOnDirectionLevel_eq_self hn] at h
    exact hn h
  by_cases hp : ‖p.1.val.2‖ < 1 / 2
  · have hq := (region q).1 (he ▸ (region p).2 hp)
    obtain ⟨θ, w, hθ, hw, h⟩ := standardCarveFirstChart_coverage p.1.property hp
    obtain ⟨ψ, v, hψ, hv, k⟩ := standardCarveFirstChart_coverage q.1.property hq
    have hp' : p = standardCarveFirstChartPoint θ w hθ hw p.2 :=
      Prod.ext (Subtype.ext h) rfl
    have hq' : q = standardCarveFirstChartPoint ψ v hψ hv q.2 :=
      Prod.ext (Subtype.ext k) rfl
    let a := standardRoundedCarve.shellFlatten (w, p.2)
    let b := standardRoundedCarve.shellFlatten (v, q.2)
    have ha : ‖a.1‖ < 4 := norm_standardRoundedCarve_shellFlatten_lt_four hw p.2
    have hb : ‖b.1‖ < 4 := norm_standardRoundedCarve_shellFlatten_lt_four hv q.2
    have hcharts : standardCarveFirstChartPoint θ a.1 hθ ha a.2 =
        standardCarveFirstChartPoint ψ b.1 hψ hb b.2 := calc
      _ = standardCarveFlattenOnDirectionLevel (standardCarveFirstChartPoint θ w hθ hw p.2) :=
        (standardCarveFlattenOnDirectionLevel_first hθ hw p.2).symm
      _ = standardCarveFlattenOnDirectionLevel p :=
        congrArg standardCarveFlattenOnDirectionLevel hp'.symm
      _ = standardCarveFlattenOnDirectionLevel q := he
      _ = standardCarveFlattenOnDirectionLevel (standardCarveFirstChartPoint ψ v hψ hv q.2) :=
        congrArg standardCarveFlattenOnDirectionLevel hq'
      _ = _ := standardCarveFlattenOnDirectionLevel_first hψ hv q.2
    have hdir := congrArg (fun x : StandardCarveDirectionLevel => x.1.val) hcharts
    have ⟨hθa, hna⟩ := standardCarveFirstChart_recover hθ ha
    have ⟨hψb, hnb⟩ := standardCarveFirstChart_recover hψ hb
    have hphase : θ = ψ := hθa.symm.trans
      ((congrArg (fun x : ℂ × ℂ => x.1 / (‖x.1‖ : ℂ)) hdir).trans hψb)
    have hn : a.1 = b.1 := hna.symm.trans
      ((congrArg (fun x : ℂ × ℂ => (8 : ℝ) • conj x.2) hdir).trans hnb)
    have hpair : a = b := Prod.ext hn
      (congrArg (fun x : StandardCarveDirectionLevel => x.2) hcharts)
    have hwt : (w, p.2) = (v, q.2) := by
      simpa only [a, b, standardRoundedCarve.shellExpand_flatten] using
        congrArg standardRoundedCarve.shellExpand hpair
    have hnormal := congrArg Prod.fst hwt
    have hlevel := congrArg Prod.snd hwt
    have hinput : standardCarveFirstChartPoint θ w hθ hw p.2 =
        standardCarveFirstChartPoint ψ v hψ hv q.2 :=
      Prod.ext (Subtype.ext (congrArg₂ roundedCarveFirstAttachment hphase hnormal)) hlevel
    exact hp'.trans (hinput.trans hq'.symm)
  · have hq : ¬ ‖q.1.val.2‖ < 1 / 2 := fun h =>
      hp ((region p).1 (he.symm ▸ (region q).2 h))
    rw [standardCarveFlattenOnDirectionLevel_eq_self hp,
      standardCarveFlattenOnDirectionLevel_eq_self hq] at he
    exact he

/-- Both physical flattenings together are injective on the full common carrier. -/
theorem standardCarveFlattenBothOnDirectionLevel_injective :
    Function.Injective standardCarveFlattenBothOnDirectionLevel := by
  have hs := (show Function.LeftInverse standardCarveDirectionLevelSwap standardCarveDirectionLevelSwap
    from standardCarveDirectionLevelSwap_swap).injective
  have hf := standardCarveFlattenOnDirectionLevel_injective
  exact (hs.comp (hf.comp hs)).comp hf

/-- Expand a nonpositive-level point in the first chart to obtain its preimage. -/
theorem standardCarveFlattenBothOnDirectionLevel_first_expand {θ w : ℂ} (hθ : ‖θ‖ = 1)
    (hw : ‖w‖ < 4) {t : ℝ} (ht : t ≤ 0) :
    let q := standardRoundedCarve.shellExpand (w, t)
    standardCarveFlattenBothOnDirectionLevel
      (standardCarveFirstChartPoint θ q.1 hθ (norm_standardRoundedCarve_shellExpand_lt_four hw ht)
        q.2) =
      standardCarveFirstChartPoint θ w hθ hw t := by
  intro q
  rw [standardCarveFlattenBothOnDirectionLevel_first]
  have he : standardRoundedCarve.shellFlatten q = (w, t) :=
    standardRoundedCarve.shellFlatten_expand (w, t)
  apply Prod.ext
  · apply Subtype.ext
    change roundedCarveFirstAttachment θ (standardRoundedCarve.shellFlatten q).1 =
      roundedCarveFirstAttachment θ w
    rw [he]
  · change (standardRoundedCarve.shellFlatten q).2 = t
    rw [he]

/-- Expand a nonpositive-level point in the second chart to obtain its preimage. -/
theorem standardCarveFlattenBothOnDirectionLevel_second_expand {θ w : ℂ} (hθ : ‖θ‖ = 1)
    (hw : ‖w‖ < 4) {t : ℝ} (ht : t ≤ 0) :
    let q := standardRoundedCarve.shellExpand (w, t)
    standardCarveFlattenBothOnDirectionLevel
      (standardCarveSecondChartPoint θ q.1 hθ (norm_standardRoundedCarve_shellExpand_lt_four hw ht)
        q.2) =
      standardCarveSecondChartPoint θ w hθ hw t := by
  intro q
  rw [standardCarveFlattenBothOnDirectionLevel_second]
  have he : standardRoundedCarve.shellFlatten q = (w, t) :=
    standardRoundedCarve.shellFlatten_expand (w, t)
  apply Prod.ext
  · apply Subtype.ext
    change roundedCarveSecondAttachment θ (standardRoundedCarve.shellFlatten q).1 =
      roundedCarveSecondAttachment θ w
    rw [he]
  · change (standardRoundedCarve.shellFlatten q).2 = t
    rw [he]

/-- The simultaneous flattening reaches every point on the nonpositive
side of the shared direction/level carrier, including the level-zero sphere. -/
theorem standardCarveFlattenBothOnDirectionLevel_exists_preimage
    (p : StandardCarveDirectionLevel) (hp : p.2 ≤ 0) :
    ∃ q, standardCarveFlattenBothOnDirectionLevel q = p := by
  by_cases h₁ : ‖p.1.val.2‖ < 1 / 2
  · obtain ⟨θ, w, hθ, hw, he⟩ := standardCarveFirstChart_coverage p.1.property h₁
    let q := standardRoundedCarve.shellExpand (w, p.2)
    refine ⟨standardCarveFirstChartPoint θ q.1 hθ
      (norm_standardRoundedCarve_shellExpand_lt_four hw hp) q.2, ?_⟩
    exact (standardCarveFlattenBothOnDirectionLevel_first_expand hθ hw hp).trans
      (Prod.ext (Subtype.ext he.symm) rfl)
  · by_cases h₂ : ‖p.1.val.1‖ < 1 / 2
    · obtain ⟨θ, w, hθ, hw, he⟩ := standardCarveSecondChart_coverage p.1.property h₂
      let q := standardRoundedCarve.shellExpand (w, p.2)
      refine ⟨standardCarveSecondChartPoint θ q.1 hθ
        (norm_standardRoundedCarve_shellExpand_lt_four hw hp) q.2, ?_⟩
      exact (standardCarveFlattenBothOnDirectionLevel_second_expand hθ hw hp).trans
        (Prod.ext (Subtype.ext he.symm) rfl)
    · exact ⟨p, standardCarveFlattenBothOnDirectionLevel_eq_self h₁ h₂⟩

end
end SmoothPoincare.MasterTwo
