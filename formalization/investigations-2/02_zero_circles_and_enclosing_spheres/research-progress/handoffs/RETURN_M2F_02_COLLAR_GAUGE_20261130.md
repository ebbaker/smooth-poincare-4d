# M2F-02-E04 · Exact gauge on the specified enclosing collar

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet at input `6f2dc19bfafd8acd4351a652b9194feb419c966d`. Selected lead Astra/ultra, with Sol 6.2/ultra configured for the helper. Actual serving model and effort unavailable. [Request](REQUEST_M2F_02_COLLAR_GAUGE_20261130.md) · [E01 physical action](../../../06_boundary_action_and_deformation/research-progress/handoffs/RETURN_M2F_06_E01_20261130.md)

## Supplied geometric data

The ambient manifold $M$ is smooth of dimension four. The given smooth three-manifold $H$ is compact, nonempty and metrizable with its Borel measures. The `EnclosingBoundaryCollar D` record identifies a compact set $V\subset M$, an actual open subset $U\subset M$, a smooth embedding $i:H\to U$ whose ambient image is exactly the frontier of $V$, and a smooth $\pi:U\to H$ with $\pi\circ i=\mathrm{id}_H$. Its smooth collar one-form $\alpha$ has actual pullback $i^*\alpha=D.\mathrm{primitive}$. The given physical data `D` carry the boundary orientation, positive volume $v$, characteristic field $Q$ and its complete real-time flow $\Phi$, with $\iota_Qv=d(i^*\alpha)$. The supplier interprets `D.outward` as the actual outward orientation for $V$. The analytic argument applies in the smooth category without using the ambient metric. [Lean module](../../../../SmoothPoincare/MasterTwo/EnclosingBoundaryGauge.lean)

## Checked assertions

Write $g=(i^*\alpha)(Q)$ and $A_T(x)=\int_0^T g(\Phi_t x)\,dt$. If every real-flow invariant probability has strictly positive mean of $g$, E01 supplies one $T>0$ with $A_T(x)>0$ for every $x$ and a smooth $f_T(x)=T^{-1}\int_0^T(T-t)g(\Phi_t x)\,dt$. The scalar $F=f_T\circ\pi$ is smooth on all of the specified $U$ and restricts to $f_T$. Pullback of $\alpha$ and the chain rule give

$$
(\alpha+dF)_{i(x)}(d i_x Q_x)=g(x)+Qf_T(x)=A_T(x)/T>0.
$$

The equality $d(\alpha+dF)=d\alpha$ holds as an equality of smooth two-forms on all of $U$ by $d^2F=0$. Pullback gives the original $d(i^*\alpha)$ on $H$. Conversely, for any smooth $F$ on $U$ with positive corrected evaluation on every $d i_x Q_x$, its restriction has a strictly positive spatial minimum by compactness. Each invariant mean of $g$ equals that of the corrected function and is at least that minimum. [Master manuscript, proof of thm:enclosing](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) · [Blueprint, m2:zero-average](../../../../blueprint-2/src/zero_circles.tex)

| Public declaration under `SmoothPoincare.MasterTwo` | Conclusion |
| --- | --- |
| `exists_weightedCollarGauge_of_positiveAction` | Supplies a single strictly positive $T$ and the smooth collar scalar with its weighted boundary value, positive corrected evaluation and unchanged exterior derivative. |
| `positiveAction_iff_exists_positiveCollarGauge` | The corresponding equivalence with positivity of every real-flow invariant mean. |
| `EnclosingBoundaryCollar.extendGauge_boundary` | Equality of bundled smooth functions on restriction back to $H$. |
| `EnclosingBoundaryCollar.correctedPrimitive_apply_includedField` | Evaluation identity for any collar scalar and its restriction, using the exact differential of the supplied embedding on $Q$. |
| `EnclosingBoundaryCollar.exteriorDerivative_correctedPrimitive`, `.pullback_exteriorDerivative` | Equality of smooth two-forms on $U$ and the actual restricted two-form on $H$. |

## Replay

From `formalization/`, `lake build +SmoothPoincare.MasterTwo.EnclosingBoundaryGauge` passed cleanly with 3,744 jobs. Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a` were used. A separate `lake env lean` file importing `SmoothPoincare.MasterTwo.EnclosingBoundaryGauge` checked 16 public types and queried the axioms of the six theorem declarations above. Each query reported `propext`, `Classical.choice` and `Quot.sound`. Two additional elaboration checks recovered the pullback of the unchanged collar two-form and the exact equality of corrected evaluation with $A_T(x)/T$ at the single chosen $T$. [Package pins](../../../../lake-manifest.json)

## Remaining orientation and geometric inputs

For the outward Liouville conclusion, identify the side of $V$ in a genuine collar and the outward-first boundary frame with `D.outward`. For $\Omega=d\alpha$ nondegenerate and $\Omega^2/2$ positive in that ambient orientation, the remaining formal sign step uses $i^*((\alpha+dF)\wedge\Omega)=(g+Q(F\circ i))v$ and $\iota_L(\Omega^2/2)=(\alpha+dF)\wedge\Omega$ for $\iota_L\Omega=\alpha+dF$. These identities with the oriented frame evaluation are the input to outward transversality. The checked construction is on the specified $U$ and the converse is for exact corrections of the specified $\alpha$. Extending farther, comparing other primitives, parametrizing the inside, recognizing the exterior and replacing the filling retain their separate geometric hypotheses. [Formal 02 plan](../../research-plan/PLAN.md)
