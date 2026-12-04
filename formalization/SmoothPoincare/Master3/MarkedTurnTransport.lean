import SmoothPoincare.Master3.MarkedCases

/-!
# Transport of spin monodromy under marked diffeomorphisms

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The input is the oriented marked relation of F3-B01 and §3 of
`homotopy_four_spheres_by_cases.tex` (SHA-256 prefix `078c0232dd509cd5`),
with Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and DifferentialGeometry
`788efe978944`.

The derivative acts on the actual tangent columns of a frame. The marked
cover homeomorphism carries a lifted path to the lift of the derivative
image, so it preserves sheet exchange.
-/

set_option autoImplicit false

noncomputable section

open Bundle Manifold Module Set Topology
open DifferentialGeometry DifferentialGeometry.Topology
open scoped Manifold ContDiff ContinuousMap

namespace SmoothPoincare.Master3

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "I₄" => 𝓘(ℝ, E₄)

variable {V W : ConnectedClosedOrientedManifold.{0} 4}

namespace PositiveFrame

theorem columns_injective : Function.Injective (columns (V := V)) := by
  rintro ⟨p, b, hb⟩ ⟨q, c, hc⟩ h
  have hpq : p = q :=
    congrArg (fun v : Fin 4 → TangentBundle I₄ V.Carrier => (v 0).proj) h
  subst q
  have hbc : b = c := DFunLike.ext _ _ fun i =>
    congrArg (fun v : TangentBundle I₄ V.Carrier => (v.2 : E₄)) (congrFun h i)
  subst c
  rfl

end PositiveFrame

namespace SpinLift

private theorem projection_surjective (s : SpinLift V) : Function.Surjective s.projection := by
  intro a
  obtain ⟨u, _⟩ := Nat.card_eq_two_iff.mp (s.twoSheets a)
  exact ⟨u.1, u.2⟩

