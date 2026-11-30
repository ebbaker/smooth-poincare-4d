import SmoothPoincare.MasterTwo.WeightedMarkedTail
import DifferentialGeometry.Topology.Manifold.PartialDiffeomorph

/-! # The actual smooth Cartesian parametrization of the marked puncture
For Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
The parameter, its inverse, the radius and the complete physical metric germ
refer to one chart. The filled complement is compact at every larger cut. -/

noncomputable section
open Bundle DifferentialGeometry Filter Set
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M] {p : M} [T2Space M]

/-- A Cartesian chart of the original puncture with both markings and its physical Gram. -/
structure MarkedCartesianAtlas (C : SmoothPoleChart I M p) (e : MarkedEndRadius I C)
    (g : SmoothRiemannianMetric I M) where
  param : PartialDiffeomorph 𝓘(ℝ, PoleModel) I PoleModel (poleOpen p) ∞
  R : ℝ
  positive : 0 < R
  source_mem : ∀ x, R < ‖x‖ → x ∈ param.source
  marked : ∀ x, R < ‖x‖ → (param x).val = C.chart.symm (poleInversion x)
  radius_eq : ∀ x, R < ‖x‖ → e.radius (param x) = ‖x‖
  gram : ∀ x, R < ‖x‖ → ∀ i j : Fin 4,
    let T := mfderiv 𝓘(ℝ, PoleModel) I param x
    (poleEndMetric I g p e.logFactor e.smooth_logFactor).inner (param x)
      (T (EuclideanSpace.single i 1)) (T (EuclideanSpace.single j 1)) = invertedCartesianGram g C x i j
  compact_core : ∀ L ≥ R, IsCompact ((param '' {x | L < ‖x‖})ᶜ : Set (poleOpen p))

private theorem inversion_smoothAt {x : PoleModel} (hx : x ≠ 0) :
    ContMDiffAt 𝓘(ℝ, PoleModel) 𝓘(ℝ, PoleModel) ∞ poleInversion x :=
  (show ContDiffAt ℝ ∞ poleInversion x from
    contDiffAt_const.inversion contDiffAt_const contDiffAt_id hx).contMDiffAt

