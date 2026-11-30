# B40-E1 · Late-gap action budget and signed winding

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The bounded execution request recommends GPT-6.2 Sol/ultra. Actual serving settings are unavailable to this reviewer. Working base `55f7b9737ede`. The request and B39 note have SHA-256 prefixes `e09f89e32e39` and `1bc56b2451aa`. This analytic replay concerns both fixed physical input charts and their one cleared slab of length \(\ell/4\). [B40 request](../research-progress/handoffs/REQUEST_LATE_GAP_COST_20261130.md) · [B39 input](../notes/JOINT_ANGULAR_STEP_20261130.md)

Every angle-matched continuation with a nonnegative winding increment stays below zero in the certified strip. The estimates also cover increments \(-n\le j<0\). For arbitrarily negative increments, a smooth outward graph inside the original collar makes both selected B39 closed actions positive. The width controls the integral of the displacement. The winding term depends on its height derivative.

## Complete return and primitive

Keep the oriented smooth Riemannian puncture, signed compact-frame coefficient in \(\Lambda_p^-\), the exact self-dual form \(\Omega=d\alpha\), the fixed end, cap and line, and the entire zero circle and spanning disk inside the parametrized ball. Use the prepared exact flat tube with \(f=\rho^2/2-z_{\rm ax}^2\), \(h=z_{\rm ax}\rho^2\), \(P=\int_Z\alpha>0\), and deck action \((t,\phi,h)\mapsto(t+\ell,-\phi,-h)\). In the positive late slab, \(b=e-t\) increases outward along characteristics and the compact side lies toward smaller \(f\). The old round face is \(F_L(h)=L^2(1-3v^2)/2\) at \(h=L^3v(1-v^2)\), \(0<v<1/\sqrt3\). The inherited positive all-azimuth product admits a signed vertical collar of half-width \(c\) contained in \(N<2R\). The negative deck copy misses the positive upstream passages. [Taubes, flat model (1.1)–(1.3), p. 222](https://arxiv.org/pdf/math/9901142#page=2) · [Cleared annulus](../reviews/JOINT_CORRIDOR_GEOMETRY_REPLAY_20261130.md) · [B39 collar](../notes/JOINT_ANGULAR_STEP_20261130.md#where-the-two-passages-meet)

Use a smooth supported total displacement \(G(b,h)\) from the round face, inside that signed collar. Put \(S(h)=\int_{b_a}^{b_e}G(b,h)\,db\). The restriction of the ambient primitive on \(f=F_L+G\) is \(\alpha=(F_L+G-P/\ell)\,db-h\,d\phi\). The outward graph equations give \(\dot h=0\), \(\dot\phi=F_L'+G_h\), with dots in \(b\). At a fixed incoming point of height \(h\) the added lifted angle is \(S'(h)\), and the exact change of the slab integral is
\[
  \int_{b_a}^{b_e}(G-hG_h)\,db=S(h)-hS'(h).
\]
The remaining round suffix starts at the shifted azimuth and keeps its old action at that height. With \(C_S(X,Q)=(X,Q+S'(h_*+L^3X))\) and \(\beta=-(h_*+L^3X)dQ\) on the ending section, \(C_S^*\beta-\beta=d(S-hS')\). Thus the angular shear and the action correction use the same primitive. [Original primitive and clock](../notes/JOINT_ANGULAR_STEP_20261130.md#lift-primitive-and-the-physical-clock)

Let \(K_i\) be the inherited material kick at \(\tau=5/4\), and \(R_i=(X_i,Q_i)=TS_{d_i}T\) the old control with \(d_1=\sigma\), \(d_2=0\). For any covered actual launch \(z\) reaching the late guard, the complete return and raw integral are
\[
 \widehat R_i(z)=C_SR_iK_i(z),\qquad
 \widehat{\mathcal A}_i(z)=\mathcal A_i(K_i z)+I_i^{\rm kick}(z)+S(h)-hS'(h),
 \qquad h=h_*+L^3X_i(K_i z).
\]
The upstream action \(\mathcal A_i\) includes the phase-1 \(-h_*\sigma\) once, and the phase-2 retrace cancels. Here \(I_i^{\rm kick}=\int_0^\tau(\beta(X_{H_i})+H_i)(\Phi_{H_i}^v z)\,dv\), which reduces to \(\tau\bar H_i(q)\) on the inherited height plateau. The physical passage supplying \(R_1\) uses the shifted rounded exit and its own second inlet. The one supplying \(R_2\) uses the mate's distinct retraced exit and its own second inlet. Both late heights are the true post-second-pulse heights. [Upstream endpoints and action](../notes/INWARD_CUTOFF_20261130.md#both-physical-exits-and-the-primitive-at-the-changed-endpoint)

## Comparison in the original twist strip

Fix \(q=q_i+\epsilon s\), \(1\le s\le3\). Denote the post-kick incoming height label by \(u\). Use a connected fixed-\(q\) segment in the B39 certified strip with the original twist \(Q_{i,u}<0\), \(|Q_i-q|<\pi\), both true rounded passages, the material height plateau for each reconstructed launch \((u-\tau k_i(q),q)\), and all old late heights in \(I\). Write \(u_i(\xi;q)\) for the old inverse \(Q_i(u_i(\xi;q),q)=q-\xi\) on that segment and \(H_i^{\rm out}(\xi;q)=h_*+L^3X_i(u_i(\xi;q),q)\). In particular \(u_i(0;q)=v_i(q)\). At an admissible matched point write \(a=q-Q_i(u,q)\) and \(H=H_i^{\rm out}(a;q)\). Its lift condition and physical angular increment over two visits are
\[
 S'(H)=a+2\pi j,\qquad j\in\mathbb Z,\qquad \Delta\phi=-2\pi n+2\pi j.
\]
The integer \(j\) is measured in the old unshifted two-visit section coordinate. A nonnegative added angular shift implies \(j\ge0\) because \(|a|<\pi\). A nonnegative graph displacement permits either winding sign. [Original section lift](../notes/SECTION_DISK_AND_FINITE_RETURN_20261130.md#the-section-and-its-lift) · [Certified twist and passages](../notes/JOINT_ANGULAR_STEP_20261130.md#both-angular-sheets-and-their-endpoint-signs)

On the fixed old control, first variation gives \(d\mathcal A_i=R_i^*\beta-\beta\). The interior variation vanishes because its path tangent is characteristic. At fixed \(q\), \(\partial_u\mathcal A_i=-H_i^{\rm out}(a;q)Q_{i,u}\). Along the old inverse parameter this gives \(d\mathcal A_i(u_i(\xi;q),q)/d\xi=H_i^{\rm out}(\xi;q)\). The plateau term depends only on \(q\). Hence the raw comparison with the pre-B39 equal-angle value at that \(q\) is exactly
\[
 \widehat V_i(q)-V_{i,0}(q)
 = S(H)-2\pi jH+\int_0^a (H_i^{\rm out}(\xi;q)-H)\,d\xi .                 \tag{1}
\]
This requires the segment to the old matched height and uses the old inverse. It applies at matched points of a folded new angular relation whenever the old segment qualifies. A genuine periodic orbit also satisfies height closure.

For the B39 endpoint write \(S_\delta(h)=\delta\chi(h)(h-h_c)\). Throughout \(I\), \(S_\delta=\delta(h-h_c)>0\) and \(S_\delta'=\delta\). Comparing with the B39 equal-angle value at the same \(q\) gives
\[
 \widehat V_i(q)-V_{i,\delta}(q)
 =S(H)-S_\delta(H)-2\pi jH+\int_\delta^a(H_i^{\rm out}(\xi;q)-H)\,d\xi .  \tag{2}
\]
For a smooth matched branch at fixed \(q\) throughout the straight graph interpolation, \(S_\lambda=(1-\lambda)S_\delta+\lambda S\), there is a sharper formula. The winding remains zero along such a branch issuing from the B39 sheet. Differentiating \(Q_i+S_\lambda'(H_\lambda)=q\) and combining with \(\partial_u\mathcal A_i=-H_\lambda Q_{i,u}\) cancels all derivatives from the change of launch and from \(-H_\lambda S_\lambda'\). Thus
\[
 \frac{d}{d\lambda}V_{i,\lambda}(q)=(S-S_\delta)(H_\lambda).
\]
Integration bounds the raw gain by \(\max_{h\in I}(S-S_\delta)(h)\) on such a branch. The straight interpolation stays inside the collar by convexity of the vertical fibers. Smooth matched continuation is an additional hypothesis.

## Exact-tube and collar bounds

Let \(B=\ell/4\), \(W_I=\max I-\min I\), and \(h_{\max}=2L^3/(3\sqrt3)\). Every \(H_i^{\rm out}\) in the old strip is in \(I\subset(0,h_{\max})\). The absolute size of the integral remainder in (1) is at most \(|a|W_I\), and in (2) it is at most \(|a-\delta|W_I\). These bounds require no height monotonicity.

In the actual collar \(S(H)< Bc\le P/8\) for the B39 choice \(c\le R^2\). A separate estimate uses only \(N<2R\), \(F_L>0\) and \(f=N^2/2-3z_{\rm ax}^2/2<2R^2\). It yields \(S(H)<B(2R^2-F_L(H))\le P/4\). The pointwise exact radial wall gives the sharper tube estimate \(S(H)<B(F_{2R}(H)-F_L(H))\), where \(F_{2R}(h)=2R^2-3z_2(h)^2/2\) and \(z_2(h)\in(0,2R/\sqrt3)\) solves \(z_2(4R^2-z_2^2)=h\). For fixed positive \(h\), \(f=h/(2z_{\rm ax})-z_{\rm ax}^2\) decreases strictly in \(z_{\rm ax}\), so \(F_{2R}\) is the outward wall. The exact radial estimate controls size for graphs known to exist. Geometric admissibility on the actual embedding uses the cleared collar. [Exact tube, radius and period](../notes/SWEPT_TUBE_BALL_20261130.md) · [Capped collar and slab](../notes/JOINT_ANGULAR_STEP_20261130.md#where-the-two-passages-meet)

The scale relations \(R=12\ell/(13\pi n)\), \(P\ge2\ell R^2\), \(L\le9R/8\) give \(\pi h_{\max}/P\le\kappa/n\), \(\kappa=729/(1664\sqrt3)<33/128<1/3\). With \(j\ge0\) drop the nonpositive term \(-2\pi jH\). The pre-B39 gain is then below \(P(1/8+1/(3n))\) using the capped collar, or \(P(1/4+1/(3n))\) using the exact tube alone. The corresponding direct bounds relative to B39 add at most \(\delta h_{\max}<P/(1024n)\), since \(\delta<1/128\). The smooth homotopy gain bound is at most \(P/8\) in the capped collar. These estimates are smaller than each measured deficit. [Old and new deficits and radius scales](../notes/JOINT_ANGULAR_STEP_20261130.md#attained-actions-against-the-two-deficits)

For \(j<0\) the winding term is positive. The pre-B39 bound becomes \(P[1/4+(2|j|+1)\kappa/n]\) from the exact tube, or the same expression with \(1/8\) from the capped collar. The bounds relative to B39 again add at most \(P/(1024n)\). In particular, \(-n\le j<0\) gives gains below \(524P/512\) and \(1049P/1024\), respectively, even using the wider tube estimate. The measured minimum deficits exceed \(533P/512,535P/512\) before B39 and \(1065P/1024,1069P/1024\) at B39. The bounds compare attained minima if the new matched intervals cover the old minimizing labels and the new minima close. For pointwise sign it suffices that the old entire sheets have deficits exceeding \(533P/512,534P/512\) before B39, by the absolute raw budget about \(A_i\), and \(1065P/1024,1067P/1024\) at B39 by the uniform B39 gain estimate. Thus every qualifying new matched point with \(j\ge-n\) has negative raw integral. A closed orbit at such a point gives a negative invariant probability using its own elapsed time. [Saddle bounds](../notes/PAIRED_FOLDS_20261130.md#inside-sections-and-the-two-measured-returns) · [Whole pre-step action budget](../notes/INWARD_CUTOFF_20261130.md#the-complete-sheet-and-its-endpoint-measurements)

## Realized opposite winding on both B39 orbits

Choose one attained B39 minimum from each chart and call its positive post-pulse height \(H_a\). For distinct heights take disjoint open height neighborhoods in \(\operatorname{int}I\). For equal heights take one common neighborhood. Fix any positive integer \(m\) and a smooth nonnegative time bump \(w\) supported in the slab interior with \(\int w\,db=1\). Use a smooth cutoff \(0\le\chi_0\le1\), supported in \((-1,1)\), equal to one near zero. For each distinct selected height take
\[
 A_a(h)=2\pi m\,\eta_a\,\chi_0(x)(2-x),\qquad x=(h-H_a)/\eta_a,
 \qquad G=G_{\rm B39}+w(b)\sum_a A_a(h).
\]
Here \(A_a\ge0\), \(\|A_a\|_\infty\le6\pi m\eta_a\), \(A_a(H_a)=4\pi m\eta_a\), and \(A_a'(H_a)=-2\pi m\). Choose each \(\eta_a>0\) small enough to support its bump in the chosen interval and to make \(\|w\sum A_a\|_\infty<c/4\). Since \(\|G_{\rm B39}\|_\infty<c/4\), the total displacement is less than \(c/2\) and is realized by the original vertical cutoff isotopy with cutoff one up to \(c/2\). This constructs an outward addition preserving the inside and deck copy on the same slab. [B39 vertical isotopy](../notes/JOINT_ANGULAR_STEP_20261130.md#one-outward-angular-change)

At each selected launch the late height stays \(H_a\) and the angular exit changes by \(-2\pi m\). Thus the physical return has the same height and azimuth, with \(j=-m\) and \(a=\delta\) in (2). On the linear bump core the return even agrees locally modulo \(2\pi\) with the B39 return, so its regular angular projection near the selected launch survives. The two original positive entrance heights exclude a one-visit deck identification, and strict decrease of \(t\) gives the first period over two visits. The new period equals the B39 period at that launch plus the slab integral of \(J_{F_L+G}-J_{F_L+G_{\rm B39}}\) at \(H_a\), with each graph density evaluated at its own physical points. The round suffix has the same clock after the angular exit shift. Each fixed smooth graph is compact on that itinerary away from the zero circle and the axis, so the physical period is positive and finite. The action increases by \(2\pi mH_a+4\pi m\eta_a\) on each actual orbit. Taking \(m\) larger than both ratios \(-m_i(\delta)/(2\pi H_a)\) for the respective selected orbits and then choosing the small widths yields positive closed actions on both orbits in a single graph. The calculation decides the width claim for all windings and leaves the sign of the least invariant mean on this changed whole boundary open. [B39 deficits](../notes/JOINT_ANGULAR_STEP_20261130.md#attained-actions-against-the-two-deficits) · [B39 clock](../notes/JOINT_ANGULAR_STEP_20261130.md#lift-primitive-and-the-physical-clock)
