# B05 · Positive wall action from isolated good shells

2 December 2026, America/New_York. For Edward B. Baker III, with OpenAI Codex assistance. The selected lead and effort were retained. Exact serving variant and effort were unavailable. Inputs were checkout `44c0369197dd90aa55b7dd208a9f2394049eaf0e` with the uncommitted R08 text, [§11 and the new proof in §12](../manuscript/removal_of_a_puncture.tex), the [R08 derivation](B05_CRITICAL_SHELL_AND_CURVATURE_20261202.md), [owner handoff](../research-progress/handoffs/TO_QAF_LCP_DEC_FORMALIZATION_CRITICAL_GAUGES_20261202.md), [R09 freeze](../research-progress/REGISTER.md#r09--2-december-2026--isolated-good-shells-pre-execution-freeze-tam-b05), and [E27–E30 requests](../research-progress/handoffs/REQUEST_E27_E30_ISOLATED_SHELLS_20261202.md).

**Project theorem, replayed on paper.** On a smooth oriented real four-ball fix the positive smooth \(J\), the strictly \(J\)-taming punctured \(F=dA\), and the prescribed exterior primitive and marking. Use coordinates Euclidean Hermitian at the centre. If
\[
 L=\liminf_{r\downarrow0}\ r\inf_{h\in C^\infty(U_r,\mathbb R)}
      \|A-dh\|_{L^\infty(U_r)}<\infty,\qquad U_r=\{r<|x|<2r\},
\]
then there is an exact smooth replacement taming this \(J\) with its primitive equal to \(A\) outside any prescribed neighborhood. No restriction on the intervening radii is needed. The conclusion holds in particular on the frozen sequence \(r_i=R2^{-2^{i+1}}\).

## Where the sign comes from

For one fixed E13 current normalize \(T(\omega_*)=1\) and let \(W=T(dA_b)\) be its wall action. The positive curvature evaluation defines a radial measure \(\tau\) off zero. For \(2u\le r\), with the E13 profile increasing from zero to one, the shell actions \(D(r)=T(d\chi_r\wedge A)\) satisfy
\[
 D(r)-D(u)=\int_{(u,2u)}\chi_u\,d\tau+\tau([2u,r])+
              \int_{(r,2r)}(1-\chi_r)\,d\tau.
\]
Thus the full intervening trace enters with coefficient one, including at both endpoints. Interior closedness kills \(d\chi_r\wedge dh\) for every smooth annular gauge. The uniform quadratic mass bound then makes \(D(r_i)\) bounded. Consequently \(\mathcal I_T=\tau((0,R])\) is finite, and \(D(r)\to W-\mathcal I_T\) through all radii. The scalar identity allows a negative limit at positive density. E27 gives a saturating scalar example. [Budget replay](../reviews/E27_ISOLATED_SHELL_BUDGET_20261202.md)

The decisive extra information is four-dimensional. In a smooth Hermitian metric write \(F=H+B\) with \(H\) positive Hermitian and \(B\) anti-invariant. On each good transition band, integration by parts against a cutoff of the fundamental form gives \(\int\operatorname{tr}H=O(r_i^2)\). Stokes on \(\chi_i^2 F\wedge F\) relates the integral across the entire punctured region outside the shell to the same wall helicity and a single shell error. The \(H\)-part of the error is bounded. Young's inequality absorbs the \(B\)-part into the positive \(|B|^2\) term in \(F\wedge F\). The fixed outer helicity is finite whatever its sign. This bounds the full symplectic volume across all gaps. Stokes against the constant \(\omega_*\) then gives \(H\in L^1\), and the volume bound gives \(B\in L^2\). The derivatives \(d\chi_i\wedge F\) tend to zero in \(L^1\), so the coefficient extension is closed. Each use of a shell primitive admits independent scalar gauges. [Energy replay](../reviews/E29_SPARSE_SHELL_ENERGY_20261202.md)

For a mollification at distance \(e\), completing a square in the positive Hermitian form bounds the plane error from below by \(-Ce^2\operatorname{tr}H\). The anti-invariant error costs \(Ce|B|\). Recentring the E13 mass proof on interior balls gives \(\mu_T(B_e(y))\le Ce^2\) uniformly in the centre and the normalized test. The convolution weight from \(\bar B_\delta\) has supremum \(O(e^{-2})\) and \(L^2\) norm \(O(\delta/e)\). Hence for \(e<\delta\) the integrated negative part there is bounded by
\[
 C\int_{B_{2\delta}}\operatorname{tr}H\,dV+
 C\delta\|B\|_{L^2(B_{2\delta})}.
\]
Match on a fixed annulus, including an exact correction to the literal prescribed primitive on the wall collar. Taking \(e\) to zero first and then \(\delta\) to zero gives \(W\ge\mathcal I_T\). Strict taming on a fixed positive-mass outer annulus makes \(W\) uniformly positive. E13 separation gives the replacement. All comparisons keep the same current across radii and allow mass on the wall. [Wall-action replay](../reviews/E30_FINITE_ENERGY_ACTION_20261202.md)

## Sharpness and scope

For \(\Theta_T=\lim_{s\downarrow0}\mu_T(\bar B_s)/s^2\), E27's density estimate and the geometric sign give
\[
 0\le D_T^0=W-\mathcal I_T\le 2\Theta_T L .
\]
A fixed disk in the E28 example attains equality with \(\Theta_T=1/R^2\), \(L=2\) and \(D_T^0=4/R^2\). In that example small complex circles about concentrations between the good shells give divergent gauge infima, and \(|x|^3|F(x)|\) is also unbounded. The disk and exterior marking are fixed for the whole sequence. Thus the sparse criterion reaches germs beyond both R08 size hypotheses. The example itself has an integrable structure and an explicit cap. [Fixed-pair replay](../reviews/E28_GAP_GAUGE_CONTROL_20261202.md)

**Non-author checks.** Three separately launched Codex readers, requested as `gpt-6.2-sol` at ultra effort, returned E27 and E30 (one reader), E28, and E29. Separate serving telemetry was unavailable. E28 also rederived the factor \(2\) by taking a fixed cutoff profile first and then concentrating its derivative near the inner shell edge. E29 read the integrated theorem and identified one wall-quantifier correction. The final proof uses the positivity of the \(J\)-invariant part of \(\omega_*\) on the original fixed ball to obtain \(H\wedge\omega_*\ge c\,\operatorname{tr}H\,dV\). The shared inputs are E13 separation, its mass estimate and the published recognition interface reviewed in E09. These are paper checks within the research session. [Relative separation](../reviews/E13_RELATIVE_ACTION_20261202.md) · [Marked recognition](../reviews/E09_REMOVAL_20261202.md)

**Bearing.** The local theorem runs on both the spin of the Poincaré homology sphere and the Higman-group homology four-sphere. On either, a globally marked member satisfying the hypotheses would yield a filling and contradict recognition. The argument supplies no mechanism using null-homotopies of loops to produce that member on a simply connected unknown type. The native changed core, its tamed structure, primitive and collar are still required from the geometry owners. The unrestricted smooth germ with \(g(r)\to\infty\) and no independent sufficient criterion remains open.