/-- The derivative on the actual positive frames. A lift supplies a positive
frame with the specified tangent columns, which determine it uniquely. -/
def derivativeFrameMap (s : SpinLift V) (s' : SpinLift W)
    (f : V.Carrier ≃ₘ⟮𝓡 4, 𝓡 4⟯ W.Carrier)
    (F : s.Total ≃ₜ s'.Total)
    (hF : ∀ u i, (s'.projection (F u)).columns i =
      tangentMap (𝓡 4) (𝓡 4) f ((s.projection u).columns i)) :
    C(PositiveFrame V, PositiveFrame W) where
  toFun a := s'.projection (F ((s.projection_surjective a).choose))
  continuous_toFun := by
    apply continuous_induced_rng.mpr
    apply continuous_pi
    intro i
    refine ((f.contMDiff.continuous_tangentMap (by simp)).comp
      ((continuous_apply i).comp PositiveFrame.continuous_columns)).congr ?_
    intro a
    change tangentMap (𝓡 4) (𝓡 4) f (a.columns i) =
      (s'.projection (F ((s.projection_surjective a).choose))).columns i
    have h := hF ((s.projection_surjective a).choose) i
    rw [(s.projection_surjective a).choose_spec] at h
    exact h.symm

variable (s : SpinLift V) (s' : SpinLift W)
variable (f : V.Carrier ≃ₘ⟮𝓡 4, 𝓡 4⟯ W.Carrier)
variable (F : s.Total ≃ₜ s'.Total)
variable (hF : ∀ u i, (s'.projection (F u)).columns i =
  tangentMap (𝓡 4) (𝓡 4) f ((s.projection u).columns i))

theorem derivativeFrameMap_columns (a : PositiveFrame V) (i : Fin 4) :
    (s.derivativeFrameMap s' f F hF a).columns i =
      tangentMap (𝓡 4) (𝓡 4) f (a.columns i) := by
  change (s'.projection (F ((s.projection_surjective a).choose))).columns i = _
  rw [hF, (s.projection_surjective a).choose_spec]

theorem derivativeFrameMap_point (a : PositiveFrame V) :
    (s.derivativeFrameMap s' f F hF a).point = f a.point :=
  congrArg (fun v : TangentBundle I₄ W.Carrier => v.proj)
    (s.derivativeFrameMap_columns s' f F hF a 0)

theorem derivativeFrameMap_intertwines (u : s.Total) :
    s'.projection (F u) = s.derivativeFrameMap s' f F hF (s.projection u) := by
  apply PositiveFrame.columns_injective
  funext i
  exact (hF u i).trans (s.derivativeFrameMap_columns s' f F hF _ i).symm

theorem derivativeFrameMap_injective : Function.Injective (s.derivativeFrameMap s' f F hF) := by
  have hInv (v : TangentBundle I₄ V.Carrier) :
      tangentMap (𝓡 4) (𝓡 4) f.symm (tangentMap (𝓡 4) (𝓡 4) f v) = v := by
    rw [← tangentMap_comp_at _ (f.symm.mdifferentiable (by simp) _)
      (f.mdifferentiable (by simp) _)]
    have h : (⇑f.symm ∘ ⇑f) = id := funext f.symm_apply_apply
    rw [h, tangentMap_id]
    rfl
  intro a b hab
  apply PositiveFrame.columns_injective
  funext i
  have h : (s.derivativeFrameMap s' f F hF a).columns i =
      (s.derivativeFrameMap s' f F hF b).columns i :=
    congrArg (fun c : PositiveFrame W => c.columns i) hab
  rw [s.derivativeFrameMap_columns s' f F hF a i,
    s.derivativeFrameMap_columns s' f F hF b i] at h
  have h' := congrArg (tangentMap (𝓡 4) (𝓡 4) f.symm) h
  rwa [hInv, hInv] at h'

end SpinLift

namespace SpinLift

/-- An isomorphism intertwining two spin covers over an injective map of frames
preserves the actual monodromy bit of every transported based loop. -/
theorem monodromyBit_map_of_coverHomeomorph (s : SpinLift V) (s' : SpinLift W)
    (d : C(PositiveFrame V, PositiveFrame W)) (hd : Function.Injective d)
    (F : s.Total ≃ₜ s'.Total) (hF : ∀ u, s'.projection (F u) = d (s.projection u))
    {a : PositiveFrame V} (γ : Path a a) :
    s'.monodromyBit (d a) (FundamentalGroup.fromPath ⟦γ.map d.continuous⟧) =
      s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) := by
  let δ := γ.map d.continuous
  let send : s.projection ⁻¹' {a} → s'.projection ⁻¹' {d a} :=
    fun u => ⟨F u.1, (hF u.1).trans (congrArg d u.2)⟩
  have hsInjective : Function.Injective send :=
    fun x y h => Subtype.ext (F.injective (congrArg Subtype.val h))
  have hsSurjective : Function.Surjective send := by
    intro y
    obtain ⟨u, hu⟩ := F.surjective y.1
    have hy : s'.projection y.1 = d a := y.2
    have hp : s.projection u = a := hd ((hF u).symm.trans ((congrArg s'.projection hu).trans hy))
    exact ⟨⟨u, hp⟩, Subtype.ext hu⟩
  have hMono (u : s.projection ⁻¹' {a}) :
      s'.covering.monodromy (Path.Homotopic.Quotient.mk δ) (send u) =
        send (s.covering.monodromy (Path.Homotopic.Quotient.mk γ) u) := by
    let p : γ 0 = s.projection u.1 := γ.source.trans u.2.symm
    let q : δ 0 = s'.projection (send u).1 := δ.source.trans (send u).2.symm
    apply Subtype.ext
    change s'.covering.liftPath δ.toContinuousMap (send u).1 q 1 =
      F (s.covering.liftPath γ.toContinuousMap u.1 p 1)
    let Γ := s.covering.liftPath γ.toContinuousMap u.1 p
    let FC : C(s.Total, s'.Total) := ⟨F, F.continuous⟩
    have hLift : FC.comp Γ = s'.covering.liftPath δ.toContinuousMap (send u).1 q := by
      apply (s'.covering.eq_liftPath_iff' q).mpr
      constructor
      · funext t
        change s'.projection (F (Γ t)) = d (γ t)
        rw [hF]
        exact congrArg d (congrFun (s.covering.liftPath_lifts γ.toContinuousMap u.1 p) t)
      · change F (Γ 0) = F u.1
        exact congrArg F (s.covering.liftPath_zero γ.toContinuousMap u.1 p)
    exact (congrArg (fun c : C(unitInterval, s'.Total) => c 1) hLift).symm
  have hBit : s'.monodromyBit (d a) (FundamentalGroup.fromPath ⟦δ⟧) = 1 ↔
      s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) = 1 := by
    rw [s'.monodromyBit_eq_one_iff, s.monodromyBit_eq_one_iff]
    constructor
    · intro h u he
      apply h (send u)
      exact (hMono u).trans (congrArg send he)
    · intro h u hu
      obtain ⟨x, rfl⟩ := hsSurjective u
      apply h x
      exact hsInjective ((hMono x).symm.trans hu)
  exact (by decide : ∀ x y : ZMod 2, (x = 1 ↔ y = 1) → x = y) _ _ hBit

/-- Transport by the derivative of the chosen diffeomorphism preserves the
spin bit for the given cover-intertwining witness. -/
theorem monodromyBit_derivativeFrameMap (s : SpinLift V) (s' : SpinLift W)
    (f : V.Carrier ≃ₘ⟮𝓡 4, 𝓡 4⟯ W.Carrier) (F : s.Total ≃ₜ s'.Total)
    (hF : ∀ u i, (s'.projection (F u)).columns i =
      tangentMap (𝓡 4) (𝓡 4) f ((s.projection u).columns i))
    {a : PositiveFrame V} (γ : Path a a) :
    let d := s.derivativeFrameMap s' f F hF
    s'.monodromyBit (d a) (FundamentalGroup.fromPath ⟦γ.map d.continuous⟧) =
      s.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) :=
  s.monodromyBit_map_of_coverHomeomorph s' _
    (s.derivativeFrameMap_injective s' f F hF) F
    (s.derivativeFrameMap_intertwines s' f F hF) γ

end SpinLift

/-- A marked equivalence transports the positive frame loops by its very same
derivative, preserving the sheet-exchange test on every based loop. -/
theorem SpinCase.Equivalent.exists_derivative_monodromy {A B : SpinCase} (h : A.Equivalent B) :
    ∃ (f : A.host.Carrier ≃ₘ⟮𝓡 4, 𝓡 4⟯ B.host.Carrier)
      (d : C(PositiveFrame A.host, PositiveFrame B.host)),
      f.preservesOrientation A.host.orientation B.host.orientation ∧
      (∀ c, A.marksCircle c ↔ B.marksCircle ((⟨f, f.continuous⟩ : C(_, _)).comp c)) ∧
      (∀ a i, (d a).columns i = tangentMap (𝓡 4) (𝓡 4) f (a.columns i)) ∧
      ∀ (a : PositiveFrame A.host) (γ : Path a a),
        B.spin.monodromyBit (d a) (FundamentalGroup.fromPath ⟦γ.map d.continuous⟧) =
          A.spin.monodromyBit a (FundamentalGroup.fromPath ⟦γ⟧) := by
  obtain ⟨f, ho, ⟨F, hF⟩, hw⟩ := h
  let d := A.spin.derivativeFrameMap B.spin f F hF
  exact ⟨f, d, ho, hw, A.spin.derivativeFrameMap_columns B.spin f F hF,
    fun _ γ => A.spin.monodromyBit_derivativeFrameMap B.spin f F hF γ⟩

end SmoothPoincare.Master3
