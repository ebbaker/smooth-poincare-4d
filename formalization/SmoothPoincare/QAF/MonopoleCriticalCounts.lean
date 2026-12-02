import SmoothPoincare.QAF.MonopoleTrajectoryOperators

/-! # Negative completion and mod-two counts at the critical points

Prepared for Edward B. Baker III with OpenAI Codex assistance, 2 December 2026.
Checkout d0e3292c and the working E13 interfaces. Actual serving settings unavailable.
KM Def. 3.1.3, §22.1 and §§25.2–25.3; Echeverria, arXiv:1808.06564v2,
§2. A torsion grading orbit has been identified with ℤ at each end.
The finite critical sets, isolated moduli and compactification identities are
inputs. The negative completion, its linear operators and the two independently
formed contact cycles are constructed from those inputs. -/

noncomputable section

open CategoryTheory DifferentialGeometry Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped BigOperators ContDiff Manifold

namespace SmoothPoincare.QAF

local notation "𝔽" => ZMod 2

attribute [local instance] FintypeCat.fintype
set_option backward.isDefEq.respectTransparency false

/-- Critical points of one kind, finite in each degree after an origin is chosen. -/
abbrev MonopoleLevels := ℤ → FintypeCat.{0}

/-- Negative completion for a single torsion orbit. Coefficients may extend
arbitrarily far down in degree. Each grade already has a finite basis. -/
def negativeMonopoleChains (G : MonopoleLevels) : Submodule 𝔽 ((j : ℤ) → G j → 𝔽) where
  carrier := {x | ∃ top : ℤ, ∀ j, top < j → ∀ b, x j b = 0}
  zero_mem' := ⟨0, fun _ _ _ => rfl⟩
  add_mem' := by
    rintro x y ⟨m, hm⟩ ⟨n, hn⟩
    exact ⟨max m n, fun j hj b => by
      change x j b + y j b = 0
      rw [hm j (lt_of_le_of_lt (le_max_left ..) hj), hn j (lt_of_le_of_lt (le_max_right ..) hj), add_zero]⟩
  smul_mem' := by
    rintro r x ⟨m, hm⟩
    refine ⟨m, fun j hj b => ?_⟩
    change r • x j b = 0
    rw [hm j hj, smul_zero]

/-- The cut at degree k keeps the quotient by chains in degrees below k.
The transition to a higher cutoff deletes the intervening degrees. -/
@[ext] structure MonopoleTruncations (G : MonopoleLevels) where
  cut : ℤ → (Σ j, (G j).obj) →₀ 𝔽
  below : ∀ k j (b : G j), j < k → cut k ⟨j, b⟩ = 0
  compatible : ∀ k l j (b : G j), k ≤ l → l ≤ j → cut k ⟨j, b⟩ = cut l ⟨j, b⟩

section Truncations

variable {G : MonopoleLevels}

private def cutoffCoefficients (x : negativeMonopoleChains G) (k : ℤ) :
    (Σ j, (G j).obj) →₀ 𝔽 := by
  classical
  let high := fun v : Σ j, (G j).obj => if k ≤ v.1 then x.val v.1 v.2 else 0
  refine Finsupp.ofSupportFinite high ?_
  obtain ⟨top, ht⟩ := x.property
  let fiber := fun j (b : G j) => (⟨j, b⟩ : Σ i, (G i).obj)
  have hfin := (Set.finite_Icc k top).biUnion (fun j _ => Set.finite_range (fiber j))
  apply hfin.subset
  rintro ⟨j, b⟩ h
  change (if k ≤ j then x.val j b else 0) ≠ 0 at h
  by_cases hj : k ≤ j
  · have htop : j ≤ top := by
      by_contra! hh
      simp [ht j hh] at h
    exact mem_iUnion₂.mpr ⟨j, ⟨hj, htop⟩, b, rfl⟩
  · simp [hj] at h

private theorem cutoffCoefficients_apply (x : negativeMonopoleChains G) (k j : ℤ) (b : G j) :
    cutoffCoefficients x k ⟨j, b⟩ = if k ≤ j then x.val j b else 0 := by
  rfl

/-- Reconstruction from finite truncations. The highest occupied degree of
the cut at zero bounds all nonnegative coefficients of the reconstructed chain. -/
def MonopoleTruncations.assemble (Q : MonopoleTruncations G) : negativeMonopoleChains G := by
  classical
  refine ⟨fun j b => Q.cut j ⟨j, b⟩, ?_⟩
  obtain ⟨top, ht⟩ := ((Q.cut 0).support.finite_toSet.image Sigma.fst).bddAbove
  refine ⟨max 0 top, fun j hj b => ?_⟩
  change Q.cut j ⟨j, b⟩ = 0
  rw [← Q.compatible 0 j j b (by omega) le_rfl]
  by_contra h
  have htop : j ≤ top := ht ⟨⟨j, b⟩, Finsupp.mem_support_iff.mpr h, rfl⟩
  omega

