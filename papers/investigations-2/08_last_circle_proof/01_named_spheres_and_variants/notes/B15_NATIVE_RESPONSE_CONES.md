# NSV-B08 · The measured compact correction and its native cap

29 November 2026 (America/New_York), for Edward B. Baker III with OpenAI Codex assistance. Working base 7d7a0b949290 and the second-horizon original \(u_1\) at \(s=3/16\). Selected lead retained; actual serving details unavailable. This is a smooth, oriented Riemannian calculation on the original pair of marked fillings. [Geometry, residue and trace freedom](E11_RESTORED_CRADLE.md) · [Compact residual identity](B12_RESTORED_SPECTRAL_CORRECTION.md).

**Actual compact solve in three modes.** On the unchanged product face let \(\omega_-=(dX\wedge dY-dA_{S^2})/\sqrt2\). The [compact cutoffs and Gram computation](E33_CONNECTED_GRAM.md) clear the first cap and all rounded faces. Write \(Q=|q|^2/4,\ x=\cos\phi,\ \zeta=\tan(\phi/2)e^{i\vartheta}\), and use E33's planar \(P,V\) and angular \(\alpha,\beta,\gamma\). The scalar modes are \(N=PQ\alpha,\ B=VQ[\gamma+\beta(1-\beta)],\ S=P\beta[Q+\log(1+x)]\). Take the correction form \(\sigma=(z_NN+z_BB+z_SS)\omega_-\), and the physical trial \(A=A^0-2d^*\sigma\) with the small end cutoff specified in E41. All three coefficients are chosen by minimizing the compact squared ASD residual before that explicitly budgeted end cutoff. Its normal equations have right side \((\pi^2/2,0,0)\). The source pairing is the Stokes term at the prescribed pole, with the inner boundary orientation of the puncture. The first bridge, using only \(\gamma\), has vanishing south coupling and gives \(z_S=0\). The shifted bridge has both off-diagonal entries negative, a zero north–south entry, and \(4.49426320\times10^{-17}<z_S<4.49427561\times10^{-17}\). Removing the bridge cuts off the response. The north, bridge and south coefficients are independently free here. [Source and boundary orientation](E31_SOURCE_AND_RESPONSE.md) · [First cancellation](E38_THREE_MODE_RESPONSE.md) · [Shifted fit](E41_SHIFTED_BRIDGE.md) · [Non-author reconstruction](../reviews/E39_COMPACT_RESPONSE_REPLAY.md).

On all of \(W\) the exact computed curvature is \(z_S e_0\), where \(e_0=\sqrt2(dX\wedge dY+dA_{S^2})\). Its trace has positive helicity in \([7.524,7.525]\,10^{-35}\). The B12 identity gives \(\|\Omega-P^+dA\|_Y=\|P^-dA\|_Y\) on the original restored metric. With the improved propagation of the pole moment the true outer flux satisfies
\[
                 2^{-47\cdot5^{80}} < F_o < 21.885969 .
\]
The lower bound also holds at \(i=1/8\). [Propagation](E34_SHORTER_PROPAGATION.md) · [Replay](../reviews/E39_COMPACT_RESPONSE_REPLAY.md). Setting \(\delta=2^{-47\cdot5^{80}}\), equation (1) of [B13](B13_TRUE_ANNULAR_ENCLOSURE.md) therefore gives a fully numerical enclosure of the true annular reciprocal energy,
\[
             (256\,C_*\,21.885969)^{-1}< Q_{\rm ann}< (2\delta)^{-1}.
\]
The more informative version retains \(F_i\) and \(F_o-F_i\) separately. Together with Stokes the current true ratio enclosure is \([1,157697)\). Its width includes the strict threshold. The residual on the evaluated center is much greater than the size of its measured boundary signal.

