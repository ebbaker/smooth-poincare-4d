import SmoothPoincare.QAF.OrdinaryContactCut
import DifferentialGeometry.Topology.Homology.Punctures.DiskComplement
import Mathlib.AlgebraicTopology.SingularHomology.HomologyZero
import DifferentialGeometry.Topology.Homology.UniversalCoefficientsOne

/-! # Integral homology of the ordinary contact cut

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
Bounded QAF-F-E06 / M2F-02-E13 packet, QAF §8.3, checkout `da84286b`.
DifferentialGeometry `788efe97`, mathlib `c55e6e78`, Lean v4.35.0-rc3.
Actual serving model and effort are unavailable.

The proof applies singular excision and the long exact sequence to the two
original disjoint chart balls. The comparison uses both boundary inclusions
into the fixed region, with integral coefficients in every degree.
-/

noncomputable section

open CategoryTheory Limits HomologicalComplex DifferentialGeometry.Topology Metric Set TopologicalSpace
open DifferentialGeometry.Topology.SingularPair SmoothPoincare.MasterTwo
open scoped ContinuousMap ContDiff Manifold

namespace SmoothPoincare.QAF

universe u

private def centeredDisk {M : Type u} [TopologicalSpace M]
    (φ : OpenPartialHomeomorph M PoleModel) (r : ℝ) (v : Disk 4) : M :=
  φ.symm (0 + r • (v : PoleModel))

private theorem centeredDisk_images {M : Type u} [TopologicalSpace M]
    (φ : OpenPartialHomeomorph M PoleModel) {r : ℝ} (hr : 0 < r)
    (hb : closedBall 0 r ⊆ φ.target) :
    range (centeredDisk φ r) = φ.symm '' closedBall 0 r ∧
      centeredDisk φ r '' diskInterior 4 = φ.symm '' ball 0 r ∧
      centeredDisk φ r '' diskSphere 4 = φ.symm '' sphere 0 r := by
  have he (v : Disk 4) : centeredDisk φ r v = φ.symm (0 + r • (v : PoleModel)) := rfl
  refine ⟨?_, ?_, ?_⟩
  · ext x
    rw [mem_range_chartDisk_iff hr hb he, φ.symm_image_eq_source_inter_preimage hb]
    simp
  · ext x
    rw [mem_image_diskInterior_iff hr hb he,
      φ.symm_image_eq_source_inter_preimage (ball_subset_closedBall.trans hb)]
    simp
  · ext x
    rw [mem_image_diskSphere_iff hr hb he,
      φ.symm_image_eq_source_inter_preimage (sphere_subset_closedBall.trans hb)]
    simp

private theorem interior_frontier_chart_closedBall
    {M : Type u} [TopologicalSpace M] [T2Space M]
    (φ : OpenPartialHomeomorph M PoleModel) {r : ℝ} (hr : 0 < r)
    (hb : closedBall 0 r ⊆ φ.target) :
    interior (φ.symm '' closedBall 0 r) = φ.symm '' ball 0 r ∧
      frontier (φ.symm '' closedBall 0 r) = φ.symm '' sphere 0 r := by
  let B := φ.symm '' closedBall 0 r
  have ht : B ⊆ φ.source := by
    rintro _ ⟨z, hz, rfl⟩
    exact φ.map_target (hb hz)
  have hc : IsClosed B :=
    ((isCompact_closedBall 0 r).image_of_continuousOn (φ.continuousOn_symm.mono hb)).isClosed
  have hi : φ.symm.IsImage (closedBall 0 r) B := by
    apply OpenPartialHomeomorph.IsImage.of_image_eq
    rw [OpenPartialHomeomorph.symm_source, OpenPartialHomeomorph.symm_target,
      inter_eq_right.mpr hb, inter_eq_right.mpr ht]
  constructor
  · have h := hi.interior.image_eq
    rw [interior_closedBall _ hr.ne', OpenPartialHomeomorph.symm_source,
      OpenPartialHomeomorph.symm_target, inter_eq_right.mpr (ball_subset_closedBall.trans hb),
      inter_eq_right.mpr (interior_subset.trans ht)] at h
    exact h.symm
  · have h := hi.frontier.image_eq
    rw [frontier_closedBall _ hr.ne', OpenPartialHomeomorph.symm_source,
      OpenPartialHomeomorph.symm_target, inter_eq_right.mpr (sphere_subset_closedBall.trans hb),
      inter_eq_right.mpr (hc.frontier_subset.trans ht)] at h
    exact h.symm

