import SmoothPoincare.Master3.CircleExterior
import DifferentialGeometry.Topology.Manifold.Attachment.AdjunctionSeparation
import DifferentialGeometry.Topology.Attachment.Homeomorph
import DifferentialGeometry.Topology.Attachment.Union

/-!
# Closing the chosen exterior and recovering the original tube filling

Prepared for Edward B. Baker III, 4 December 2026 (America/New_York), with OpenAI Codex.
F3-E02, §3 of the third master at `0903a26a`. The quotient and both inclusions
use the actual boundary map. The comparison of commuting fillings here is topological.
-/
noncomputable section
open Set DifferentialGeometry.Topology DifferentialGeometry.Topology.Manifold.Attachment
open scoped ContinuousMap
namespace SmoothPoincare.Master3.CircleExterior.Chart
variable {A : SpinCase} (T : Chart A)

/-- Attach the cap through the specified boundary parametrization into this exterior. -/
def attach (h : Cap.Boundary ≃ₜ Cap.Boundary) : C(Cap.Boundary, T.exterior) := T.rim.comp h

abbrev Closing (h : Cap.Boundary ≃ₜ Cap.Boundary) := AdjunctionSpace Cap.inclusion (T.attach h)

private theorem cap_inclusion_injective : Function.Injective Cap.inclusion := by
  rintro ⟨z,y⟩ ⟨w,v⟩ h
  exact Prod.ext (Subtype.ext (congrArg (fun p : Cap.Body => (p.1 : ℂ)) h)) (congrArg (fun p : Cap.Body => p.2) h)

variable (h : Cap.Boundary ≃ₜ Cap.Boundary)

instance : CompactSpace (T.Closing h) :=
  (isQuotientMap_adjunctionMk Cap.inclusion (T.attach h)).surjective.compactSpace (continuous_adjunctionMk _ _)

instance : T2Space (T.Closing h) := adjunction_t2Space _ _ cap_inclusion_injective
  (T.rim_injective.comp h.injective) Cap.inclusion.continuous (T.attach h).continuous

def capMap : C(Cap.Body, T.Closing h) := ⟨_, continuous_adjunctionCell Cap.inclusion (T.attach h)⟩

def exteriorMap : C(T.exterior, T.Closing h) := ⟨_, continuous_adjunctionLower Cap.inclusion (T.attach h)⟩

theorem cap_closedEmbedding : Topology.IsClosedEmbedding (T.capMap h) :=
  isClosedEmbedding_adjunctionCell _ _ cap_inclusion_injective (T.rim_injective.comp h.injective)
    Cap.inclusion.continuous (T.attach h).continuous

theorem exterior_closedEmbedding : Topology.IsClosedEmbedding (T.exteriorMap h) :=
  isClosedEmbedding_adjunctionLower _ _ cap_inclusion_injective (T.rim_injective.comp h.injective)
    Cap.inclusion.continuous (T.attach h).continuous

theorem seam_eq (q : Cap.Boundary) : T.capMap h (Cap.inclusion q) = T.exteriorMap h (T.rim (h q)) :=
  adjunction_coherence _ _ q

theorem pieces_cover : Set.range (T.capMap h) ∪ Set.range (T.exteriorMap h) = Set.univ :=
  adjunction_inclusions_cover _ _

theorem pieces_inter : Set.range (T.capMap h) ∩ Set.range (T.exteriorMap h) =
    Set.range ((T.capMap h) ∘ Cap.inclusion) := adjunction_inclusions_inter _ _ cap_inclusion_injective

/-- The entire centre sphere as a subset of the closing. -/
def belt : Set (T.Closing h) := T.capMap h '' Cap.beltImage

def beltMap : C(SphereTwo, T.Closing h) := (T.capMap h).comp
  ((ContinuousMap.const _ (⟨0, by simp [Metric.mem_closedBall]⟩ : Cap.Disk)).prodMk (.id _))

theorem belt_reparametrization (e : SphereTwo ≃ SphereTwo) :
    Set.range (T.beltMap h ∘ e) = T.belt h := by
  rw [belt, ← Cap.beltImage_of_reparametrization e, ← Set.range_comp]
  rfl

theorem belt_closedEmbedding : Topology.IsClosedEmbedding (T.beltMap h) := by
  apply (T.beltMap h).continuous.isClosedEmbedding
  intro x y he
  exact congrArg Prod.snd ((T.cap_closedEmbedding h).injective he)

