# Measuring the Hopf comparison on an arbitrary prepared ball

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Base 6945e9e9c890, selected lead retained, exact serving variant and effort unavailable. DLP-E13, E15a, E16 and E18. The [variation request](../research-progress/handoffs/DLP_R09_BOUNDARY_REQUEST_20261201.md), [signed-moment request](../research-progress/handoffs/DLP_R10_MARKED_MOMENTS_REQUEST_20261201.md), [interior-zero test](../research-progress/handoffs/DLP_R11_INTERIOR_ZERO_REQUEST_20261201.md) and [swept-ball application](../research-progress/handoffs/DLP_R12_SWEPT_VARIATION_REQUEST_20261201.md) fix the inputs. Two independent readers reconstructed the [variation and moment estimate](../reviews/DLP_R09_VARIATION_REPLAY_20261201.md) and the [interior obstruction](../reviews/DLP_R11_INTERIOR_ZERO_REPLAY_20261201.md).

## An angular estimate with a measured scale

Let \(F:D^4\to V\) be an orientation-preserving smooth parametrization of a compact ball in the marked puncture of an oriented smooth homotopy four-sphere. Assume the prescribed smooth exact pole form \(\Omega\) is positive symplectic off its zero set and all its zeros lie in \(\operatorname{int}V\). Write \(\phi=F|_{S^3}\), \(\eta=\phi^*\Omega\), and \(dV_0\) for the outward unit-round volume. Let \(m\,dV_0\) be the specified physical volume and \(\iota_K(m\,dV_0)=\eta\). The chart, ball, pole and coefficient are chosen before the estimate. No product between \(V\) and the pole enters.

Use \(\mathbb R^4=\mathbb H\), oriented by \((1,i,j,k)\), and \(E_i(u)=J_i u\) for left multiplication by the three positive imaginary units. Write \(\sigma_i(v,w)=\langle J_i v,w\rangle\) and \(\vartheta_i=E_i^\flat\) on the sphere. In particular \(E_1(z,w)=(iz,iw)\) for \(u=z+w j\). The ambient \(\sigma_i\) are self-dual and have norm \(\sqrt2\). Their restrictions satisfy \(d\vartheta_i=2\sigma_i|_{TS^3}=2\iota_{E_i}dV_0\), by differentiating \(\iota_x\sigma_i\) in \(\mathbb R^4\). Define
\[
 V_\eta=(*_0\eta)^\sharp=\sum_iG_i E_i,\qquad
 G_i=\eta(E_j,E_k)\quad ((i,j,k)\ {\rm cyclic}),\qquad L=\sup_{S^3}\|dG\|_{\rm op}.
\]
Let \(v_3=2\pi^2\), \(\bar G=\fint_{S^3}G\,dV_0\), \(a=|\bar G|\), and
\[
 h=\frac{1}{v_3}\int_V\Omega\wedge\Omega>0 .
\]
The orientation and the original smooth form fix the sign. Stokes gives \(h=\fint_{S^3}\beta(V_\eta)\,dV_0\) for every boundary primitive \(\beta\). For the same ball the three mean coefficients also have signed volume formulas,
\[
 \bar G_i=\frac{1}{v_3}\int_{S^3}\eta\wedge\vartheta_i
          =\frac{2}{v_3}\int_{D^4}F^*\Omega\wedge\sigma_i .       \tag{1}
\]
Indeed \(d(F^*\Omega\wedge\iota_x\sigma_i)=2F^*\Omega\wedge\sigma_i\). Interior extensions with identical boundary pullback give identical moments. They use the fixed marking and measure all three signed components.

