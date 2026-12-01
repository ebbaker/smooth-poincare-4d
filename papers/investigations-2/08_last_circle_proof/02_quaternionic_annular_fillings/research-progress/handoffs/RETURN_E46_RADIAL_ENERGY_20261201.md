# QAF-E46 · Radial scattering energy detects trapping on the fixed gate

1 December 2026, New York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed analytical packet E46 under B20, base `d3fa7e63d60a`. The [R15 request](REQUEST_R15_E45_E46_20261201.md), blob `ae83a648a382`, designates `gpt-6.2-sol`/ultra. Actual serving variant and effort are unavailable. Inputs are the [R14 freeze](REQUEST_R14_E42_E43_20261201.md), blob `01ea3107b958`, the [E38 native construction](RETURN_E38_MATCHED_COMPLEMENT_20261201.md), blob `472a0bb38806`, and the [E39 replay and separate adverse member](RETURN_E39_MATCHED_REPLAY_20261201.md), blob `2b947eed319f`. The proof is analytic. The value of the energy for the unmeasured frozen member remains undetermined.

At \(I_0=s^2/2\), the improper integral of \(|(D_w\psi_I)^{-1}\partial_I\psi_I|^2\) over the finite-flight entrance labels is finite exactly when the gate admits complete boundary-relative traversal. A single forward-nonexiting entrance label forces divergence. Full traversal from every entrance label covers the entire gate, including its side, and excludes invariant islands missed by entering trajectories.

## Radial variation and the flight roof

On the actual E38 exterior \(A'\) use the fixed physical prism with \(Q=[-T,T]\times\overline B_L\), transverse coordinate \(W=x+iy\), and \(I=r^2/2\). Write \(\omega=dx\wedge dy\), \(\nu=dt\wedge\omega\), and \(\eta=(x\,dy-y\,dx)/2\). On a sufficiently small closed \(I\)-interval about \(I_0\), compactness of the side and both faces gives common open collars with the literal primitive \(I\,dt+\eta\). For \(F=dA'=dI\wedge p_I+b_I\), define \(X_I\) by \(\iota_{X_I}\nu=b_I\). Closedness gives \(d_Qb_I=0\) and \(\mathcal L_{X_I}\nu=0\). The sign follows from the positive physical orientation \(dI\wedge\nu\) and the identity
\[
 \tfrac12 F\wedge F=dI\wedge p_I\wedge b_I
 =\kappa_I\,dI\wedge\nu,\qquad \kappa_I=p_I(X_I)>0.
\]
Here \(p_I\wedge\iota_{X_I}\nu=p_I(X_I)\nu\). The smooth positive \(\kappa_I\) has a positive minimum on the compact prism. On the common collars \(X_I=\partial_t\) and \(\kappa_I=1\). Extend \(X_I\) by \(\partial_t\) outside the box, using the standard germs, and denote its flow by \(\phi_I^v\). The side cylinder is invariant by uniqueness and forward departure can occur only at \(t=T\). The continued orbit then remains above \(T\). The backwards statements exchange the faces.

Put \(i_-(w)=(-T,w)\). For a finite exit time \(\tau_I(w)\), transversality on the literal exit face makes \(\tau_I\) and \(\psi_I(w)=\operatorname{pr}_W\phi_I^{\tau_I(w)}i_-(w)\) smooth in \(I,w\) locally. The exit is one-to-one by uniqueness and has a smooth inverse given by the backward hit. Pull \(F\) back by \(\Pi(I,v,w)=(I,\phi_I^v i_-(w))\). Its restriction at constant \(I\) is exactly \(\omega\) because \(\iota_{X_I}b_I=0\), \(\mathcal L_{X_I}b_I=0\) and \(i_-^*b_I=\omega\). Thus
\[
 \Pi^*F=\omega+dI\wedge\big[(\kappa_I\circ\phi_I^v i_-)\,dv+\beta_I(v,w)\big].
\]
The \(dv\) coefficient follows by evaluating on \((\partial_I,\partial_v)\), since the \(b_I\) term pairs with \(X_I\) to zero. Closedness gives \(\partial_v\beta_I=d_w(\kappa_I\circ\phi_I^v i_-)\) and the literal entrance gives \(\beta_I(0,w)=0\). Therefore \(\beta_I=d_w U_{I,v}\) at fixed \(v\), with \(U_{I,v}(w)=\int_0^v\kappa_I(\phi_I^u i_-(w))\,du\).

