import SmoothPoincare.Master3.NormalFrameTurn
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# The spin restriction on the circle-surgery cap

4 December 2026 (America/New_York), for Edward B. Baker III with OpenAI
Codex. Inputs are manuscript §3 (SHA-256 prefix 078c0232dd509cd5) and
Milnor, *Spin structures on manifolds*, pp. 200–201. In the oriented
disk plane the boundary frame consists of the outward radius and the
positive tangent. Its phase is the boundary point. Along a fixed sphere
point the transverse frame is constant. Relative spin characters are
computed on the entire cap and its entire boundary.
-/

set_option autoImplicit false
noncomputable section

open DifferentialGeometry.Topology Set Topology
open scoped ContinuousMap unitInterval

namespace SmoothPoincare.Master3.Cap

abbrev Disk := Metric.closedBall (0 : ℂ) 1
abbrev Body := Disk × SphereTwo
abbrev Boundary := Circle × SphereTwo

/-- Inclusion of the unit circle as the boundary of the oriented disk. -/
def rim : C(Circle, Disk) where
  toFun z := ⟨z, by simp [Metric.mem_closedBall]⟩
  continuous_toFun := (continuous_subtype_val : Continuous (fun z : Circle => (z : ℂ))).subtype_mk
    (fun (z : Circle) => by simpa only [Metric.mem_closedBall, dist_zero_right] using (Circle.norm_coe z).le)

def inclusion : C(Boundary, Body) := (rim.comp .fst).prodMk .snd

/-- The marking in the product cap is the entire sphere over the disk centre. -/
def beltImage : Set Body := {u | (u.1 : ℂ) = 0}

/-- The same belt image is obtained from every parametrization of the sphere. -/
theorem beltImage_of_reparametrization (e : SphereTwo ≃ SphereTwo) :
    Set.range (fun y => ((⟨0, by simp [Metric.mem_closedBall]⟩ : Disk), e y)) = beltImage := by
  ext u
  constructor
  · rintro ⟨y,rfl⟩
    rfl
  · intro h
    exact ⟨e.symm u.2, Prod.ext (Subtype.ext h.symm) (e.apply_symm_apply _)⟩

/-- The disk-plane columns of the boundary frame, in outward-first order. -/
def meridianColumns (z : Circle) : ℂ × ℂ := (z, Complex.I * (z : ℂ))

theorem meridianColumns_det (z : Circle) :
    (meridianColumns z).1.re * (meridianColumns z).2.im -
      (meridianColumns z).1.im * (meridianColumns z).2.re = 1 := by
  simpa [meridianColumns, Complex.mul_re, Complex.mul_im, Complex.normSq_apply,
    sub_neg_eq_add] using Circle.normSq_coe z

/-- Projection of the lifted, oriented orthonormal disk-plane frames in
Cartesian coordinates. It is defined at the centre as well as on the rim. -/
def planeProjection : Disk × Circle → Disk × Circle := fun p => (p.1, p.2 ^ 2)

/-- Product with the identity on a compact Hausdorff parameter space. -/
theorem productCover {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y] [T2Space Z]
    {f : Y → Z} (hf : IsCoveringMap f) : IsCoveringMap (Prod.map (id : X → X) f) := by
  apply isLocalHomeomorph_iff_isCoveringMap.mp
  intro p
  obtain ⟨e, hp, he⟩ := hf.isLocalHomeomorph p.2
  exact ⟨(OpenPartialHomeomorph.refl X).prod e, ⟨mem_univ _, hp⟩, by rw [he]; rfl⟩

theorem planeProjection_covering : IsCoveringMap planeProjection :=
  productCover (Circle.isQuotientCoveringMap_npow 2).isCoveringMap

private def halfPhase : Path (1 : Circle) (Circle.exp Real.pi) where
  toFun t := Circle.exp (Real.pi * (t : ℝ))
  continuous_toFun := Circle.exp.continuous.comp (continuous_const.mul continuous_subtype_val)
  source' := by simp
  target' := by simp

