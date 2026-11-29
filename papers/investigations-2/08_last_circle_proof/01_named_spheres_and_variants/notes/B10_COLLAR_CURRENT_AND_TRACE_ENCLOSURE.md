# NSV-B08/B10 · The actual trace ball and a low-frequency condition for failure

29 November 2026 (America/New_York). For Edward B. Baker III with OpenAI Codex assistance. Selected lead retained, serving variant and effort unavailable. Revision based on 7d7a0b949290. Smooth real forms, outward orientation, physical self-duality. Use the [marked input](LCP_NATIVE_INTAKE_20261129.md), [compact background and period](E11_RESTORED_CRADLE.md), [nested marks](E17_NESTED_CRADLE_MARKS.md), and [fixed R13 contest](../research-progress/handoffs/REQUEST_R13_ANALYTIC_REPLAY_20261129.md). All assertions involving the native pole use its one original coefficient \(u_1=(e^{12}-e^{34})/\sqrt2\).

## Both energies of the same trace

Write \(i=1/8,\ o=3/16,\ T=T_o,\ W=W_o,\ U=U_o,\ I=[i,o]\) and \(\mathcal A=W_o\setminus\operatorname{int} W_i\). The compact \(b_2=0,\ b_1=1\) solve on the singly restored \(Y\) fixes \(\Omega=dA_Y\). Its trace \([\alpha]\) is modulo single-valued exact gauges and the period-one longitude \(\theta=dt\). The two seminorms on this one space are \(N_W=\sqrt{D_W}\), \(N_U=\sqrt{D_{\min}}\), where \(D_{\min}=\min_\lambda D_U(\alpha+\lambda\theta)\). In particular \(F=N_W(\alpha)^2=\|\Omega\|_W^2>0\). When \(A^0\) is any smooth restored trial with the prescribed corrected end and finite residual \(e=\|P^-dA^0\|_Y\), Stokes on the difference of its primitive from \(A_Y\) gives
\[
 \|\Omega-P^+dA^0\|_Y=e,\qquad
 \|\Omega-dA^0\|_Y=\sqrt2\,e .
\]
Only the differences have finite norm at infinity. The \(O(r^{-3/2})\) primitive and \(O(r^{-5/2})\) derivative give a vanishing boundary integral there. Since \(P^-dA^0\) is known, the squared full curvature error on a subset \(V\) is at most \(e^2+\|P^-dA^0\|_V^2\). The background's harmonic one-form changes the primitive and leaves both identities intact.

For the [improved smooth seed](E15A_RESTORED_SEED.md), \(e^2<1280\) including the corrected tail. It is identically zero on \(W\), which contains \(\mathcal A\). The [physical extension](E15B_COMMON_COLLAR.md) gives \(L=274000\). Thus an explicit enclosure of the genuine trace centered at zero, specified in both energy norms, is
\[
 0<N_W([\alpha])<\sqrt{1280},\qquad
 0<N_U([\alpha])\le L\|\Omega\|_{\mathcal A}
      \le L N_W([\alpha]).
 \tag{1}
\]
Stokes gives \(N_U^2\ge F\). Equivalently, \(0<F<1280\) and \(F\le D_{\min}\le L^2 F<96\,097\,280\,000\,000\). These joint bounds admit both strict-ratio outcomes. The initial explicit seed has zero center; its flux is zero, while the true trace and flux belong to (1). A quantitative lower endpoint is treated separately in [E19](E19_FLUX_LOWER.md).

For a new trial let \(\tau=j^*A^0\), \(e_\mathcal A=(e^2+\|P^-dA^0\|_\mathcal A^2)^{1/2}\). The unknown \(N_U([\alpha])\) is within \(Le_\mathcal A\) of \(N_U([\tau])\). The unknown \(\sqrt F\) is within \(e\) of \(\|P^+dA^0\|_W\). To enclose \(N_U([\tau])^2\) with finite data, take any smooth native extension \(P\) of \(\tau+\lambda\theta+df\) and any smooth one-form \(C\) on the compact native cap. Then
\[
 2\int_T \tau\wedge dC-\|dC\|_U^2
 \ \le\ N_U([\tau])^2\ \le\ \|dP\|_U^2.
 \tag{2}
\]
The interval width is exactly \(\|dP-*dC\|_U^2\). Indeed \(\int_U dP\wedge dC=\int_T\tau\wedge dC\), since both closed trace adjustments pair to zero with an exact form. Apply this identity to every admissible extension for the lower bound. Intersect the lower bound with zero before taking square roots. This a posteriori enclosure makes no assumption that any discretized field solves an elliptic boundary system. The strict comparison uses the bounds for the same \([\alpha]\) only after the two enclosures are available.

