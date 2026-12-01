# DLP-E06 · Independent replay of the round boundary comparison

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Actual serving model variant and reasoning effort unavailable. This bounded E replay uses repository revision `6945e9e9c890`, [register R04](../research-progress/02_DIRAC_LIOUVILLE_PRIMITIVES.md#r04--dlp-b03--e06-boundary-comparison-1-december-2026) at working-tree SHA-256 prefix `b67b78b4a702`, the [marked ellipsoid request](../research-progress/handoffs/DLP_R03_ELLIPSOID_REQUEST_20261201.md) (`5b3230a9d8e5`) and the [original matched-form data](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#one-physical-model-and-two-nearby-embedded-spheres) (`e6edd1af3b87`). The ellipsoid transfer below imports the signed reference estimate, using the [E05 return](DLP_ELLIPSOID_REPLAY_20261201.md) (`bbb5f74a65be`) at the point of dependence.

## Curl inverse on the outward unit sphere

Use the unit round metric on \(S^3\subset\mathbb C^2\), the outward orientation from the complex orientation of the ball and its round volume \(\nu_0\). Let \(V\) be a smooth divergence-free vector field and let \(\operatorname{curl} B=(*dB^\flat)^\sharp\). The parallel-transport Biot–Savart formula of Dennis DeTurck and Herman Gluck gives the divergence-free solution of \(\operatorname{curl}B=V\). The paper uses the same orientation, with \((i,j,k)\) positive at \(1\) in the quaternionic coordinates \(z+w j\). The formula uses ordinary volume measure and parallel transport along the minimizing geodesic. Sections 23–24 give the divergence condition and the curl identity with a gradient term, which vanishes for divergence-free input. [DeTurck–Gluck, *Electrodynamics and the Gauss Linking Integral on the 3-Sphere and in Hyperbolic 3-Space*, Theorem 2(2), §4 and §§23–24](https://pubs.aip.org/aip/jmp/article-pdf/doi/10.1063/1.2827467/16155847/023504_1_online.pdf)

For \(r=d(x,y)\) the kernel is

\[
B(y)=\int_{S^3}P_{yx}V(x)\times\nabla_y\varphi(r)\,d\nu_0(x),\qquad
\varphi(r)=-\frac{\pi-r}{4\pi^2\sin r}.
\]

At fixed \(y\), write \(x=\exp_y(rn)\) with \(n\in S^2\subset T_yS^3\). Then \(\nabla_y r=-n\) away from the two exceptional points, and \(d\nu_0(x)=\sin^2 r\, dr\,d\Omega(n)\). The weight is nonnegative since

\[
\varphi'(r)\sin^2r=\frac{\sin r+(\pi-r)\cos r}{4\pi^2},\qquad
\sin r+(\pi-r)\cos r=\int_r^\pi(\pi-t)\sin t\,dt.
\]

The weight is integrable at both endpoints. The exceptional points have measure zero. For each fixed unit output direction \(u\in T_yS^3\), the scalar triple product and the isometry \(P_{yx}\) give

\[
|\langle B(y),u\rangle|
\le \|V\|_\infty
\left(\int_0^\pi\varphi'(r)\sin^2r\,dr\right)
\left(\int_{S^2}|n\times u|\,d\Omega\right).
\]

The first integral is \((2+2)/(4\pi^2)=1/\pi^2\), using integration by parts on the cosine term. The second is \(2\pi\int_0^\pi\sin^2\theta\,d\theta=\pi^2\). Taking the supremum over unit output directions after the integration proves \(\|B\|_\infty\le\|V\|_\infty\). Bounding the vector integrand before choosing a fixed direction would give \(4/\pi\).

## Tangential two-form and the positive Hopf reference

For a smooth closed two-form \(\eta\), define \(V\) by \(\iota_V\nu_0=\eta\). It is divergence-free because \(d\eta=0\), and \(V^\flat=*\eta\) is an isometry on the forms involved. Therefore \(A=\mathrm{BS}(V)^\flat\) is the Coulomb primitive \(dA=\eta\), \(d^*A=0\). Uniqueness follows from \(H^1(S^3;\mathbb R)=0\). For a reference \((\eta_0,V_0,A_0)\) with \(A_0(V_0)\ge m>0\), a bound \(\|\eta-\eta_0\|_\infty\le\delta\) gives \(\|V-V_0\|_\infty\le\delta\), \(\|A-A_0\|_\infty\le\delta\), and

\[
A(V)\ge m-(\|A_0\|_\infty+\|V_0\|_\infty)\delta-\delta^2.
\]

For \(R(z,w)=(iz,iw)\), let \(u=R^\flat\), \(\sigma=dx_1\wedge dy_1+dx_2\wedge dy_2\), and \(E\) be the outward Euler field. Then \(u=(\iota_E\sigma)|_{S^3}\) and \(du=2\sigma|_{S^3}\). At \((1,0)\) the positively oriented tangent frame is \((\partial_{y_1},\partial_{x_2},\partial_{y_2})\). Here \(\sigma|_{TS^3}=dx_2\wedge dy_2=\iota_R\nu_0\), and unitary invariance extends the equality to the sphere. Thus \(\eta_0=\sigma|_{S^3}\), \(V_0=R\), \(A_0=u/2\), with \(d^*u=0\) since the Hopf flow is isometric. The three constants \((m,\|A_0\|_\infty,\|V_0\|_\infty)=(1/2,1/2,1)\) give \(A(V)\ge 1/16\) at \(\delta=1/4\).

## Ellipsoid reference and target normalization

Use \(a=257/128\), \(F(z,w)=(\sqrt a\,z,w)\) and \(H_*=F(S^3)\) in scaled Gerig coordinates. The reference form on the unit sphere is \(\eta_*=F^*(\omega_G|_{H_*})\), where the physical two-form is \(P\omega_G\) and \(P=\kappa\epsilon^2>0\). With \(Q=|Z|^2+|W|^2\le a\) on \(H_*\) and \(\lambda=2^{80}\), the core coefficient \(|Z|^2-|W|^2-1\) has absolute value at most \(2\), \(|W|\le1\), and \(|Z||W|\le\sqrt a/2\). The ambient comass of the complex mixed term is \(|\lambda W-\bar Z\bar W|\). For the matching term \(d(b\alpha_0)=b\sigma+db\wedge\alpha_0\), with \(\alpha_0=\iota_E\sigma/2\), the comass is at most \(|b|+Q|b'|\).

On the active part of this boundary the cutoff argument \(t=Q/2-1\) lies in \((0,1/256]\). With the prescribed normalized bump, \(p_0(t)=\exp[-1/(t(1-t))]\le e^{-256}<2^{-256}\) and its normalization satisfies \(I^{-1}\le2e^{16/3}<2^{11}\). Since \(b'(Q)=p_0(t)/(2\epsilon I)\) on that part, \(\epsilon=2^{-60}\) gives \(|b'|<2^{-186}\). Integration from \(Q=2\) gives \(|b|<2^{-193}\) there. Both vanish on the core side. For the pullback the maximum two-area dilation of \(F\) is \(a\). As round three-dimensional two-form norm equals comass, the full boundary estimate is

\[
\|\eta_*\|_\infty\le a\big(2+\lambda+\sqrt a/2+\|b\|_\infty+a\|b'\|_\infty\big)
<a(\lambda+4)<3\lambda.
\]

In particular \(\|A_*\|_\infty\le\|V_*\|_\infty<3\lambda\). Let \(X\) be the characteristic corresponding to \(\omega_G|_{H_*}\) and the outward Euclidean volume \(\nu_*\) in the scaled chart. Write \(F^*\nu_*=j_*\nu_0\). The surface Jacobian is \(j_*(q)=\det(F)|F^{-T}q|=a|F^{-T}q|\in[\sqrt a,a]\) for \(q\in S^3\), by the transformation of unit normal and area under a linear map. Thus \(V_*=j_*(F^{-1})_*X\). E05 gives physical action greater than \(P\kappa\sqrt\epsilon/1024\) for the reference primitive, which is co-closed in the round metric transported by \(F\). Using \(K=\kappa\sqrt\epsilon X\) in the scaled chart and the form scaling \(P\) gives \(A_*(V_*)\ge j_*/1024\ge1/1024\). [E05 signed estimate and clock](DLP_ELLIPSOID_REPLAY_20261201.md#physical-volume-sign-and-matching)

For \(\delta_*=1/(16384\lambda)\) and \(\|\eta-\eta_*\|_\infty\le\delta_*\), the round action satisfies

\[
A(V)\ge \frac{1}{1024}-6\lambda\delta_*-\delta_*^2
=\frac{10}{16384}-\delta_*^2>\frac{1}{2048}.
\]

For a known target with outward parametrization \(f:S^3\to H\), form \(\eta=f^*(\omega|_{TH})/s\) using the positive scale \(s\) chosen for the comparison. Write \(f^*\nu=j_{\rm phys}\nu_0\) for its actual outward boundary volume. The physical characteristic then satisfies \((f^{-1})_*K=s V/j_{\rm phys}\). The pushed-forward physical primitive \(\beta=(f^{-1})^*(sA)\) satisfies \(d_H\beta=\omega|_{TH}\) and

\[
\beta(K)\circ f=\frac{s^2}{j_{\rm phys}}A(V).
\]

This gives a strictly positive lower bound in physical time since \(j_{\rm phys}>0\) is smooth on the compact sphere. If the prescribed ambient primitive is given, its boundary difference from \(\beta\) is exact on the three-sphere. An extension of that boundary gauge through a collar can realize the trace on the original boundary. Recognition additionally needs the given parametrized smooth ball to enclose the complete zero set. The uniform comparison is an estimate in the chosen outward parametrization and positive scale. On a new marked example the existence of that ball and the numerical closeness of its pullback remain separate hypotheses.

## Transfer in a fixed positive reference gauge

Added 1 December 2026. This corollary uses the E06 estimate above and the [trial-loop gauge and its sign](../notes/TRIAL_LOOPS_AND_SIGNED_ACTION_20261130.md#testing-the-geometric-estimate-without-an-exact-return-map) (`e6edd1af3b87`), the [independent whole-sphere check](ACTION_STEPS_REPLAY_20261130.md#two-proofs-of-the-whole-sphere-correction-inequalities) (`da818721e107`) and the [translated Coulomb test](../notes/DLP_TRANSLATED_HODGE_20261201.md) (`af6e4c19f48d`).

Let \(\mathcal C\) send a smooth closed two-form on the outward unit round sphere to its Coulomb primitive. Suppose a reference \(\eta_*\) admits an already certified smooth primitive \(\gamma_*\) with \(d\gamma_*=\eta_*\) and \(\gamma_*(V_*)\ge m>0\), where \(\iota_{V_*}\nu_0=\eta_*\). For a smooth closed target \(\eta\) with \(\|\eta-\eta_*\|_\infty\le\delta\), use the normalized primitive

\[
B=\gamma_*+\mathcal C(\eta-\eta_*)=\mathcal C\eta+d u_*,
\qquad d u_*=\gamma_*-\mathcal C\eta_*.
\]

The potential exists because the reference difference is closed and \(H^1(S^3;\mathbb R)=0\). The correction \(du_*\) is the same for every target in the chosen marking. Linearity gives \(dB=\eta\). With \(\iota_V\nu_0=\eta\), the difference \(B(V)-\gamma_*(V_*)\) is the sum of \(\gamma_*(V-V_*)\), \(\mathcal C(\eta-\eta_*)(V_*)\) and \(\mathcal C(\eta-\eta_*)(V-V_*)\). Since \(\|V_*-V\|_\infty\le\delta\), \(\|V_*\|_\infty=\|\eta_*\|_\infty\) and \(\|\mathcal C(\eta-\eta_*)\|_\infty\le\delta\), the result is

\[
B(V)\ge m-(\|\gamma_*\|_\infty+\|\eta_*\|_\infty)\delta-\delta^2.
\]

If \(m_{\rm rem}\) denotes the positive right side, then for \(\eta=f^*(\omega|_{TH})/s\) with \(f^*\nu=j_{\rm phys}\nu_0\), the physical primitive \((f^{-1})^*(sB)\) has action at least \(s^2 m_{\rm rem}/\max j_{\rm phys}\). Conversely, if a physical reference certificate supplies action at least \(q_*>0\), its normalized action bound is \(q_*\min j_{*,{\rm phys}}/s_*^2\), with its own scale and density.

The original positive translated Gerig sphere supplies a reference even though its round Coulomb primitive has a negative pointwise value. Write its fixed parametrization in scaled coordinates as \(F_+(z,w)=(r_+z,d+r_+w)\) with \(r_+^2=2+h_+\). Use the positive trial-loop gauge \(\gamma_+=F_+^*(\lambda_G+d f_{\rm tr})\) and \(\eta_+=F_+^*\omega_G\). The physical primitive is the corresponding one scaled by \(P\), and the physical density relative to \(\nu_0\) is \(\epsilon^{3/2}r_+^3\). The earlier action bound \(P\kappa\sqrt\epsilon\,\delta_G d^2/(4\sqrt2)\), where \(\delta_G=1/(100\sqrt2\lambda)\), therefore gives

\[
\gamma_+(V_+)\ge m_+=\frac{r_+^3\delta_G d^2}{4\sqrt2}>0.
\]

The original formulas give finite compact suprema \(M_+=\|\gamma_+\|_\infty+\|\eta_+\|_\infty\). For instance, any \(\delta\le \min\{1,m_+/[2(M_++1)]\}\) leaves at least \(m_+/2\) of round action. The original symbolic dyadic choice and cutoff gauge supply this strictly positive radius. A numerical radius still requires an evaluated positive lower bound for the selected \(d\) and an upper bound for \(M_+\). A target on another smooth type needs its own enclosing ball, outward parametrization and verified bound on the complete normalized tangential two-form. The named-sphere handoff requests those data. The Gerig reference and existing native flux measurements supply no such uniform target bound. [Named-sphere and enclosing-ball handoff](../research-progress/handoffs/TO_NSV_DLP_BOUNDARY_TRACE_20261201.md)