private theorem isIso_inclOfLE_of_relHomologyVanishes
    {M : Type u} [TopologicalSpace M] {A B : Set M} (hAB : A ⊆ B)
    (h : relHomologyVanishes B (Subtype.val ⁻¹' A)) (k : ℕ) :
    IsIso (singularHomologyMap integerCoefficients (inclOfLE (X := TopCat.of M) hAB) k) := by
  let R := integerCoefficients.{u}
  let X := TopCat.of B
  let A' : Set X := Subtype.val ⁻¹' A
  let e := (homeomorphPreimageVal hAB).symm
  have hmono : Mono (inclMap R X A' k) :=
    (les_exact₁ R X A' k).mono_g_iff.2 ((h (k + 1)).eq_zero_of_src _)
  have hepi : Epi (inclMap R X A' k) :=
    (les_exact₂ R X A' k).epi_f_iff.2 ((h k).eq_zero_of_tgt _)
  let : IsIso (inclMap R X A' k) := isIso_of_mono_of_epi _
  have heq : inclOfLE (X := TopCat.of M) hAB =
      TopCat.ofHom e.toHomotopyEquiv.toFun ≫ incl X A' := by
    ext x
    rfl
  let := isIso_singularHomologyMap_of_homotopyEquiv R e.toHomotopyEquiv k
  rw [heq, singularHomologyMap_comp, ← inclMap_eq_singularHomologyMap]
  infer_instance

private theorem isZero_modularHomology_succ (X : TopCat.{u}) (d : ℕ) [NeZero d]
    (n : ℕ) (hₙ : IsZero (singularHomology integerCoefficients X n))
    (hnext : IsZero (singularHomology integerCoefficients X (n + 1))) :
    IsZero (singularHomology (modularCoefficients d) X (n + 1)) :=
  (bockstein_exact₃ d X n).isZero_X₂ (hnext.eq_zero_of_src _) (hₙ.eq_zero_of_tgt _)

private def modularHomologyFourIso (X : TopCat.{u}) (d : ℕ) [NeZero d]
    (h₃ : IsZero (singularHomology integerCoefficients X 3))
    (h₄ : singularHomology integerCoefficients X 4 ≅ integerCoefficients) :
    singularHomology (modularCoefficients d) X 4 ≅ modularCoefficients d := by
  let S := ShortComplex.mk (homologyMap (bocksteinSC d X).f 4)
    (homologyMap (bocksteinSC d X).g 4)
    (by rw [← homologyMap_comp, (bocksteinSC d X).zero, homologyMap_zero])
  have hS : S.Exact := bockstein_exact₂ d X 4
  have : Epi S.g :=
    (bockstein_exact₃ d X 3).epi_f_iff.2 (h₃.eq_zero_of_tgt _)
  have := (coefSC_shortExact.{u} d).epi_g
  let toCokernel := IsColimit.coconePointUniqueUpToIso hS.gIsCokernel (cokernelIsCokernel S.f)
  let fromCokernel := IsColimit.coconePointUniqueUpToIso (cokernelIsCokernel (mulD.{u} d))
    (coefSC_shortExact.{u} d).exact.gIsCokernel
  refine toCokernel ≪≫ (cokernel.mapIso S.f (mulD d) h₄ h₄ ?_) ≪≫ fromCokernel
  change homologyMap (bocksteinSC d X).f 4 ≫ h₄.hom = h₄.hom ≫ mulD d
  calc
    _ = ((d : ℤ) • 𝟙 (singularHomology integerCoefficients X 4)) ≫ h₄.hom :=
      congrArg (· ≫ h₄.hom) (homologyMap_bockstein_f d X 4)
    _ = (d : ℤ) • h₄.hom := by rw [Preadditive.zsmul_comp, Category.id_comp]
    _ = _ := by rw [mulD_eq, Preadditive.comp_zsmul, Category.comp_id]

/-- A closed connected topological four-manifold with integral sphere homology has an
acyclic puncture. The top localization is injective by local homology. Any index in
its image is ruled out by reduction modulo that index and the Bockstein sequence. -/
private theorem acyclic_puncture_of_integralHomologySphere {M : Type u}
    [TopologicalSpace M] [T2Space M] [CompactSpace M] [ChartedSpace PoleModel M]
    [PathConnectedSpace M]
    (hvanish : ∀ k, k ≠ 0 → k ≠ 4 →
      IsZero (singularHomology integerCoefficients (TopCat.of M) k))
    (h₄ : singularHomology integerCoefficients (TopCat.of M) 4 ≅ integerCoefficients)
    (c : M) : acyclic integerCoefficients (TopCat.of ({c}ᶜ : Set M)) := by
  let X := TopCat.of M
  let P : Set X := {c}ᶜ
  let R := integerCoefficients.{u}
  have hrel (k : ℕ) (hk : k ≠ 4) : IsZero (relativeHomology R X P k) :=
    isZero_relativeHomology_compl_singleton_manifold R (by decide : 1 ≤ 4) c hk
  let φ := relπ R X P 4
  have hmono : Mono φ := mono_relπ_compl_singleton R (by decide : 1 ≤ 4) c
  let iR := relativeHomologyManifoldPointIso R (by decide : 1 ≤ 4) c
  let g₀ := h₄.inv (ULift.up 1)
  let r₀ := iR.inv (ULift.up 1)
  let a : ℤ := (iR.hom (φ g₀)).down
  have ha : φ g₀ = a • r₀ := by
    rw [← map_zsmul, ← integerCoefficients_eq_zsmul_one, Iso.hom_inv_id_apply]
  have ha₀ : a ≠ 0 := by
    intro hz
    apply iso_integerCoefficients_inv_one_ne_zero h₄
    apply (ModuleCat.mono_iff_injective φ).mp hmono
    rw [show h₄.inv (ULift.up 1) = g₀ from rfl, ha, hz, zero_smul, map_zero]
  let d := a.natAbs
  have : NeZero d := ⟨Int.natAbs_ne_zero.2 ha₀⟩
  have hkill (g : singularHomology R (TopCat.of P) 3) : (d : ℤ) • g = 0 := by
    have hz : inclMap R X P 3 g = 0 := by
      rw [(hvanish 3 (by decide) (by decide)).eq_zero_of_tgt (inclMap R X P 3)]
      rfl
    obtain ⟨β, hβ⟩ := (ShortComplex.moduleCat_exact_iff _).mp (les_exact₁ R X P 3) g hz
    change δ R X P 3 β = g at hβ
    obtain ⟨k, hk⟩ := exists_zsmul_eq_of_iso_integerCoefficients iR β
    obtain ⟨q, hq⟩ : a ∣ (d : ℤ) := Int.dvd_natAbs.2 dvd_rfl
    have hz' : δ R X P 3 (φ g₀) = 0 := by
      rw [← ModuleCat.comp_apply]
      have hz := (pair X P).comp_homologyδ R 4 3 rfl
      change φ ≫ δ R X P 3 = 0 at hz
      rw [hz]
      rfl
    rw [← hβ, ← map_zsmul, ← hk, smul_comm, hq, mul_smul, smul_comm a, ← ha,
      map_zsmul, map_zsmul, hz', zsmul_zero, zsmul_zero]
  let S := modularCoefficients.{u} d
  let iH := modularHomologyFourIso X d (hvanish 3 (by decide) (by decide)) h₄
  let iL := relativeHomologyManifoldPointIso S (by decide : 1 ≤ 4) c
  have : Mono (relπ S X P 4) := mono_relπ_compl_singleton S (by decide : 1 ≤ 4) c
  let f := iH.inv ≫ relπ S X P 4 ≫ iL.hom
  have hf : Mono f := by dsimp [f]; infer_instance
  have : Epi f := by
    rw [ModuleCat.epi_iff_surjective]
    exact (Finite.injective_iff_bijective.1 ((ModuleCat.mono_iff_injective f).mp hf)).2
  have hepi : Epi (relπ S X P 4) := by
    have heq : relπ S X P 4 = iH.hom ≫ f ≫ iL.inv := by simp [f]
    rw [heq]
    infer_instance
  have hmod : IsZero (singularHomology S (TopCat.of P) 3) :=
    (les_exact₁ S X P 3).isZero_X₂ ((les_exact₃ S X P 3).epi_f_iff.1 hepi)
      ((isZero_modularHomology_succ X d 2 (hvanish 2 (by decide) (by decide))
        (hvanish 3 (by decide) (by decide))).eq_zero_of_tgt _)
  have h₃ : IsZero (singularHomology R (TopCat.of P) 3) := by
    have : Subsingleton (singularHomology R (TopCat.of P) 3) := by
      refine subsingleton_of_forall_eq 0 fun g => ?_
      obtain ⟨g', hg'⟩ := exists_smul_eq_of_isZero d (TopCat.of P) 3 hmod g
      rw [← hg', hkill]
    exact ModuleCat.isZero_of_subsingleton _
  refine ⟨fun k hk => ?_, ?_⟩
  · by_cases htop : k = 4
    · subst k
      exact (les_exact₁ R X P 4).isZero_X₂ ((hrel 5 (by decide)).eq_zero_of_src _)
        ((les_exact₂ R X P 4).mono_g_iff.1 hmono)
    by_cases hthird : k = 3
    · subst k
      exact h₃
    exact (les_exact₁ R X P k).isZero_X₂ ((hrel (k + 1) (by omega)).eq_zero_of_src _)
      ((hvanish k (by omega) htop).eq_zero_of_tgt _)
  · exact (les_red_exact₁ R X P).isZero_X₂ ((hrel 1 (by decide)).eq_zero_of_src _)
      ((isZero_reducedHomologyZero_of_pathConnected R X).eq_zero_of_tgt _)

private theorem relHomologyVanishes_chartDisk_of_acyclic_puncture
    {M : Type u} [TopologicalSpace M] [T2Space M] [ChartedSpace PoleModel M]
    {d₀ d₁ : Disk 4 → M} (h₀ : isChartDisk d₀)
    (h₁ : isChartDisk d₁) (hd : Disjoint (range d₀) (range d₁))
    (h : acyclic integerCoefficients (TopCat.of ({d₁ (diskCenter 4)}ᶜ : Set M))) :
    relHomologyVanishes ((d₀ '' diskInterior 4 ∪ d₁ '' diskInterior 4)ᶜ : Set M)
      (Subtype.val ⁻¹' (d₀ '' diskSphere 4)) := by
  have := contractibleSpace_preimage_val_range h₀ hd
  have hacyclic := acyclic_of_homotopyEquivInclusion integerCoefficients
    h₁.isHomotopyEquivInclusion_compl_diskInterior h
  intro k
  exact (isZero_relativeHomology_of_contractible_of_acyclic' integerCoefficients hacyclic k).of_iso
    (relativeHomologyTwoDiskComplementIso integerCoefficients h₀ hd k)

variable {H : Type*} {M : Type u} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {p q : M} {T : MarkedEnd I p} {D : Set M}

private def ordinaryCutAmbientChart (C : ContactBallChart T q D) :
    OpenPartialHomeomorph M PoleModel :=
  ((poleOpen p).openPartialHomeomorphSubtypeCoe ⟨⟨q, C.cut.distinct⟩⟩).symm.trans
    C.cut.chart.chart.toOpenPartialHomeomorph

private theorem ordinaryCutAmbientChart_ball (C : ContactBallChart T q D) :
    closedBall 0 C.radius ⊆ (ordinaryCutAmbientChart C).target := by
  intro z hz
  simpa [ordinaryCutAmbientChart, OpenPartialHomeomorph.trans_target] using
    (C.closedBall_subset hz).1

private theorem contactPoleBall_subset (T : MarkedEnd I p) :
    T.poleChart.chart.symm '' closedBall 0 (T.held / 2) ⊆
      {p} ∪ (T.neighborhood : Set M) := by
  rintro _ ⟨z, hz, rfl⟩
  let φ := T.poleChart.chart.toOpenPartialHomeomorph
  have hr : T.held / 2 < T.outer := by linarith [T.held_pos, T.margin]
  have ht := T.ball_in_chart (closedBall_subset_closedBall hr.le hz)
  by_cases hp : T.poleChart.chart.symm z = p
  · exact Or.inl hp
  · exact Or.inr ⟨hp, T.poleChart.chart.map_target ht, by
      change φ (φ.symm z) ∈ ball 0 T.outer
      rw [φ.right_inv ht]
      exact closedBall_subset_ball hr hz⟩

private theorem contactOuterSphere_eq (T : MarkedEnd I p) (a : Fin 3 → ℝ) :
    T.poleChart.chart.symm '' sphere 0 (T.held / 2) = (contactOuterGerm T a).sphere := by
  let φ := T.poleChart.chart.toOpenPartialHomeomorph
  have hr : T.held / 2 < T.outer := by linarith [T.held_pos, T.margin]
  have hb : closedBall 0 (T.held / 2) ⊆ φ.target :=
    (closedBall_subset_closedBall hr.le).trans T.ball_in_chart
  ext x
  rw [show T.poleChart.chart.symm '' sphere 0 (T.held / 2) =
      φ.symm '' sphere 0 (T.held / 2) from rfl,
    φ.symm_image_eq_source_inter_preimage (sphere_subset_closedBall.trans hb)]
  change (x ∈ φ.source ∧ φ x ∈ sphere 0 (T.held / 2)) ↔
    x ∈ T.neighborhood ∧ ‖φ x‖ = T.held / 2
  rw [mem_sphere_zero_iff_norm]
  refine ⟨fun ⟨hx, hn⟩ => ⟨⟨?_, hx, mem_ball_zero_iff.mpr (hn ▸ hr)⟩, hn⟩,
    fun ⟨hx, hn⟩ => ⟨hx.2.1, hn⟩⟩
  intro hp
  have hzero : φ x = 0 := hp ▸ T.poleChart.pole_eq_zero
  rw [hzero, norm_zero] at hn
  linarith [T.held_pos]

variable [I.Boundaryless]

private theorem contactDiskData (C : ContactBallChart T q D) (a : Fin 3 → ℝ) :
    ∃ (A : ChartedSpace PoleModel M) (d₀ d₁ : Disk 4 → M),
      @isChartDisk 4 M _ A d₀ ∧ @isChartDisk 4 M _ A d₁ ∧
      Disjoint (range d₀) (range d₁) ∧
      contactCobordismRegion T D = (d₀ '' diskInterior 4 ∪ d₁ '' diskInterior 4)ᶜ ∧
      frontier D = d₀ '' diskSphere 4 ∧ (contactOuterGerm T a).sphere = d₁ '' diskSphere 4 := by
  let φ₀ := ordinaryCutAmbientChart C
  let φ₁ := T.poleChart.chart.toOpenPartialHomeomorph
  have h₀ : closedBall 0 C.radius ⊆ φ₀.target := ordinaryCutAmbientChart_ball C
  have hr : 0 < T.held / 2 := by linarith [T.held_pos]
  have h₁ : closedBall 0 (T.held / 2) ⊆ φ₁.target :=
    (closedBall_subset_closedBall (by linarith [T.held_pos, T.margin])).trans T.ball_in_chart
  let : ChartedSpace PoleModel H := I.toHomeomorph.symm.chartedSpace
  let charts := ChartedSpace.comp PoleModel H M
  let A : ChartedSpace PoleModel M := { charts with
    atlas := insert φ₀ (insert φ₁ charts.atlas)
    chart_mem_atlas := fun x => Or.inr (Or.inr (charts.chart_mem_atlas x)) }
  let d₀ := centeredDisk φ₀ C.radius
  let d₁ := centeredDisk φ₁ (T.held / 2)
  have hD : φ₀.symm '' closedBall 0 C.radius = D := C.image_closedBall
  have ⟨hD₀, hI₀, hS₀⟩ := centeredDisk_images φ₀ C.radius_pos h₀
  have ⟨hD₁, hI₁, hS₁⟩ := centeredDisk_images φ₁ hr h₁
  have ⟨hInt, hFront⟩ := interior_frontier_chart_closedBall φ₀ C.radius_pos h₀
  refine ⟨A, d₀, d₁, ⟨φ₀, 0, C.radius, Or.inl rfl, C.radius_pos, h₀, fun _ => rfl⟩,
    ⟨φ₁, 0, T.held / 2, Or.inr (Or.inl rfl), hr, h₁, fun _ => rfl⟩, ?_, ?_, ?_, ?_⟩
  · rw [hD₀, hD₁, hD, Set.disjoint_left]
    intro x hx hy
    obtain ⟨z, hz, rfl⟩ := C.image_closedBall ▸ hx
    rcases contactPoleBall_subset T hy with hp | htail
    · exact ((C.cut.chart.chart.symm z).property) (mem_singleton_iff.mp hp)
    · exact (C.closedBall_subset hz).2 (subset_closure htail)
  · rw [contactCobordismRegion, hI₀, hI₁, ← hInt, hD]
    rfl
  · rw [hS₀, ← hFront, hD]
  · rw [hS₁]
    exact (contactOuterSphere_eq T a).symm

/-- The physical rim of the given ball belongs to the actual two-ball complement. -/
theorem contactInner_subset_region (C : ContactBallChart T q D) :
    frontier D ⊆ contactCobordismRegion T D := by
  obtain ⟨A, d₀, d₁, h₀, _, hd, hK, hS, _⟩ := contactDiskData C (fun _ => 0)
  let := A
  rw [hK, hS]
  exact image_diskSphere_subset_compl_union h₀ hd

/-- The pole-side marked sphere belongs to the actual two-ball complement. -/
theorem contactOuter_subset_region (C : ContactBallChart T q D) (a : Fin 3 → ℝ) :
    (contactOuterGerm T a).sphere ⊆ contactCobordismRegion T D := by
  obtain ⟨A, d₀, d₁, _, h₁, hd, hK, _, hS⟩ := contactDiskData C a
  let := A
  rw [hK, hS, union_comm]
  exact image_diskSphere_subset_compl_union h₁ hd.symm

/-- The inner boundary inclusion with the original ambient coordinates. -/
def contactInnerInclusion (C : ContactBallChart T q D) :
    TopCat.of (frontier D) ⟶ TopCat.of (contactCobordismRegion T D) :=
  inclOfLE (X := TopCat.of M) (contactInner_subset_region C)

/-- The outer boundary inclusion with the original ambient coordinates. -/
def contactOuterInclusion (C : ContactBallChart T q D) (a : Fin 3 → ℝ) :
    TopCat.of ((contactOuterGerm T a).sphere) ⟶ TopCat.of (contactCobordismRegion T D) :=
  inclOfLE (X := TopCat.of M) (contactOuter_subset_region C a)

private theorem pathConnectedSpace_of_integralHomologyZeroIso {M : Type u}
    [TopologicalSpace M] (p : M)
    (h₀ : singularHomology integerCoefficients (TopCat.of M) 0 ≅ integerCoefficients) :
    PathConnectedSpace M := by
  classical
  let R := integerCoefficients.{u}
  let F : ZerothHomotopy M → ModuleCat.{u} ℤ := fun _ => R
  let G : ModuleCat.{u} ℤ := ∐ F
  let i : G ≅ R := (TopCat.singularHomology₀Iso (TopCat.of M) R).symm ≪≫ h₀
  let v (x : ZerothHomotopy M) : G := Sigma.ι F x (ULift.up 1)
  let proj (x : ZerothHomotopy M) : G ⟶ R :=
    Sigma.desc (fun y => if y = x then 𝟙 R else 0)
  have eval (x y : ZerothHomotopy M) :
      proj x (v y) = if y = x then (ULift.up 1 : R) else 0 := by
    change (Sigma.ι F y ≫ proj x) (ULift.up 1) = _
    by_cases h : y = x
    · simp [proj, h]
      rfl
    · simp [proj, h]
  refine pathConnectedSpace_iff_zerothHomotopy.mpr ⟨⟨ZerothHomotopy.mk p⟩, ⟨?_⟩⟩
  intro x y
  by_contra hxy
  obtain ⟨a, ha⟩ := exists_zsmul_eq_of_iso_integerCoefficients i (v x)
  obtain ⟨b, hb⟩ := exists_zsmul_eq_of_iso_integerCoefficients i (v y)
  have h₁ : proj x (i.inv (ULift.up 1)) ≠ 0 := by
    intro hz
    have h := eval x x
    rw [← ha, map_zsmul, hz, zsmul_zero, ite_eq_left rfl] at h
    exact one_ne_zero (congrArg ULift.down h).symm
  have h₂ := eval x y
  rw [← hb, map_zsmul, ite_eq_right (show y ≠ x from Ne.symm hxy)] at h₂
  have hmul : b * (proj x (i.inv (ULift.up 1))).down = 0 :=
    congrArg ULift.down h₂
  have hb₀ : b = 0 := (mul_eq_zero.mp hmul).resolve_right
    (fun hz => h₁ (ULift.ext hz))
  have h := eval y y
  rw [← hb, hb₀, zero_smul, map_zero, ite_eq_left rfl] at h
  exact one_ne_zero (congrArg ULift.down h).symm

/-- On a closed ambient four-manifold with integral sphere homology, the
actual inner and outer boundary inclusions induce integral singular homology
isomorphisms in every degree. The marked charts supply both closed balls. -/
theorem contactCobordism_homologyIso_of_integralHomologySphere [CompactSpace M]
    (C : ContactBallChart T q D) (a : Fin 3 → ℝ)
    (h₀M : singularHomology integerCoefficients (TopCat.of M) 0 ≅ integerCoefficients)
    (hvanish : ∀ k, k ≠ 0 → k ≠ 4 →
      IsZero (singularHomology integerCoefficients (TopCat.of M) k))
    (h₄ : singularHomology integerCoefficients (TopCat.of M) 4 ≅ integerCoefficients)
    (k : ℕ) :
    IsIso (singularHomologyMap integerCoefficients (contactInnerInclusion C) k) ∧
      IsIso (singularHomologyMap integerCoefficients (contactOuterInclusion C a) k) := by
  obtain ⟨A, d₀, d₁, h₀, h₁, hd, hK, hS₀, hS₁⟩ := contactDiskData C a
  let := A
  have : PathConnectedSpace M := pathConnectedSpace_of_integralHomologyZeroIso p h₀M
  have hinner := relHomologyVanishes_chartDisk_of_acyclic_puncture h₀ h₁ hd
    (acyclic_puncture_of_integralHomologySphere hvanish h₄ (d₁ (diskCenter 4)))
  have houter := relHomologyVanishes_chartDisk_of_acyclic_puncture h₁ h₀ hd.symm
    (acyclic_puncture_of_integralHomologySphere hvanish h₄ (d₀ (diskCenter 4)))
  rw [union_comm] at houter
  exact ⟨isIso_inclOfLE_of_relHomologyVanishes (contactInner_subset_region C)
      (relHomologyVanishes.congr hK.symm hS₀.symm hinner) k,
    isIso_inclOfLE_of_relHomologyVanishes (contactOuter_subset_region C a)
      (relHomologyVanishes.congr hK.symm hS₁.symm houter) k⟩

/-- Each actual boundary inclusion induces integral singular homology isomorphisms
in all degrees when the ambient carrier has the homotopy type of the four-sphere. -/
theorem contactCobordism_homologyIso_of_homotopySphere [CompactSpace M]
    (C : ContactBallChart T q D) (a : Fin 3 → ℝ) (sphereType : M ≃ₕ unitSphere 4)
    (k : ℕ) :
    IsIso (singularHomologyMap integerCoefficients (contactInnerInclusion C) k) ∧
      IsIso (singularHomologyMap integerCoefficients (contactOuterInclusion C a) k) := by
  exact contactCobordism_homologyIso_of_integralHomologySphere C a
    (Sphere.singularHomologyZeroIsoOfHomotopyEquivSphere integerCoefficients sphereType (by decide))
    (fun n hn₀ hn₄ =>
      Sphere.isZero_singularHomology_of_homotopyEquiv_sphere integerCoefficients sphereType n hn₄ hn₀)
    (Sphere.singularHomologyTopIsoOfHomotopyEquivSphere integerCoefficients sphereType (by decide)) k

/-- The measured boundaries in the original carrier are both topological three-spheres. -/
theorem contactBoundarySpheres (C : ContactBallChart T q D) (a : Fin 3 → ℝ) :
    Nonempty (frontier D ≃ₜ unitSphere 3) ∧
      Nonempty ((contactOuterGerm T a).sphere ≃ₜ unitSphere 3) := by
  obtain ⟨atlas, d₀, d₁, h₀, h₁, _, _, hin, hout⟩ := contactDiskData C a
  let := atlas
  rw [hin, hout]
  exact ⟨h₀.nonempty_homeomorph_image_diskSphere, h₁.nonempty_homeomorph_image_diskSphere⟩

/-- Integral groups of the actual cobordism, including all degrees above four. -/
theorem contactCobordism_integralHomology [CompactSpace M]
    (C : ContactBallChart T q D) (a : Fin 3 → ℝ)
    (h₀M : singularHomology integerCoefficients (TopCat.of M) 0 ≅ integerCoefficients)
    (hvanish : ∀ k, k ≠ 0 → k ≠ 4 →
      IsZero (singularHomology integerCoefficients (TopCat.of M) k))
    (h₄ : singularHomology integerCoefficients (TopCat.of M) 4 ≅ integerCoefficients) :
    let Hk := singularHomology integerCoefficients (TopCat.of (contactCobordismRegion T D))
    Nonempty (Hk 0 ≅ integerCoefficients) ∧ Nonempty (Hk 3 ≅ integerCoefficients) ∧
      ∀ k, k ≠ 0 → k ≠ 3 → IsZero (Hk k) := by
  let e := (contactBoundarySpheres C a).1.some.toHomotopyEquiv
  let inc (k : ℕ) := singularHomologyMap integerCoefficients (contactInnerInclusion C) k
  have inst (k : ℕ) : IsIso (inc k) :=
    (contactCobordism_homologyIso_of_integralHomologySphere C a h₀M hvanish h₄ k).1
  refine ⟨⟨(asIso (inc 0)).symm ≪≫ Sphere.singularHomologyZeroIsoOfHomotopyEquivSphere
    integerCoefficients e (by decide)⟩, ⟨(asIso (inc 3)).symm ≪≫
      Sphere.singularHomologyTopIsoOfHomotopyEquivSphere integerCoefficients e (by decide)⟩, ?_⟩
  intro k h₀ h₃
  exact (Sphere.isZero_singularHomology_of_homotopyEquiv_sphere integerCoefficients e k h₃ h₀).of_iso
    (asIso (inc k)).symm

/-- An integral two-cocycle on this region is a coboundary. The degree-one
cycle retraction extends its evaluation from one-boundaries to all one-chains. -/
theorem contactCobordism_cohomologyTwo [CompactSpace M]
    (C : ContactBallChart T q D) (a : Fin 3 → ℝ)
    (h₀M : singularHomology integerCoefficients (TopCat.of M) 0 ≅ integerCoefficients)
    (hvanish : ∀ k, k ≠ 0 → k ≠ 4 → IsZero (singularHomology integerCoefficients (TopCat.of M) k))
    (h₄ : singularHomology integerCoefficients (TopCat.of M) 4 ≅ integerCoefficients) :
    Subsingleton (integralSingularCohomology 2 (contactCobordismRegion T D)) := by
  let K := (contactCobordismRegion T D : Set M)
  obtain ⟨⟨h₀⟩, _, hZ⟩ := contactCobordism_integralHomology C a h₀M hvanish h₄
  let x : K := contactInnerInclusion C ((contactBoundarySpheres C a).1.some.symm
    (Classical.choice (inferInstance : Nonempty (unitSphere 3))))
  let := pathConnectedSpace_of_integralHomologyZeroIso x h₀
  have zero₁ : Subsingleton (integralSingularHomology 1 K) :=
    ModuleCat.isZero_iff_subsingleton.mp (hZ 1 (by decide) (by decide))
  have zero₂ : Subsingleton (integralSingularHomology 2 K) :=
    ModuleCat.isZero_iff_subsingleton.mp (hZ 2 (by decide) (by decide))
  change Subsingleton (integralSingularCohomology 2 K)
  rw [← ModuleCat.isZero_iff_subsingleton, ← HomologicalComplex.exactAt_iff_isZero_homology,
    HomologicalComplex.exactAt_iff' _ 1 2 3 (by simp) (by simp), ShortComplex.moduleCat_exact_iff]
  change ∀ z : integralSingularCochain 2 K, integralSingularCoboundary K 2 3 z = 0 →
    ∃ l : integralSingularCochain 1 K, integralSingularCoboundary K 1 2 l = z
  intro z hz
  let b := integralSingularBoundaryToCycles 0 K
  have hb : Function.Surjective b := fun y =>
    (integralSingularCycleClass_eq_zero_iff 0 K y).mp (zero₁.elim _ _)
  have hk : LinearMap.ker b ≤ LinearMap.ker z := by
    intro c hc
    have hcycle : (integralSingularChains K).d 2 1 c = 0 :=
      congrArg Subtype.val (show b c = 0 from hc)
    obtain ⟨w, hw⟩ := (integralSingularCycleClass_eq_zero_iff 1 K ⟨c, hcycle⟩).mp
      (zero₂.elim _ _)
    change z c = 0
    exact (congrArg z (congrArg Subtype.val hw)).symm.trans
      (integralSingularCocycle_boundary_apply 1 z hz w)
  have independent {u v} (h : b u = b v) : z u = z v := by
    apply sub_eq_zero.mp
    rw [← map_sub]
    exact hk (show b (u - v) = 0 by rw [map_sub, h, sub_self])
  choose lift hlift using hb
  let onCycles : integralSingularCycles 0 K →ₗ[ℤ] integralSingularCoefficients := {
    toFun y := z (lift y)
    map_add' y w := by
      rw [← map_add]
      apply independent
      rw [hlift, map_add, hlift, hlift]
    map_smul' k y := by
      rw [RingHom.id_apply, ← z.map_smul]
      apply independent
      rw [hlift, b.map_smul, hlift] }
  refine ⟨onCycles.comp (integralCycleRetraction x), ?_⟩
  apply LinearMap.ext
  intro c
  change onCycles (integralCycleRetraction x ((integralSingularChains K).d 2 1 c)) = z c
  rw [integralCycleRetraction_boundary]
  exact independent (hlift (b c))

/-- On the actual integral-homology cobordism any Spin-c torsor with the
usual H²-action has only the symplectic Spin-c class. -/
theorem contactCobordism_spinC_eq [CompactSpace M]
    (C : ContactBallChart T q D) (a : Fin 3 → ℝ)
    (h₀M : singularHomology integerCoefficients (TopCat.of M) 0 ≅ integerCoefficients)
    (hvanish : ∀ k, k ≠ 0 → k ≠ 4 → IsZero (singularHomology integerCoefficients (TopCat.of M) k))
    (h₄ : singularHomology integerCoefficients (TopCat.of M) 4 ≅ integerCoefficients)
    {S : Type*} [AddTorsor (integralSingularCohomology 2 (contactCobordismRegion T D)) S]
    (s sω : S) : s = sω := by
  have := contactCobordism_cohomologyTwo C a h₀M hvanish h₄
  simpa only [Subsingleton.elim (s -ᵥ sω) 0, zero_vadd] using (vsub_vadd s sω).symm

end SmoothPoincare.QAF