Evaluate on the graph \(v=\tau_I(w)\) and set \(U_I(w)=U_{I,\tau_I(w)}(w)\). The graph adds the terminal term \((\kappa_I\circ\phi_I^{\tau_I} i_-)\,d_w\tau_I\) to the fixed-time derivative. Any \(\partial_I\tau_I\,dI\) term wedges to zero. The composite endpoint map is \((I,w)\mapsto(I,T,\psi_I(w))\), where the literal curvature is \(dI\wedge dt+\omega\). Comparing its pullback with the graph formula gives
\[
 \psi_I^*\omega=\omega,\qquad
 d_w U_I=\omega(\partial_I\psi_I,D_w\psi_I\,\cdot)
 =\iota_{(D_w\psi_I)^{-1}\partial_I\psi_I}\omega.
\]
In the marked Euclidean transverse coordinates the norm of the last one-form equals the norm of the vector in the requested test. On the straight side family \(U_I=2T\) and the vector vanishes.

## First moment and uniform growth near exceptional labels

Evaluate all quantities in the rest of the proof at \(I_0\) unless indicated. Let \(\mathcal D=\{w:\tau(w)<\infty\}\) and \(E=\overline B_L\setminus\mathcal D\). The entrance flow is injective for \(0<v<\tau(w)\), including finite elapsed times from forward-nonexiting labels. Its volume pullback is \(dv\wedge\omega\) because the initial normal speed is one and \(X\) preserves \(\nu\). The time-truncated tube has volume \(\int_{\overline B_L}\min(H,\tau)\,\omega\le 2T\pi L^2\) for each \(H>0\). Thus \(E\) is null and the finite-flight domain has full measure. The side and the open finite-flight domain put \(E\) in a compact subset of the disk interior. Reversal gives full area on the finite-arrival exit domain. The flow tubes of either exceptional label set have zero volume by a countable union of finite-time tubes with the same absolute volume Jacobian.

Let \(K=\{z\in Q:\phi^v(z)\in Q\text{ for all }v\in\mathbb R\}\). It is compact, invariant and strictly inside the box by the standard germs. Up to measure-zero faces, side and one-sided exceptional flow tubes, the region outside \(K\) is swept by the through trajectories. Changing variables gives the first moment and its bounds
\[
 \int_{\mathcal D}U\,\omega+\int_K\kappa\,\nu
 =\int_Q\kappa\,\nu,\qquad
 m\int_{\mathcal D}\tau\,\omega\le\int_{\mathcal D}U\,\omega
 \le (\max_Q\kappa)\,2T\pi L^2,
 \qquad m=\min_Q\kappa>0.
\]
The right side of the equality is the physical half-square density integrated in \(Q\) at the fixed cut. The term from \(K\) has positive sign in this equality.

Suppose \(E\ne\varnothing\). Choose \(\epsilon>0\) with the upper slab \(T-\epsilon\le t\le T\) standard on all of \(\overline B_L\). A nonexiting trajectory stays below \(T-\epsilon\) for every forward time, since any encounter with that slab gives a finite exit. Choose \(C>0\) bounding the global Euclidean Lipschitz constant of the extended \(X\). For \(w\in\mathcal D\), choose \(w_*\in E\) at minimum distance from \(w\). At the elapsed time \(\tau(w)\), the longitudinal coordinates of their trajectories differ by at least \(\epsilon\). Grönwall from entry gives
\[
 \epsilon\le e^{C\tau(w)}\operatorname{dist}(w,E),\qquad
 U(w)\ge \frac{m}{C}\log\frac{\epsilon}{\operatorname{dist}(w,E)}.
\]
The estimate uses the physical characteristic time and gives uniform divergence of \(U\) toward \(E\).

## Quadratic divergence on the transverse disk

For \(M>0\), define \(u_M=\min(U,M)\) on \(\mathcal D\) and \(u_M=M\) on \(E\). The uniform estimate makes \(u_M\) constant on an open neighborhood of \(E\). It is locally Lipschitz everywhere on the disk, including the side, and on the compact disk it lies in \(W^{1,\infty}\). Almost everywhere on \(\mathcal D\) its gradient has norm at most \(|d_wU|\), and its gradient vanishes near \(E\).

