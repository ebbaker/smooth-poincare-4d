import SmoothPoincare.QAF.MarkedFilling
import SmoothPoincare.QAF.DyadicGauge

/-! QAF-F-E05, request revision 1, 2 December 2026, for Edward B. Baker III
with OpenAI Codex. Checkout 273b3271. The final #check elaborates the type
reserved for normalizeEndGauge_restoreExterior. This file declares no witness. -/

noncomputable section

open DifferentialGeometry Manifold Set TopologicalSpace
open SmoothPoincare.MasterTwo
open scoped ContDiff Manifold

namespace SmoothPoincare.QAF

namespace SecondPuncture

/-- Coefficients of Q*β in the raw pair order 01,02,03,12,13,23.
The row a gives β in the unit left-Kähler basis of the positive chart Qx. -/
def reflectedEndForm (a : Fin 3 → ℝ) : PoleTwoForm :=
  let k := (Real.sqrt 2)⁻¹
  covariantExteriorBridge PoleModel 2 (flatCoordinateExteriorTensor
    ![a 0 * k, a 1 * k, -(a 2 * k), a 2 * k, a 1 * k, -(a 0 * k)])

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

def radial (T : MarkedEnd I p) (a : Fin 3 → ℝ) : DifferentialForm I T.neighborhood 1 :=
  (constantEulerPrimitive (reflectedEndForm a)).pullback T.invertedCoord T.invertedCoord_smooth

def exterior (p : M) (D : Set M) (hD : IsClosed D) : Opens M :=
  poleOpen p ⊓ ⟨Dᶜ, hD.isOpen_compl⟩

theorem exterior_le_twice {D : Set M} (hD : IsClosed D) (hq : q ∈ interior D) :
    exterior p D hD ≤ twicePunctured p q :=
  fun _ hx => ⟨hx.1, fun he => hx.2 (he ▸ interior_subset hq)⟩

abbrev dGauge {U : Opens M} (g : C^∞⟮I, U; ℝ⟯) : DifferentialForm I U 1 :=
  (DifferentialForm.ofFunctionMap g).exteriorDerivative

/-- Subtract on V the restriction of the differential of the very same function on X. -/
def normalized (A : DifferentialForm I (twicePunctured p q) 1)
    (g : C^∞⟮I, poleOpen p; ℝ⟯) : DifferentialForm I (twicePunctured p q) 1 :=
  A - restrictSmoothFormOfLE inf_le_left (dGauge g)

/-- One physical tail, one cutoff and the original component labels.
The replacement is universally quantified after the gauge is constructed. -/
def EndGaugeConclusion {n : ℕ} (T : MarkedEnd I p)
    (D : Set M) (hD : IsClosed D) (hq : q ∈ interior D)
    (hclear : T.neighborhood ≤ exterior p D hD)
    (a : Fin n → Fin 3 → ℝ) (A : Fin n → DifferentialForm I (twicePunctured p q) 1) : Prop :=
  let hWV := exterior_le_twice (p := p) hD hq
  let hNV := hclear.trans hWV
  let hNX : T.neighborhood ≤ poleOpen p := hclear.trans inf_le_left
  ∃ (G : Opens M) (hG : G ≤ T.neighborhood) (χ : C^∞⟮I, poleOpen p; ℝ⟯)
    (f : Fin n → C^∞⟮I, T.neighborhood; ℝ⟯) (g : Fin n → C^∞⟮I, poleOpen p; ℝ⟯),
    T.heldTail ⊆ (G : Set M) ∧
    tsupport (χ : poleOpen p → ℝ) ⊆ {x | x.val ∈ T.neighborhood} ∧
    (∀ x : G, χ (Opens.inclusion (hG.trans hNX) x) = 1) ∧
    (∀ i, dGauge (f i) = restrictSmoothFormOfLE hNV (A i) - radial T (a i)) ∧
    (∀ i (x : T.neighborhood), g i (Opens.inclusion hNX x) =
      χ (Opens.inclusion hNX x) * f i x) ∧
    (∀ i (x : poleOpen p), x.val ∉ T.neighborhood → g i x = 0) ∧
    (∀ i, (normalized (A i) (g i)).exteriorDerivative = (A i).exteriorDerivative) ∧
    (∀ i, restrictSmoothFormOfLE (hG.trans hNV) (normalized (A i) (g i)) =
      restrictSmoothFormOfLE hG (radial T (a i))) ∧
    (∀ B : Fin n → DifferentialForm I (poleOpen p) 1,
      (∀ i, restrictSmoothFormOfLE (show exterior p D hD ≤ poleOpen p from inf_le_left) (B i) =
        restrictSmoothFormOfLE hWV (normalized (A i) (g i))) →
      ∀ i, (B i + dGauge (g i)).exteriorDerivative = (B i).exteriorDerivative ∧
        restrictSmoothFormOfLE (show exterior p D hD ≤ poleOpen p from inf_le_left)
          (B i + dGauge (g i)) = restrictSmoothFormOfLE hWV (A i))

end SecondPuncture

open SecondPuncture

variable {H M : Type*} [TopologicalSpace H] [TopologicalSpace M] [T2Space M]
  [ChartedSpace H M] {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ M]
  [I.Boundaryless] {p q : M}

/- Public type reserved in SmoothPoincare.QAF.SecondPunctureRecognition.
D is the image of the given smooth closed ball. Its closed image and the
marked point suffice in this local lemma. The same type serves n = 1 and n = 3. -/
#check (∀ {n : ℕ} (T : MarkedEnd I p) (D : Set M) (hD : IsClosed D)
    (_hDX : D ⊆ (poleOpen p : Set M)) (hq : q ∈ interior D)
    (hclear : T.neighborhood ≤ exterior p D hD)
    (a : Fin n → Fin 3 → ℝ) (A : Fin n → DifferentialForm I (twicePunctured p q) 1),
    (∀ i, restrictSmoothFormOfLE (hclear.trans (exterior_le_twice hD hq))
      (A i).exteriorDerivative = (radial T (a i)).exteriorDerivative) →
    EndGaugeConclusion T D hD hq hclear a A)

end SmoothPoincare.QAF
