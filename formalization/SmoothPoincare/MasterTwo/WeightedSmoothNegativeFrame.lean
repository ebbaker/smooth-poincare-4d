import SmoothPoincare.MasterTwo.WeightedMarkedDifferential
import SmoothPoincare.MasterTwo.WeightedNegativeFrameRepresentation

/-! # A smooth frame of the signed physical negative target on the marked exterior
Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The frame is expressed in the six increasing Cartesian wedge slots. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Analysis Filter Matrix Set
open scoped ContDiff Manifold Topology Matrix.Norms.Elementwise

namespace SmoothPoincare.MasterTwo

local notation "Three" => (Fin 3 → ℝ)
local notation "Six" => (Fin 6 → ℝ)
private abbrev leading (i : Fin 3) : Fin 6 := i.castLE (by decide)

/-- Synthesis in the three physical projections of the normalized frozen vectors. -/
def cartesianNegativeFrameSynthesis (Q : PoleCartesianGram) : Three →ₗ[ℝ] Six where
  toFun c := fun k => ∑ i, c i * cartesianEndNegativePart Q (flatCoordinatePositiveBasis i) k
  map_add' c d := by
    ext k
    simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib]
  map_smul' t c := by
    ext k
    simp only [Pi.smul_apply, smul_eq_mul, mul_assoc, Finset.mul_sum, RingHom.id_apply]

/-- Read the three coefficients from the leading three ambient slots.
On the physical negative space this is the inverse of synthesis. -/
def cartesianNegativeFrameRead (Q : PoleCartesianGram) : Six →ₗ[ℝ] Three where
  toFun v := Real.sqrt 2 • (cartesianProjectedFrame Q)⁻¹.mulVec (fun i => v (leading i))
  map_add' v w := by
    rw [← smul_add, ← Matrix.mulVec_add]
    rfl
  map_smul' t v := by
    change Real.sqrt 2 • (cartesianProjectedFrame Q)⁻¹.mulVec (t • (fun i => v (leading i))) =
      t • (Real.sqrt 2 • (cartesianProjectedFrame Q)⁻¹.mulVec (fun i => v (leading i)))
    rw [Matrix.mulVec_smul, smul_comm (Real.sqrt 2) t]

private theorem normalizedPositive (i : Fin 3) :
    flatCoordinatePositiveBasis i = (Real.sqrt 2)⁻¹ • rawPositiveCoordinates i := rfl

private theorem sqrtTwoNe : Real.sqrt 2 ≠ 0 := by positivity

private theorem projectedColumn_leading (Q : PoleCartesianGram) (i j : Fin 3) :
    cartesianEndNegativePart Q (flatCoordinatePositiveBasis j) (leading i) =
      (Real.sqrt 2)⁻¹ * cartesianProjectedFrame Q i j := by
  change cartesianEndNegativePart Q (flatCoordinatePositiveBasis j) (leading i) =
    (Real.sqrt 2)⁻¹ * cartesianEndNegativePart Q (rawPositiveCoordinates j) (leading i)
  rw [normalizedPositive]
  simp only [cartesianEndNegativePart, Pi.smul_apply, smul_eq_mul]
  have he (a : Fin 6) :
      (∑ b, cartesianExteriorCometric Q a b * ((Real.sqrt 2)⁻¹ * rawPositiveCoordinates j b)) =
        (Real.sqrt 2)⁻¹ * ∑ b, cartesianExteriorCometric Q a b * rawPositiveCoordinates j b := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun b _ => by ring
  simp_rw [he]
  change _ = (Real.sqrt 2)⁻¹ * ((rawPositiveCoordinates j (leading i) + _) / 2)
  have heq : (fun a => (Real.sqrt 2)⁻¹ * ∑ b, cartesianExteriorCometric Q a b * rawPositiveCoordinates j b) =
      (Real.sqrt 2)⁻¹ • (fun a => ∑ b, cartesianExteriorCometric Q a b * rawPositiveCoordinates j b) := rfl
  rw [heq, map_smul]
  simp only [Pi.smul_apply, smul_eq_mul]
  ring

