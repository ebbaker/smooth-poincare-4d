import DifferentialGeometry.Analysis.Elliptic.Euclidean.Regularity.HigherOrder
import DifferentialGeometry.Analysis.Sobolev.Euclidean.Embedding.Iterated
import DifferentialGeometry.Analysis.Sobolev.Euclidean.IteratedSobolevSpace.WeakPartial
import DifferentialGeometry.Analysis.Sobolev.Euclidean.Multiplication.Local

/-! # Interior regularity for a coupled scalar-principal system

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Input 2fe7e3148bd4. Actual serving settings unavailable.
-/

noncomputable section
open MeasureTheory Set DeGiorgi
open DifferentialGeometry.Analysis.Sobolev.Euclidean
open DifferentialGeometry.Analysis.Sobolev.NirenbergEuclidean
open scoped ContDiff ENNReal

namespace SmoothPoincare.MasterTwo

variable {d : ℕ} [NeZero d] {ι : Type*} [Fintype ι]
local notation "E" => EuclideanSpace ℝ (Fin d)

/-- Lower-order coupling after a Laplace-type system is written in divergence
form. The derivatives belong to the very same four (or finitely many) values. -/
def systemLowerOrder (b : ι → ι → Fin d → E → ℝ) (c : ι → ι → E → ℝ)
    {Ω : Set E} {u : ι → E → ℝ} (w : ∀ j, MemW1pWitness 2 (u j) Ω)
    (i : ι) (x : E) : ℝ :=
  ∑ j, (c i j x * u j x + ∑ l, b i j l x * (w j).weakGrad x l)

/-- A smooth common scalar principal part and smooth matrix-valued first and
zeroth order terms give all interior Sobolev orders from the weak system. -/
theorem coupled_system_memWkp {Ω : Set E} (hΩ : IsOpen Ω)
    (A : EllipticCoeff d Ω) (B : SmoothEllipticBilinearForm d univ)
    {ρ : ℝ} (hρ : ρ ≠ 0) (hA : ∀ x ∈ Ω, ∀ i j, A.a x i j = ρ * B.a x i j)
    {u : ι → E → ℝ} (w : ∀ j, MemW1pWitness 2 (u j) Ω)
    {b : ι → ι → Fin d → E → ℝ} {c : ι → ι → E → ℝ}
    (hb : ∀ i j l, ContDiffOn ℝ ∞ (b i j l) Ω) (hc : ∀ i j, ContDiffOn ℝ ∞ (c i j) Ω)
    (weak : ∀ i v, MemH01 v Ω → ∀ hv : MemW1pWitness 2 v Ω,
      bilinFormOfCoeff A (w i) hv = ∫ x in Ω, systemLowerOrder b c w i x * v x)
    {V : Set E} (hV : IsOpen V) (hK : IsCompact (closure V)) (hsub : closure V ⊆ Ω)
    (k : ℕ) (i : ι) : MemWkp k 2 (u i) V := by
  have hp : (1 : ℝ≥0∞) ≤ 2 := by norm_num
  have step (m : ℕ) : ∀ {T : Set E}, IsOpen T → IsCompact (closure T) →
      closure T ⊆ Ω → ∀ i, MemWkp (m+1) 2 (u i) T := by
    induction m with
    | zero =>
      intro T hT _ hTΩ i
      exact MemWkp.one_iff_memW1p.mpr ((w i).restrict hT (subset_closure.trans hTΩ)).memW1p
    | succ m ih =>
      intro T hT hTK hTΩ i
      obtain ⟨U, hU, hTU, hUΩ, hUK⟩ :=
        exists_open_between_and_isCompact_closure hTK hΩ hTΩ
      have hsubU : U ⊆ Ω := subset_closure.trans hUΩ
      let wU := fun j => (w j).restrict hU hsubU
      have high j := ih hU hUK hUΩ j
      have hgrad (j : ι) (l : Fin d) : MemWkp m 2 (fun x => (w j).weakGrad x l) U :=
        (high j).mem_of_hasWeakPartialDeriv hp hU
          (((wU j).weakGrad_component_memLp l).locallyIntegrable hp) ((wU j).isWeakGrad l)
      have hsource : MemWkp m 2 (systemLowerOrder b c w i) U := by
        apply MemWkp.finset_sum hp hU
        intro j _
        apply MemWkp.add hp hU
        · exact MemWkp.mul_contDiffOn hp hU hΩ hUK hUΩ (hc i j) (high j).le_succ
        · apply MemWkp.finset_sum hp hU
          intro l _
          exact MemWkp.mul_contDiffOn hp hU hΩ hUK hUΩ (hb i j l) (hgrad j l)
      apply memWkp_add_two_of_bilinFormOfCoeff_eq_integral m hU hT hTK hTU
        (A := A.restrict hsubU) (wU i) hsource _ B hρ
        (fun x hx => hA x (hsubU hx))
      intro v hv0 hv
      exact bilinFormOfCoeff_restrict_eq_integral hΩ hU hsubU (w i) (weak i) hv0 hv
  exact (step k hV hK hsub i).le_succ

/-- A single interior patch works for the representatives at every derivative order. -/
theorem coupled_system_smooth {Ω : Set E} (hΩ : IsOpen Ω)
    (A : EllipticCoeff d Ω) (B : SmoothEllipticBilinearForm d univ)
    {ρ : ℝ} (hρ : ρ ≠ 0) (hA : ∀ x ∈ Ω, ∀ i j, A.a x i j = ρ * B.a x i j)
    {u : ι → E → ℝ} (w : ∀ j, MemW1pWitness 2 (u j) Ω)
    {b : ι → ι → Fin d → E → ℝ} {c : ι → ι → E → ℝ}
    (hb : ∀ i j l, ContDiffOn ℝ ∞ (b i j l) Ω) (hc : ∀ i j, ContDiffOn ℝ ∞ (c i j) Ω)
    (weak : ∀ i v, MemH01 v Ω → ∀ hv : MemW1pWitness 2 v Ω,
      bilinFormOfCoeff A (w i) hv = ∫ x in Ω, systemLowerOrder b c w i x * v x)
    {V : Set E} (hV : IsOpen V) (hK : IsCompact (closure V)) (hsub : closure V ⊆ Ω) :
    ∃ G : E → ι → ℝ, ContDiffOn ℝ ∞ G V ∧
      (fun x i => u i x) =ᵐ[volume.restrict V] G := by
  classical
  have each (i : ι) := DifferentialGeometry.Analysis.Sobolev.EuclideanIteratedEmbedding.exists_contDiffOn_ae_eq_of_forall_memWkp_two hV
    (fun k => coupled_system_memWkp hΩ A B hρ hA w hb hc weak hV hK hsub k i)
  choose G hG heq using each
  refine ⟨fun x i => G i x, contDiffOn_pi.mpr hG, ?_⟩
  filter_upwards [ae_all_iff.mpr heq] with x hx
  exact funext hx

end SmoothPoincare.MasterTwo
