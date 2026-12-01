import SmoothPoincare.MasterTwo.CompactDegreeTwoPeriods
import Mathlib.AlgebraicTopology.SimplicialSet.Homology.Nondegenerate
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat

/-! # Local filling by a smooth singular prism

Prepared for Edward B. Baker III with OpenAI Codex assistance, 1 December 2026.
Input `6945e9e` with verified simplex Stokes. Exact serving settings unavailable.
-/

noncomputable section

open AlgebraicTopology CategoryTheory CategoryTheory.Limits Convexity MonoidalCategory Opposite Set
open scoped ContDiff Manifold Simplicial

namespace SmoothPoincare.MasterTwo

universe u v w

variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

/-- The smoothly extendible singular simplices in (M) whose image lies in (A). -/
def smoothSupportedSingularSubcomplex (I : ModelWithCorners ℝ E H) (M : Type u)
    [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] (A : Set M) :
    (TopCat.toSSet.obj (TopCat.of M)).Subcomplex :=
  smoothSingularSubcomplex I M ⊓
    DifferentialGeometry.Topology.SingularPair.singSub (TopCat.of M) A

/-- The real singular chains on the original ambient manifold, using only smooth
simplices with image in the specified set. -/
abbrev smoothSupportedRealSingularChains (I : ModelWithCorners ℝ E H) (M : Type u)
    [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] (A : Set M) :
    ChainComplex (ModuleCat.{u} ℤ) ℕ :=
  (smoothSupportedSingularSubcomplex I M A : SSet.{u}).chainComplex compactPeriodRealCoefficients

/-- Forget the support restriction and keep the same smooth singular generators. -/
abbrev smoothSupportedRealSingularInclusion (I : ModelWithCorners ℝ E H) (M : Type u)
    [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] (A : Set M) :
    smoothSupportedRealSingularChains I M A ⟶ smoothRealSingularChains I M :=
  SSet.chainComplexMap (SSet.Subcomplex.homOfLE (inf_le_left :
    smoothSupportedSingularSubcomplex I M A ≤ smoothSingularSubcomplex I M))
    compactPeriodRealCoefficients

/-- Forgetting support and then smoothness is the original simplicial inclusion. -/
theorem smoothSupportedRealSingularInclusion_comp {A : Set M} :
    smoothSupportedRealSingularInclusion I M A ≫ smoothRealSingularInclusion I M =
      SSet.chainComplexMap (smoothSupportedSingularSubcomplex I M A).ι
        compactPeriodRealCoefficients := by
  let f : (smoothSupportedSingularSubcomplex I M A : SSet.{u}) ⟶
      (smoothSingularSubcomplex I M : SSet.{u}) := SSet.Subcomplex.homOfLE inf_le_left
  change SSet.chainComplexMap f compactPeriodRealCoefficients ≫
    SSet.chainComplexMap (smoothSingularSubcomplex I M).ι compactPeriodRealCoefficients = _
  rw [← Functor.map_comp]
  rfl

/-- A contraction whose smooth extension is defined on a neighborhood of the entire
product of the supported set and closed time interval. -/
structure SmoothLocalContraction (I : ModelWithCorners ℝ E H) (A : Set M) where
  center : M
  center_mem : center ∈ A
  domain : Set (M × ℝ)
  open_domain : IsOpen domain
  product_subset_domain : A ×ˢ Icc 0 1 ⊆ domain
  run : M × ℝ → M
  smooth : ContMDiffOn (I.prod 𝓘(ℝ, ℝ)) I ∞ run domain
  stays : MapsTo run (A ×ˢ Icc 0 1) A
  at_zero : ∀ x ∈ A, run (x, 0) = x
  at_one : ∀ x ∈ A, run (x, 1) = center

private abbrev Supported (I : ModelWithCorners ℝ E H) [IsManifold I ∞ M] (A : Set M) : SSet.{u} :=
  smoothSupportedSingularSubcomplex I M A

