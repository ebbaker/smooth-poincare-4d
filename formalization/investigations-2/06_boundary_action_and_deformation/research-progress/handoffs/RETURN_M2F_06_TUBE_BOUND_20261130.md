# M2F-06-E02 · Tube bound on one physical boundary

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet at input `6f2dc19bfafd8acd4351a652b9194feb419c966d`. Selected lead Astra/ultra, with Sol 6.2/ultra configured for bounded E work. Actual serving model and effort unavailable. [Request](REQUEST_M2F_06_TUBE_BOUND_20261130.md) · [E01](RETURN_M2F_06_E01_20261130.md)

## Proved in the pinned package

`BoundaryAction.TransverseTube` supplies $r>0$ and an open embedding of the angular circle of period $2\pi$ times the open Euclidean two-disk of radius $3r$. Its open core is the image of $|y|<r$. For one supplied global smooth $f$ on the same `PhysicalBoundary` as the restricted primitive $a$, field $Q$ and flow $\Phi$, put $S=a(Q)+Qf$. `BoundaryAction.TubeBounds` supplies the following measured data on that very $S$.

- The transverse pullback is $C^2$ on each open $3r$ disk. On the center it has value at least $a_0$ and transverse first derivative with operator norm at most $D$.
- For every longitudinal label, every $|y|\le r$ and every normal direction $z$, its second transverse derivative evaluated on $(z,z)$ is at least $\kappa|z|^2$, with $\kappa>0$.
- On every point outside the open core, $S\ge e$. This includes the radial seam $|y|=r$, the cutoff band and every point outside the chart.

The code uses `centerLower = a₀`, `slope = D` and `curvature = κ`. The manuscript specializes $a_0=c\omega_0$. The twice-differentiated pullback along $t\mapsto ty$, $0\le t\le1$, gives the quadratic lower estimate by the real mean-value inequalities and the operator norm at the center. Completing the square and using the whole complement gives $q=\min\{e,a_0-D^2/(2\kappa)\}\le S$ everywhere. [Lower bounds in the master manuscript](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) · [Companion, prop:trial-curve](../../../../../papers/investigations-2/08_last_circle_proof/manuscript/last_circle_and_smooth_recognition.tex) · [Lean module](../../../../SmoothPoincare/MasterTwo/BoundaryActionBounds.lean)

| Declaration | Conclusion |
| --- | --- |
| `SmoothPoincare.MasterTwo.boundarySegmentAction_ge_tubeBound` | For every physical duration $T\ge0$ and every start $x$, $A_T(x)\ge qT+f(x)-f(\Phi_Tx)$. Integration of the pointwise inequality uses the exact endpoint identity on that same flow. |
| `SmoothPoincare.MasterTwo.leastBoundaryAction_ge_tubeBound` | $m\ge q$ for the same least invariant mean as E01. Integrate against the minimizing invariant probability whose existence E01 proves and cancel the mean of $Qf$. |
| `BoundaryAction.TubeBounds.transverse_lower`, `pointwise_lower` | The quadratic lower bound on the closed core and the bound $S\ge q$ on all of $H$. |
| `BoundaryAction.TransverseTube.isOpen_openCore`, `chart_mem_openCore_iff`, `BoundaryAction.TubeBounds.cutoffBand_lower` | The strict core is open. The exterior lower bound applies to all chart points with $r\le |y|<3r$, including equality at the seam. |
| `BoundaryAction.tubeQuadratic_sharp` | The quadratic $a_0-Dt+\kappa t^2/2$ has precisely the stated derivative data and attains the completed-square bound on $0\le t<r$ at $D/\kappa$ whenever $D\ge0$ and $D/\kappa<r$. |

## Replay

From `formalization/`, `lake build +SmoothPoincare.MasterTwo.BoundaryActionBounds` passed cleanly with 3,730 jobs. The pins are Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. A separate `lake env lean` file importing `SmoothPoincare.MasterTwo.BoundaryActionBounds` checked 18 public types, including all six hypotheses on `TubeBounds`. Nine theorem axiom queries reported only `propext`, `Classical.choice` and `Quot.sound`. The same check instantiated `cutoffBand_lower` at $|y|=r$ and verified the sharp minimum $3/4$ for $a_0=1$, $D=1$, $\kappa=2$ and $r=2$. [Package pins](../../../../lake-manifest.json)

The geometric supplier must identify the actual outward boundary and physical data, construct the smooth trial tube and global cutoff gauge, and derive the measured center, curvature and exterior bounds in those coordinates. In particular the central full covector and its Cartan derivative formula remain upstream of this packet. The graph half of `m2:boundary-lower-bounds` remains open. [Blueprint](../../../../blueprint-2/src/boundary_action.tex) · [Scientific trial-loop estimate](../../../../../papers/investigations-2/08_last_circle_proof/notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md)
