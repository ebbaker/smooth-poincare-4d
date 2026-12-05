# 15 · NMS-E02f return on puncture retention

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex
assistance. Bounded E check under Master-3 B23 / NMS-B02. The issue assigns
gpt-6.2-sol/ultra under the selected gpt-6.2-astra/ultra lead. Actual helper
serving model and effort are unavailable for independent verification. Inputs
are revision 1 of the issue and checkout `d47e08f55576`, including NMS §§2–7,
Master-3 §7.2 and continuation 08. [Issue](13_ISSUE_E02_GREEN_AND_RETENTION.md) · [NMS manuscript](../../manuscript/README.md) · [Master-3 §7.2](../../../../master-3/manuscript/normalized_twistor_selection.tex) · [Continuation 08](../../../../master-3/continuation-notes/08_AFTER_CURVATURE_COST_AND_SELECTION_20261204.md)

## Sufficiency on the original smooth carrier

Let \(M\) be closed, connected, smooth, oriented, Riemannian and spin of
dimension four, with fixed spin structure. Take smooth metrics \(g_j\) of
volume \(V=8\pi^2/3\) and unit \(L^2(g_j)\) smooth untwisted positive half-spinors
\(\psi_j\). Use \(c(X)^2=-|X|^2\) and \(P_{g,X}\psi=\nabla^g_X\psi+
\tfrac14c(X)D_g^+\psi\). Suppose \(\|P_{g_j}\psi_j\|_{2,g_j}^2=2F_j\to0\).
After the prescribed marking-preserving spin pullbacks, suppose \(g_j\to g_*\)
uniformly and strongly in \(W^{1,4}\) on compact subsets of \(M\setminus S\),
where \(S\subset M\) is finite and \(g_*\) is a smooth positive metric on all
of \(M\). Suppose some \(K\Subset M\setminus S\) has
\(\liminf_j\int_K|\psi_j|^2_{g_j}\,dV_{g_j}\ge\mu>0\). A positive limsup is
sufficient by first taking a subsequence with a positive lower bound.

