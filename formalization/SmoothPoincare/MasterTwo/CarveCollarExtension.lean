import SmoothPoincare.MasterTwo.CarveRoundedTransport
import DifferentialGeometry.Topology.Manifold.PartialDiffeomorphTrans

/-! # The signed extension of a transported rounded exterior

The compact map is evaluated only on the compact piece. Attach the signed
R03 collar in its own parameters, sewing its inward half by the actual
rounded lift. Both spaces use the same parameters including at zero.
Prepared for Edward B. Baker III with OpenAI Codex assistance, 3 December 2026.
Input is CRV E01 and formal 03 R10. Actual serving variant and effort unavailable.
The adjunction is topological. On matched smooth collar charts the two
coordinate expressions of the local comparison are smooth inverses.
-/

open DifferentialGeometry.Topology Manifold Set
open scoped Manifold ContDiff

namespace SmoothPoincare.MasterTwo

noncomputable section

abbrev CarveSignedMark := {p : StandardCarveDirectionLevel // |p.2| < 1 / 64}
abbrev CarveInwardMark := {p : CarveSignedMark // 0 ≤ p.val.2}

/-- The point used to attach the auxiliary collar lies on the actual
rounded carrier, also on the zero slice. -/
def carveInwardCollarPoint (p : CarveInwardMark) : standardTwoCarveExterior :=
  ⟨standardCarveSphereCollarLift p.val.val p.val.property,
    (standardTwoCarveExterior_collar_iff _ _).2 p.property⟩

section PlacedShells

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Each chart receives the physical coordinates (w,t). The CRV upper bound
is read at u = exp(-t) w. The rest contains the unchanged piece and its
open overlaps with the two supports. -/
def carveRoundedPieces (rest : Set X) (shell : Fin 2 → Circle → ℂ × ℝ → X) : Set X :=
  rest ∪ {x | ∃ i θ, ∃ p ∈ RoundedCarveProfile.shellCarrier standardRoundedCarve.height,
    shell i θ (RoundedCarveProfile.shellUnshear p) = x}

/-- Rounding anew in the two carried coordinate systems produces precisely
the image of the source exterior, overlaps included. -/
theorem carveRoundedPieces_image (φ : X ≃ₜ Y) (rest : Set X)
    (shell : Fin 2 → Circle → ℂ × ℝ → X) :
    φ '' carveRoundedPieces rest shell =
      carveRoundedPieces (φ '' rest) (fun i θ ↦ φ ∘ shell i θ) := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    obtain hx | ⟨i, θ, p, hp, rfl⟩ := hx
    · exact Or.inl ⟨x, hx, rfl⟩
    · exact Or.inr ⟨i, θ, p, hp, rfl⟩
  · rintro (⟨x, hx, rfl⟩ | ⟨i, θ, p, hp, rfl⟩)
    · exact ⟨x, Or.inl hx, rfl⟩
    · exact ⟨_, Or.inr ⟨i, θ, p, hp, rfl⟩, rfl⟩

/-- For either label the actual top point has coordinates
(w,t)=(exp(h(u))u,h(u)). It belongs to both independently cut carriers
and the compact inverse returns its original physical chart value. -/
theorem carveRoundedPieces_graph (φ : X ≃ₜ Y) (rest : Set X)
    (shell : Fin 2 → Circle → ℂ × ℝ → X) (i : Fin 2) (θ : Circle)
    (u : ℂ) (hu : ‖u‖ < 2) :
    let h := standardRoundedCarve.height u
    let x := shell i θ (Real.exp h • u, h)
    x ∈ carveRoundedPieces rest shell ∧
      φ x ∈ carveRoundedPieces (φ '' rest) (fun j a ↦ φ ∘ shell j a) ∧
      φ.symm (φ x) = x := by
  have hlow : -(1 / 8 : ℝ) < standardRoundedCarve.height u :=
    lt_of_lt_of_le (by norm_num) (standardRoundedCarve.height_nonneg u)
  have hmem : (u, standardRoundedCarve.height u) ∈
      RoundedCarveProfile.shellCarrier standardRoundedCarve.height := ⟨hu, hlow, le_rfl⟩
  exact ⟨Or.inr ⟨i, θ, _, hmem, rfl⟩, Or.inr ⟨i, θ, _, hmem, rfl⟩,
    φ.symm_apply_apply _⟩

end PlacedShells

/-- Only collar points need a source realization. The complementary compact
four-manifold can be arbitrary. -/
abbrev CarveInwardCollarImage := Set.range carveInwardCollarPoint

section Extension
variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  (φ : X ≃ₜ Y) (place : CarveInwardCollarImage → X)

/-- Sew the actual inward lift, using the original inward collar chart. -/
def carveCollarSeam (p : CarveInwardMark) : X :=
  place ⟨carveInwardCollarPoint p, p, rfl⟩

/-- Extend the same compact comparison to the collar completion. On the
inward half its two descriptions are identified by the actual seam. -/
def carveCollarExtension :
    AdjunctionSpace (Subtype.val : CarveInwardMark → CarveSignedMark) (carveCollarSeam place) ≃ₜ
    AdjunctionSpace (Subtype.val : CarveInwardMark → CarveSignedMark)
      (carveCollarSeam (φ ∘ place)) :=
  adjunctionHomeomorph _ _ _ _ (Equiv.refl _) (Homeomorph.refl _) φ
    (fun _ ↦ rfl) (fun _ ↦ rfl)

theorem carveCollarExtension_compact (x : X) (y : Y) :
    carveCollarExtension φ place (adjunctionLower _ x) = adjunctionLower _ (φ x) ∧
    (carveCollarExtension φ place).symm (adjunctionLower _ y) = adjunctionLower _ (φ.symm y) :=
  ⟨rfl, rfl⟩

theorem carveCollarExtension_signed (p : CarveSignedMark) :
    carveCollarExtension φ place (adjunctionCell _ _ p) = adjunctionCell _ _ p ∧
    (carveCollarExtension φ place).symm (adjunctionCell _ _ p) = adjunctionCell _ _ p :=
  ⟨rfl, rfl⟩

/-- On the overlap the extension really takes the lifted point to its compact
image under the supplied map. The inverse uses the very same point. -/
theorem carveCollarExtension_seam (p : CarveInwardMark) :
    carveCollarExtension φ place (adjunctionCell _ _ p.val) =
      adjunctionLower _ (φ (place ⟨carveInwardCollarPoint p, p, rfl⟩)) ∧
    (carveCollarExtension φ place).symm (adjunctionCell _ _ p.val) =
      adjunctionLower _ (place ⟨carveInwardCollarPoint p, p, rfl⟩) :=
  ⟨adjunction_coherence _ _ p, adjunction_coherence _ _ p⟩

/-- A signed representative comes from the compact piece exactly on the
inward half. Only the physical collar is assumed embedded. -/
theorem carveCollarExtension_compact_iff (hinj : Function.Injective (carveCollarSeam place))
    (p : CarveSignedMark) :
    (∃ y : Y, adjunctionCell Subtype.val (carveCollarSeam (φ ∘ place)) p =
      adjunctionLower _ y) ↔ 0 ≤ p.val.2 := by
  have hi : Function.Injective (carveCollarSeam (φ ∘ place)) := φ.injective.comp hinj
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨a, ha, _⟩ := (adjunction_cell_eq_lower_iff _ _ hi _ _).mp hy
    exact ha ▸ a.property
  · intro h
    exact ⟨_, adjunction_coherence _ _ (⟨p, h⟩ : CarveInwardMark)⟩

end Extension

section SmoothCharts
variable {E H L EX HX X EY HY Y : Type*}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  [TopologicalSpace L] [ChartedSpace H L]
  [NormedAddCommGroup EX] [NormedSpace ℝ EX] [TopologicalSpace HX]
  [TopologicalSpace X] [ChartedSpace HX X]
  [NormedAddCommGroup EY] [NormedSpace ℝ EY] [TopologicalSpace HY]
  [TopologicalSpace Y] [ChartedSpace HY Y]
  {I : ModelWithCorners ℝ E H} {IX : ModelWithCorners ℝ EX HX}
  {IY : ModelWithCorners ℝ EY HY}

/-- Restrict the single supplied smooth map to the two domains cut in their
own actual placed shells. Their membership equivalence follows from the
coordinate inequalities, including along the overlap with the rest. -/
def carvePlacedDiffeomorph
    (φ : X ≃ₘ⟮IX, IY⟯ Y) (rest : Set X) (shell : Fin 2 → Circle → ℂ × ℝ → X)
    [ChartedSpace H (carveRoundedPieces rest shell)]
    [ChartedSpace H (carveRoundedPieces (φ '' rest) (fun i θ ↦ φ ∘ shell i θ))]
    (hX : IsImmersion I IX ∞ (Subtype.val : carveRoundedPieces rest shell → X))
    (hY : IsImmersion I IY ∞ (Subtype.val :
      carveRoundedPieces (φ '' rest) (fun i θ ↦ φ ∘ shell i θ) → Y)) :
    carveRoundedPieces rest shell ≃ₘ⟮I, I⟯
      carveRoundedPieces (φ '' rest) (fun i θ ↦ φ ∘ shell i θ) :=
  carveRoundedDiffeomorph φ _ _ (fun x ↦ by
    change _ ↔ φ.toHomeomorph x ∈ carveRoundedPieces (φ.toHomeomorph '' rest)
      (fun i θ ↦ φ.toHomeomorph ∘ shell i θ)
    rw [← carveRoundedPieces_image φ.toHomeomorph rest shell]
    constructor
    · exact fun hx ↦ ⟨x, hx, rfl⟩
    · rintro ⟨z, hz, he⟩
      exact φ.injective he ▸ hz) hX hY

/-- In two signed chart realizations of the same parameter patch, extend by
reading the source coordinates and writing them into the target. The type
contains smoothness of both directions on their actual domains. -/
def carveSignedChartChange (a : PartialDiffeomorph I IX L X ∞)
    (b : PartialDiffeomorph I IY L Y ∞) : PartialDiffeomorph IX IY X Y ∞ :=
  a.symm.trans b

theorem carveSignedChartChange_mark (a : PartialDiffeomorph I IX L X ∞)
    (b : PartialDiffeomorph I IY L Y ∞) {p : L} (ha : p ∈ a.source) (hb : p ∈ b.source) :
    a p ∈ (carveSignedChartChange a b).source ∧ b p ∈ (carveSignedChartChange a b).target ∧
      carveSignedChartChange a b (a p) = b p ∧ (carveSignedChartChange a b).symm (b p) = a p := by
  have ea := a.symm_apply_apply ha
  have eb := b.symm_apply_apply hb
  refine ⟨⟨a.toPartialEquiv.map_source ha, ?_⟩, ⟨b.toPartialEquiv.map_source hb, ?_⟩, ?_, ?_⟩
  · change a.symm (a p) ∈ b.source
    rwa [ea]
  · change b.symm (b p) ∈ a.source
    rwa [eb]
  · exact congrArg b ea
  · exact congrArg a eb

/-- Transport every real normal vector of an ordered product chart, including
at a fixed boundary value of its cocore coordinate. Smoothness is needed
only along the normal slice there. The inverse derivative recovers it. -/
theorem carveProduct_normal_frame {ι W : Type*} (φ : X ≃ₘ^∞⟮IX, IY⟯ Y)
    (product : ι → ℂ → W → X) (i : ι) (w : W) (z : ℂ)
    (hd : MDifferentiableAt 𝓘(ℝ, ℂ) IX (fun u ↦ product i u w) z) (v : ℂ) :
    let e := fun u ↦ product i u w
    let f := (φ : X → Y) ∘ e
    mfderiv 𝓘(ℝ, ℂ) IY f z v =
      mfderiv IX IY φ (e z) (mfderiv 𝓘(ℝ, ℂ) IX e z v) ∧
    mfderiv IY IX φ.symm (f z) (mfderiv 𝓘(ℝ, ℂ) IY f z v) =
      mfderiv 𝓘(ℝ, ℂ) IX e z v := by
  dsimp only
  have hf := (φ.contMDiff.mdifferentiableAt (by simp) (x := product i z w)).comp z hd
  constructor
  · exact mfderiv_comp_apply z (φ.contMDiff.mdifferentiableAt (by simp)) hd v
  · rw [← mfderiv_comp_apply z (φ.symm.contMDiff.mdifferentiableAt (by simp)) hf v]
    have he : (φ.symm : Y → X) ∘ ((φ : X → Y) ∘ fun u ↦ product i u w) =
        (fun u ↦ product i u w) := funext fun u ↦ φ.symm_apply_apply _
    rw [he]

end SmoothCharts
end
end SmoothPoincare.MasterTwo
