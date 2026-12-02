import SmoothPoincare.QAF.ContactCobordismFloer

/-! # Reversed cobordism operators from completed trajectory counts

Prepared for Edward B. Baker III, 2 December 2026, with OpenAI Codex assistance.
Bounded M2F-02-E13 / QAF-F-E06 packet, checkout `da84286b`.
Actual serving model and effort are unavailable.

Inputs are completed linear count maps over `ZMod 2` for the labelled region
and Spin-c structure. The chain formulas use Kronheimer–Mrowka (22.6)–(22.8),
Definitions 22.1.3 and 25.3.3, Proposition 22.2.1, and (25.5). The broken
terms in the check map are Echeverria, arXiv:1808.06564, §2, (6) and (7).
The two unstable-source identities are Kronheimer–Mrowka Lemma 25.3.6
(iii) and (iv) at the degree-zero unit, over the field of two elements.

The model uses completed total differential groups. The unstable summand
in bar degree j corresponds to the unstable group in degree j + 1
(Kronheimer–Mrowka (22.17)). No single absolute degree models the Laurent
tower. Completion and the grading of the genuine counts are analytic inputs.
-/

noncomputable section

open CategoryTheory DifferentialGeometry Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

local notation "𝔽" => ZMod 2
private abbrev CountModules := ModuleCat.{0} 𝔽
local notation "𝓥" => CountModules
local notation "𝓒" => ShortComplex 𝓥

set_option backward.isDefEq.respectTransparency false

private def blockMap {A B C D : 𝓥} (ac : A →ₗ[𝔽] C) (bc : B →ₗ[𝔽] C)
    (ad : A →ₗ[𝔽] D) (bd : B →ₗ[𝔽] D) : A × B →ₗ[𝔽] C × D :=
  (ac.coprod bc).prod (ad.coprod bd)

private theorem blockMap_apply {A B C D : 𝓥} (ac : A →ₗ[𝔽] C) (bc : B →ₗ[𝔽] C)
    (ad : A →ₗ[𝔽] D) (bd : B →ₗ[𝔽] D) (x : A × B) :
    blockMap ac bc ad bd x = (ac x.1 + bc x.2, ad x.1 + bd x.2) := rfl

/-- The completed irreducible, stable and unstable summands at one end, with
the isolated cylinder counts between them. A reducible unstable-to-stable
count and the unrestricted unstable-to-stable count use different strata. -/
structure MonopoleCylinderCounts where
  irreducible : 𝓥
  stable : 𝓥
  unstable : 𝓥
  oo : irreducible →ₗ[𝔽] irreducible
  os : irreducible →ₗ[𝔽] stable
  uo : unstable →ₗ[𝔽] irreducible
  us : unstable →ₗ[𝔽] stable
  redSS : stable →ₗ[𝔽] stable
  redSU : stable →ₗ[𝔽] unstable
  redUS : unstable →ₗ[𝔽] stable
  redUU : unstable →ₗ[𝔽] unstable

namespace MonopoleCylinderCounts

variable (E : MonopoleCylinderCounts)

abbrev Bar : 𝓥 := ModuleCat.of 𝔽 (E.stable × E.unstable)
abbrev Check : 𝓥 := ModuleCat.of 𝔽 (E.irreducible × E.stable)

/-- The bar differential, ordered stable then unstable. -/
def barDifferential : E.Bar →ₗ[𝔽] E.Bar :=
  blockMap E.redSS E.redUS E.redSU E.redUU

/-- The check differential, ordered irreducible then stable. -/
def checkDifferential : E.Check →ₗ[𝔽] E.Check :=
  blockMap E.oo (E.uo.comp E.redSU) E.os (E.redSS + E.us.comp E.redSU)

/-- The actual bar-to-check operator of KM Proposition 22.2.1 over `𝔽₂`. -/
def projection : E.Bar →ₗ[𝔽] E.Check :=
  blockMap 0 E.uo LinearMap.id E.us

end MonopoleCylinderCounts

/-- The three positions of the short complex are copies of a completed total
group, with both recorded boundary maps represented by its one differential. -/
structure MonopoleTotalCoordinates (S : 𝓒) {V : 𝓥} (d : V →ₗ[𝔽] V) where
  previous : S.X₁ ≃ₗ[𝔽] V
  middle : S.X₂ ≃ₗ[𝔽] V
  next : S.X₃ ≃ₗ[𝔽] V
  incoming : ∀ x, middle (S.f x) = d (previous x)
  outgoing : ∀ x, next (S.g x) = d (middle x)

