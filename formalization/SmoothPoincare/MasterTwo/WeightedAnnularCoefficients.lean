import SmoothPoincare.MasterTwo.WeightedChiralUniform
import SmoothPoincare.MasterTwo.WeightedCylinderComparison

/-! # Smooth rescaling across inverse radius zero
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The second argument is a point of a fixed rescaled annulus. -/
noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Analysis Filter Set
open scoped Manifold ContDiff Topology Matrix.Norms.Elementwise
namespace SmoothPoincare.MasterTwo

section Parameters
variable {E V : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup V] [NormedSpace ℝ V]

private theorem smooth_partial {B : ℝ × E → V} {p : ℝ × E}
    (h : ContDiffAt ℝ ∞ B p) (v : E) :
    ContDiffAt ℝ ∞ (fun y : ℝ × E => fderiv ℝ (fun u => B (y.1,u)) y.2 v) p := by
  have hh : ContDiffAt ℝ ∞ (Function.uncurry (fun (z : ℝ × E) (u : E) => B (z.1,u))) (p,p.2) := by
    exact h.comp _ ((contDiffAt_fst.comp _ contDiffAt_fst).prodMk contDiffAt_snd)
  exact (hh.fderiv contDiffAt_snd (m := ∞) (by simp)).clm_apply contDiffAt_const

/-- Repeated chart directional derivatives at fixed rescaling parameter. -/
def annularDerivatives (B : ℝ × E → V) : List E → ℝ × E → V
  | [] => B
  | v :: vs => fun p => fderiv ℝ (fun u => annularDerivatives B vs (p.1,u)) p.2 v

theorem annularDerivatives_smooth {B : ℝ × E → V} {p : ℝ × E}
    (h : ContDiffAt ℝ ∞ B p) (vs : List E) : ContDiffAt ℝ ∞ (annularDerivatives B vs) p := by
  induction vs with
  | nil => exact h
  | cons v vs ih => exact smooth_partial ih v

/-- Joint smooth extension through parameter zero implies uniform convergence
of each mixed derivative on each compact coordinate support. -/
theorem annularDerivatives_uniform {B : ℝ × E → V} {K : Set E} (hK : IsCompact K)
    (h : ∀ u ∈ K, ContDiffAt ℝ ∞ B (0,u)) (vs : List E) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ t in 𝓝 (0 : ℝ), ∀ u ∈ K,
      ‖annularDerivatives B vs (t,u) - annularDerivatives B vs (0,u)‖ < ε := by
  let J := annularDerivatives B vs
  let U := {p : ℝ × E | ‖J p - J (0,p.2)‖ < ε}
  have hm : ({0} : Set ℝ) ×ˢ K ⊆ interior U := by
    rintro ⟨t,u⟩ ⟨ht,hu⟩
    obtain rfl : t = 0 := ht
    have hc := (annularDerivatives_smooth (h u hu) vs).continuousAt
    have hc' : ContinuousAt (fun y : ℝ × E => J y - J (0,y.2)) (0,u) :=
      hc.sub (hc.comp (f := fun y : ℝ × E => ((0 : ℝ),y.2)) (continuousAt_const.prodMk continuousAt_snd))
    exact mem_interior_iff_mem_nhds.mpr (hc'.norm.eventually_lt_const (by simpa using hε))
  obtain ⟨S,T,hS,_,h0,hT,hST⟩ := generalized_tube_lemma isCompact_singleton hK isOpen_interior hm
  filter_upwards [hS.mem_nhds (h0 (mem_singleton _))] with t ht
  intro u hu
  exact (interior_subset (s := U) (hST (a := (t,u)) ⟨ht,hT hu⟩) : (t,u) ∈ U)

end Parameters

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M}
  (g : SmoothRiemannianMetric I M) (C : SmoothPoleChart I M p)

private theorem smooth_reflection {u : PoleModel} (hu : u ≠ 0) (v : PoleModel) :
    ContDiffAt ℝ ∞ (fun y => poleEndReflection y v) u := by
  have h : ContDiffAt ℝ ∞ (poleInversion : PoleModel → PoleModel) u :=
    contDiffAt_const.inversion contDiffAt_const contDiffAt_id hu
  apply (((contDiffAt_norm ℝ hu).pow 2).smul
    ((h.fderiv_right (m := ∞) (by simp)).clm_apply (contDiffAt_const (c := v)))).congr_of_eventuallyEq
  filter_upwards [isOpen_ne.mem_nhds hu] with y hy
  change poleEndReflection y v = ‖y‖ ^ 2 • (fderiv ℝ poleInversion y) v
  rw [(hasFDerivAt_poleInversion hy).fderiv]
  simp [poleEndReflection, smul_smul, norm_ne_zero_iff.mpr hy]

