# M2F-03-E03 · Signed lower bound on one harmonic chart domain

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet based on `a3373c7d93f02f1e8f0157eb3654b6a0911ea83a` and the checked harmonic-mean and signed-shell modules. The request records Astra/ultra for the lead and GPT-6.2 Sol/ultra for the bounded helper. Actual serving model and effort are unavailable. [Frozen request](REQUEST_M2F_03_HARMONIC_BOUNDARY_20261130.md)

## Checked declarations

Let $\Omega$ be a bounded open subset of Euclidean four-space. For a real scalar harmonic on $\Omega$ and continuous on $\overline\Omega$, a lower bound on the entire frontier holds on the closure. The proof applies to arbitrary bounded open subsets, including disconnected ones. A minimum below the frontier bound would occur in the interior. At each minimizing point the volume mean gives a zero integral for the nonnegative continuous difference from the minimum. The difference vanishes almost everywhere, and continuity and the positive measure of nonempty open sets give pointwise equality on the ball. The set of minimizing points would then be nonempty, compact and both open and closed in Euclidean space, a contradiction. [Volume mean proof](RETURN_M2F_03_HARMONIC_MEAN_20261130.md)

For one fixed Euclidean unit test vector $\gamma$, harmonic scalar $f(z)=\langle w(z),\gamma\rangle$, and trial field $Q$, the closure estimate reads
$$
\forall x\in\overline\Omega,\qquad
\min_j t_j-\frac{\sqrt{24/5}}{\pi\ell^2}E
-\eta \frac{\sqrt{96/5}}{\pi\ell^3}H\le f(x),
\qquad
t_j=\int_S k_\ell(z-z_j)\langle Q(z),\gamma\rangle\,dz .
$$
The type requires one chart region containing $\overline\Omega$ and each closed frontier-centered test ball where the scalar is harmonic. A single measurable shell $S$ contains each open test ball. The finite nonempty Euclidean $\eta$-net and its coverage concern the entire frontier. The checked quartic mean and shell comparison give the frontier inequality with the displayed constants. The minimum principle then proves the same inequality at every point of the closure. [Lean module](../../../../SmoothPoincare/MasterTwo/SignedHarmonicBoundary.lean) · [Master manuscript, prop:signed](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex)

| Public declaration under `SmoothPoincare.MasterTwo` | Scope |
| --- | --- |
| `harmonic_le_on_closure_of_le_on_frontier` | Weak harmonic minimum principle, with continuity on the closure. |
| `quarticBallKernel_harmonic_signed_closure_projection_lowerBound` | Signed lower bound using the two Euclidean coefficient energies on the common shell. |
| `quarticBallKernel_conformal_harmonic_signed_closure_lowerBound` | Signed lower bound using the global physical residual and the trial energy on the physical shell. |

The physical form states the chart-measure identity and the squared covariant two-form length laws for both the residual and trial in the same chart. It applies the two conformal cancellations using the common density $e^{4\psi}$ and squared length factor $e^{-4\psi}$. The residual uses integrability and nonnegativity on the full physical measure to bound the shell integral by the global one. The trial uses its integral on the marked physical shell. The hypotheses retain the original geometry's obligation to supply these measured identities and the harmonicity of the scalar readout of the closed self-dual pole form. [Signed shell module](../../../../SmoothPoincare/MasterTwo/SignedKernelShell.lean)

## Pinned replay

From `formalization/`, `lake build +SmoothPoincare.MasterTwo.SignedHarmonicBoundary` passed without warnings with 3,161 jobs. A separate `lake env lean` import of the built module checked the three public types and ran `#print axioms` on each. The output contained only `propext`, `Classical.choice` and `Quot.sound`. The import also exercised the minimum principle at the center of a ball for a constant scalar and at a general frontier point through subset inclusion. The checked pins were Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. [Lake manifest](../../../../lake-manifest.json)