private theorem halfPhase_sq (t : I) : halfPhase t ^ 2 = normalTurnCirclePath t := by
  change Circle.exp _ ^ 2 = Circle.exp _
  rw [pow_two, ← Circle.exp_add]
  congr 1
  ring

/-- The outward-first boundary frame makes one positive turn in disk coordinates. -/
def boundingLoop : Path (rim 1, (1 : Circle)) (rim 1, 1) :=
  (normalTurnCirclePath.map rim.continuous).prod normalTurnCirclePath

def positiveSheet : planeProjection ⁻¹' {(rim 1, (1 : Circle))} :=
  ⟨(rim 1, 1), by simp [planeProjection]⟩

def oppositeSheet : planeProjection ⁻¹' {(rim 1, (1 : Circle))} :=
  ⟨(rim 1, Circle.exp Real.pi), by
    change (_, Circle.exp Real.pi ^ 2) = _
    rw [pow_two, ← Circle.exp_add, ← two_mul, Circle.exp_two_pi]⟩

/-- Starting on the positive sheet, the disk spin ends at the other sheet
when evaluated in the outward-first boundary frame. -/
theorem boundingLoop_transport :
    (planeProjection_covering.monodromy ⟦boundingLoop⟧ positiveSheet).1 =
      (rim 1, Circle.exp Real.pi) := by
  suffices h : planeProjection_covering.monodromy ⟦boundingLoop⟧ positiveSheet = oppositeSheet from
    congrArg Subtype.val h
  apply planeProjection_covering.monodromy_eq_of_map_eq
    (Path.Homotopic.Quotient.mk ((normalTurnCirclePath.map rim.continuous).prod halfPhase))
  change Path.Homotopic.Quotient.mk (((normalTurnCirclePath.map rim.continuous).prod halfPhase).map
    planeProjection_covering.continuous) = (Path.Homotopic.Quotient.mk boundingLoop).cast _ _
  exact congrArg Path.Homotopic.Quotient.mk (show _ = boundingLoop.cast positiveSheet.2 oppositeSheet.2 from by
    exact Path.ext (funext fun t => Prod.ext rfl (halfPhase_sq t)))

/-- The restriction of the disk spin exchanges sheets on the moving boundary frame. -/
theorem boundingLoop_moves_sheet :
    (planeProjection_covering.monodromy ⟦boundingLoop⟧ positiveSheet).1.2 ≠ 1 := by
  rw [boundingLoop_transport]
  exact Circle.exp_pi_ne_one

theorem character_extends_iff (p : SphereTwo) (α : SpinCharacter Boundary (1, p)) :
    (∃ β : SpinCharacter Body (inclusion (1, p)),
      β.comp (FundamentalGroup.map inclusion (1, p)) = α) ↔ α (circleFactorClass p) = 1 := by
  let : ContractibleSpace Disk := Metric.contractibleSpace_closedBall (by norm_num)
  have : Subsingleton (FundamentalGroup Body (inclusion (1, p))) :=
    (fundamentalGroupProdEquiv (rim 1) p).toEquiv.subsingleton_congr.mpr inferInstance
  constructor
  · rintro ⟨β, rfl⟩
    change β _ = 1
    rw [Subsingleton.elim (FundamentalGroup.map inclusion (1, p) (circleFactorClass p)) 1, map_one]
  · intro h
    have hker : Subgroup.normalClosure {circleFactorClass p} ≤ α.ker :=
      Subgroup.normalClosure_le_normal (singleton_subset_iff.mpr h)
    rw [(circleFactor_normallyGenerates_iff p).mpr inferInstance] at hker
    refine ⟨1, ?_⟩
    ext g
    exact (hker (Subgroup.mem_top g)).symm

end SmoothPoincare.Master3.Cap
