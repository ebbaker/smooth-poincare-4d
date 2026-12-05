# CET-E08j · Closed Yamabe spectrum and negative scalar-curvature cost

5 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Bounded execution configured as `gpt-6.2-sol` at ultra effort. Independent serving telemetry unavailable. Baseline `909f3d2226d1af1aeb615a6ca3e47133a654603e` and the [frozen assignment](41_COMPACT_SEAM_AND_YAMABE_GAUGE_FREEZE.md). On the preprint carrier \(M_Y\), use the reported \(\sigma(M_Y)=-8\sqrt2\,\pi\) and \(Y(M_Y,[g])<\sigma(M_Y)\) in every smooth conformal class. E08g verified those statements in the release catalogue. The implications here are conditional on that input. [E08g source and evidence scope](39_YAMABE_AND_TWISTOR_RETURN.md#imported-statement-and-level-of-access)

## Ordered spectra in the unit-volume Yamabe gauge

Let \(g\) be a smooth unit-volume Yamabe minimizer on a closed oriented Riemannian spin four-manifold. Its scalar curvature is constant with \(R_g=Y(M,[g])\). Use complex untwisted positive half-spinors, \(D^-=(D^+)^*\), and Clifford multiplication \(c(v)^2=-|v|^2 I\). Write \(B_g=D^-D^+\) and \(T_g=P_g^*P_g\). The Clifford-trace projection gives \(T_g=\nabla^*\nabla-B_g/4\), and Schrödinger–Lichnerowicz gives \(B_g=\nabla^*\nabla+R_gI/4\). Thus
\[
4T_g=3B_g-R_g I.
\]
The identity holds for any smooth metric with \(R_g\) acting by multiplication. When \(R_g\) is constant, the closed elliptic operators share eigenvectors and the positive affine change preserves the ordering with multiplicities. In particular,
\[
R_g=3\lambda_{\min}(B_g)-4\lambda_{\min}(T_g),
\qquad
\lambda_{\min}(B_g)-\lambda_{\min}\!\left(\tfrac43T_g\right)=\tfrac{R_g}{3}.
\]
Unit volume identifies the recovered scalar with the class constant. At general volume a constant-scalar Yamabe minimizer has \(Y(M,[g])=R_g\operatorname{Vol}_g(M)^{1/2}\). [RTD twistor identity](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L8) · [Lee–Parker, Theorem 4.5](https://users.math.msu.edu/users/parker/YamabeProblem.pdf#page=19)

Because \(B_g\ge0\), all the unit-volume Yamabe minimizers on \(M_Y\) satisfy
\[
\lambda_{\min}(T_g)\ge -\tfrac14 R_g>2\sqrt2\,\pi.
\]
The strict inequality for each representative uses nonattainment of the Yamabe supremum. The value \(2\sqrt2\,\pi\) is a uniform lower bound. To approach it one would need a sequence for which both \(\lambda_{\min}(B_g)\to0\) and \(Y(M_Y,[g])\to\sigma(M_Y)\), since the excess is \(\tfrac34\lambda_{\min}(B_g)+\tfrac14(\sigma(M_Y)-R_g)\). The reported Yamabe data control the second summand.

## Infimum of the scalar-curvature cost

For an arbitrary smooth closed metric \(h\) on \(M_Y\) put \(R_{h,-}=\max(0,-R_h)\). In dimension four, for every smooth positive \(f\),
\[
\frac{\int_M(6|df|_h^2+R_h f^2)\,dV_h}{\|f\|_{4,h}^2}
\ge -\frac{\int_M R_{h,-} f^2\,dV_h}{\|f\|_{4,h}^2}
\ge -\|R_{h,-}\|_{2,h} .
\]
The last inequality is Hölder with \(\|f^2\|_2=\|f\|_4^2\). Thus \(Y(M_Y,[h])\ge-\|R_{h,-}\|_{2,h}\), giving \(\|R_{h,-}\|_{2,h}^2\ge Y(M_Y,[h])^2>128\pi^2\) since all class constants are negative and strictly below the supremum. Choose classes with \(Y(M_Y,[h_j])\to\sigma(M_Y)\) and take their unit-volume Yamabe minimizers \(g_j\). Each \(R_{g_j}\) is the negative constant \(Y(M_Y,[h_j])\), so its squared negative-part norm is exactly \(Y(M_Y,[h_j])^2\). This proves
\[
\inf_{h\text{ smooth closed on }M_Y}\|R_{h,-}\|_{2,h}^2
=\sigma(M_Y)^2=128\pi^2,
\]
with the infimum unattained. The cost is unchanged by constant metric rescaling in four dimensions. [Lee–Parker, §1 for the quotient and Theorem 4.5 for attainment in a single class](https://users.math.msu.edu/users/parker/YamabeProblem.pdf)

## The fixed round collar

The closed estimate uses constant negative scalar curvature in a unit-volume Yamabe representative. The filling construction fixes an actual round cap with positive scalar curvature, so its capped metrics belong to a different family of representatives. Conformal covariance preserves the exact twistor kernel. For a change \(g\mapsto a^2g\), it weights the defect integral by \(a^3\) and the squared spinor norm by \(a^5\) on the conformally transported spinor. The trace matrix \(G_g\) uses the fixed boundary norm and the minimum extension defect on the puncture. In the E08g round-annulus test the matrices stay of rank four while \(\|G_{g_r}\|=O(r^2)\). The closed Yamabe estimate and this degeneration therefore hold on their respective families on the same carrier. [RTD conformal weights](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L39) · [E08g round-annulus estimate](39_YAMABE_AND_TWISTOR_RETURN.md#the-matrix-can-tend-to-zero)
