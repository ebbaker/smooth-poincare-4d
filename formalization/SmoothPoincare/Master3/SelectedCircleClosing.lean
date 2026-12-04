import SmoothPoincare.Master3.AttachingLinearFrames
import SmoothPoincare.Master3.OrientedClosingTransport
import SmoothPoincare.Master3.ChosenSpinHostReturn
import SmoothPoincare.Master3.BeltTubeReturn

/-! # Closing the chosen circle with its host spin label

4 December 2026 (America/New_York), prepared for Edward B. Baker III with
OpenAI Codex. F3-E02 at `0903a26a`. Both the selected smooth closing and the
marked return use the given spin cover of the host.
-/
noncomputable section
open Set DifferentialGeometry DifferentialGeometry.Topology Manifold
open scoped Manifold ContDiff
namespace SmoothPoincare.Master3
namespace CircleExterior.Chart
variable {A : SpinCase} (T : Chart A)

/-- The reference label is selected exactly when its framed core exchanges sheets. -/
def selectedTurn : Bool := decide (T.framedCore.monodromyBit A.spin = 0)

/-- The selected label gives an isomorphism on the entire boundary frame space,
and any other compatible smooth attachment has the same label. -/
theorem matchesCap_iff_selectedTurn (j : Bool) :
    (∃ H : Cap.HostSpinPullback A.spin (Cap.attachingFrameMap T j) ≃ₜ Cap.Boundary × SpinFour.SpinPair,
      Cap.boundaryProjection ∘ H = Cap.HostSpinPullback.projection A.spin (Cap.attachingFrameMap T j)) ↔
        j = T.selectedTurn := by
  rw [Cap.attachingSpin_matchesCap_iff,selectedTurn]
  exact (by decide : ∀ (m : ZMod 2) (b : Bool), (m + (if b then 1 else 0) = 1) ↔ b = decide (m = 0)) _ j

/-- The same selected label matches the bounding cap spin over all positive
linear frames of the attaching boundary. -/
theorem linearMatchesCap_iff_selectedTurn (j : Bool) :
    (∃ H : Cap.LinearHostSpinPullback T A.spin j ≃ₜ Cap.LinearBoundarySpinTotal,
      Cap.linearBoundarySpinProjection ∘ H = Cap.linearHostSpinProjection T A.spin j) ↔
        j = T.selectedTurn :=
  (Cap.attachingLinearSpin_matchesCap_iff_orthogonal T A.spin j).trans (T.matchesCap_iff_selectedTurn j)

/-- The compact oriented smooth four-manifold obtained with the unique compatible attachment. -/
def selectedClosing : ConnectedClosedOrientedManifold.{0} 4 :=
  T.closedOrientedClosing T.selectedTurn (T.smoothAtlas T.selectedTurn)

local instance : Fact (Module.finrank ℝ Normal = 2 + 1) := ⟨by simp⟩

/-- The belt in the selected closing is its embedded centre image. -/
theorem selectedBelt_embedded :
    Manifold.IsSmoothEmbedding (N := T.selectedClosing.Carrier) (𝓡 2) (𝓡 4) ∞
      (T.beltMap (Cap.attachingHomeomorph T.selectedTurn) : SphereTwo → T.selectedClosing.Carrier) ∧
    range (T.beltMap (Cap.attachingHomeomorph T.selectedTurn)) = T.belt (Cap.attachingHomeomorph T.selectedTurn) :=
  T.belt_smoothEmbedding T.selectedTurn (T.smoothAtlas T.selectedTurn)

theorem selectedClosing_simplyConnected : SimplyConnectedSpace T.selectedClosing.Carrier :=
  T.simplyConnectedSpace_closing _

theorem selectedClosing_eulerChar : Homology.eulerChar ℚ (TopCat.of T.selectedClosing.Carrier) = 2 := by
  change Homology.eulerChar ℚ (TopCat.of (T.Closing _)) = 2
  rw [T.eulerChar_closing,A.eulerChar_zero,zero_add]

/-- On the original marked host quotient, removing this chosen belt and
returning its tube with the pulled-back host spin gives the starting case. -/
theorem chosenHostReturn_quotient :
    Quotient.mk spinCaseSetoid (T.chosenSpinHostReturn (Cap.attachingHomeomorph T.selectedTurn)) =
      Quotient.mk spinCaseSetoid A :=
  Quotient.sound (T.chosenSpinHostReturn_equivalent _)

/-- The actual alignment of charts transports the selected label by the
specified covering isomorphism over the ambient derivative. -/
theorem selectedTurn_aligned {B : SpinCase} (U : Chart B)
    (f : A.host.Carrier ≃ₘ⟮𝓡 4,𝓡 4⟯ B.host.Carrier) (hf : T.AlignedOnCut U f)
    (F : A.spin.Total ≃ₜ B.spin.Total)
    (hF : ∀ u i, (B.spin.projection (F u)).columns i =
      tangentMap (𝓡 4) (𝓡 4) f ((A.spin.projection u).columns i)) :
    T.selectedTurn = U.selectedTurn := by
  have h := T.spinFramingLabel_alignedOnCut U f F hF hf
  have eqBit : T.framedCore.monodromyBit A.spin = U.framedCore.monodromyBit B.spin :=
    (by decide : ∀ x y : ZMod 2, spinFramingLabel x = spinFramingLabel y → x = y) _ _ h
  simp only [selectedTurn,eqBit]

end CircleExterior.Chart

/-- For a sphere pair with a chosen smooth disk chart, replacing the tube
and returning the cap with inverse boundary labels gives its marked quotient class. -/
theorem BeltPair.Tube.chosenPairReturn_quotient {K : BeltPair} (N : K.Tube) (j : Bool) :
    Quotient.mk beltPairSetoid (N.returnedPair j) = Quotient.mk beltPairSetoid K :=
  Quotient.sound (N.returnedPair_equivalent j)

end SmoothPoincare.Master3
