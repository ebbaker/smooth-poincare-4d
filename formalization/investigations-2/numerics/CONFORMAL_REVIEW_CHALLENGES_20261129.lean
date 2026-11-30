import SmoothPoincare

/-! # Independent checks for the conformal and marked-shell review

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The reviewer used the same pinned Lean kernel and libraries as the authors.
Run from the formalization package with `lake env lean` on this file.
-/

noncomputable section
open Bundle DifferentialGeometry Filter Manifold Set Module
open DifferentialGeometry.Geometry.Metric
open scoped BigOperators Manifold ContDiff Topology
open SmoothPoincare.MasterTwo

namespace ConformalMarkedReview

-- Reversal restores the identical original signed volume and normalized cometric.
example (s : PoleFibreScale) (t : ℝ) : (s.conformal t).conformal (-t) = s := by
  apply PoleFibreScale.ext_metric_unitVolume
  · rw [PoleFibreScale.conformal_dualMetric, PoleFibreScale.conformal_dualMetric, smul_smul,
      ← Real.exp_add, show -(2 * -t) + -(2*t) = 0 by ring, Real.exp_zero, one_smul]
  · rw [PoleFibreScale.conformal_unitVolume, PoleFibreScale.conformal_unitVolume, smul_smul,
      ← Real.exp_add, show 4 * -t + 4 * t = 0 by ring, Real.exp_zero, one_smul]

-- Eigenspaces for either sign are tested on the very same alternating tensor α.
example (s : PoleFibreScale) (t ε : ℝ) (α : PoleTwoForm) :
    (s.conformal t).formStar α = ε • α ↔ s.formStar α = ε • α := by rw [s.conformal_formStar]

-- All six components in the uniformly rescaled frame, on arbitrary forms.
example (α : PoleTwoForm) (e : Fin 4 → PoleModel) :
    ‖poleFormComponents (fun i => (-3 : ℝ) • e i) α‖ = 9 * ‖poleFormComponents e α‖ := by
  rw [poleFormComponents_smul_frame, norm_smul]
  norm_num

section Geometry
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (finrank ℝ PoleCovector)}
  {p : M} {s : PoleFibreScale} (d : RiemannianHodgeContract I g ν p s)

