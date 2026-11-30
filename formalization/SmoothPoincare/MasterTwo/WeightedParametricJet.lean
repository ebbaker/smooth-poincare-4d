import SmoothPoincare.MasterTwo.WeightedCylinderConnection
import SmoothPoincare.MasterTwo.WeightedNegativeFrameGram
import DifferentialGeometry.Geometry.Curvature.Naturality.Pullback.Cross
import DifferentialGeometry.Geometry.Curvature.Naturality.OpenSubtype
import DifferentialGeometry.Geometry.Metric.TensorInner.Tensor0S.Coordinates.Expansion
import DifferentialGeometry.Topology.Manifold.LieBracketNaturality
import DifferentialGeometry.Topology.Manifold.PartialDiffeomorph.Opens

/-! # The physical covector jet in an open Cartesian parametrization

Prepared for Edward B. Baker III with OpenAI Codex assistance, 30 November 2026.
Actual serving model and effort unavailable. Input checkout `4e46d2c`.
The metric and vector field live on the original manifold. Only their coordinate
expressions and the coordinate frame are formed on the parametrized open sets. -/

noncomputable section
open Bundle DifferentialGeometry DifferentialGeometry.Geometry.Connection
  DifferentialGeometry.Geometry.Curvature DifferentialGeometry.Tensor0SBundle Filter Matrix Module Set TopologicalSpace
open scoped Manifold ContDiff Topology

namespace SmoothPoincare.MasterTwo

variable {H N : Type*} [TopologicalSpace H] [TopologicalSpace N] [ChartedSpace H N]
  {I : ModelWithCorners ℝ PoleModel H} [IsManifold I ∞ N] [T2Space N]

local notation "𝓘₄" => 𝓘(ℝ, PoleModel)

/-- The differential sends the standard Cartesian single vector to this direction. -/
abbrev parametricCartesianVector (Φ : PartialDiffeomorph 𝓘₄ I PoleModel N ∞)
    (x : PoleModel) (i : Fin 4) : TangentSpace I (Φ x) :=
  mfderiv 𝓘₄ I Φ x (EuclideanSpace.single i 1)

/-- The ordered basis of the tangent space given by the differential of the parametrization. -/
def parametricCartesianBasis (Φ : PartialDiffeomorph 𝓘₄ I PoleModel N ∞)
    {x : PoleModel} (hx : x ∈ Φ.source) : Basis (Fin 4) ℝ (TangentSpace I (Φ x)) :=
  weightedCartesianTangentBasis.map
    ((Φ.isLocalDiffeomorphAt _ _ _ hx).mfderivToContinuousLinearEquiv (by simp)).toLinearEquiv

omit [IsManifold I ∞ N] [T2Space N] in
@[simp] theorem parametricCartesianBasis_apply
    (Φ : PartialDiffeomorph 𝓘₄ I PoleModel N ∞) {x : PoleModel} (hx : x ∈ Φ.source) (i : Fin 4) :
    parametricCartesianBasis Φ hx i = parametricCartesianVector Φ x i := by
  change mfderiv 𝓘₄ I Φ x (weightedCartesianTangentBasis i) = _
  exact congrArg (mfderiv 𝓘₄ I Φ x) (EuclideanSpace.basisFun_apply (Fin 4) ℝ i)

/-- The physical Gram in the pushed Cartesian tangent frame. -/
def parametricCartesianGram (h : SmoothRiemannianMetric I N)
    (Φ : PartialDiffeomorph 𝓘₄ I PoleModel N ∞) (x : PoleModel) : PoleCartesianGram :=
  fun i j => h.inner (Φ x) (parametricCartesianVector Φ x i) (parametricCartesianVector Φ x j)

/-- The Cartesian coefficients of the metric dual of a vector field. -/
def parametricCartesianCovector (h : SmoothRiemannianMetric I N)
    (Φ : PartialDiffeomorph 𝓘₄ I PoleModel N ∞) (A : (q : N) → TangentSpace I q)
    (x : PoleModel) (j : Fin 4) : ℝ :=
  h.inner (Φ x) (A (Φ x)) (parametricCartesianVector Φ x j)

private def modelConstant (i : Fin 4) :
    ContMDiffSection 𝓘₄ PoleModel ∞ (TangentSpace 𝓘₄ : PoleModel → Type _) where
  toFun _ := EuclideanSpace.single i 1
  contMDiff_toFun := contMDiff_vectorSpace_iff_contDiff.mpr contDiff_const

