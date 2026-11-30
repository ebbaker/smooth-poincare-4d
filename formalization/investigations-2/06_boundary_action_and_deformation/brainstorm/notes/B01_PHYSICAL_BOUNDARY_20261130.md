# M2F-06-B01 · One outward boundary in physical time

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Selected lead GPT-6.2 Astra/ultra. Actual serving variant and effort unavailable. Input checkout `ec51610caf74540ef00bbfb8b6f0c9eaf3a97e76`. The master TeX is the version at `801ea19`, SHA-256 `c3a711382c41443eac808b2039d436ba9526364efec93a0c70b4725eab2cfa9e`. This B decision fixes the Lean interface. The arguments below trace the E targets and indicate which steps have Lean proofs. [Master, `eq:boundary-minimum`](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) · [08, `eq:least-action`](../../../../../papers/investigations-2/08_last_circle_proof/manuscript/last_circle_and_smooth_recognition.tex) · [06 plan](../../research-plan/PLAN.md)

## The geometric input

On the original marked, oriented Riemannian homotopy four-sphere punctured at $p$, fix the nonzero self-dual pole form $\omega=d\alpha$. Fix the inclusion $i:H\hookrightarrow X\setminus Z$ of a smooth three-sphere enclosing all zeros in the interior of its compact side $V$. Give $H=\partial V$ its outward boundary orientation. Take the primitive $a=i^*\alpha$, the rank-two trace $\tau=i^*\omega=da$, and a smooth volume $v$ positive for that orientation. At each point the equation
\[
 v_x(Q_x,u,w)=\tau_x(u,w)
\]
has a unique solution, since contraction with a volume form identifies tangent vectors with two-covectors in dimension three. Inverting this smooth pointwise isomorphism gives a smooth field, and rank two makes it nowhere zero. Compactness of $H$ gives its complete smooth flow $\Phi$. In particular a length $T$ always means $T$ units along $Q$.

`PhysicalBoundary H` uses the smooth three-manifold carried by $H$. Supply its boundary orientation, $v$, $a$, $Q$, and the above contraction equation in that slot order. Its `orbit` field identifies $t\mapsto\Phi_t x$ as an integral curve of **that** $Q$ for every $x$, and `smooth_flow` is joint smoothness on $\mathbb R\times H$. The specialization must identify the actual restrictions and orientation. A coordinate model is usable by pulling all the data back under the same outward parametrization of $H$. It involves no parametrization of $V$. The pinned compact-support ODE construction gives the global curves and their smooth dependence since the support in compact $H$ is compact. [Lean interface](../../../../SmoothPoincare/MasterTwo/BoundaryAction.lean) · [Pinned ODE suppliers](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Analysis/ODE/Flow/CompactSupport.lean)

The evaluation is defined from these tensors as $g(x)=a_x(Q_x)$. A primitive correction is $a+df$ for $f\in C^\infty(H,\mathbb R)$, with evaluation $g+Qf$, $Qf(x)=(df)_x(Q_x)$. Every boundary primitive arises this way by $H^1(S^3;\mathbb R)=0$. The Lean chain rule along the given orbit and its integrated form give, for either sign of $T$,
\[
 A_T(Qf,x)=f(\Phi_T x)-f(x),\qquad
 A_T(g+Qf,x)=A_T(g,x)+f(\Phi_T x)-f(x).
\]
Here $A_T(h,x)=\int_0^T h(\Phi_t x)\,dt$; interval additivity in the integrand gives the second identity. Integrating at fixed positive $T$ against an invariant law and using Fubini gives $T\int Qf\,d\mu=0$. The compact time interval, continuous integrands and finite measures give product integrability. [Lean chain rule and first endpoint identity](../../../../SmoothPoincare/MasterTwo/BoundaryAction.lean)

## Two variational expressions on this flow

Use Borel probabilities with their weak topology, and $\mathcal P_Q=\{\mu:(\Phi_s)_*\mu=\mu\text{ for every }s\in\mathbb R\}$. Each pushforward is continuous, so intersecting the closed equalizers gives a compact set of laws. The Lean module proves this compactness. Geometrically $\mathcal L_Q v=d\iota_Qv=d\tau=0$, so $v/\int_Hv$ belongs to it. Its mean is $\int_V\omega\wedge\omega/\int_Hv>0$ by Stokes and positivity off $Z$. An E proof may instead obtain nonemptiness from any sequence of long segments at one point. Weak continuity of $\mu\mapsto\int g\,d\mu$ then gives an attaining law for $m$.

For $T>0$, let $\eta_{T,x}=(t\mapsto\Phi_t x)_*(T^{-1}\,dt|_{(0,T]})$. Lebesgue measure gives no mass to either endpoint. For $u\in C(H,\mathbb R)$, writing $U(t)=u(\Phi_t x)$, its expectation is $A_T(u,x)/T$. The translation defect satisfies
\[
 T\left(\int u\circ\Phi_s\,d\eta_{T,x}-\int u\,d\eta_{T,x}\right)
   =\int_T^{T+s}U(t)\,dt-\int_0^s U(t)\,dt .
\]
The two oriented strips bound the absolute defect by $2|s|\|u\|_\infty/T$ for **every** real $s$, uniformly in $x$. On a compact metrizable $H$ take one weakly convergent subsequence along any sequence of occupations with $T_j\to+\infty$. For that same limit, fix any $s$ and $u$ and pass to the bound. Continuous tests determine finite Borel measures, so the limit belongs to $\mathcal P_Q$ for every time simultaneously. The pinned cluster-point lemma also gives this last passage without extracting a subsequence.

