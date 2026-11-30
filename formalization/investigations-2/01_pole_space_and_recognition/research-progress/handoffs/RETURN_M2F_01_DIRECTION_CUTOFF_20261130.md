# M2F-01 · Direction-dependent amplitudes on a compact chart cutoff

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Frozen E input `a3373c7d93f02f1e8f0157eb3654b6a0911ea83a`. Lead selection GPT-6.2 Astra/ultra, bounded helper configuration GPT-6.2 Sol/ultra. Actual serving settings unavailable. [Request](REQUEST_M2F_01_DIRECTION_CUTOFF_20261130.md) · [Lean module](../../../../SmoothPoincare/MasterTwo/CompactHodgeDirectionCutoff.lean)

Let $E=\mathbb R^4$ in the marked Euclidean model and let $W:E\times E\to\mathbb R$ be jointly smooth at every $(x,\theta)$ with $x$ in the fixed centered open chart ball and $|\theta|=1$. Let $\chi$ be globally smooth with topological support contained in this ball. For each unit $\theta$, $a_\theta(x)=\chi(x)W(x,\theta)$ is globally smooth, with compact support contained in the topological support of $\chi$. Outside that support $a_\theta$ and its spatial derivative vanish, for any $\theta$. The proof uses local equality to zero off the support and smoothness of the product near every support point, including its boundary.

The operator norm of $D_x a_\theta(x)$ is bounded by one nonnegative constant for all chart coordinates and all unit $\theta$. On the product of the compact cutoff support and unit sphere, the full derivative of $(x,\theta)\mapsto\chi(x)W(x,\theta)$ is continuous and uniformly bounded. The spatial derivative is its composition with the norm-preserving spatial inclusion $v\mapsto(v,0)$. Outside the support the derivative is zero. The resulting constant bounds all four marked coordinate derivatives, with the same quantifiers and the original order of the variables. [Owner derivation, Lean dependency](../../notes/B02_COMPACT_FLUX_AND_NEGATIVE_ORDER_20261130.md#lean-dependency)

| Public declaration in `SmoothPoincare.MasterTwo` | Checked scope |
| --- | --- |
| `compactHodgeDirectionAmplitude` | The actual scalar product $\chi(x)W(x,\theta)$. |
| `compactHodgeDirectionAmplitude_offSupport` | Value and first derivative vanish outside the support of $\chi$. |
| `compactHodgeDirectionAmplitude_smooth` | Global smoothness, support containment and compact support at each unit direction. |
| `compactHodgeDirectionAmplitude_fderiv_bound` | Uniform operator norm of the spatial derivative. |
| `compactHodgeDirectionAmplitude_basis_bound` | Uniform absolute values on the four coordinate basis vectors. |

`lake build +SmoothPoincare.MasterTwo.CompactHodgeDirectionCutoff` passed with 2,565 jobs on pinned Lean `4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e` and DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. Direct imports are `SmoothPoincare.MasterTwo.PoleData` and `Mathlib.Analysis.Calculus.ContDiff.Comp`. A separate `lake env lean` import checked all five public types and axioms, plus a zero-cutoff control and compact support with constant $W$. Every axiom query reported `propext`, `Classical.choice` and `Quot.sound`. The separate physical work supplies the actual smooth symbol entry and uses the cutoff estimates in its Fourier bound. [Pins](../../../../lake-manifest.json)