variable (Φ : PartialDiffeomorph 𝓘₄ I PoleModel N ∞)

private def sourceOpen : Opens PoleModel := ⟨Φ.source, Φ.open_source⟩

private def imageOpen : Opens N :=
  ⟨Φ '' Φ.source, image_opens_isOpen Φ (U := sourceOpen Φ) (Subset.rfl)⟩

private def opensParam : Diffeomorph 𝓘₄ I (sourceOpen Φ) (imageOpen Φ) ∞ :=
  Φ.toOpensDiffeo (U := sourceOpen Φ) (Subset.rfl)

private def imageFrame (i : Fin 4) :
    ContMDiffSection I PoleModel ∞ (TangentSpace I : imageOpen Φ → Type _) :=
  pushFwdSectionCross (opensParam Φ)
    (restrictOpenTangentSection (sourceOpen Φ) (modelConstant i))

omit [T2Space N] in
private theorem imageFrame_apply (y : sourceOpen Φ) (i : Fin 4) :
    imageFrame Φ i (opensParam Φ y) = parametricCartesianVector Φ (y : PoleModel) i := by
  rw [imageFrame, pushFwdSectionCross_apply_at_image]
  rw [restrictOpenTangentSection_apply]
  exact Φ.mfderiv_toOpensDiffeo (U := sourceOpen Φ) Subset.rfl y (EuclideanSpace.single i 1)

private theorem modelConstant_bracket (i j : Fin 4) (x : PoleModel) :
    VectorField.mlieBracket 𝓘₄ (modelConstant i) (modelConstant j) x = 0 := by
  rw [VectorField.mlieBracket, VectorField.mlieBracketWithin_eq_lieBracketWithin]
  change VectorField.lieBracketWithin ℝ (fun _ => EuclideanSpace.single i 1)
    (fun _ => EuclideanSpace.single j 1) Set.univ x = 0
  simp [VectorField.lieBracketWithin]

private theorem imageFrame_bracket (y : sourceOpen Φ) (i j : Fin 4) :
    VectorField.mlieBracket I (imageFrame Φ i) (imageFrame Φ j) (opensParam Φ y) = 0 := by
  let B (i : Fin 4) := restrictOpenTangentSection (sourceOpen Φ) (modelConstant i)
  have hbr := DifferentialGeometry.Topology.Manifold.mfderiv_mlieBracket_of_related
    (opensParam Φ).contMDiff (B i) (B j) (imageFrame Φ i) (imageFrame Φ j)
    (fun z => (pushFwdSectionCross_apply_at_image (opensParam Φ) (B i) z).symm)
    (fun z => (pushFwdSectionCross_apply_at_image (opensParam Φ) (B j) z).symm) y
  rw [← hbr]
  change mfderiv 𝓘₄ I (opensParam Φ) y
    (VectorField.mlieBracket 𝓘₄
      (restrictOpenTangentField (sourceOpen Φ) (modelConstant i))
      (restrictOpenTangentField (sourceOpen Φ) (modelConstant j)) y) = 0
  rw [← mlieBracket_restrictOpen (sourceOpen Φ) (modelConstant i) (modelConstant j),
    restrictOpenTangentField_apply, modelConstant_bracket]
  exact (mfderiv 𝓘₄ I (opensParam Φ) y).map_zero

omit [T2Space N] in
private theorem parametricDifferential
    (f : imageOpen Φ → ℝ) (F : PoleModel → ℝ)
    (hf : ContMDiff I 𝓘(ℝ) ∞ f)
    (hF : ∀ y : sourceOpen Φ, F y = f (opensParam Φ y)) (x : sourceOpen Φ) (i : Fin 4) :
    fderiv ℝ F (x : PoleModel) (EuclideanSpace.single i 1) =
      mfderiv I 𝓘(ℝ) f (opensParam Φ x) (imageFrame Φ i (opensParam Φ x)) := by
  have heq : (fun y : sourceOpen Φ => F y) = f ∘ opensParam Φ := funext hF
  have hs := mfderiv_comp_apply (g := f) (f := opensParam Φ) (x := x)
    ((hf _).mdifferentiableAt (by simp))
    (((opensParam Φ).contMDiff x).mdifferentiableAt (by simp))
    (EuclideanSpace.single i 1)
  rw [← heq, mfderiv_restrict_open, mfderiv_eq_fderiv] at hs
  rw [imageFrame, pushFwdSectionCross_apply_at_image, restrictOpenTangentSection_apply]
  exact hs

