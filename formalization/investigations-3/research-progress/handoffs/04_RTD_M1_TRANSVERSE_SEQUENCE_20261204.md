# F3-RTD-M1 · Issued types and local returns

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex. Lead configuration `gpt-6.2-astra` / ultra. Three bounded `gpt-6.2-sol` / ultra helpers worked on the transverse lemma, the nonzero-kernel controls, and the independent 07 coefficient. The transverse-lemma helper subsequently proved the graph-kernel lemma in a new file. The lead owns the public import, registers and blueprint. Checkout `24505fa14141`. [B01 source versions, toolchain pins and exact E01 type](../../notes/F3_RTD_B01_TRANSVERSE_GAP.md) · [Parent acceptance](../02_REGISTER.md) · [07 acceptance](../../07_inertial_weyl_metrics/research-progress/REGISTER.md)

| E packet | Frozen input and output | Return |
| --- | --- | --- |
| F3-RTD-E01 | B01's dependent trial type and infimum over the full range, in `TransverseGap.lean`. Require ambient normalization, full-kernel orthogonality and convergence of the squared residuals. | The first term witnesses nonemptiness. Nonnegativity and passage of a lower bound to the limit prove the equality with zero. The exact frozen type elaborates through the public import. |
| F3-RTD-B01 control | Test the frozen trial type against a kernel containing a unit vector. Compile the zero operator on ℝ and first-coordinate projection on Euclidean ℝ². | The public replay proves the first trial type empty, excludes the second basis vector for the projection, and gives an admissible first basis vector of squared residual 1. |
| F3-RTD-E02.graph | Independent graph-theoretic part of gap note §3. In `GraphKernel.lean`, for a closable partial real linear map between normed spaces, characterize membership in its closure's kernel by simultaneous limits from the original domain. | The graph-closure identity and sequential characterization of closure give both directions. The application still owes the round core, its closability, the weak curvature identity and its test against the shell. |
| F3-RTW-E01 | Use the [received scalar request](01_FROM_RTW_FROZEN_COEFFICIENT_20261204.md), four conjuncts in the 07 plan, and sole assigned module `WeylShear.lean`. | The quotient rule and the two exact real comparisons prove the statement. The proof needed Mathlib's additive and quotient derivative modules as well as its square-root module. |

The graph subpacket was issued with the following type in namespace `SmoothPoincare.Master3.RealTime`. It imports `Mathlib.Analysis.Normed.Module.Basic`, `Mathlib.Topology.Algebra.Module.LinearPMap` and `Mathlib.Topology.Sequences`. [GraphKernel source](../../../SmoothPoincare/Master3/RealTime/GraphKernel.lean)

```lean
open Filter Topology
variable {H Y : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y]

#check (mem_ker_closure_iff_exists_sequence :
  ∀ (T : H →ₗ.[ℝ] Y), T.IsClosable → ∀ k : H,
    k ∈ T.closure.ker ↔ ∃ v : ℕ → T.domain,
      Tendsto (fun n => (v n : H)) atTop (𝓝 k) ∧
      Tendsto (fun n => T (v n)) atTop (𝓝 0))
```

Each proof module passed its scoped `lake env lean` check. The [public audit file](F3_RTD_M1_PUBLIC_CHECK.lean) replays all five public declarations and the nonzero-kernel control proofs after the package build. The parent and 07 registers record the actual axioms and the scope of each acceptance.

The repository hygiene check passed on the input revision with the set 02 working files overlaid (26 branches, 67,754 relative links, zero errors). The first whole-workspace run reported three missing link targets in a concurrently added master-3 set 03 overview. All relative file links in the changed formalization documents resolved in the working tree.
