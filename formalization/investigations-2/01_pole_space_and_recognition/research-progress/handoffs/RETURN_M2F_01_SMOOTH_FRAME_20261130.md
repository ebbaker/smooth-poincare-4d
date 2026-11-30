# E03-F return · Smooth rank-three frame of the physical negative target

30 November 2026 (America/New_York). Prepared for Edward B. Baker III with
OpenAI Codex assistance. Sol 6.2/ultra was requested for the bounded
packet. Actual serving model and effort are unavailable. Input checkout
`bcacf7aa9e3b53827c6f4cd542049ed4cb6f4113`.
[B02 derivation](../../notes/B02_PHYSICAL_REALIZATION_20261130.md) ·
[Marked first jet](../../notes/B02_MARKED_JET_OVERLAP_20261130.md) ·
[Lean module](../../../../SmoothPoincare/MasterTwo/WeightedSmoothNegativeFrame.lean)

In six increasing Cartesian wedge slots, let `Q` be the actual inverted Gram
of the physical metric, `P_Q` its signed negative projection, `b_j` the three
frozen coordinate-positive vectors normalized by `1/√2`, and `N(Q)` the
leading three slots of the projections of the corresponding raw vectors.
The two real-linear maps in the frame are
[
   S_Q c = \sum_j c_j P_Q b_j,
   \qquad L_Q v = \sqrt{2}\,N(Q)^{-1}(v_{01},v_{02},v_{03}).
]
They are `cartesianNegativeFrameSynthesis` and
`cartesianNegativeFrameRead`. The projected columns have leading matrix
`N(Q)/√2`, so `L_Q(S_Q c)=c` where that matrix is invertible. The
three-dimensional negative eigenspace supplies surjectivity. Thus the
projection frame represents every negative element in all six slots.

For the actual `MarkedCartesianAtlas`, the normal Gram and positive
orientation hypotheses give an exterior on which the two maps are jointly
smooth in the base and components. The backward map is smooth on all six
ambient slots and restricts to the true inverse on the physical negative
space. `MarkedCartesianAtlas.exists_smoothNegativeFrame` returns the
continuous linear equivalence onto that fibre at each point. It uses the
actual marked differential to identify the fibre with its Cartesian
coordinates. `MarkedCartesianAtlas.eventually_negativeFrame_reconstructs`
makes the reconstruction and uniqueness in all six slots explicit.

`MarkedCartesianAtlas.eventually_scaledChiralFrameOutput` gives the three
coordinates of the actual radius-scaled negative gauge output. They are
`cartesianChiralOutput Q (alternatingJet (A.potentialJet a x))` for every
global smooth potential on the original puncture. The two factors of
`√2` in the frame read and the physical projection produce the existing
factor of two in the chiral row. The coefficient-limit and pencil
comparisons and the Fredholm and midpoint suppliers remain separate.

## Verification

`lake build +SmoothPoincare.MasterTwo.WeightedSmoothNegativeFrame` completed
9,519 jobs under Lean `4.35.0-rc3`, mathlib
`c55e6e786f49471c72fbddbec5415808896aec1e`, and DifferentialGeometry
`788efe97894474c032de6dfb1289d515f613d15a`. The scratch import checked
all 11 public declarations and printed only `propext`, `Classical.choice`,
and `Quot.sound` for each.