private theorem imageInner_smooth (h : SmoothRiemannianMetric I N)
    (P Q : ContMDiffSection I PoleModel ∞ (TangentSpace I : imageOpen Φ → Type _)) :
    ContMDiff I 𝓘(ℝ) ∞ (fun q : imageOpen Φ => (h.restrictOpen (imageOpen Φ)).inner q (P q) (Q q)) :=
  fun _ => CovariantDerivative.metric_inner_contMDiffAt _ P.contMDiff.contMDiffAt
    Q.contMDiff.contMDiffAt (by simp)

private theorem gramEntry_eq (h : SmoothRiemannianMetric I N) (i j : Fin 4)
    (z : sourceOpen Φ) :
    parametricCartesianGram h Φ z i j =
      (h.restrictOpen (imageOpen Φ)).inner (opensParam Φ z)
        (imageFrame Φ i (opensParam Φ z)) (imageFrame Φ j (opensParam Φ z)) := by
  rw [imageFrame_apply, imageFrame_apply]
  rfl

omit [IsManifold I ∞ N] [T2Space N] in
private theorem parametric_contDiffAt (f : imageOpen Φ → ℝ) (F : PoleModel → ℝ)
    (hf : ContMDiff I 𝓘(ℝ) ∞ f) (hF : ∀ y : sourceOpen Φ, F y = f (opensParam Φ y))
    (x : sourceOpen Φ) : ContDiffAt ℝ ∞ F (x : PoleModel) := by
  have he : (fun y : sourceOpen Φ => F y) = f ∘ opensParam Φ := funext hF
  rw [← contMDiffAt_iff_contDiffAt, ← contMDiffAt_subtype_iff (x := x), he]
  exact hf.comp (opensParam Φ).contMDiff x

/-- The physical Gram is smooth on the open source of the parametrization. -/
theorem contDiffAt_parametricCartesianGram (h : SmoothRiemannianMetric I N)
    {x : PoleModel} (hx : x ∈ Φ.source) : ContDiffAt ℝ ∞ (parametricCartesianGram h Φ) x := by
  apply contDiffAt_pi.mpr
  intro i
  apply contDiffAt_pi.mpr
  intro j
  exact parametric_contDiffAt Φ _ (fun y => parametricCartesianGram h Φ y i j)
    (imageInner_smooth Φ h (imageFrame Φ i) (imageFrame Φ j))
    (gramEntry_eq Φ h i j) ⟨x, hx⟩

private theorem gramEntry_differentiableAt (h : SmoothRiemannianMetric I N)
    (x : sourceOpen Φ) (j k : Fin 4) :
    DifferentiableAt ℝ (fun y : PoleModel => parametricCartesianGram h Φ y j k) (x : PoleModel) := by
  have hentry := contDiffAt_pi.mp (contDiffAt_pi.mp (contDiffAt_parametricCartesianGram Φ h x.2) j) k
  exact hentry.differentiableAt (by simp)

private theorem covectorEntry_eq (h : SmoothRiemannianMetric I N)
    (A : ContMDiffSection I PoleModel ∞ (TangentSpace I : N → Type _))
    (j : Fin 4) (x : sourceOpen Φ) :
    parametricCartesianCovector h Φ A x j =
      (h.restrictOpen (imageOpen Φ)).inner (opensParam Φ x)
        (restrictOpenTangentSection (imageOpen Φ) A (opensParam Φ x))
        (imageFrame Φ j (opensParam Φ x)) := by
  rw [restrictOpenTangentSection_apply, imageFrame_apply]
  rfl

/-- The metric-dual coefficients of a smooth global field are smooth in the valid
Cartesian coordinates. -/
theorem contDiffAt_parametricCartesianCovector (h : SmoothRiemannianMetric I N)
    (A : ContMDiffSection I PoleModel ∞ (TangentSpace I : N → Type _))
    {x : PoleModel} (hx : x ∈ Φ.source) (j : Fin 4) :
    ContDiffAt ℝ ∞ (fun y => parametricCartesianCovector h Φ A y j) x :=
  parametric_contDiffAt Φ _ (fun y => parametricCartesianCovector h Φ A y j)
    (imageInner_smooth Φ h (restrictOpenTangentSection (imageOpen Φ) A) (imageFrame Φ j))
    (covectorEntry_eq Φ h A j) ⟨x, hx⟩