Put \(W=V_\eta-\sum_i\bar G_i E_i\) and \(\delta=\|W\|_\infty\). Integration of \(dG\) along great-circle minimizing segments yields \(\delta\le s=\pi L/2\). For a fixed base point \(u\) the round mean distance to \(v\in S^3\) is \(\pi/2\), by pairing \(v\) and \(-v\). The reference primitive is \(\beta_*=\tfrac12\sum_i\bar G_i\vartheta_i\). Its pairing with \(W\) has mean zero by the choice of \(\bar G\). For the remainder form \(\eta_W=\iota_WdV_0\), the other cross term vanishes as well, because Stokes gives
\[
 \int_{S^3}(\mathcal C\eta_W)\wedge d\beta_*
   =\int_{S^3}d(\mathcal C\eta_W)\wedge\beta_*=0 .
\]
Here \(d\mathcal C\eta_W=\eta_W\), and the previously checked round inverse satisfies \(\|\mathcal C\eta_W\|_\infty\le\|\eta_W\|_\infty=\delta\). The helicity decomposition gives
\[
 \left|h-\tfrac12a^2\right|
 =\left|\fint_{S^3}(\mathcal C\eta_W)(W)\,dV_0\right|\le\delta^2.
 \tag{2}
\]
Consequently the single geometric inequality
\[
  9(\pi L/2)^2\le h                                                 \tag{3}
\]
implies \(a^2\ge 2(h-s^2)\ge16h/9>0\) and \(\delta\le a/4\). The unit positive Hopf field in the direction \(e=\bar G/a\) is now specified by data on this ball. With \(\eta_e=\iota_{\sum e_iE_i}dV_0\),
\[
 \|\eta/a-\eta_e\|_\infty\le\tfrac14,\qquad
 (\mathcal C\eta)(K)\ge\frac{a^2}{16m}\ge\frac{h}{9m}>0 .          \tag{4}
\]
The comparison takes the full oriented two-form in one scale. The equality case in (3) retains a positive margin. If the signed moments (1) are directly available, \(s\le|\bar G|/4\) with \(|\bar G|>0\) already suffices without a separate measurement of \(h\). [Round transfer and Hopf normalization](DLP_HEIGHTS_AND_BOUNDARY_HODGE_20261201.md)

The differential in (3) can be measured before solving a boundary equation. For cyclic \(i,j,k\) set \(U_j=d\phi(E_j)\). With the physical Levi-Civita connection and its pullback to the boundary, one has
\[
 dG_i(Y)=(\nabla_{d\phi Y}\Omega)(U_j,U_k)
     +\Omega(\nabla^\phi_Y U_j,U_k)+\Omega(U_j,\nabla^\phi_Y U_k).
 \tag{5}
\]
This uses tangential first derivatives of the prescribed form and the second jet of the parametrization, including the variation of its frame. Equation (5) is global even when its inputs are computed in multiple physical charts. On a finite cover by geodesic balls of radii \(\rho_j<\pi\), the maximum of \(|G(u_j)-\bar G|+\rho_j\sup_{B(u_j,\rho_j)}\|dG\|_{\rm op}\) over the centers bounds \(\delta\). Each component, its error, and the incident transition maps belong to the same physical trace. The three moments on \(V\) and the variation term require information beyond a single cap energy.

## An interior zero restricts the choice of marking

Use the Euclidean metric of the **parameter ball** to split \(\tau=F^*\Omega=\tau^++\tau^-\). Write \(\tau^+=\sum_i f_i\sigma_i,\ \tau^-=\sum_i g_i\bar\sigma_i\) in constant self-dual and anti-self-dual bases of norm \(\sqrt2\). On the boundary the round field is dual to \(\iota_u(*_4\tau)\). Restriction of the positive basis gives the fields \(E_i\). Contraction of the negative basis with \(u\), including the minus sign from the star, gives another orthonormal triple. Consequently \(G=f+O(u)g\) for an orthogonal matrix \(O(u)\). This uses the outward first normal.

Suppose for a fixed scale \(a>0\) and unit direction \(e\) one has \(\|G-ae\|_\infty\le a/4\), and \(\tau(x_0)=0\) in the interior. On the boundary, \(q=e\cdot f\ge3a/4-\sup_{\partial D}|g|\). Put \(D_e=\|(\Delta_{\rm sc}q)_+\|_{\infty,D}\), with \(\Delta_{\rm sc}=\sum_j\partial_j^2\). The function \(q+D_e(1-|x|^2)/8\) is superharmonic and has boundary values \(q\). Applying the minimum principle at \(x_0\), where \(q(x_0)=0\), gives the necessary inequality
\[
  \frac{3a}{4}\le\sup_{\partial D}|g|+\frac{1-|x_0|^2}{8}D_e .     \tag{6}
\]
In the flat marking \(d\tau=0\) implies \(d^*\tau=2d^*\tau^-\) and \(-\Delta_{\rm sc}\tau=2dd^*\tau^-\). Thus \(\Delta_{\rm sc}q=-\langle dd^*\tau^-,\sum e_i\sigma_i\rangle\). Inequality (6) uses the negative-chirality boundary amplitude and the positive part of this signed second derivative. Combined with (3) it requires the right side to be at least \(\sqrt h\).

