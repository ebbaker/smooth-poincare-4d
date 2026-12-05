# The domain and unit sphere in the transverse gap

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. The selected lead configuration is `gpt-6.2-astra` at ultra effort. Input checkout `24505fa14141`. The [parent manuscript, §§2.2 and 9, `rt:gap`](../../../papers/investigations-3/06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex) has SHA-256 prefix `7a8d406c7124`. The [round-gap derivation, (1), (5), (7)](../../../papers/investigations-3/06_real_time_dynamics/notes/01_RTD_B04_ZERO_TRANSVERSE_GAP_20261204.md) has prefix `0139f71115a8`. This B01 decision specifies the operator for the application and freezes the abstract E01 proof. [Owning register](../research-progress/02_REGISTER.md)

## Geometric specialization of the operator

Fix the outward-oriented, Riemannian unit round smooth four-sphere in its original marking, including the north and south poles, chosen frame and spin lift. Its volume is \(V=8\pi^2/3\). With \(c(X)^2=-|X|^2\) and \(\Lambda^+\) acting on \(S^+\), prescribe a unit positive value at the north pole for the Killing spinor of constant \(+1/2\). Take \(\psi=\sqrt{2/V}\,\Phi^+\). It has unit \(L^2\) norm and its unique zero is the south pole. These choices enter the pending round application.

For a metric variation \(h\), let \(\eta=\nabla_t^{\rm fr}\psi+\tfrac14(\operatorname{tr}_g h)\psi\) be the spin velocity in the symmetric-frame, half-density comparison. Let \(H\) be the real Hilbert space of \(L^2\) pairs in \(\operatorname{Sym}^2 T^*M\oplus S^+\) satisfying
\[
\int_M \operatorname{tr}_g h\,dV_g=0,\qquad
\int_M \operatorname{Re}\langle\eta,\psi\rangle\,dV_g=0.
\]
These are continuous real linear constraints. The ambient kinetic pairing and target are
\[
 ((h,\eta),(q,\zeta))_H =
 \int_M \big(\langle h,q\rangle_g+\operatorname{Re}\langle\eta,\zeta\rangle\big)\,dV_g,
 \qquad Y=L^2(\ker C_{\rm cl},dV_g)_{\mathbb R}.
\]
Here \(C_{\rm cl}U=\sum_i c_iU_i\). Both integrals and the target fiber are on the fixed background. [Child paper, kinetic metric, equations `eq:transport` and `eq:constraints`](../../../papers/investigations-3/06_real_time_dynamics/05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex)

Let \(D_0\) consist of **all** smooth pairs satisfying both constraints. On this core, equation (1) specifies
\[
 T_0(h,\eta)=\Pi\left(\nabla_i\!\left(\eta-\tfrac14(\operatorname{tr}_g h)\psi\right)
 -\tfrac12 h_{ik}\nabla_k\psi+\tfrac14(\nabla_jh_{ik})c_{jk}\psi\right)_i,
\quad \Pi=I-C_{\rm cl}^*C_{\rm cl}/4,\quad c_{jk}=[c_j,c_k]/2 .
\]
Take the graph closure in \(H\times Y\). Its domain consists of the \(u\in H\) admitting \(w_j\in D_0\) with \(w_j\to u\) in \(H\) and \(T_0w_j\to y\) for some \(y\in Y\). Closability makes \(y=\overline T u\) unique. The parent proves closability on paper by testing against smooth target sections. Formal identification of this core, its density in the two constraints, and its graph closure belongs to E02.

For the density step, smooth approximants in the ambient bundle can be corrected by the continuous map
\[
(h,\eta)\longmapsto\left(h-\frac{\int_M\operatorname{tr}_g h\,dV_g}{4V}\,g,\eta-\Big(\int_M\operatorname{Re}\langle\eta,\psi\rangle\,dV_g\Big)\psi\right).
\]
Here \(\operatorname{tr}_g g=4\) and \(\|\psi\|_2=1\). This map preserves smoothness and fixes every constrained pair, reducing constrained density to smooth-section density in the ambient bundle.

The full kernel consists of the \(k\in H\) with \((k,0)\) in the closed graph. It is closed in \(H\) by continuity of \(k\mapsto(k,0)\). A trial is an element of \(D(\overline T)\) with \(\|u\|_H=1\) and \((u,k)_H=0\) for **every** such \(k\). In particular the paper admits rough conformal kernel vectors. The graph norm \((\|u\|_H^2+\|\overline T u\|_Y^2)^{1/2}\) is used for displacement convergence in the evolution. The trial sphere uses the first summand alone. Phase, conformal and spin-diffeomorphism variations are tested within that same ambient space.