private def cartesianGramPartial (G : PoleModel → PoleCartesianGram)
    (x : PoleModel) (i j k : Fin 4) : ℝ :=
  fderiv ℝ G x (EuclideanSpace.single i 1) j k

/-- The unscaled Levi-Civita symbols formed from the first Cartesian metric jet. -/
def parametricCartesianChristoffel (G : PoleModel → PoleCartesianGram)
    (x : PoleModel) (l i j : Fin 4) : ℝ :=
  (1 / 2) * ∑ k : Fin 4, cartesianCometric (G x) l k *
    (cartesianGramPartial G x i j k + cartesianGramPartial G x j i k -
      cartesianGramPartial G x k i j)

private theorem gramPartial_eq
    (h : SmoothRiemannianMetric I N) (x : sourceOpen Φ) (i j k : Fin 4) :
    cartesianGramPartial (parametricCartesianGram h Φ) x i j k =
      fderiv ℝ (fun y => parametricCartesianGram h Φ y j k) (x : PoleModel)
        (EuclideanSpace.single i 1) := by
  have hG (j : Fin 4) : DifferentiableAt ℝ (fun y => parametricCartesianGram h Φ y j) (x : PoleModel) :=
    differentiableAt_pi.mpr (gramEntry_differentiableAt Φ h x j)
  unfold cartesianGramPartial
  rw [fderiv_pi hG]
  change fderiv ℝ (fun y => parametricCartesianGram h Φ y j) (x : PoleModel)
    (EuclideanSpace.single i 1) k = _
  rw [fderiv_pi (gramEntry_differentiableAt Φ h x j)]
  rfl

omit [T2Space N] in
/-- The Cartesian matrix inverse is the contravariant metric in the pushed basis. -/
theorem parametricCartesianCometric_isInverse
    (h : SmoothRiemannianMetric I N) {x : PoleModel} (hx : x ∈ Φ.source) :
    MetricInverseInBasis (I := I) h (Φ x) (parametricCartesianBasis Φ hx)
      (cartesianCometric (parametricCartesianGram h Φ x)) := by
  let b := parametricCartesianBasis Φ hx
  let G : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of (parametricCartesianGram h Φ x)
  let B : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of (basisInvMetric (I := I) h (Φ x) b)
  have hG (i j : Fin 4) : G i j = h.inner (Φ x) (b i) (b j) := by
    dsimp only [G, b, Matrix.of_apply, parametricCartesianGram]
    rw [parametricCartesianBasis_apply, parametricCartesianBasis_apply]
  have hinv := basisInvMetric_isInverse (I := I) h (Φ x) b
  have hGB : G * B = 1 := by
    ext i j
    simp only [Matrix.mul_apply, Matrix.one_apply, hG, B, Matrix.of_apply]
    exact (hinv i j).2
  have hBG : B * G = 1 := by
    ext i j
    simp only [Matrix.mul_apply, Matrix.one_apply, hG, B, Matrix.of_apply]
    exact (hinv i j).1
  let U : (Matrix (Fin 4) (Fin 4) ℝ)ˣ := ⟨G, B, hGB, hBG⟩
  have hInv : G⁻¹ = B := by
    change (↑U : Matrix (Fin 4) (Fin 4) ℝ)⁻¹ = ↑(U⁻¹ : (Matrix (Fin 4) (Fin 4) ℝ)ˣ)
    rw [Matrix.nonsing_inv_eq_ringInverse, Ring.inverse_unit]
  have hQ : cartesianCometric (parametricCartesianGram h Φ x) = basisInvMetric (I := I) h (Φ x) b := by
    funext i j
    exact congrArg (fun C : Matrix (Fin 4) (Fin 4) ℝ => C i j) hInv
  rw [hQ]
  exact hinv

variable [I.Boundaryless]