When \(\tau^-=0\) throughout the ball, \(f\) is harmonic and \(G=f|_{S^3}\). For every \(e\), \(e\cdot f(x_0)=0\) forces a nonpositive boundary value. There \(|G-ae|^2\ge a^2+|G|^2\). The normalized uniform distance to **every** single positive Hopf field is at least \(1\), strictly greater than \(1\) at each finite scale on a symplectic boundary. This applies in particular to a whole-ball orientation-preserving conformal marking for the physical metric of a self-dual prepared form. Such a chart cannot furnish (3) on a ball containing a zero. Boundary positivity can still be tested by a different reference primitive, by action, or in a different marking. Physical self-duality of \(\Omega\) alone imposes no vanishing of \(\tau^-\) in a general ball chart.

## A lower bound in every marking of a swept-tube ball

There is a measured application on arbitrary one-circle data with the parent's exact prepared tube. Keep its downstairs circle length \(\ell\), positive primitive period \(P_Z\), spanning disk, and the chosen radius \(R=12\ell/(13\pi n)\) satisfying the clearance conditions and \(R^2\le P_Z/(2\ell)\). Use the parent's swept attachment to \(N\le R\) in the original puncture. Choose its rounding sufficiently close to the footprint on \(N=R,\ |z|<R/8\) to keep the whole \(N\le R/2\) sub-tube inside. The resulting smooth ball \(V\) retains the positive-latitude torus \(z=R/4\), with a closed characteristic of action at most \(-573P_Z/416\) in the original outward convention. Its action is independent of the primitive, and an orientation-preserving reparametrization carries the same oriented characteristic and integral. [Original ball, marking and action](SWEPT_TUBE_BALL_20261130.md) · [Independent orbit replay](../reviews/SWEPT_TUBE_BALL_REPLAY_20261130.md)

The inside supplies a positive lower bound on \(h\) despite the adverse orbit. Write \(\rho^2=x_1^2+x_2^2\), \(N^2=\rho^2+z^2\). In the exact tube,
\[
 \Omega^2=2(\rho^2+4z^2)\,dt\wedge dx_1\wedge dx_2\wedge dz .
\]
The degree-two cover has period \(2\ell\) and the invariant density integrates downstairs with period \(\ell\). On the normal ball \(N\le s\) each coordinate square integrates to \(4\pi s^5/15\). Consequently \(\int_{N\le s}\Omega^2=16\pi\ell s^5/5\), and \(s=R/2\) gives \(h\ge\ell R^5/(20\pi)\). [Taubes, (1.1)](https://arxiv.org/pdf/math/9901142#page=2)

If any outward marking \(\phi\) of this same ball satisfied (3), (4) would give strictly positive action on the retained closed orbit. Thus for **every** such marking,
\[
  L_\phi>\frac{2}{3\pi}\sqrt h\ \ge\
        \frac{2}{3\pi}\sqrt{\frac{\ell R^5}{20\pi}} .               \tag{7}
\]
The complete trace in any of these markings also misses the \(1/4\) ball about every single-scale unit positive Hopf reference. This gives a lower bound on angular variation without measuring the unknown trace on the added disk handle. The strict bound belongs to the swept ball with its retained orbit. Changing the geometric boundary so the orbit is absent requires a new test.

## The native datum still required

On a given one-circle prepared input, the parent's ambient isotopy of the circle into a coordinate ball supplies an abstract smooth enclosing ball in the simply connected core. Applying (1)–(5) requires the actual marking relative to the prescribed form. On the native minus specimen the original pole form \(L u_1\) is defined. The reflected pole, signed \(u_1\), both ordered framed belts and the native cap maps are fixed. The current analytical estimates enclose an energy of the trace on the singly restored background at \(s=3/16\). Its trial has vanishing restored-cradle curvature. The first missing native input for B09 is a form-specific enclosure of every zero inside a specified smooth compact ball. This requires a zero exclusion on its exterior back to the given end, or a marked preparation with an identified complete zero locus for the form actually used. A boundary sign estimate would still be needed on the same ball. The handle atlas and pole-side coordinate ball supply no such compact-side identification. [Original pole and native intake](../01_named_spheres_and_variants/notes/LCP_NATIVE_INTAKE_20261129.md) · [Restored-cradle assessment](../01_named_spheres_and_variants/continuation-notes/RESTORED_CRADLE_AND_AUXILIARY_CLEARANCE_20261129.md) · [Same-coefficient cover](../../../master-2/continuation-notes/COUPLED_TRIAL_AND_AK_JOIN_20261129.md) · [Topological ball and exterior recognition, §5](../manuscript/last_circle_and_smooth_recognition.tex)
