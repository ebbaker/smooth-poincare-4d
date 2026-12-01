import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.CompactOpen
import Mathlib.Topology.LocallyFinite
import Mathlib.Topology.Order.ProjIcc

/-! # The mapping telescope of a repeated self-map

QAF-F09-E02, for Edward B. Baker III with OpenAI Codex, 1 December 2026.
Mathlib `c55e6e786f49`. Actual serving metadata unavailable.
The quotient and its identity case are the point-set construction in
Hatcher, *Algebraic Topology*, Appendix, Proposition A.11, p. 528.
-/

open Set Topology
open scoped ContinuousMap

namespace SmoothPoincare.QAF

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- The generating identifications between consecutive copies of the cylinder. -/
inductive TelescopeSeam (f : C(X, X)) : (ℕ × X × unitInterval) → (ℕ × X × unitInterval) → Prop
  | seam (n : ℕ) (x : X) : TelescopeSeam f (n, x, 1) (n + 1, f x, 0)

/-- The quotient of the disjoint union of the repeated cylinders by their seams. -/
def MappingTelescope (f : C(X, X)) := Quot (TelescopeSeam f)

namespace MappingTelescope

variable (f : C(X, X))

instance : TopologicalSpace (MappingTelescope f) := inferInstanceAs (TopologicalSpace (Quot _))

/-- The inclusion of a cylinder into its telescope. -/
def stage (n : ℕ) : C(X × unitInterval, MappingTelescope f) :=
  ⟨fun z => Quot.mk _ (n, z), continuous_quot_mk.comp (continuous_const.prodMk continuous_id)⟩

@[simp] theorem stage_seam (n : ℕ) (x : X) :
    stage f n (x, 1) = stage f (n + 1) (f x, 0) :=
  Quot.sound (TelescopeSeam.seam n x)

variable {Y : Type v} [TopologicalSpace Y]

/-- Continuous maps on the cylinders that agree along the seams descend to the telescope. -/
def lift (g : ℕ → C(X × unitInterval, Y))
    (h : ∀ n x, g n (x, 1) = g (n + 1) (f x, 0)) : C(MappingTelescope f, Y) := by
  let G : ℕ × X × unitInterval → Y := fun z => g z.1 z.2
  have hG : Continuous G := continuous_prod_of_discrete_left.mpr fun n => (g n).continuous
  have hseam : ∀ a b, TelescopeSeam f a b → G a = G b := by
    rintro _ _ ⟨n, x⟩
    exact h n x
  exact ⟨Quot.lift G hseam, continuous_quot_lift hseam hG⟩

@[simp] theorem lift_stage (g : ℕ → C(X × unitInterval, Y))
    (h : ∀ n x, g n (x, 1) = g (n + 1) (f x, 0)) (n : ℕ) (z : X × unitInterval) :
    lift f g h (stage f n z) = g n z := rfl

/-- Each point of the telescope can be represented on a stage. -/
theorem exists_stage (z : MappingTelescope f) : ∃ n v, stage f n v = z := by
  obtain ⟨⟨n, v⟩, rfl⟩ := Quot.exists_rep z
  exact ⟨n, v, rfl⟩

/-- The quotient topology is detected on the inclusions of the individual stages. -/
theorem continuous_iff (g : MappingTelescope f → Y) :
    Continuous g ↔ ∀ n, Continuous (g ∘ stage f n) := by
  constructor
  · intro hg n
    exact hg.comp (stage f n).continuous
  · intro hg
    apply isQuotientMap_quot_mk.continuous_iff.mpr
    exact continuous_prod_of_discrete_left.mpr hg

section Identity

local notation "R₊" => Set.Ici (0 : ℝ)

private def rayStage (n : ℕ) : C(X × unitInterval, X × R₊) :=
  ⟨fun z => (z.1, ⟨(n : ℝ) + z.2, add_nonneg (Nat.cast_nonneg _) z.2.2.1⟩),
    continuous_fst.prodMk
      ((continuous_const.add (continuous_subtype_val.comp continuous_snd)).subtype_mk _)⟩

