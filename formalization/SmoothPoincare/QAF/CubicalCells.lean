import SmoothPoincare.QAF.FiniteCubicalNeighborhood
import Mathlib.Topology.CWComplex.Classical.Finite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # Cells of a finite aligned cubical carrier

For Edward B. Baker III with OpenAI Codex, 1 December 2026, QAF-F09.
Input checkout e4ed8396 and the same-session finite-neighborhood carrier.
Actual independent serving metadata is unavailable.
This construction takes a specified finite set of lattice cubes of positive
common mesh. It uses the supremum-norm balls of the classical CW API.
-/

noncomputable section

open Metric Set

namespace SmoothPoincare.QAF

variable {n : ℕ}

/-- A lattice face specifies its lower integral coordinates and its free coordinates. -/
structure LatticeFace (n : ℕ) where
  anchor : Fin n → ℤ
  free : Finset (Fin n)

namespace LatticeFace

/-- The face's closed parameter box in the original Euclidean space. -/
def closedSet (f : LatticeFace n) (mesh : ℝ) : Set (EuclideanSpace ℝ (Fin n)) :=
  {x | ∀ i, if i ∈ f.free then (f.anchor i : ℝ) ≤ x i / mesh ∧
    x i / mesh ≤ (f.anchor i : ℝ) + 1 else x i / mesh = (f.anchor i : ℝ)}

/-- Relative open cells distinguish free coordinates by strict inequalities. -/
def openSet (f : LatticeFace n) (mesh : ℝ) : Set (EuclideanSpace ℝ (Fin n)) :=
  {x | ∀ i, if i ∈ f.free then (f.anchor i : ℝ) < x i / mesh ∧
    x i / mesh < (f.anchor i : ℝ) + 1 else x i / mesh = (f.anchor i : ℝ)}

/-- A face of at least one of the supplied cubes, with duplicates identified by the face data. -/
def IsFace (f : LatticeFace n) (Q : Finset (Fin n → ℤ)) : Prop :=
  ∃ a ∈ Q, ∀ i, if i ∈ f.free then f.anchor i = a i
    else f.anchor i = a i ∨ f.anchor i = a i + 1

theorem openSet_subset_closedSet (f : LatticeFace n) (mesh : ℝ) :
    f.openSet mesh ⊆ f.closedSet mesh := by
  intro x hx i
  by_cases hi : i ∈ f.free
  · have h := hx i
    rw [ite_eq_left hi] at h ⊢
    exact ⟨h.1.le, h.2.le⟩
  · simpa [hi] using hx i

theorem closedSet_subset_carrier {mesh : ℝ} (hm : 0 < mesh)
    {Q : Finset (Fin n → ℤ)} {f : LatticeFace n} (hface : f.IsFace Q) :
    f.closedSet mesh ⊆ cubicalCarrier mesh Q := by
  obtain ⟨a, ha, had⟩ := hface
  intro x hx
  refine mem_iUnion.2 ⟨a, mem_iUnion.2 ⟨ha, ?_⟩⟩
  intro i
  have bounds : (a i : ℝ) ≤ x i / mesh ∧ x i / mesh ≤ (a i : ℝ) + 1 := by
    have hxi := hx i
    have hai := had i
    by_cases hi : i ∈ f.free
    · rw [ite_eq_left hi] at hxi hai
      simpa only [hai] using hxi
    · rw [ite_eq_right hi] at hxi hai
      rcases hai with h | h
      · rw [h] at hxi
        rw [hxi]
        exact ⟨le_rfl, by linarith⟩
      · rw [h, Int.cast_add, Int.cast_one] at hxi
        rw [hxi]
        exact ⟨by linarith, le_rfl⟩
  exact ⟨by simpa [mul_comm] using (le_div_iff₀ hm).1 bounds.1,
    by simpa [mul_comm] using (div_le_iff₀ hm).1 bounds.2⟩

private def clip (x : ℝ) : ℝ := max (-1) (min 1 x)

private theorem clip_mem (x : ℝ) : -1 ≤ clip x ∧ clip x ≤ 1 :=
  ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩

private theorem clip_eq {x : ℝ} (hl : -1 ≤ x) (hu : x ≤ 1) : clip x = x := by
  rw [clip, min_eq_right hu, max_eq_right hl]

private theorem mem_closedBall_iff {k : ℕ} (z : Fin k → ℝ) :
    z ∈ closedBall 0 1 ↔ ∀ i, -1 ≤ z i ∧ z i ≤ 1 := by
  rw [mem_closedBall, dist_pi_le_iff zero_le_one]
  simp only [Pi.zero_apply, Real.dist_eq, sub_zero, abs_le]

