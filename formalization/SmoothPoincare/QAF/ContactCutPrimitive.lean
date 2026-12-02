import SmoothPoincare.QAF.SecondPunctureRecognition
import SmoothPoincare.QAF.CollarPasting
import SmoothPoincare.QAF.CollarGauge

/-! # Primitive matching on the specified contact cut

For Edward B. Baker III, 2 December 2026, with OpenAI Codex assistance.
M2F-02-E13, checkout `44c03691`. Actual serving model and effort unavailable.
The input is the positive cap after geometric collar transport on the given
closed domain. The real gauge and the retained open cover are constructed.
-/

noncomputable section

open DifferentialGeometry Filter Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

set_option backward.isDefEq.respectTransparency false

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M} {T : MarkedEnd I p}

/-- Positive curvature in the given orientation, with no choice of end row. -/
def PositivePrimitive (T : MarkedEnd I p) {U : Opens M} (E : DifferentialForm I U 1) : Prop :=
  ∀ x : U, ∀ v : Fin 4 → TangentSpace I x.val, 0 < T.volume x.val v →
    0 < (E.exteriorDerivative.wedge E.exteriorDerivative) x v

omit [T2Space M] in
theorem PositivePrimitive.of_curvature_eq {U : Opens M} {A B : DifferentialForm I U 1}
    (hA : PositivePrimitive T A) (hcurv : B.exteriorDerivative = A.exteriorDerivative) :
    PositivePrimitive T B := by
  unfold PositivePrimitive at hA ⊢
  rwa [hcurv]

/-- The post-Moser cap and the curvature identity on the actual ambient collar of `D`. -/
structure ContactCutMoserCap (T : MarkedEnd I p) (D : Set M)
    (E : DifferentialForm I (twicePunctured p q) 1) where
  cap : Opens M
  cap_in : cap ≤ poleOpen p
  contains_cut : D ⊆ (cap : Set M)
  collar : Opens M
  collar_in_cap : collar ≤ cap
  collar_in_exterior : collar ≤ twicePunctured p q
  contains_frontier : frontier D ⊆ (collar : Set M)
  collar_simplyConnected : SimplyConnectedSpace collar
  primitive : DifferentialForm I cap 1
  positive : PositivePrimitive T primitive
  curvature_eq : restrictSmoothFormOfLE collar_in_cap primitive.exteriorDerivative =
    restrictSmoothFormOfLE collar_in_exterior E.exteriorDerivative

omit [T2Space M] [IsManifold I ∞ M] [I.Boundaryless] in
/-- The topology input can use the image of any parametrized open round collar. -/
theorem contactCutCollar_simplyConnected {N : Opens M} {s a : ℝ} (ha : 0 < a) (has : a < s)
    (φ : N ≃ₜ collarOpen s a) : SimplyConnectedSpace N := by
  let := collarOpen_simplyConnected ha has
  exact φ.toHomotopyEquiv.simplyConnectedSpace

