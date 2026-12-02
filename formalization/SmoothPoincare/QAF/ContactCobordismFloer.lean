import SmoothPoincare.QAF.OrdinaryContactCut
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
import Mathlib.CategoryTheory.FintypeCat

/-! # The reversed cobordism map on completed monopole cycles

Prepared for Edward B. Baker III, 2 December 2026, with OpenAI Codex assistance.
Checkout `da84286b`, M2F-02-E13 / QAF-F-E06. Actual serving settings unavailable.
The bar and check complexes, the canonical Spin-c operators, the reducible count,
and the two analytic comparisons are inputs from monopole Floer theory.
This file constructs the induced maps and the frozen E13 readback. In particular
the incoming contact cycle is specified before applying the cobordism map.
References: KM §§3.3, 39.1; Echeverria arXiv:1808.06564, (4)–(6), §§5–6.
-/

noncomputable section

open CategoryTheory DifferentialGeometry Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

set_option backward.isDefEq.respectTransparency false

local notation "𝔽" => ZMod 2
private abbrev ContactComplex := ShortComplex (ModuleCat.{0} 𝔽)

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]

/-- The two completed complexes at the negative of the specified boundary. A
short complex retains the adjacent differentials used to take total homology.
The separately supplied contact cycle comes from that boundary's contact end. -/
structure MonopoleSphereChains (Y : ContactBoundaryGerm I M) where
  bar : ContactComplex
  checkComplex : ContactComplex
  projection : bar ⟶ checkComplex
  coordinates : bar.homology ≃ₗ[𝔽] SphereBarTower
  projection_surjective : Function.Surjective (ShortComplex.homologyMap projection)
  kernel_in_coordinates : LinearMap.ker (ShortComplex.homologyMap projection).hom =
    sphereBarKernel.comap coordinates.toLinearMap
  contactCycle : checkComplex.cycles

def MonopoleSphereChains.model {Y : ContactBoundaryGerm I M} (E : MonopoleSphereChains Y) :
    ContactSphereModel Y where
  Bar := E.bar.homology
  Contact := E.checkComplex.homology
  tower := ⟨E.coordinates, (ShortComplex.homologyMap E.projection).hom,
    E.projection_surjective, E.kernel_in_coordinates⟩
  contactClass := E.checkComplex.homologyπ E.contactCycle

/-- The two operators on chains for the named cobordism and Spin-c structure.
Their construction from the moduli spaces is external. -/
structure ReversedMonopoleOperators (region : Set M) {σ : Type*} (sω : σ)
    {Yout Yin : ContactBoundaryGerm I M} (O : MonopoleSphereChains Yout)
    (N : MonopoleSphereChains Yin) where
  barMap : O.bar ⟶ N.bar
  checkMap : O.checkComplex ⟶ N.checkComplex

private theorem class_map (S T : ContactComplex) (f : S ⟶ T) (z : S.cycles) :
    ShortComplex.homologyMap f (S.homologyπ z) = T.homologyπ (ShortComplex.cyclesMap f z) :=
  DFunLike.congr_fun (congrArg ModuleCat.Hom.hom (ShortComplex.homologyπ_naturality f)) z

private theorem class_eq_of_boundary (S : ContactComplex) {x y : S.cycles}
    (b : S.X₁) (hb : x - y = S.toCycles b) : S.homologyπ x = S.homologyπ y := by
  apply sub_eq_zero.mp
  rw [← map_sub, hb]
  exact DFunLike.congr_fun (congrArg ModuleCat.Hom.hom S.toCycles_comp_homologyπ) b