private theorem mem_ball_iff {k : ℕ} (z : Fin k → ℝ) :
    z ∈ ball 0 1 ↔ ∀ i, -1 < z i ∧ z i < 1 := by
  rw [ball_pi _ zero_lt_one]
  simp [mem_pi, Real.ball_eq_Ioo, mem_Ioo]

variable {k : ℕ} (f : LatticeFace n) (d : f.free.card = k) (mesh : ℝ)

/-- Affine characteristic coordinates, clipped outside the closed parameter ball. -/
def characteristic (z : Fin k → ℝ) : EuclideanSpace ℝ (Fin n) :=
  (EuclideanSpace.equiv (Fin n) ℝ).symm (fun i =>
    mesh * ((f.anchor i : ℝ) +
      if h : i ∈ f.free then (clip (z (f.free.equivFinOfCardEq d ⟨i, h⟩)) + 1) / 2
      else 0))

/-- Inverse affine coordinates along the free axes, valid throughout the face. -/
def parameters (x : EuclideanSpace ℝ (Fin n)) (j : Fin k) : ℝ :=
  let i := ((f.free.equivFinOfCardEq d).symm j).val
  2 * (x i / mesh - (f.anchor i : ℝ)) - 1

private theorem characteristic_div (hm : 0 < mesh) (z : Fin k → ℝ) (i : Fin n) :
    f.characteristic d mesh z i / mesh = (f.anchor i : ℝ) +
      if h : i ∈ f.free then (clip (z (f.free.equivFinOfCardEq d ⟨i, h⟩)) + 1) / 2
      else 0 := by
  change (mesh * _) / mesh = _
  rw [mul_comm mesh, mul_div_cancel_right₀ _ hm.ne']

theorem continuous_characteristic : Continuous (f.characteristic d mesh) := by
  apply (EuclideanSpace.equiv (Fin n) ℝ).symm.continuous.comp
  apply continuous_pi
  intro i
  by_cases hi : i ∈ f.free
  · simp only [dite_eq_left hi]
    exact continuous_const.mul
      (continuous_const.add ((continuous_const.max
        (continuous_const.min (continuous_apply _))).add continuous_const |>.div_const 2))
  · simpa [hi] using (continuous_const : Continuous (fun _ : Fin k → ℝ => mesh *
      (f.anchor i : ℝ)))

theorem continuous_parameters : Continuous (f.parameters d mesh) := by
  apply continuous_pi
  intro j
  exact (continuous_const.mul
    (((EuclideanSpace.proj _).continuous.div_const mesh).sub continuous_const)).sub continuous_const

theorem characteristic_mem_closedSet (hm : 0 < mesh) (z : Fin k → ℝ) :
    f.characteristic d mesh z ∈ f.closedSet mesh := by
  intro i
  rw [f.characteristic_div d mesh hm]
  by_cases hi : i ∈ f.free
  · simp only [ite_eq_left hi, dite_eq_left hi]
    obtain ⟨hl, hu⟩ := clip_mem (z (f.free.equivFinOfCardEq d ⟨i, hi⟩))
    constructor <;> linarith
  · simp [hi]

theorem characteristic_mem_openSet (hm : 0 < mesh) {z : Fin k → ℝ} (hz : z ∈ ball 0 1) :
    f.characteristic d mesh z ∈ f.openSet mesh := by
  intro i
  rw [f.characteristic_div d mesh hm]
  by_cases hi : i ∈ f.free
  · simp only [ite_eq_left hi, dite_eq_left hi]
    obtain ⟨hl, hu⟩ := (mem_ball_iff z).1 hz (f.free.equivFinOfCardEq d ⟨i, hi⟩)
    rw [clip_eq hl.le hu.le]
    constructor <;> linarith
  · simp [hi]

theorem parameters_mem_closedBall {x : EuclideanSpace ℝ (Fin n)} (hx : x ∈ f.closedSet mesh) :
    f.parameters d mesh x ∈ closedBall 0 1 := by
  apply (mem_closedBall_iff _).2
  intro j
  let i := (f.free.equivFinOfCardEq d).symm j
  have hi := i.property
  have hxi := hx i.val
  rw [ite_eq_left hi] at hxi
  dsimp only [parameters]
  constructor <;> linarith only [hxi.1, hxi.2]

theorem parameters_mem_ball {x : EuclideanSpace ℝ (Fin n)} (hx : x ∈ f.openSet mesh) :
    f.parameters d mesh x ∈ ball 0 1 := by
  apply (mem_ball_iff _).2
  intro j
  let i := (f.free.equivFinOfCardEq d).symm j
  have hi := i.property
  have hxi := hx i.val
  rw [ite_eq_left hi] at hxi
  dsimp only [parameters]
  constructor <;> linarith only [hxi.1, hxi.2]

theorem parameters_characteristic (hm : 0 < mesh) {z : Fin k → ℝ} (hz : z ∈ closedBall 0 1) :
    f.parameters d mesh (f.characteristic d mesh z) = z := by
  funext j
  let e := f.free.equivFinOfCardEq d
  let i := e.symm j
  have hi := i.property
  change 2 * (f.characteristic d mesh z i.val / mesh - (f.anchor i.val : ℝ)) - 1 = z j
  rw [f.characteristic_div d mesh hm, dite_eq_left hi]
  change 2 * (((f.anchor i.val : ℝ) + (clip (z (e (e.symm j))) + 1) / 2)
    - (f.anchor i.val : ℝ)) - 1 = z j
  rw [e.apply_symm_apply]
  obtain ⟨hl, hu⟩ := (mem_closedBall_iff z).1 hz j
  rw [clip_eq hl hu]
  ring

theorem characteristic_parameters (hm : 0 < mesh) {x : EuclideanSpace ℝ (Fin n)}
    (hx : x ∈ f.closedSet mesh) :
    f.characteristic d mesh (f.parameters d mesh x) = x := by
  ext i
  apply (div_left_inj' hm.ne').1
  rw [f.characteristic_div d mesh hm]
  have hxi := hx i
  by_cases hi : i ∈ f.free
  · rw [dite_eq_left hi]
    rw [ite_eq_left hi] at hxi
    let e := f.free.equivFinOfCardEq d
    change (f.anchor i : ℝ) +
      (clip (f.parameters d mesh x (e ⟨i, hi⟩)) + 1) / 2 = x i / mesh
    have hval : f.parameters d mesh x (e ⟨i, hi⟩) =
        2 * (x i / mesh - (f.anchor i : ℝ)) - 1 := by
      change 2 * (x (e.symm (e ⟨i, hi⟩)).val / mesh -
        (f.anchor (e.symm (e ⟨i, hi⟩)).val : ℝ)) - 1 = _
      rw [e.symm_apply_apply]
    rw [hval, clip_eq (by linarith only [hxi.1]) (by linarith only [hxi.2])]
    ring
  · rw [ite_eq_right hi] at hxi
    simpa [hi] using hxi.symm

variable {f mesh}

/-- Coordinates on a relative open cell determine its lattice face uniquely. -/
theorem eq_of_mem_openSet {g : LatticeFace n} {x : EuclideanSpace ℝ (Fin n)}
    (hf : x ∈ f.openSet mesh) (hg : x ∈ g.openSet mesh) : f = g := by
  have floor_anchor (F : LatticeFace n) (h : x ∈ F.openSet mesh) (i : Fin n) :
      ⌊x i / mesh⌋ = F.anchor i := by
    apply Int.floor_eq_iff.2
    have hi := h i
    split at hi
    · exact ⟨hi.1.le, hi.2⟩
    · rw [hi]
      exact ⟨le_rfl, by linarith⟩
  have ha : f.anchor = g.anchor := funext fun i =>
    (floor_anchor f hf i).symm.trans (floor_anchor g hg i)
  have hs : f.free = g.free := by
    ext i
    have hfi := hf i
    have hgi := hg i
    constructor
    · intro hif
      by_contra hig
      rw [ite_eq_left hif] at hfi
      rw [ite_eq_right hig, ← ha] at hgi
      exact (ne_of_gt hfi.1) hgi
    · intro hig
      by_contra hif
      rw [ite_eq_left hig] at hgi
      rw [ite_eq_right hif, ha] at hfi
      exact (ne_of_gt hgi.1) hfi
  cases f
  cases g
  cases ha
  cases hs
  rfl

private def faceAt (f : LatticeFace n) (mesh : ℝ) (x : EuclideanSpace ℝ (Fin n)) :
    LatticeFace n := by
  classical
  exact ⟨fun i => if i ∈ f.free ∧ x i / mesh = (f.anchor i : ℝ) + 1
      then f.anchor i + 1 else f.anchor i,
    f.free.filter fun i => (f.anchor i : ℝ) < x i / mesh ∧
      x i / mesh < (f.anchor i : ℝ) + 1⟩

private theorem mem_faceAt_free {x : EuclideanSpace ℝ (Fin n)} {i : Fin n} :
    i ∈ (f.faceAt mesh x).free ↔ i ∈ f.free ∧
      ((f.anchor i : ℝ) < x i / mesh ∧ x i / mesh < (f.anchor i : ℝ) + 1) := by
  classical
  exact Finset.mem_filter

private theorem faceAt_isFace {Q : Finset (Fin n → ℤ)} {x : EuclideanSpace ℝ (Fin n)}
    (h : f.IsFace Q) : (f.faceAt mesh x).IsFace Q := by
  obtain ⟨a, ha, hfa⟩ := h
  refine ⟨a, ha, fun i => ?_⟩
  have hi := hfa i
  by_cases hf : i ∈ f.free
  · rw [ite_eq_left hf] at hi
    by_cases hu : x i / mesh = (f.anchor i : ℝ) + 1
    · have hn : i ∉ (f.faceAt mesh x).free := fun hmem =>
        (ne_of_lt (mem_faceAt_free.1 hmem).2.2) hu
      rw [ite_eq_right hn]
      right
      simp [faceAt, hf, hu, hi]
    · have he : (f.faceAt mesh x).anchor i = a i := by
        simpa [faceAt, hf, hu] using hi
      by_cases hmem : i ∈ (f.faceAt mesh x).free <;> simp [hmem, he]
  · have hn : i ∉ (f.faceAt mesh x).free := fun hmem => hf (mem_faceAt_free.1 hmem).1
    rw [ite_eq_right hf] at hi
    simpa [hn, faceAt, hf] using hi

private theorem mem_faceAt_openSet {x : EuclideanSpace ℝ (Fin n)}
    (hx : x ∈ f.closedSet mesh) : x ∈ (f.faceAt mesh x).openSet mesh := by
  intro i
  have hi := hx i
  by_cases hf : i ∈ f.free
  · rw [ite_eq_left hf] at hi
    by_cases hmem : i ∈ (f.faceAt mesh x).free
    · have hs := (mem_faceAt_free.1 hmem).2
      rw [ite_eq_left hmem]
      simpa [faceAt, ne_of_lt hs.2] using hs
    · rw [ite_eq_right hmem]
      by_cases hu : x i / mesh = (f.anchor i : ℝ) + 1
      · simp [faceAt, hf, hu, Int.cast_add, Int.cast_one]
      · have hl : x i / mesh = (f.anchor i : ℝ) :=
          le_antisymm
            (le_of_not_gt (fun hh => hmem (mem_faceAt_free.2 ⟨hf, hh, lt_of_le_of_ne hi.2 hu⟩)))
            hi.1
        simpa [faceAt, hu] using hl
  · have hn : i ∉ (f.faceAt mesh x).free := fun hmem => hf (mem_faceAt_free.1 hmem).1
    rw [ite_eq_right hf] at hi
    simpa [hn, faceAt, hf] using hi

private theorem faceAt_card_lt {x : EuclideanSpace ℝ (Fin n)}
    (hx : x ∈ f.closedSet mesh) (hxo : x ∉ f.openSet mesh) :
    (f.faceAt mesh x).free.card < f.free.card := by
  apply Finset.card_lt_card
  refine Finset.ssubset_iff_subset_ne.2 ⟨fun _ h => (mem_faceAt_free.1 h).1, ?_⟩
  intro he
  apply hxo
  intro i
  by_cases hf : i ∈ f.free
  · have hmem : i ∈ (f.faceAt mesh x).free := he ▸ hf
    simpa [hf] using (mem_faceAt_free.1 hmem).2
  · have hi := hx i
    simpa [hf] using hi

/-- The frontier of a closed lattice face is covered by its lower-dimensional faces. -/
theorem exists_lower_face {Q : Finset (Fin n → ℤ)} {x : EuclideanSpace ℝ (Fin n)}
    (hf : f.IsFace Q) (hx : x ∈ f.closedSet mesh) (hxo : x ∉ f.openSet mesh) :
    ∃ g : LatticeFace n, g.IsFace Q ∧ g.free.card < f.free.card ∧ x ∈ g.closedSet mesh :=
  ⟨f.faceAt mesh x, faceAt_isFace hf, faceAt_card_lt hx hxo,
    (f.faceAt mesh x).openSet_subset_closedSet mesh (mem_faceAt_openSet hx)⟩

end LatticeFace

private def CubicalCell (Q : Finset (Fin n → ℤ)) (k : ℕ) :=
  {f : LatticeFace n // f.IsFace Q ∧ f.free.card = k}

private theorem finite_cubicalCell (Q : Finset (Fin n → ℤ)) (k : ℕ) :
    Finite (CubicalCell Q k) := by
  classical
  let A (i : Fin n) := Q.image (fun a => a i) ∪ Q.image (fun a => a i + 1)
  let encode (f : CubicalCell Q k) : (∀ i, ↥(A i)) × Finset (Fin n) :=
    ⟨fun i => ⟨f.val.anchor i, by
      obtain ⟨a, ha, h⟩ := f.property.1
      have hi := h i
      by_cases hf : i ∈ f.val.free
      · rw [ite_eq_left hf] at hi
        exact Finset.mem_union_left _ (Finset.mem_image.2 ⟨a, ha, hi.symm⟩)
      · rw [ite_eq_right hf] at hi
        rcases hi with e | e
        · exact Finset.mem_union_left _ (Finset.mem_image.2 ⟨a, ha, e.symm⟩)
        · exact Finset.mem_union_right _ (Finset.mem_image.2 ⟨a, ha, e.symm⟩)⟩,
      f.val.free⟩
  refine Finite.of_injective encode (fun f g h => Subtype.ext ?_)
  have ha : f.val.anchor = g.val.anchor :=
    funext fun i => congrArg (fun (a : (∀ i, ↥(A i)) × Finset (Fin n)) => (a.1 i).val) h
  have hs : f.val.free = g.val.free := congrArg Prod.snd h
  cases f with
  | mk f hf =>
    cases g with
    | mk g hg =>
      cases f
      cases g
      cases ha
      cases hs
      rfl

private theorem eventually_empty_cubicalCell (Q : Finset (Fin n → ℤ)) :
    ∀ᶠ k in Filter.atTop, IsEmpty (CubicalCell Q k) := by
  refine Filter.eventually_atTop.2 ⟨n + 1, fun k hk => ⟨fun f => ?_⟩⟩
  have hs := Finset.card_le_univ f.val.free
  rw [f.property.2, Fintype.card_fin] at hs
  omega

variable {mesh : ℝ} {Q : Finset (Fin n → ℤ)}

private def cubicalMap (hm : 0 < mesh) (k : ℕ) (f : CubicalCell Q k) :
    PartialEquiv (Fin k → ℝ) (cubicalCarrier mesh Q) where
  toFun z := ⟨f.val.characteristic f.property.2 mesh z,
    f.val.closedSet_subset_carrier hm f.property.1
      (f.val.characteristic_mem_closedSet f.property.2 mesh hm z)⟩
  invFun x := f.val.parameters f.property.2 mesh x.val
  source := ball 0 1
  target := Subtype.val ⁻¹' f.val.openSet mesh
  map_source' := fun _ hz => f.val.characteristic_mem_openSet f.property.2 mesh hm hz
  map_target' := fun _ hx => f.val.parameters_mem_ball f.property.2 mesh hx
  left_inv' := fun _ hz => f.val.parameters_characteristic f.property.2 mesh hm
    (ball_subset_closedBall hz)
  right_inv' := fun _ hx => Subtype.ext (f.val.characteristic_parameters f.property.2 mesh hm
    (f.val.openSet_subset_closedSet mesh hx))

private theorem image_cubicalMap_closedBall (hm : 0 < mesh) (k : ℕ) (f : CubicalCell Q k) :
    cubicalMap hm k f '' closedBall 0 1 = Subtype.val ⁻¹' f.val.closedSet mesh := by
  ext x
  constructor
  · rintro ⟨z, _, rfl⟩
    exact f.val.characteristic_mem_closedSet f.property.2 mesh hm z
  · intro hx
    exact ⟨f.val.parameters f.property.2 mesh x.val,
      f.val.parameters_mem_closedBall f.property.2 mesh hx,
      Subtype.ext (f.val.characteristic_parameters f.property.2 mesh hm hx)⟩

/-- Every finite union of aligned closed coordinate cubes of one positive mesh
has a finite classical CW structure on its actual subtype. -/
@[instance_reducible]
def cwComplex_cubicalCarrier (hm : 0 < mesh) (Q : Finset (Fin n → ℤ)) :
    Topology.CWComplex (univ : Set (cubicalCarrier mesh Q)) := by
  classical
  refine Topology.CWComplex.mkFinite univ (CubicalCell Q) (cubicalMap hm)
    (eventually_empty_cubicalCell Q) (finite_cubicalCell Q) (fun _ _ => rfl)
    (fun _ f => ((f.val.continuous_characteristic f.property.2 mesh).subtype_mk _).continuousOn)
    (fun _ f => ((f.val.continuous_parameters f.property.2 mesh).comp
      continuous_subtype_val).continuousOn) ?_ ?_ ?_
  · intro i _ j _ hij
    refine disjoint_left.2 ?_
    rintro x ⟨u, hu, rfl⟩ ⟨v, hv, h⟩
    have hcoords : j.2.val.characteristic j.2.property.2 mesh v =
        i.2.val.characteristic i.2.property.2 mesh u := congrArg Subtype.val h
    have hj := j.2.val.characteristic_mem_openSet j.2.property.2 mesh hm hv
    rw [hcoords] at hj
    have hface : i.2.val = j.2.val := LatticeFace.eq_of_mem_openSet
      (i.2.val.characteristic_mem_openSet i.2.property.2 mesh hm hu) hj
    apply hij
    rcases i with ⟨a, i⟩
    rcases j with ⟨b, j⟩
    have hab : a = b := i.property.2.symm.trans
      ((congrArg (fun f : LatticeFace n => f.free.card) hface).trans j.property.2)
    subst b
    exact congrArg (Sigma.mk a) (Subtype.ext hface)
  · intro k f z hz
    have hb : z ∈ closedBall 0 1 \ ball 0 1 := by rwa [closedBall_sdiff_ball]
    let x := f.val.characteristic f.property.2 mesh z
    have hc : x ∈ f.val.closedSet mesh := f.val.characteristic_mem_closedSet f.property.2 mesh hm z
    have ho : x ∉ f.val.openSet mesh := by
      intro h
      have hp := f.val.parameters_mem_ball f.property.2 mesh h
      rw [f.val.parameters_characteristic f.property.2 mesh hm hb.1] at hp
      exact hb.2 hp
    obtain ⟨g, hg, hdim, hx⟩ := LatticeFace.exists_lower_face f.property.1 hc ho
    have hdim' : g.free.card < k := f.property.2 ▸ hdim
    let g' : CubicalCell Q g.free.card := ⟨g, hg, rfl⟩
    refine mem_iUnion.2 ⟨g.free.card, mem_iUnion.2 ⟨hdim', mem_iUnion.2 ⟨g', ?_⟩⟩⟩
    rwa [image_cubicalMap_closedBall]
  · apply eq_univ_iff_forall.2
    intro x
    obtain ⟨a, ha⟩ := mem_iUnion.1 x.property
    obtain ⟨ha, hx⟩ := mem_iUnion.1 ha
    let f : LatticeFace n := ⟨a, Finset.univ⟩
    have hf : f.IsFace Q := ⟨a, ha, fun i => by simp [f]⟩
    let f' : CubicalCell Q f.free.card := ⟨f, hf, rfl⟩
    refine mem_iUnion.2 ⟨f.free.card, mem_iUnion.2 ⟨f', ?_⟩⟩
    rw [image_cubicalMap_closedBall]
    intro i
    have hxi := hx i
    change ite (i ∈ (Finset.univ : Finset (Fin n)))
      ((a i : ℝ) ≤ x.val i / mesh ∧ x.val i / mesh ≤ (a i : ℝ) + 1)
      (x.val i / mesh = (a i : ℝ))
    rw [ite_eq_left (Finset.mem_univ i)]
    exact ⟨(le_div_iff₀ hm).2 (by simpa [mul_comm] using hxi.1),
      (div_le_iff₀ hm).2 (by simpa [mul_comm] using hxi.2)⟩

theorem finite_cwComplex_cubicalCarrier (hm : 0 < mesh) (Q : Finset (Fin n → ℤ)) :
    letI := cwComplex_cubicalCarrier hm Q
    Topology.CWComplex.Finite (univ : Set (cubicalCarrier mesh Q)) := by
  let : Topology.CWComplex (univ : Set (cubicalCarrier mesh Q)) := cwComplex_cubicalCarrier hm Q
  exact {
    eventually_isEmpty_cell := eventually_empty_cubicalCell Q
    finite_cell := finite_cubicalCell Q }

end SmoothPoincare.QAF