## A cap extension using the free longitude on the actual annulus

Let \(\beta_s=j_s^*\Omega\) and \(\alpha_s=j_s^*A_Y\). The physical metric induces \(g_s\) and \(dS_s\) on each marked slice. Put
\[
 J(s)=\min_{m\in\mathbb R,\ f\in C^\infty(T_s)}
 \int_{T_s}|ds|\,|\alpha_s-d_Tf-m\theta|_{g_s}^2\,dS_s .
 \tag{3}
\]
It depends only on \(\beta_s\). In fact \(H^1(T_s)=\mathbb R[dt]\). For each \(m\), choose the mean-zero minimizing potential by solving the weighted scalar Laplace equation. The coefficient \(|ds|\) is smooth and strictly positive on this compact foliated annulus. The energy on the residual longitude after the gradient projection is strictly positive, since \(dt\) has nonzero period. Scalar quadratic minimization in \(m\) gives a unique value. Invertibility on functions modulo constants (or with a fixed mean and the constant projection) and differentiation of the elliptic equation give smooth \(m(s),f(s,\cdot)\). Extend \(f\) smoothly beyond both boundary slices where needed. \(F_s>0\) by E11/E17, and \(J(s)=0\) would give \(\beta_s=0\) and \(F_s=\int_{T_s}\alpha_s\wedge\beta_s=0\). Thus \(J\) is positive throughout \(I\) on this specimen.

Choose a smooth cutoff \(\chi\) from zero near \(i\) to one near \(o\). On the annulus set
\[
 B=\chi(A_Y-df)+ b(s)\theta,\qquad b(i)=0,\qquad b'=-\chi' m .
\]
Take zero on the inner native cap. Near \(o\) the derivative is \(\Omega\) and the primitive is the restored one up to an exact gauge and the single *constant* shift \(b(o)\theta\). This is precisely the allowed outer marking. E11 extends this shift on the exterior with support away from the pole up to an exact boundary gauge. One may choose the closed representative equal to \(dt\) on an open collar, since their difference there has zero class. There is no change of the pole frame or primitive on its end. The full normal term in \(df\) is included. Self-duality of \(\chi\Omega\), simplicity of a one-form wedged with \(ds\), and coarea give the exact squared ASD cost on the native cap:
\[
 \|P^-dB\|_U^2=\frac12\int_i^o \chi'(s)^2J(s)\,ds .
\]
For this class of cutoffs the minimum in the smooth endpoint-flat limit is \(1/(2\int_i^o J^{-1}ds)\). Cauchy–Schwarz gives the lower bound. Cut off the positive minimizing density \(J^{-1}\) smoothly just inside both endpoints and renormalize its integral to get the reverse infimum. The gauges and \(b'\) used above individually attain the optimal slice projection: for a fixed \(\chi'\) any error of the form \(\chi'(\alpha_s-d_T f)+b'\theta\) has at least this weighted norm. Thus the exact restricted infimum and the unrestricted energy comparison are
\[
 0\le D_{\min}-F\le\left(\int_i^o J(s)^{-1}\,ds\right)^{-1}.
 \tag{4}
\]
In general the right side provides a sufficient pass when \(F\int_i^o J^{-1}\,ds>44799/2\). The reciprocal formula extends to zeros of a smooth nonnegative \(J\) by regularization \(J+\varepsilon\) and monotone limits. The positive \(F_s\) eliminates that case for this input.

## A necessary low-frequency contribution if the ratio fails