omit [T2Space M] [IsManifold I ∞ M] [I.Boundaryless] in
/-- An open neighborhood of the specified frontier contains a smaller two-sided
collar in any given collar coordinates centered on that frontier. -/
theorem exists_contactCutSubcollar {D : Set M} {N G : Opens M} {s a : ℝ}
    (ha : 0 < a) (has : a < s) (φ : N ≃ₜ collarOpen s a)
    (hcenter : ∀ x : N, ‖(φ x).val‖ = s → x.val ∈ frontier D)
    (hG : frontier D ⊆ (G : Set M)) :
    ∃ b, 0 < b ∧ b < a ∧ ∀ x : N, (φ x).val ∈ collarOpen s b → x.val ∈ G := by
  let U : Set N := Subtype.val ⁻¹' (G : Set M)
  let V : Set PoleModel := Subtype.val '' (φ '' U)
  have hV : IsOpen V := (collarOpen s a).isOpen.isOpenMap_subtype_val _
    (φ.isOpenMap _ (G.isOpen.preimage continuous_subtype_val))
  have hsphere : sphere (0 : PoleModel) s ⊆ V := by
    intro y hy
    have hn := mem_sphere_zero_iff_norm.mp hy
    let z : collarOpen s a := ⟨y, ⟨by linarith, by linarith⟩⟩
    have he : φ (φ.symm z) = z := φ.apply_symm_apply z
    refine ⟨z, ⟨φ.symm z, hG (hcenter _ ?_), he⟩, rfl⟩
    rw [he]
    exact hn
  obtain ⟨δ, hδ, hthick⟩ := IsCompact.exists_thickening_subset_open
    (isCompact_sphere (0 : PoleModel) s) hV hsphere
  obtain ⟨b, hb, hmin⟩ := exists_between (lt_min ha hδ)
  have hba := hmin.trans_le (min_le_left a δ)
  refine ⟨b, hb, hba, fun x hx => ?_⟩
  let z := (φ x).val
  have hlo : s - b < ‖z‖ := hx.1
  have hhi : ‖z‖ < s + b := hx.2
  have hn : 0 < ‖z‖ := by linarith
  let y := (s / ‖z‖) • z
  have hy : y ∈ sphere (0 : PoleModel) s := by
    have hs := ha.trans has
    rw [mem_sphere_zero_iff_norm, norm_smul, Real.norm_of_nonneg (div_nonneg hs.le hn.le),
      div_mul_cancel₀ _ hn.ne']
  have hdist : dist z y = |‖z‖ - s| := by
    calc
      dist z y = |1 - s / ‖z‖| * ‖z‖ := by
        rw [dist_eq_norm, show z - y = (1 - s / ‖z‖) • z from
          ((sub_smul 1 (s / ‖z‖) z).trans (by rw [one_smul])).symm,
          norm_smul, Real.norm_eq_abs]
      _ = |(1 - s / ‖z‖) * ‖z‖| := by rw [abs_mul, abs_of_pos hn]
      _ = |‖z‖ - s| := by rw [sub_mul, one_mul, div_mul_cancel₀ _ hn.ne']
  have hdist_b : dist z y < b := by
    rw [hdist, abs_lt]
    constructor <;> linarith
  have hzV : z ∈ V := hthick (mem_thickening_iff.mpr
    ⟨y, hy, hdist_b.trans_le (hmin.le.trans (min_le_right a δ))⟩)
  obtain ⟨w, ⟨u, hu, rfl⟩, hw⟩ := hzV
  have hux : u = x := φ.injective (Subtype.ext hw)
  exact hux ▸ hu

namespace ContactCutMoserCap

variable {D : Set M} {E : DifferentialForm I (twicePunctured p q) 1}

/-- The scalar potential uses the full curvature identity on the collar. -/
theorem exists_collarPotential (C : ContactCutMoserCap T D E) :
    ∃ f : C^∞⟮I, C.collar; ℝ⟯, SecondPuncture.dGauge f =
      restrictSmoothFormOfLE C.collar_in_exterior E -
        restrictSmoothFormOfLE C.collar_in_cap C.primitive := by
  let := C.collar_simplyConnected
  apply exists_function_primitive_of_simplyConnected
  change DifferentialForm.exteriorDerivativeLinearMap 1 (_ - _) = 0
  rw [map_sub]
  change (restrictSmoothFormOfLE C.collar_in_exterior E).exteriorDerivative -
    (restrictSmoothFormOfLE C.collar_in_cap C.primitive).exteriorDerivative = 0
  rw [curvature_restrict, curvature_restrict, C.curvature_eq, sub_self]

omit [T2Space M] [I.Boundaryless] in
private def restrictFunction {U V : Opens M} (h : V ≤ U) (f : C^∞⟮I, U; ℝ⟯) :
    C^∞⟮I, V; ℝ⟯ :=
  ⟨f ∘ Opens.inclusion h, f.contMDiff.comp (contMDiff_inclusion h)⟩

omit [T2Space M] in
private theorem restrictGauge {U V : Opens M} (h : V ≤ U) (f : C^∞⟮I, U; ℝ⟯) :
    restrictSmoothFormOfLE h (SecondPuncture.dGauge f) =
      SecondPuncture.dGauge (restrictFunction h f) := by
  rw [restrictSmoothFormOfLE, SecondPuncture.dGauge, SecondPuncture.dGauge,
    DifferentialForm.exteriorDerivative_pullback]
  congr 1

omit [T2Space M] [I.Boundaryless] in
private theorem restrictAdd {U V : Opens M} (h : V ≤ U) (A B : DifferentialForm I U 1) :
    restrictSmoothFormOfLE h (A + B) = restrictSmoothFormOfLE h A + restrictSmoothFormOfLE h B :=
  map_add (DifferentialForm.pullbackLinearMap (Opens.inclusion h) (contMDiff_inclusion h) 1) A B

omit [T2Space M] [I.Boundaryless] in
private theorem restrictTrans {U V W : Opens M} (hv : V ≤ U) (hw : W ≤ V)
    (A : DifferentialForm I U 1) :
    restrictSmoothFormOfLE (hw.trans hv) A =
      restrictSmoothFormOfLE hw (restrictSmoothFormOfLE hv A) := by
  apply ContMDiffSection.ext
  intro x
  simp only [restrictSmoothFormOfLE_apply]

/-- Cut off the collar potential inside the cap. The resulting correction preserves
the cap curvature and gives exact one-form agreement near the entire frontier. -/
theorem exists_supportedCapGauge [CompactSpace M] (C : ContactCutMoserCap T D E) :
    ∃ (G : Opens M) (hGC : G ≤ C.collar) (g : C^∞⟮I, C.cap; ℝ⟯),
      frontier D ⊆ (G : Set M) ∧
      tsupport (g : C.cap → ℝ) ⊆ Subtype.val ⁻¹' (C.collar : Set M) ∧
      (C.primitive + SecondPuncture.dGauge g).exteriorDerivative =
        C.primitive.exteriorDerivative ∧
      restrictSmoothFormOfLE (hGC.trans C.collar_in_cap)
          (C.primitive + SecondPuncture.dGauge g) =
        restrictSmoothFormOfLE (hGC.trans C.collar_in_exterior) E := by
  classical
  obtain ⟨f, hf⟩ := C.exists_collarPotential
  obtain ⟨χ, hzero, hone, _⟩ := exists_contMDiffMap_zero_one_nhds_of_isClosed I
    C.collar.isOpen.isClosed_compl isClosed_frontier
    (disjoint_left.mpr fun x hx hDx => hx (C.contains_frontier hDx)) (n := ⊤)
  obtain ⟨O, hO, hout, hχ₀⟩ := eventually_nhdsSet_iff_exists.mp hzero
  obtain ⟨P, hP, hfrontier, hχ₁⟩ := eventually_nhdsSet_iff_exists.mp hone
  let G : Opens M := ⟨P, hP⟩ ⊓ C.collar
  let hGC : G ≤ C.collar := inf_le_right
  let F (x : M) : ℝ := if hx : x ∈ C.collar then χ x * f ⟨x, hx⟩ else 0
  have hF₀ (x : M) (hx : x ∈ O) : F x = 0 := by
    simp only [F]
    split
    · rw [hχ₀ x hx, zero_mul]
    · rfl
  have hF : ContMDiff I 𝓘(ℝ, ℝ) ∞ F := by
    intro x
    by_cases hx : x ∈ C.collar
    · let y : C.collar := ⟨x, hx⟩
      apply (contMDiffAt_subtype_iff (x := y)).mp
      have hEq : (fun z : C.collar => F z.val) = fun z : C.collar => χ z.val * f z := by
        funext z
        exact dite_eq_left z.property
      rw [hEq]
      exact ((χ.contMDiff.comp contMDiff_subtype_val).contMDiffAt (x := y)).mul
        (f.contMDiff.contMDiffAt (x := y))
    · apply (contMDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
      filter_upwards [hO.mem_nhds (hout hx)] with z hz
      exact hF₀ z hz
  let g : C^∞⟮I, C.cap; ℝ⟯ := ⟨F ∘ Subtype.val, hF.comp contMDiff_subtype_val⟩
  have hEq : restrictFunction (hGC.trans C.collar_in_cap) g = restrictFunction hGC f := by
    apply ContMDiffMap.ext
    intro x
    change F x.val = f ⟨x.val, hGC x.property⟩
    rw [show F x.val = χ x.val * f ⟨x.val, hGC x.property⟩ from
      dite_eq_left (hGC x.property), hχ₁ x.val x.property.1, one_mul]
  refine ⟨G, hGC, g, fun x hx => ⟨hfrontier hx, C.contains_frontier hx⟩, ?_, ?_, ?_⟩
  · have hc : IsClosed (Subtype.val ⁻¹' Oᶜ : Set C.cap) :=
      hO.isClosed_compl.preimage continuous_subtype_val
    have hs : Function.support (g : C.cap → ℝ) ⊆ Subtype.val ⁻¹' Oᶜ :=
      fun x hx hxo => hx (hF₀ x.val hxo)
    apply (closure_minimal hs hc).trans
    intro x hx
    by_contra hxc
    exact hx (hout hxc)
  · rw [DifferentialForm.exteriorDerivative_add, SecondPuncture.dGauge,
      DifferentialForm.exteriorDerivative_sq, add_zero]
  · rw [restrictAdd, restrictGauge, hEq, ← restrictGauge, hf,
      restrictTrans C.collar_in_cap hGC, restrictTrans C.collar_in_exterior hGC, ← restrictAdd]
    congr 1
    abel

end ContactCutMoserCap

/-- Paste the gauge-corrected cap and the specified normalized exterior on the
original puncture. The retained open includes both the full exterior and an open
neighborhood of the frontier of the very same closed cut. -/
theorem existsRelativeFilling_of_contactCutMoserCap [CompactSpace M]
    (E : DifferentialForm I (twicePunctured p q) 1) (hE : PositivePrimitive T E)
    (D : Set M) (hD : IsClosed D) (hq : q ∈ interior D)
    (C : ContactCutMoserCap T D E) :
    ∃ (B : DifferentialForm I (poleOpen p) 1) (G : Opens M) (hGC : G ≤ C.collar),
      PositivePrimitive T B ∧
      frontier D ⊆ (G : Set M) ∧
      restrictSmoothFormOfLE (show SecondPuncture.exterior p D hD ≤ poleOpen p from inf_le_left)
          B = restrictSmoothFormOfLE (SecondPuncture.exterior_le_twice hD hq) E ∧
      restrictSmoothFormOfLE ((hGC.trans C.collar_in_exterior).trans inf_le_left) B =
        restrictSmoothFormOfLE (hGC.trans C.collar_in_exterior) E := by
  obtain ⟨G, hGC, g, hfrontier, _, hcurv, hmatch⟩ := C.exists_supportedCapGauge
  let W := SecondPuncture.exterior p D hD
  let hWV : W ≤ twicePunctured p q := SecondPuncture.exterior_le_twice hD hq
  let hGV := hGC.trans C.collar_in_exterior
  let Icut : Opens M := ⟨interior D, isOpen_interior⟩
  let U := Icut ⊔ G
  let R := W ⊔ G
  let hUC : U ≤ C.cap := sup_le (fun _ hx => C.contains_cut (interior_subset hx))
    (hGC.trans C.collar_in_cap)
  let hRV : R ≤ twicePunctured p q := sup_le hWV hGV
  let A := C.primitive + SecondPuncture.dGauge g
  have hcover (x : poleOpen p) : x.val ∈ U ∨ x.val ∈ R := by
    by_cases hx : x.val ∈ D
    · by_cases hi : x.val ∈ interior D
      · exact Or.inl (Or.inl hi)
      · exact Or.inr (Or.inr (hfrontier ⟨subset_closure hx, hi⟩))
    · exact Or.inr (Or.inl ⟨x.property, hx⟩)
  have hoverlap (x : M) (hu : x ∈ U) (hr : x ∈ R) : x ∈ G := by
    rcases hu with hi | hg
    · rcases hr with hw | hg
      · exact (hw.2 (interior_subset hi)).elim
      · exact hg
    · exact hg
  let patch : Bool → Opens M := fun i => bif i then U else R
  let inc (i : Bool) : patch i ≤ poleOpen p := by
    cases i
    exact hRV.trans inf_le_left
    exact hUC.trans C.cap_in
  let localForm : (i : Bool) → DifferentialForm I (patch i) 1
    | true => restrictSmoothFormOfLE hUC A
    | false => restrictSmoothFormOfLE hRV E
  have hagree (x : M) (hu : x ∈ U) (hr : x ∈ R) :
      localForm true ⟨x, hu⟩ = localForm false ⟨x, hr⟩ := by
    have he := DFunLike.congr_fun hmatch (⟨x, hoverlap x hu hr⟩ : G)
    change restrictSmoothFormOfLE hUC A ⟨x, hu⟩ = restrictSmoothFormOfLE hRV E ⟨x, hr⟩
    simp only [restrictSmoothFormOfLE_apply] at he ⊢
    exact he
  obtain ⟨B, hB⟩ := glueOnOpen patch inc (fun x => (hcover x).elim
    (fun h => ⟨true, h⟩) (fun h => ⟨false, h⟩)) localForm (by
    intro i j x hi hj
    cases i <;> cases j
    · rfl
    · exact (hagree x hj hi).symm
    · exact hagree x hi hj
    · rfl)
  have hBR : restrictSmoothFormOfLE (hRV.trans inf_le_left) B =
      restrictSmoothFormOfLE hRV E := hB false
  have hBU : restrictSmoothFormOfLE (hUC.trans C.cap_in) B =
      restrictSmoothFormOfLE hUC A := hB true
  have hD_R := congrArg DifferentialForm.exteriorDerivative hBR
  have hD_U := congrArg DifferentialForm.exteriorDerivative hBU
  rw [curvature_restrict, curvature_restrict] at hD_R hD_U
  rw [hcurv] at hD_U
  refine ⟨B, G, hGC, ?_, hfrontier, ?_, ?_⟩
  · intro x v hv
    change 0 < ContinuousAlternatingMap.wedgeProduct (B.exteriorDerivative x)
      (B.exteriorDerivative x) (ContinuousLinearMap.mul ℝ ℝ) v
    rcases hcover x with hu | hr
    · have h := DFunLike.congr_fun hD_U (⟨x.val, hu⟩ : U)
      simp only [restrictSmoothFormOfLE_apply] at h
      change B.exteriorDerivative x = C.primitive.exteriorDerivative _ at h
      rw [h]
      exact C.positive _ v hv
    · have h := DFunLike.congr_fun hD_R (⟨x.val, hr⟩ : R)
      simp only [restrictSmoothFormOfLE_apply] at h
      change B.exteriorDerivative x = E.exteriorDerivative _ at h
      rw [h]
      exact hE _ v hv
  · rw [ContactCutMoserCap.restrictTrans (hRV.trans inf_le_left) (show W ≤ R from le_sup_left),
      hBR, ← ContactCutMoserCap.restrictTrans hRV (show W ≤ R from le_sup_left)]
  · rw [ContactCutMoserCap.restrictTrans (hRV.trans inf_le_left) (show G ≤ R from le_sup_right),
      hBR, ← ContactCutMoserCap.restrictTrans hRV (show G ≤ R from le_sup_right)]

/-- Restoring the original end gauge recovers the specified primitive on
any retained open, including the open neighborhood of the cut frontier. -/
theorem restoreNormalizedRestriction {U : Opens M} (hUV : U ≤ twicePunctured p q)
    (A : DifferentialForm I (twicePunctured p q) 1) (g : C^∞⟮I, poleOpen p; ℝ⟯)
    (B : DifferentialForm I (poleOpen p) 1)
    (hB : restrictSmoothFormOfLE (hUV.trans inf_le_left) B =
      restrictSmoothFormOfLE hUV (SecondPuncture.normalized A g)) :
    restrictSmoothFormOfLE (hUV.trans inf_le_left) (B + SecondPuncture.dGauge g) =
      restrictSmoothFormOfLE hUV A := by
  rw [ContactCutMoserCap.restrictAdd, hB,
    ContactCutMoserCap.restrictTrans (show twicePunctured p q ≤ poleOpen p from inf_le_left) hUV,
    ← ContactCutMoserCap.restrictAdd, SecondPuncture.normalized, sub_add_cancel]

end SmoothPoincare.QAF
