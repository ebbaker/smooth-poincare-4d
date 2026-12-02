import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.RingTheory.LaurentSeries

/-! # The sphere Floer quotient for an outward contact cut

Prepared for Edward B. Baker III with OpenAI Codex assistance on 2 December 2026.
M2F-02-E13 uses checkout `44c03691`, QAF §8.3 (`55d7e97d74be37dc`, SHA-256
prefix), and TAM-E01 (`7b9f2571f378921c`, SHA-256 prefix). Actual serving
model and effort are unavailable.

The completed bar tower and its kernel use the grading of Kronheimer–Mrowka,
*Monopoles and Three-Manifolds* (2007), §39.1. The sphere computation gives
surjectivity onto HM-to (Proposition 3.3.1 and (3.9)–(3.10)). The computation
preceding Proposition 39.1.2 gives the contribution of each Spin-c structure
when the two ends are integral homology spheres and the cobordism has a
negative-definite intersection form and trivial integral first homology.
The rank-zero form is vacuously negative definite. In this case there is one
characteristic vector and one Spin-c structure. The single contribution
survives reduction to characteristic two as in §39.2.
<https://webhomes.maths.ed.ac.uk/~v1ranick/papers/kronmrowka.pdf>

Echeverria (2020), Theorem 1 and diagram (4), supply naturality and the
commutative square for the map from the negative of the convex end to the
negative of the concave end in the canonical Spin-c structure over `ZMod 2`.
Corollary 4 supplies nonvanishing at the standard end.
<https://arxiv.org/abs/1808.06564>

The Floer modules, their sphere identifications, and the cobordism maps and
identities enter the algebra as explicit data.
-/

noncomputable section

namespace SmoothPoincare.QAF

/-- Completed Laurent coordinates on the bar tower of an oriented three-sphere. -/
abbrev SphereBarTower := LaurentSeries (ZMod 2)

/-- In the absolute sphere grading, `1` has degree zero and `U†` has degree `-2`. -/
def sphereBarDegree (exponent : ℤ) : ℤ := -2 * exponent

/-- In the grading of Kronheimer–Mrowka §39.1 the sphere kernel is
`U† · 𝔽₂[[U†]]`, the completed submodule supported in strictly negative degrees. -/
def sphereBarKernel : Submodule (ZMod 2) SphereBarTower where
  carrier := {x | ∀ n : ℤ, n ≤ 0 → x.coeff n = 0}
  zero_mem' := by simp
  add_mem' hx hy := by
    intro n hn
    rw [HahnSeries.coeff_add, hx n hn, hy n hn, add_zero]
  smul_mem' r x hx := by
    intro n hn
    rw [HahnSeries.coeff_smul, hx n hn, smul_zero]

theorem mem_sphereBarKernel_iff {x : SphereBarTower} :
    x ∈ sphereBarKernel ↔ ∀ n : ℤ, 0 ≤ sphereBarDegree n → x.coeff n = 0 := by
  change (∀ n : ℤ, n ≤ 0 → x.coeff n = 0) ↔ _
  have hdegree (n : ℤ) : 0 ≤ sphereBarDegree n ↔ n ≤ 0 := by
    unfold sphereBarDegree
    omega
  simp only [hdegree]

/-- In the completed sphere quotient, the only nonzero class killed by the
`U` action (multiplication by the degree-minus-two monomial) is the unit
class. The hypothesis on a lift `x` expresses vanishing after projection. -/
theorem sphereCheck_eq_unit_of_U_zero (x : SphereBarTower)
    (nonzero : (Submodule.Quotient.mk x : SphereBarTower ⧸ sphereBarKernel) ≠ 0)
    (killed : HahnSeries.single (1 : ℤ) (1 : ZMod 2) * x ∈ sphereBarKernel) :
    (Submodule.Quotient.mk x : SphereBarTower ⧸ sphereBarKernel) = Submodule.Quotient.mk 1 := by
  have negative (n : ℤ) (hn : n < 0) : x.coeff n = 0 := by
    have h := killed (n + 1) (by omega)
    simpa [HahnSeries.coeff_single_mul] using h
  have constant_ne : x.coeff 0 ≠ 0 := by
    intro h
    apply nonzero
    apply (Submodule.Quotient.mk_eq_zero sphereBarKernel).mpr
    intro n hn
    rcases lt_or_eq_of_le hn with hneg | rfl
    · exact negative n hneg
    · exact h
  have constant : x.coeff 0 = 1 := by
    have h : ∀ c : ZMod 2, c ≠ 0 → c = 1 := by decide
    exact h _ constant_ne
  apply (Submodule.Quotient.eq sphereBarKernel).mpr
  intro n hn
  rcases lt_or_eq_of_le hn with hneg | rfl
  · simp [HahnSeries.coeff_one, negative n hneg, ne_of_lt hneg]
  · simp [HahnSeries.coeff_one, constant]