theorem belt_disjoint_exterior : Disjoint (T.belt h) (Set.range (T.exteriorMap h)) := by
  rw [Set.disjoint_left]
  rintro _ ⟨c,hc,rfl⟩ ⟨x,hx⟩
  obtain ⟨q,hq,_⟩ := (adjunctionCell_eq_lower_iff _ _ cap_inclusion_injective c x).mp hx.symm
  obtain ⟨z,y⟩ := q
  subst c
  exact (ne_of_gt zero_lt_one : (1:ℝ) ≠ 0) ((Circle.norm_coe z).symm.trans
    (by change (z : ℂ) = 0 at hc; simp [hc]))

/-- Compatible changes of the pieces descend to this particular quotient and carry
its belt image, allowing every reparametrization on the embedded centre sphere. -/
theorem exists_closingHomeomorph_of_commuting {B : SpinCase} (T' : Chart B)
    (h' : Cap.Boundary ≃ₜ Cap.Boundary) (a : Cap.Boundary ≃ Cap.Boundary)
    (c : Cap.Body ≃ₜ Cap.Body) (x : T.exterior ≃ₜ T'.exterior)
    (hc : ∀ q, c (Cap.inclusion q) = Cap.inclusion (a q))
    (hx : ∀ q, x (T.attach h q) = T'.attach h' (a q)) (hb : c '' Cap.beltImage = Cap.beltImage) :
    ∃ F : T.Closing h ≃ₜ T'.Closing h', (∀ p, F (T.exteriorMap h p) = T'.exteriorMap h' (x p)) ∧
      (∀ p, F (T.capMap h p) = T'.capMap h' (c p)) ∧ F '' T.belt h = T'.belt h' := by
  let F := adjunctionHomeomorph Cap.inclusion (T.attach h) Cap.inclusion (T'.attach h') a c x hc hx
  refine ⟨F, fun _ => rfl, fun _ => rfl, ?_⟩
  change F '' (T.capMap h '' Cap.beltImage) = T'.capMap h' '' Cap.beltImage
  calc
    _ = T'.capMap h' '' (c '' Cap.beltImage) := by simp only [Set.image_image]; rfl
    _ = _ := by rw [hb]

/-- Refill the *same* exterior with its removed unit tube. -/
abbrev TubeBody := Circle × Metric.closedBall (0 : Normal) 1

def tubeRim (q : Cap.Boundary) : TubeBody := (q.1, ⟨q.2, Metric.sphere_subset_closedBall q.2.2⟩)

def tubeInHost : C(TubeBody, A.host.Carrier) := T.param.comp
  ((ContinuousMap.id Circle).prodMap ⟨Subtype.val, continuous_subtype_val⟩)

/-- The natural reattachment map is a homeomorphism to the original host,
with the original tube map and exterior inclusion on the two pieces. -/
theorem refillTube : ∃ F : AdjunctionSpace tubeRim T.rim ≃ₜ A.host.Carrier,
    (∀ x, F (adjunctionLower T.rim x) = (x : A.host.Carrier)) ∧
    (∀ x, F (adjunctionCell tubeRim T.rim x) = T.tubeInHost x) := by
  have hcomm (q : Cap.Boundary) : (T.rim q : A.host.Carrier) = T.tubeInHost (tubeRim q) := T.rim_apply q
  have hinj : Function.Injective T.tubeInHost := by
    intro x y h
    have hp := Prod.mk.inj (T.openEmbedding.injective h)
    exact Prod.ext hp.1 (Subtype.ext hp.2)
  have hbd (d : TubeBody) (hd : T.tubeInHost d ∈ T.exterior) : d ∈ range tubeRim := by
    obtain ⟨z,v⟩ := d
    have h1 := (T.param_mem_exterior (z,v)).mp hd
    have h2 := mem_closedBall_zero_iff.mp v.2
    exact ⟨(z, ⟨v, mem_sphere_zero_iff_norm.mpr (le_antisymm h2 h1)⟩), rfl⟩
  have hu : T.exterior ∪ range T.tubeInHost = univ := by
    apply eq_univ_of_forall
    intro p
    by_cases hp : p ∈ T.exterior
    · exact Or.inl hp
    · have h := not_not.mp (show ¬ p ∉ T.param '' {q : Model | ‖q.2‖ < 1} from hp)
      obtain ⟨⟨z,v⟩,hv,rfl⟩ := h
      exact Or.inr ⟨(z,⟨v, mem_closedBall_zero_iff.mpr (le_of_lt hv)⟩), rfl⟩
  let F := adjunctionHomeomorphUnionImage tubeRim T.rim T.tubeInHost hcomm hinj
    T.tubeInHost.continuous hbd T.exterior_closed
  refine ⟨F.trans ((Homeomorph.setCongr hu).trans (Homeomorph.Set.univ _)), fun _ => rfl, fun _ => rfl⟩

end SmoothPoincare.Master3.CircleExterior.Chart
