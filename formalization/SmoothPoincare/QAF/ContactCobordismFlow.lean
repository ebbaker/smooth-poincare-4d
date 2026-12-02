import SmoothPoincare.QAF.ContactCobordismLiouville
import SmoothPoincare.MasterTwo.TrianglePullback
import DifferentialGeometry.Analysis.ODE.Flow.CompactSupport

/-! # Primitive transport along the actual Liouville velocity

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
QAF-F-E06 and M2F-02-E13, checkout `da84286b`. Actual serving model and effort
are unavailable. The proof uses exterior-derivative naturality on a smooth
spacetime parametrization and solves the resulting scalar equation.
-/

noncomputable section

open ContinuousAlternatingMap DifferentialGeometry Filter Manifold Metric Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold Topology

namespace SmoothPoincare.QAF

set_option backward.isDefEq.respectTransparency false

private theorem extDeriv_one_apply {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (B : E → E [⋀^Fin 1]→L[ℝ] ℝ) (z u v : E) :
    extDeriv B z ![u, v] = fderiv ℝ B z u ![v] - fderiv ℝ B z v ![u] := by
  rw [extDeriv, alternatizeUncurryFin_apply, Fin.sum_univ_two]
  have hu : (0 : Fin 2).removeNth (![u, v] : Fin 2 → E) = ![v] := by
    funext i
    fin_cases i
    rfl
  have hv : (1 : Fin 2).removeNth (![u, v] : Fin 2 → E) = ![u] := by
    funext i
    fin_cases i
    rfl
  rw [hu, hv]
  simp [sub_eq_add_neg]

private theorem exp_transport {l r t₀ t : ℝ} {f : ℝ → ℝ}
    (ht₀ : t₀ ∈ Ioo l r) (ht : t ∈ Ioo l r)
    (h : ∀ s ∈ Ioo l r, HasDerivAt f (f s) s) :
    f t = Real.exp (t - t₀) * f t₀ := by
  let g (s : ℝ) := Real.exp (-s) * f s
  have hg (s : ℝ) (hs : s ∈ Ioo l r) : HasDerivAt g 0 s := by
    convert ((hasDerivAt_id s).neg.exp.mul (h s hs)) using 1
    · rfl
    · dsimp
      ring
  have he := isOpen_Ioo.eqOn_of_deriv_eq (convex_Ioo l r).isPreconnected
    (fun s hs => (hg s hs).differentiableAt.differentiableWithinAt)
    (differentiableOn_const (g t₀)) (fun s hs => by rw [(hg s hs).deriv, deriv_const]) ht₀
    (show g t₀ = g t₀ from rfl) ht
  change Real.exp (-t) * f t = Real.exp (-t₀) * f t₀ at he
  calc
    f t = Real.exp t * (Real.exp (-t) * f t) := by
      rw [← mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, one_mul]
    _ = Real.exp (t - t₀) * f t₀ := by
      rw [he, ← mul_assoc, ← Real.exp_add, sub_eq_add_neg]

variable {E H N K : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace N] [ChartedSpace H N]
  {J : ModelWithCorners ℝ E H} [IsManifold J ∞ N] [BoundarylessManifold J N]
  [NormedAddCommGroup K] [NormedSpace ℝ K]

local notation "IS" => 𝓘(ℝ, ℝ × K)
local notation "IK" => 𝓘(ℝ, K)

/-- The full primitive pullback vanishes on the time direction. -/
theorem liouville_timePullback_eq_zero
    (α : DifferentialForm J N 1) (Z : (x : N) → TangentSpace J x)
    (hZ : ∀ x w, α x ![w] = α.exteriorDerivative x ![Z x, w])
    (Φ : ℝ × K → N) (t : ℝ) (x : K)
    (hvelocity : mfderiv IS J Φ (t, x) (1, 0) = Z (Φ (t, x))) :
    coordinatePullback α Φ (t, x) ![((1 : ℝ), (0 : K))] = 0 := by
  let L := mfderiv IS J Φ (t, x)
  have h : L ∘ ![((1 : ℝ), (0 : K))] = ![Z (Φ (t, x))] := by
    funext i
    fin_cases i
    exact hvelocity
  change α (Φ (t, x)) (L ∘ ![(1, 0)]) = 0
  rw [h, hZ]
  exact (α.exteriorDerivative (Φ (t, x))).map_eq_zero_of_eq _
    (i := (0 : Fin 2)) (j := 1) rfl (by decide)

/-- Evaluate the differential-form pullback by a smooth spacetime map in the
spatial direction. Its time derivative is determined by the primitive
contraction equation and the actual velocity of the map. -/
theorem hasDerivAt_liouville_spatialPullback
    (α : DifferentialForm J N 1) (Z : (x : N) → TangentSpace J x)
    (hZ : ∀ x w, α x ![w] = α.exteriorDerivative x ![Z x, w])
    (Φ : ℝ × K → N) {l r : ℝ} {U : Set K} (hU : IsOpen U)
    (hΦ : ContMDiffOn IS J ∞ Φ (Ioo l r ×ˢ U))
    (hvelocity : ∀ t ∈ Ioo l r, ∀ y ∈ U, mfderiv IS J Φ (t, y) (1, 0) = Z (Φ (t, y)))
    {t : ℝ} (ht : t ∈ Ioo l r) {x : K} (hx : x ∈ U) (v : K) :
    HasDerivAt (fun s => coordinatePullback α Φ (s, x) ![((0 : ℝ), v)])
      (coordinatePullback α Φ (t, x) ![((0 : ℝ), v)]) t := by
  let B := coordinatePullback α Φ
  have hO : IsOpen (Ioo l r ×ˢ U) := isOpen_Ioo.prod hU
  obtain ⟨hsmooth, hnatural⟩ := coordinatePullback_germ α hO hΦ
    (show (t, x) ∈ Ioo l r ×ˢ U from ⟨ht, hx⟩)
  let D := mfderiv IS J Φ (t, x)
  have hmix : extDeriv B (t, x) ![((1 : ℝ), (0 : K)), (0, v)] = B (t, x) ![(0, v)] := by
    rw [hnatural]
    have h₁ : D ∘ ![((1 : ℝ), (0 : K)), (0, v)] = ![Z (Φ (t, x)), D (0, v)] := by
      funext i
      fin_cases i
      · exact hvelocity t ht x hx
      · rfl
    have h₂ : D ∘ ![((0 : ℝ), v)] = ![D (0, v)] := by
      funext i
      fin_cases i
      rfl
    change α.exteriorDerivative (Φ (t, x)) (D ∘ ![(1, 0), (0, v)]) =
      α (Φ (t, x)) (D ∘ ![(0, v)])
    rw [h₁, h₂, hZ]
  have hvanish (z : K) (hz : z ∈ U) : B (t, z) ![(1, 0)] = 0 :=
    liouville_timePullback_eq_zero α Z hZ Φ t z (hvelocity t ht z hz)
  let P : ℝ × K → ℝ := fun z => B z ![(1, 0)]
  let ev (w : ℝ × K) : ((ℝ × K) [⋀^Fin 1]→L[ℝ] ℝ) →L[ℝ] ℝ :=
    (ContinuousMultilinearMap.apply ℝ (fun _ : Fin 1 => ℝ × K) ℝ ![w]).comp
      (toContinuousMultilinearMapCLM ℝ)
  have hPv : fderiv ℝ B (t, x) (0, v) ![(1, 0)] = 0 := by
    have hd : HasDerivAt (fun s : ℝ => P (t, x + s • v))
        (fderiv ℝ B (t, x) (0, v) ![(1, 0)]) 0 := by
      have hline : HasDerivAt (fun s : ℝ => (t, x + s • v)) (0, v) 0 :=
        (hasDerivAt_const _ _).prodMk ((hasDerivAt_const _ _).add ((hasDerivAt_id 0).smul_const v))
          |>.congr_deriv (by simp)
      have hB := (ev (1, 0)).hasFDerivAt.comp (t, x)
        (hsmooth.differentiableAt (by simp)).hasFDerivAt
      have heq : (t, x + (0 : ℝ) • v) = (t, x) := by simp
      have hB' : HasFDerivAt (fun z => P z) ((ev (1, 0)).comp (fderiv ℝ B (t, x)))
          (t, x + (0 : ℝ) • v) := by
        rw [heq]
        exact hB
      exact hB'.comp_hasDerivAt 0 hline
    have hzero : (fun s : ℝ => P (t, x + s • v)) =ᶠ[𝓝 0] fun _ => 0 := by
      have hpre := (continuous_const.add (continuous_id.smul continuous_const) :
        Continuous (fun s : ℝ => x + s • v)).continuousAt (x := 0)
      filter_upwards [hpre.preimage_mem_nhds (by simpa using hU.mem_nhds hx)] with s hs
      exact hvanish _ hs
    exact (hd.congr_of_eventuallyEq hzero.symm).unique (hasDerivAt_const 0 0)
  rw [extDeriv_one_apply, hPv, sub_zero] at hmix
  have hline : HasDerivAt (fun s : ℝ => (s, x)) (1, 0) t :=
    (hasDerivAt_id t).prodMk (hasDerivAt_const t x)
  have hB := (ev (0, v)).hasFDerivAt.comp (t, x)
    (hsmooth.differentiableAt (by simp)).hasFDerivAt
  exact (hB.comp_hasDerivAt t hline).congr_deriv hmix

omit [BoundarylessManifold J N] in
private theorem spatialPullback_eq_slice
    (α : DifferentialForm J N 1) (Φ : ℝ × K → N)
    {l r : ℝ} {U : Set K} (hU : IsOpen U)
    (hΦ : ContMDiffOn IS J ∞ Φ (Ioo l r ×ˢ U))
    {t : ℝ} (ht : t ∈ Ioo l r) {x : K} (hx : x ∈ U) (v : K) :
    coordinatePullback α Φ (t, x) ![((0 : ℝ), v)] =
      coordinatePullback α (fun z => Φ (t, z)) x ![v] := by
  let j : K → ℝ × K := fun z => (t, z)
  have hj := hasFDerivAt_prodMk_right (𝕜 := ℝ) t x
  have hΦt := (hΦ.contMDiffAt ((isOpen_Ioo.prod hU).mem_nhds
    (show (t, x) ∈ Ioo l r ×ˢ U from ⟨ht, hx⟩))).mdifferentiableAt (by simp)
  have hd : mfderiv IK J (Φ ∘ j) x =
      (mfderiv IS J Φ (t, x)).comp (ContinuousLinearMap.inr ℝ ℝ K) := by
    rw [mfderiv_comp x hΦt hj.differentiableAt.mdifferentiableAt, mfderiv_eq_fderiv, hj.fderiv]
    rfl
  change α (Φ (t, x)) ((mfderiv IS J Φ (t, x)) ∘ ![(0, v)]) =
    α (Φ (t, x)) ((mfderiv IK J (Φ ∘ j) x) ∘ ![v])
  rw [hd]
  congr 1
  funext i
  fin_cases i
  rfl

/-- A smooth local flow satisfying the given Liouville velocity scales the
spatial pullback of the actual primitive by the elapsed exponential time.
The time-transport equation follows from exterior-derivative naturality. -/
theorem liouville_spatialPullback_eq_exp
    (α : DifferentialForm J N 1) (Z : (x : N) → TangentSpace J x)
    (hZ : ∀ x w, α x ![w] = α.exteriorDerivative x ![Z x, w])
    (Φ : ℝ × K → N) {l r : ℝ} {U : Set K} (hU : IsOpen U)
    (hΦ : ContMDiffOn IS J ∞ Φ (Ioo l r ×ˢ U))
    (hvelocity : ∀ t ∈ Ioo l r, ∀ y ∈ U, mfderiv IS J Φ (t, y) (1, 0) = Z (Φ (t, y)))
    {t₀ t : ℝ} (ht₀ : t₀ ∈ Ioo l r) (ht : t ∈ Ioo l r) {x : K} (hx : x ∈ U) :
    coordinatePullback α (fun z => Φ (t, z)) x =
      Real.exp (t - t₀) • coordinatePullback α (fun z => Φ (t₀, z)) x := by
  ext w
  have hw : w = ![w 0] := by
    funext i
    fin_cases i
    rfl
  rw [hw, ContinuousAlternatingMap.smul_apply, ← spatialPullback_eq_slice α Φ hU hΦ ht hx,
    ← spatialPullback_eq_slice α Φ hU hΦ ht₀ hx]
  exact exp_transport ht₀ ht (fun s hs =>
    hasDerivAt_liouville_spatialPullback α Z hZ Φ hU hΦ hvelocity hs hx (w 0))

/-- In spacetime the entire pullback has the symplectization primitive:
it is the exponential of elapsed time times the initial slice, with zero
time component. -/
theorem liouville_spacetimePullback_eq_exp
    (α : DifferentialForm J N 1) (Z : (x : N) → TangentSpace J x)
    (hZ : ∀ x w, α x ![w] = α.exteriorDerivative x ![Z x, w])
    (Φ : ℝ × K → N) {l r : ℝ} {U : Set K} (hU : IsOpen U)
    (hΦ : ContMDiffOn IS J ∞ Φ (Ioo l r ×ˢ U))
    (hvelocity : ∀ t ∈ Ioo l r, ∀ y ∈ U, mfderiv IS J Φ (t, y) (1, 0) = Z (Φ (t, y)))
    {t₀ t : ℝ} (ht₀ : t₀ ∈ Ioo l r) (ht : t ∈ Ioo l r) {x : K} (hx : x ∈ U) :
    coordinatePullback α Φ (t, x) =
      Real.exp (t - t₀) • (coordinatePullback α (fun z => Φ (t₀, z)) x).compContinuousLinearMap
        (ContinuousLinearMap.snd ℝ ℝ K) := by
  let B := coordinatePullback α Φ (t, x)
  have hz := liouville_timePullback_eq_zero α Z hZ Φ t x (hvelocity t ht x hx)
  ext w
  have hw : w = ![w 0] := by
    funext i
    fin_cases i
    rfl
  let u := w 0
  have hsplit : u = u.1 • ((1 : ℝ), (0 : K)) + ((0 : ℝ), u.2) := by
    ext <;> simp
  have hspatial : B ![u] = B ![(0, u.2)] := by
    conv_lhs => rw [hsplit]
    have hadd := B.toAlternatingMap.map_vecCons_add (![] : Fin 0 → ℝ × K)
      (u.1 • ((1 : ℝ), (0 : K))) ((0 : ℝ), u.2)
    have hsmul := B.toAlternatingMap.map_vecCons_smul (![] : Fin 0 → ℝ × K)
      u.1 ((1 : ℝ), (0 : K))
    change B ![u.1 • ((1 : ℝ), (0 : K)) + (0, u.2)] =
      B ![u.1 • ((1 : ℝ), (0 : K))] + B ![(0, u.2)] at hadd
    change B ![u.1 • ((1 : ℝ), (0 : K))] = u.1 * B ![(1, 0)] at hsmul
    rw [hadd, hsmul, show B ![(1, 0)] = 0 from hz, mul_zero, zero_add]
  rw [hw]
  change B ![u] = Real.exp (t - t₀) * coordinatePullback α (fun z => Φ (t₀, z)) x
    ((ContinuousLinearMap.snd ℝ ℝ K) ∘ ![u])
  have hsnd : (ContinuousLinearMap.snd ℝ ℝ K) ∘ ![u] = ![u.2] := by
    funext i
    fin_cases i
    rfl
  rw [hspatial, hsnd, show B ![(0, u.2)] =
    coordinatePullback α (fun z => Φ (t, z)) x ![u.2] from spatialPullback_eq_slice α Φ hU hΦ ht hx _,
    liouville_spatialPullback_eq_exp α Z hZ Φ hU hΦ hvelocity ht₀ ht hx]
  rfl

omit [IsManifold J ∞ N] [BoundarylessManifold J N] in
/-- An orbit solving the actual manifold differential equation gives
the unit-time-slot velocity in a smooth spacetime parametrization. -/
theorem liouville_spatialVelocity_of_orbit
    (Z : (x : N) → TangentSpace J x) (Φ : ℝ × K → N)
    {l r : ℝ} {U : Set K} (hU : IsOpen U)
    (hΦ : ContMDiffOn IS J ∞ Φ (Ioo l r ×ˢ U))
    {t : ℝ} (ht : t ∈ Ioo l r) {x : K} (hx : x ∈ U)
    (horbit : HasMFDerivAt 𝓘(ℝ, ℝ) J (fun s => Φ (s, x)) t
      ((ContinuousLinearMap.id ℝ ℝ).smulRight (Z (Φ (t, x))))) :
    mfderiv IS J Φ (t, x) (1, 0) = Z (Φ (t, x)) := by
  let j : ℝ → ℝ × K := fun s => (s, x)
  have hj := hasFDerivAt_prodMk_left (𝕜 := ℝ) t x
  have hΦt := (hΦ.contMDiffAt ((isOpen_Ioo.prod hU).mem_nhds
    (show (t, x) ∈ Ioo l r ×ˢ U from ⟨ht, hx⟩))).mdifferentiableAt (by simp)
  have hd : mfderiv 𝓘(ℝ, ℝ) J (Φ ∘ j) t =
      (mfderiv IS J Φ (t, x)).comp (ContinuousLinearMap.inl ℝ ℝ K) := by
    rw [mfderiv_comp t hΦt hj.differentiableAt.mdifferentiableAt, mfderiv_eq_fderiv, hj.fderiv]
    rfl
  have he := horbit.mfderiv.symm.trans hd
  refine (DFunLike.congr_fun he 1).symm.trans ?_
  change (1 : ℝ) • Z (Φ (t, x)) = Z (Φ (t, x))
  simp

section Cut

variable {H' M : Type*} [TopologicalSpace H'] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H' M] {I : ModelWithCorners ℝ PoleModel H'} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

