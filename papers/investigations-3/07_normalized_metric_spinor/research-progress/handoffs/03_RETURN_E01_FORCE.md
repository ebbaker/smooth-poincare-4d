# 03 · NMS-E01 Reader B return · Constrained force and endpoint

4 December 2026, America/New_York. For Edward B. Baker III with OpenAI Codex assistance. Bounded E execution under B01, issued for gpt-6.2-sol/ultra. Serving configuration and effort were unavailable for independent verification. Checkout `cb36326f658c903255821c48a26ddcca0fd9d418`. [Issue v1](01_ISSUE_E01_LOG_PROFILE.md), blob `9d1b75d81cf9`, specifies RTD Theorem 2.1 and the round comparison (`6ed0090575a7`), RTD §7 (`fca72b994649`), and RTS §6 (`152d23fa84b3`). All three source blobs match. The return uses the stated transport, conformal covariance, compulsory zero, and recognition and interval arguments. It recomputes the variations and the curvature comparison without Reader A's profile result. No external specialist review was performed. [Sole register](../REGISTER.md)

## General constrained first variation

Let \(M\) be a closed, oriented smooth spin four-manifold with smooth positive Riemannian metric \(g\) and smooth untwisted positive spinor \(\psi\). Use the issue's chirality, Clifford convention and constraints \(\operatorname{Vol}(g)=V=8\pi^2/3\), \(\|\psi\|_{2,g}=1\). Write \(E=\operatorname{Ric}-(R/4)g\), \(C=\int|E|^2dV_g\), \(T=P_g\psi\), \(F=\tfrac12\|T\|_2^2\), \(\lambda=2F\), and \(U_\varepsilon=F+\varepsilon C\). Take \(\Delta=\nabla^i\nabla_i\), with nonpositive spectrum on functions. The tangent \((h,\eta)\) consists of \(h=\delta g\) and the moving integral-unitary spinor derivative \(\eta=\delta^{\rm fr}\psi+\tfrac14(\operatorname{tr}_g h)\psi\). It obeys \(\int\operatorname{tr}_g h\,dV_g=0\) and \(\int(\eta,\psi)dV_g=0\), with real spinor pairing.

In symmetric moving orthonormal frames the Clifford projection is fixed. The variation of the connection coefficients in the spin lift is \((\nabla_j h_{ik}-\nabla_k h_{ij})/2\), from the Koszul formula and \(\delta e_i=-h_i{}^k e_k/2\). The variation of the derivative slot contributes \(-h_i{}^k\nabla_k\psi/2\). Substituting \(\delta^{\rm fr}\psi=\eta-\tfrac14(\operatorname{tr}h)\psi\) cancels the volume term in \(dF\) and leaves the differentiated trace term. Thus with \(c_{jk}=[c_j,c_k]/2\),

\[
 dF[h,\eta]=\int_M\left((T,P_g\eta)-\tfrac12 h_{ik}(T_i,\nabla_k\psi)
 +\tfrac14\nabla_jh_{ik}(T_i,c_{jk}\psi)
 -\tfrac14\nabla_i(\operatorname{tr}h)(T_i,\psi)\right)dV_g.
\]

Define \(S\) by integrating the last three terms by parts, so

\[
 S_{ik}=-\tfrac12(T_{(i},\nabla_{k)}\psi)
 -\tfrac14\nabla_j(T_{(i},c_{|j|k)}\psi)
 +\tfrac14g_{ik}\nabla_j(T_j,\psi).
\]