Let \(\ell=o-i=1/16\). In the ambient coordinates \(q=(X,Y)\), \(\phi,\vartheta=2\pi t\), the physical metric on the whole common annulus is \(|dq|^2+d\phi^2+\sin^2\phi\,d\vartheta^2\). Since \(s+1=16|(q-c_2(t),\phi-2\pi/3)|\), the actual bounds \(|c'_2|\le28\pi,\ \sin\phi>3/4\) give
\[
 |ds|\le 16\sqrt{1+(56/3)^2}<300=:M .
\]
Let \(\mu>0\) run over distinct eigenvalues on exact real two-forms of \((T_s,g_s)\), with orthogonal projections \(P_{\mu,s}\). Closed-slice Hodge theory yields the least unweighted norm primitive \(d_T^*\Delta_s^{-1}\beta_s\), with squared norm \(\sum_\mu \|P_{\mu,s}\beta_s\|^2/\mu\). To see the coefficient use \(d_T\beta_s=0\), orthogonality to the harmonic forms, commutation with \(\Delta_s\), and integration by parts. The spectral sums are basis independent. Spectral projections through a moving threshold are Borel measurable by approximating an indicator by bounded continuous functions of the resolvent in a smooth trivialization. No global choice of eigenvectors at crossings is needed.

Define \(I_<(\kappa)=\int_i^o\sum_{0<\mu<\kappa^2}\|P_{\mu,s}\beta_s\|^2/\mu\,ds\). Equation (3) is at most \(M\) times the unweighted primitive energy. For a self-dual two-form the tangential part has squared norm \(|\Omega|^2/2\), including at its zeros. Coarea gives \(\int_I\|\beta_s\|_{T_s}^2ds\le MF/2\). Consequently
\[
 \int_I J(s)\,ds\le M I_<(\kappa)+\frac{M^2F}{2\kappa^2}.
\]
If the strict preliminary ratio fails, then \(D_{\min}-F\ge 2F/44799\). Equation (4) and Cauchy–Schwarz give \(\int_I J\,ds\ge 2\ell^2F/44799\). In particular the *true original field* must satisfy
\[
 \frac{I_<(2^{20})}{F}\ \ge\
 \frac{2(1/16)^2}{300\cdot44799}-\frac{300}{2\cdot2^{40}}
 \ >\ \frac{1}{2\,500\,000\,000}.
 \tag{5}
\]
All modes exactly at the threshold belong to the upper tail. This is a necessary spectral constraint on any failure for this restored \(u_1\), and a sufficient strict-pass test if the measured left side is below the displayed exact coefficient. Neither the low-mode integral nor the ratio has been evaluated sharply on \(\Omega\). The constants from the shear estimate can be large. Equality in the original strict ratio remains a failure.

## Explicit positive control on the marked metric

Orient the free product face by \(dX\,dY\,\sin\phi\,d\phi\,d\vartheta\), and put \(q=X+iY\), \(\zeta=\tan(\phi/2)e^{i\vartheta}\). On all of \(W_o\), take \(C=\operatorname{Re}(e^{k(q-3)}d\zeta/k)\), \(V=dC\). Subtracting the real constant 3 only rescales the example. The complex one-forms \(dq,d\zeta\) are positive complex coframes up to a scalar in their orthogonal factors, so \(\operatorname{Re}(e^{k(q-3)}dq\wedge d\zeta)\) is self-dual and has no zero there. Directly \(|C|^2=|V|^2/(2k^2)\). With the original smooth step on the full interval, \(\|\chi'\|_\infty\le 2/\ell=32\). The native extension by \(\chi C\) has the same boundary trace and
\[
 \frac{\|P^-d(\chi C)\|_U^2}{\|V\|_{W_o}^2}
 \le\frac{9600^2}{4k^2}<\frac1{44799}\quad(k=2^{20}).
\]
The cutoff is flat at the endpoints, so the extension by zero is smooth and outer derivatives agree. For this control \(D_W=\|V\|_{W_o}^2\) by Stokes and self-duality, and the preliminary ratio passes. In particular collar topology, both actual metrics, exactness, zero sphere periods and allowance of one longitude cannot *by themselves* impose a uniform failure on all restored self-dual traces. The control supplies no compact continuation across the first cap or prescribed residue. For the original field, (1)–(5) and the separately assessed E19 flux bound are the conclusions available here.

The true signed native averages, the packing/net error and the remaining cover for the same \(u_1\) are distinct uncomputed quantities. A preliminary strict pass would justify evaluating them with both global residual contributions. An unmarked smooth identification or transport of either belt, its coordinate framing, the reflected puncture, or the pole and its residue requires separate evidence.

**Assessed refinements.** The independently reconstructed slice comparison retains \(F_i\) in the upper bound for the annulus energy. In (5) the necessary lower bound increases by \(300F_i/(2\cdot2^{40}F)>0\). An enclosure at or below the exact coefficient in (5) consequently suffices for strict passage. The wider physical seed reduces the common flux ceiling in (1) to 22 and gives explicit two-sided signed-sample bounds on the genuine native shell. [Low-mode reconstruction](../reviews/E24_LOW_MODE_RECONSTRUCTION.md) · [Collar and cap-energy reconstruction](../reviews/E23_COLLAR_CURRENT_REPLAY.md) · [Wider trial and native signed samples](B11_WIDER_PHYSICAL_FACE.md).