/-- The physical inner primitive scales along any smooth short-time
flow parametrization with the actual specified Liouville velocity. -/
theorem OutwardContactCut.innerSpatialPullback_eq_exp
    {T : MarkedEnd I p} {D : Set M}
    {A : DifferentialForm I (twicePunctured p q) 1} (C : OutwardContactCut T D A)
    (Φ : ℝ × K → C.collar) {l r : ℝ} {U : Set K} (hU : IsOpen U)
    (hΦ : ContMDiffOn IS I ∞ Φ (Ioo l r ×ˢ U))
    (horbit : ∀ t ∈ Ioo l r, ∀ y ∈ U,
      HasMFDerivAt 𝓘(ℝ, ℝ) I (fun s => Φ (s, y)) t
        ((ContinuousLinearMap.id ℝ ℝ).smulRight (C.liouville (Φ (t, y)))))
    {t₀ t : ℝ} (ht₀ : t₀ ∈ Ioo l r) (ht : t ∈ Ioo l r) {x : K} (hx : x ∈ U) :
    coordinatePullback C.alpha (fun z => Φ (t, z)) x =
      Real.exp (t - t₀) • coordinatePullback C.alpha (fun z => Φ (t₀, z)) x := by
  apply liouville_spatialPullback_eq_exp C.alpha C.liouville
    (fun z w => by rw [C.curvature]; exact C.contraction z w) Φ hU hΦ ?_ ht₀ ht hx
  intro s hs y hy
  exact liouville_spatialVelocity_of_orbit C.liouville Φ hU hΦ hs hy (horbit s hs y hy)