private abbrev singularEval {n : SimplexCategoryᵒᵖ}
    (σ : (TopCat.toSSet.obj (TopCat.of M)).obj n) :=
  (TopCat.of M).toSSetObjEquiv n σ

private abbrev prismTimeOrder {n : SimplexCategoryᵒᵖ} (t : (Δ[1] : SSet.{u}).obj n) :
    Fin (n.unop.len + 1) → Fin 2 :=
  fun i => SSet.stdSimplex.objEquiv t i

private def prismTime {n : SimplexCategoryᵒᵖ} (t : (Δ[1] : SSet.{u}).obj n)
    (x : StdSimplex ℝ (Fin (n.unop.len + 1))) : ℝ :=
  (StdSimplex.map (prismTimeOrder t) x).weights 1

private theorem prismTime_mem {n : SimplexCategoryᵒᵖ} (t : (Δ[1] : SSet.{u}).obj n)
    (x : StdSimplex ℝ (Fin (n.unop.len + 1))) : prismTime t x ∈ Icc (0 : ℝ) 1 :=
  ⟨(StdSimplex.map (prismTimeOrder t) x).nonneg 1, (StdSimplex.map (prismTimeOrder t) x).weights_apply_le_one 1⟩

private theorem prismTime_continuous {n : SimplexCategoryᵒᵖ}
    (t : (Δ[1] : SSet.{u}).obj n) : Continuous (prismTime t) :=
  (StdSimplex.continuous_weights_apply ℝ (1 : Fin 2)).comp (StdSimplex.continuous_map ℝ _)

private theorem prismTime_naturality {n m : SimplexCategoryᵒᵖ} (g : n ⟶ m)
    (t : (Δ[1] : SSet.{u}).obj n) (x : StdSimplex ℝ (Fin (m.unop.len + 1))) :
    prismTime ((Δ[1] : SSet.{u}).map g t) x = prismTime t (StdSimplex.map g.unop x) := by
  unfold prismTime
  rw [StdSimplex.map_map]
  rfl

private theorem prismTime_const {n : SimplexCategoryᵒᵖ} (t : (Δ[1] : SSet.{u}).obj n)
    (k : Fin 2) (ht : ∀ i, prismTimeOrder t i = k) (x : StdSimplex ℝ (Fin (n.unop.len + 1))) :
    prismTime t x = (if k = 1 then 1 else 0) := by
  unfold prismTime
  rw [show prismTimeOrder t = fun _ => k from funext ht, StdSimplex.map_const]
  simp [StdSimplex.single, Finsupp.single_apply]

private theorem supportedSimplex_mem {A : Set M} {n : SimplexCategoryᵒᵖ}
    (σ : (Supported I A).obj n) (x : StdSimplex ℝ (Fin (n.unop.len + 1))) :
    singularEval σ.1 x ∈ A :=
  (DifferentialGeometry.Topology.SingularPair.mem_singSub_iff (TopCat.of M) A σ.1).1 σ.2.2
    ⟨x, rfl⟩