/-- A bounded-above coefficient vector gives precisely one coherent family
of finite truncations. The underlying bijection realizes the KM completion
for these finite graded fibers. -/
def negativeMonopoleCompletionEquiv (G : MonopoleLevels) :
    negativeMonopoleChains G ≃ MonopoleTruncations G where
  toFun x := {
    cut := cutoffCoefficients x
    below := fun k j b hj => by simp [cutoffCoefficients_apply, hj.not_ge]
    compatible := fun k l j b hkl hlj => by
      simp [cutoffCoefficients_apply, hlj, hkl.trans hlj] }
  invFun := MonopoleTruncations.assemble
  left_inv x := by
    ext j b
    change cutoffCoefficients x j ⟨j, b⟩ = x.val j b
    simp [cutoffCoefficients_apply]
  right_inv Q := by
    apply MonopoleTruncations.ext
    funext k
    ext ⟨j, b⟩
    change cutoffCoefficients Q.assemble k ⟨j, b⟩ = _
    rw [cutoffCoefficients_apply]
    split_ifs with hj
    · exact (Q.compatible k j j b hj le_rfl).symm
    · exact (Q.below k j b (lt_of_not_ge hj)).symm

end Truncations

/-- The fixed-index isolated moduli at all admissible pairs for one block.
The relative index fixes the source degree for each target degree. -/
structure IsolatedMonopoleCounts (G H : MonopoleLevels) (shift : ℤ) where
  moduli : (j : ℤ) → G (j - shift) → H j → FintypeCat.{0}

namespace IsolatedMonopoleCounts

variable {G H : MonopoleLevels} {shift : ℤ} (P : IsolatedMonopoleCounts G H shift)

/-- Count every isolated solution at the required index, including multiplicities
from the sum over components, against the source chain. -/
def operator : negativeMonopoleChains G →ₗ[𝔽] negativeMonopoleChains H where
  toFun x := ⟨fun j b => ∑ a, (Nat.card (P.moduli j a b) : 𝔽) * x.val (j - shift) a, by
    obtain ⟨m, hm⟩ := x.property
    exact ⟨m + shift, fun j hj b => Finset.sum_eq_zero fun a _ => by rw [hm _ (by omega), mul_zero]⟩⟩
  map_add' x y := by
    ext j b
    change (∑ a, _ * (x.val _ a + y.val _ a)) = _ + _
    simp [mul_add, Finset.sum_add_distrib]
  map_smul' r x := by
    ext j b
    change (∑ a, _ * (r * x.val _ a)) = r * _
    simp [Finset.mul_sum, mul_left_comm]

theorem operator_coeff (x : negativeMonopoleChains G) (j : ℤ) (b : H j) :
    (P.operator x).val j b = ∑ a, (Nat.card (P.moduli j a b) : 𝔽) * x.val (j - shift) a := rfl

end IsolatedMonopoleCounts

/-- The three kinds are those of the blown-up configuration space on the
negative boundary, with a single common choice of grading origin. -/
structure MonopoleCriticalPoints where
  irreducible : MonopoleLevels
  stable : MonopoleLevels
  unstable : MonopoleLevels

/-- For a cylinder the component spaces are unparametrized trajectories; for
a cobordism they are solutions on its cylindrical completion in one Spin-c
structure. An unstable generator of ordinary degree j+1 lies in bar degree j
(KM (22.17)), forcing the two off-diagonal barred shifts. -/
structure MonopoleModuliBlocks (G H : MonopoleCriticalPoints) (degree : ℤ) where
  oo : IsolatedMonopoleCounts G.irreducible H.irreducible degree
  os : IsolatedMonopoleCounts G.irreducible H.stable degree
  uo : IsolatedMonopoleCounts G.unstable H.irreducible degree
  us : IsolatedMonopoleCounts G.unstable H.stable degree
  redSS : IsolatedMonopoleCounts G.stable H.stable degree
  redSU : IsolatedMonopoleCounts G.stable H.unstable (degree + 1)
  redUS : IsolatedMonopoleCounts G.unstable H.stable (degree - 1)
  redUU : IsolatedMonopoleCounts G.unstable H.unstable degree

def MonopoleModuliBlocks.cylinder {G : MonopoleCriticalPoints} (P : MonopoleModuliBlocks G G (-1)) :
    MonopoleCylinderCounts where
  irreducible := ModuleCat.of 𝔽 (negativeMonopoleChains G.irreducible)
  stable := ModuleCat.of 𝔽 (negativeMonopoleChains G.stable)
  unstable := ModuleCat.of 𝔽 (negativeMonopoleChains G.unstable)
  oo := P.oo.operator
  os := P.os.operator
  uo := P.uo.operator
  us := P.us.operator
  redSS := P.redSS.operator
  redSU := P.redSU.operator
  redUS := P.redUS.operator
  redUU := P.redUU.operator

/-- Counts on one contact end with its canonical asymptotic solution. The
support bound also allows a cycle concentrated in one absolute grading. -/
structure ContactEndModuli (G : MonopoleLevels) where
  moduli : (j : ℤ) → G j → FintypeCat.{0}
  bounded : ∃ top : ℤ, ∀ j, top < j → ∀ b, (Nat.card (moduli j b) : 𝔽) = 0

