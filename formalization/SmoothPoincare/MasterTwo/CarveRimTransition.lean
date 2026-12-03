import SmoothPoincare.MasterTwo.CarveRayPhysical

/-! # Literal rim tests for a proposed transition

3 December 2026, for Edward B. Baker III with OpenAI Codex assistance.
Bounded 19-E02 input `8d67e6684994`. Actual serving variant and effort unavailable.
-/

noncomputable section

open Set Filter
open scoped Topology

namespace SmoothPoincare.MasterTwo.OneSurvivor

variable {A B : Type*}
  [NormedAddCommGroup A] [NormedSpace ℝ A] [NormedAddCommGroup B] [NormedSpace ℝ B]

private theorem differentiableWithinAt_of_transition
    {s : Set Point} {p : Point} (hp : p ∈ s) {U : Set A} {V : Set B}
    {read : Point → A} {transition : A → B} {write : B → Point} {f : Point → Point}
    (hread : DifferentiableWithinAt ℝ read s p)
    (htransition : DifferentiableWithinAt ℝ transition U (read p))
    (hwrite : DifferentiableWithinAt ℝ write V (transition (read p)))
    (hU : ∀ᶠ q in 𝓝[s] p, read q ∈ U)
    (hV : ∀ᶠ q in 𝓝[s] p, transition (read q) ∈ V)
    (hfactor : f =ᶠ[𝓝[s] p] (fun q => write (transition (read q)))) :
    DifferentiableWithinAt ℝ f s p := by
  have hreadU : Tendsto read (𝓝[s] p) (𝓝[U] (read p)) :=
    tendsto_nhdsWithin_iff.mpr ⟨hread.continuousWithinAt, hU⟩
  have hcomp := htransition.hasFDerivWithinAt.comp_of_tendsto p
    hread.hasFDerivWithinAt hreadU
  have hcompV : Tendsto (transition ∘ read) (𝓝[s] p) (𝓝[V] (transition (read p))) :=
    tendsto_nhdsWithin_iff.mpr ⟨hcomp.continuousWithinAt, hV⟩
  exact (hwrite.hasFDerivWithinAt.comp_of_tendsto p hcomp hcompV).differentiableWithinAt
    |>.congr_of_eventuallyEq_of_mem hfactor hp

private theorem literal_rim_mem {x : Horizontal} (hx : ‖x‖ = 1) :
    (x, 0) ∈ rayExterior := by
  simp [rayExterior, square, hx]

/-- The forward ray germ cannot be factored through a differentiable read, transition
and write. The agreement and the image conditions need only hold as germs in the
retained domain. -/
theorem no_differentiable_flattenRay_transition_at_rim {L : ℝ} (hL : 1 < L)
    (x : Horizontal) (hx : ‖x‖ = 1) {U : Set A} {V : Set B}
    {read : Point → A} {transition : A → B} {write : B → Point}
    (hread : DifferentiableWithinAt ℝ read rayExterior (x, 0))
    (htransition : DifferentiableWithinAt ℝ transition U (read (x, 0)))
    (hwrite : DifferentiableWithinAt ℝ write V (transition (read (x, 0))))
    (hU : ∀ᶠ q in 𝓝[rayExterior] (x, 0), read q ∈ U)
    (hV : ∀ᶠ q in 𝓝[rayExterior] (x, 0), transition (read q) ∈ V)
    (hfactor : flattenRay L =ᶠ[𝓝[rayExterior] (x, 0)]
      (fun q => write (transition (read q)))) : False := by
  have hf := differentiableWithinAt_of_transition (literal_rim_mem hx)
    hread htransition hwrite hU hV hfactor
  exact flattenRay_height_not_differentiable_at_rim hL x hx
    (differentiableAt_snd.differentiableWithinAt.comp (x, 0) hf (mapsTo_univ _ _))

/-- The inverse reading has the same obstruction on the complete flat half-space,
allowing independent chart domains and agreement of germs only. -/
theorem no_differentiable_restoreRay_transition_at_rim {L : ℝ} (hL : 1 < L)
    (x : Horizontal) (hx : ‖x‖ = 1) {U : Set A} {V : Set B}
    {read : Point → A} {transition : A → B} {write : B → Point}
    (hread : DifferentiableWithinAt ℝ read {p : Point | 0 ≤ p.2} (x, 0))
    (htransition : DifferentiableWithinAt ℝ transition U (read (x, 0)))
    (hwrite : DifferentiableWithinAt ℝ write V (transition (read (x, 0))))
    (hU : ∀ᶠ q in 𝓝[{p : Point | 0 ≤ p.2}] (x, 0), read q ∈ U)
    (hV : ∀ᶠ q in 𝓝[{p : Point | 0 ≤ p.2}] (x, 0), transition (read q) ∈ V)
    (hfactor : restoreRay L =ᶠ[𝓝[{p : Point | 0 ≤ p.2}] (x, 0)]
      (fun q => write (transition (read q)))) : False := by
  have hf := differentiableWithinAt_of_transition (show (x, 0) ∈ {p : Point | 0 ≤ p.2} by simp)
    hread htransition hwrite hU hV hfactor
  exact restoreRay_height_not_differentiable_at_rim hL x hx
    (differentiableAt_snd.differentiableWithinAt.comp (x, 0) hf (mapsTo_univ _ _))

/-- At a unit rim label, the forward height readings on the wall, ray and disk
have velocities `0, 1, 0` in the unchanged normalization. A proposed linear height
map cannot approximate all three velocities to within a tolerance below `1 / 3`. -/
theorem flattenRay_height_jet_error_bound (x : Horizontal) (D : Point →L[ℝ] ℝ)
    {ε : ℝ} (hwall : |D (x, 0)| ≤ ε) (hray : |1 - D (x, 1)| ≤ ε)
    (hdisk : |D (0, 1)| ≤ ε) : 1 / 3 ≤ ε := by
  have hadd : ((x, 0) : Point) + (0, 1) = (x, 1) := by simp
  have hlinear : D (x, 1) = D (x, 0) + D (0, 1) := by rw [← hadd, map_add]
  linarith [(abs_le.mp hwall).2, (abs_le.mp hray).2, (abs_le.mp hdisk).2]

/-- The restored height on the outgoing and incoming flat-wall directions has
velocities `0, 1`. Its common approximation error by any linear height map
in these two readings is at least `1 / 2`. -/
theorem restoreRay_height_jet_error_bound (x : Horizontal) (D : Point →L[ℝ] ℝ)
    {ε : ℝ} (hout : |D (x, 0)| ≤ ε) (hin : |1 - D (-x, 0)| ≤ ε) :
    1 / 2 ≤ ε := by
  have hneg : ((-x, 0) : Point) = -((x, 0) : Point) := by simp
  have hlinear : D (-x, 0) = -D (x, 0) := by rw [hneg, map_neg]
  linarith [(abs_le.mp hout).1, (abs_le.mp hin).2]

end SmoothPoincare.MasterTwo.OneSurvivor