/-- The original arbitrary-row radial primitive scales along any smooth
short-time flow parametrization of the actual marked Liouville field. -/
theorem MarkedEnd.outerSpatialPullback_eq_exp
    (T : MarkedEnd I p) (a : Fin 3 → ℝ)
    (Φ : ℝ × K → T.neighborhood) {l r : ℝ} {U : Set K} (hU : IsOpen U)
    (hΦ : ContMDiffOn IS I ∞ Φ (Ioo l r ×ˢ U))
    (horbit : ∀ t ∈ Ioo l r, ∀ y ∈ U,
      HasMFDerivAt 𝓘(ℝ, ℝ) I (fun s => Φ (s, y)) t
        ((ContinuousLinearMap.id ℝ ℝ).smulRight (T.outerLiouville (Φ (t, y)))))
    {t₀ t : ℝ} (ht₀ : t₀ ∈ Ioo l r) (ht : t ∈ Ioo l r) {x : K} (hx : x ∈ U) :
    coordinatePullback (SecondPuncture.radial T a) (fun z => Φ (t, z)) x =
      Real.exp (t - t₀) •
        coordinatePullback (SecondPuncture.radial T a) (fun z => Φ (t₀, z)) x := by
  apply liouville_spatialPullback_eq_exp (SecondPuncture.radial T a) T.outerLiouville
    (T.outerLiouville_contracts_radial a) Φ hU hΦ ?_ ht₀ ht hx
  intro s hs y hy
  exact liouville_spatialVelocity_of_orbit T.outerLiouville Φ hU hΦ hs hy (horbit s hs y hy)