There is a subsequence converging strongly in \(L^2_{\mathrm{loc}}(M\setminus S)\)
in symmetric-frame comparisons to a smooth positive twistor \(u\) on
\((M,g_*)\), with \(\mu\le \|u\|_{2,g_*}^2\le1\). Here and below
\(\mu\) denotes the lower bound on the chosen subsequence. After constant
volume rescaling and spinor normalization this gives a smooth pair with
\(F=0\) on the original carrier. On a homotopy four-sphere the existing
recognition implication applies to this pair. [NMS original rest equation](../../manuscript/normalized_metric_spinor.tex#L133) · [RTD Theorem 2.1](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L91)

### Local elliptic estimate and retained mass

Work after the given pullbacks. Identify the spin bundles pointwise
isometrically via \(B_j=(g_*^{-1}g_j)^{-1/2}\), the positive symmetric
map taking \(g_*\)-orthonormal frames to \(g_j\)-orthonormal frames. Use
the same comparison on the derivative slot. Let \(u_j\) and \(Q_j\) be
the transported spinors and operators, and write \(P_*=P_{g_*}\).
In a compactly contained coordinate domain \(U\) off \(S\), the first-order
coefficient difference tends to zero uniformly. The connection difference
tends to zero in \(L^4\). Indeed the frame connection in \(B_j e_i\) for a
fixed smooth \(g_*\)-orthonormal frame \(e_i\) combines derivatives of \(B_j\)
and Christoffel symbols of \(g_j\). These terms depend linearly on first
derivatives of \(g_j\), with smooth factors of the uniformly positive
metric matrix and the fixed frame. Apply uniform convergence to the
factors and strong \(L^4\) convergence to the derivatives. Clifford
projection in the compared orthonormal frames is fixed. Thus \(H^1\hookrightarrow
L^4\) gives
\[
 \|(Q_j-P_*)w\|_2
 \le \|a_j-a_*\|_{\infty,U}\|\partial w\|_2
       +\|b_j-b_*\|_{4,U}\|w\|_4
 =o(1)\|w\|_{H^1}
\]
for supported smooth \(w\), and the same estimate on relatively compact
domains by a finite covering. Here \(a_j,b_j\) are the first- and
zeroth-order coefficients, and the fixed norms use \(g_*\).
The density ratios \(dV_{g_j}/dV_{g_*}\) converge uniformly to one on such
domains, giving local bounds for \(\|u_j\|_2\) and \(Q_j u_j\to0\) locally
in \(L^2\). [Bourguignon–Gauduchon, §3, Theorem 3.1 and its proof](https://www.igt.uni-stuttgart.de/dokumente/schwahn/SpineursVariations_EN.pdf#page=14) · [RTS, compactness at a sequence of times](../../../06_real_time_dynamics/05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex#L501)

For any of the metrics let \(\Pi\) be the orthogonal projection to the
kernel of Clifford contraction \(\mathfrak c:T^*M\otimes S^+\to S^-\).
An orthonormal frame gives \(\mathfrak c\mathfrak c^*=4\,\mathrm{Id}\).
Writing \(\sigma_P(\xi)v=\Pi(\xi\otimes v)\) with the real symbol
convention gives
\[
 |\sigma_P(\xi)v|^2=|\xi|^2|v|^2-\tfrac14|c(\xi)v|^2
                  =\tfrac34|\xi|^2|v|^2.
\]
In the Fourier convention the positive second-order symbol of \(P_*^*P_*\)
is \(\tfrac34|\xi|^2\mathrm{Id}\). The first-order elliptic estimate
\(\|w\|_{H^1}\le L(\|P_*w\|_2+\|w\|_2)\) follows by applying the
elliptic quadratic-form estimate to \(P_*^*P_*\). Fix a smooth cutoff
\(\eta\) equal to one on a neighborhood of the compact set under study
and supported off \(S\). For \(w=\eta u_j\), absorb \(L\|(Q_j-P_*)w\|_2\)
into the left side for large \(j\). The other terms are bounded using
\[
 Q_j(\eta u_j)=\eta Q_j u_j+\sigma_{Q_j}(d\eta)u_j,\qquad
 |\sigma_{Q_j}(d\eta)u_j|
   \le \tfrac{\sqrt3}{2}|d\eta|_{g_j}|u_j|.
\]
This yields a local \(H^1\) bound using only norms on the fixed support
of \(\eta\). [Taylor, Gårding estimate, Theorem 0.6.A](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/NLIN.pdf#page=18)

Rellich compactness and a diagonal exhaustion give a single subsequence
with weak \(H^1_{\mathrm{loc}}\) and strong \(L^2_{\mathrm{loc}}\)
limit \(u\) on \(M\setminus S\). The operator estimate and the vanishing
defect give \(P_*u=0\) there distributionally. On every compact subset
off \(S\), the integrals of \(|u_j|^2\,dV_{g_j}\) tend to the integral
of \(|u|^2\,dV_{g_*}\), by strong \(L^2\) convergence and uniform
density convergence. Applying this first to \(K\) and then over
an exhaustion gives the lower mass bound and the global upper bound
one. The same argument for the volume densities gives
\(0<\operatorname{Vol}_{g_*}M\le V\).

### Removal of the punctures

Extend \(u\) as an \(L^2(g_*)\) section across the finite null set \(S\).
Let \(0\le\chi_\delta\le1\) vanish on the \(g_*\)-balls of radius
\(\delta\) about \(S\) and equal one outside the balls of radius
\(2\delta\). Choose smooth radial transitions, with
\(|d\chi_\delta|\le c/\delta\). The union \(A_\delta\) of the transition
annuli has volume \(O(\delta^4)\), so \(\|d\chi_\delta\|_2=O(\delta)\).
For any smooth test section \(\Phi\) of the twistor target bundle, the
punctured equation and the adjoint product rule give
\[
 0=\int_M\langle u,P_*^*(\chi_\delta\Phi)\rangle\,dV_{g_*}
  =\int_M\chi_\delta\langle u,P_*^*\Phi\rangle\,dV_{g_*}
   -\int_{A_\delta}\langle u,\sigma_{P_*}(d\chi_\delta)^*\Phi\rangle\,dV_{g_*}.
\]
The absolute value of the last integral is bounded by
\(\tfrac{\sqrt3}{2}\|\Phi\|_\infty
\|u\|_{L^2(A_\delta)}\|d\chi_\delta\|_2\), which tends to zero.
The first integral converges to the pairing defining \(P_*u\) on
all of \(M\). It follows that the extended \(L^2\) section has zero
twistor residual, including at \(S\). This rules out a distributional
residual supported at \(S\). Smooth elliptic regularity for
\(P_*^*P_*u=0\) now gives \(u\in C^\infty\) through the punctures.
With \(a=(V/\operatorname{Vol}_{g_*}M)^{1/4}\) and \(\beta_a\) the
pointwise spin isometry for \(g_*\mapsto a^2g_*\), the normalized pair is
\((a^2g_*,a^{-2}\beta_a u/\|u\|_{2,g_*})\). Its volume and spinor norm
follow from \(dV_{a^2g_*}=a^4dV_{g_*}\), and constant rescaling preserves
the twistor equation. [Taylor, elliptic regularity, Proposition 0.4.A](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2018/04/NLIN.pdf#page=15) · [NMS conformal transport](../../manuscript/normalized_metric_spinor.tex#L107)

## Tests in the native comparisons

- **Constant round pair.** A Killing spinor on the unit round
  \(S^4\) can be chosen with a nonzero positive component at a
  prescribed point. The twistor operator respects this splitting,
  so its normalized positive component has \(F=0\), and the round
  metric has \(C=0\). For any finite \(S\), a small closed ball
  off \(S\) in the nonzero set has positive spinor mass. The
  subsequential limit retains norm one and the round metric has volume
  \(V\). [Bär, §2, Lemma 1](https://www.math.uni-potsdam.de/fileadmin/user_upload/Prof-Geometrie/Dokumente/Publikationen/sphere.pdf#page=2)
- **Round dilation in the fixed marking.** In stereographic \(x\) with
  \(p\) at the origin, let \(D_r(x)=x/r\) and use the lifted pullback
  of the constant round pair. In the native chart the metric is
  \(4r^2(r^2+|x|^2)^{-2}|dx|^2\). It converges smoothly to zero on
  compact subsets off \(p\), including at the opposite point in the
  inverse chart. Every such compact set maps under \(D_r\) into
  shrinking neighborhoods of the opposite point, so its spinor
  mass tends to zero by the smooth round mass measure. The pair
  has \(F=C=0\) for every \(r\) and is an exact unrestricted minimizer
  for each positive penalty. The loss is in this fixed comparison.
  Applying the inverse spin diffeomorphisms gives the constant pair
  when those comparisons are admissible.
- **Narrow logarithmic profile.** Use the frozen \(f_r=e^{\log(1/r)
  \chi(\rho/r)}\) and metric \(g_r=(A_rf_r)^2b\) with
  \(\operatorname{Vol}_b M=V\). The unnormalized core volume tends to
  \(|B_1(\mathbb R^4)|=\pi^2/2\). The transition volume tends to zero by
  dominated convergence with weight
  \(r^{4(1-\chi(s))}\) for \(1<s<2\), and the exterior volume tends to
  \(V\). Thus \(A_r^4\to16/19\). On each fixed compact subset off \(p\)
  the metric eventually equals \(A_r^2 b\) and converges in \(C^\infty\)
  to \((16/19)^{1/2}b\), smooth positive through \(p\). The normalized
  spinor vanishes off \(B_{4r}(p)\), and the frozen defect tends to zero.
  Every fixed compact off \(p\) has spinor mass exactly zero for small
  \(r\). [NMS logarithmic profile](../../manuscript/concentration.tex#L58)
- **Wide separating neck.** Use the frozen \(f_r=1+\theta w_r\) with
  \(w_r=r/(r^2+\rho^2)\). On every compact off \(p\), \(\theta w_r\)
  and its derivatives of any fixed order are \(O(r)\).
  The \(w_r^4\) term in the volume integral tends to
  \(\int_{\mathbb R^4}(1+|y|^2)^{-4}\,dy=\pi^2/6\) by \(\rho=r|y|\),
  and the first three powers give vanishing integrals. Hence
  \(A_r^4\to16/17\) and \(g_r\to(16/17)^{1/2}b\) smoothly off \(p\).
  The displayed limit is smooth positive on \(M\). The normalized
  spinor vanishes off \(B_{2\sqrt r}(p)\), and the frozen defect tends
  to zero. Again the spinor mass on each fixed compact off \(p\)
  eventually vanishes. [NMS finite-cost separating neck](../../manuscript/concentration.tex#L165)

The two profiles therefore pass the local metric and defect requirements
with \(S=\{p\}\) and fail retention on every allowed compact set in the
native comparisons. Their normalized spinor mass measures converge to
\(\delta_p\). For arbitrary sequences, losing the derivative convergence
would already leave the \(L^4\) connection difference in the operator
estimate uncontrolled. Losing mass retention permits the local spinor
limit to be zero. Smooth positive extension of the limit metric is a
premise of removal. The argument is a conditional sufficient test,
and the selection of a sequence satisfying all its premises on an
unknown smooth type remains open.
