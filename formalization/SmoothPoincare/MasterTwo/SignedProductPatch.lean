import DifferentialGeometry.Analysis.Elliptic.Euclidean.MaximumPrinciple

/-! # Signed scalar comparison on a disk times a round sphere patch

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input `9e102441`. The product metric is Euclidean on the base and unit round
in stereographic fibre coordinates. The identification of a physical pole
projection with a solution of this equation is a geometric input.
Selected lead GPT-6.2 Astra/ultra. Actual serving settings unavailable.
-/
noncomputable section

open InnerProductSpace Set Metric
open scoped ContDiff Topology
namespace SmoothPoincare.MasterTwo

abbrev PilotPlane := EuclideanSpace ℝ (Fin 2)
abbrev PilotProductChart := PilotPlane × PilotPlane

/-- The scalar product-metric Laplacian in flat base and stereographic sphere coordinates. -/
def pilotProductLaplacian (f : PilotProductChart → ℝ) (p : PilotProductChart) : ℝ :=
  Laplacian.laplacian (fun x => f (x,p.2)) p.1 +
    ((1 + ‖p.2‖^2)^2 / 4) * Laplacian.laplacian (fun y => f (p.1,y)) p.2

private theorem baseSlice {p : PilotProductChart} {f : PilotProductChart → ℝ}
    (hf : ContDiffAt ℝ 2 f p) : ContDiffAt ℝ 2 (fun x => f (x,p.2)) p.1 :=
  hf.comp p.1 (contDiffAt_id.prodMk contDiffAt_const)

private theorem fibreSlice {p : PilotProductChart} {f : PilotProductChart → ℝ}
    (hf : ContDiffAt ℝ 2 f p) : ContDiffAt ℝ 2 (fun y => f (p.1,y)) p.2 :=
  hf.comp p.2 (contDiffAt_const.prodMk contDiffAt_id)

theorem pilotProductLaplacian_sub {p : PilotProductChart} {f g : PilotProductChart → ℝ}
    (hf : ContDiffAt ℝ 2 f p) (hg : ContDiffAt ℝ 2 g p) :
    pilotProductLaplacian (f-g) p = pilotProductLaplacian f p - pilotProductLaplacian g p := by
  unfold pilotProductLaplacian
  change Laplacian.laplacian ((fun x => f (x,p.2)) - fun x => g (x,p.2)) p.1 +
    _ * Laplacian.laplacian ((fun y => f (p.1,y)) - fun y => g (p.1,y)) p.2 = _
  rw [(baseSlice hf).laplacian_sub (baseSlice hg), (fibreSlice hf).laplacian_sub (fibreSlice hg)]
  ring

private theorem laplacian_base_square (c : ℝ) (p : PilotProductChart) :
    pilotProductLaplacian (fun z => c * ‖z.1‖^2) p = 4 * c := by
  have hs : ContDiffAt ℝ 2 (fun z : PilotPlane => ‖z‖^2) p.1 := contDiffAt_id.norm_sq ℝ
  unfold pilotProductLaplacian
  rw [show Laplacian.laplacian (fun z : PilotPlane => c * ‖z‖ ^ 2) p.1 =
    c * Laplacian.laplacian (fun z : PilotPlane => ‖z‖ ^ 2) p.1 from laplacian_smul c hs]
  simp [laplacian_norm_sq]
  ring

private theorem product_laplacian_nonneg_of_min {p : PilotProductChart} {f : PilotProductChart → ℝ}
    (hf : ContDiffAt ℝ 2 f p) (hm : IsLocalMin f p) : 0 ≤ pilotProductLaplacian f p := by
  have a : IsLocalMin (fun x => f (x,p.2)) p.1 :=
    hm.comp_continuous (continuousAt_id.prodMk continuousAt_const)
  have b : IsLocalMin (fun y => f (p.1,y)) p.2 :=
    hm.comp_continuous (continuousAt_const.prodMk continuousAt_id)
  exact add_nonneg (DifferentialGeometry.Analysis.laplacian_nonneg_of_localMin (baseSlice hf) a)
    (mul_nonneg (by positivity)
      (DifferentialGeometry.Analysis.laplacian_nonneg_of_localMin (fibreSlice hf) b))

