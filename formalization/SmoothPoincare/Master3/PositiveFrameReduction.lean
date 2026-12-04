import SmoothPoincare.Master3.NormalFrameTurn
import DifferentialGeometry.Topology.LocalDegree.LinearDegreePath

/-!
# Reduction of the positive frame fibre to isometries

4 December 2026 (America/New_York), for Edward B. Baker III, with OpenAI
Codex assistance. Serving model and reasoning effort are unavailable.
The framing convention is F3-B01 and the source is §3 of
`homotopy_four_spheres_by_cases.tex` (SHA-256 prefix `078c0232dd509cd5`).
This uses Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49`, and
DifferentialGeometry `788efe978944`.

The chosen positive frame supplies Euclidean coordinates in its tangent
space. The Gram–Schmidt interpolation preserves positive determinant and
fixes every positively oriented isometry in these coordinates.
-/

set_option autoImplicit false

noncomputable section

open Bundle Manifold Module Topology
open DifferentialGeometry.Topology DifferentialGeometry.LocalDegree InnerProductSpace
open scoped ContinuousMap Manifold Topology

namespace SmoothPoincare.Master3

local notation "E₄" => EuclideanSpace ℝ (Fin 4)
local notation "I₄" => 𝓘(ℝ, E₄)

variable {V : ConnectedClosedOrientedManifold.{0} 4}

private def stdBasis : Basis (Fin 4) ℝ E₄ := (EuclideanSpace.basisFun (Fin 4) ℝ).toBasis

private def frameColumnsBasis (a : PositiveFrame V) : Basis (Fin 4) ℝ E₄ := a.basis

/-- Ordered positive frames over the same host point as the reference frame. -/
abbrev FrameFiber (a : PositiveFrame V) :=
  {b : PositiveFrame V // b.point = a.point}

/-- Linear changes of frame of strictly positive determinant. -/
abbrev PositiveFrameMap := {A : E₄ →L[ℝ] E₄ // 0 < LinearMap.det A.toLinearMap}

/-- The linear equivalence sending each standard Euclidean vector to the
corresponding column of the reference frame. -/
def frameReference (a : PositiveFrame V) : E₄ ≃ₗ[ℝ] E₄ :=
  stdBasis.equiv (frameColumnsBasis a) (Equiv.refl _)

@[simp] theorem frameReference_basis (a : PositiveFrame V) (i : Fin 4) :
    frameReference a (EuclideanSpace.basisFun (Fin 4) ℝ i) = a.basis i :=
  stdBasis.equiv_apply i (frameColumnsBasis a) (Equiv.refl _)

private theorem stdBasis_map_frameReference (a : PositiveFrame V) :
    stdBasis.map (frameReference a) = frameColumnsBasis a := by
  apply DFunLike.ext
  intro i
  rw [Basis.map_apply]
  exact frameReference_basis a i

private def mapOfColumns : (Fin 4 → E₄) ≃ₗ[ℝ] (E₄ →L[ℝ] E₄) :=
  (stdBasis.constr ℝ).trans LinearMap.toContinuousLinearMap

private theorem mapOfColumns_basis (v : Fin 4 → E₄) (i : Fin 4) :
    mapOfColumns v (stdBasis i) = v i :=
  stdBasis.constr_basis ℝ v i

private theorem standardColumns_det (A : E₄ →L[ℝ] E₄) :
    stdBasis.det (fun i => A (stdBasis i)) = LinearMap.det A.toLinearMap := by
  have h := stdBasis.det_comp A.toLinearMap stdBasis
  change stdBasis.det (fun i => A (stdBasis i)) =
    LinearMap.det A.toLinearMap * stdBasis.det stdBasis at h
  simpa only [Basis.det_self, mul_one] using h

private def toPositiveFrameMap (a : PositiveFrame V) (b : FrameFiber a) : PositiveFrameMap := by
  let A := mapOfColumns (fun i => (frameReference a).symm (frameColumnsBasis b.1 i))
  have hb : (frameColumnsBasis b.1).orientation = V.orientation.orientation a.point := by
    obtain ⟨⟨p, bp, hp⟩, hp'⟩ := b
    change p = a.point at hp'
    subst p
    exact hp
  have hPos : 0 < (frameColumnsBasis a).det (frameColumnsBasis b.1) :=
    ((frameColumnsBasis a).orientation_eq_iff_det_pos _).mp (a.positive.trans hb.symm)
  refine ⟨A, ?_⟩
  rw [← standardColumns_det A]
  rw [← stdBasis_map_frameReference a, Basis.det_map] at hPos
  change 0 < stdBasis.det (fun i => (frameReference a).symm (frameColumnsBasis b.1 i)) at hPos
  simpa only [A, mapOfColumns_basis] using hPos

private theorem toPositiveFrameMap_basis (a : PositiveFrame V) (b : FrameFiber a) (i : Fin 4) :
    (toPositiveFrameMap a b).1 (stdBasis i) = (frameReference a).symm (frameColumnsBasis b.1 i) := by
  change mapOfColumns (fun i => (frameReference a).symm (frameColumnsBasis b.1 i)) (stdBasis i) = _
  exact mapOfColumns_basis _ i

private def fromPositiveFrameMap (a : PositiveFrame V) (A : PositiveFrameMap) : FrameFiber a := by
  let e := A.1.toContinuousLinearEquivOfDetNeZero (ne_of_gt A.2)
  let b := stdBasis.map (e.toLinearEquiv.trans (frameReference a))
  have hDet : (frameColumnsBasis a).det b = LinearMap.det A.1.toLinearMap := by
    rw [← stdBasis_map_frameReference a, Basis.det_map, ← standardColumns_det]
    congr 1
    funext i
    simp only [b, Basis.map_apply, LinearEquiv.trans_apply, Function.comp_apply,
      LinearEquiv.symm_apply_apply]
    rfl
  exact ⟨⟨a.point, b,
    (((frameColumnsBasis a).orientation_eq_iff_det_pos b).mpr (hDet ▸ A.2)).symm.trans a.positive⟩, rfl⟩

private theorem fromPositiveFrameMap_basis (a : PositiveFrame V) (A : PositiveFrameMap)
    (i : Fin 4) :
    frameColumnsBasis (fromPositiveFrameMap a A).1 i = frameReference a (A.1 (stdBasis i)) := by
  change (stdBasis.map ((A.1.toContinuousLinearEquivOfDetNeZero
    (ne_of_gt A.2)).toLinearEquiv.trans (frameReference a))) i = _
  rw [Basis.map_apply]
  rfl

theorem frameFiber_eq_of_basis (a : PositiveFrame V) (b c : FrameFiber a)
    (h : ∀ i, b.1.basis i = c.1.basis i) : b = c := by
  apply Subtype.ext
  obtain ⟨⟨p, bp, hp⟩, hab⟩ := b
  obtain ⟨⟨q, bq, hq⟩, hac⟩ := c
  change p = a.point at hab
  change q = a.point at hac
  subst p q
  have hBasis : bp = bq := DFunLike.ext _ _ h
  subst bq
  rfl

private theorem continuous_toPositiveFrameMap (a : PositiveFrame V) :
    Continuous (toPositiveFrameMap a) := by
  apply Continuous.subtype_mk
  apply (LinearMap.continuous_of_finiteDimensional mapOfColumns.toLinearMap).comp
  apply continuous_pi
  intro i
  apply (frameReference a).symm.toContinuousLinearEquiv.continuous.comp
  let g : E₄ → TangentBundle I₄ V.Carrier := fun v => ⟨a.point, v⟩
  have hg : IsInducing g :=
    FiberBundle.totalSpaceMk_isInducing E₄ (TangentSpace I₄) a.point
  apply hg.continuous_iff.mpr
  have hCol : Continuous (fun b : FrameFiber a => b.1.columns i) :=
    (continuous_apply i).comp (PositiveFrame.continuous_columns.comp continuous_subtype_val)
  exact hCol.congr (fun b => congrArg (fun p : V.Carrier =>
    (⟨p, b.1.basis i⟩ : TangentBundle I₄ V.Carrier)) b.2)

private theorem continuous_fromPositiveFrameMap (a : PositiveFrame V) :
    Continuous (fromPositiveFrameMap a) := by
  apply Continuous.subtype_mk
  apply continuous_induced_rng.mpr
  apply continuous_pi
  intro i
  have hCol : Continuous (fun A : PositiveFrameMap =>
      frameReference a (A.1 (stdBasis i))) :=
    (frameReference a).toContinuousLinearEquiv.continuous.comp
      (continuous_subtype_val.clm_apply continuous_const)
  exact ((FiberBundle.continuous_totalSpaceMk E₄ (TangentSpace I₄) a.point).comp hCol).congr
    (fun A => congrArg (fun v : E₄ => (⟨a.point, v⟩ : TangentBundle I₄ V.Carrier))
      (fromPositiveFrameMap_basis a A i).symm)

/-- The actual frame fibre, written as positive determinant changes from a
fixed reference frame. -/
def frameFiberCoordinates (a : PositiveFrame V) : FrameFiber a ≃ₜ PositiveFrameMap where
  toFun := toPositiveFrameMap a
  invFun := fromPositiveFrameMap a
  left_inv b := by
    apply frameFiber_eq_of_basis
    intro i
    change frameColumnsBasis (fromPositiveFrameMap a (toPositiveFrameMap a b)).1 i =
      frameColumnsBasis b.1 i
    rw [fromPositiveFrameMap_basis, toPositiveFrameMap_basis, LinearEquiv.apply_symm_apply]
  right_inv A := by
    apply Subtype.ext
    have h : (toPositiveFrameMap a (fromPositiveFrameMap a A)).1.toLinearMap =
        A.1.toLinearMap := by
      apply stdBasis.ext
      intro i
      change (toPositiveFrameMap a (fromPositiveFrameMap a A)).1 (stdBasis i) = A.1 (stdBasis i)
      rw [toPositiveFrameMap_basis, fromPositiveFrameMap_basis, LinearEquiv.symm_apply_apply]
    apply ContinuousLinearMap.ext
    intro x
    exact DFunLike.congr_fun h x
  continuous_toFun := continuous_toPositiveFrameMap a
  continuous_invFun := continuous_fromPositiveFrameMap a

theorem frameFiberCoordinates_apply_basis (a : PositiveFrame V) (b : FrameFiber a) (i : Fin 4) :
    (frameFiberCoordinates a b).1 (EuclideanSpace.basisFun (Fin 4) ℝ i) =
      (frameReference a).symm (b.1.basis i) :=
  toPositiveFrameMap_basis a b i

theorem frameFiberCoordinates_symm_basis (a : PositiveFrame V) (A : PositiveFrameMap)
    (i : Fin 4) :
    ((frameFiberCoordinates a).symm A).1.basis i =
      frameReference a (A.1 (EuclideanSpace.basisFun (Fin 4) ℝ i)) :=
  fromPositiveFrameMap_basis a A i

/-- The identity change of coordinates is the reference frame itself. -/
def identityPositiveFrameMap : PositiveFrameMap :=
  ⟨ContinuousLinearMap.id ℝ E₄, by change 0 < LinearMap.det (LinearMap.id : E₄ →ₗ[ℝ] E₄); simp⟩

@[simp] theorem frameFiberCoordinates_self (a : PositiveFrame V) :
    frameFiberCoordinates a ⟨a, rfl⟩ = identityPositiveFrameMap := by
  apply Subtype.ext
  have h : (frameFiberCoordinates a ⟨a, rfl⟩).1.toLinearMap = LinearMap.id := by
    apply stdBasis.ext
    intro i
    change (frameFiberCoordinates a ⟨a, rfl⟩).1 (EuclideanSpace.basisFun (Fin 4) ℝ i) = _
    rw [frameFiberCoordinates_apply_basis]
    change (frameReference a).symm (frameColumnsBasis a i) = _
    rw [← stdBasis_map_frameReference a, Basis.map_apply, LinearEquiv.symm_apply_apply]
    rfl
  apply ContinuousLinearMap.ext
  intro x
  exact DFunLike.congr_fun h x

/-- Realize a positively oriented linear isometry as a change of frame. -/
def positiveFrameMapOfIsometry (L : E₄ ≃ₗᵢ[ℝ] E₄) (h : 0 < LinearMap.det L.toLinearMap) :
    PositiveFrameMap :=
  ⟨L.toContinuousLinearEquiv.toContinuousLinearMap, h⟩

private def asEquiv (A : PositiveFrameMap) : E₄ ≃L[ℝ] E₄ :=
  A.1.toContinuousLinearEquivOfDetNeZero (ne_of_gt A.2)

private def columnsOf (A : PositiveFrameMap) (i : Fin 4) : E₄ :=
  A.1 (stdBasis i)

private theorem continuous_columnsOf (i : Fin 4) : Continuous (fun A : PositiveFrameMap =>
    columnsOf A i) :=
  continuous_subtype_val.clm_apply continuous_const

private theorem columnsOf_linearIndependent (A : PositiveFrameMap) :
    LinearIndependent ℝ (columnsOf A) :=
  (stdBasis.map (asEquiv A).toLinearEquiv).linearIndependent

private theorem continuous_gramSchmidt_column (i : Fin 4) :
    Continuous (fun A : PositiveFrameMap => gramSchmidt ℝ (columnsOf A) i) := by
  apply continuous_iff_continuousAt.mpr
  intro A
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    let g (j : Fin 4) (B : PositiveFrameMap) := gramSchmidt ℝ (columnsOf B) j
    have hcoeff (j : Fin 4) (hj : j ∈ Finset.Iio i) : ContinuousAt
        (fun B : PositiveFrameMap => inner ℝ (g j B) (columnsOf B i) / ‖g j B‖ ^ 2) A :=
      ((ih j (Finset.mem_Iio.mp hj)).inner (continuous_columnsOf i).continuousAt).div
        ((ih j (Finset.mem_Iio.mp hj)).norm.pow 2)
        (pow_ne_zero 2 (norm_ne_zero_iff.mpr
          (gramSchmidt_ne_zero j (columnsOf_linearIndependent A))))
    have hSum : ContinuousAt (fun B : PositiveFrameMap =>
        ∑ j ∈ Finset.Iio i, (inner ℝ (g j B) (columnsOf B i) / ‖g j B‖ ^ 2) • g j B) A :=
      tendsto_finsetSum _ fun j hj =>
        (hcoeff j hj).fun_smul (ih j (Finset.mem_Iio.mp hj))
    refine ((continuous_columnsOf i).continuousAt.sub hSum).congr ?_
    filter_upwards with B
    exact eq_sub_of_add_eq (gramSchmidt_def'' ℝ (columnsOf B) i).symm |>.symm

private theorem continuous_gramSchmidtNormed_column (i : Fin 4) :
    Continuous (fun A : PositiveFrameMap => gramSchmidtNormed ℝ (columnsOf A) i) := by
  apply continuous_iff_continuousAt.mpr
  intro A
  have h := (continuous_gramSchmidt_column i).continuousAt (x := A)
  have hNe := norm_ne_zero_iff.mpr (gramSchmidt_ne_zero i (columnsOf_linearIndependent A))
  exact (h.norm.inv₀ hNe).fun_smul h

private theorem orthogonalReduction_column (A : PositiveFrameMap) (i : Fin 4) :
    orthogonalReduction (asEquiv A) (stdBasis i) = gramSchmidtNormed ℝ (columnsOf A) i := by
  change ((EuclideanSpace.basisFun (Fin 4) ℝ).equiv
    (gramSchmidtOrthonormalBasis (𝕜 := ℝ) (by simp) (columnsOf A)) (Equiv.refl _))
      ((EuclideanSpace.basisFun (Fin 4) ℝ) i) = _
  rw [OrthonormalBasis.equiv_apply_basis, Equiv.refl_apply]
  exact gramSchmidtOrthonormalBasis_apply _
    ((gramSchmidtNormed_linearIndependent (columnsOf_linearIndependent A)).ne_zero i)

private theorem continuous_orthogonalReduction :
    Continuous (fun A : PositiveFrameMap =>
      (orthogonalReduction (asEquiv A)).toContinuousLinearEquiv.toContinuousLinearMap) := by
  have h := (LinearMap.continuous_of_finiteDimensional mapOfColumns.toLinearMap).comp
    (continuous_pi continuous_gramSchmidtNormed_column)
  refine h.congr (fun A => ?_)
  have hA : (mapOfColumns (fun i => gramSchmidtNormed ℝ (columnsOf A) i)).toLinearMap =
      (orthogonalReduction (asEquiv A)).toLinearMap := by
    apply stdBasis.ext
    intro i
    change mapOfColumns (fun i => gramSchmidtNormed ℝ (columnsOf A) i) (stdBasis i) =
      orthogonalReduction (asEquiv A) (stdBasis i)
    rw [mapOfColumns_basis, orthogonalReduction_column]
  apply ContinuousLinearMap.ext
  intro x
  exact DFunLike.congr_fun hA x

/-- Gram–Schmidt interpolation in reference-frame coordinates, jointly
continuous in time and in the positive change of frame. -/
def positiveFrameReduction : C(unitInterval × PositiveFrameMap, PositiveFrameMap) where
  toFun p := ⟨orthogonalReductionPath (asEquiv p.2) p.1, by
    apply sign_eq_one_iff.mp
    rw [orthogonalReductionPath_det_sign]
    exact sign_pos p.2.2⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    have ht : Continuous (fun p : unitInterval × PositiveFrameMap => (p.1 : ℝ)) :=
      continuous_subtype_val.comp continuous_fst
    exact ((continuous_const.sub ht).smul (continuous_subtype_val.comp continuous_snd)).add
      (ht.smul (continuous_orthogonalReduction.comp continuous_snd))

@[simp] theorem positiveFrameReduction_zero (A : PositiveFrameMap) :
    positiveFrameReduction (0, A) = A := by
  apply Subtype.ext
  exact (orthogonalReductionPath (asEquiv A)).source

theorem positiveFrameReduction_one (A : PositiveFrameMap) :
    ∃ (L : E₄ ≃ₗᵢ[ℝ] E₄) (h : 0 < LinearMap.det L.toLinearMap),
      positiveFrameReduction (1, A) = positiveFrameMapOfIsometry L h := by
  let L := orthogonalReduction (asEquiv A)
  have h : 0 < LinearMap.det L.toLinearMap :=
    sign_eq_one_iff.mp ((orthogonalReduction_det_sign (asEquiv A)).trans (sign_pos A.2))
  exact ⟨L, h, Subtype.ext (orthogonalReductionPath (asEquiv A)).target⟩

theorem positiveFrameReduction_fixed (t : unitInterval) (L : E₄ ≃ₗᵢ[ℝ] E₄)
    (h : 0 < LinearMap.det L.toLinearMap) :
    positiveFrameReduction (t, positiveFrameMapOfIsometry L h) = positiveFrameMapOfIsometry L h := by
  let A := positiveFrameMapOfIsometry L h
  let e := EuclideanSpace.basisFun (Fin 4) ℝ
  have hPair : Pairwise (fun i j => inner ℝ (columnsOf A i) (columnsOf A j) = 0) := by
    intro i j hij
    change inner ℝ (L (e i)) (L (e j)) = 0
    rw [L.inner_map_map]
    exact e.orthonormal.inner_eq_zero hij
  have hNorm (i : Fin 4) : ‖columnsOf A i‖ = 1 :=
    (L.norm_map (e i)).trans (e.orthonormal.norm_eq_one i)
  have hOrtho : (orthogonalReduction (asEquiv A)).toLinearMap = L.toLinearMap := by
    apply stdBasis.ext
    intro i
    change (e.equiv (gramSchmidtOrthonormalBasis (𝕜 := ℝ) (by simp) (columnsOf A))
      (Equiv.refl _)) (e i) = L (e i)
    rw [OrthonormalBasis.equiv_apply_basis, Equiv.refl_apply,
      gramSchmidtOrthonormalBasis_apply_of_orthogonal _ hPair
        ((columnsOf_linearIndependent A).ne_zero i), hNorm]
    change (1 : ℝ)⁻¹ • L (e i) = _
    simp
  apply Subtype.ext
  apply ContinuousLinearMap.ext
  intro x
  change orthogonalReductionPath (asEquiv A) t x = L x
  rw [orthogonalReductionPath_apply]
  change (1 - (t : ℝ)) • L x + (t : ℝ) • orthogonalReduction (asEquiv A) x = _
  rw [show orthogonalReduction (asEquiv A) x = L x from DFunLike.congr_fun hOrtho x,
    ← add_smul, sub_add_cancel, one_smul]

@[simp] theorem positiveFrameReduction_identity (t : unitInterval) :
    positiveFrameReduction (t, identityPositiveFrameMap) = identityPositiveFrameMap := by
  have h : 0 < LinearMap.det (LinearIsometryEquiv.refl ℝ E₄).toLinearMap := by
    change 0 < LinearMap.det (LinearMap.id : E₄ →ₗ[ℝ] E₄)
    simp
  exact positiveFrameReduction_fixed t (LinearIsometryEquiv.refl ℝ E₄) h

/-- The based loop obtained by taking the Gram–Schmidt endpoint at each
point of the original loop. -/
def positiveFrameIsometricLoop
    (γ : Path identityPositiveFrameMap identityPositiveFrameMap) :
    Path identityPositiveFrameMap identityPositiveFrameMap where
  toFun t := positiveFrameReduction (1, γ t)
  continuous_toFun := positiveFrameReduction.continuous.comp (continuous_const.prodMk γ.continuous)
  source' := by simp
  target' := by simp

theorem positiveFrameIsometricLoop_apply
    (γ : Path identityPositiveFrameMap identityPositiveFrameMap) (t : unitInterval) :
    positiveFrameIsometricLoop γ t = positiveFrameReduction (1, γ t) := rfl

theorem positiveFrameIsometricLoop_homotopic
    (γ : Path identityPositiveFrameMap identityPositiveFrameMap) :
    γ.Homotopic (positiveFrameIsometricLoop γ) :=
  ⟨{ toFun := fun p => positiveFrameReduction (p.1, γ p.2)
     continuous_toFun := positiveFrameReduction.continuous.comp
       (continuous_fst.prodMk (γ.continuous.comp continuous_snd))
     map_zero_left := fun t => positiveFrameReduction_zero (γ t)
     map_one_left := fun _ => rfl
     prop' := by
       intro t x hx
       rcases hx with hx | hx
       · have hx : x = 0 := hx
         subst x
         change positiveFrameReduction (t, γ 0) = γ 0
         rw [γ.source, positiveFrameReduction_identity]
       · have hx : x = 1 := hx
         subst x
         change positiveFrameReduction (t, γ 1) = γ 1
         rw [γ.target, positiveFrameReduction_identity] }⟩

/-- Every based loop in the actual frame fibre has a based representative
whose frame changes are positively oriented Euclidean isometries. -/
theorem frameFiber_exists_homotopic_isometric (a : PositiveFrame V)
    (γ : Path (⟨a, rfl⟩ : FrameFiber a) ⟨a, rfl⟩) :
    ∃ δ : Path (⟨a, rfl⟩ : FrameFiber a) ⟨a, rfl⟩, γ.Homotopic δ ∧
      ∀ t, ∃ (L : E₄ ≃ₗᵢ[ℝ] E₄) (h : 0 < LinearMap.det L.toLinearMap),
        frameFiberCoordinates a (δ t) = positiveFrameMapOfIsometry L h := by
  let e := frameFiberCoordinates a
  let b : FrameFiber a := ⟨a, rfl⟩
  have h : e b = identityPositiveFrameMap := frameFiberCoordinates_self a
  let γ' : Path identityPositiveFrameMap identityPositiveFrameMap :=
    (γ.map e.continuous).cast h.symm h.symm
  let δ' := positiveFrameIsometricLoop γ'
  have hInv : b = e.symm identityPositiveFrameMap := by
    rw [← h, e.symm_apply_apply]
  let δ : Path b b := (δ'.map e.symm.continuous).cast hInv hInv
  refine ⟨δ, ?_, ?_⟩
  · have hBase : (γ'.map e.symm.continuous).cast hInv hInv = γ := by
      apply Path.ext
      funext t
      exact e.symm_apply_apply (γ t)
    have hHom := (positiveFrameIsometricLoop_homotopic γ').map ⟨e.symm, e.symm.continuous⟩
    exact hBase ▸ hHom.pathCast hInv hInv
  · intro t
    have ht : e (δ t) = δ' t := e.apply_symm_apply (δ' t)
    rw [ht]
    exact positiveFrameReduction_one (γ' t)

end SmoothPoincare.Master3