private def prismSimplex {A : Set M} (h : SmoothLocalContraction I A) {n : SimplexCategoryᵒᵖ}
    (σ : (Supported I A).obj n) (t : (Δ[1] : SSet.{u}).obj n) : (Supported I A).obj n := by
  let P := fun x => (singularEval σ.1 x, prismTime t x)
  have hP : Continuous P := (singularEval σ.1).continuous.prodMk (prismTime_continuous t)
  have hPA : ∀ x, P x ∈ A ×ˢ Icc 0 1 :=
    fun x => ⟨supportedSimplex_mem σ x, prismTime_mem t x⟩
  let f : C(StdSimplex ℝ (Fin (n.unop.len + 1)), M) :=
    ⟨h.run ∘ P, continuousOn_univ.mp (h.smooth.continuousOn.comp hP.continuousOn
      (fun x _ => h.product_subset_domain (hPA x)))⟩
  let τ := ((TopCat.of M).toSSetObjEquiv n).symm f
  refine ⟨τ, ?_, (DifferentialGeometry.Topology.SingularPair.mem_singSub_iff (TopCat.of M) A τ).2 ?_⟩
  · obtain ⟨V, g, hV, hwV, hg, hmatch⟩ := σ.2.1
    let T := fun z : Fin (n.unop.len + 1) → ℝ => simplexAmbientMap (prismTimeOrder t) z 1
    have hT : ContMDiff 𝓘(ℝ, Fin (n.unop.len + 1) → ℝ) 𝓘(ℝ, ℝ) ∞ T := by
      apply contMDiff_iff_contDiff.mpr
      unfold T simplexAmbientMap
      fun_prop
    let G := fun z => (g z, T z)
    have hG : ContMDiffOn 𝓘(ℝ, Fin (n.unop.len + 1) → ℝ) (I.prod 𝓘(ℝ, ℝ)) ∞ G V :=
      hg.prodMk hT.contMDiffOn
    have heq (x : StdSimplex ℝ (Fin (n.unop.len + 1))) : G x.weights = P x := by
      dsimp [G, P, T, prismTime]
      rw [hmatch x, congrFun (simplexAmbientMap_weights (prismTimeOrder t) x) 1]
    refine ⟨V ∩ G ⁻¹' h.domain, h.run ∘ G,
      hG.continuousOn.isOpen_inter_preimage hV h.open_domain, ?_, ?_, ?_⟩
    · intro x
      refine ⟨hwV x, ?_⟩
      change G x.weights ∈ h.domain
      rw [heq x]
      exact h.product_subset_domain (hPA x)
    · exact h.smooth.comp (hG.mono inter_subset_left) (fun _ hz => hz.2)
    · intro x
      change h.run (G x.weights) = ((TopCat.of M).toSSetObjEquiv n τ) x
      rw [heq x]
      exact (ContinuousMap.congr_fun (((TopCat.of M).toSSetObjEquiv n).apply_symm_apply f) x).symm
  · rintro _ ⟨x, rfl⟩
    change (TopCat.of M).toSSetObjEquiv n (((TopCat.of M).toSSetObjEquiv n).symm f) x ∈ A
    rw [Equiv.apply_symm_apply]
    exact h.stays (hPA x)

private theorem prismSimplex_eval {A : Set M} (h : SmoothLocalContraction I A) {n : SimplexCategoryᵒᵖ}
    (σ : (Supported I A).obj n) (t : (Δ[1] : SSet.{u}).obj n)
    (x : StdSimplex ℝ (Fin (n.unop.len + 1))) :
    singularEval (prismSimplex h σ t).1 x = h.run (singularEval σ.1 x, prismTime t x) := by
  rfl

private def prismMap {A : Set M} (h : SmoothLocalContraction I A) :
    Supported I A ⊗ Δ[1] ⟶ Supported I A where
  app n := ↾fun s => prismSimplex h s.1 s.2
  naturality n m g := by
    apply ConcreteCategory.ext_apply
    intro s
    change (Supported I A).obj n × (Δ[1] : SSet.{u}).obj n at s
    obtain ⟨σ, t⟩ := s
    apply Subtype.ext
    apply ((TopCat.of M).toSSetObjEquiv m).injective
    ext x
    change singularEval (prismSimplex h ((Supported I A).map g σ) ((Δ[1] : SSet.{u}).map g t)).1 x =
      singularEval ((TopCat.toSSet.obj (TopCat.of M)).map g (prismSimplex h σ t).1) x
    rw [prismSimplex_eval, prismTime_naturality]
    let y := StdSimplex.map g.unop x
    exact (congrArg (fun v => h.run (v, prismTime t y))
      (TopCat.toSSetObjEquiv_naturality_apply g.unop σ.1 x)).trans
      ((prismSimplex_eval h σ t y).symm.trans
        (TopCat.toSSetObjEquiv_naturality_apply g.unop (prismSimplex h σ t).1 x).symm)