/-- Boundary lower bounds propagate across the whole closure. A one-sided
PDE residual costs the disk barrier, which is zero at the chosen base radius. -/
theorem pilotProduct_patch_lowerBound {U : Set PilotProductChart}
    (hU : IsOpen U) (hK : IsCompact (closure U)) {f : PilotProductChart → ℝ}
    (hc : ContinuousOn f (closure U)) (hd : ∀ z ∈ U, ContDiffAt ℝ 2 f z)
    {a B m : ℝ} (hB : 0 ≤ B) (hsize : ∀ z ∈ frontier U, ‖z.1‖^2 ≤ a^2)
    (hL : ∀ z ∈ U, pilotProductLaplacian f z ≤ B)
    (hb : ∀ z ∈ frontier U, m ≤ f z) (z : PilotProductChart) (hz : z ∈ closure U) :
    m - (B / 4) * (a^2 - ‖z.1‖^2) ≤ f z := by
  apply le_of_forall_pos_le_add
  intro ε hε
  let e := ε / (a^2 + 1)
  have he : 0 < e := div_pos hε (by positivity)
  have heq : e * (a^2 + 1) = ε := div_mul_cancel₀ _ (by positivity)
  let c := B / 4 + e
  have hcpos : 0 ≤ c := add_nonneg (div_nonneg hB (by norm_num)) he.le
  let g : PilotProductChart → ℝ := fun x => c * ‖x.1‖^2
  have hg : ContDiff ℝ 2 g := contDiff_const.mul (contDiff_fst.norm_sq ℝ)
  obtain ⟨x, hx, hmin⟩ := hK.exists_isMinOn ⟨z,hz⟩ (hc.sub hg.continuous.continuousOn)
  have hbd : x ∈ frontier U := by
    rw [hU.frontier_eq]
    refine ⟨hx, ?_⟩
    intro hxU
    have hm : IsLocalMin (f-g) x := hmin.isLocalMin (Filter.mem_of_superset
      (hU.mem_nhds hxU) subset_closure)
    have hh := product_laplacian_nonneg_of_min ((hd x hxU).sub hg.contDiffAt) hm
    change 0 ≤ pilotProductLaplacian (f-g) x at hh
    rw [pilotProductLaplacian_sub (hd x hxU) hg.contDiffAt, laplacian_base_square c x] at hh
    dsimp only [c] at hh
    linarith [hL x hxU]
  have hvalue : f x - c * ‖x.1‖^2 ≤ f z - c * ‖z.1‖^2 := hmin hz
  have hcost := mul_le_mul_of_nonneg_left (hsize x hbd) hcpos
  dsimp only [c] at hvalue hcost
  nlinarith only [hvalue,hcost, hb x hbd, heq, he.le, mul_nonneg he.le (sq_nonneg ‖z.1‖)]

/-- Compare a marked harmonic projection with a trial on a proper product patch.
The boundary discrepancy and the one-sided differential residual are independent inputs. -/
theorem pilotProduct_trial_lowerBound {U : Set PilotProductChart}
    (hU : IsOpen U) (hK : IsCompact (closure U)) {f q : PilotProductChart → ℝ}
    (hf : ContinuousOn f (closure U)) (hq : ContinuousOn q (closure U))
    (hdf : ∀ z ∈ U, ContDiffAt ℝ 2 f z) (hdq : ∀ z ∈ U, ContDiffAt ℝ 2 q z)
    {a B e : ℝ} (hB : 0 ≤ B) (hsize : ∀ z ∈ frontier U, ‖z.1‖^2 ≤ a^2)
    (hL : ∀ z ∈ U, pilotProductLaplacian f z = 0)
    (hres : ∀ z ∈ U, -B ≤ pilotProductLaplacian q z)
    (htrace : ∀ z ∈ frontier U, q z - e ≤ f z) (z : PilotProductChart) (hz : z ∈ closure U) :
    q z - e - (B / 4) * (a^2 - ‖z.1‖^2) ≤ f z := by
  have h := pilotProduct_patch_lowerBound (f := f-q) hU hK (hf.sub hq)
    (fun x hx => (hdf x hx).sub (hdq x hx)) hB hsize
    (fun x hx => by rw [pilotProductLaplacian_sub (hdf x hx) (hdq x hx), hL x hx]; linarith [hres x hx])
    (m := -e) (fun x hx => by change -e ≤ f x - q x; linarith [htrace x hx]) z hz
  change -e - _ ≤ f z - q z at h
  linarith only [h]

/-- A physical scalar observed on a finite boundary net, with a verified
one-sided sample error and modulus of continuity on that frontier. -/
theorem pilotProduct_net_lowerBound {U : Set PilotProductChart}
    (hU : IsOpen U) (hK : IsCompact (closure U)) {f : PilotProductChart → ℝ}
    (hc : ContinuousOn f (closure U)) (hd : ∀ z ∈ U, ContDiffAt ℝ 2 f z)
    (hL : ∀ z ∈ U, pilotProductLaplacian f z = 0)
    (net : Finset (frontier U)) (sample : frontier U → ℝ) {m e L η : ℝ} (hLip : 0 ≤ L)
    (hnet : ∀ x ∈ frontier U, ∃ y ∈ net, dist x (y : PilotProductChart) ≤ η)
    (hlow : ∀ y ∈ net, m ≤ sample y) (herr : ∀ y ∈ net, sample y - e ≤ f y)
    (hmod : ∀ x ∈ frontier U, ∀ y ∈ net, f y - f x ≤ L * dist x (y : PilotProductChart))
    (z : PilotProductChart) (hz : z ∈ closure U) : m - e - L*η ≤ f z := by
  obtain ⟨r,hr,hrU⟩ := hK.isBounded.exists_pos_norm_le
  have hrb (x : PilotProductChart) (hx : x ∈ frontier U) : ‖x.1‖ ^ 2 ≤ r^2 :=
    pow_le_pow_left₀ (norm_nonneg _) ((norm_fst_le x).trans (hrU x (frontier_subset_closure hx))) 2
  apply (show m - e - L*η = m - e - L*η - (0/4)*(r^2 - ‖z.1‖^2) by ring).le.trans
  apply pilotProduct_patch_lowerBound hU hK hc hd le_rfl hrb (fun x hx => (hL x hx).le) _ z hz
  intro x hx
  obtain ⟨y,hy,hxy⟩ := hnet x hx
  linarith only [hlow y hy, herr y hy, hmod x hx y hy, mul_le_mul_of_nonneg_left hxy hLip]

end SmoothPoincare.MasterTwo