/-- Geometric counts for the two stages of Echeverria's comparison, at the
generators of the actual negative inner end. Compactified one-manifold parity
comes from §5. The large-dilation bijection and continuation are (53) and (54). -/
structure ContactConeCounts {Y : ContactBoundaryGerm I M} (N : MonopoleSphereChains Y)
    (mapped : N.checkComplex.cycles) where
  generator : Type
  coefficient : N.checkComplex.cycles →ₗ[𝔽] (generator → 𝔽)
  separates : Function.Injective coefficient
  mixed : N.checkComplex.cycles
  large : N.checkComplex.cycles
  stretchingChain : N.checkComplex.X₁
  continuationChain : N.checkComplex.X₁
  mappedEnds : generator → FintypeCat.{0}
  mixedEnds : generator → FintypeCat.{0}
  brokenEnds : generator → FintypeCat.{0}
  mapped_count : ∀ i, coefficient mapped i = Nat.card (mappedEnds i)
  mixed_count : ∀ i, coefficient mixed i = Nat.card (mixedEnds i)
  broken_count : ∀ i, coefficient (N.checkComplex.toCycles stretchingChain) i = Nat.card (brokenEnds i)
  ends_even : ∀ i, Even (Nat.card (mappedEnds i) + Nat.card (mixedEnds i) + Nat.card (brokenEnds i))
  dilatedModuli : generator → FintypeCat.{0}
  innerModuli : generator → FintypeCat.{0}
  dilated_count : ∀ i, coefficient large i = Nat.card (dilatedModuli i)
  contact_count : ∀ i, coefficient N.contactCycle i = Nat.card (innerModuli i)
  cone_gluing : ∀ i, dilatedModuli i ≃ innerModuli i
  continuation : mixed - large = N.checkComplex.toCycles continuationChain

namespace ContactConeCounts

variable {Y : ContactBoundaryGerm I M} {N : MonopoleSphereChains Y}
    {mapped : N.checkComplex.cycles} (G : ContactConeCounts N mapped)

theorem stretching : mapped - G.mixed = N.checkComplex.toCycles G.stretchingChain := by
  apply G.separates
  ext i
  simp only [map_sub, Pi.sub_apply, G.mapped_count, G.mixed_count, G.broken_count]
  obtain ⟨k, hk⟩ := G.ends_even i
  have h := congrArg (fun n : ℕ => (n : 𝔽)) hk
  simp only [Nat.cast_add, CharTwo.add_self_eq_zero] at h
  rw [CharTwo.sub_eq_add]
  simpa only [CharTwo.neg_eq] using (add_eq_zero_iff_eq_neg.mp h)

theorem cone_comparison : N.checkComplex.homologyπ G.mixed = N.checkComplex.homologyπ N.contactCycle := by
  have equalCounts : G.large = N.contactCycle := by
    apply G.separates
    funext i
    rw [G.dilated_count, G.contact_count, Nat.card_congr (G.cone_gluing i)]
  exact (class_eq_of_boundary _ G.continuationChain G.continuation).trans
    (congrArg (fun z => N.checkComplex.homologyπ z) equalCounts)

end ContactConeCounts

namespace ReversedMonopoleOperators

variable {Yout Yin : ContactBoundaryGerm I M} {O : MonopoleSphereChains Yout}
  {N : MonopoleSphereChains Yin} {region : Set M} {σ : Type*} {sω : σ}
  (W : ReversedMonopoleOperators region sω O N)

/-- Image of the degree-zero Laurent unit in the actual supplied bar map. -/
def multiplier : SphereBarTower :=
  N.coordinates (ShortComplex.homologyMap W.barMap (O.coordinates.symm 1))

/-- Degree zero and one reducible point mod two determine the whole coefficient. -/
theorem multiplier_eq_one (homogeneous : ∀ n, sphereBarDegree n ≠ 0 → W.multiplier.coeff n = 0)
    (count : W.multiplier.coeff 0 = 1) : W.multiplier = 1 := by
  ext n
  by_cases hn : n = 0
  · simpa [hn] using count
  · rw [homogeneous n (by unfold sphereBarDegree; omega), HahnSeries.coeff_one]
    simp [hn]