/-- The contraction point as an actual supported smooth singular vertex. -/
def SmoothLocalContraction.centerSimplex {A : Set M} (h : SmoothLocalContraction I A) :
    (smoothSupportedSingularSubcomplex I M A : SSet.{u}) _⦋0⦌ := by
  let p : (TopCat.toSSet.obj (TopCat.of M)) _⦋0⦌ := TopCat.toSSetObj₀Equiv.symm h.center
  refine ⟨p, ?_, (DifferentialGeometry.Topology.SingularPair.mem_singSub_iff (TopCat.of M) A p).2 ?_⟩
  · exact ⟨univ, fun _ => h.center, isOpen_univ, fun _ => mem_univ _,
      contMDiffOn_const, fun _ => rfl⟩
  · rintro _ ⟨_, rfl⟩
    exact h.center_mem

private theorem constCenter_eval {A : Set M} (h : SmoothLocalContraction I A) {n : SimplexCategoryᵒᵖ}
    (σ : (Supported I A).obj n) (x : StdSimplex ℝ (Fin (n.unop.len + 1))) :
    singularEval ((SSet.const h.centerSimplex).app n σ).1 x = h.center := by
  change singularEval ((TopCat.toSSet.obj (TopCat.of M)).map
    (n.unop.const _ 0).op h.centerSimplex.1) x = h.center
  rw [TopCat.toSSetObjEquiv_naturality_apply]
  rfl

/-- The genuine simplicial cylinder on the support-restricted smooth singular complex. -/
def SmoothLocalContraction.simplicialHomotopy {A : Set M} (h : SmoothLocalContraction I A) :
    SSet.Homotopy (𝟙 (smoothSupportedSingularSubcomplex I M A : SSet.{u}))
      (SSet.const h.centerSimplex) where
  h := prismMap h
  h₀ := by
    apply NatTrans.ext
    funext n
    apply ConcreteCategory.ext_apply
    intro σ
    apply Subtype.ext
    apply ((TopCat.of M).toSSetObjEquiv n).injective
    ext x
    rcases n with ⟨⟨n⟩⟩
    change singularEval (prismSimplex h (SSet.ι₀.app _ σ).1 (SSet.ι₀.app _ σ).2).1 x = singularEval σ.1 x
    have ht : prismTime (SSet.ι₀.app _ σ).2 x = 0 := by
      rw [prismTime_const _ 0 (fun i => SSet.ι₀_app_snd_apply σ i)]
      simp
    rw [prismSimplex_eval]
    exact (congrArg (fun t => h.run (singularEval σ.1 x, t)) ht).trans
      (h.at_zero _ (supportedSimplex_mem σ x))
  h₁ := by
    apply NatTrans.ext
    funext n
    apply ConcreteCategory.ext_apply
    intro σ
    apply Subtype.ext
    apply ((TopCat.of M).toSSetObjEquiv n).injective
    ext x
    rcases n with ⟨⟨n⟩⟩
    change singularEval (prismSimplex h (SSet.ι₁.app _ σ).1 (SSet.ι₁.app _ σ).2).1 x =
      singularEval ((SSet.const h.centerSimplex).app _ σ).1 x
    have ht : prismTime (SSet.ι₁.app _ σ).2 x = 1 := by
      rw [prismTime_const _ 1 (fun i => SSet.ι₁_app_snd_apply σ i)]
      simp
    rw [prismSimplex_eval]
    exact (congrArg (fun t => h.run (singularEval σ.1 x, t)) ht).trans
      ((h.at_one _ (supportedSimplex_mem σ x)).trans (constCenter_eval h σ x).symm)
  rel := by ext _ ⟨⟨_, ⟨⟩⟩, _⟩