Choose \(w_0\in E\). Extend \(U\) by \(+\infty\) on this null set for the purpose of the first moment. By polar integration around \(w_0\), some \(R>0\) with \(\overline B_R(w_0)\subset B_L\) has finite circular mean \(A_R=\overline U(R)\). Then \(\overline u_M(R)\le A_R\) for all \(M\). On the circle about \(w_0\) at radius \(r<\min(R,\epsilon)\), the distance to \(E\) is at most \(r\). For \(M\ge (m/C)\log(\epsilon/r)\), every point of that circle, including points in \(E\), satisfies
\[
 u_M\ge \frac mC\log(\epsilon/r).
\]
For a Lipschitz \(u\), differentiation of the circular mean and Cauchy–Schwarz in polar coordinates yield
\[
 \int_{B_R(w_0)\setminus B_r(w_0)}|\nabla u|^2\,dx\,dy
 \ge 2\pi\int_r^R\rho\,|\overline u'(\rho)|^2\,d\rho
 \ge \frac{2\pi[\overline u(r)-\overline u(R)]^2}{\log(R/r)}.
\]
The last denominator is \(\int_r^R d\rho/\rho\), from the two-dimensional area factor. Apply this to \(u_M\) with \(M\) chosen for each \(r\). It gives the following lower bound for the full improper energy, viewed as the nonnegative integral on \(\mathcal D\):
\[
 \int_{\mathcal D}|d_wU|^2\,\omega
 \ge \frac{2\pi\big[(m/C)\log(\epsilon/r)-A_R\big]_+^2}{\log(R/r)}
 \longrightarrow+\infty\qquad (r\downarrow0).
\]
This proves the divergence even when \(E\) consists of one label.

## Uniform traversal, coverage and scope

If \(E\) is empty, the smooth finite time \(\tau(w)\) is bounded on the compact disk. Boundedness of the finite times would also force \(E\) empty. In fact for \(H>\sup_{\mathcal D}\tau\), each finite label satisfies \(t(\phi^H i_-(w))=T+H-\tau(w)\), giving a strictly positive exit margin at every limit of finite labels. The domain \(\mathcal D\) is dense by full measure and openness of the disk interior, with a standard side collar. Thus the same finite horizon certifies every label. After all entries exit, their swept region in \(Q\) is compact, by the compact domain \(0\le v\le\tau(w)\). It is also relatively open by persistence of the two transverse face hits, including at the faces. Near the side and corners the flow is the literal product. Connectedness now gives coverage of \(Q\). Coverage excludes invariant islands. Flow injectivity and the volume Jacobian give the smooth inverse on the swept region. Thus every point lies on a through trajectory and receives smooth relative flow coordinates. Conversely such traversal gives a smooth roof on the compact disk, with finite energy. [E43 finite clock and coverage](RETURN_E43_CLOCK_AND_EXIT_20261201.md)

If a finite horizon \(H\) with a positive margin is measured for the actual \(A'\), it persists for nearby physical \(I\) by continuity on the disk. One may then use \(\psi_I=\operatorname{pr}_W\phi_I^H i_-\) near \(I_0\). If \(C>0\) bounds \(\|DX_{I_0}\|\) and \(B\) bounds \(\|\partial_I X_{I_0}\|\) for the extended field, the variational equations give \(\|D_w\psi_{I_0}\|\le e^{CH}\) and \(\|\partial_I\psi_{I_0}\|\le B(e^{CH}-1)/C\). Area preservation makes the inverse differential have the same Euclidean operator norm as the differential, since its two singular values have product one. Hence the energy is at most \(\pi L^2e^{2CH}B^2[(e^{CH}-1)/C]^2\) under this measured hypothesis. For the frozen \(A'\) the supplied data give the finite box volume, the literal face and side values, the first-moment identity, and existence of the compact coefficient bounds. The unmeasured free seed and inverse transport give no certified horizon or energy bound. [E42 transported coefficients and residence](RETURN_E42_NATIVE_PASSAGE_20261201.md)

E39's separate smooth positive exact native member \(A''\) has a second protected periodic core wholly within this gate, with action \(-2\pi s^2\). Its orbit lies in \(K\), so the coverage implication forces a nonempty exceptional entrance set and hence infinite radial energy for that member. It shares the prescribed thick complement, exact signed cut flux, end, caps and original adverse tube. The example rules out deducing finiteness from smooth native curvature or those matched data alone. The original tube lies outside \(Q\) and is also present on the comparator. The criterion has gate scope and leaves the energy and traversal of the frozen \(A'\) undecided. [E39 nested native control](RETURN_E39_MATCHED_REPLAY_20261201.md#second-periodic-germ-inside-the-small-gate)