/-- Exact physical Gram at x=u/t for t positive, extended to t=0. -/
def annularGram (z : ℝ × PoleModel) : PoleCartesianGram := fun i j =>
  markedNormalMetric g C (z.1 • poleInversion z.2)
    (poleEndReflection z.2 (EuclideanSpace.single i 1)) (poleEndReflection z.2 (EuclideanSpace.single j 1))

theorem annularGram_rescale (t : ℝ) (ht : 0 < t) (u : PoleModel) :
    annularGram g C (t,u) = invertedCartesianGram g C (t⁻¹ • u) := by
  have hR : poleEndReflection (t⁻¹ • u) = poleEndReflection u :=
    congrArg (fun U : Submodule ℝ PoleModel => Uᗮ.reflection)
      (Submodule.span_singleton_smul_eq (isUnit_iff_ne_zero.mpr (inv_ne_zero ht.ne')) u)
  have hI : poleInversion (t⁻¹ • u) = t • poleInversion u := by
    simp only [poleInversion_eq, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr ht), smul_smul]
    congr 1
    by_cases hu : ‖u‖ = 0
    · simp [hu]
    · field_simp
  funext i j
  simp only [annularGram, invertedCartesianGram, invertedMetricEntry,hR,hI]

variable [I.Boundaryless] [T2Space M] [T2Space (TangentBundle I M)]
  (F : PoleModel ≃L[ℝ] TangentSpace I p)
  (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
  (ho : ∀ v w, g.inner p (F v) (F w) = inner ℝ v w)
include hn ho

theorem annularGram_zero (u : PoleModel) : annularGram g C (0,u) = flatCartesianGram := by
  funext i j
  simp only [annularGram,zero_smul,(markedNormalMetric_jet g C F hn ho).1]
  change inner ℝ (poleEndReflection u _) (poleEndReflection u _) = _
  rw [LinearIsometryEquiv.inner_map_map]
  simp [EuclideanSpace.inner_single_left,flatCartesianGram]

theorem annularGram_smooth (u : PoleModel) (hu : u ≠ 0) :
    ContDiffAt ℝ ∞ (annularGram g C) (0,u) := by
  have hI : ContDiffAt ℝ ∞ (poleInversion : PoleModel → PoleModel) u :=
    contDiffAt_const.inversion contDiffAt_const contDiffAt_id hu
  have harg : ContDiffAt ℝ ∞ (fun z : ℝ × PoleModel => z.1 • poleInversion z.2) (0,u) :=
    contDiffAt_fst.smul (hI.comp _ contDiffAt_snd)
  have hg := (markedNormalMetric_jet g C F hn ho).2.1
  have hB : ContDiffAt ℝ ∞ (fun z : ℝ × PoleModel => markedNormalMetric g C (z.1 • poleInversion z.2)) (0,u) :=
    (show ContDiffAt ℝ ∞ (markedNormalMetric g C) ((0 : ℝ) • poleInversion u) by simpa using hg).comp (f := fun z : ℝ × PoleModel => z.1 • poleInversion z.2) (0,u) harg
  unfold annularGram
  exact contDiffAt_pi.mpr fun i => contDiffAt_pi.mpr fun j =>
    (hB.clm_apply ((smooth_reflection hu (EuclideanSpace.single i 1)).comp (f := Prod.snd) (0,u) contDiffAt_snd)).clm_apply ((smooth_reflection hu (EuclideanSpace.single j 1)).comp (f := Prod.snd) (0,u) contDiffAt_snd)

omit hn ho [I.Boundaryless] [T2Space M] [T2Space (TangentBundle I M)] in
private theorem smooth_density : ContDiffAt ℝ ∞ cartesianVolumeRatio flatCartesianGram := by
  have hm : Matrix.of flatCartesianGram = 1 := by ext i j; rfl
  exact (contDiff_det_of_entries Matrix.of (by
    intro i j; change ContDiff ℝ ∞ (fun G : PoleCartesianGram => G i j); fun_prop)).contDiffAt.sqrt (by simp [hm])

omit hn ho [I.Boundaryless] [T2Space M] [T2Space (TangentBundle I M)] in
theorem flatGram_cometric_smooth (i j : Fin 4) : ContDiffAt ℝ ∞
    (fun G => cartesianCometric G i j) flatCartesianGram := by
  have hm : Matrix.of flatCartesianGram = 1 := by ext a b; rfl
  exact contDiffAt_inv_of_entries _ (by intro k l; change ContDiff ℝ ∞ fun G : PoleCartesianGram => G k l; fun_prop)
    (by simp [hm]) i j

omit hn ho [I.Boundaryless] [T2Space M] [T2Space (TangentBundle I M)] in
theorem flatGram_chiralOutput_smooth (w : Fin 6 → ℝ) (i : Fin 3) :
    ContDiffAt ℝ ∞ (fun Q => cartesianChiralOutput Q w i) flatCartesianGram := by
  have hs : ContDiffAt ℝ ∞ cartesianProjectedFrame flatCartesianGram :=
    contDiffAt_pi.mpr fun k => contDiffAt_pi.mpr fun l => contDiffAt_cartesianEndNegativePart _ _
  let idM : Matrix (Fin 3) (Fin 3) ℝ → Matrix (Fin 3) (Fin 3) ℝ := id
  have hi (j : Fin 3) : ContDiffAt ℝ ∞ (fun Q => (cartesianProjectedFrame Q)⁻¹ i j) flatCartesianGram :=
    (contDiffAt_inv_of_entries idM (by intro a b; dsimp [idM]; fun_prop)
      (x₀ := cartesianProjectedFrame flatCartesianGram) (by simp [idM,cartesianProjectedFrame_flat]) i j).comp _ hs
  change ContDiffAt ℝ ∞ (fun Q => (2 : ℝ) * ∑ j, (cartesianProjectedFrame Q)⁻¹ i j *
    cartesianEndNegativePart Q w (j.castLE (by decide))) flatCartesianGram
  exact contDiffAt_const.mul (ContDiffAt.sum (fun j _ => (hi j).mul (contDiffAt_cartesianEndNegativePart w _)))

omit hn ho in
/-- Scalar zeroth-order coefficient on a fixed annulus with the Cartesian
derivatives taken in its variable u, at fixed inverse scale t. -/
def annularDrift (j : Fin 4) (p : ℝ × PoleModel) : ℝ :=
  -(‖p.2‖ / cartesianVolumeRatio (annularGram g C p)) * ∑ i : Fin 4,
    fderiv ℝ (fun u => cartesianGaugeFlux (annularGram g C (p.1,u)) i j) p.2 (EuclideanSpace.single i 1)

omit hn ho [I.Boundaryless] [T2Space M] [T2Space (TangentBundle I M)] in
theorem annularDrift_rescale (j : Fin 4) {t : ℝ} (ht : 0 < t) (u : PoleModel) :
    annularDrift g C j (t,u) = cylindricalGaugeDrift (invertedCartesianGram g C) j (t⁻¹ • u) := by
  let L : PoleModel ≃L[ℝ] PoleModel := (LinearEquiv.smulOfUnit (Units.mk0 t⁻¹ (inv_ne_zero ht.ne'))).toContinuousLinearEquiv
  let b (i : Fin 4) := (fun Q => cartesianGaugeFlux Q i j) ∘ invertedCartesianGram g C
  have he (i : Fin 4) : (fun v => cartesianGaugeFlux (annularGram g C (t,v)) i j) = b i ∘ L := by
    funext v; rw [annularGram_rescale g C t ht]; rfl
  have hd (i : Fin 4) : fderiv ℝ (b i ∘ L) u (EuclideanSpace.single i 1) =
      t⁻¹ * fderiv ℝ (b i) (t⁻¹ • u) (EuclideanSpace.single i 1) := by
    rw [L.comp_right_fderiv]
    change fderiv ℝ (b i) (t⁻¹ • u) (t⁻¹ • _) = _
    rw [map_smul, smul_eq_mul]
  unfold annularDrift
  simp only [he,hd]
  simp only [annularGram_rescale g C t ht,cylindricalGaugeDrift,norm_smul,Real.norm_eq_abs,
    abs_of_pos (inv_pos.mpr ht), ← Finset.mul_sum, b]
  ring

theorem annularDrift_zero (j : Fin 4) (u : PoleModel) : annularDrift g C j (0,u) = 0 := by
  simp [annularDrift,annularGram_zero g C F hn ho]

theorem annularDrift_smooth (j : Fin 4) (u : PoleModel) (hu : u ≠ 0) :
    ContDiffAt ℝ ∞ (annularDrift g C j) (0,u) := by
  have hG := annularGram_smooth g C F hn ho u hu
  have h0 := annularGram_zero g C F hn ho u
  have hρ := (h0.symm ▸ smooth_density).comp (f := annularGram g C) (0,u) hG
  have hm : Matrix.of flatCartesianGram = 1 := by ext a b; rfl
  have hflux (i : Fin 4) : ContDiffAt ℝ ∞ (fun p => cartesianGaugeFlux (annularGram g C p) i j) (0,u) :=
    hρ.mul ((h0.symm ▸ flatGram_cometric_smooth i j).comp (f := annularGram g C) (0,u) hG)
  exact (((contDiffAt_norm ℝ hu).comp _ contDiffAt_snd).div hρ
    (by simp [h0,cartesianVolumeRatio,hm])).neg.mul (ContDiffAt.sum (fun i _ => smooth_partial (hflux i) _))

/-- The entries needed for the four framed first-order rows, including drift. -/
inductive MarkedCoefficientSlot
  | inverseMetric (i j : Fin 4)
  | chiral (i : Fin 3) (j : Fin 6)
  | drift (j : Fin 4)

omit hn ho in
def markedAnnularCoefficient : MarkedCoefficientSlot → ℝ × PoleModel → ℝ
  | .inverseMetric i j, p => cartesianCometric (annularGram g C p) i j
  | .chiral i j, p => cartesianChiralCoefficientMatrix (annularGram g C p) i j
  | .drift j, p => annularDrift g C j p

theorem markedAnnularCoefficient_smooth (k : MarkedCoefficientSlot) (u : PoleModel) (hu : u ≠ 0) :
    ContDiffAt ℝ ∞ (markedAnnularCoefficient g C k) (0,u) := by
  have hs := annularGram_smooth g C F hn ho u hu
  have hz := annularGram_zero g C F hn ho u
  cases k with
  | inverseMetric i j => exact (hz.symm ▸ flatGram_cometric_smooth i j).comp (f := annularGram g C) (0,u) hs
  | chiral i j => exact (hz.symm ▸ flatGram_chiralOutput_smooth (Pi.single j 1) i).comp (f := annularGram g C) (0,u) hs
  | drift j => exact annularDrift_smooth g C F hn ho j u hu

/-- Pull the rescaled coefficients to any smooth product coordinate patch;
a smooth angular factor permits the coefficient change to a local chart.
The bound is uniform on each compact cutoff support and holds in every derivative order. -/
theorem markedAnnularCoefficient_patch {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (k : MarkedCoefficientSlot) (φ : E → PoleModel) (b : E → ℝ) {K : Set E} (hK : IsCompact K)
    (hφ : ∀ y ∈ K, ContDiffAt ℝ ∞ φ y ∧ φ y ≠ 0) (hb : ∀ y ∈ K, ContDiffAt ℝ ∞ b y)
    (vs : List E) {ε : ℝ} (hε : 0 < ε) :
    let B := fun p : ℝ × E => b p.2 * markedAnnularCoefficient g C k (p.1,φ p.2)
    ∀ᶠ t in 𝓝 (0 : ℝ), ∀ y ∈ K, ‖annularDerivatives B vs (t,y) - annularDerivatives B vs (0,y)‖ < ε := by
  apply annularDerivatives_uniform hK _ vs hε
  intro y hy
  exact ((hb y hy).comp _ contDiffAt_snd).mul ((markedAnnularCoefficient_smooth g C F hn ho k _ (hφ y hy).2).comp
    (0,y) (contDiffAt_fst.prodMk ((hφ y hy).1.comp _ contDiffAt_snd)))

end SmoothPoincare.MasterTwo