For each $T>0$, $G_T=A_T(g,\cdot)/T$ is continuous by joint continuity on $[0,T]\times H$ and has a minimum. Invariance and Fubini give $\int G_T\,d\mu=\int g\,d\mu$. Testing a minimizing law gives $\min_HG_T\le m$. If along real $T_j\to+\infty$ those minima stay below $m-\epsilon$ for some $\epsilon>0$, take a minimizer $x_j$ at each time. A weak limit of $\eta_{T_j,x_j}$ is invariant and has mean at most $m-\epsilon$, a contradiction. This proves the real-time limit at the level of the argument. Each minimum is bounded in absolute value by $\|g\|_\infty$.

Every smooth correction satisfies $\min_H(g+Qf)\le m$ by integration against the minimizing law. For the reverse inequality put
\[
 f_T(x)=T^{-1}\int_0^T(T-t)g(\Phi_t x)\,dt .
\]
The integrand is jointly smooth on the compact time interval. In the pinned library, specialize the parametric radial integral at $k=0$ to $r\mapsto(T-r)g(\Phi_r x)$ and evaluate at $T$. Rescaling $t=sT$ gives exactly $f_T$. To differentiate on the same orbit, write $T f_T(\Phi_s x)=\int_s^{s+T}(T+s-r)g(\Phi_r x)\,dr$. At $s=0$ the upper endpoint contributes zero, the lower endpoint contributes $-Tg(x)$, and the weight derivative contributes $A_T(g,x)$. Hence $g+Qf_T=G_T$ pointwise. Taking minima and the real-time limit recovers the supremum over all smooth $f$. Its finite-time witnesses approach $m$; attainment of the supremum is a separate issue. [Pinned smooth integral](https://github.com/qinz1yang/differential-geometry/blob/788efe97894474c032de6dfb1289d515f613d15a/DifferentialGeometry/Analysis/Integration/RadialIntegral/Parametric.lean) · [Frozen theorem and imports](../../research-progress/handoffs/REQUEST_M2F_06_E01_20261130.md)

Thus the single E01 target on these data is
\[
\min_{\mu\in\mathcal P_Q}\int_H a(Q)\,d\mu
=\lim_{T\to+\infty}\min_{x\in H}\frac{1}{T}\int_0^T a(Q)(\Phi_t x)\,dt
=\sup_{f\in C^\infty(H)}\min_{x\in H}(a+df)_x(Q_x).
\]

## Changing the positive volume

For $v'=bv$, $b$ smooth and strictly positive on $H$, use $Q'=Q/b$ and $g'=g/b$. Its flow $\Psi$ satisfies $\Psi_{B_t(x)}x=\Phi_t x$, with $B_t(x)=\int_0^t b(\Phi_r x)\,dr$. Since $b$ has a positive minimum, $B_\bullet(x)$ is increasing onto $\mathbb R$. The raw integral between corresponding endpoints is identical. For $\mu\in\mathcal P_Q$ set $c_\mu=\int b\,d\mu$ and $d\nu=b\,d\mu/c_\mu$. To see all-time invariance, integrate $b(u\circ\Psi_s-u)$ against $\mu$, average the integrand over old segments of length $T$, and substitute $r=B_t(x)$ on each segment. The inner difference becomes $\int_0^{B_T(x)}[u(\Psi_{r+s}x)-u(\Psi_r x)]dr$ and is bounded by $2|s|\|u\|_\infty$. After division by $T$, let $T\to\infty$. This works for each continuous test $u$ and each real $s$. Repeating with $1/b$ gives the inverse. Thus $\int g'\,d\nu=(\int g\,d\mu)/c_\mu$. Positivity for all invariant means transfers. The new minimum is the minimum of these ratios, whose denominators can depend on the law.

## What a positive certificate supplies

1. **On the entire specified $H$.** Strict positivity for every invariant law is equivalent to $m>0$ by attainment. It is equivalent to a single $T>0$ with $A_T(g,x)>0$ at every $x$. Continuity makes that lower bound uniform. Extending $f_T$ across a collar gives $\lambda=\alpha+df_T$ with $i^*(\lambda\wedge\omega)=(g+Qf_T)v>0$, hence an outward Liouville field. In the reverse direction any outward primitive gives a positive minimum after an exact correction on $H$. McDuff's structural-boundary criterion concerns contact type for an exact maximal-rank form. On the sphere the orientation fixes the outward sign and $H^1=0$ accounts for exact corrections. The explicit time and gauge formulas above have their own derivation. [McDuff, §5, Theorem 5.2 and Note 5.3, pp. 123–124](https://www.numdam.org/article/AIF_1987__37_1_107_0.pdf#page=18) · [08 action calculation](../../../../../papers/investigations-2/08_last_circle_proof/notes/ENCLOSING_BALL_AND_ACTION_20261129.md)
2. **The actual inside.** In the marked pole setting, the separate exterior theorem identifies the closure on the pole side as a smooth ball and $V$ as a complement of an open coordinate ball in $M$. Applying the filling on this input still requires a smooth parametrization $\overline B^4\to V$ of this compact inside, with its boundary identification. The orientation and chart data used for the action have only dimension three. [Master, `thm:enclosing`](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex)
3. **Relative filling.** With that parametrization and the contact and collar identifications from formal 02, extend the boundary identification over $V$, pull back the filling and glue on a matching open collar. This gives a positive closed form on the original $X$, equal to the original form on the whole $X\setminus\operatorname{int}V$, with the conformal class fixed near the marked pole. The existence of suitable positive enclosing balls on arbitrary smooth types remains open. [02, `m2:zero-exterior` and `m2:zero-relative-filling`](../../../../blueprint-2/src/zero_circles.tex)
