import SmoothPoincare.QAF.HopfFrame

/-! # Cartesian square density in the outward Hopf frame

Prepared for Edward B. Baker III, 1 December 2026, with OpenAI Codex.
-/
noncomputable section
open ContinuousAlternatingMap SmoothPoincare.MasterTwo
open scoped Manifold
namespace SmoothPoincare.QAF

private def frameMap (n : RoundLink) : PoleModel →L[ℝ] PoleModel :=
  (weightedCartesianTangentBasis.constr ℝ (hopfFrame n)).toContinuousLinearMap

private theorem frameMap_basis (n : RoundLink) (i : Fin 4) :
    frameMap n (weightedCartesianTangentBasis i) = hopfFrame n i :=
  Module.Basis.constr_basis _ _ _ _

private theorem framePfaffian (n : RoundLink) (F : PoleTwoForm) :
    let f := fun (i j : Fin 4) => F ![hopfFrame n i, hopfFrame n j]
    orientedSquare (F.compContinuousLinearMap (frameMap n)) =
      2 * (f 0 1*f 2 3-f 0 2*f 1 3+f 0 3*f 1 2) := by
  dsimp only
  let b := weightedCartesianTangentBasis
  have hc (k : Fin 6) : flatCoordinateFormEquiv (F.compContinuousLinearMap (frameMap n)) k =
      F ![hopfFrame n (increasingPair k 0),hopfFrame n (increasingPair k 1)] := by
    change F (fun i => frameMap n (b (increasingPair k i))) = _
    congr 1
    funext i
    fin_cases i <;> exact frameMap_basis _ _
  rw [orientedSquare_eq_coordinates]
  simp only [flatCoordinateTopWedge, hc]
  norm_num [increasingPair]
  ring

theorem orientedSquare_hopfFrame (n : RoundLink) (F : PoleTwoForm) :
    let f := fun (i j : Fin 4) => F ![hopfFrame n i, hopfFrame n j]
    orientedSquare F = 2 * (f 0 1*f 2 3-f 0 2*f 1 3+f 0 3*f 1 2) := by
  have hσ := framePfaffian n hopfSigma
  rw [orientedSquare_compContinuousLinearMap, orientedSquare_hopfSigma] at hσ
  simp only [hopfSigma_frame] at hσ
  norm_num at hσ
  have hd : (frameMap n).toLinearMap.det = 1 := by linarith
  have h := framePfaffian n F
  rwa [orientedSquare_compContinuousLinearMap, hd, one_mul] at h

end SmoothPoincare.QAF
