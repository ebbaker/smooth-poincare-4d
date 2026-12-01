# M2F-03-TRACE · Proper first-cap patch return

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded E packet used checkout `8b71c689c1c9ab14ede69f89ce90d875f74320cc`. Selected lead GPT-6.2 Astra/ultra and helper configured GPT-6.2 Sol/ultra. Actual serving model and effort unavailable. [Detailed derivation](../../notes/PROPER_PATCH_TRACE_20261130.md)

## Original marked field

On \(D_{1/8}\times\{p_0\cdot n>1/2\}\) of the unchanged first cap, the original B08 trial has zero scalar samples on the disk face, angular face and shared corner. The actual response there is the scalar projection \(f=\langle db_0,J\rangle_h\) of the same \(Lu_1\) for the marked unit \(u_1\) and the original north pole. The global residual and the exact local product give \(|f|\le\sqrt{12}E/(\pi (1/8)^3)<9\cdot10^{11}\). In particular this bound does not charge the second-cap samples as first-cap measurements. The angular modes above degree 319 have scalar sup norm less than \(1/256\) on both faces and the corner. With \(k=16\) the rational majorant is
\[
\frac{463717961943783002629323358208}{124156419332190025684907391004935}
<\frac1{256}.
\]
This inequality was compared in exact Python rational arithmetic. The unmeasured signed values are those of the retained modes on the faces. A strict common signed margin \(m\) would additionally require at least \(\pi^2m^2/48\) physical squared correction norm on \(D_{1/8}\times S^2\). [Residual measurements](../../../../../papers/master-2/reviews/E26_COUPLED_REPLAY_20261129.md) · [Angular estimate](../../notes/PROPER_PATCH_TRACE_20261130.md#finite-angular-modes-suffice-for-a-sharper-signed-measurement)

For the harmonic positive local comparison, the zero reconstruction incurs at least \(\sqrt2\exp(\sqrt2/8)\) on the disk face and \(\exp(\sqrt2/8)/\sqrt2\) on the angular face and on the corner, even before nonnegative residual allowances. Each is strictly larger than the common target minimum \(\exp(-\sqrt2/8)/\sqrt2\). These are charges for the measured zero reconstruction. The actual one-sided losses, signs and full-field norm margins on the patch remain open. A positive patch margin would concern only the original fixed member on the stated proper patch. [Separate errors and scope](../../notes/PROPER_PATCH_TRACE_20261130.md#separate-error-charges-for-the-zero-reconstruction)

## Proof checks

The public module `SmoothPoincare.MasterTwo.ProperPatchTrace` imports `SignedProductPatch` and mathlib's exponential. Lean checks the statements below. The identification with the geometric trace and the Bessel and spherical energy derivations are supplied in the written note. [Module](../../../../SmoothPoincare/MasterTwo/ProperPatchTrace.lean)

| Declaration | Checked statement |
| --- | --- |
| `pilotProperPatch_frontier` | The frontier is the union of the named closed disk and angular faces |
| `pilotProperPatch_lowerBound` | For the supplied continuous scalar satisfying the product equation, lower bounds on the two faces imply their minimum on the patch closure |
| `pilotProperPatch_trial_minBound` | The fixed comparison has the stated lower bound on the patch closure |
| `pilotProperPatch_disk_max`, `pilotProperPatch_angular_max`, `pilotProperPatch_corner_max` | The maxima of the comparison on each face and the corner are attained at the stated distinct levels |
| `pilotProperPatch_zeroReconstructionFails` | Each error dominating the comparison minus the zero reconstruction on its corresponding face or corner strictly exceeds the common minimum |

Ran `lake build SmoothPoincare.MasterTwo.ProperPatchTrace` from `formalization/`. A separate importing Lean file ran `#check` and `#print axioms` on the seven public theorems. Each reports only `[propext, Classical.choice, Quot.sound]`. Toolchain `leanprover/lean4:v4.35.0-rc3`, mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`, DifferentialGeometry `788efe97894474c032de6dfb1289d515f613d15a`. [Pins](../../../../lake-manifest.json)

| Input | SHA-256 prefix |
| --- | --- |
| [Master-2 manuscript](../../../../../papers/master-2/manuscript/self_dual_pole_forms_and_smooth_poincare.tex) | `5f84754c179041f64` |
| [B04 marking](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/brainstorm/notes/B04_MARKED_PILOT_20261127.md) | `d87dc4f71886074e` |
| [A1](../../../../../papers/investigations-2/01_chiral_transfer_and_pole_forms/notes/E01_A1.md) | `db13563024da1a55` |
| [Fixed scalar and patch](../../notes/CURVED_PILOT_PROPAGATION_20261130.md) | `d27d7c6ab9328e90` |
| [B08 trial](../../../../../papers/master-2/notes/B08_COUPLED_NATIVE_CAP_20261129.md) | `dc1c39a9bd557513` |
| [Signed residual and correction](../../../../../papers/master-2/notes/B08_SIGNED_TRACE_FROM_GLOBAL_RESIDUAL_20261129.md) | `79989fb63cebb03f` |
| [Compact and end residual replay](../../../../../papers/master-2/reviews/E26_COUPLED_REPLAY_20261129.md) | `3af416da58a780ee` |
