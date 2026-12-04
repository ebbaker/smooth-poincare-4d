import SmoothPoincare.Master3.CapSpinComparison
import SmoothPoincare.Master3.NormalTurnMonodromy

/-!
# Comparing the host and cap spin covers on the framed boundary

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The inputs are §3 of `homotopy_four_spheres_by_cases.tex` (SHA-256 prefix
`078c0232dd509cd5`) and the F3-B01 framing convention, with Lean
`v4.35.0-rc3`, Mathlib `c55e6e786f49`, and DifferentialGeometry
`788efe978944`.

A boundary frame map and its commuting lift to the host spin cover give
a comparison by actual path lifting. The geometric normalization is
that the vertical boundary turn maps to the full turn in the host
frame fibre, up to based homotopy. This comparison applies to supplied
boundary data.
-/

set_option autoImplicit false

noncomputable section

open DifferentialGeometry.Topology Set
open scoped ContinuousMap

namespace SmoothPoincare.Master3

section CoverMap

variable {X Y E F : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace E] [TopologicalSpace F]
variable {P : E → X} {Q : F → Y}
variable (f : C(X, Y)) (G : C(E, F)) (hG : ∀ e, Q (G e) = f (P e))

private def coverMapFiber {x : X} (u : P ⁻¹' {x}) : Q ⁻¹' {f x} :=
  ⟨G u.1, (hG u.1).trans (congrArg f u.2)⟩

private theorem coverMap_monodromy (hp : IsCoveringMap P) (hq : IsCoveringMap Q)
    {x : X} (γ : Path x x) (u : P ⁻¹' {x}) :
    hq.monodromy (Path.Homotopic.Quotient.mk (γ.map f.continuous))
      (coverMapFiber f G hG u) =
        coverMapFiber f G hG (hp.monodromy (Path.Homotopic.Quotient.mk γ) u) := by
  let g := Path.Homotopic.Quotient.mk γ
  let pc : C(E, X) := ⟨P, hp.continuous⟩
  let qc : C(F, Y) := ⟨Q, hq.continuous⟩
  let Γ := hp.liftPathQuotient g u
  apply hq.monodromy_eq_of_map_eq (Γ.map G)
  have hcomp : qc.comp G = f.comp pc := ContinuousMap.ext hG
  have hCongr {a b : C(E, Y)} (h : a = b) : Γ.map a ≍ Γ.map b := by
    cases h
    rfl
  have hMap : (Γ.map G).map qc ≍ (Γ.map pc).map f :=
    hCongr hcomp
  have hLift : (Γ.map pc).map f ≍ g.map f := by
    change ((hp.liftPathQuotient g u).map ⟨P, hp.continuous⟩).map f ≍ g.map f
    rw [hp.map_liftPathQuotient]
    have hu : P u.1 = x := u.2
    have hv : P (hp.monodromy g u).1 = x := (hp.monodromy g u).2
    exact (heq_of_eq (Path.Homotopic.Quotient.map_cast
      (f := f) (hx := hu) (hy := hv) g)).trans (Path.Homotopic.Quotient.cast_heq _ _)
  exact eq_of_heq (hMap.trans (hLift.trans (Path.Homotopic.Quotient.cast_heq _ _).symm))

private theorem coverMap_moves_iff (hp : IsCoveringMap P) (hq : IsCoveringMap Q)
    {x : X} (hInj : Set.InjOn G (P ⁻¹' {x})) (γ : Path x x) (u : P ⁻¹' {x}) :
    hp.monodromy (Path.Homotopic.Quotient.mk γ) u ≠ u ↔
      hq.monodromy (Path.Homotopic.Quotient.mk (γ.map f.continuous))
        (coverMapFiber f G hG u) ≠ coverMapFiber f G hG u := by
  rw [coverMap_monodromy f G hG hp hq]
  constructor
  · intro h he
    apply h
    exact Subtype.ext (hInj (hp.monodromy (Path.Homotopic.Quotient.mk γ) u).2 u.2
      (congrArg Subtype.val he))
  · intro h he
    exact h (congrArg (coverMapFiber f G hG) he)

end CoverMap

namespace Cap

open SpinFour

variable {V : ConnectedClosedOrientedManifold.{0} 4}
variable {E : Type*} [TopologicalSpace E] [PathConnectedSpace E] [LocallyPathConnectedSpace E]

/-- For a supplied boundary framing and its lift to the host spin cover,
the cap boundary comparison is exactly the host spin bit on the mapped
framed meridian. The vertical hypothesis identifies the actual loop in
the host frame space. -/
theorem exists_boundarySpinHomeomorph_iff_hostMeridianBit (s : SpinLift V)
    (f : C(Boundary × SpinRotation, PositiveFrame V)) {P : E → Boundary × SpinRotation}
    (hP : IsCoveringMap P) (p : SphereTwo)
    (hTwo : Nat.card (P ⁻¹' {((1, p), rotationProjection 1)}) = 2)
    (G : C(E, s.Total)) (hG : ∀ e, s.projection (G e) = f (P e))
    (hInj : Set.InjOn G (P ⁻¹' {((1, p), rotationProjection 1)}))
    (hVertical : (((Path.refl ((1 : Circle), p)).prod fullTurn).map f.continuous).Homotopic
      (normalFrameTurn (f ((1, p), rotationProjection 1)))) :
    (∃ H : E ≃ₜ Boundary × SpinPair, boundaryProjection ∘ H = P) ↔
      s.monodromyBit (f ((1, p), rotationProjection 1))
        (FundamentalGroup.fromPath ⟦(framedMeridian p).map f.continuous⟧) = 1 := by
  let a := f ((1, p), rotationProjection 1)
  let v := (Path.refl ((1 : Circle), p)).prod fullTurn
  obtain ⟨u, _⟩ := Nat.card_eq_two_iff.mp hTwo
  let w := coverMapFiber f G hG u
  have hVClass : FundamentalGroup.fromPath ⟦v.map f.continuous⟧ =
      FundamentalGroup.fromPath ⟦normalFrameTurn a⟧ :=
    Quotient.sound hVertical
  have hVBit : s.monodromyBit a (FundamentalGroup.fromPath ⟦v.map f.continuous⟧) = 1 :=
    hVClass.symm ▸ s.normalFrameTurn_monodromyBit_eq_one a
  have hHostV := (s.monodromyBit_eq_one_iff a
    (FundamentalGroup.fromPath ⟦v.map f.continuous⟧)).mp hVBit w
  have hPV : hP.monodromy (verticalClass p) u ≠ u :=
    (coverMap_moves_iff f G hG hP s.covering hInj v u).mpr hHostV
  have hMeridian := coverMap_moves_iff f G hG hP s.covering hInj (framedMeridian p) u
  have hHostMeridian : s.monodromyBit a
      (FundamentalGroup.fromPath ⟦(framedMeridian p).map f.continuous⟧) = 1 ↔
      s.covering.monodromy ⟦(framedMeridian p).map f.continuous⟧ w ≠ w :=
    twoSheetCharacter_nonzero_iff_moves s.covering (s.twoSheets a) _ w
  exact (exists_boundarySpinHomeomorph_iff_framedMeridian_moves hP p hTwo u hPV).trans
    (hMeridian.trans hHostMeridian.symm)

end Cap

end SmoothPoincare.Master3
