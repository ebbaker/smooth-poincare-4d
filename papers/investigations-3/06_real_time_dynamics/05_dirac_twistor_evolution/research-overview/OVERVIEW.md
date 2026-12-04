# SP4-RTS · Research overview

4 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Input checkout `81951a139563`. Actual lead model variant and effort unavailable.

Work on the given connected closed oriented smooth homotopy four-sphere \(M\) with its unique spin structure. Take smooth Riemannian metrics \(g\) of volume \(\operatorname{Vol}(S^4,g_{\mathrm{rd}})\), with \(g_{\mathrm{rd}}\) of sectional curvature \(1\). A configuration \(q=(g,\psi)\) includes a smooth untwisted positive half-spinor \(\psi\in\Gamma(S_g^+)\), normalized by \(\|\psi\|_{2,g}=1\). The real self-dual two-forms act on \(S_g^+\). Use \(c(X)^2=-|X|_g^2 I\) and the Levi–Civita spin connection. The spatial twistor operator is \(P_{g,X}\psi=\nabla_X^g\psi+\tfrac14 c(X)D_g^+\psi\), with \(D_g^+\psi\in\Gamma(S_g^-)\). Zeros of \(\psi\) are allowed. The inertial state also includes the initial metric and spinor velocities tangent to the two normalization constraints. The opening control is closed and has no end. Use smooth orientation-preserving spin diffeomorphisms respecting any prescribed marking and constant spinor phase as symmetries of the geometric state. The equation uses actual time \(t\ge 0\).

For the proposed inertial law, differentiate the spinor using the symmetric-frame temporal derivative \(\nabla_t^{\mathrm{fr}}\), which is fiberwise unitary and preserves chirality, and put
\[
\mathcal D_t\psi = \nabla_t^{\mathrm{fr}}\psi+\tfrac14\operatorname{tr}_g(\dot g)\psi.
\]
This derivative is unitary for the moving \(L^2\) pairing by the volume variation formula. The volume tangent condition is \(\int_M\operatorname{tr}_g(\dot g)\,dV_g=0\). The unit-norm tangent condition is \(\operatorname{Re}\langle\mathcal D_t\psi,\psi\rangle_{2,g}=0\). Use the kinetic energy \(K\), potential \(F\) and Lagrangian \(L\) given by
\[
K(q,\dot q)=\tfrac12\int_M|\dot g|_g^2\,dV_g+\tfrac12\|\mathcal D_t\psi\|_{2,g}^2,\qquad
F(q)=\tfrac12\|P_g\psi\|_{2,g}^2,\qquad L=K-F.
\]
Write \(\mathcal G\) for the kinetic metric defined by \(2K=\|\dot q\|_{\mathcal G}^2\). The **proposed equation** is the constrained Lagrange–d’Alembert law. In a smooth local chart on the normalized configurations, impose
\[
\tfrac{d}{dt}\partial_{\dot q}L-\partial_q L=-\gamma\,\partial_{\dot q}K,\qquad \gamma=1
\]
in the opening time normalization, with equality tested against all smooth constrained variations. The force is Rayleigh damping. This is a variational prescription on smooth paths. A gauge-fixed PDE and initial-value theorem are future work. For a smooth solution the formal energy law is \(\tfrac{d}{dt}(K+F)=-2\gamma K\), with \(\gamma=0\) giving the conservative version. Exact twistor pairs at rest are equilibria of this prescription. The potential alone need not decrease at every time.

**Geometric endpoint.** An attained smooth positive limit metric on the same \(M\) with a nonzero untwisted solution \(P_{g_\infty}\psi_\infty=0\) recognizes the standard sphere. A sufficient native limit test is uniform and strong \(W^{1,4}\) convergence of the pulled-back metrics to a smooth positive metric, unit moving \(L^2\) spinor norm and vanishing \(L^2\) twistor defect along a sequence \(t_j\to\infty\). Use symmetric frame identification for the spinor limit. The chiral Weyl block vanishes by prolongation and the real chiral representation. The signature identity and conformal development complete recognition on a homotopy sphere. A vanishing Rayleigh quotient with only volume control permits concentration.

**Opening comparison.** Take the constrained inertial law in the overview as the candidate. Specify the regularity and gauge for its putative smooth solutions before using formal derivatives as trajectory statements. The free control is \(i\partial_t\Psi=D_{g_{\mathrm{rd}}}\Psi\) at fixed round metric on the full spin bundle. It exchanges chirality and uses the same initial positive spinor as an element of the full bundle. The full twistor defect is conserved since \(P^*P=\tfrac34(D^2-4I)\) there.

The state in this investigation is geometric data on a fixed smooth manifold. The topology of convergence, symmetries and any marked ends enter the proposed recognition implication. The [parent criterion](../../research-overview/OVERVIEW.md) gives the quantifiers.
