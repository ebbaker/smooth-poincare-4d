import SmoothPoincare.MasterTwo.ChartPeriodPotential
import SmoothPoincare.MasterTwo.ContractingChartCover
import DifferentialGeometry.Analysis.Calculus.Derivative.Curve
import DifferentialGeometry.Tensor.Exterior.Poincare

/-! # Regularity of point potentials from increments on smooth singular edges

Prepared for Edward B. Baker III with Codex assistance, 1 December 2026, at 6945e9e.
-/

noncomputable section

open AlgebraicTopology CategoryTheory Convexity DifferentialGeometry Filter MeasureTheory Set
open DifferentialGeometry.Analysis.Calculus
open scoped ContDiff Manifold Simplicial Topology

namespace SmoothPoincare.MasterTwo

set_option backward.isDefEq.respectTransparency false
universe u v w
variable {E : Type v} {H : Type w} {M : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ E H} [IsManifold I ∞ M]

/-- Turn a path smooth past both endpoints into a smooth singular edge, with its
actual initial point, terminal point, image and integration rule. -/
theorem exists_period_edge_of_smooth_path (γ : ℝ → M) {V : Set ℝ} (hV : IsOpen V)
    (hI : Icc (0 : ℝ) 1 ⊆ V) (hγ : ContMDiffOn 𝓘(ℝ, ℝ) I ∞ γ V) :
    ∃ σ : (smoothSingularSubcomplex I M : SSet) _⦋1⦌,
      edgeFacePoint σ 0 = γ 1 ∧ edgeFacePoint σ 1 = γ 0 ∧
      range ((TopCat.of M).toSSetObjEquiv _ σ.val) ⊆ γ '' Icc 0 1 ∧
      ∀ a : DifferentialForm I M 1, smoothSingularSimplexIntegral a σ =
        ∫ t in Icc (0 : ℝ) 1, a (γ t) (fun _ => mfderiv 𝓘(ℝ, ℝ) I γ t (1 : ℝ)) := by
  let P : (Fin 1 → ℝ) → ℝ := (· 0)
  have hP : ContMDiff 𝓘(ℝ, Fin 1 → ℝ) 𝓘(ℝ, ℝ) ∞ P := contMDiff_iff_contDiff.mpr (by dsimp [P]; fun_prop)
  let f := γ ∘ P
  let U := P ⁻¹' V
  have hU : IsOpen U := hV.preimage hP.continuous
  have hD : reducedBarycentricSimplex 1 ⊆ U := fun x hx => hI ((mem_reducedBarycentricSimplex_one_iff x).mp hx)
  have hf : ContMDiffOn 𝓘(ℝ, Fin 1 → ℝ) I ∞ f U := hγ.comp hP.contMDiffOn (fun _ h => h)
  let σ := smoothSingularSimplexOfExtension f hU hD hf
  have hpoint (i : Fin 2) : edgeFacePoint σ i = f (reducedSimplexFace i (0 : Fin 0 → ℝ)) := by
    have ht : (0 : Fin 0 → ℝ) ∈ reducedBarycentricSimplex 0 := by simp [reducedBarycentricSimplex]
    have h := smoothSingularSimplexParam_ofExtension_face i f hU hD hf ht
    simp only [smoothSingularSimplexParam, dite_eq_left ht] at h
    rw [show simplexPoint ht = (default : StdSimplex ℝ (Fin 1)) from Subsingleton.elim _ _] at h
    exact h
  refine ⟨σ, ?_, ?_, ?_, ?_⟩
  · rw [hpoint]
    apply congrArg γ
    change reducedSimplexFace (0 : Fin 2) (0 : Fin 0 → ℝ) 0 = 1
    simp [reducedSimplexFace, simplexAmbientMap, barycentricWeights]
    decide
  · rw [hpoint]
    simp [f, P, reducedSimplexFace, simplexAmbientMap, barycentricWeights]
  · rintro _ ⟨z, rfl⟩
    let x := standardSimplexReducedHomeomorph 1 z
    exact ⟨x.val 0, (mem_reducedBarycentricSimplex_one_iff _).mp x.property, rfl⟩
  · intro a
    have h := smoothSingularSimplexIntegral_edge a σ γ (0 : ℝ) 1 hV hγ
      (by intro t ht; simpa [smul_eq_mul] using hI ht)
      (by intro x hx; simpa only [smul_eq_mul, mul_one, zero_add, σ, f, P, Function.comp_apply] using
            smoothSingularSimplexParam_ofExtension f hU hD hf hx)
    refine h.trans (setIntegral_congr_fun measurableSet_Icc (fun t _ => ?_))
    exact congrArg (fun z : ℝ => a (γ z) (fun _ => mfderiv 𝓘(ℝ, ℝ) I γ z (1 : ℝ)))
      (show (0 : ℝ) + t • (1 : ℝ) = t by simp)

