# NSV-E41 · A shifted bridge gives nonzero independent cradle response

29 November 2026 (UTC). Prepared for Edward B. Baker III with OpenAI Codex assistance. The fixed E packet designates GPT-6.2 Sol/ultra. Exact serving variant and effort are unavailable. Working base 7d7a0b949290 plus E31, E33 and E38. The calculation uses the original oriented smooth Riemannian restored background at \(3/16\), both coordinate framings, original pole, residue \(u_1\), and period-one longitude. It awaits non-author replay. [Frozen request](../research-progress/handoffs/REQUEST_R17_R18_20261129.md) · [Cutoffs and geometry](E33_CONNECTED_GRAM.md) · [Vanishing-coupling control](E38_THREE_MODE_RESPONSE.md)

Keep the independent north and south modes of E38 and replace the scalar bridge factor \(\gamma\) by
\[
 \gamma_*=\gamma+\beta(1-\beta).
\]
The added term is supported in the two transition intervals of \(\beta\). Its support lies below \(x=2/5\), so the mask of the first latitude band is the same as in E33. The bridge scalar \(VQ\gamma_*\) vanishes with all derivatives on a neighborhood of the pole because \(\gamma_* = 0\) for \(x\ge 3/4\). It also vanishes on a neighborhood of the full cradle since \(V=0\) on an open neighborhood of the thickened planar footprints. In the cradle latitude range \(\beta=1\), so the new summand vanishes there even without the planar window mask. The north–south coupling and the source vector \((\pi^2/2,0,0)\) stay as in E38.

## Gram matrix and interval solve

Use the identical separated integration, now with \(\gamma_*\) in the bridge entry. In the polynomial model \(\beta(1-\beta)\) is polynomial on each of the original break intervals. Its smooth perturbation is easily certified. From E33 one has \(|\delta\beta|\le8\eta\), \(|\delta\beta'|\le1280\eta\), \(|\delta\beta''|\le120000\eta\), \(|\beta'|\le12\), \(|\beta''|\le375\) in the polynomial model, and the smoothed derivatives are bounded by \(13,376\). Using the derivatives of \(w\mapsto w(1-w)\) on \([0,1]\) gives \(|\delta\gamma_*|\le16\eta,\ |\delta\Delta_s\gamma_*|\le4\cdot10^5\eta\). Also \(|\gamma_*|\le5/4\) and the smoothed \(|\Delta_s\gamma_*|<4000\). With the E33 planar bounds this is covered by the E38 per-mode smoothing allowance \(2\cdot10^{13}\eta\) in the \(L^2\) Laplacian norm. The same rational evaluator with the option `--shifted` gives the following entries. [Evaluator](../numerics/e38_three_mode_response.py)

| Entry | Lower endpoint | Upper endpoint |
| --- | ---: | ---: |
| \(NN\) | \(774718.00911962\) | \(774718.00911963\) |
| \(NB\) | \(-0.63425617\) | \(-0.63425616\) |
| \(NS\) | \(0\) | \(0\) |
| \(BB\) | \(12186.70280026\) | \(12186.70280028\) |
| \(BS\) | \(-0.18217751\) | \(-0.18217701\) |
| \(SS\) | \(1343815.47739004\) | \(1343815.47739103\) |

The original nonzero \(NB\) pairing is unchanged because the shifted part is supported away from the north mode. The new south–bridge pairing has a strict negative sign. With E38 notation the verified positive \(f,\tilde d,\tilde a\) imply strict positive definiteness. Both nonzero off-diagonal entries are negative, and all three optimized amplitudes from the Schur solve are positive.

| Amplitude | Lower endpoint | Upper endpoint |
| --- | ---: | ---: |
| \(z_N\) | \(6.369804422595945\cdot10^{-6}\) | \(6.369804422596029\cdot10^{-6}\) |
| \(z_B\) | \(3.315160596959896\cdot10^{-10}\) | \(3.315160649233862\cdot10^{-10}\) |
| \(z_S\) | \(4.49426320\cdot10^{-17}\) | \(4.49427561\cdot10^{-17}\) |

The total decrease \(b z_N\) lies in \([0.00003143372488166570,0.00003143372488166611]\). Allowing the bridge and south modes increases the gain over the north-only optimum by \([1.339353952,1.339353995]\cdot10^{-15}\). Relative to using just north and this shifted bridge, the gain from independently optimizing the south lies in \([2.7142924,2.7143075]\cdot10^{-27}\). For the last interval the exact algebraic expression is
\[
 \frac{b^2c^2e^2}{(a-c^2/d)\,\tilde a\,\tilde d\,d\,f}.
\]
This evaluates the small positive difference without subtracting nearly equal residual ceilings.

## Center and actual field on the cradle

The exact-end trial uses the E38 cutoff at \(\rho=2^{-80}\) through \(2\cdot2^{-80}\). The cutoff preserves the original corrected end and leaves the cradle data fixed. On \(W\), the actual center curvature is \(2z_S\omega_+\), positive in its \(\omega_+\) component. Its restored flux and outward helicity agree, since it is exact and self-dual there:
\[
 F_{\rm center}
 =16\sqrt3\pi^2\,z_S^2\big(\sin(19/256)-(19/256)\cos(19/256)\big)
 \in [7.524,7.525]\cdot10^{-35}.
\]
This uses E31's volume and orientation and its actual \(\Phi_2\) boundary trace, scaled by \(z_S\). The evaluator checks the volume factor by the alternating series for \(\int_0^{19/256}s\sin s\,ds\), rational bounds for \(\sqrt3\), and Machin's formula for \(\pi\).

Using the B11 ceiling, this decrease, and the E38 end cost, the exact-end trial squared residual is below \(21.88596856627511834\). The B10 estimate
\[
 \sqrt{F}\le \sqrt{F_{\rm center}}+\|P^-dA_z\|_Y
\]
gives the rigorous bound \(F<21.88596856627511842\) for the true restored \(u_1\) field. The optimizer thus yields a positive independent-amplitude center, while its certified trace error still exceeds its curvature norm on \(W\). This test leaves the true native energy ratio and the signed shell margins undecided.