Parentheses on indices average over the indicated indices. Horizontal constant scaling \(g\mapsto kg\) gives \(F\mapsto k^{-1}F\), hence \(\int\operatorname{tr}S=-F\). The two tangent projections give metric force \(S+Fg/(4V)\) and spinor force \(P_g^*P_g\psi-\lambda\psi\). This agrees with the constrained stress in the cited RTS source. [RTS, Proposition 4.1 and proof](../../../06_real_time_dynamics/05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex#L289)

For the penalty, \(\delta E=\operatorname{Ric}'[h]-(\delta R)g/4-(R/4)h\). Tracelessness kills the \(\delta R\) term. If \((E^2)_{ij}=E_i{}^kE_{kj}\), differentiating both inverse metrics and the volume gives

\[
 dC[h]=\int_M\left(2\langle E,\operatorname{Ric}'[h]\rangle
 -\tfrac R2\langle E,h\rangle-2\langle E^2,h\rangle
 +\tfrac12|E|^2\operatorname{tr}h\right)dV_g.
\]

The connection variation \((\Gamma^k_{ij})'=\tfrac12(\nabla_i h_j{}^k+\nabla_j h_i{}^k-\nabla^k h_{ij})\) gives

\[
 2\operatorname{Ric}'[h]_{ij}
 =\nabla_k\nabla_i h_j{}^k+\nabla_k\nabla_j h_i{}^k
 -\Delta h_{ij}-\nabla_j\nabla_i(\operatorname{tr}h).
\]

Integrating by parts in that order, keeping the covariant derivatives in the resulting order, gives the tensor \(J\) representing \(dC\).

\[
 J_{ij}=2\nabla_k\nabla_{(i}E^k{}_{j)}-\Delta E_{ij}
 -g_{ij}\nabla_k\nabla_\ell E^{k\ell}
 -\tfrac R2 E_{ij}-2(E^2)_{ij}+\tfrac12|E|^2g_{ij}.
\]

Contracted Bianchi gives \(\nabla_i E^{ij}=\nabla^j R/4\), so \(\operatorname{tr}J=-2\nabla_i\nabla_j E^{ij}=-\Delta R/2\). Its integral vanishes, in agreement with the constant-scale invariance of \(C\). In the kinetic pairing the constrained gradient of \(U_\varepsilon\) is therefore

\[
 \operatorname{grad}_{\mathcal G}U_\varepsilon
 =\big(S+Fg/(4V)+\varepsilon J,\ P_g^*P_g\psi-\lambda\psi\big).
\]

## Energy and trace at a compulsory zero

In the constrained Lagrange–d'Alembert equation the force is \(-\gamma\partial_{\dot q}K\) with \(K=\tfrac12\|\dot q\|_{\mathcal G}^2\). The time-independent Lagrangian is \(L_\varepsilon=K-U_\varepsilon\). Evaluate the equation on the admissible velocity, use \(\partial_{\dot q} K[\dot q]=2K\) and the chain rule for \(\partial_{\dot q}L_\varepsilon[\dot q]-L_\varepsilon\). Every smooth classical solution satisfies

\[
 H_\varepsilon=K+F+\varepsilon C,\qquad
 H_\varepsilon(t)+2\gamma\int_0^t K(s)\,ds=H_\varepsilon(0).
\]

This bounds \(C(t)\le H_\varepsilon(0)/\varepsilon\) for fixed \(\varepsilon>0\). If a classical solution starts at rest, its initial constrained acceleration is \(-\operatorname{grad}_{\mathcal G}U_\varepsilon\). A smooth constant path solves the modified equation exactly when this gradient vanishes. [RTD §7, kinetic law](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L82)

For smooth real \(f\), set \(\phi=f-\bar f\), with \(\bar f=V^{-1}\int f\,dV_g\). The normalized conformal pair variation \(X_f\) has metric component \(2\phi g\). In rescaled orthonormal frames the residual of \(a^{1/2}\beta_a\psi\) has conformal weight \(a^{-1/2}\), and differentiation of the normalized quotient gives \(2dF[X_f]=\int\phi(3|T|^2-5\lambda|\psi|^2)dV_g\). For the metric component of this path, \(\operatorname{Ric}'=-2\nabla^2\phi-(\Delta\phi)g\) and \(E'=-2(\nabla^2\phi)^\circ\). The inverse metric and volume terms in \(dC\) cancel. Two integrations by parts using contracted Bianchi give

\[
 dC[X_f]=-4\int_M\langle E,(\nabla^2 f)^\circ\rangle dV_g
         =-\int_M\phi\,\Delta R\,dV_g.
\]

In particular the independent conformal calculation agrees with \(2\operatorname{tr}J=-\Delta R\). At any smooth modified stationary pair the mean-zero tests imply

\[
 3|T|^2-5\lambda|\psi|^2-2\varepsilon\Delta R=-2\lambda/V .
\]

Now assume \(M\) is a smooth homotopy four-sphere. The inherited identity \(\langle c_2(S^+),[M]\rangle=-1\) forces a zero \(p\) of \(\psi\). The pointwise trace there reads

\[
 3|T(p)|^2+2\lambda/V=2\varepsilon\Delta R(p).
\]

The right side has unrestricted sign in the tested metric class. At a modified critical point with \(F>0\) one would need \(\Delta R>0\) at every spinor zero. A proof that some spinor zero has \(\Delta R\le0\) would already force \(F=0\). Integrated vanishing of \(\Delta R\) gives no such conclusion about where the zeros lie. [RTD §7, conformal variation and topology](../../../06_real_time_dynamics/manuscript/spinors_and_infinity.tex#L20)

## Round and nonconstant conformal controls

For the unit round metric \(g_0\) and the fixed normalized positive twistor \(\psi_0\), both \(T\) and \(E\) vanish. Both full first variations are zero. The constant round path, its time-independent marking-preserving spin pullbacks and its constant phase changes solve both equations at rest.

For the second control use the RTD choice \(f=x_1^2-x_2^2\) on \(S^4\subset\mathbb R^5\), with \(\Delta_0 f=-10f\), \(\int f\,dV_0=0\). In choosing the ambient coordinates, put a zero \(p\) of \(\psi_0\) at \((1,0,0,0,0)\). Let \(a_s=e^{sf}(V/\int e^{4sf}dV_0)^{1/4}\), \(g_s=a_s^2g_0\), and let \(\psi_s\) be its conformally transported normalized twistor. These are original rest states, and \(p\) stays a zero. With \(R_0=12\), conformal scalar curvature variation gives

\[
 \left.\partial_s R_s\right|_0=-24f-6\Delta_0 f=36f,
 \qquad \Delta_{g_s}R_s=-360s f+O(s^2).
\]

The error holds smoothly on the compact sphere, and \(\partial_s(g_s,\psi_s)=X_f(g_s,\psi_s)\). Consequently

\[
 dU_\varepsilon(q_s)[X_f]=\varepsilon dC[X_f]
 =360\varepsilon s\int_M f^2dV_0+O(\varepsilon s^2).
\]

As a coefficient check, \(E_s=-2s(\nabla_0^2 f)^\circ+O(s^2)\), and integrated Bochner with \(\operatorname{Ric}_0=3g_0\) gives \(\int|(\nabla_0^2f)^\circ|^2=(\tfrac34\cdot 10^2-3\cdot10)\int f^2=45\int f^2\). Hence \(C(g_s)=180s^2\int f^2dV_0+O(s^3)\). For all sufficiently small nonzero \(s\) the metric is nonround by scalar curvature oscillation and the representative is excluded from modified rest. The penalty trace also persists at \(p\), where \(\Delta_{g_s}R_s(p)=-360s+O(s^2)\). This comparison verifies the surviving force on an original twistor equilibrium. Existence of a modified stationary pair with positive \(F\) remains open in this test. [RTD, conformal rest family](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L117)

## Sufficient same-carrier passage to the original endpoint

Let \(\varepsilon_j\downarrow0\), and let \(q_j=(g_j,\psi_j)\) be normalized smooth pairs on one original smooth homotopy sphere. Assume uniformly positive metrics, convergence of the marked pairs in spatial \(C^1\) in fixed spin comparisons to \(q_*\) with smooth positive \(g_*\), and uniform \(\varepsilon_j C(g_j)\le B\). Suppose \(dU_{\varepsilon_j}(q_j)[X_f(q_j)]\to0\) for each fixed smooth \(f\), as holds for modified stationary pairs. Cauchy–Schwarz in the conformal variation gives

\[
 |\varepsilon_j dC(q_j)[X_f(q_j)]|
 \le 4\sqrt{\varepsilon_j}\sqrt{\varepsilon_j C(g_j)}
          \|(\nabla^2_{g_j} f)^\circ\|_{2,g_j}\longrightarrow0.
\]

The last norm is bounded by the uniform positivity and the spatial \(C^1\) bound. Continuity of the original conformal variation and the constraints gives \(dF(q_*)[X_f(q_*)]=0\) for every smooth \(f\). The compulsory zero and the original trace identity give \(F(q_*)=0\), and ellipticity at the smooth metric makes the unit \(C^1\) spinor smooth. Thus \(q_*\) is an original rest pair and the inherited RTD recognition conclusion applies. This argument passes the conformal tests required for recognition. It makes no estimate on the penalty force in the full kinetic norm. [RTD Theorem 2.1](../../../06_real_time_dynamics/manuscript/real_time_geometric_evolution.tex#L99)

For the analogous dynamic passage, take modified solutions for \(\varepsilon_j\downarrow0\) with bounded \(H_{\varepsilon_j}(0)\). Suppose there are unit windows with \(\int_0^1 K_j\,ds\to0\) and the RTD compact-window hypotheses for their marked configurations, including one time-independent marking-preserving spin pullback and constant phase per window and a subsequence of initial metrics with smooth positive limit. The RTD fixed-coordinate velocity bound and compactness give uniform-in-window spatial \(C^1\) convergence to a constant pair. The compactly supported time test \(\zeta X_f\) then gives \(\int_0^1\zeta\,dU_{\varepsilon_j}[X_f]ds\to0\), since the kinetic and damping terms are bounded by a fixed multiple of \(\int_0^1(\sqrt{K_j}+K_j)ds\). The displayed penalty estimate is uniform on the windows, so with \(\int\zeta=1\) the same original conformal stationarity follows. The window hypotheses and the joint selection in \(j\) are assumptions. No spatial compactness or global existence follows here from the energy identity. [RTS §6, compact-window proof](../../../06_real_time_dynamics/05_dirac_twistor_evolution/manuscript/inertial_twistor_energy.tex#L511)

No input version or coefficient discrepancy was found. B01 must account for the surviving fixed-\(\varepsilon\) force. The sufficient vanishing-penalty passage retains the same-carrier compactness and smooth-limit obligations. The comparison supplies neither a trajectory through the frozen log profile nor a claim about every smooth carrier.