/-- A single short time works for a smooth flow germ of the actual inner
Liouville field near every point of the specified compact rim. -/
theorem OutwardContactCut.exists_innerLocalFlow [CompactSpace M]
    {T : MarkedEnd I p} {D : Set M}
    {A : DifferentialForm I (twicePunctured p q) 1} (C : OutwardContactCut T D A) :
    ∃ ε > 0, ∀ x : C.collar, x.val ∈ C.innerGerm.sphere →
      ∃ U : Set C.collar, x ∈ U ∧ IsOpen U ∧ ∃ Ψ : C.collar → ℝ → C.collar,
        (∀ z ∈ U, Ψ z 0 = z) ∧
        ContMDiffOn (𝓘(ℝ, ℝ).prod I) I ∞
          (fun w : ℝ × C.collar => Ψ w.2 w.1) (Ioo (-ε) ε ×ˢ U) ∧
        ∀ z ∈ U, ∀ t ∈ Ioo (-ε) ε,
          HasMFDerivAt 𝓘(ℝ, ℝ) I (Ψ z) t
            ((ContinuousLinearMap.id ℝ ℝ).smulRight (C.liouville (Ψ z t))) := by
  let K : Set C.collar := Subtype.val ⁻¹' frontier D
  let j (x : frontier D) : C.collar := ⟨x.val, C.rim_in x.property⟩
  let : CompactSpace (frontier D) := isCompact_iff_compactSpace.mp isClosed_frontier.isCompact
  have hj : Continuous j := continuous_subtype_val.subtype_mk _
  have him : j '' univ = K := by
    ext x
    constructor
    · rintro ⟨y, _, rfl⟩
      exact y.property
    · intro hx
      exact ⟨⟨x.val, hx⟩, mem_univ _, rfl⟩
  have hK : IsCompact K := him ▸ isCompact_univ.image hj
  exact DifferentialGeometry.Analysis.ODE.exists_uniform_localFlow_on_compact
    C.liouville C.liouville.contMDiff hK