def ContactEndModuli.chain {G : MonopoleLevels} (P : ContactEndModuli G) :
    negativeMonopoleChains G :=
  ⟨fun j b => Nat.card (P.moduli j b), P.bounded⟩

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [ChartedSpace H M]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]

/-- End data before computing homology. Each cone is counted independently
of the cobordism. KM supplies the cylinder identities; the last identity is
the boundary count for the single contact end. -/
structure NegativeMonopoleEnd (Y : ContactBoundaryGerm I M) where
  critical : MonopoleCriticalPoints
  trajectories : MonopoleModuliBlocks critical critical (-1)
  bar_squared : trajectories.cylinder.barDifferential.comp trajectories.cylinder.barDifferential = 0
  check_squared : trajectories.cylinder.checkDifferential.comp trajectories.cylinder.checkDifferential = 0
  projection_commutes : ∀ x, trajectories.cylinder.checkDifferential (trajectories.cylinder.projection x) =
    trajectories.cylinder.projection (trajectories.cylinder.barDifferential x)
  contactO : ContactEndModuli critical.irreducible
  contactS : ContactEndModuli critical.stable
  contact_closed : trajectories.cylinder.checkDifferential (contactO.chain, contactS.chain) = 0

namespace NegativeMonopoleEnd

variable {Y : ContactBoundaryGerm I M} (E : NegativeMonopoleEnd Y)

abbrev bar := ShortComplex.moduleCatMk _ _ E.bar_squared
abbrev checkComplex := ShortComplex.moduleCatMk _ _ E.check_squared

private def totalCoordinates {V : ModuleCat.{0} 𝔽} (d : V →ₗ[𝔽] V) (hd : d.comp d = 0) :
    MonopoleTotalCoordinates (ShortComplex.moduleCatMk d d hd) d where
  previous := LinearEquiv.refl _ _
  middle := LinearEquiv.refl _ _
  next := LinearEquiv.refl _ _
  incoming _ := rfl
  outgoing _ := rfl

def projection : E.bar ⟶ E.checkComplex :=
  (totalCoordinates _ E.bar_squared).chainMap (totalCoordinates _ E.check_squared)
    E.trajectories.cylinder.projection E.projection_commutes

def contactCycle : E.checkComplex.cycles :=
  E.checkComplex.moduleCatCyclesIso.inv ⟨(E.contactO.chain, E.contactS.chain), E.contact_closed⟩

/-- The actual coefficient vector of the constructed cycle recovers the
independent mod-two contact counts in both check summands. -/
theorem contactCycle_coefficients :
    E.checkComplex.iCycles E.contactCycle = (E.contactO.chain, E.contactS.chain) := by
  exact DFunLike.congr_fun (congrArg ModuleCat.Hom.hom E.checkComplex.moduleCatCyclesIso_inv_iCycles)
    ⟨_, E.contact_closed⟩

/-- KM's sphere calculation in the absolute bar coordinate at this end. -/
structure SphereCoordinates where
  coordinates : E.bar.homology ≃ₗ[𝔽] SphereBarTower
  surjective : Function.Surjective (ShortComplex.homologyMap E.projection)
  kernel : LinearMap.ker (ShortComplex.homologyMap E.projection).hom =
    sphereBarKernel.comap coordinates.toLinearMap

def sphereChains (S : E.SphereCoordinates) : MonopoleSphereChains Y where
  bar := E.bar
  checkComplex := E.checkComplex
  projection := E.projection
  coordinates := S.coordinates
  projection_surjective := S.surjective
  kernel_in_coordinates := S.kernel
  contactCycle := E.contactCycle

def trajectoryModel (S : E.SphereCoordinates) : MonopoleEndTrajectoryModel (E.sphereChains S) where
  cylinder := E.trajectories.cylinder
  bar := totalCoordinates _ E.bar_squared
  checkComplex := totalCoordinates _ E.check_squared
  projection_previous _ := rfl
  projection_middle _ := rfl
  projection_next _ := rfl

end NegativeMonopoleEnd

/-- Bind every entry of the turned map to its isolated moduli before using KM's
chain comparison. Geometric identification with the actual canonical moduli
on this region, and the proofs of their compactification identities, are external. -/
def MonopoleModuliBlocks.turnedCounts {Yout Yin : ContactBoundaryGerm I M}
    (O : NegativeMonopoleEnd Yout) (N : NegativeMonopoleEnd Yin)
    (SO : O.SphereCoordinates) (SN : N.SphereCoordinates)
    (region : Set M) {σ : Type*} (sω : σ) (P : MonopoleModuliBlocks O.critical N.critical 0) :
    ReversedMonopoleTrajectoryCounts region sω (O.trajectoryModel SO) (N.trajectoryModel SN) where
  oo := P.oo.operator
  os := P.os.operator
  uo := P.uo.operator
  us := P.us.operator
  redSS := P.redSS.operator
  redSU := P.redSU.operator
  redUS := P.redUS.operator
  redUU := P.redUU.operator

end SmoothPoincare.QAF