/-- The two successive comparisons in Echeverria's proof on the inner complex.
The stretching boundary compares to the intermediate mixed-end cycle; dilating
the cone compares that cycle to the inner contact element in homology. -/
theorem contact_naturality (mixed : N.checkComplex.cycles) (ψ : N.checkComplex.X₁)
    (stretch : ShortComplex.cyclesMap W.checkMap O.contactCycle - mixed = N.checkComplex.toCycles ψ)
    (glue : N.checkComplex.homologyπ mixed = N.checkComplex.homologyπ N.contactCycle) :
    ShortComplex.homologyMap W.checkMap (O.checkComplex.homologyπ O.contactCycle) =
      N.checkComplex.homologyπ N.contactCycle :=
  (class_map _ _ _ _).trans ((class_eq_of_boundary _ ψ stretch).trans glue)

/-- A cycle-level witness for the natural projection square gives the square on
homology for all bar classes. -/
theorem projection_square
    (square : ∀ z : O.bar.cycles, ∃ b : N.checkComplex.X₁,
      ShortComplex.cyclesMap W.checkMap (ShortComplex.cyclesMap O.projection z) -
        ShortComplex.cyclesMap N.projection (ShortComplex.cyclesMap W.barMap z) =
          N.checkComplex.toCycles b)
    (x : O.bar.homology) :
    ShortComplex.homologyMap W.checkMap (ShortComplex.homologyMap O.projection x) =
      ShortComplex.homologyMap N.projection (ShortComplex.homologyMap W.barMap x) := by
  obtain ⟨z, rfl⟩ := (ModuleCat.epi_iff_surjective O.bar.homologyπ).mp inferInstance x
  obtain ⟨b, hb⟩ := square z
  simp only [class_map]
  exact class_eq_of_boundary _ b hb

end ReversedMonopoleOperators

variable [T2Space M] [I.Boundaryless] {p q : M}

/-- Construct E13's readback using the induced homology maps of the canonical
Spin-c chain operators. The analytic and sphere inputs are given in their
respective complexes. The stretching identity and the mixed-to-inner comparison enter separately. -/
def OutwardCutFloerReadback.ofMonopoleChains
    {T : MarkedEnd I p} {D : Set M} {A : DifferentialForm I (twicePunctured p q) 1}
    (C : OutwardContactCut T D A) (a : Fin 3 → ℝ)
    (O : MonopoleSphereChains (contactOuterGerm T a)) (N : MonopoleSphereChains C.innerGerm)
    {σ : Type*} (sω : σ) (W : ReversedMonopoleOperators (contactCobordismRegion T D) sω O N)
    (scalar : ∀ x, N.coordinates (ShortComplex.homologyMap W.barMap x) =
      W.multiplier * O.coordinates x)
    (homogeneous : ∀ n, sphereBarDegree n ≠ 0 → W.multiplier.coeff n = 0)
    (count : W.multiplier.coeff 0 = 1)
    (square : ∀ z : O.bar.cycles, ∃ b : N.checkComplex.X₁,
      ShortComplex.cyclesMap W.checkMap (ShortComplex.cyclesMap O.projection z) -
        ShortComplex.cyclesMap N.projection (ShortComplex.cyclesMap W.barMap z) =
          N.checkComplex.toCycles b)
    (hStandard : O.checkComplex.homologyπ O.contactCycle ≠ 0)
    (mixed : N.checkComplex.cycles) (ψ : N.checkComplex.X₁)
    (stretch : ShortComplex.cyclesMap W.checkMap O.contactCycle - mixed = N.checkComplex.toCycles ψ)
    (glue : N.checkComplex.homologyπ mixed = N.checkComplex.homologyπ N.contactCycle) :
    OutwardCutFloerReadback C a where
  outer := O.model
  inner := N.model
  turned := {
    barMap := (ShortComplex.homologyMap W.barMap).hom
    contactMap := (ShortComplex.homologyMap W.checkMap).hom
    barMap_inCoordinates := fun x => by
      change N.coordinates (ShortComplex.homologyMap W.barMap x) = rankZeroBarSeries * O.coordinates x
      rw [scalar, W.multiplier_eq_one homogeneous count, rankZeroBarSeries_eq_one]
    commutes := W.projection_square square }
  standard_nonzero := hStandard
  naturality := W.contact_naturality mixed ψ stretch glue

end SmoothPoincare.QAF