/-- On a path through a local potential the one-form integral is its endpoint difference. -/
theorem integral_path_of_local_potential {V : Set ℝ} (hV : IsOpen V) (hI : Icc (0 : ℝ) 1 ⊆ V)
    (γ : ℝ → M) (hγ : ContMDiffOn 𝓘(ℝ, ℝ) I ∞ γ V)
    {W : Set M} (hW : IsOpen W) (hm : MapsTo γ (Icc (0 : ℝ) 1) W)
    (g : M → ℝ) (hg : ContMDiffOn I 𝓘(ℝ, ℝ) ∞ g W) (a : DifferentialForm I M 1)
    (hd : ∀ y ∈ W, ∀ v : TangentSpace I y, mvfderiv I g y v = a y (fun _ => v)) :
    ∫ t in Icc (0 : ℝ) 1, a (γ t) (fun _ => mfderiv 𝓘(ℝ, ℝ) I γ t (1 : ℝ)) = g (γ 1) - g (γ 0) := by
  let U := V ∩ γ ⁻¹' W
  have hU : IsOpen U := hγ.continuousOn.isOpen_inter_preimage hV hW
  have hsub : Icc (0 : ℝ) 1 ⊆ U := fun _ ht => ⟨hI ht, hm ht⟩
  have hc : ContDiffOn ℝ ∞ (g ∘ γ) U := contMDiffOn_iff_contDiffOn.mp
    (hg.comp (hγ.mono inter_subset_left) (fun _ h => h.2))
  have hder (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
      deriv (g ∘ γ) t = a (γ t) (fun _ => mfderiv 𝓘(ℝ, ℝ) I γ t (1 : ℝ)) := by
    have h := deriv_comp_mfderiv_along I g γ t
      (((hg _ (hm ht)).contMDiffAt (hW.mem_nhds (hm ht))).mdifferentiableAt (by simp))
      (((hγ _ (hI ht)).contMDiffAt (hV.mem_nhds (hI ht))).mdifferentiableAt (by simp))
    exact h.trans (hd _ (hm ht) _)
  calc
    _ = ∫ t in Icc (0 : ℝ) 1, deriv (g ∘ γ) t :=
      setIntegral_congr_fun measurableSet_Icc (fun t ht => (hder t ht).symm)
    _ = ∫ t in (0 : ℝ)..1, deriv (g ∘ γ) t := by
      rw [intervalIntegral.integral_of_le zero_le_one, integral_Icc_eq_integral_Ioc]
    _ = _ := by
      apply intervalIntegral.integral_deriv_eq_sub
      · intro t ht
        have ht' : t ∈ Icc (0 : ℝ) 1 := by simpa using ht
        exact ((hc t (hsub ht')).contDiffAt (hU.mem_nhds (hsub ht'))).differentiableAt (by simp)
      · apply ContinuousOn.intervalIntegrable
        rw [uIcc_of_le zero_le_one]
        exact (hc.continuousOn_deriv_of_isOpen hU (by simp)).mono hsub

/-- Endpoint increments of a closed smooth one-form force a possibly discontinuously
chosen point potential to be smooth on the overlap, with the specified differential. -/
theorem smooth_of_period_edge_increment [FiniteDimensional ℝ E] [BoundarylessManifold I M]
    {W : Set M} (hW : IsOpen W) (a : DifferentialForm I M 1)
    (hclosed : ∀ y ∈ W, a.exteriorDerivative y = 0) (F : M → ℝ)
    (hinc : ∀ σ : (smoothSingularSubcomplex I M : SSet) _⦋1⦌,
      range ((TopCat.of M).toSSetObjEquiv _ σ.val) ⊆ W →
      F (edgeFacePoint σ 0) - F (edgeFacePoint σ 1) = smoothSingularSimplexIntegral a σ) :
    ContMDiffOn I 𝓘(ℝ, ℝ) ∞ F W ∧
      ∀ x ∈ W, ∀ v : TangentSpace I x, mvfderiv I F x v = a x (fun _ => v) := by
  have hlocal (x : M) (hx : x ∈ W) :
      ContMDiffAt I 𝓘(ℝ, ℝ) ∞ F x ∧
        ∀ v : TangentSpace I x, mvfderiv I F x v = a x (fun _ => v) := by
    obtain ⟨V, g, hV, hxV, hVW, _, hg, hd⟩ :=
      DifferentialForm.exists_local_potential_of_exteriorDerivative_eq_zero_on a W hW hclosed hx
    obtain ⟨U, hU, hxU, hUV, ⟨C⟩⟩ := exists_open_smoothLocalContraction_subset (I := I) x hV hxV
    let c := F C.center - g C.center
    have he : F =ᶠ[𝓝 x] (fun y => g y + c) := by
      filter_upwards [hU.mem_nhds hxU] with y hy
      let param (t : ℝ) : M × ℝ := (y, t)
      have hp : ContMDiff 𝓘(ℝ, ℝ) (I.prod 𝓘(ℝ, ℝ)) ∞ param :=
        contMDiff_const.prodMk contMDiff_id
      let γ := C.run ∘ param
      let J := param ⁻¹' C.domain
      have hJ : IsOpen J := C.open_domain.preimage hp.continuous
      have hj : Icc (0 : ℝ) 1 ⊆ J := fun _ ht => C.product_subset_domain ⟨hy, ht⟩
      have hγ : ContMDiffOn 𝓘(ℝ, ℝ) I ∞ γ J :=
        C.smooth.comp hp.contMDiffOn (fun _ h => h)
      have hγU : MapsTo γ (Icc (0 : ℝ) 1) U := fun _ ht => C.stays ⟨hy, ht⟩
      obtain ⟨σ, h1, h0, hR, hEval⟩ := exists_period_edge_of_smooth_path γ hJ hj hγ
      have hi := hinc σ (hR.trans ((hγU.image_subset.trans hUV).trans hVW))
      rw [h1, h0, hEval a, integral_path_of_local_potential hJ hj γ hγ hV
        (fun t ht => hUV (hγU ht)) g hg a hd] at hi
      have hstart : γ 0 = y := C.at_zero y hy
      have hend : γ 1 = C.center := C.at_one y hy
      rw [hstart, hend] at hi
      dsimp only [c]
      linarith
    have hs := (hg x hxV).contMDiffAt (hV.mem_nhds hxV)
    have hsc : ContMDiffAt I 𝓘(ℝ, ℝ) ∞ (fun y => g y + c) x := hs.add contMDiffAt_const
    refine ⟨hsc.congr_of_eventuallyEq he, fun v => ?_⟩
    have hd1 := he.mfderiv_eq (I := I) (I' := 𝓘(ℝ, ℝ))
    have hh : mvfderiv I F x v = mvfderiv I (fun y => g y + c) x v :=
      DFunLike.congr_fun hd1 v
    rw [hh]
    change mvfderiv I (g + fun _ => c) x v = _
    rw [mvfderiv_add (hs.mdifferentiableAt (by simp)) mdifferentiableAt_const,
      mvfderiv_const, add_zero]
    exact hd x hxV v
  exact ⟨fun x hx => (hlocal x hx).1.contMDiffWithinAt, fun x hx => (hlocal x hx).2⟩

end SmoothPoincare.MasterTwo
