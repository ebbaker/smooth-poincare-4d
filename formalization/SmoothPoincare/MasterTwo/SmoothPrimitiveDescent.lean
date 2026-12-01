import DifferentialGeometry.Geometry.Coordinates.Calculus.FixedBaseDerivative
import DifferentialGeometry.Tensor.Exterior.Descent
import DifferentialGeometry.Tensor.Exterior.ZeroForm
import DifferentialGeometry.Topology.Manifold.LocalDiffeomorph.Open
import DifferentialGeometry.Topology.Manifold.OpenSubtype
import Mathlib.Geometry.Manifold.PartitionOfUnity

/-! # Smooth descent of local degree-two primitives

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input 6945e9e, DifferentialGeometry 788efe9, mathlib c55e6e7.
Actual serving settings unavailable.
-/

noncomputable section

set_option backward.isDefEq.respectTransparency false

open Bundle DifferentialGeometry Filter Set TopologicalSpace
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

variable {E H M ι : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

/-- Restrict a smooth differential form to an open subset with its inherited smooth atlas. -/
def restrictSmoothForm (U : Opens M) {k : ℕ} (a : DifferentialForm I M k) :
    DifferentialForm I U k :=
  a.pullback (Subtype.val : U → M) contMDiff_subtype_val

@[simp] theorem restrictSmoothForm_apply (U : Opens M) {k : ℕ}
    (a : DifferentialForm I M k) (x : U) : restrictSmoothForm U a x = a x := by
  ext v
  rw [restrictSmoothForm, DifferentialForm.pullback_apply, mfderiv_subtype_val]
  rfl

/-- Restrict a smooth form between open subsets of the same carrier. -/
def restrictSmoothFormOfLE {U V : Opens M} (h : V ≤ U) {k : ℕ}
    (a : DifferentialForm I U k) : DifferentialForm I V k :=
  a.pullback (Opens.inclusion h : V → U) (contMDiff_inclusion h)

@[simp] theorem restrictSmoothFormOfLE_apply {U V : Opens M} (h : V ≤ U) {k : ℕ}
    (a : DifferentialForm I U k) (x : V) :
    restrictSmoothFormOfLE h a x = a (Opens.inclusion h x) := by
  ext v
  rw [restrictSmoothFormOfLE, DifferentialForm.pullback_apply, mfderiv_opens_incl]
  rfl

private theorem restrictSmoothFormOfLE_d [BoundarylessManifold I M] {U V : Opens M}
    (h : V ≤ U) {k : ℕ} (a : DifferentialForm I U k) :
    (restrictSmoothFormOfLE h a).exteriorDerivative =
      restrictSmoothFormOfLE h a.exteriorDerivative :=
  (DifferentialForm.exteriorDerivative_pullback (Opens.inclusion h) (contMDiff_inclusion h) a).symm

/-- Compatible smooth local forms determine a smooth form on the original manifold. -/
theorem exists_smoothForm_of_open_cover (U : ι → Opens M) (hcover : ∀ x, ∃ i, x ∈ U i)
    {k : ℕ} (a : ∀ i, DifferentialForm I (U i) k)
    (hagree : ∀ i j (x : (U i ⊓ U j : Opens M)),
      a i ⟨x.val, x.property.1⟩ = a j ⟨x.val, x.property.2⟩) :
    ∃ A : DifferentialForm I M k, ∀ i x, restrictSmoothForm (U i) A x = a i x := by
  classical
  let A (x : M) : TangentSpace I x [⋀^Fin k]→L[ℝ] ℝ :=
    a (hcover x).choose ⟨x, (hcover x).choose_spec⟩
  have hA (i : ι) (x : U i) : A x = a i x :=
    hagree (hcover x).choose i ⟨x, (hcover x).choose_spec, x.property⟩
  have hSmooth : ContMDiff I (I.prod 𝓘(ℝ, E [⋀^Fin k]→L[ℝ] ℝ)) ∞
      (fun x => (⟨x, A x⟩ : TotalSpace (E [⋀^Fin k]→L[ℝ] ℝ)
        (Bundle.continuousAlternatingMap ℝ (Fin k) E (TangentSpace I) ℝ
          (Bundle.Trivial M ℝ)))) := by
    intro x
    obtain ⟨i, hxi⟩ := hcover x
    let y : U i := ⟨x, hxi⟩
    let hloc := isLocalDiffeomorph_subtype_val (I := I) (U i) y
    have hs := hloc.contMDiffAt_localInverse.alternating_pullback
      ((a i).contMDiff_toFun (hloc.localInverse x))
    have hinv : (Subtype.val : U i → M) ∘ hloc.localInverse =ᶠ[𝓝 x] id :=
      hloc.localInverse_eventuallyEq_right
    apply hs.congr_of_eventuallyEq
    filter_upwards [hinv, hinv.eventuallyEq_nhds,
      hloc.localInverse_open_source.mem_nhds hloc.localInverse_mem_source] with z hz hg hzs
    have hd : mfderiv I I hloc.localInverse z = ContinuousLinearMap.id ℝ E := by
      have hc := hg.mfderiv_eq (I := I) (I' := I)
      change mfderiv I I (fun w => ((hloc.localInverse w : U i) : M)) z =
        mfderiv I I id z at hc
      rw [mfderiv_subtypeVal_comp, mfderiv_id] at hc
      exact hc
    have hx := hA i (hloc.localInverse z)
    have hZ : ((hloc.localInverse z : U i) : M) = z := hz
    rw [hZ] at hx
    congr 1
    rw [hd, hx]
    rfl
  refine ⟨⟨A, hSmooth⟩, fun i x => ?_⟩
  rw [restrictSmoothForm_apply]
  exact hA i x

section Corrections

variable (U : ι → Opens M)
variable (f : ∀ i j, C^∞⟮I, (U i ⊓ U j : Opens M); ℝ⟯)

private def overlapValue (i j : ι) (x : M) : ℝ :=
  open Classical in if h : x ∈ (U i ⊓ U j : Opens M) then f i j ⟨x, h⟩ else 0

omit [IsManifold I ∞ M] in
private theorem contMDiffAt_overlapValue (i j : ι) (x : (U i ⊓ U j : Opens M)) :
    ContMDiffAt I 𝓘(ℝ, ℝ) ∞ (overlapValue U f i j) (x : M) := by
  apply (contMDiffAt_subtype_iff (x := x)).mp
  have heq : (fun y : (U i ⊓ U j : Opens M) => overlapValue U f i j y) = f i j := by
    funext y
    exact dite_eq_left y.property
  rw [heq]
  exact (f i j).contMDiff x

variable (ρ : SmoothPartitionOfUnity ι I M univ)
variable (hρ : ρ.IsSubordinate fun i => (U i : Set M))

/-- The partition of unity splits a smooth additive overlap cocycle into smooth functions
on the individual open sets. -/
private def primitiveCorrection (i : ι) : C^∞⟮I, U i; ℝ⟯ :=
  ⟨fun x => ∑ᶠ j, ρ j x • overlapValue U f i j x, fun x => by
    have hs : ContMDiffAt I 𝓘(ℝ, ℝ) ∞
        (fun y : M => ∑ᶠ j, ρ j y • overlapValue U f i j y) x.val :=
      ρ.contMDiffAt_finsum fun j hj =>
        contMDiffAt_overlapValue U f i j ⟨x, x.property, hρ j hj⟩
    exact contMDiffAt_subtype_iff.mpr hs⟩

omit [IsManifold I ∞ M] in
private theorem primitiveCorrection_sub
    (hcocycle : ∀ i j k (x : M) (hi : x ∈ U i) (hj : x ∈ U j) (hk : x ∈ U k),
      f i j ⟨x, hi, hj⟩ + f j k ⟨x, hj, hk⟩ = f i k ⟨x, hi, hk⟩)
    (i j : ι) (x : (U i ⊓ U j : Opens M)) :
    primitiveCorrection U f ρ hρ i ⟨x.val, x.property.1⟩ -
      primitiveCorrection U f ρ hρ j ⟨x.val, x.property.2⟩ = f i j x := by
  classical
  change (∑ᶠ k, ρ k x • overlapValue U f i k x) -
    (∑ᶠ k, ρ k x • overlapValue U f j k x) = f i j x
  rw [← ρ.sum_finsupport_smul_eq_finsum x.val (overlapValue U f i),
    ← ρ.sum_finsupport_smul_eq_finsum x.val (overlapValue U f j), ← Finset.sum_sub_distrib]
  calc
    _ = ∑ k ∈ ρ.finsupport x.val, ρ k x * f i j x := by
      refine Finset.sum_congr rfl fun k hk => ?_
      have hxk : x.val ∈ U k := hρ k (subset_tsupport _ ((ρ.mem_finsupport _).mp hk))
      have hik : x.val ∈ (U i ⊓ U k : Opens M) := ⟨x.property.1, hxk⟩
      have hjk : x.val ∈ (U j ⊓ U k : Opens M) := ⟨x.property.2, hxk⟩
      simp only [overlapValue, dite_eq_left hik, dite_eq_left hjk, smul_eq_mul, ← mul_sub]
      rw [← hcocycle i j k x x.property.1 x.property.2 hxk, add_sub_cancel_right]
    _ = _ := by rw [← Finset.sum_mul, ρ.sum_finsupport x.val (mem_univ x.val), one_mul]

end Corrections

/-- Local primitives with additive smooth transition functions yield a global smooth primitive.
The overlap differential is oriented as the second primitive minus the first. -/
theorem exists_smoothPrimitive_of_overlap_cocycle [FiniteDimensional ℝ E]
    [BoundarylessManifold I M] [T2Space M] [SigmaCompactSpace M]
    (U : ι → Opens M) (hcover : ∀ x, ∃ i, x ∈ U i) (b : DifferentialForm I M 2)
    (a : ∀ i, DifferentialForm I (U i) 1)
    (hlocal : ∀ i, (a i).exteriorDerivative = restrictSmoothForm (U i) b)
    (f : ∀ i j, C^∞⟮I, (U i ⊓ U j : Opens M); ℝ⟯)
    (hd : ∀ i j (x : (U i ⊓ U j : Opens M)),
      (DifferentialForm.ofFunctionMap (f i j)).exteriorDerivative x =
        restrictSmoothFormOfLE inf_le_right (a j) x - restrictSmoothFormOfLE inf_le_left (a i) x)
    (hcocycle : ∀ i j k (x : M) (hi : x ∈ U i) (hj : x ∈ U j) (hk : x ∈ U k),
      f i j ⟨x, hi, hj⟩ + f j k ⟨x, hj, hk⟩ = f i k ⟨x, hi, hk⟩) :
    ∃ A : DifferentialForm I M 1, A.exteriorDerivative = b := by
  obtain ⟨ρ, hρ⟩ := SmoothPartitionOfUnity.exists_isSubordinate I isClosed_univ
    (fun i => (U i : Set M)) (fun i => (U i).isOpen) (fun x _ => mem_iUnion.mpr (hcover x))
  let g (i : ι) := DifferentialForm.ofFunctionMap (primitiveCorrection U f ρ hρ i)
  let c (i : ι) := a i + (g i).exteriorDerivative
  have hc (i j : ι) (x : (U i ⊓ U j : Opens M)) :
      c i ⟨x.val, x.property.1⟩ = c j ⟨x.val, x.property.2⟩ := by
    let li : (U i ⊓ U j) ≤ U i := inf_le_left
    let lj : (U i ⊓ U j) ≤ U j := inf_le_right
    have hfg : restrictSmoothFormOfLE li (g i) - restrictSmoothFormOfLE lj (g j) =
        DifferentialForm.ofFunctionMap (f i j) := by
      apply ContMDiffSection.ext
      intro y
      ext v
      simp only [DifferentialForm.sub_apply, restrictSmoothFormOfLE_apply]
      let p : E [⋀^Fin 0]→L[ℝ] ℝ := g i ⟨y.val, y.property.1⟩
      let q : E [⋀^Fin 0]→L[ℝ] ℝ := g j ⟨y.val, y.property.2⟩
      change (p + (-1 : ℝ) • q) v = _
      rw [ContinuousAlternatingMap.add_apply, ContinuousAlternatingMap.smul_apply,
        smul_eq_mul, neg_one_mul]
      change primitiveCorrection U f ρ hρ i ⟨y.val, y.property.1⟩ +
        -primitiveCorrection U f ρ hρ j ⟨y.val, y.property.2⟩ = f i j y
      rw [← sub_eq_add_neg]
      exact primitiveCorrection_sub U f ρ hρ hcocycle i j y
    have hh := congrArg (DifferentialForm.exteriorDerivativeLinearMap
      (IM := I) (M := (U i ⊓ U j : Opens M)) 0) hfg
    rw [map_sub] at hh
    change (restrictSmoothFormOfLE li (g i)).exteriorDerivative -
      (restrictSmoothFormOfLE lj (g j)).exteriorDerivative =
      (DifferentialForm.ofFunctionMap (f i j)).exteriorDerivative at hh
    rw [restrictSmoothFormOfLE_d, restrictSmoothFormOfLE_d] at hh
    ext v
    have he := congrArg (fun A : DifferentialForm I (U i ⊓ U j : Opens M) 1 => A x v) hh
    change (restrictSmoothFormOfLE li (g i).exteriorDerivative -
      restrictSmoothFormOfLE lj (g j).exteriorDerivative) x v =
      (DifferentialForm.ofFunctionMap (f i j)).exteriorDerivative x v at he
    rw [hd] at he
    simp only [DifferentialForm.sub_apply, restrictSmoothFormOfLE_apply] at he
    let p : E [⋀^Fin 1]→L[ℝ] ℝ := (g i).exteriorDerivative ⟨x.val, x.property.1⟩
    let q : E [⋀^Fin 1]→L[ℝ] ℝ := (g j).exteriorDerivative ⟨x.val, x.property.2⟩
    let Aᵢ : E [⋀^Fin 1]→L[ℝ] ℝ := a i ⟨x.val, x.property.1⟩
    let Aⱼ : E [⋀^Fin 1]→L[ℝ] ℝ := a j ⟨x.val, x.property.2⟩
    change (p + (-1 : ℝ) • q) v = (Aⱼ - Aᵢ) v at he
    rw [ContinuousAlternatingMap.add_apply, ContinuousAlternatingMap.smul_apply,
      smul_eq_mul, neg_one_mul, ContinuousAlternatingMap.sub_apply] at he
    change Aᵢ v + p v = Aⱼ v + q v
    linarith
  obtain ⟨A, hA⟩ := exists_smoothForm_of_open_cover U hcover c hc
  refine ⟨A, ?_⟩
  apply ContMDiffSection.ext
  intro x
  obtain ⟨i, hxi⟩ := hcover x
  let y : U i := ⟨x, hxi⟩
  have eA : restrictSmoothForm (U i) A = c i := ContMDiffSection.ext (hA i)
  have h := congrArg DifferentialForm.exteriorDerivative eA
  rw [show (restrictSmoothForm (U i) A).exteriorDerivative =
    restrictSmoothForm (U i) A.exteriorDerivative from
    (DifferentialForm.exteriorDerivative_pullback (Subtype.val : U i → M)
      contMDiff_subtype_val A).symm, show (c i).exteriorDerivative =
    restrictSmoothForm (U i) b by
    dsimp only [c]
    rw [DifferentialForm.exteriorDerivative_add, DifferentialForm.exteriorDerivative_sq,
      hlocal, add_zero]] at h
  have hx := congrArg (fun a : DifferentialForm I (U i) 2 => a y) h
  change restrictSmoothForm (U i) A.exteriorDerivative y = restrictSmoothForm (U i) b y at hx
  rw [restrictSmoothForm_apply, restrictSmoothForm_apply] at hx
  exact hx

/-- Ambient local primitives and differences of functions smooth on their overlaps
supply the smooth transition cocycle. -/
theorem exists_smoothPrimitive_of_ambient_overlap_potentials [FiniteDimensional ℝ E]
    [BoundarylessManifold I M] [T2Space M] [SigmaCompactSpace M]
    (U : ι → Opens M) (hcover : ∀ x, ∃ i, x ∈ U i) (b : DifferentialForm I M 2)
    (a : ι → DifferentialForm I M 1)
    (hlocal : ∀ i x, x ∈ U i → (a i).exteriorDerivative x = b x)
    (f : ι → M → ℝ)
    (hSmooth : ∀ i j, ContMDiffOn I 𝓘(ℝ, ℝ) ∞ (fun x => f i x - f j x)
      ((U i : Set M) ∩ (U j : Set M)))
    (hd : ∀ i j x, x ∈ U i → x ∈ U j → ∀ v : TangentSpace I x,
      mvfderiv I (fun y => f i y - f j y) x v = a j x (fun _ => v) - a i x (fun _ => v)) :
    ∃ A : DifferentialForm I M 1, A.exteriorDerivative = b := by
  let F (i j : ι) : C^∞⟮I, (U i ⊓ U j : Opens M); ℝ⟯ :=
    ⟨fun x => f i x - f j x, fun x => by
      exact contMDiffAt_subtype_iff.mpr
        ((hSmooth i j x x.property).contMDiffAt ((U i ⊓ U j).isOpen.mem_nhds x.property))⟩
  refine exists_smoothPrimitive_of_overlap_cocycle U hcover b
    (fun i => restrictSmoothForm (U i) (a i)) ?_ F ?_ ?_
  · intro i
    rw [show (restrictSmoothForm (U i) (a i)).exteriorDerivative =
        restrictSmoothForm (U i) (a i).exteriorDerivative from
      (DifferentialForm.exteriorDerivative_pullback (Subtype.val : U i → M)
        contMDiff_subtype_val (a i)).symm]
    apply ContMDiffSection.ext
    intro x
    rw [restrictSmoothForm_apply, restrictSmoothForm_apply]
    exact hlocal i x x.property
  · intro i j x
    ext v
    have hv : (fun _ : Fin 1 => v 0) = v := by
      funext k
      rw [Subsingleton.elim k 0]
    rw [← hv]
    have hh := DifferentialForm.exteriorDerivative_ofFunction_apply (F i j)
      (F i j).contMDiff x (v 0)
    change (DifferentialForm.ofFunctionMap (F i j)).exteriorDerivative x (fun _ => v 0) =
      mvfderiv I (F i j) x (v 0) at hh
    rw [hh]
    have hm : mvfderiv I (F i j) x (v 0) =
        mvfderiv I (fun y => f i y - f j y) x.val (v 0) := by
      simp only [mvfderiv_real_eq_mfderiv]
      change NormedSpace.fromTangentSpace (f i x - f j x)
        (mfderiv I 𝓘(ℝ, ℝ) (fun y : (U i ⊓ U j : Opens M) => f i y - f j y) x (v 0)) = _
      rw [mfderiv_restrict_open (fun y => f i y - f j y) _ x]
      rfl
    rw [hm, ContinuousAlternatingMap.sub_apply, restrictSmoothFormOfLE_apply,
      restrictSmoothFormOfLE_apply, restrictSmoothForm_apply, restrictSmoothForm_apply]
    exact hd i j x x.property.1 x.property.2 (v 0)
  · intro i j k x hi hj hk
    change (f i x - f j x) + (f j x - f k x) = f i x - f k x
    ring

end SmoothPoincare.MasterTwo