namespace MarkedEnd

local notation "I₄" => 𝓘(ℝ, PoleModel)
local notation "IS₄" => 𝓘(ℝ, ℝ × PoleModel)

variable (T : MarkedEnd I p)

omit [I.Boundaryless] in
private theorem compactCoord_contMDiff : ContMDiff I I₄ ∞ T.compactCoord :=
  fun x => (T.poleChart.chart.contMDiffOn.contMDiffAt
    (T.poleChart.chart.open_source.mem_nhds x.property.2.1)).comp x
      contMDiff_subtype_val.contMDiffAt

omit [I.Boundaryless] in
private theorem mfderiv_compactCoord_injective (x : T.neighborhood) :
    Function.Injective (mfderiv I I₄ T.compactCoord x) := by
  let e := T.poleChart.chart
  let he : e.toOpenPartialHomeomorph.MDifferentiable I I₄ :=
    ⟨e.mdifferentiableOn (by simp), e.symm.mdifferentiableOn (by simp)⟩
  have hh := (he.mfderiv_bijective x.property.2.1).injective
  have hd : mfderiv I I₄ T.compactCoord x = mfderiv I I₄ e x.val :=
    mfderiv_restrict_open (I := I) (J := I₄) e T.neighborhood x
  rw [hd]
  exact hh