/-- Transport an operator commuting with the total differentials to all three chain positions. -/
def MonopoleTotalCoordinates.chainMap
    {S T : 𝓒} {V W : 𝓥} {d : V →ₗ[𝔽] V} {e : W →ₗ[𝔽] W}
    (O : MonopoleTotalCoordinates S d) (N : MonopoleTotalCoordinates T e)
    (F : V →ₗ[𝔽] W) (hF : ∀ x, e (F x) = F (d x)) : S ⟶ T where
  τ₁ := ModuleCat.ofHom (N.previous.symm.toLinearMap.comp (F.comp O.previous.toLinearMap))
  τ₂ := ModuleCat.ofHom (N.middle.symm.toLinearMap.comp (F.comp O.middle.toLinearMap))
  τ₃ := ModuleCat.ofHom (N.next.symm.toLinearMap.comp (F.comp O.next.toLinearMap))
  comm₁₂ := by
    ext x
    change T.f (N.previous.symm (F (O.previous x))) = N.middle.symm (F (O.middle (S.f x)))
    apply N.middle.injective
    rw [N.incoming, N.previous.apply_symm_apply, N.middle.apply_symm_apply, O.incoming, hF]
  comm₂₃ := by
    ext x
    change T.g (N.middle.symm (F (O.middle x))) = N.next.symm (F (O.next (S.g x)))
    apply N.next.injective
    rw [N.outgoing, N.middle.apply_symm_apply, N.next.apply_symm_apply, O.outgoing, hF]

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]

/-- Count coordinates for both supplied complexes on the same named end.
The three identities read the supplied projection in the cylinder coordinates. -/
structure MonopoleEndTrajectoryModel {Y : ContactBoundaryGerm I M}
    (E : MonopoleSphereChains Y) where
  cylinder : MonopoleCylinderCounts
  bar : MonopoleTotalCoordinates E.bar cylinder.barDifferential
  checkComplex : MonopoleTotalCoordinates E.checkComplex cylinder.checkDifferential
  projection_previous : ∀ x,
    checkComplex.previous (E.projection.τ₁ x) = cylinder.projection (bar.previous x)
  projection_middle : ∀ x,
    checkComplex.middle (E.projection.τ₂ x) = cylinder.projection (bar.middle x)
  projection_next : ∀ x,
    checkComplex.next (E.projection.τ₃ x) = cylinder.projection (bar.next x)

namespace MonopoleEndTrajectoryModel

variable {Y : ContactBoundaryGerm I M} {E : MonopoleSphereChains Y}
  (C : MonopoleEndTrajectoryModel E)

/-- The completed projection commutes with the total differentials because
the actual projection of the end is a short-complex morphism. -/
theorem projection_commutes (x : C.cylinder.Bar) :
    C.cylinder.checkDifferential (C.cylinder.projection x) =
      C.cylinder.projection (C.cylinder.barDifferential x) := by
  let z := C.bar.previous.symm x
  have hz : C.bar.previous z = x := C.bar.previous.apply_symm_apply x
  have hh :
      E.checkComplex.f (E.projection.τ₁ z) = E.projection.τ₂ (E.bar.f z) :=
    DFunLike.congr_fun (congrArg ModuleCat.Hom.hom E.projection.comm₁₂) z
  have h := congrArg C.checkComplex.middle hh
  rw [C.checkComplex.incoming, C.projection_previous, C.projection_middle, C.bar.incoming, hz] at h
  exact h

/-- The actual projection is the transport of KM's formula in all three chain positions. -/
theorem projection_eq_chainMap :
    E.projection = C.bar.chainMap C.checkComplex C.cylinder.projection C.projection_commutes := by
  apply ShortComplex.Hom.ext
  · ext x
    apply C.checkComplex.previous.injective
    change C.checkComplex.previous (E.projection.τ₁ x) =
      C.checkComplex.previous (C.checkComplex.previous.symm (C.cylinder.projection (C.bar.previous x)))
    rw [LinearEquiv.apply_symm_apply, C.projection_previous]
  · ext x
    apply C.checkComplex.middle.injective
    change C.checkComplex.middle (E.projection.τ₂ x) =
      C.checkComplex.middle (C.checkComplex.middle.symm (C.cylinder.projection (C.bar.middle x)))
    rw [LinearEquiv.apply_symm_apply, C.projection_middle]
  · ext x
    apply C.checkComplex.next.injective
    change C.checkComplex.next (E.projection.τ₃ x) =
      C.checkComplex.next (C.checkComplex.next.symm (C.cylinder.projection (C.bar.next x)))
    rw [LinearEquiv.apply_symm_apply, C.projection_next]