**A strict native rejection and its reach.** Normalize to unit amplitude \(e_0\) and write \(F_0=\int_W|e_0|^2\). E32's primal \(P_0\) uses the actual moving-center trace and one constant longitude. Its native dual is \(C=(\gamma_c/2)(h(t)\times y)\cdot dy\), with the prescribed inner cutoff \(\gamma_c\), \(h=-Jc'_2/(14\pi)\), and \(y\) the three transverse physical coordinates. Define \(m_0=\int_T\alpha_0\wedge dC\), where \(d_T\alpha_0=e_0|_T\). The separate replay bounds
\[
 \begin{split}
 .0372528<F_0<.0372534,\qquad
 .174414<m_0<.174597,\qquad
 .41278<\|dC\|_U^2<.66639,\\
 19.508<\|dP_0\|_U^2<30.546,\qquad
 19.434<\|dP_0-*dC\|_U^2<30.501 .
 \end{split}
\]
By optimizing the scalar multiplier of the dual, \(D_{\min}(\alpha_0)\ge m_0^2/\|dC\|_U^2\). The ratio at the computed nonzero center exceeds \(1.225\); its upper bound follows from the named primal. Scaling \(P_0,C\) by \(z_S\) gives the corresponding pair and scales every energy or boundary pairing by \(z_S^2\). The native metric and both caps are used at their actual markings. [Native primal and dual](E32_NATIVE_PAIR.md) · [Independent inequalities](../reviews/E40_NATIVE_CAP_REPLAY.md).

For the true restored field use the extension \(C_W\) of this same dual trace into \(W\), and \(m=\langle\Omega,P^+dC_W\rangle_W\). Stokes identifies \(m\) with the trace pairing for the true \(\alpha\). Its measured-center estimate is \(|m-z_Sm_0|\le\|P^+dC_W\|_W\|P^-dA\|_Y\). The independently bounded dual norm is below \(\sqrt2\). This yields a test requiring one signed moment on \(W\): \(|m|/\sqrt{F_o}\ge \sqrt{(1+2/44799)\|dC\|_U^2}\) excludes strict passage. Current intervals do not decide that test. However, if the true preliminary comparison passes, the actual curvature must satisfy
\[
   \operatorname{dist}_{L^2(W)}(\Omega,\mathbb Re_0)^2>
               \frac{1599}{640000}F_o .
\]
Indeed the dual excludes both closed balls of radius \(1/20\) about \(\pm e_0/\sqrt{F_0}\) on the unit sphere. Converting chordal distance to distance from the line gives this factor. This is a necessary change in the true W profile for a pass. It is independent of any particular Galerkin discretization. [Dual extension and two-sign replay](../reviews/E42_DUAL_MOMENT_REPLAY.md).

**Native signed samples and coverage.** The evaluated radius-\(7/10\) B11 seed on \(M\) still has \(Q_{\rm native}=0\) on the actual native shell, so its trial averages and net interpolation allowance vanish. The true signed averages are in \((-c_0\sqrt{21.886},c_0\sqrt{21.886})\), including the compact and corrected-tail residual. The tiny positive response above belongs to the restored cradle. A new matched native trial with different samples needs its own compact and tail errors and its own charged finite net. The one-\(u_1\), 223-piece cover still lacks verified positive margins. Neither of the two named fillings at this seam is an enclosing four-ball. [Native source](B11_WIDER_PHYSICAL_FACE.md) · [Parent's enclosing-ball intake](LCP_B21_NATIVE_BALL_INTAKE_20261129.md).

The new product-center calculation also supplies a matched native trial. On the annulus near the outer edge the E41 curvature equals \(z_S e_0\). Choose the exact gauge and constant longitudinal shift on the exterior to match \(z_SP_0\); E11 realizes the shift without changing the pole. The E32 inner extension vanishes below \(s=i\). Its curvature on the actual signed shell, which reaches only \(s=1/16\), vanishes. The squared native residual has upper limiting budget \(E_{41}^2+z_S^2(E_P-F_0)/2\) with the same corrected end, since the removed \(W\) part was self-dual. If a seam interpolation is used, take its error to zero in a collar disjoint from the shell. In particular \(|m_j^{\rm native}|<c_0\sqrt{21.885969}\) for every admissible center and radius by the global native error identity. The charged interpolation allowance for this trial is exactly zero. This numerical enclosure still contains both signs.