/-- The reviewed marked data supply the atlas, with no chart-jet hypothesis. -/
theorem MarkedEndRadius.nonempty_cartesianAtlas [CompactSpace M] [I.Boundaryless]
    (C : SmoothPoleChart I M p) (e : MarkedEndRadius I C) (g : SmoothRiemannianMetric I M) :
    Nonempty (MarkedCartesianAtlas C e g) := by
  classical
  obtain ⟨b, U, hb, hU, hp, _, hUs, hbij, hr, htail⟩ := e.exists_cartesianTail C
  let V := {x : PoleModel | b⁻¹ < ‖x‖}
  have hV : IsOpen V := isOpen_lt continuous_const continuous_norm
  let W := {q : poleOpen p | q.val ∈ U}
  have hW : IsOpen W := hU.preimage continuous_subtype_val
  let κ := fun q : poleOpen p => poleInversion (C.chart q.val)
  have hbase : b⁻¹ < ‖(b⁻¹ + 1) • EuclideanSpace.single (0 : Fin 4) (1 : ℝ)‖ := by
    simp [norm_smul, abs_of_pos (by positivity : 0 < b⁻¹+1)]
  let q₀ : poleOpen p := ⟨_, (htail _ hbase).2.2⟩
  let η : PoleModel → poleOpen p := fun x => if hx : x ∈ V then ⟨_, (htail x hx).2.2⟩ else q₀
  have hη (x : PoleModel) (hx : x ∈ V) : (η x).val = C.chart.symm (poleInversion x) := by simp [η, hx]
  have hc (x : PoleModel) (hx : x ∈ V) : C.chart (η x).val = poleInversion x :=
    (congrArg C.chart (hη x hx)).trans (C.chart.right_inv (htail x hx).1)
  have hinv (x : PoleModel) (hx : x ∈ V) : κ (η x) = x := by simp [κ, hc x hx, poleInversion_involutive]
  have him (x : PoleModel) (hx : x ∈ V) : η x ∈ W := by
    change (η x).val ∈ U
    rw [hη x hx]
    exact (htail x hx).2.1
  have heq (x : PoleModel) (hx : x ∈ V) : Subtype.val ∘ η =ᶠ[𝓝 x] C.chart.symm ∘ poleInversion :=
    (show ∀ᶠ y in 𝓝 x, y ∈ V from hV.mem_nhds hx).mono fun y hy => hη y hy
  have hsm (x : PoleModel) (hx : x ∈ V) : ContMDiffAt 𝓘(ℝ,PoleModel) I ∞ η x := by
    apply (ContMDiffAt.subtypeVal_comp_iff (poleOpen p) η x).mp
    exact ((C.chart.symm.contMDiffOn.contMDiffAt (C.chart.open_target.mem_nhds (htail x hx).1)).comp x
      (inversion_smoothAt (norm_pos_iff.mp ((inv_pos.mpr hb).trans hx)))).congr_of_eventuallyEq (heq x hx)
  let A : PartialDiffeomorph 𝓘(ℝ,PoleModel) I PoleModel (poleOpen p) ∞ := {
    toFun := η, invFun := κ, source := V, target := W
    map_source' := fun x hx => him x hx
    map_target' := fun _ hx => hbij.mapsTo hx
    left_inv' := fun x hx => hinv x hx
    right_inv' := fun q hq => hbij.injOn (him _ (hbij.mapsTo hq)) hq (hinv _ (hbij.mapsTo hq))
    open_source := hV, open_target := hW
    contMDiffOn_toFun := fun x hx => (hsm x hx).contMDiffWithinAt
    contMDiffOn_invFun := by
      intro q hq
      have hn : C.chart q.val ≠ 0 := fun h =>
        q.property (C.chart.injOn (hUs hq) C.pole_mem (h.trans C.pole_eq_zero.symm))
      exact ((inversion_smoothAt hn).comp q ((C.chart.contMDiffOn.contMDiffAt
        (C.chart.open_source.mem_nhds (hUs hq))).comp q contMDiff_subtype_val.contMDiffAt)).contMDiffWithinAt }
  have hVev : ∀ᶠ x in poleCoordinateInfinity, x ∈ V := Filter.Eventually.comap (eventually_gt_atTop b⁻¹) _
  have hz : C.chart.symm 0 = p := C.pole_eq_zero ▸ C.chart.left_inv C.pole_mem
  have ht : (0 : PoleModel) ∈ C.chart.target := C.pole_eq_zero ▸ C.chart.map_source C.pole_mem
  have hlim : Tendsto η poleCoordinateInfinity (comap (fun q : poleOpen p => q.val) (𝓝 p)) := by
    apply tendsto_comap_iff.mpr
    have h := ((C.chart.symm.contMDiffOn.contMDiffAt (C.chart.open_target.mem_nhds ht)).continuousAt.tendsto).comp
      poleInversion_tendsto_zero_at_infinity
    rw [hz] at h
    exact h.congr' (hVev.mono fun x hx => (hη x hx).symm)
  let h := poleEndMetric I g p e.logFactor e.smooth_logFactor
  have hG : ∀ᶠ x in poleCoordinateInfinity, ∀ i j : Fin 4, let T := mfderiv 𝓘(ℝ,PoleModel) I η x
      h.inner (η x) (T (EuclideanSpace.single i 1)) (T (EuclideanSpace.single j 1)) =
        invertedCartesianGram g C x i j := by
    filter_upwards [hVev, hlim.eventually (e.invertedMetricEntry_eq C g)] with x hx hg
    have hd := (heq x hx).mfderiv_eq (I := 𝓘(ℝ,PoleModel)) (I' := I)
    rw [mfderiv_comp x ((contMDiff_subtype_val (U := poleOpen p) (I := I) (n := ∞)).mdifferentiableAt (by simp))
      ((hsm x hx).mdifferentiableAt (by simp))] at hd
    have hT (v : PoleModel) : mfderiv 𝓘(ℝ,PoleModel) I η x v =
        mfderiv 𝓘(ℝ,PoleModel) I (C.chart.symm ∘ poleInversion) x v := by
      have hv := DFunLike.congr_fun hd v
      change mfderiv I I (Subtype.val : poleOpen p → M) (η x) _ = _ at hv
      rwa [mfderiv_subtype_val_apply] at hv
    intro i j
    dsimp only
    rw [hT, hT]
    have hh := hg (EuclideanSpace.single i 1) (EuclideanSpace.single j 1)
    change h.inner (η x) (mfderiv _ I _ (κ (η x)) _) (mfderiv _ I _ (κ (η x)) _) = invertedCartesianGram g C (κ (η x)) i j at hh
    rwa [hinv x hx] at hh
  obtain ⟨r, hcut⟩ := eventually_atTop.mp (eventually_comap.mp hG)
  let R := max r b⁻¹
  have hsub {x : PoleModel} (hx : R < ‖x‖) : x ∈ V := (le_max_right ..).trans_lt hx
  refine ⟨A, R, (inv_pos.mpr hb).trans_le (le_max_right ..), fun _ hx => hsub hx,
    fun x hx => hη x (hsub hx), fun x hx => (hr _ (him x (hsub hx))).trans (congrArg norm (hinv x (hsub hx))),
    fun x hx => hcut _ ((le_max_left ..).trans hx.le) x rfl, ?_⟩
  intro L hL
  let U' := U ∩ C.chart ⁻¹' Metric.ball 0 L⁻¹
  have hLpos : 0 < L := (inv_pos.mpr hb).trans_le ((le_max_right ..).trans hL)
  have hU' : IsOpen U' := by
    have he : U ∩ C.chart ⁻¹' Metric.ball 0 L⁻¹ =
        U ∩ (C.chart.source ∩ C.chart ⁻¹' Metric.ball 0 L⁻¹) := by
      ext q; exact ⟨fun h => ⟨h.1, hUs h.1, h.2⟩, fun h => ⟨h.1, h.2.2⟩⟩
    rw [show U' = _ from he]
    exact hU.inter (C.chart.contMDiffOn.continuousOn.isOpen_inter_preimage C.chart.open_source Metric.isOpen_ball)
  have hp' : p ∈ U' := ⟨hp, by simpa [C.pole_eq_zero] using inv_pos.mpr hLpos⟩
  have himage : A '' {x : PoleModel | L < ‖x‖} = Subtype.val ⁻¹' U' := by
    ext q
    constructor
    · rintro ⟨x, hx, rfl⟩
      have hv := hsub (hL.trans_lt hx)
      refine ⟨him x hv, ?_⟩
      change C.chart (η x).val ∈ Metric.ball 0 L⁻¹
      rw [Metric.mem_ball, dist_zero_right, hc x hv, norm_poleInversion]
      exact inv_lt_inv₀ (hLpos.trans hx) hLpos |>.mpr hx
    · rintro ⟨hu, hball⟩
      have hn := norm_pos_iff.mpr (show C.chart q.val ≠ 0 from fun hh =>
        q.property (C.chart.injOn (hUs hu) C.pole_mem (hh.trans C.pole_eq_zero.symm)))
      refine ⟨κ q, ?_, A.right_inv hu⟩
      change L < ‖poleInversion (C.chart q.val)‖
      rw [norm_poleInversion, lt_inv_comm₀ hLpos hn]
      simpa using hball
  rw [himage, ← preimage_compl]
  apply Topology.IsInducing.subtypeVal.isCompact_iff.mpr
  have hs : U'ᶜ ⊆ (poleOpen p : Set M) := fun q hq he => hq (he.symm ▸ hp')
  change IsCompact (Subtype.val '' (Subtype.val ⁻¹' U'ᶜ : Set (poleOpen p)))
  have hh : Subtype.val '' (Subtype.val ⁻¹' U'ᶜ : Set (poleOpen p)) = U'ᶜ := by
    ext q
    exact ⟨fun ⟨y, hy, he⟩ => he ▸ hy, fun hq => ⟨⟨q, hs hq⟩, hq, rfl⟩⟩
  rw [hh]
  exact hU'.isClosed_compl.isCompact

end SmoothPoincare.MasterTwo