/-- The characteristic-vector sum of Proposition 39.1.2 for rank zero.
The single vector has self-intersection zero. -/
def rankZeroBarSeries : SphereBarTower :=
  ∑ _ : Unit, HahnSeries.single (-((0 + 0) / 8) : ℤ) (1 : ZMod 2)

@[simp] theorem rankZeroBarSeries_eq_one : rankZeroBarSeries = 1 := by
  simp [rankZeroBarSeries]

/-- Algebra of the surjection from HM-bar onto HM-to for one reversed sphere end,
in the absolute Laurent coordinates of §39.1. -/
structure SphereContactTower (Bar Contact : Type*)
    [AddCommGroup Bar] [Module (ZMod 2) Bar]
    [AddCommGroup Contact] [Module (ZMod 2) Contact] where
  barCoordinates : Bar ≃ₗ[ZMod 2] SphereBarTower
  toContact : Bar →ₗ[ZMod 2] Contact
  toContact_surjective : Function.Surjective toContact
  ker_toContact : LinearMap.ker toContact = sphereBarKernel.comap barCoordinates.toLinearMap

section

variable {OuterBar OuterContact InnerBar InnerContact : Type*}
  [AddCommGroup OuterBar] [Module (ZMod 2) OuterBar]
  [AddCommGroup OuterContact] [Module (ZMod 2) OuterContact]
  [AddCommGroup InnerBar] [Module (ZMod 2) InnerBar]
  [AddCommGroup InnerContact] [Module (ZMod 2) InnerContact]
  {outer : SphereContactTower OuterBar OuterContact}
  {inner : SphereContactTower InnerBar InnerContact}

/-- The square for `W†`, from the negative of the outer sphere to the negative
of the inner sphere, together with the rank-zero bar-map readback. -/
structure SphereContactCobordism (outer : SphereContactTower OuterBar OuterContact)
    (inner : SphereContactTower InnerBar InnerContact) where
  barMap : OuterBar →ₗ[ZMod 2] InnerBar
  contactMap : OuterContact →ₗ[ZMod 2] InnerContact
  barMap_inCoordinates : ∀ x, inner.barCoordinates (barMap x) =
    rankZeroBarSeries * outer.barCoordinates x
  commutes : ∀ x, contactMap (outer.toContact x) = inner.toContact (barMap x)

namespace SphereContactCobordism

variable (W : SphereContactCobordism outer inner)

/-- The reversed bar map preserves every coefficient in the common tower. -/
theorem barMap_coordinates (x : OuterBar) :
    inner.barCoordinates (W.barMap x) = outer.barCoordinates x := by
  simpa using W.barMap_inCoordinates x

/-- The reversed bar map is the equivalence induced by the coordinate identifications. -/
def barEquiv : OuterBar ≃ₗ[ZMod 2] InnerBar where
  __ := W.barMap
  invFun x := outer.barCoordinates.symm (inner.barCoordinates x)
  left_inv x := by simp [W.barMap_coordinates]
  right_inv x := by
    apply inner.barCoordinates.injective
    simp [W.barMap_coordinates]

@[simp] theorem barEquiv_apply (x : OuterBar) : W.barEquiv x = W.barMap x := rfl

/-- The same completed graded kernel is pulled back from each sphere. -/
theorem ker_toContact_eq_comap :
    LinearMap.ker outer.toContact = (LinearMap.ker inner.toContact).comap W.barMap := by
  rw [outer.ker_toContact, inner.ker_toContact]
  ext x
  change outer.barCoordinates x ∈ sphereBarKernel ↔
    inner.barCoordinates (W.barMap x) ∈ sphereBarKernel
  rw [W.barMap_coordinates]

/-- The bar equivalence takes the outer kernel onto the inner kernel. -/
theorem map_ker_toContact :
    (LinearMap.ker outer.toContact).map W.barMap = LinearMap.ker inner.toContact := by
  rw [W.ker_toContact_eq_comap]
  exact Submodule.map_comap_eq_of_surjective W.barEquiv.surjective _

