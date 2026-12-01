# QAF-F09-E01 reflected clutch return

Prepared for Edward B. Baker III on 1 December 2026 (America/New_York) with
OpenAI Codex assistance. The execution helper was routed to `gpt-6.2-sol`
at ultra effort. The input checkout was `d3a456c`. The Lean toolchain is
`leanprover/lean4:v4.35.0-rc3`, with mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`.
[Module](../../../../SmoothPoincare/QAF/RelativeFrame.lean) ·
[Plan](../../research-plan/02_PLAN.md) · [Register](../02_REGISTER.md)

## Checked declarations

The input is the displayed reflection calculation in `sec:relative`,
with manuscript blob `181c26474d7c5067f30dff7da8b2f9e226ef5cf7`.
The real Euclidean fiber is `Quaternion ℝ` in the order
\((1,\mathbf i,\mathbf j,\mathbf k)\). The compact chart point is
\(y=\rho u\), with \(\rho>0\) and unit \(u\). Every evaluation below is for an
arbitrary fiber vector \(v\).
[Manuscript, relative framing](../../../../../papers/investigations-2/08_last_circle_proof/02_quaternionic_annular_fillings/manuscript/relative_exterior.tex)

- `quaternionReflection u v` represents \(S_u(v)=-u\bar v u\).
  `quaternionReflection_eq_householder` gives
  \(S_u(v)=v-2\langle u,v\rangle u\) using the pinned real inner product.
  `reflectedLastCoordinate_apply` evaluates \(Q=S_{\mathbf k}\) as
  \((v_0,v_1,v_2,-v_3)\). `reflectedLastCoordinate_basis` checks each of
  the four quaternionic basis vectors.
- `reflectedClutch_spinLift` proves
  \((S_uQ)(v)=(u\mathbf k)v(-\bar u\mathbf k)^{-1}\).
  `reflectedClutch_spinLift_unit` checks that the two quaternion factors
  have norm one. The inverse of the right factor is \(\mathbf k u\).
- `fderiv_poleInversion_quaternion` gives the actual derivative from
  compact to raw coordinates as \(\rho^{-2}S_u\).
  `reflectedTangent_eq_fderiv_poleInversion` evaluates the inverse
  transition derivative on the reflected raw frame and gives
  \(\rho^2 S_u Q\). `reflectedCoframe_eq_fderiv_poleInversion` gives
  \(\rho^{-2}Q S_u\) on compact tangent components.
  `reflectedTangent_coframe_inverses` verifies that the two scaled maps
  compose to the identity in both orders.
  [Inherited derivative away from zero](../../../../SmoothPoincare/MasterTwo/PoleInversion.lean)

## Replay

From `formalization/`, `lake env lean SmoothPoincare/QAF/RelativeFrame.lean`
exited zero and `lake build +SmoothPoincare.QAF.RelativeFrame` succeeded.
A temporary Lean file imported the built module and checked the nine
theorems above. Each `#print axioms` reports exactly
`[propext, Classical.choice, Quot.sound]`.

The packet concerns the local fiber transformations. Clutch degrees,
characteristic numbers, smooth collar matching and the frame on the
original puncture belong to QAF-F09-E02.
