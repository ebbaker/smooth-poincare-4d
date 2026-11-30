import SmoothPoincare.MasterTwo.CovariantHodge
import Mathlib.LinearAlgebra.QuadraticForm.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Module
import Mathlib.Tactic.NormNum

/-! # The normalized Hodge star in a real covariant four-fibre

Prepared for Edward B. Baker III, 29 November 2026, with OpenAI Codex assistance.
The positive dual metric supplies an orthonormal covector basis. The actual star
exchanges the complementary degree-two basis vectors, with the sign of their
concatenation and the supplied volume evaluated on the top basis vector.
This is fibrewise linear algebra over ℝ.
-/

noncomputable section

open Module exteriorPower Set Set.powersetCard

namespace SmoothPoincare.MasterTwo

private theorem poleCovector_finrank : finrank ℝ PoleCovector = 4 := by
  simp [PoleCovector, PoleModel]

private theorem exists_metric_basis (g : PoleFibreScale) :
    ∃ b : Basis (Fin 4) ℝ PoleCovector,
      ∀ i j, g.dualMetric (b i) (b j) = if j = i then 1 else 0 := by
  let : Invertible (2 : ℝ) := invertibleOfNonzero (by norm_num)
  obtain ⟨b, hb⟩ := LinearMap.BilinForm.exists_orthogonal_basis
    (LinearMap.BilinForm.isSymm_iff.mp ⟨g.symmetric⟩)
  have hpos (i : Fin (finrank ℝ PoleCovector)) : 0 < g.dualMetric (b i) (b i) :=
    g.positive _ (b.ne_zero i)
  let u (i : Fin (finrank ℝ PoleCovector)) : ℝˣ :=
    (Units.mk0 (Real.sqrt (g.dualMetric (b i) (b i)))
      (Real.sqrt_pos.2 (hpos i)).ne')⁻¹
  let c := b.unitsSMul u
  have hc (i j : Fin (finrank ℝ PoleCovector)) :
      g.dualMetric (c i) (c j) = if j = i then 1 else 0 := by
    simp only [c, Basis.unitsSMul_apply, Units.smul_def,
      LinearMap.BilinForm.smul_left, LinearMap.BilinForm.smul_right]
    by_cases h : j = i
    · subst j
      rw [ite_eq_left rfl]
      change (√(g.dualMetric (b i) (b i)))⁻¹ *
        ((√(g.dualMetric (b i) (b i)))⁻¹ * g.dualMetric (b i) (b i)) = 1
      field_simp [(Real.sqrt_pos.2 (hpos i)).ne']
      simpa only [pow_two] using (Real.sq_sqrt (hpos i).le).symm
    · simp [h, hb (Ne.symm h)]
  exact ⟨c.reindex (finCongr poleCovector_finrank), fun i j => by
    simpa only [Basis.reindex_apply, (finCongr poleCovector_finrank).symm.injective.eq_iff] using
      hc ((finCongr poleCovector_finrank).symm i) ((finCongr poleCovector_finrank).symm j)⟩

private theorem exteriorMetric_basis
    (g : PoleFibreScale) (b : Basis (Fin 4) ℝ PoleCovector)
    (hb : ∀ i j, g.dualMetric (b i) (b j) = if j = i then 1 else 0)
    {n : ℕ} (I : powersetCard (Fin 4) n) :
    g.dualMetric.exteriorPower n (b.exteriorPower n I) = (b.exteriorPower n).dualBasis I := by
  classical
  have hdual (i : Fin 4) : g.dualMetric (b i) = b.dualBasis i := by
    apply b.ext
    intro j
    rw [hb, b.dualBasis_apply_self]
  unfold LinearMap.BilinForm.exteriorPower
  rw [LinearMap.comp_apply, basis_apply, map_apply_ιMulti_family]
  simp only [Function.comp_def, hdual]
  rw [← basis_apply, pairingDual_apply_dualBasis_exteriorPower]

private theorem metric_top_vector
    (g : PoleFibreScale) (b : Basis (Fin 4) ℝ PoleCovector)
    (hb : ∀ i j, g.dualMetric (b i) (b j) = if j = i then 1 else 0) :
    g.volume b.topVector * g.volume b.topVector = 1 := by
  have hnorm :
      g.dualMetric.exteriorPower (finrank ℝ PoleCovector) b.topVector b.topVector = 1 := by
    unfold Basis.topVector
    rw [exteriorMetric_basis g b hb, Basis.dualBasis_apply_self, ite_eq_left rfl]
  have htop : b.topVector = g.volume b.topVector • g.volume.symm 1 := by
    apply g.volume.injective
    simp
  calc
    _ = g.dualMetric.exteriorPower (finrank ℝ PoleCovector)
        (g.volume b.topVector • g.volume.symm 1) (g.volume b.topVector • g.volume.symm 1) := by
      rw [LinearMap.BilinForm.smul_left, LinearMap.BilinForm.smul_right, g.volume_unit, mul_one]
    _ = 1 := by rw [← htop, hnorm]

private abbrev PairIndex := powersetCard (Fin 4) 2

private def complementPair : PairIndex ≃ PairIndex :=
  powersetCard.compl (by decide : 2 + 2 = Fintype.card (Fin 4))

private theorem complementPair_twice (I : PairIndex) : complementPair (complementPair I) = I := by
  apply Subtype.ext
  exact compl_compl I.val

private theorem complementPair_symm (I : PairIndex) : complementPair.symm I = complementPair I := by
  apply complementPair.injective
  rw [complementPair.apply_symm_apply, complementPair_twice]

private theorem star_wedge (g : PoleFibreScale) (η : CovariantPoleTensor) :
    g.dualMetric.exteriorPower 2 (g.star η) =
      wedgePairing g.volume (show 2 + 2 = finrank ℝ PoleCovector by rw [poleCovector_finrank]) η := by
  unfold PoleFibreScale.star
  rw [hodgeStar_apply]
  exact (LinearEquiv.ofBijective _ (g.dualMetric.bijective_exteriorPower 2 g.nonsingular)).apply_symm_apply _

/-- In degree two the six indexed wedges form three complementary pairs. The
actual star multiplies each entry by the signed, normalized top volume before
sending it to the other entry. -/
private theorem star_basis
    (g : PoleFibreScale) (b : Basis (Fin 4) ℝ PoleCovector)
    (hb : ∀ i j, g.dualMetric (b i) (b j) = if j = i then 1 else 0) (I : PairIndex) :
    g.star (b.exteriorPower 2 I) =
      g.volume b.topVector • (powersetCard.sign I • b.exteriorPower 2 (complementPair I)) := by
  classical
  apply (g.dualMetric.bijective_exteriorPower 2 g.nonsingular).injective
  rw [star_wedge, wedgePairing_eq_apply_topVector_smul g.volume _ b]
  simp only [LinearMap.smul_apply, LinearEquiv.coe_coe, LinearEquiv.trans_apply,
    Basis.repr_self, Basis.repr_symm_single, one_smul, Basis.groupSMul_apply,
    map_smul, map_zsmul_unit, exteriorMetric_basis g b hb]
  change g.volume b.topVector • (powersetCard.sign I •
    ((b.exteriorPower 2).dualBasis.reindex complementPair) I) = _
  rw [Basis.reindex_apply, complementPair_symm]

private theorem wedgePairing_basis_comm (g : PoleFibreScale) (b : Basis (Fin 4) ℝ PoleCovector)
    (I J : PairIndex) :
    wedgePairing g.volume (show 2 + 2 = finrank ℝ PoleCovector by rw [poleCovector_finrank])
      (b.exteriorPower 2 I) (b.exteriorPower 2 J) =
    wedgePairing g.volume (show 2 + 2 = finrank ℝ PoleCovector by rw [poleCovector_finrank])
      (b.exteriorPower 2 J) (b.exteriorPower 2 I) := by
  suffices wedge ℝ PoleCovector 2 2 (b.exteriorPower 2 I) (b.exteriorPower 2 J) =
      wedge ℝ PoleCovector 2 2 (b.exteriorPower 2 J) (b.exteriorPower 2 I) by
    simp only [LinearMap.compr₂_apply, this]
  apply Subtype.ext
  simp only [DirectSum.gMulLHom_apply_apply, SetLike.coe_gMul, basis_apply,
    ιMulti_family_apply_coe, ExteriorAlgebra.ιMulti_family]
  have hsign : (-1 : ℤˣ) ^ (2 * 2) = 1 := by decide
  simpa only [hsign, one_smul] using ExteriorAlgebra.ιMulti_mul_ιMulti_anticomm ℝ
    ((b : Fin 4 → PoleCovector) ∘ powersetCard.ofFinEmbEquiv.symm I)
    ((b : Fin 4 → PoleCovector) ∘ powersetCard.ofFinEmbEquiv.symm J)

/-- Interchanging the two degree-two blocks leaves their wedge sign unchanged. -/
private theorem star_basis_sign_complement
    (g : PoleFibreScale) (b : Basis (Fin 4) ℝ PoleCovector)
    (hb : ∀ i j, g.dualMetric (b i) (b j) = if j = i then 1 else 0) (I : PairIndex) :
    powersetCard.sign I = powersetCard.sign (complementPair I) := by
  have hval (K : PairIndex) :
      wedgePairing g.volume
        (show 2 + 2 = finrank ℝ PoleCovector by rw [poleCovector_finrank])
        (b.exteriorPower 2 K) (b.exteriorPower 2 (complementPair K)) =
      g.volume b.topVector * ((powersetCard.sign K : ℤ) : ℝ) := by
    have h := DFunLike.congr_fun (star_wedge g (b.exteriorPower 2 K))
      (b.exteriorPower 2 (complementPair K))
    rw [star_basis g b hb K, map_smul, map_zsmul_unit, exteriorMetric_basis g b hb] at h
    rw [← h]
    simp [smul_eq_mul, Units.smul_def, zsmul_eq_mul]
  have h := wedgePairing_basis_comm g b I (complementPair I)
  have hrev := hval (complementPair I)
  rw [complementPair_twice] at hrev
  rw [hval I, hrev] at h
  have hvol := metric_top_vector g b hb
  have hne : g.volume b.topVector ≠ 0 := by
    intro hzero
    simp [hzero] at hvol
  have hcast : ((powersetCard.sign I : ℤ) : ℝ) = ((powersetCard.sign (complementPair I) : ℤ) : ℝ) :=
    mul_left_cancel₀ hne h
  exact Units.ext (Int.cast_injective hcast)

/-- The Hodge star at any positive normalized pole scale is an involution. -/
theorem PoleFibreScale.star_star (g : PoleFibreScale) (η : CovariantPoleTensor) :
    g.star (g.star η) = η := by
  obtain ⟨b, hb⟩ := exists_metric_basis g
  have h : g.star.toLinearMap.comp g.star.toLinearMap = LinearMap.id := by
    apply (b.exteriorPower 2).ext
    intro I
    change g.star (g.star (b.exteriorPower 2 I)) = b.exteriorPower 2 I
    rw [star_basis g b hb I, map_smul, map_zsmul_unit, star_basis g b hb (complementPair I),
      complementPair_twice, ← star_basis_sign_complement g b hb I]
    rw [smul_comm (powersetCard.sign I), ← mul_smul, metric_top_vector g b hb, one_smul,
      ← mul_smul, Int.units_mul_self, one_smul]
  exact DFunLike.congr_fun h η

/-- The self-dual coefficient fibre in the supplied scale. -/
def PoleFibreScale.positiveResidue (g : PoleFibreScale) :
    Submodule ℝ CovariantPoleTensor :=
  LinearMap.ker (g.star.toLinearMap - LinearMap.id)

theorem PoleFibreScale.mem_positiveResidue (g : PoleFibreScale) (η : CovariantPoleTensor) :
    η ∈ g.positiveResidue ↔ g.star η = η := by
  simp [PoleFibreScale.positiveResidue, LinearMap.mem_ker, sub_eq_zero]

private theorem residue_isCompl (g : PoleFibreScale) :
    IsCompl g.positiveResidue g.negativeResidue := by
  constructor
  · rw [Submodule.disjoint_def]
    intro η hplus hminus
    rw [g.mem_positiveResidue] at hplus
    rw [g.mem_negativeResidue, hplus] at hminus
    have h : (2 : ℝ) • η = 0 := by
      rw [two_smul]
      nth_rw 1 [hminus]
      exact neg_add_cancel η
    exact (smul_eq_zero.mp h).resolve_left (by norm_num)
  · rw [codisjoint_iff, Submodule.eq_top_iff']
    intro η
    refine Submodule.mem_sup.mpr
      ⟨(2 : ℝ)⁻¹ • (η + g.star η), ?_, (2 : ℝ)⁻¹ • (η - g.star η), ?_, ?_⟩
    · rw [g.mem_positiveResidue, map_smul, map_add, g.star_star, add_comm]
    · rw [g.mem_negativeResidue, map_smul, map_sub, g.star_star]
      calc
        _ = (2 : ℝ)⁻¹ • -(η - g.star η) := by rw [neg_sub]
        _ = _ := smul_neg _ _
    · module

/-- Each complementary pair has exactly one index containing zero. These are
the three such indices, giving one representative of each pair. -/
private def pairAtZero (i : Fin 3) : PairIndex :=
  ⟨{0, i.succ}, by
    change (insert 0 ({i.succ} : Finset (Fin 4))).card = 2
    rw [Finset.card_insert_of_notMem (by simpa only [Finset.mem_singleton] using
      (Fin.succ_ne_zero i).symm), Finset.card_singleton]⟩

private theorem zero_mem_pairAtZero (i : Fin 3) : 0 ∈ pairAtZero i := by
  change (0 : Fin 4) ∈ ({0, i.succ} : Finset (Fin 4))
  simp

private theorem pairAtZero_injective : Function.Injective pairAtZero := by
  intro i j h
  have hm : i.succ ∈ pairAtZero i := by
    change i.succ ∈ ({0, i.succ} : Finset (Fin 4))
    simp
  rw [h] at hm
  change i.succ ∈ ({0, j.succ} : Finset (Fin 4)) at hm
  exact Fin.succ_injective _ (by simpa only [Finset.mem_insert, Finset.mem_singleton,
    Fin.succ_ne_zero, false_or] using hm)

private theorem pairAtZero_ne_complement (i j : Fin 3) :
    pairAtZero i ≠ complementPair (pairAtZero j) := by
  intro h
  have hm := zero_mem_pairAtZero i
  rw [h] at hm
  exact (powersetCard.mem_compl.mp hm) (zero_mem_pairAtZero j)

private theorem independent_chiral_vectors
    (g : PoleFibreScale) (b : Basis (Fin 4) ℝ PoleCovector)
    (hb : ∀ i j, g.dualMetric (b i) (b j) = if j = i then 1 else 0) (ε : ℝ) :
    LinearIndependent ℝ (fun i : Fin 3 => b.exteriorPower 2 (pairAtZero i) +
      ε • g.star (b.exteriorPower 2 (pairAtZero i))) := by
  classical
  let D i := (b.exteriorPower 2).dualBasis (pairAtZero i)
  have hEval (i j : Fin 3) : D i (b.exteriorPower 2 (pairAtZero j) +
      ε • g.star (b.exteriorPower 2 (pairAtZero j))) = if j = i then 1 else 0 := by
    simp only [D, map_add, map_smul, star_basis g b hb, map_zsmul_unit,
      Basis.dualBasis_apply_self, (pairAtZero_ne_complement i j).symm,
      pairAtZero_injective.eq_iff, ite_false, smul_zero, add_zero]
  exact LinearIndependent.of_pairwise_dual_eq_zero_one _ D
    (fun i j h => (hEval i j).trans (ite_eq_right (Ne.symm h))) fun i =>
      (hEval i i).trans (ite_eq_left rfl)

private theorem chiral_rank_sum (g : PoleFibreScale) :
    finrank ℝ g.positiveResidue = 3 ∧ finrank ℝ g.negativeResidue = 3 := by
  obtain ⟨b, hb⟩ := exists_metric_basis g
  let v (i : Fin 3) := b.exteriorPower 2 (pairAtZero i)
  let vp (i : Fin 3) : g.positiveResidue :=
    ⟨v i + g.star (v i), by
      rw [g.mem_positiveResidue, map_add, g.star_star, add_comm]⟩
  let vm (i : Fin 3) : g.negativeResidue :=
    ⟨v i - g.star (v i), by
      rw [g.mem_negativeResidue, map_sub, g.star_star, neg_sub]⟩
  have hp : LinearIndependent ℝ vp :=
    LinearIndependent.of_comp g.positiveResidue.subtype <| by
      simpa only [Function.comp_def, vp, v, Submodule.subtype_apply, one_smul] using
        independent_chiral_vectors g b hb 1
  have hm : LinearIndependent ℝ vm :=
    LinearIndependent.of_comp g.negativeResidue.subtype <| by
      convert independent_chiral_vectors g b hb (-1) using 1
      ext i : 1
      change v i - g.star (v i) = v i + (-1 : ℝ) • g.star (v i)
      rw [sub_eq_add_neg]
      exact congrArg (v i + ·) (neg_one_smul ℝ (g.star (v i))).symm
  have hsum := Submodule.finrank_add_eq_of_isCompl (residue_isCompl g)
  have hdim : finrank ℝ CovariantPoleTensor = 6 := by
    rw [exteriorPower.finrank_eq, poleCovector_finrank]
    decide
  rw [hdim] at hsum
  have hlowp : 3 ≤ finrank ℝ g.positiveResidue := hp.fintype_card_le_finrank
  have hlowm : 3 ≤ finrank ℝ g.negativeResidue := hm.fintype_card_le_finrank
  omega

/-- The positive eigenspace of the normalized star has real dimension three. -/
theorem PoleFibreScale.finrank_positiveResidue (g : PoleFibreScale) :
    finrank ℝ g.positiveResidue = 3 :=
  (chiral_rank_sum g).1

/-- The existing negative residue fibre has real dimension three. -/
theorem PoleFibreScale.finrank_negativeResidue (g : PoleFibreScale) :
    finrank ℝ g.negativeResidue = 3 :=
  (chiral_rank_sum g).2

/-- The fixed-scale star on the continuous covariant two-form fibre is an involution. -/
theorem PoleFibreScale.formStar_formStar (g : PoleFibreScale) (α : PoleTwoForm) :
    g.formStar (g.formStar α) = α := by
  obtain ⟨η, rfl⟩ := (covariantExteriorBridge PoleModel 2).surjective α
  rw [g.formStar_bridge, g.formStar_bridge, g.star_star]

/-- The positive eigenspace on continuous covariant two-forms. -/
def PoleFibreScale.positiveForms (g : PoleFibreScale) : Submodule ℝ PoleTwoForm :=
  LinearMap.ker (g.formStar.toContinuousLinearMap.toLinearMap - LinearMap.id)

/-- The negative eigenspace on continuous covariant two-forms. -/
def PoleFibreScale.negativeForms (g : PoleFibreScale) : Submodule ℝ PoleTwoForm :=
  LinearMap.ker (g.formStar.toContinuousLinearMap.toLinearMap + LinearMap.id)

theorem PoleFibreScale.mem_positiveForms (g : PoleFibreScale) (α : PoleTwoForm) :
    α ∈ g.positiveForms ↔ g.formStar α = α := by
  simp [PoleFibreScale.positiveForms, LinearMap.mem_ker, sub_eq_zero]

theorem PoleFibreScale.mem_negativeForms (g : PoleFibreScale) (α : PoleTwoForm) :
    α ∈ g.negativeForms ↔ g.formStar α = -α := by
  simp [PoleFibreScale.negativeForms, LinearMap.mem_ker, add_eq_zero_iff_eq_neg]

/-- The continuous positive eigenspace has real dimension three. -/
theorem PoleFibreScale.finrank_positiveForms (g : PoleFibreScale) :
    finrank ℝ g.positiveForms = 3 := by
  let e := covariantExteriorBridge PoleModel 2
  have he : g.positiveResidue.map e.toLinearMap = g.positiveForms := by
    ext α
    obtain ⟨η, rfl⟩ := e.surjective α
    rw [Submodule.mem_map_equiv, e.symm_apply_apply, g.mem_positiveResidue, g.mem_positiveForms,
      g.formStar_bridge, e.injective.eq_iff]
  rw [← he, ← (Submodule.equivMapOfInjective e.toLinearMap e.injective
    g.positiveResidue).finrank_eq, g.finrank_positiveResidue]

/-- The continuous negative eigenspace has real dimension three. -/
theorem PoleFibreScale.finrank_negativeForms (g : PoleFibreScale) :
    finrank ℝ g.negativeForms = 3 := by
  let e := covariantExteriorBridge PoleModel 2
  have he : g.negativeResidue.map e.toLinearMap = g.negativeForms := by
    ext α
    obtain ⟨η, rfl⟩ := e.surjective α
    rw [Submodule.mem_map_equiv, e.symm_apply_apply, g.mem_negativeForms]
    exact (g.formStar_negative_iff η).symm
  rw [← he, ← (Submodule.equivMapOfInjective e.toLinearMap e.injective
    g.negativeResidue).finrank_eq, g.finrank_negativeResidue]

end SmoothPoincare.MasterTwo