omit [I.Boundaryless] in
/-- The entire punctured held ball, including the specified outer sphere,
has the same smooth short-time radial flow in the original manifold. -/
theorem exists_outerRadialFlow :
    ∃ ε > 0, ∃ Φ : ℝ × PoleModel → T.neighborhood,
      ContMDiffOn IS₄ I ∞ Φ (Ioo (-ε) ε ×ˢ {y | y ≠ 0 ∧ ‖y‖ < T.held}) ∧
      ∀ t ∈ Ioo (-ε) ε, ∀ y : PoleModel, y ≠ 0 → ‖y‖ < T.held →
        T.compactCoord (Φ (t, y)) = Real.exp (-t / 2) • y ∧
        HasMFDerivAt 𝓘(ℝ, ℝ) I (fun s => Φ (s, y)) t
          ((ContinuousLinearMap.id ℝ ℝ).smulRight (T.outerLiouville (Φ (t, y)))) := by
  classical
  let e := T.poleChart.chart
  let V : Set PoleModel := {z | z ≠ 0 ∧ ‖z‖ < T.outer}
  have hV : IsOpen V :=
    isClosed_singleton.isOpen_compl.inter (isOpen_lt continuous_norm continuous_const)
  have htarg {z : PoleModel} (hz : z ∈ V) : z ∈ e.target :=
    T.ball_in_chart (mem_closedBall_zero_iff.mpr hz.2.le)
  let inv (z : PoleModel) (hz : z ∈ V) : T.neighborhood :=
    ⟨e.symm z, fun h => hz.1 (by
      change e.symm z = p at h
      have he : e (e.symm z) = z := e.right_inv (htarg hz)
      rw [h] at he
      exact he.symm.trans T.poleChart.pole_eq_zero),
      e.symm.map_source (htarg hz),
      mem_ball_zero_iff.mpr ((e.right_inv (htarg hz)).symm ▸ hz.2)⟩
  obtain ⟨z₀, hz₀⟩ := (NormedSpace.sphere_nonempty (x := (0 : PoleModel))
    (r := T.held / 2)).mpr (by linarith [T.held_pos])
  have hn₀ := mem_sphere_zero_iff_norm.mp hz₀
  have hV₀ : z₀ ∈ V :=
    ⟨norm_pos_iff.mp (by rw [hn₀]; linarith [T.held_pos]), by
      rw [hn₀]
      linarith [T.held_pos, T.margin]⟩
  let ψ (z : PoleModel) : T.neighborhood := if hz : z ∈ V then inv z hz else inv z₀ hV₀
  have hψfun {z : PoleModel} (hz : z ∈ V) : (ψ z).val = e.symm z := by
    rw [show ψ z = inv z hz from dite_eq_left hz]
  have hψcoord {z : PoleModel} (hz : z ∈ V) : T.compactCoord (ψ z) = z := by
    change e (ψ z).val = z
    rw [hψfun hz]
    exact e.right_inv (htarg hz)
  have hψ : ContMDiffOn I₄ I ∞ ψ V := by
    intro z hz
    apply ContMDiffAt.contMDiffWithinAt
    apply (ContMDiffAt.subtypeVal_comp_iff T.neighborhood ψ z).mp
    apply (e.symm.contMDiffOn.contMDiffAt (e.open_target.mem_nhds (htarg hz))).congr_of_eventuallyEq
    filter_upwards [hV.mem_nhds hz] with y hy
    exact hψfun hy
  let ε := Real.log (T.outer / T.held)
  have hε : 0 < ε := Real.log_pos ((lt_div_iff₀ T.held_pos).mpr (by simpa using T.margin))
  let U : Set PoleModel := {y | y ≠ 0 ∧ ‖y‖ < T.held}
  have hU : IsOpen U :=
    isClosed_singleton.isOpen_compl.inter (isOpen_lt continuous_norm continuous_const)
  let R (w : ℝ × PoleModel) := Real.exp (-w.1 / 2) • w.2
  have hR : ContDiff ℝ ∞ R := ((contDiff_fst.neg.div_const 2).exp).smul contDiff_snd
  have hRV : MapsTo R (Ioo (-ε) ε ×ˢ U) V := by
    intro w hw
    have hrate : -w.1 / 2 < ε := by linarith [hw.1.1]
    have hbound : Real.exp (-w.1 / 2) < T.outer / T.held := by
      rw [← Real.exp_log (div_pos (T.held_pos.trans T.margin) T.held_pos)]
      exact Real.exp_lt_exp.mpr hrate
    refine ⟨smul_ne_zero (Real.exp_pos _).ne' hw.2.1, ?_⟩
    change ‖Real.exp (-w.1 / 2) • w.2‖ < T.outer
    rw [norm_smul, Real.norm_of_nonneg (Real.exp_pos _).le]
    calc
      Real.exp (-w.1 / 2) * ‖w.2‖ < (T.outer / T.held) * T.held :=
        mul_lt_mul'' hbound hw.2.2 (Real.exp_pos _).le (norm_nonneg _)
      _ = T.outer := div_mul_cancel₀ _ T.held_pos.ne'
  let Φ := ψ ∘ R
  have hΦ : ContMDiffOn IS₄ I ∞ Φ (Ioo (-ε) ε ×ˢ U) :=
    hψ.comp hR.contMDiff.contMDiffOn hRV
  refine ⟨ε, hε, Φ, hΦ, fun t ht y hy hyr => ?_⟩
  have hv := hRV (show (t, y) ∈ Ioo (-ε) ε ×ˢ U from ⟨ht, hy, hyr⟩)
  have hΦcoord : T.compactCoord (Φ (t, y)) = Real.exp (-t / 2) • y := hψcoord hv
  refine ⟨hΦcoord, ?_⟩
  let γ (s : ℝ) := Φ (s, y)
  have hγ : MDifferentiableAt 𝓘(ℝ, ℝ) I γ t := by
    have hΦt := hΦ.contMDiffAt ((isOpen_Ioo.prod hU).mem_nhds
      (show (t, y) ∈ Ioo (-ε) ε ×ˢ U from ⟨ht, hy, hyr⟩))
    exact (hΦt.comp t (contDiff_id.prodMk contDiff_const).contMDiff.contMDiffAt).mdifferentiableAt
      (by simp)
  have hcoord : T.compactCoord ∘ γ =ᶠ[𝓝 t] fun s => Real.exp (-s / 2) • y := by
    filter_upwards [isOpen_Ioo.mem_nhds ht] with s hs
    exact hψcoord (hRV (show (s, y) ∈ Ioo (-ε) ε ×ˢ U from ⟨hs, hy, hyr⟩))
  have hd : HasDerivAt (fun s : ℝ => Real.exp (-s / 2) • y)
      ((-(1 / 2 : ℝ)) • (Real.exp (-t / 2) • y)) t := by
    convert (((hasDerivAt_id t).neg.div_const 2).exp.smul_const y) using 1 <;>
      simp [smul_smul, neg_smul, div_eq_mul_inv, mul_comm]
  have hchain := mfderiv_comp t (T.compactCoord_contMDiff.mdifferentiableAt (by simp)) hγ
  rw [mfderiv_eq_fderiv, hcoord.fderiv_eq, hd.hasFDerivAt.fderiv] at hchain
  have hslot := DFunLike.congr_fun hchain 1
  have hD : mfderiv I I₄ T.compactCoord (Φ (t, y)) (mfderiv 𝓘(ℝ, ℝ) I γ t 1) =
      (-(1 / 2 : ℝ)) • (Real.exp (-t / 2) • y) := by
    refine hslot.symm.trans ?_
    change (1 : ℝ) • ((-(1 / 2 : ℝ)) • (Real.exp (-t / 2) • y)) = _
    rw [one_smul]
  have hγZ : mfderiv 𝓘(ℝ, ℝ) I γ t 1 = T.outerLiouville (Φ (t, y)) := by
    apply T.mfderiv_compactCoord_injective (Φ (t, y))
    rw [hD, T.mfderiv_compactCoord_outerLiouville]
    change (-(1 / 2 : ℝ)) • (Real.exp (-t / 2) • y) =
      (-(1 / 2 : ℝ)) • T.compactCoord (Φ (t, y))
    rw [hΦcoord]
  apply hγ.hasMFDerivAt.congr_mfderiv
  apply ContinuousLinearMap.ext_ring
  refine hγZ.trans ?_
  change _ = (1 : ℝ) • T.outerLiouville (Φ (t, y))
  rw [one_smul]

end MarkedEnd

end Cut

end SmoothPoincare.QAF