private def identityToRay : C(MappingTelescope (ContinuousMap.id X), X × R₊) :=
  lift (ContinuousMap.id X) rayStage (by
    intro n x
    apply Prod.ext
    · rfl
    · apply Subtype.ext
      simp [rayStage, Nat.cast_add])

private noncomputable def identityFromRay (z : X × R₊) :
    MappingTelescope (ContinuousMap.id X) :=
  stage (ContinuousMap.id X) ⌊(z.2 : ℝ)⌋₊
    (z.1, projIcc 0 1 zero_le_one ((z.2 : ℝ) - ⌊(z.2 : ℝ)⌋₊))

private theorem identityFromRay_on_slab (n : ℕ) (z : X × R₊)
    (hz : (z.2 : ℝ) ∈ Icc (n : ℝ) ((n : ℝ) + 1)) :
    identityFromRay z = stage (ContinuousMap.id X) n
      (z.1, projIcc 0 1 zero_le_one ((z.2 : ℝ) - n)) := by
  unfold identityFromRay
  rcases hz.2.lt_or_eq with hlt | heq
  · rw [(Nat.floor_eq_iff z.2.property).mpr ⟨hz.1, hlt⟩]
  · have hcast : (z.2 : ℝ) = ((n + 1 : ℕ) : ℝ) := by simpa using heq
    rw [hcast, Nat.floor_natCast, sub_self]
    have hdiff : ((n + 1 : ℕ) : ℝ) - n = 1 := by push_cast; ring
    rw [hdiff, projIcc_left, projIcc_right]
    exact (stage_seam (ContinuousMap.id X) n z.1).symm