private theorem imageFrame_christoffel (h : SmoothRiemannianMetric I N)
    (x : sourceOpen Φ) (i j : Fin 4) :
    metricCov (h.restrictOpen (imageOpen Φ)) (imageFrame Φ j) (opensParam Φ x)
      (imageFrame Φ i (opensParam Φ x)) =
        ∑ l, parametricCartesianChristoffel (parametricCartesianGram h Φ) x l i j •
          parametricCartesianVector Φ (x : PoleModel) l := by
  let y := opensParam Φ x
  let g := h.restrictOpen (imageOpen Φ)
  let E := imageFrame Φ
  let V := metricCov g (E j) y (E i y)
  let b := parametricCartesianBasis Φ x.2
  have hs (j : Fin 4) : MDiffAt (T% (fun q => E j q)) y :=
    ((E j).contMDiff y).mdifferentiableAt (by simp)
  have hb (j : Fin 4) : b j = E j y := by
    exact (parametricCartesianBasis_apply Φ x.2 j).trans (imageFrame_apply Φ x j).symm
  have hdir (i j k : Fin 4) :
      directionalDeriv (I := I) (fun q => g.inner q (E j q) (E k q)) y (E i y) =
        cartesianGramPartial (parametricCartesianGram h Φ) x i j k := by
    rw [gramPartial_eq Φ h x]
    exact (parametricDifferential Φ _ _ (imageInner_smooth Φ h (E j) (E k))
      (gramEntry_eq Φ h j k) x i).symm
  have hpair (k : Fin 4) :
      2 * g.inner y V (E k y) =
        cartesianGramPartial (parametricCartesianGram h Φ) x i j k +
        cartesianGramPartial (parametricCartesianGram h Φ) x j i k -
        cartesianGramPartial (parametricCartesianGram h Φ) x k i j := by
    have hkos := koszul_identity (LeviCivita g) (LeviCivita_torsion_eq_zero g)
      (LeviCivita_isMetricCompatible g) (hs i) (hs j) (hs k)
    rw [LeviCivita_eq_leviCivitaConnectionOfMetric, hdir i j k, hdir j i k, hdir k i j] at hkos
    simpa only [V, metricCov, E, y, imageFrame_bracket, map_zero, _root_.zero_apply, add_zero, sub_zero] using hkos
  change V = _
  rw [← b.sum_repr V]
  apply Finset.sum_congr rfl
  intro l _
  rw [parametricCartesianBasis_apply Φ x.2 l]
  congr 1
  have hrepr := Tensor0SBundle.basis_repr_eq_sum_inv_inner (I := I) h (Φ (x : PoleModel)) b
    (cartesianCometric (parametricCartesianGram h Φ x))
    (parametricCartesianCometric_isInverse Φ h x.2) V l
  rw [hrepr, parametricCartesianChristoffel, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  rw [← hpair k, hb]
  change cartesianCometric (parametricCartesianGram h Φ x) l k * g.inner y V (E k y) = _
  ring

/-- The Levi-Civita derivative of the metric dual of a smooth vector field, expressed
in the global field's original metric and the Cartesian frame of the parametrization.
Only the Gram germ is needed to compute the coefficient. -/
theorem parametricCartesianCovectorJet (h : SmoothRiemannianMetric I N)
    (A : ContMDiffSection I PoleModel ∞ (TangentSpace I : N → Type _))
    {x : PoleModel} (hx : x ∈ Φ.source) (i j : Fin 4)
    (G : PoleModel → PoleCartesianGram) (hG : parametricCartesianGram h Φ =ᶠ[𝓝 x] G) :
    h.inner (Φ x) (leviCivitaConnectionOfMetric (I := I) h A (Φ x)
      (parametricCartesianVector Φ x i)) (parametricCartesianVector Φ x j) =
      fderiv ℝ (fun q => parametricCartesianCovector h Φ A q j) x (EuclideanSpace.single i 1) -
        ∑ l, parametricCartesianChristoffel G x l i j * parametricCartesianCovector h Φ A x l := by
  let z : sourceOpen Φ := ⟨x, hx⟩
  let y := opensParam Φ z
  let g := h.restrictOpen (imageOpen Φ)
  let B := restrictOpenTangentSection (imageOpen Φ) A
  let E := imageFrame Φ
  have hE (i : Fin 4) : E i y = parametricCartesianVector Φ x i :=
    imageFrame_apply Φ z i
  have hcompat := (LeviCivita_isMetricCompatible g).apply
    ((B.contMDiff y).mdifferentiableAt (by simp))
    (((E j).contMDiff y).mdifferentiableAt (by simp)) (E i y)
  rw [LeviCivita_eq_leviCivitaConnectionOfMetric] at hcompat
  have hchain := parametricDifferential Φ (fun q => g.inner q (B q) (E j q))
    (fun q => parametricCartesianCovector h Φ A q j) (imageInner_smooth Φ h B (E j))
    (covectorEntry_eq Φ h A j) z i
  have hderiv : fderiv ℝ (fun q => parametricCartesianCovector h Φ A q j) x (EuclideanSpace.single i 1) =
      g.inner y (metricCov g B y (E i y)) (E j y) +
        g.inner y (B y) (metricCov g (E j) y (E i y)) := hchain.trans hcompat
  have hconn :
      metricCov g B y (E i y) = leviCivitaConnectionOfMetric (I := I) h A (Φ x)
        (parametricCartesianVector Φ x i) :=
    (metricCov_restrictOpen_globalSection h (imageOpen Φ) A y (E i y)).trans (by rw [hE i]; rfl)
  have hfirst : g.inner y (metricCov g B y (E i y)) (E j y) =
      h.inner (Φ x) (leviCivitaConnectionOfMetric (I := I) h A (Φ x)
        (parametricCartesianVector Φ x i)) (parametricCartesianVector Φ x j) := by
    rw [hconn, hE j]
    rfl
  have hsecond : g.inner y (B y) (metricCov g (E j) y (E i y)) =
      ∑ l, parametricCartesianChristoffel G x l i j * parametricCartesianCovector h Φ A x l := by
    have hΓ : metricCov g (E j) y (E i y) =
        ∑ l, parametricCartesianChristoffel (parametricCartesianGram h Φ) x l i j • E l y := by
      calc
        _ = ∑ l, parametricCartesianChristoffel (parametricCartesianGram h Φ) x l i j •
            parametricCartesianVector Φ x l := imageFrame_christoffel Φ h z i j
        _ = _ := by
          apply Finset.sum_congr rfl
          intro l _
          rw [hE l]
          rfl
    rw [hΓ, map_sum]
    apply Finset.sum_congr rfl
    intro l _
    rw [map_smul, smul_eq_mul]
    have hΓG : parametricCartesianChristoffel (parametricCartesianGram h Φ) x l i j =
        parametricCartesianChristoffel G x l i j := by
      unfold parametricCartesianChristoffel cartesianGramPartial
      rw [hG.eq_of_nhds, hG.fderiv_eq]
    rw [hΓG]
    exact congrArg (fun v => parametricCartesianChristoffel G x l i j * v)
      (covectorEntry_eq Φ h A l z).symm
  rw [hderiv, hfirst, hsecond, add_sub_cancel_right]

/-- The same identity with the radial normalization used in the cylinder estimates. -/
theorem scaledParametricCovectorJet (h : SmoothRiemannianMetric I N)
    (A : ContMDiffSection I PoleModel ∞ (TangentSpace I : N → Type _))
    {x : PoleModel} (hx : x ∈ Φ.source) (i j : Fin 4)
    (G : PoleModel → PoleCartesianGram) (hG : parametricCartesianGram h Φ =ᶠ[𝓝 x] G) :
    ‖x‖ * h.inner (Φ x) (leviCivitaConnectionOfMetric (I := I) h A (Φ x)
      (parametricCartesianVector Φ x i)) (parametricCartesianVector Φ x j) =
      ‖x‖ * fderiv ℝ (fun q => parametricCartesianCovector h Φ A q j) x (EuclideanSpace.single i 1) -
        ∑ l, scaledCartesianChristoffel G x l i j * parametricCartesianCovector h Φ A x l := by
  rw [parametricCartesianCovectorJet Φ h A hx i j G hG, mul_sub, Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro l _
  unfold scaledCartesianChristoffel parametricCartesianChristoffel
  let S := ∑ k : Fin 4, cartesianCometric (G x) l k *
    (cartesianGramPartial G x i j k + cartesianGramPartial G x j i k - cartesianGramPartial G x k i j)
  let v := parametricCartesianCovector h Φ A x l
  change ‖x‖ * ((1 / 2) * S * v) = (‖x‖ / 2) * S * v
  ring

end SmoothPoincare.MasterTwo
