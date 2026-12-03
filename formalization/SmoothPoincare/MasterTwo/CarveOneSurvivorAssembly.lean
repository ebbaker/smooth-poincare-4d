import SmoothPoincare.MasterTwo.CarveOneSurvivorInversion
import SmoothPoincare.MasterTwo.CarveOneSurvivorShell
import SmoothPoincare.MasterTwo.CarveOneSurvivorSewing
import DifferentialGeometry.Topology.Attachment.Homeomorph

/-! # Sewing the coordinate exchange to the unchanged pieces

Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Owner 19-E02 one-survivor request and CRV B03, base `67d962dafe80` with the
R04 transport return. Actual serving variant and effort unavailable.

The radius-two puncture sphere and the radius-four upper hemisphere are
actual faces of the coordinate blocks. Their representatives, together
with the two specified exterior placements, define the adjunctions. The
assembly is topological. A smooth geometric realization uses compatible
collared charts for the given placements.
-/

noncomputable section

open DifferentialGeometry.Topology Set

namespace SmoothPoincare.MasterTwo.OneSurvivor

open CarveOneSurvivorShell (hemisphere radius_hemisphere hemisphere_height_nonneg_iff)

abbrev PunctureSphere := {z : Point // square z = 4}
abbrev AttachingDisk := {u : Horizontal // ‖u‖ ≤ 1}

/-- The entire radius-two sphere survives the half-ball cut. -/
def sourcePunctureFace (z : PunctureSphere) : sourceBlock := by
  have hz := z.property
  have ht : z.val.2 ≤ 2 := by
    unfold square at hz
    by_contra! h
    nlinarith [sq_nonneg ‖z.val.1‖, sq_nonneg (z.val.2 - 2)]
  refine ⟨z.val, ?_⟩
  change 1 ≤ square z.val ∧ square z.val ≤ 4 ∧ offset (-1) z.val ≤ 16 * offset 1 z.val
  refine ⟨by rw [hz]; norm_num, hz.le, ?_⟩
  unfold square at hz
  simp only [offset]
  nlinarith

private theorem square_hemisphere (u : Horizontal) : square (hemisphere u) = 1 := by
  have h := radius_hemisphere u
  change Real.sqrt (square (hemisphere u)) = 1 at h
  rw [← Real.sq_sqrt (show 0 ≤ square (hemisphere u) by unfold square; positivity), h]
  norm_num

private theorem target_radial_mem (u : AttachingDisk) {r : ℝ} (hr : r ∈ Icc (3 : ℝ) 4) :
    r • hemisphere u.val ∈ targetBlock := by
  have hu := square_hemisphere u.val
  have hheight := (hemisphere_height_nonneg_iff u.val).2 u.property
  have hheight' : (hemisphere u.val).2 ≤ 1 := by
    unfold square at hu
    by_contra! h
    nlinarith [sq_nonneg ‖(hemisphere u.val).1‖, sq_nonneg ((hemisphere u.val).2 - 1)]
  have hr0 : 0 ≤ r := by linarith [hr.1]
  have hrt : (r • hemisphere u.val).2 ≤ r := by
    change r * (hemisphere u.val).2 ≤ r
    simpa using mul_le_mul_of_nonneg_left hheight' hr0
  have hrsq : square (r • hemisphere u.val) = r ^ 2 := by rw [square_smul, hu, mul_one]
  change 0 ≤ (r • hemisphere u.val).2 ∧ square (r • hemisphere u.val) ≤ 16 ∧
    (4 / 3 : ℝ) ^ 2 ≤ offset (5 / 3) (r • hemisphere u.val)
  refine ⟨mul_nonneg hr0 hheight, ?_, ?_⟩
  · rw [hrsq]
    nlinarith [hr.1, hr.2, mul_nonneg (sub_nonneg.mpr hr.2) (show 0 ≤ 4 + r by positivity)]
  · unfold square at hrsq
    simp only [offset]
    nlinarith [hr.1, sq_nonneg (r - 3)]

/-- The radius-four hemisphere has every closed-disk mark, including its rim. -/
def targetAttachingFace (u : AttachingDisk) : targetBlock :=
  ⟨(4 : ℝ) • hemisphere u.val, target_radial_mem u (by constructor <;> norm_num)⟩

/-- The puncture sphere is native on the source and the attaching hemisphere
is read back from the target by the block inverse. -/
def sourceFaces : PunctureSphere ⊕ AttachingDisk → sourceBlock :=
  Sum.elim sourcePunctureFace (blockHomeomorph.symm ∘ targetAttachingFace)

/-- The image of the puncture sphere and the native attaching hemisphere. -/
def targetFaces : PunctureSphere ⊕ AttachingDisk → targetBlock :=
  Sum.elim (blockHomeomorph ∘ sourcePunctureFace) targetAttachingFace

/-- The puncture marks exhaust the boundary of the removed interior ball. -/
theorem targetFaces_puncture_iff (q : targetBlock) :
    (∃ z : PunctureSphere, targetFaces (Sum.inl z) = q) ↔
      offset (5 / 3) q.val = (4 / 3 : ℝ) ^ 2 := by
  let p := blockHomeomorph.symm q
  have hp : exchange p.val = q.val :=
    congrArg Subtype.val (blockHomeomorph.apply_symm_apply q)
  have hoff := exchange_interiorBall p.val (sourceBlock_regular p.property)
  rw [hp] at hoff
  constructor
  · rintro ⟨z, rfl⟩
    have hz := exchange_interiorBall z.val (sourceBlock_regular (sourcePunctureFace z).property)
    rw [z.property] at hz
    change offset (5 / 3) (exchange z.val) = (4 / 3 : ℝ) ^ 2
    simpa using sub_eq_zero.mp (show offset (5 / 3) (exchange z.val) - (4 / 3 : ℝ) ^ 2 = 0 by
      simpa using hz)
  · intro h
    have hn := sourceBlock_regular p.property
    rw [h, sub_self] at hoff
    have hz : square p.val = 4 := by
      have he := (div_eq_iff hn).mp hoff.symm
      linarith
    refine ⟨⟨p.val, hz⟩, ?_⟩
    exact blockHomeomorph.apply_symm_apply q

/-- The attaching marks exhaust the entire upper hemisphere at radius four. -/
theorem targetFaces_attaching_iff (q : targetBlock) :
    (∃ u : AttachingDisk, targetFaces (Sum.inr u) = q) ↔ square q.val = 16 := by
  constructor
  · rintro ⟨u, rfl⟩
    change square ((4 : ℝ) • hemisphere u.val) = 16
    rw [square_smul, square_hemisphere]
    norm_num
  · intro hq
    let unitPoint := (1 / 4 : ℝ) • q.val
    have hs : square unitPoint = 1 := by
      dsimp only [unitPoint]
      rw [square_smul, hq]
      norm_num
    have hm : unitPoint ∈ hemisphere '' {u | ‖u‖ ≤ 1} := by
      rw [CarveOneSurvivorShell.image_hemisphere_ball]
      constructor
      · change Real.sqrt (square unitPoint) = 1
        rw [hs, Real.sqrt_one]
      · exact mul_nonneg (by norm_num) q.property.1
    obtain ⟨u, hu, hv⟩ := hm
    refine ⟨⟨u, hu⟩, Subtype.ext ?_⟩
    change (4 : ℝ) • hemisphere u = q.val
    rw [hv, smul_smul]
    norm_num

section Assembly

variable {P Q : Type*} [TopologicalSpace P] [TopologicalSpace Q]
  (puncturePlace : PunctureSphere → P) (attachingPlace : AttachingDisk → Q)

/-- Place the two marked faces in the exterior pieces kept pointwise. -/
def exteriorFaces : PunctureSphere ⊕ AttachingDisk → P ⊕ Q :=
  Sum.elim (Sum.inl ∘ puncturePlace) (Sum.inr ∘ attachingPlace)

local notation "exterior" => exteriorFaces puncturePlace attachingPlace

/-- Sew the explicit block exchange to the unchanged puncture core and the
unchanged part of the surviving summand. -/
def assembledHomeomorph : AdjunctionSpace sourceFaces exterior ≃ₜ AdjunctionSpace targetFaces exterior :=
  adjunctionHomeomorph sourceFaces exterior targetFaces exterior (Equiv.refl _)
    blockHomeomorph (Homeomorph.refl _)
    (fun mark ↦ match mark with
      | Sum.inl _ => rfl
      | Sum.inr u => blockHomeomorph.apply_symm_apply (targetAttachingFace u))
    (fun _ ↦ rfl)

local notation "assembly" => assembledHomeomorph puncturePlace attachingPlace

/-- Both directions fix each exterior representative. -/
theorem assembledHomeomorph_exterior (x : P ⊕ Q) :
    assembly (adjunctionLower (i := sourceFaces) exterior x) =
      adjunctionLower (i := targetFaces) exterior x ∧
    (assembly).symm (adjunctionLower (i := targetFaces) exterior x) =
      adjunctionLower (i := sourceFaces) exterior x :=
  ⟨rfl, rfl⟩

/-- The ambient coordinate formula on the block is `exchange` in each direction. -/
theorem assembledHomeomorph_block (p : sourceBlock) (q : targetBlock) :
    assembly (adjunctionCell sourceFaces exterior p) =
      adjunctionCell targetFaces exterior (blockHomeomorph p) ∧
    (assembly).symm (adjunctionCell targetFaces exterior q) =
      adjunctionCell sourceFaces exterior (blockHomeomorph.symm q) :=
  ⟨rfl, rfl⟩

theorem assembledHomeomorph_puncture (z : PunctureSphere) :
    assembly (adjunctionCell sourceFaces exterior (sourcePunctureFace z)) =
      adjunctionLower (i := targetFaces) exterior (Sum.inl (puncturePlace z)) ∧
    (assembly).symm (adjunctionCell targetFaces exterior (blockHomeomorph (sourcePunctureFace z))) =
      adjunctionLower (i := sourceFaces) exterior (Sum.inl (puncturePlace z)) := by
  refine ⟨adjunction_coherence targetFaces exterior (Sum.inl z), ?_⟩
  change adjunctionCell sourceFaces exterior (blockHomeomorph.symm (blockHomeomorph _)) = _
  rw [blockHomeomorph.symm_apply_apply]
  exact adjunction_coherence sourceFaces exterior (Sum.inl z)

theorem assembledHomeomorph_attaching (u : AttachingDisk) :
    assembly (adjunctionCell sourceFaces exterior (blockHomeomorph.symm (targetAttachingFace u))) =
      adjunctionLower (i := targetFaces) exterior (Sum.inr (attachingPlace u)) ∧
    (assembly).symm (adjunctionCell targetFaces exterior (targetAttachingFace u)) =
      adjunctionLower (i := sourceFaces) exterior (Sum.inr (attachingPlace u)) := by
  refine ⟨?_, adjunction_coherence sourceFaces exterior (Sum.inr u)⟩
  change adjunctionCell targetFaces exterior (blockHomeomorph (blockHomeomorph.symm _)) = _
  rw [blockHomeomorph.apply_symm_apply]
  exact adjunction_coherence targetFaces exterior (Sum.inr u)

/-- On the whole radius interval from three to four, the source and target
read the same angular mark. The foot radius on the source is `4 / r`. -/
theorem assembledHomeomorph_attachingCollar (u : AttachingDisk) (r : ℝ) (hr : r ∈ Icc (3 : ℝ) 4) :
    let q : targetBlock := ⟨r • hemisphere u.val, target_radial_mem u hr⟩
    let p := blockHomeomorph.symm q
    assembly (adjunctionCell sourceFaces exterior p) = adjunctionCell targetFaces exterior q ∧
      (assembly).symm (adjunctionCell targetFaces exterior q) = adjunctionCell sourceFaces exterior p ∧
      foot p.val = (4 / r) • hemisphere u.val := by
  dsimp only
  refine ⟨?_, rfl, ?_⟩
  · change adjunctionCell targetFaces exterior (blockHomeomorph (blockHomeomorph.symm _)) = _
    rw [blockHomeomorph.apply_symm_apply]
  · exact (markedRadialCollar _ (square_hemisphere u.val) r (by linarith [hr.1])).2

end Assembly
end SmoothPoincare.MasterTwo.OneSurvivor