end MonopoleEndTrajectoryModel

/-- Completed count blocks on the named reversed cobordism in the chosen Spin-c
structure. Directions are source to target. Barred fields count reducibles. -/
structure ReversedMonopoleTrajectoryCounts (region : Set M) {σ : Type*} (sω : σ)
    {Yout Yin : ContactBoundaryGerm I M} {O : MonopoleSphereChains Yout}
    {N : MonopoleSphereChains Yin}
    (EO : MonopoleEndTrajectoryModel O) (EN : MonopoleEndTrajectoryModel N) where
  oo : EO.cylinder.irreducible →ₗ[𝔽] EN.cylinder.irreducible
  os : EO.cylinder.irreducible →ₗ[𝔽] EN.cylinder.stable
  uo : EO.cylinder.unstable →ₗ[𝔽] EN.cylinder.irreducible
  us : EO.cylinder.unstable →ₗ[𝔽] EN.cylinder.stable
  redSS : EO.cylinder.stable →ₗ[𝔽] EN.cylinder.stable
  redSU : EO.cylinder.stable →ₗ[𝔽] EN.cylinder.unstable
  redUS : EO.cylinder.unstable →ₗ[𝔽] EN.cylinder.stable
  redUU : EO.cylinder.unstable →ₗ[𝔽] EN.cylinder.unstable

namespace ReversedMonopoleTrajectoryCounts

variable {Yout Yin : ContactBoundaryGerm I M} {O : MonopoleSphereChains Yout}
  {N : MonopoleSphereChains Yin} {region : Set M} {σ : Type*} {sω : σ}
  {EO : MonopoleEndTrajectoryModel O} {EN : MonopoleEndTrajectoryModel N}
  (W : ReversedMonopoleTrajectoryCounts region sω EO EN)

/-- KM (25.5), with columns stable and unstable at the incoming end. -/
def bar : EO.cylinder.Bar →ₗ[𝔽] EN.cylinder.Bar :=
  blockMap W.redSS W.redUS W.redSU W.redUU

/-- KM Definition 25.3.3 over `𝔽₂`. Each stable column includes the two
distinct broken terms, one on the incoming cylinder and one on the outgoing. -/
def check : EO.cylinder.Check →ₗ[𝔽] EN.cylinder.Check :=
  blockMap W.oo ((W.uo.comp EO.cylinder.redSU) + (EN.cylinder.uo.comp W.redSU))
    W.os (W.redSS + (W.us.comp EO.cylinder.redSU) + (EN.cylinder.us.comp W.redSU))

/-- The operator of degree +1 in the bar-to-check comparison sends the unstable
summand through the unrestricted cobordism counts. -/
def projectionHomotopy : EO.cylinder.Bar →ₗ[𝔽] EN.cylinder.Check :=
  blockMap 0 W.uo 0 W.us

/-- Compactification identities for the degree-zero unit. The first two are
the bar and check chain identities (KM 25.3.4). The last two are the relations
from KM 25.3.6 (iii) and (iv), with terms moved across the equality over `𝔽₂`. -/
structure ChainIdentities : Prop where
  bar_commutes : ∀ x, EN.cylinder.barDifferential (W.bar x) =
    W.bar (EO.cylinder.barDifferential x)
  check_commutes : ∀ x, EN.cylinder.checkDifferential (W.check x) =
    W.check (EO.cylinder.checkDifferential x)
  unstable_to_irreducible : ∀ u,
    W.oo (EO.cylinder.uo u) + W.uo (EO.cylinder.redSU (EO.cylinder.us u)) +
      EN.cylinder.uo (W.redSU (EO.cylinder.us u)) =
      EN.cylinder.uo (W.redUU u) + W.uo (EO.cylinder.redUU u) +
        EN.cylinder.oo (W.uo u) + EN.cylinder.uo (EN.cylinder.redSU (W.us u))
  unstable_to_stable : ∀ u,
    W.os (EO.cylinder.uo u) + W.redSS (EO.cylinder.us u) +
      W.us (EO.cylinder.redSU (EO.cylinder.us u)) + EN.cylinder.us (W.redSU (EO.cylinder.us u)) =
      W.redUS u + EN.cylinder.us (W.redUU u) + W.us (EO.cylinder.redUU u) +
        EN.cylinder.os (W.uo u) + EN.cylinder.redSS (W.us u) +
        EN.cylinder.us (EN.cylinder.redSU (W.us u))