private theorem continuous_identityFromRay : Continuous (identityFromRay (X := X)) := by
  let S (n : ℕ) : Set ℝ := Icc (n : ℝ) ((n : ℝ) + 1)
  have hS : LocallyFinite S := by
    intro a
    obtain ⟨N, hN⟩ := exists_nat_gt (a + 1)
    refine ⟨Iio (a + 1), Iio_mem_nhds (lt_add_of_pos_right a zero_lt_one),
      (finite_Iio N).subset ?_⟩
    rintro n ⟨s, hs, hs'⟩
    exact Nat.cast_lt.mp (hs.1.trans_lt (hs'.trans hN))
  let height : X × R₊ → ℝ := fun z => z.2
  have hheight : Continuous height := continuous_subtype_val.comp continuous_snd
  have hcover : (⋃ n : ℕ, height ⁻¹' S n) = univ := by
    refine eq_univ_of_forall fun z => mem_iUnion.mpr ⟨⌊(z.2 : ℝ)⌋₊, ?_⟩
    exact ⟨Nat.floor_le z.2.property, (Nat.lt_floor_add_one (z.2 : ℝ)).le⟩
  refine (hS.preimage_continuous hheight).continuous hcover
    (fun n => isClosed_Icc.preimage hheight) fun n => ?_
  have hparam : Continuous (fun z : X × R₊ => projIcc 0 1 zero_le_one ((z.2 : ℝ) - n)) :=
    continuous_projIcc.comp (hheight.sub continuous_const)
  exact ((stage (ContinuousMap.id X) n).continuous.comp
    (continuous_fst.prodMk hparam)).continuousOn.congr (fun z hz => identityFromRay_on_slab n z hz)

/-- The identity telescope is the product with the nonnegative ray. Each stage is sent to
the slab with heights from `n` to `n + 1`. -/
noncomputable def identityHomeomorph : MappingTelescope (ContinuousMap.id X) ≃ₜ X × R₊ where
  toFun := identityToRay
  invFun := identityFromRay
  left_inv z := by
    obtain ⟨n, ⟨x, t⟩, rfl⟩ := exists_stage (ContinuousMap.id X) z
    change identityFromRay (rayStage n (x, t)) = _
    rw [identityFromRay_on_slab n _ (by dsimp [rayStage]; constructor <;> linarith [t.2.1, t.2.2])]
    have hparam : (rayStage n (x, t)).2.val - n = (t : ℝ) := by dsimp [rayStage]; ring
    rw [hparam, projIcc_val]
    rfl
  right_inv z := by
    apply Prod.ext
    · rfl
    · apply Subtype.ext
      change (⌊(z.2 : ℝ)⌋₊ : ℝ) +
        (projIcc 0 1 zero_le_one ((z.2 : ℝ) - ⌊(z.2 : ℝ)⌋₊) : ℝ) = (z.2 : ℝ)
      rw [projIcc_of_mem zero_le_one
        ⟨sub_nonneg.mpr (Nat.floor_le z.2.property),
          sub_le_iff_le_add.mpr (by simpa [add_comm] using (Nat.lt_floor_add_one (z.2 : ℝ)).le)⟩]
      change (⌊(z.2 : ℝ)⌋₊ : ℝ) + ((z.2 : ℝ) - ⌊(z.2 : ℝ)⌋₊) = (z.2 : ℝ)
      ring
  continuous_toFun := identityToRay.continuous
  continuous_invFun := continuous_identityFromRay

/-- Collapsing the ray identifies the identity telescope up to homotopy with its base. -/
noncomputable def identityHomotopyEquiv (X : Type u) [TopologicalSpace X] :
    MappingTelescope (ContinuousMap.id X) ≃ₕ X := by
  let : ContractibleSpace R₊ := (convex_Ici (0 : ℝ)).contractibleSpace ⟨0, self_mem_Ici⟩
  let rayToPoint := Classical.choice (ContractibleSpace.hequiv_unit R₊)
  exact identityHomeomorph.toHomotopyEquiv.trans
    (((ContinuousMap.HomotopyEquiv.refl X).prodCongr rayToPoint).trans
      ((Homeomorph.prodUnique X Unit).toHomotopyEquiv))

end Identity

section Advance

/-- Move one full cylinder forward, applying the attaching map once. -/
def advance : C(MappingTelescope f, MappingTelescope f) :=
  lift f (fun n => (stage f (n + 1)).comp (f.prodMap (ContinuousMap.id unitInterval))) (by
    intro n x
    exact stage_seam f (n + 1) (f x))

@[simp] theorem advance_stage (n : ℕ) (x : X) (t : unitInterval) :
    advance f (stage f n (x, t)) = stage f (n + 1) (f x, t) := rfl

private def slideParameter (q : unitInterval × X × unitInterval) : ℝ :=
  (q.1 : ℝ) + (q.2.2 : ℝ)

private theorem continuous_slideParameter :
    Continuous (slideParameter (X := X)) :=
  (continuous_subtype_val.comp continuous_fst).add
    (continuous_subtype_val.comp continuous_snd.snd)

private noncomputable def slideOnStage (n : ℕ) (q : unitInterval × X × unitInterval) :
    MappingTelescope f :=
  if slideParameter q ≤ 1 then
    stage f n (q.2.1, projIcc 0 1 zero_le_one (slideParameter q))
  else
    stage f (n + 1) (f q.2.1, projIcc 0 1 zero_le_one (slideParameter q - 1))

private theorem slideOnStage_of_one_le (n : ℕ) (q : unitInterval × X × unitInterval)
    (hq : 1 ≤ slideParameter q) :
    slideOnStage f n q =
      stage f (n + 1) (f q.2.1, projIcc 0 1 zero_le_one (slideParameter q - 1)) := by
  unfold slideOnStage
  split
  · rename_i h
    rw [le_antisymm h hq, sub_self, projIcc_right, projIcc_left]
    exact stage_seam f n _
  · rfl

private theorem continuous_slideOnStage (n : ℕ) : Continuous (slideOnStage f n) := by
  unfold slideOnStage
  have first : Continuous (fun q : unitInterval × X × unitInterval =>
      stage f n (q.2.1, projIcc 0 1 zero_le_one (slideParameter q))) :=
    (stage f n).continuous.comp (continuous_snd.fst.prodMk
      (continuous_projIcc.comp continuous_slideParameter))
  have second : Continuous (fun q : unitInterval × X × unitInterval =>
      stage f (n + 1) (f q.2.1, projIcc 0 1 zero_le_one (slideParameter q - 1))) :=
    (stage f (n + 1)).continuous.comp ((f.continuous.comp continuous_snd.fst).prodMk
      (continuous_projIcc.comp (continuous_slideParameter.sub continuous_const)))
  refine first.if_le second continuous_slideParameter continuous_const fun q hq => ?_
  rw [hq, sub_self, projIcc_right, projIcc_left]
  exact stage_seam f n _

private theorem slideOnStage_zero_time (n : ℕ) (x : X) (t : unitInterval) :
    slideOnStage f n (0, x, t) = stage f n (x, t) := by
  simp [slideOnStage, slideParameter, t.property.2, projIcc_val]

private theorem slideOnStage_one_time (n : ℕ) (x : X) (t : unitInterval) :
    slideOnStage f n (1, x, t) = stage f (n + 1) (f x, t) := by
  rw [slideOnStage_of_one_le f n _ (by simpa [slideParameter] using t.property.1)]
  simp [slideParameter, projIcc_val]

private theorem slideOnStage_zero_height (n : ℕ) (x : X) (s : unitInterval) :
    slideOnStage f n (s, x, 0) = stage f n (x, s) := by
  simp [slideOnStage, slideParameter, s.property.2, projIcc_val]

private theorem slideOnStage_one_height (n : ℕ) (x : X) (s : unitInterval) :
    slideOnStage f n (s, x, 1) = stage f (n + 1) (f x, s) := by
  rw [slideOnStage_of_one_le f n _ (by simpa [slideParameter] using s.property.1)]
  simp [slideParameter, projIcc_val]

private noncomputable def slide (q : unitInterval × MappingTelescope f) : MappingTelescope f :=
  Quot.lift (fun z : ℕ × X × unitInterval => slideOnStage f z.1 (q.1, z.2))
    (by
      rintro _ _ ⟨n, x⟩
      exact (slideOnStage_one_height f n x q.1).trans
        (slideOnStage_zero_height f (n + 1) (f x) q.1).symm) q.2

/-- Sliding forward in height defines a homotopy from the identity to `advance`. -/
theorem id_homotopic_advance : (ContinuousMap.id _).Homotopic (advance f) := by
  refine ⟨{ toFun := slide f
            continuous_toFun := ?_
            map_zero_left := ?_
            map_one_left := ?_ }⟩
  · apply (isQuotientMap_quot_mk (r := TelescopeSeam f)).continuous_lift_prod_right
    change Continuous (fun q : unitInterval × (ℕ × X × unitInterval) =>
      slideOnStage f q.2.1 (q.1, q.2.2))
    have h : Continuous (fun q : ℕ × (unitInterval × X × unitInterval) =>
        slideOnStage f q.1 q.2) :=
      continuous_prod_of_discrete_left.mpr (continuous_slideOnStage f)
    exact h.comp (continuous_snd.fst.prodMk (continuous_fst.prodMk continuous_snd.snd))
  · intro z
    obtain ⟨n, ⟨x, t⟩, rfl⟩ := exists_stage f z
    exact slideOnStage_zero_time f n x t
  · intro z
    obtain ⟨n, ⟨x, t⟩, rfl⟩ := exists_stage f z
    exact slideOnStage_one_time f n x t

end Advance

end MappingTelescope
end SmoothPoincare.QAF