/-- The inverse-matrix readout recovers every synthesized three-vector. -/
theorem cartesianNegativeFrameRead_synthesis (Q : PoleCartesianGram)
    (hdet : IsUnit (cartesianProjectedFrame Q).det) (c : Three) :
    cartesianNegativeFrameRead Q (cartesianNegativeFrameSynthesis Q c) = c := by
  have htop : (fun i : Fin 3 => cartesianNegativeFrameSynthesis Q c (leading i)) =
      (Real.sqrt 2)⁻¹ • (cartesianProjectedFrame Q).mulVec c := by
    funext i
    change (∑ j, c j * cartesianEndNegativePart Q (flatCoordinatePositiveBasis j) (leading i)) =
      (Real.sqrt 2)⁻¹ * ∑ j, cartesianProjectedFrame Q i j * c j
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    rw [projectedColumn_leading]
    ring
  change Real.sqrt 2 • (cartesianProjectedFrame Q)⁻¹.mulVec _ = c
  rw [htop, Matrix.mulVec_smul, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hdet,
    Matrix.one_mulVec, smul_smul, mul_inv_cancel₀ sqrtTwoNe, one_smul]

/-- Reading the normalized projected input incorporates both factors of √2. -/
theorem cartesianNegativeFrameRead_projected (Q : PoleCartesianGram) (u : Six) :
    cartesianNegativeFrameRead Q (Real.sqrt 2 • cartesianEndNegativePart Q u) =
      cartesianChiralOutput Q u := by
  change Real.sqrt 2 • (cartesianProjectedFrame Q)⁻¹.mulVec
    ((Real.sqrt 2) • (fun i => cartesianEndNegativePart Q u (leading i))) = _
  rw [Matrix.mulVec_smul, smul_smul, ← sq, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  rfl

private theorem contDiffAt_projectedColumn (Q : PoleCartesianGram) (hdet : (Matrix.of Q).det ≠ 0)
    (u : Six) (a : Fin 6) : ContDiffAt ℝ ∞ (fun R => cartesianEndNegativePart R u a) Q := by
  have hentry (i j : Fin 4) : ContDiffAt ℝ ∞ (fun R => cartesianCometric R i j) Q :=
    contDiffAt_inv_of_entries _ (by intro k l; change ContDiff ℝ ∞ fun G : PoleCartesianGram => G k l; fun_prop) hdet i j
  have hden : ContDiffAt ℝ ∞ cartesianVolumeRatio Q :=
    (contDiff_det_of_entries Matrix.of (by intro i j; change ContDiff ℝ ∞ fun G : PoleCartesianGram => G i j; fun_prop)).contDiffAt.sqrt hdet
  have he (i j : Fin 6) : ContDiffAt ℝ ∞ (fun R => cartesianExteriorCometric R i j) Q :=
    ((hentry _ _).mul (hentry _ _)).sub ((hentry _ _).mul (hentry _ _))
  have hu : ContDiffAt ℝ ∞ (fun R i => ∑ j, cartesianExteriorCometric R i j * u j) Q :=
    contDiffAt_pi.mpr fun i => ContDiffAt.sum (fun j _ => (he i j).mul contDiffAt_const)
  have hS := flatCoordinateStar.toContinuousLinearMap.contDiff.contDiffAt.comp Q hu
  exact (contDiffAt_const.add (hden.mul (contDiffAt_pi.mp hS a))).div_const 2

/-- The synthesis is smooth jointly in the base variable and the three components. -/
theorem contDiffAt_cartesianNegativeFrameSynthesis {G : PoleModel → PoleCartesianGram}
    {x : PoleModel} (hG : ContDiffAt ℝ ∞ G x) (hdet : (Matrix.of (G x)).det ≠ 0) (c : Three) :
    ContDiffAt ℝ ∞ (fun z : PoleModel × Three => cartesianNegativeFrameSynthesis (G z.1) z.2) (x,c) := by
  apply contDiffAt_pi.mpr
  intro k
  change ContDiffAt ℝ ∞ (fun z : PoleModel × Three =>
    ∑ i, z.2 i * cartesianEndNegativePart (G z.1) (flatCoordinatePositiveBasis i) k) (x,c)
  exact ContDiffAt.sum fun i _ => (contDiffAt_pi.mp contDiffAt_snd i).mul
    ((contDiffAt_projectedColumn (G x) hdet _ k).comp (x,c) (hG.comp (x,c) contDiffAt_fst))

/-- The inverse readout has a smooth ambient extension in all six slots. -/
theorem contDiffAt_cartesianNegativeFrameRead {G : PoleModel → PoleCartesianGram}
    {x : PoleModel} (hG : ContDiffAt ℝ ∞ G x) (hdet : (Matrix.of (G x)).det ≠ 0)
    (hN : (cartesianProjectedFrame (G x)).det ≠ 0) (v : Six) :
    ContDiffAt ℝ ∞ (fun z : PoleModel × Six => cartesianNegativeFrameRead (G z.1) z.2) (x,v) := by
  have hf : ContDiffAt ℝ ∞ cartesianProjectedFrame (G x) :=
    contDiffAt_pi.mpr fun i => contDiffAt_pi.mpr fun j => contDiffAt_projectedColumn (G x) hdet _ _
  let J : Matrix (Fin 3) (Fin 3) ℝ → Matrix (Fin 3) (Fin 3) ℝ := id
  have hinv (i j : Fin 3) :
      ContDiffAt ℝ ∞ (fun R => (cartesianProjectedFrame R)⁻¹ i j) (G x) := by
    have he : ContDiffAt ℝ ∞ (fun N : Matrix (Fin 3) (Fin 3) ℝ => N⁻¹ i j)
        (cartesianProjectedFrame (G x)) :=
      contDiffAt_inv_of_entries J (by intro a b; dsimp [J]; fun_prop) hN i j
    exact he.comp (G x) hf
  apply contDiffAt_pi.mpr
  intro i
  change ContDiffAt ℝ ∞ (fun z : PoleModel × Six => Real.sqrt 2 *
    ∑ j, (cartesianProjectedFrame (G z.1))⁻¹ i j * z.2 (leading j)) (x,v)
  exact contDiffAt_const.mul (ContDiffAt.sum fun j _ =>
    ((hinv i j).comp (x,v) (hG.comp (x,v) contDiffAt_fst)).mul
      (contDiffAt_pi.mp contDiffAt_snd (leading j)))

/-- At a nonsingular frame point the coordinates give an equivalence with
the whole negative eigenspace, with the stated synthesis and inverse readout. -/
theorem exists_cartesianNegativeFrameEquiv
    (S : PoleTwoForm →L[ℝ] PoleTwoForm) (hs : Function.Involutive S)
    (hrank : Module.finrank ℝ (negativeHodgeSpace S) = 3) (Q : PoleCartesianGram)
    (hproj : ∀ u : PoleTwoForm, flatCoordinateFormEquiv (negativeHodgeProjection S u) =
      cartesianEndNegativePart Q (flatCoordinateFormEquiv u))
    (hdet : IsUnit (cartesianProjectedFrame Q).det) :
    ∃ E : Three ≃ₗ[ℝ] negativeHodgeSpace S,
      (∀ c : Three, flatCoordinateFormEquiv (E c : PoleTwoForm) = cartesianNegativeFrameSynthesis Q c) ∧
      ∀ u : negativeHodgeSpace S, E.symm u = cartesianNegativeFrameRead Q (flatCoordinateFormEquiv (u : PoleTwoForm)) := by
  let b (i : Fin 3) : negativeHodgeSpace S :=
    ⟨negativeHodgeProjection S (flatCoordinateFormEquiv.symm (flatCoordinatePositiveBasis i)),
      negativeHodgeProjection_mem S hs _⟩
  let L : Three →ₗ[ℝ] negativeHodgeSpace S :=
    { toFun := fun c => ∑ i, c i • b i
      map_add' := fun c d => by simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]
      map_smul' := fun t c => by simp only [Pi.smul_apply, Finset.smul_sum, smul_smul, smul_eq_mul, RingHom.id_apply] }
  have hL (c : Three) : flatCoordinateFormEquiv (L c : PoleTwoForm) = cartesianNegativeFrameSynthesis Q c := by
    change flatCoordinateFormEquiv ((∑ i, c i • b i : negativeHodgeSpace S) : PoleTwoForm) = _
    simp only [Submodule.coe_sum, SetLike.val_smul, map_sum, map_smul]
    funext k
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
    change _ = ∑ i, c i * cartesianEndNegativePart Q (flatCoordinatePositiveBasis i) k
    apply Finset.sum_congr rfl
    intro i _
    change c i * flatCoordinateFormEquiv (negativeHodgeProjection S
      (flatCoordinateFormEquiv.symm (flatCoordinatePositiveBasis i))) k =
      c i * cartesianEndNegativePart Q (flatCoordinatePositiveBasis i) k
    rw [hproj, flatCoordinateFormEquiv.apply_symm_apply]
  have hread (c : Three) : cartesianNegativeFrameRead Q (flatCoordinateFormEquiv (L c : PoleTwoForm)) = c :=
    (congrArg (cartesianNegativeFrameRead Q) (hL c)).trans (cartesianNegativeFrameRead_synthesis Q hdet c)
  have hinj : Function.Injective L := by
    intro c d h
    rw [← hread c, ← hread d, h]
  have hdim : Module.finrank ℝ Three = Module.finrank ℝ (negativeHodgeSpace S) := by simp [hrank]
  let E := LinearEquiv.ofBijective L ⟨hinj, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim).mp hinj⟩
  refine ⟨E, hL, fun u => ?_⟩
  have he := hread (E.symm u)
  change cartesianNegativeFrameRead Q (flatCoordinateFormEquiv (E (E.symm u) : PoleTwoForm)) = E.symm u at he
  rw [E.apply_symm_apply] at he
  exact he.symm

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] [T2Space M]
  {p : M} {g : SmoothRiemannianMetric I M} {C : SmoothPoleChart I M p} {e : MarkedEndRadius I C}
  {ν : DifferentialForm I M (Module.finrank ℝ PoleCovector)} {s : PoleFibreScale}