/-- The two projection composites differ by the differential of the explicit
unstable-count homotopy. The stable column follows directly from the blocks. -/
theorem projection_homotopy_identity (h : W.ChainIdentities) (x : EO.cylinder.Bar) :
    W.check (EO.cylinder.projection x) - EN.cylinder.projection (W.bar x) =
      EN.cylinder.checkDifferential (W.projectionHomotopy x) +
        W.projectionHomotopy (EO.cylinder.barDifferential x) := by
  obtain ⟨s, u⟩ := x
  apply Prod.ext
  · have hu := h.unstable_to_irreducible u
    simp only [check, MonopoleCylinderCounts.projection, bar, MonopoleCylinderCounts.barDifferential,
      MonopoleCylinderCounts.checkDifferential, projectionHomotopy, blockMap_apply, LinearMap.add_apply, LinearMap.comp_apply,
      LinearMap.zero_apply,
      LinearMap.id_apply, Prod.fst_add, Prod.fst_sub, map_add, zero_add, add_zero]
    rw [← sub_eq_zero] at hu ⊢
    convert hu using 1
    abel
  · have hu := h.unstable_to_stable u
    simp only [check, MonopoleCylinderCounts.projection, bar, MonopoleCylinderCounts.barDifferential,
      MonopoleCylinderCounts.checkDifferential, projectionHomotopy, blockMap_apply, LinearMap.add_apply, LinearMap.comp_apply,
      LinearMap.zero_apply,
      LinearMap.id_apply, Prod.snd_add, Prod.snd_sub, map_add, zero_add, add_zero]
    rw [← sub_eq_zero] at hu ⊢
    convert hu using 1
    abel

end ReversedMonopoleTrajectoryCounts

namespace ReversedMonopoleOperators

variable {Yout Yin : ContactBoundaryGerm I M} {O : MonopoleSphereChains Yout}
  {N : MonopoleSphereChains Yin} {region : Set M} {σ : Type*} {sω : σ}
  {EO : MonopoleEndTrajectoryModel O} {EN : MonopoleEndTrajectoryModel N}
  (W : ReversedMonopoleTrajectoryCounts region sω EO EN) (h : W.ChainIdentities)

/-- Assemble the operators on the original named complexes from the count
blocks and their differential identities at both neighboring positions. -/
def ofTrajectoryCounts : ReversedMonopoleOperators region sω O N where
  barMap := EO.bar.chainMap EN.bar W.bar h.bar_commutes
  checkMap := EO.checkComplex.chainMap EN.checkComplex W.check h.check_commutes

theorem ofTrajectoryCounts_bar_middle (x : O.bar.X₂) :
    EN.bar.middle ((ofTrajectoryCounts W h).barMap.τ₂ x) = W.bar (EO.bar.middle x) :=
  EN.bar.middle.apply_symm_apply _

theorem ofTrajectoryCounts_check_middle (x : O.checkComplex.X₂) :
    EN.checkComplex.middle ((ofTrajectoryCounts W h).checkMap.τ₂ x) =
      W.check (EO.checkComplex.middle x) :=
  EN.checkComplex.middle.apply_symm_apply _

private theorem cyclesMap_apply_underlying {S T : 𝓒} (f : S ⟶ T) (z : S.cycles) :
    T.iCycles (ShortComplex.cyclesMap f z) = f.τ₂ (S.iCycles z) :=
  DFunLike.congr_fun (congrArg ModuleCat.Hom.hom (ShortComplex.cyclesMap_i f)) z