/-- The actual bar map descends to an equivalence of the two tower quotients. -/
def quotientEquiv :
    (OuterBar ⧸ LinearMap.ker outer.toContact) ≃ₗ[ZMod 2]
      (InnerBar ⧸ LinearMap.ker inner.toContact) :=
  Submodule.Quotient.equiv _ _ W.barEquiv (by
    exact W.map_ker_toContact)

@[simp] theorem quotientEquiv_mk (x : OuterBar) :
    W.quotientEquiv (Submodule.Quotient.mk x) = Submodule.Quotient.mk (W.barMap x) := rfl

/-- Identify the quotient equivalence with the supplied HM-to map. -/
def contactEquiv : OuterContact ≃ₗ[ZMod 2] InnerContact :=
  ((outer.toContact.quotKerEquivOfSurjective outer.toContact_surjective).symm.trans
    W.quotientEquiv).trans
    (inner.toContact.quotKerEquivOfSurjective inner.toContact_surjective)

@[simp] theorem contactEquiv_apply (x : OuterContact) : W.contactEquiv x = W.contactMap x := by
  obtain ⟨y, rfl⟩ := outer.toContact_surjective x
  simpa [contactEquiv] using (W.commutes y).symm

/-- Naturality for the reversed cobordism transfers nonvanishing to the inner contact class. -/
theorem innerContact_ne_zero {cOuter : OuterContact} {cInner : InnerContact}
    (hOuter : cOuter ≠ 0) (naturality : W.contactMap cOuter = cInner) : cInner ≠ 0 := by
  intro hInner
  apply hOuter
  apply W.contactEquiv.injective
  rw [W.contactEquiv_apply, naturality, hInner, map_zero]

end SphereContactCobordism

end

/-- Multiplication by `U†` is a linear equivalence of the very same bar tower.
It preserves the kernel by inclusion and kills the degree-zero quotient class.
This supplies a counterexample to descending an arbitrary bar isomorphism to an
injective contact flavor map. -/
theorem exists_barEquiv_quotientMap_not_injective :
    ∃ (e : SphereBarTower ≃ₗ[ZMod 2] SphereBarTower)
      (h : sphereBarKernel ≤ sphereBarKernel.comap e.toLinearMap),
      ¬ Function.Injective (sphereBarKernel.mapQ sphereBarKernel e.toLinearMap h) := by
  let e : SphereBarTower ≃ₗ[ZMod 2] SphereBarTower :=
    { toFun x := HahnSeries.single (1 : ℤ) 1 * x
      invFun x := HahnSeries.single (-1 : ℤ) 1 * x
      left_inv x := by simp [← mul_assoc, HahnSeries.single_mul_single]
      right_inv x := by simp [← mul_assoc, HahnSeries.single_mul_single]
      map_add' x y := by simp [mul_add]
      map_smul' r x := by
        ext n
        simp [HahnSeries.coeff_single_mul] }
  have h : sphereBarKernel ≤ sphereBarKernel.comap e.toLinearMap := by
    intro x hx
    change ∀ n : ℤ, n ≤ 0 → x.coeff n = 0 at hx
    change ∀ n : ℤ, n ≤ 0 → (HahnSeries.single (1 : ℤ) (1 : ZMod 2) * x).coeff n = 0
    intro n hn
    rw [HahnSeries.coeff_single_mul, one_mul]
    exact hx _ (by omega)
  refine ⟨e, h, ?_⟩
  intro hinj
  have hzero : (sphereBarKernel.mapQ sphereBarKernel e.toLinearMap h)
      (Submodule.Quotient.mk 1) = 0 := by
    rw [Submodule.mapQ_apply]
    change Submodule.Quotient.mk (HahnSeries.single (1 : ℤ) (1 : ZMod 2) * 1) = 0
    rw [mul_one, Submodule.Quotient.mk_eq_zero]
    intro n hn
    exact HahnSeries.coeff_single_of_ne (by omega)
  have hOne : (1 : SphereBarTower) ∈ sphereBarKernel :=
    (Submodule.Quotient.mk_eq_zero sphereBarKernel).mp
      (hinj (hzero.trans (map_zero _).symm))
  have hCoeff := (mem_sphereBarKernel_iff.mp hOne) 0 (by simp [sphereBarDegree])
  simp [HahnSeries.coeff_one] at hCoeff

end SmoothPoincare.QAF
