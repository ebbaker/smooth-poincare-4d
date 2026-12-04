import SmoothPoincare.Master3.CircleExterior
import DifferentialGeometry.Topology.Manifold.RegularDomain
import DifferentialGeometry.Topology.Manifold.LocalDiffeomorph.Coordinates
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct

/-! # The smooth boundary of the compact circle exterior

For Edward B. Baker III, 4 December 2026 (America/New_York), with OpenAI Codex.
F3-E02 at `0903a26a`. A global regular defining function is quadratic near
the rim and constant outside the radius-two tube.
-/
noncomputable section
open Set Filter Manifold DifferentialGeometry.Topology DifferentialGeometry.Topology.Morse
open scoped Manifold ContDiff Topology
namespace SmoothPoincare.Master3.CircleExterior.Chart
variable {A : SpinCase} (T : Chart A)

private def bump : ContDiffBump (0 : Normal) := ⟨3 / 2,2,by norm_num,by norm_num⟩

private def radialLevel (v : Normal) : ℝ := bump v * (2 - ‖v‖ ^ 2) - 1

private theorem radialLevel_inner {v : Normal} (hv : ‖v‖ ≤ 3/2) :
    radialLevel v = 1 - ‖v‖ ^ 2 := by
  rw [radialLevel,bump.one_of_mem_closedBall (mem_closedBall_zero_iff.mpr hv)]
  ring

private theorem radialLevel_neg {v : Normal} (h : 1 < ‖v‖) : radialLevel v < 0 := by
  by_cases h₂ : ‖v‖ ≤ 3/2
  · rw [radialLevel_inner h₂]; nlinarith
  · unfold radialLevel
    have h₀ := bump.nonneg (x := v)
    have hsign : 2 - ‖v‖ ^ 2 ≤ 0 := by nlinarith [le_of_not_ge h₂]
    linarith [mul_nonpos_of_nonneg_of_nonpos h₀ hsign]

/-- Positive within the removed tube, zero at its rim, and negative on the outside. -/
def definingFunction (x : A.host.Carrier) : ℝ := by
  classical
  exact if h : x ∈ range T.param then radialLevel h.choose.2 else -1

@[simp] private theorem definingFunction_param (q : Model) : T.definingFunction (T.param q) = radialLevel q.2 := by
  classical
  have h : T.param q ∈ range T.param := ⟨q,rfl⟩
  simp only [definingFunction,dite_eq_left h,T.openEmbedding.injective h.choose_spec]

private theorem definingFunction_of_not_mem {x : A.host.Carrier} (hx : x ∉ range T.param) :
    T.definingFunction x = -1 := by classical simp [definingFunction,hx]

theorem definingFunction_smooth : ContMDiff (𝓡 4) 𝓘(ℝ,ℝ) ∞ T.definingFunction := by
  intro x
  by_cases h : x ∈ range T.param
  · obtain ⟨q,rfl⟩ := h
    apply (T.localDiffeomorph q).contMDiffAt_of_comp
    have hs : ContDiff ℝ ∞ radialLevel := (bump.contDiff.mul (contDiff_const.sub (contDiff_norm_sq ℝ))).sub contDiff_const
    exact ((hs.contMDiff.comp contMDiff_snd).congr T.definingFunction_param).contMDiffAt
  · let S := T.param '' (univ ×ˢ Metric.closedBall (0 : Normal) 2)
    have hS : IsClosed S := ((isCompact_univ.prod (isCompact_closedBall (0 : Normal) 2)).image T.param.continuous).isClosed
    have hx : x ∈ Sᶜ := fun ⟨q,_,hq⟩ => h ⟨q,hq⟩
    apply (contMDiffAt_const (c := (-1 : ℝ))).congr_of_eventuallyEq
    filter_upwards [hS.isOpen_compl.mem_nhds hx] with y hy
    by_cases hy' : y ∈ range T.param
    · obtain ⟨q,rfl⟩ := hy'
      have far : 2 ≤ ‖q.2‖ := le_of_not_gt (fun hl => hy ⟨q,⟨mem_univ _,mem_closedBall_zero_iff.mpr hl.le⟩,rfl⟩)
      rw [T.definingFunction_param,radialLevel,bump.zero_of_le_dist (by simpa [bump] using far)]
      norm_num
    · exact T.definingFunction_of_not_mem hy'

theorem sublevel_eq_exterior : {x | T.definingFunction x ≤ 0} = T.exterior := by
  ext x
  by_cases hx : x ∈ range T.param
  · obtain ⟨q,rfl⟩ := hx
    rw [T.param_mem_exterior]
    change T.definingFunction (T.param q) ≤ 0 ↔ _
    rw [T.definingFunction_param]
    by_cases hi : ‖q.2‖ ≤ 1
    · rw [radialLevel_inner (by linarith : ‖q.2‖ ≤ 3/2)]
      constructor <;> intro h <;> nlinarith [norm_nonneg q.2]
    · exact iff_of_true (radialLevel_neg (lt_of_not_ge hi)).le (le_of_not_ge hi)
  · exact iff_of_true (by change T.definingFunction x ≤ 0; rw [T.definingFunction_of_not_mem hx]; norm_num)
      (fun ⟨q,_,hq⟩ => hx ⟨q,hq⟩)