/-- Positive-dimensional homology of the actual supported smooth complex vanishes
under a contraction smooth on an open neighborhood of its entire track. -/
theorem SmoothLocalContraction.isZero_homology {A : Set M} (h : SmoothLocalContraction I A)
    (n : ℕ) (hn : n ≠ 0) :
    IsZero ((smoothSupportedRealSingularChains I M A).homology n) := by
  let R : ModuleCat.{u} ℤ := compactPeriodRealCoefficients
  let X := Supported I A
  let f : X ⟶ Δ[0] := SSet.stdSimplex.isTerminalObj₀.from _
  let g : (Δ[0] : SSet.{u}) ⟶ X := SSet.const h.centerSimplex
  have hZ : IsZero ((Δ[0] : SSet.{u}).homology R n) :=
    (Δ[0] : SSet.{u}).isZero_homology_of_hasDimensionLT R n 1 (by omega)
  apply (IsZero.iff_id_eq_zero _).2
  calc
    𝟙 _ = SSet.homologyMap (𝟙 X) R n := (SSet.homologyMap_id X R n).symm
    _ = SSet.homologyMap (SSet.const h.centerSimplex) R n :=
      h.simplicialHomotopy.congr_homologyMap R n
    _ = SSet.homologyMap (f ≫ g) R n := by rw [SSet.comp_const]
    _ = 0 := by
      rw [SSet.homologyMap_comp, hZ.eq_of_tgt (SSet.homologyMap f R n) 0, zero_comp]