-- A positive orthonormal frame on a top-form of the opposite orientation reads -1.
example (O : ManifoldOrientation I M 4) (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (horth : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (hF : (poleFrameBasis F).orientation = O.orientation p) :
    poleTopFrameValue ν F = -1 ↔ d.poleTopOrientation ≠ O.orientation p := by
  change poleTopFrameValue ν F = -1 ↔ ¬ d.poleTopOrientation = O.orientation p
  rw [← d.poleTopFrameValue_eq_one_iff O F horth hF]
  have hs := d.poleTopFrameValue_sq F horth
  constructor
  · intro h
    rw [h]
    norm_num
  · intro h
    rcases (sq_eq_one_iff.mp hs) with h' | h'
    · exact (h h').elim
    · exact h'

-- Specialization to an independently supplied scale with different unit volume is impossible.
example (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) (s' : PoleFibreScale)
    (h : s'.volume.symm 1 ≠ Real.exp (4 * f p) • s.volume.symm 1) :
    IsEmpty (RiemannianHodgeContract I (conformalMetricOfContDiff g f hf)
      (conformalTopForm I ν f hf) p s') := by
  constructor
  intro e
  have he := (d.conformal_nonempty_iff I f hf s').mp ⟨e⟩
  exact h (he ▸ s.conformal_unitVolume (f p))

variable [I.Boundaryless] [T2Space M] [CompactSpace M] [PreconnectedSpace M]

-- The input and output lie in precisely one ambient smooth section space.
example (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f)
    {s' : PoleFibreScale} (e : RiemannianHodgeContract I (conformalMetricOfContDiff g f hf)
      (conformalTopForm I ν f hf) p s') (α : DifferentialForm I (poleOpen p) 2) :
    α ∈ poleSpace I e ↔
    DifferentialForm.exteriorDerivative α = 0 ∧
      (∀ x : poleOpen p, (d.scale x.val).formStar (α x) = α x) ∧ HasQuarticPoleGrowth I g p α := by
  rw [poleSpace_conformal_of_compatible I d f hf e, mem_poleSpace]
end Geometry

section Shell
local notation "V" => EuclideanSpace ℝ (Fin 4)
open DifferentialGeometry.Topology DifferentialGeometry.Topology.Manifold
local instance : Fact (Module.finrank ℝ V = 3 + 1) := ⟨by simp⟩
local instance : ChartedSpace (EuclideanHalfSpace 1) (Ico (0 : ℝ) 1) :=
  halfClosedIntervalChartedSpace zero_lt_one
local instance : ChartedSpace (EuclideanHalfSpace 4) (ClosedCell 4) :=
  Handle.closedCellChartedSpaceSucc 3

-- A point of the open Euclidean shell lies on its *outer* sphere precisely at strip time zero.
example {r : ℝ} (hr : 0 ≤ r) (x : standardBallRadialShell r) :
    ((standardBallShellPolarDiffeomorph r hr).symm x).val.2.val = 0 ↔ ‖x.val.val‖ = 1 := by
  rw [standardBallShellPolarDiffeomorph_symm_parameter]
  constructor <;> intro h <;> linarith

-- At that boundary the returned direction is exactly the original signed unit direction.
example {r : ℝ} (hr : 0 ≤ r) (x : standardBallRadialShell r) (hx : ‖x.val.val‖ = 1) :
    (((standardBallShellPolarDiffeomorph r hr).symm x).val.1 : V) = x.val.val := by
  rw [standardBallShellPolarDiffeomorph_symm_direction, hx, inv_one, one_smul]
end Shell

-- An alternating two-form counts each off-diagonal entry twice in the full array.
private lemma doubled (e : Fin 4 → PoleModel) (α : PoleTwoForm) :
    2 * ‖poleFormComponents e α‖ ^ 2 = ∑ i, ∑ j, (α ![e i, e j]) ^ 2 := by
  classical
  let a := fun i j : Fin 4 => (α ![e i, e j]) ^ 2
  have haa (i : Fin 4) : a i i = 0 := by
    dsimp [a]
    rw [α.map_eq_zero_of_eq _ (i := (0 : Fin 2)) (j := 1) rfl (by decide), zero_pow (by decide)]
  have hsym (i j : Fin 4) : a i j = a j i := by
    have h := α.toAlternatingMap.map_swap ![e j,e i] (i := (0 : Fin 2)) (j := 1) (by decide)
    have hv : ![e j,e i] ∘ Equiv.swap (0 : Fin 2) 1 = ![e i,e j] := by
      funext k; fin_cases k <;> simp
    rw [hv] at h
    change α ![e i,e j] = -α ![e j,e i] at h
    simp [a, h]
  have hL : ‖poleFormComponents e α‖ ^ 2 = ∑ i, ∑ j, if i < j then a i j else 0 := by
    rw [EuclideanSpace.real_norm_sq_eq]
    change (∑ k : {ij : Fin 4 × Fin 4 // ij.1 < ij.2}, a k.val.1 k.val.2) = _
    let P := fun ij : Fin 4 × Fin 4 => ij.1 < ij.2
    rw [← Finset.sum_subtype (Finset.univ.filter P) (by simp [P])
      (fun ij : Fin 4 × Fin 4 => a ij.1 ij.2), Finset.sum_filter, Fintype.sum_prod_type]
  have hrev : (∑ i, ∑ j, if i < j then a i j else 0) =
      ∑ i, ∑ j, if j < i then a i j else 0 := by
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl (fun i _ => Finset.sum_congr rfl (fun j _ => ?_))
    rw [hsym j i]
  rw [two_mul, hL]
  conv_lhs => rhs; rw [hrev]
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  rcases lt_trichotomy i j with h|h|h
  · simp [h, not_lt_of_gt h, a]
  · subst j
    change (if i < i then a i i else 0) + (if i < i then a i i else 0) = a i i
    simp [haa]
  · simp [h, not_lt_of_gt h, a]

-- Parseval identifies the sum of squared evaluations of a functional in either frame.
private lemma dualNorm (L : PoleModel →L[ℝ] ℝ) (b c : OrthonormalBasis (Fin 4) ℝ PoleModel) :
    (∑ i, L (b i) ^ 2) = ∑ i, L (c i) ^ 2 := by
  let u := (InnerProductSpace.toDual ℝ PoleModel).symm L
  have hh (x : PoleModel) : inner ℝ u x = L x := InnerProductSpace.toDual_symm_apply
  simpa only [← hh, real_inner_comm u] using (b.sum_sq_inner_right u).trans (c.sum_sq_inner_right u).symm

-- Every real orthonormal model frame, including an orientation reversal, gives the same coordinate norm.
private theorem sameNorm (α : PoleTwoForm) (b c : OrthonormalBasis (Fin 4) ℝ PoleModel) :
    ‖poleFormComponents b α‖ = ‖poleFormComponents c α‖ := by
  have step (u : PoleModel) :
      (∑ i, (α ![u,b i]) ^ 2) = ∑ i, (α ![u,c i]) ^ 2 := by
    let L := α.toContinuousMultilinearMap.toContinuousLinearMap ![u,u] (1 : Fin 2)
    have hL (x : PoleModel) : L x = α ![u,x] := by
      change α (Function.update ![u,u] (1 : Fin 2) x) = _
      congr 1; funext i; fin_cases i <;> simp
    simpa only [hL] using dualNorm L b c
  have step' (u : PoleModel) :
      (∑ i, (α ![b i,u]) ^ 2) = ∑ i, (α ![c i,u]) ^ 2 := by
    let L := α.toContinuousMultilinearMap.toContinuousLinearMap ![u,u] (0 : Fin 2)
    have hL (x : PoleModel) : L x = α ![x,u] := by
      change α (Function.update ![u,u] (0 : Fin 2) x) = _
      congr 1; funext i; fin_cases i <;> simp
    simpa only [hL] using dualNorm L b c
  have h : (∑ i, ∑ j, (α ![b i, b j]) ^ 2) = ∑ i, ∑ j, (α ![c i, c j]) ^ 2 := by
    rw [show (∑ i, ∑ j, (α ![b i, b j]) ^ 2) = ∑ i, ∑ j, (α ![b i, c j]) ^ 2 from
      Finset.sum_congr rfl fun i _ => step (b i), Finset.sum_comm]
    conv_rhs => rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun j _ => step' (c j)
  rw [← doubled, ← doubled] at h
  nlinarith [norm_nonneg (poleFormComponents b α), norm_nonneg (poleFormComponents c α)]

-- Both test families may have either orientation, and no smooth frame field is assumed.
example {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
    {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
    (g : SmoothRiemannianMetric I M) (O : ManifoldOrientation I M 4) (p : M)
    (e e' : Fin 4 → TangentSpace I p) (α : PoleTwoForm)
    (he : ∀ i j, g.inner p (e i) (e j) = if i = j then 1 else 0)
    (he' : ∀ i j, g.inner p (e' i) (e' j) = if i = j then 1 else 0) :
    ‖poleFormComponents e α‖ = ‖poleFormComponents e' α‖ := by
  let F := positivePoleFrame g O p
  have Hframe (w : Fin 4 → TangentSpace I p)
      (hw : ∀ i j, g.inner p (w i) (w j) = if i = j then 1 else 0) :
      ∃ b : OrthonormalBasis (Fin 4) ℝ PoleModel, ∀ i, F (b i) = w i := by
    let v := fun i => F.symm (w i)
    have hv : Orthonormal ℝ v := by
      apply orthonormal_iff_ite.mpr
      intro i j
      rw [← positivePoleFrame_inner g O p (v i) (v j)]
      change g.inner p (F (F.symm (w i))) (F (F.symm (w j))) = _
      rw [F.apply_symm_apply, F.apply_symm_apply, hw]
    have htop := hv.linearIndependent.span_eq_top_of_card_eq_finrank' (by simp [PoleModel])
    refine ⟨OrthonormalBasis.mk hv htop.ge, fun i => ?_⟩
    rw [OrthonormalBasis.coe_mk]
    exact F.apply_symm_apply _
  obtain ⟨b,hb⟩ := Hframe e he
  obtain ⟨b',hb'⟩ := Hframe e' he'
  have hslot (a : Fin 4 → TangentSpace I p) (u : OrthonormalBasis (Fin 4) ℝ PoleModel)
      (h : ∀ i, F (u i) = a i) :
      poleFormComponents u (α.compContinuousLinearMap F.toContinuousLinearMap) =
        poleFormComponents a α := by
    apply WithLp.ofLp_injective 2
    funext ij
    change α (fun k => F (![u ij.val.1, u ij.val.2] k)) = _
    congr 1
    funext k
    fin_cases k <;> simpa using h _
  rw [← hslot _ _ hb, ← hslot _ _ hb']
  exact sameNorm _ b b'

-- Removing or changing the value at the center is immaterial, and any prescribed
-- coefficient is recovered from the resulting exact model on the deleted set.
example (β γ z : PoleTwoForm)
    (h : HasPolePrincipalPart (fun y : PoleModel => if y = 0 then z else
      β.compContinuousLinearMap (fderiv ℝ poleInversion y)) γ) : γ = β := by
  apply h.unique
  apply hasPolePrincipalPart_of_remainder (R := fun _ => 0) poleRemainderBounds_zero
  filter_upwards [self_mem_nhdsWithin] with y hy
  have hn : y ≠ 0 := hy
  simp [hn]

-- The centered Euclidean dilation y ↦ -2y has square weight +4.
example {A B : PoleModel → PoleTwoForm} {β γ : PoleTwoForm}
    (hA : HasPolePrincipalPart A β) (hB : HasPolePrincipalPart B γ)
    (hAB : ∀ᶠ y in 𝓝[≠] (0 : PoleModel),
      A y = (B ((-2 : ℝ) • y)).compContinuousLinearMap ((-2 : ℝ) • ContinuousLinearMap.id ℝ PoleModel)) :
    γ = (4 : ℝ) • β := by
  let L : PoleModel →L[ℝ] PoleModel := (-2 : ℝ) • ContinuousLinearMap.id ℝ PoleModel
  have h := polePrincipalPart_changeChart hA hB L (map_zero _) L.contDiff.contDiffAt
    (c := (-2 : ℝ)) (by norm_num) L.fderiv (by
      filter_upwards [hAB] with y hy
      rw [L.fderiv]
      exact hy)
  norm_num at h
  exact h

section Physical
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T1Space M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] [T2Space (TangentBundle I M)]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (finrank ℝ PoleCovector)}
  {p : M} {s : PoleFibreScale}
example (d : RiemannianHodgeContract I g ν p s) (O : ManifoldOrientation I M 4)
    (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f) (ht : f p = Real.log 2)
    (C D : SmoothPoleChart I M p)
    (hC : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p (positivePoleFrame g O p)).chart)
    (hD : D.chart =ᶠ[𝓝 p] (framedNormalPoleChart (conformalMetricOfContDiff g f hf) p
      (conformalPoleFrame (positivePoleFrame g O p) (f p))).chart)
    (α : poleSpace I d) (η : s.negativeResidue) (η' : (s.conformal (f p)).negativeResidue)
    (hη : C.HasMarkedPrincipalPart (positivePoleFrame g O p) α.val η.val)
    (hη' : D.HasMarkedPrincipalPart (conformalPoleFrame (positivePoleFrame g O p) (f p)) α.val η'.val) :
    η'.val = (16 : ℝ) • η.val := by
  have h := d.markedPrincipalPart_conformal_of_germs f hf _ C D hC hD α η η' hη hη'
  have h4 : Real.exp (4 * f p) = 16 := by
    rw [ht, show (4 : ℝ) * Real.log 2 = (4 : ℕ) * Real.log 2 by norm_num, Real.exp_nat_mul,
      Real.exp_log (by norm_num)]
    norm_num
  rwa [h4] at h
end Physical

-- On the exact inverted constant model the overlap equality itself holds off zero.
-- Chain differentiation of I(-2y)=(-1/2)I(y) checks the sign and the two slots.
example (β : PoleTwoForm) (y : PoleModel) (hy : y ≠ 0) :
    β.compContinuousLinearMap (fderiv ℝ poleInversion y) =
      (((4 : ℝ) • β).compContinuousLinearMap (fderiv ℝ poleInversion ((-2 : ℝ) • y))).compContinuousLinearMap
        ((-2 : ℝ) • ContinuousLinearMap.id ℝ PoleModel) := by
  let L : PoleModel →L[ℝ] PoleModel := (-2 : ℝ) • ContinuousLinearMap.id ℝ PoleModel
  have hy' : L y ≠ 0 := smul_ne_zero (by norm_num : (-2 : ℝ) ≠ 0) hy
  have H : (poleInversion : PoleModel → PoleModel) ∘ L =
      (-2 : ℝ)⁻¹ • (poleInversion : PoleModel → PoleModel) := funext (poleInversion_smul (-2))
  have hv := congrArg (fun h : PoleModel → PoleModel => fderiv ℝ h y) H
  rw [fderiv_comp y (hasFDerivAt_poleInversion hy').differentiableAt L.differentiableAt,
    L.fderiv, fderiv_const_smul (hasFDerivAt_poleInversion hy).differentiableAt] at hv
  change β.compContinuousLinearMap _ =
    (4 : ℝ) • β.compContinuousLinearMap ((fderiv ℝ poleInversion (L y)).comp L)
  rw [hv, poleTwoForm_pullback_smul, smul_smul]
  norm_num

section Orientation
variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [PreconnectedSpace M]
  {g : SmoothRiemannianMetric I M} {ν : DifferentialForm I M (finrank ℝ PoleCovector)}
  {p : M} {s : PoleFibreScale} (d : RiemannianHodgeContract I g ν p s)

-- Reversing the global orientation reverses the signed pole test.
example :
    poleTopFrameValue ν (positivePoleFrame g d.volumeOrientation.opposite p) = -1 := by
  let O := d.volumeOrientation.opposite
  let F := positivePoleFrame g O p
  have hne : d.volumeOrientation ≠ O := fun h =>
    Module.Ray.ne_neg_self (d.volumeOrientation.orientation p)
      (congrArg (fun o : ManifoldOrientation I M 4 => o.orientation p) h)
  have h := d.volumeOrientation_eq_iff O
  have hneg : poleTopFrameValue ν F ≠ 1 := fun hz => hne (h.mpr hz)
  have hsq := d.poleTopFrameValue_sq F (positivePoleFrame_inner g O p)
  exact (sq_eq_one_iff.mp hsq).resolve_left hneg

-- A signed +1 test at p identifies every tangent orientation after rescaling.
example (O : ManifoldOrientation I M 4) (f : M → ℝ) (hf : ContMDiff I 𝓘(ℝ) ∞ f)
    (h : poleTopFrameValue ν (positivePoleFrame g O p) = 1) (x : M) :
    (d.conformal I f hf).volumeOrientation.orientation x = O.orientation x := by
  rw [d.conformal_volumeOrientation f hf, (d.volumeOrientation_eq_iff O).mpr h]
end Orientation

end ConformalMarkedReview