namespace MarkedCartesianAtlas

variable (A : MarkedCartesianAtlas C e g)

/-- The ambient six coordinates of a two-form in the differential of the marked atlas. -/
def twoFormCoordinates (x : PoleModel) (v : PoleTwoForm) : Six :=
  flatCoordinateFormEquiv (v.compContinuousLinearMap (mfderiv 𝓘(ℝ,PoleModel) I A.param x))

private theorem twoFormCoordinates_eq_inverted {x : PoleModel} (hx : A.R < ‖x‖)
    (h0 : x ≠ 0) (hC : poleInversion x ∈ C.chart.target) (v : PoleTwoForm) :
    A.twoFormCoordinates x v = flatCoordinateFormEquiv (C.invertedFormPullback x h0 hC v) := by
  have he : Subtype.val ∘ A.param =ᶠ[𝓝 x] C.chart.symm ∘ poleInversion :=
    (show ∀ᶠ y in 𝓝 x, A.R < ‖y‖ from (isOpen_lt continuous_const continuous_norm).mem_nhds hx).mono
      fun y hy => A.marked y hy
  have hd := he.mfderiv_eq (I := 𝓘(ℝ,PoleModel)) (I' := I)
  rw [mfderiv_comp x ((contMDiff_subtype_val (U := poleOpen p) (I := I) (n := ∞)).mdifferentiableAt (by simp))
    (A.param.mdifferentiableAt (by simp) (A.source_mem x hx))] at hd
  have h : mfderiv 𝓘(ℝ,PoleModel) I A.param x =
      mfderiv 𝓘(ℝ,PoleModel) I (C.chart.symm ∘ poleInversion) x := by
    ext w
    have hw := DFunLike.congr_fun hd w
    change mfderiv I I (Subtype.val : poleOpen p → M) (A.param x) _ = _ at hw
    rwa [mfderiv_subtype_val_apply] at hw
  rw [twoFormCoordinates, C.invertedFormPullback_apply, h]
  rfl

private theorem exists_negativeFrameEquiv_at
    (d : RiemannianHodgeContract I g ν p s) {x : PoleModel} (hx : A.R < ‖x‖)
    (h0 : x ≠ 0) (hC : poleInversion x ∈ C.chart.target)
    (hproj : ∀ u : PoleTwoForm,
      flatCoordinateFormEquiv (negativeHodgeProjection (d.invertedFormStar C x h0 hC) u) =
        cartesianEndNegativePart (invertedCartesianGram g C x) (flatCoordinateFormEquiv u))
    (hdet : IsUnit (cartesianProjectedFrame (invertedCartesianGram g C x)).det) :
    ∃ E : Three ≃L[ℝ] (d.scale (A.param x).val).negativeForms,
      (∀ c : Three, A.twoFormCoordinates x (E c : PoleTwoForm) =
        cartesianNegativeFrameSynthesis (invertedCartesianGram g C x) c) ∧
      ∀ u : (d.scale (A.param x).val).negativeForms,
        E.symm u = cartesianNegativeFrameRead (invertedCartesianGram g C x)
          (A.twoFormCoordinates x (u : PoleTwoForm)) := by
  let S := d.invertedFormStar C x h0 hC
  let t := d.scale (C.chart.symm (poleInversion x))
  let T := d.invertedNegativePullback C x h0 hC
  have hT (v : t.negativeForms) : (T v : PoleTwoForm) = C.invertedFormPullback x h0 hC (v : PoleTwoForm) := rfl
  obtain ⟨E', hforward, hback⟩ := exists_cartesianNegativeFrameEquiv S
    (d.invertedFormStar_involutive C x h0 hC) (d.finrank_invertedNegativeSpace C x h0 hC)
    _ hproj hdet
  let P (q : M) : Prop :=
    ∃ E : Three ≃L[ℝ] (d.scale q).negativeForms,
      (∀ c : Three, A.twoFormCoordinates x (E c : PoleTwoForm) =
        cartesianNegativeFrameSynthesis (invertedCartesianGram g C x) c) ∧
      ∀ u : (d.scale q).negativeForms,
        E.symm u = cartesianNegativeFrameRead (invertedCartesianGram g C x)
          (A.twoFormCoordinates x (u : PoleTwoForm))
  change P (A.param x).val
  apply (congrArg P (A.marked x hx)).mpr
  let E := E'.toContinuousLinearEquiv.trans T.symm
  refine ⟨E, ?_, ?_⟩
  · intro c
    change A.twoFormCoordinates x (T.symm (E' c) : PoleTwoForm) = _
    rw [A.twoFormCoordinates_eq_inverted hx h0 hC, ← hT, T.apply_symm_apply]
    exact hforward c
  · intro v
    change E'.symm (T v) = _
    rw [A.twoFormCoordinates_eq_inverted hx h0 hC, ← hT]
    exact hback (T v)

variable [I.Boundaryless] [T2Space (TangentBundle I M)]

/-- One exterior trivializes the actual negative target fibre. Both maps are
smooth jointly in the base and Cartesian components, with exactly the given frame. -/
theorem exists_smoothNegativeFrame
    (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (hpos : 0 < poleTopFrameValue ν F) :
    ∃ R ≥ A.R,
      ContDiffOn ℝ ∞ (fun z : PoleModel × Three =>
        cartesianNegativeFrameSynthesis (invertedCartesianGram g C z.1) z.2) {z | R < ‖z.1‖} ∧
      ContDiffOn ℝ ∞ (fun z : PoleModel × Six =>
        cartesianNegativeFrameRead (invertedCartesianGram g C z.1) z.2) {z | R < ‖z.1‖} ∧
      ∀ x, R < ‖x‖ →
        ∃ E : Three ≃L[ℝ] (d.scale (A.param x).val).negativeForms,
          (∀ c : Three, A.twoFormCoordinates x (E c : PoleTwoForm) =
            cartesianNegativeFrameSynthesis (invertedCartesianGram g C x) c) ∧
          ∀ u : (d.scale (A.param x).val).negativeForms,
            E.symm u = cartesianNegativeFrameRead (invertedCartesianGram g C x)
              (A.twoFormCoordinates x (u : PoleTwoForm)) := by
  obtain ⟨_, _, hdet⟩ := markedChiralCoefficient_bounds g C F hn ho 0 0
  obtain ⟨_, _, hvol⟩ := markedGaugeCoefficient_bounds g C F hn ho 0 0
  have he := d.eventually_atInfinity_invertedProjection_eq_cartesian C e F hn hpos
  have hh := hvol.and (hdet.and he)
  obtain ⟨L, hL⟩ := eventually_atTop.mp (eventually_comap.mp hh)
  let R := max A.R L
  have hxA {x : PoleModel} (hx : R < ‖x‖) : A.R < ‖x‖ := (le_max_left ..).trans_lt hx
  have htail {x : PoleModel} (hx : R < ‖x‖) := hL ‖x‖ ((le_max_right ..).trans hx.le) x rfl
  have hGram {x : PoleModel} (hx : R < ‖x‖) :
      ContDiffAt ℝ ∞ (invertedCartesianGram g C) x := by
    have hs := contDiffAt_parametricCartesianGram A.param (poleEndMetric I g p e.logFactor e.smooth_logFactor)
      (A.source_mem x (hxA hx))
    exact hs.congr_of_eventuallyEq (A.gram_germ (hxA hx)).symm
  have hInv {x : PoleModel} (hx : R < ‖x‖) : (Matrix.of (invertedCartesianGram g C x)).det ≠ 0 :=
    (Real.sqrt_pos.mp (lt_of_lt_of_le (by norm_num) (htail hx).1.1)).ne'
  refine ⟨R, le_max_left .., ?_, ?_, ?_⟩
  · intro z hz
    exact (contDiffAt_cartesianNegativeFrameSynthesis (hGram hz) (hInv hz) z.2).contDiffWithinAt
  · intro z hz
    exact (contDiffAt_cartesianNegativeFrameRead (hGram hz) (hInv hz)
      ((htail hz).2.1.1.ne_zero) z.2).contDiffWithinAt
  · intro x hx
    obtain ⟨h0, hC, hproj⟩ := (htail hx).2.2
    exact A.exists_negativeFrameEquiv_at d (hxA hx) h0 hC hproj (htail hx).2.1.1

/-- In all six slots the inverse reconstructs every physical negative element,
and its three coefficients are the unique ones giving that reconstruction. -/
theorem eventually_negativeFrame_reconstructs
    (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (hpos : 0 < poleTopFrameValue ν F) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ u : (d.scale (A.param x).val).negativeForms,
      let Q := invertedCartesianGram g C x
      let v := A.twoFormCoordinates x (u : PoleTwoForm)
      cartesianNegativeFrameSynthesis Q (cartesianNegativeFrameRead Q v) = v ∧
      ∀ c : Three, cartesianNegativeFrameSynthesis Q c = v ↔ c = cartesianNegativeFrameRead Q v := by
  obtain ⟨R, _, _, _, hframe⟩ := A.exists_smoothNegativeFrame d F hn ho hpos
  obtain ⟨_, _, hdet⟩ := markedChiralCoefficient_bounds g C F hn ho 0 0
  filter_upwards [Filter.Eventually.comap (eventually_gt_atTop R) (fun x : PoleModel => ‖x‖), hdet] with x hx hd
  intro u
  dsimp only
  obtain ⟨E, hf, hb⟩ := hframe x hx
  have hr := hf (E.symm u)
  rw [E.apply_symm_apply, hb] at hr
  refine ⟨hr.symm, fun c => ⟨?_, fun h => h.symm ▸ hr.symm⟩⟩
  intro hc
  have h := congrArg (cartesianNegativeFrameRead (invertedCartesianGram g C x)) hc
  rwa [cartesianNegativeFrameRead_synthesis _ hd.1] at h

/-- The coefficients of the actual radius-scaled negative output in the smooth
frame. The six-slot alternating jet is the one of the original potential. -/
theorem eventually_scaledChiralFrameOutput
    (d : RiemannianHodgeContract I g ν p s)
    (F : PoleModel ≃L[ℝ] TangentSpace I p)
    (hn : C.chart =ᶠ[𝓝 p] (framedNormalPoleChart g p F).chart)
    (ho : ∀ u v, g.inner p (F u) (F v) = inner ℝ u v)
    (hpos : 0 < poleTopFrameValue ν F) :
    ∀ᶠ x in poleCoordinateInfinity, ∀ a : DifferentialForm I (poleOpen p) 1,
      cartesianNegativeFrameRead (invertedCartesianGram g C x)
        (‖x‖ • A.twoFormCoordinates x (poleGaugeOperator I d e.logFactor e.smooth_logFactor a (A.param x)).2) =
      cartesianChiralOutput (invertedCartesianGram g C x) (alternatingJet (A.potentialJet a x)) := by
  filter_upwards [A.scaledGaugeRows d F hn ho hpos] with x hx
  intro a
  have he := (hx a).2
  change ‖x‖ • A.twoFormCoordinates x _ = _ at he
  rw [he]
  exact cartesianNegativeFrameRead_projected _ _

end MarkedCartesianAtlas

end SmoothPoincare.MasterTwo