/-- A supported smooth two-cycle has a supported smooth three-chain as an actual
boundary, with the original differential and coefficients. -/
theorem exists_smoothSupported_boundary_two {A : Set M} (h : SmoothLocalContraction I A)
    (z : (smoothSupportedRealSingularChains I M A).X 2)
    (hz : (smoothSupportedRealSingularChains I M A).d 2 1 z = 0) :
    ∃ c : (smoothSupportedRealSingularChains I M A).X 3,
      (smoothSupportedRealSingularChains I M A).d 3 2 c = z := by
  let K := smoothSupportedRealSingularChains I M A
  have hK : K.ExactAt 2 := (HomologicalComplex.exactAt_iff_isZero_homology _ _).2
    (h.isZero_homology 2 (by decide))
  have hp : (ComplexShape.down ℕ).prev 2 = 3 :=
    ComplexShape.prev_eq' _ (show (ComplexShape.down ℕ).Rel 3 2 from rfl)
  have hn : (ComplexShape.down ℕ).next 2 = 1 :=
    ComplexShape.next_eq' _ (show (ComplexShape.down ℕ).Rel 2 1 from rfl)
  exact (ShortComplex.moduleCat_exact_iff (K.sc' 3 2 1)).1
    ((K.exactAt_iff' 3 2 1 hp hn).1 hK) z hz

/-- An ambient continuous filling of a supported smooth two-chain supplies the cycle
condition for the supported prism. The replacement has that same ambient boundary. -/
theorem exists_smoothSupported_boundary_two_of_continuous_boundary {A : Set M}
    (h : SmoothLocalContraction I A) (z : (smoothSupportedRealSingularChains I M A).X 2) :
    let C := DifferentialGeometry.Topology.SingularPair.singularChains
      compactPeriodRealCoefficients (TopCat.of M)
    let J := smoothSupportedRealSingularInclusion I M A ≫ smoothRealSingularInclusion I M
    ∀ y : C.X 3, C.d 3 2 y = J.f 2 z →
      ∃ c : (smoothSupportedRealSingularChains I M A).X 3,
        (smoothSupportedRealSingularChains I M A).d 3 2 c = z ∧
          C.d 3 2 (J.f 3 c) = C.d 3 2 y := by
  intro C J y hy
  let K := smoothSupportedRealSingularChains I M A
  have hinj : Function.Injective (J.f 1) := by
    apply (ModuleCat.mono_iff_injective _).mp
    dsimp only [J]
    rw [smoothSupportedRealSingularInclusion_comp]
    change Mono ((sigmaConst.obj compactPeriodRealCoefficients).map
      ((smoothSupportedSingularSubcomplex I M A).ι.app (op ⦋1⦌)))
    infer_instance
  have hz : K.d 2 1 z = 0 := by
    apply hinj
    have hcomm : C.d 2 1 (J.f 2 z) = J.f 1 (K.d 2 1 z) := by
      simpa only [ModuleCat.comp_apply] using ConcreteCategory.congr_hom (J.comm 2 1) z
    rw [← hcomm, ← hy, map_zero]
    change (C.d 3 2 ≫ C.d 2 1) y = 0
    simp
  obtain ⟨c, hc⟩ := exists_smoothSupported_boundary_two h z hz
  refine ⟨c, hc, ?_⟩
  simpa only [ModuleCat.comp_apply, hc, ← hy] using ConcreteCategory.congr_hom (J.comm 3 2) c

/-- Straight-line contraction in smooth convex coordinates on the supported set.
The two coordinate maps are smooth on open neighborhoods of the set and its image. -/
def SmoothLocalContraction.ofConvexCoordinates {A U : Set M} {V : Set E}
    (coord : M → E) (inv : E → M) (p : M) (hp : p ∈ A)
    (hU : IsOpen U) (hV : IsOpen V) (hAU : A ⊆ U) (hAV : coord '' A ⊆ V)
    (hto : ContMDiffOn I 𝓘(ℝ, E) ∞ coord U) (hfrom : ContMDiffOn 𝓘(ℝ, E) I ∞ inv V)
    (hleft : ∀ x ∈ A, inv (coord x) = x) (hA : Convex ℝ (coord '' A)) :
    SmoothLocalContraction I A := by
  let blend (z : E × ℝ) := (1 - z.2) • z.1 + z.2 • coord p
  have hb : ContMDiff 𝓘(ℝ, E × ℝ) 𝓘(ℝ, E) ∞ blend := by
    apply contMDiff_iff_contDiff.mpr
    unfold blend
    fun_prop
  let q := fun z : M × ℝ => (coord z.1, z.2)
  have hq : ContMDiffOn (I.prod 𝓘(ℝ, ℝ)) 𝓘(ℝ, E × ℝ) ∞ q (U ×ˢ univ) :=
    (hto.comp contMDiffOn_fst (fun _ h => h.1)).prodMk_space contMDiffOn_snd
  let path := blend ∘ q
  have hpath : ContMDiffOn (I.prod 𝓘(ℝ, ℝ)) 𝓘(ℝ, E) ∞ path (U ×ˢ univ) :=
    hb.comp_contMDiffOn hq
  have hpathA : MapsTo path (A ×ˢ Icc 0 1) (coord '' A) := by
    intro z hz
    exact hA (mem_image_of_mem coord hz.1) (mem_image_of_mem coord hp)
      (sub_nonneg.mpr hz.2.2) hz.2.1 (sub_add_cancel 1 z.2)
  refine {
    center := p
    center_mem := hp
    domain := (U ×ˢ univ) ∩ path ⁻¹' V
    open_domain := hpath.continuousOn.isOpen_inter_preimage (hU.prod isOpen_univ) hV
    product_subset_domain := fun z hz => ⟨⟨hAU hz.1, mem_univ _⟩, hAV (hpathA hz)⟩
    run := inv ∘ path
    smooth := hfrom.comp (hpath.mono inter_subset_left) (fun _ hz => hz.2)
    stays := ?_
    at_zero := ?_
    at_one := ?_ }
  · intro z hz
    obtain ⟨x, hxa, hxz⟩ := hpathA hz
    change inv (path z) ∈ A
    rw [← hxz, hleft x hxa]
    exact hxa
  · intro x hx
    simpa [path, blend, q, Function.comp_def] using hleft x hx
  · intro x _
    simpa [path, blend, q, Function.comp_def] using hleft p hp

/-- Any convex subset of a real normed vector space contracts smoothly inside the same
ambient vector space. The subset can be open, closed, or neither. -/
def SmoothLocalContraction.ofConvex (A : Set E) (p : E) (hp : p ∈ A) (hA : Convex ℝ A) :
    SmoothLocalContraction 𝓘(ℝ, E) A :=
  SmoothLocalContraction.ofConvexCoordinates id id p hp isOpen_univ isOpen_univ
    (subset_univ _) (subset_univ _) contMDiff_id.contMDiffOn contMDiff_id.contMDiffOn
    (fun _ _ => rfl) (by simpa using hA)

end SmoothPoincare.MasterTwo