## Frozen E01 declaration

Module `SmoothPoincare.Master3.RealTime.TransverseGap`, sole import `Mathlib.Analysis.InnerProductSpace.LinearPMap`. Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. The two project declarations are in namespace `SmoothPoincare.Master3.RealTime`. [Lean source and proof](../../SmoothPoincare/Master3/RealTime/TransverseGap.lean)

```lean
open Filter Topology
variable {H Y : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y]

abbrev TransverseUnit (T : H →ₗ.[ℝ] Y) :=
  {u : T.domain // ‖(u : H)‖ = 1 ∧ (u : H) ∈ T.kerᗮ}

-- Type of transverseInf_eq_zero_of_sequence
#check (transverseInf_eq_zero_of_sequence :
  ∀ (T : H →ₗ.[ℝ] Y) (u : ℕ → TransverseUnit T),
    Tendsto (fun n => ‖T (u n).val‖ ^ 2) atTop (𝓝 0) →
    sInf (Set.range (fun v : TransverseUnit T => ‖T v.val‖ ^ 2)) = 0)
```

In Mathlib, `T.ker` is the image of the domain kernel under `T.domain.subtype`. The lemmas `LinearPMap.mem_ker_iff` and `Submodule.mem_orthogonal'` expand the displayed predicate to pairing zero against each domain vector with zero residual. In the application instantiate `T` with `T₀.closure` **after proving** `hT : T₀.IsClosable`. Then `hT.graph_closure_eq_closure_graph` identifies its graph and `hT.closure_isClosed` proves closedness. Mathlib's definition of `closure` otherwise has a fallback value. The pinned adjoint API also accepts a dense domain. E01 only compares a real set of squared norms with its infimum, so its signature uses no adjoint, completeness, density or closedness hypotheses.

The infimum is taken over the residuals of **all** transverse unit vectors. Its element at \(u_0\) witnesses nonemptiness, and zero bounds every squared norm below. The infimum lies below every sequence value, hence below their limit zero. This proves both inequalities in the conditional claim.

## Supplying the sequence on the sphere

Fix one nonzero real \(b\in C_c^\infty((1,2))\). Use \(L=n+1\), \(t=\log r\), \(\chi_L(t)=b(t/L)\) in the original stereographic chart. For the smooth constrained shell \(v_L\) of equation (4), equation (5) gives kinetic and residual squares
\[
16J\int (1+e^{-2t})^{-4}\chi_L^2\,dt,\qquad
\frac{J}{2V}\int (1+e^{-2t})^{-3}|\chi_L'|^2\,dt .
\]
The first is positive. For \(u_L=v_L/\|v_L\|_H\) the ratio is
\(\|b'\|_2^2(1+O(e^{-2L}))/(32V\|b\|_2^2 L^2)\). This supplies the limit hypothesis once the two identities and the normalization are formalized.

For each arbitrary \((h,\eta)\in\ker\overline T\), equation (7) identifies \(2((h,\eta),v_L)_H\) with the compactly tested four-index distributional pairing \(\langle DW^-_\delta[\Omega^{-2}h], f_L C\rangle\), in the paper's commutator sign convention. Its vanishing uses the closed-kernel compatibility and both Weyl blocks in §3. Together these results would give a term of type `ℕ → TransverseUnit T₀.closure` with the required limit. E02a owns (5), E02b owns the weak compatibility and (7), and E02c owns the assembled normalized sequence.

The first missing concrete operation in the reviewed project modules is the global symmetric-frame comparison of the positive spin bundle along a varying round metric, with its induced half-density map on sections. The existing coordinate calculation differentiates in a **spatial** direction in a supplied normal spin gauge. To resume, construct the spin lift \(\beta_s:S^+_g\to S^+_{g_s}\) over the identity of the marked sphere and differentiate the comparison \((dV_{g_s}/dV_g)^{1/2}\beta_s^{-1}\psi_s\) at zero. Use this with the moving-frame derivative to type (1) on the smooth constrained core. [Child 09, F3-RTS-B02](../09_dirac_twistor_evolution/research-plan/PLAN.md) · [Coordinate twistor module](../../FirstOrderTwistor/SpinTwistorDerivative.lean)