/-- The named projection square on cycles, with the explicit boundary from
the unstable-count homotopy. This is the supplier used by E13's readback. -/
theorem ofTrajectoryCounts_projection_boundary (z : O.bar.cycles) :
    ∃ b : N.checkComplex.X₁,
      ShortComplex.cyclesMap (ofTrajectoryCounts W h).checkMap (ShortComplex.cyclesMap O.projection z) -
        ShortComplex.cyclesMap N.projection (ShortComplex.cyclesMap (ofTrajectoryCounts W h).barMap z) =
          N.checkComplex.toCycles b := by
  let x := EO.bar.middle (O.bar.iCycles z)
  refine ⟨EN.checkComplex.previous.symm (W.projectionHomotopy x), ?_⟩
  apply (ModuleCat.mono_iff_injective N.checkComplex.iCycles).mp inferInstance
  apply EN.checkComplex.middle.injective
  have hg : O.bar.g (O.bar.iCycles z) = 0 :=
    DFunLike.congr_fun (congrArg ModuleCat.Hom.hom O.bar.iCycles_g) z
  have hx : EO.cylinder.barDifferential x = 0 := by
    change EO.cylinder.barDifferential (EO.bar.middle (O.bar.iCycles z)) = 0
    rw [← EO.bar.outgoing, hg, map_zero]
  have hb (b : N.checkComplex.X₁) :
      N.checkComplex.iCycles (N.checkComplex.toCycles b) = N.checkComplex.f b :=
    DFunLike.congr_fun (congrArg ModuleCat.Hom.hom N.checkComplex.toCycles_i) b
  simp only [map_sub, cyclesMap_apply_underlying, hb, EN.checkComplex.incoming,
    LinearEquiv.apply_symm_apply]
  rw [ofTrajectoryCounts_check_middle W h, EO.projection_middle,
    EN.projection_middle, ofTrajectoryCounts_bar_middle W h]
  simpa only [hx, map_zero, add_zero] using W.projection_homotopy_identity h x

end ReversedMonopoleOperators

variable [T2Space M] [I.Boundaryless] {p q : M}

/-- Read back the original contact cut from the completed trajectory operators.
The projection square follows from the cylinder and cobordism count identities.
The Laurent multiplier and the two conical comparisons are input on these
particular induced maps. -/
def OutwardCutFloerReadback.ofTrajectoryCounts
    {T : MarkedEnd I p} {D : Set M} {A : DifferentialForm I (twicePunctured p q) 1}
    (C : OutwardContactCut T D A) (a : Fin 3 → ℝ)
    (O : MonopoleSphereChains (contactOuterGerm T a)) (N : MonopoleSphereChains C.innerGerm)
    (EO : MonopoleEndTrajectoryModel O) (EN : MonopoleEndTrajectoryModel N)
    {σ : Type*} (sω : σ) (W : ReversedMonopoleTrajectoryCounts (contactCobordismRegion T D) sω EO EN)
    (h : W.ChainIdentities)
    (scalar : ∀ x,
      N.coordinates (ShortComplex.homologyMap (ReversedMonopoleOperators.ofTrajectoryCounts W h).barMap x) =
        (ReversedMonopoleOperators.ofTrajectoryCounts W h).multiplier * O.coordinates x)
    (homogeneous : ∀ n, sphereBarDegree n ≠ 0 →
      (ReversedMonopoleOperators.ofTrajectoryCounts W h).multiplier.coeff n = 0)
    (count : (ReversedMonopoleOperators.ofTrajectoryCounts W h).multiplier.coeff 0 = 1)
    (hStandard : O.checkComplex.homologyπ O.contactCycle ≠ 0)
    (mixed : N.checkComplex.cycles) (ψ : N.checkComplex.X₁)
    (stretch : ShortComplex.cyclesMap (ReversedMonopoleOperators.ofTrajectoryCounts W h).checkMap
      O.contactCycle - mixed = N.checkComplex.toCycles ψ)
    (glue : N.checkComplex.homologyπ mixed = N.checkComplex.homologyπ N.contactCycle) :
    OutwardCutFloerReadback C a :=
  OutwardCutFloerReadback.ofMonopoleChains C a O N sω
    (ReversedMonopoleOperators.ofTrajectoryCounts W h) scalar homogeneous count
    (ReversedMonopoleOperators.ofTrajectoryCounts_projection_boundary W h) hStandard mixed ψ stretch glue

end SmoothPoincare.QAF