theorem zeroLevel_eq_rim : {x | T.definingFunction x = 0} = range (fun q => (T.rim q : A.host.Carrier)) := by
  ext x
  constructor
  · intro hz
    by_cases hx : x ∈ range T.param
    · obtain ⟨⟨z,v⟩,rfl⟩ := hx
      change T.definingFunction (T.param (z,v)) = 0 at hz
      rw [T.definingFunction_param] at hz
      have hle : ‖v‖ ≤ 1 := le_of_not_gt (fun h => (radialLevel_neg h).ne hz)
      rw [radialLevel_inner (by linarith : ‖v‖ ≤ 3/2)] at hz
      have hn : ‖v‖ = 1 := by nlinarith [norm_nonneg v]
      exact ⟨(z,⟨v,mem_sphere_zero_iff_norm.mpr hn⟩),T.rim_apply _⟩
    · change T.definingFunction x = 0 at hz
      rw [T.definingFunction_of_not_mem hx] at hz; norm_num at hz
  · rintro ⟨q,rfl⟩
    change T.definingFunction (T.rim q) = 0
    rw [T.rim_apply,T.definingFunction_param,radialLevel_inner (by rw [mem_sphere_zero_iff_norm.mp q.2.2]; norm_num),
      mem_sphere_zero_iff_norm.mp q.2.2]; norm_num

/-- The radial derivative of the global defining function never vanishes on its zero level. -/
theorem definingFunction_regular (x : A.host.Carrier) (hx : T.definingFunction x = 0) :
    ¬ IsCriticalPointAt (𝓡 4) T.definingFunction x := by
  obtain ⟨⟨z,y⟩,rfl⟩ := T.zeroLevel_eq_rim ▸ (show x ∈ {a | T.definingFunction a = 0} from hx)
  let curve := fun t : ℝ => T.param (z, t • (y : Normal))
  have hs : ContMDiff 𝓘(ℝ,ℝ) (𝓡 4) ∞ curve :=
    T.smooth.comp (contMDiff_const.prodMk (contMDiff_id.smul contMDiff_const))
  have he : T.definingFunction ∘ curve =ᶠ[𝓝 (1 : ℝ)] (fun t => 1 - t ^ 2) := by
    filter_upwards [(isOpen_Ioo.mem_nhds (show (1:ℝ) ∈ Ioo 0 (3/2) by constructor <;> norm_num))] with t ht
    have hn : ‖t • (y : Normal)‖ = t := by
      rw [norm_smul,Real.norm_eq_abs,abs_of_pos ht.1,mem_sphere_zero_iff_norm.mp y.2,mul_one]
    change T.definingFunction (T.param (z,t • (y : Normal))) = _
    rw [T.definingFunction_param,radialLevel_inner (by rw [hn]; exact ht.2.le),hn]
  have hp : curve 1 = (T.rim (z,y) : A.host.Carrier) := by rw [T.rim_apply]; simp [curve]
  intro hc
  change mfderiv (𝓡 4) 𝓘(ℝ,ℝ) T.definingFunction (T.rim (z,y) : A.host.Carrier) = 0 at hc
  have chain := mfderiv_comp (1 : ℝ) (T.definingFunction_smooth.mdifferentiable (by simp) _) (hs.mdifferentiable (by simp) _)
  rw [hp,hc] at chain
  have der := ((hasDerivAt_const (1:ℝ) (1:ℝ)).sub ((hasDerivAt_id (1:ℝ)).pow 2)).congr_of_eventuallyEq he
  have hz := DFunLike.congr_fun chain (1:ℝ)
  rw [mfderiv_eq_fderiv,der.hasFDerivAt.fderiv] at hz
  norm_num at hz
  change (1 : ℝ) • (-2 : ℝ) = 0 at hz
  norm_num at hz

/-- The actual compact exterior admits smooth half-space charts. Its inclusion
has bijective derivative up to the rim, and its manifold boundary is exactly
the parametrized unit rim. -/
theorem exteriorManifoldWithBoundary :
    ∃ C : ChartedSpace (EuclideanHalfSpace 4) T.exterior, let _ := C
      IsManifold (𝓡∂ 4) ∞ T.exterior ∧
      ContMDiff (𝓡∂ 4) (𝓡 4) ∞ (Subtype.val : T.exterior → A.host.Carrier) ∧
      (∀ x : T.exterior, Function.Bijective (mfderiv (𝓡∂ 4) (𝓡 4) (Subtype.val : T.exterior → A.host.Carrier) x)) ∧
      ∀ x : T.exterior, (𝓡∂ 4).IsBoundaryPoint x ↔ x.1 ∈ range (fun q => (T.rim q : A.host.Carrier)) := by
  obtain ⟨n,hn,C,hm,hs,hd,hb⟩ := exists_isManifold_sublevel T.definingFunction 0 T.definingFunction_smooth T.definingFunction_regular
  have hdim : n = 3 := by simp at hn; omega
  subst n
  rw [← T.zeroLevel_eq_rim,← T.sublevel_eq_exterior]
  exact ⟨C,hm,hs,hd,hb⟩

end SmoothPoincare.Master3.CircleExterior.Chart
