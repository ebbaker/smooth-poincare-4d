# A trial loop and a signed return estimate on a known enclosing ball

30 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. The selected lead's thread records `gpt-6.2-astra`, effort `ultra`. Input revision `4ff25d1426b5`. Scope is a geometric sufficient condition, a symbolic certificate on a pair of actual translated Gerig spheres, and an obstruction to deducing the condition from positive recurrence alone. [Issued packets](../research-progress/handoffs/REQUEST_ACTION_STEPS_20261130.md) · [Orbit calculation](ACTION_ORBIT_STEPS_20261130.md) · [Independent certificate check](../reviews/ACTION_STEPS_REPLAY_20261130.md) · [Collar and recurrence check](../reviews/ACTION_COLLAR_VARIATION_20261130.md)

**Finding.** The outward translated ball has a positive lower bound for every invariant mean, yet one trajectory takes two consecutive negative steps in the original radial primitive. This rules out repayment by the first return to the whole set of negative starts in this test. The sufficient geometric estimate below allows repayment across several steps.

## Estimate to try on the original puncture

Let \(M\) be a smooth closed oriented homotopy four-sphere. Fix a prepared Riemannian pole witness on \(X=M\setminus\{p\}\), with its conformal class, nonzero signed inverted-frame coefficient, exact standard end, cap germ and attaching collar. The smooth exact form \(\Omega=d\alpha\) is positive symplectic off its complete compact zero locus. In the one-circle case an ambient isotopy supported in the cap-free core puts the circle in a coordinate ball. Pull that ball parametrization back by the isotopy, leaving the original form in place. This gives \(V\cong D^4\) with the full zero locus in its interior. A disjoint finite smooth link admits the same equal-time general-position argument. With other zeros one must independently verify containment. On \(H=\partial V\), take the compact side's outward orientation, a fixed positive smooth volume \(\nu\), and \(\iota_K\nu=d\alpha|_H\). All return times below belong to this field. [Ball construction](E04_FRAMED_DISK_20261129.md) · [Exterior rigidity and the finite-cover theorem](../manuscript/last_circle_and_smooth_recognition.tex)

Try a smooth embedded trial curve in \(H\) with an oriented tubular chart \((\theta,y)\in (\mathbb R/2\pi\mathbb Z)\times D^2_{3r}\), centered at \(y=0\). Write the covector of the primitive there as \(j(\theta)d\theta+b_i(\theta)dy_i\). Use its measured circulation \(2\pi\ell=\int j\,d\theta\). With a smooth cutoff equal to one on \(|y|\le r\) and zero on \(|y|\ge2r\), define a single function on all of \(H\),
\[
 f=\chi_r(y)\left(\int_0^\theta(\ell-j(t))\,dt-b_i(\theta)y_i\right),\qquad
 \widehat\alpha=\alpha|_H+df,\qquad S=\widehat\alpha(K).
\]
Periodicity and the cutoff give smooth overlaps. On the central curve \(\widehat\alpha=\ell\,d\theta\) as a full covector. Write \((\omega,v)=(K^\theta,K^y)|_{y=0}\). The physical transverse velocity \(v\) measures failure of this curve to be a characteristic. Define \(B=\sup\|D_y K^\theta\|\), \(J=\sup\|D_y\widehat\alpha_y\|\) on the curve, in these coordinates. Since \(\iota_Kd\widehat\alpha=0\), Cartan gives \(dS=\mathcal L_K\widehat\alpha\). In its normal components the angular derivative of \(\widehat\alpha_y(\theta,0)=0\) vanishes. Thus
\[
 S(\theta,0)=\ell\omega,\qquad
 |D_yS(\theta,0)|\le D:=|\ell|B+J\sup|v|.
\]
Suppose \(\ell>0\), \(\omega\ge\omega_0>0\), the normal Hessian of \(S\) is at least \(mI\) on \(|y|\le r\), and \(S\ge e\) on the **whole** complement of the open inner tube, including the cutoff band. Taylor's inequality along each normal radius gives
\[
 S\ge q:=\min\{e,\ \ell\omega_0-D^2/(2m)\},\qquad m>0. \tag{1}
\]
All quantities here use finite derivatives of the boundary data and the trial curve. The loop may be approximate and no return map enters the proof. The Hessian is a coordinate inequality in the specified chart. Its normalization and that of \(v\) must be carried along together.

For \(q>0\), every actual segment of duration \(t\) earns raw action
\[
 A_t(x)\ge qt+f(x)-f(\Phi_t x). \tag{2}
\]
An adverse segment must increase \(f\). A return to a set of \(f\)-oscillation at most \(w\) has positive action as soon as its return-time lower bound \(t_0\) satisfies \(qt_0>w\). Every itinerary, including one that misses that set forever, gains raw action after any time greater than \(\operatorname{osc}f/q\). Formula (2) bounds loss once for the endpoints of a whole walk. The test concerns signed action at return and allows losses during the trip. A first return to the union of several adverse gates can end at a different potential level and needs its own oscillation or transition bound.

## What can actually be constructed on arbitrary prepared data

There is a source of candidate loops on the ball just constructed. The physical flow preserves \(\nu\) because \(d\iota_K\nu=0\), and
\[
 \int_H\alpha(K)\,\nu=\int_V\Omega\wedge\Omega>0 .
\]
For normalized volume almost every point is recurrent and has a limiting forward mean for the bounded smooth observable \(g=\alpha(K)\). The integral of this limit equals that of \(g\) by dominated convergence and invariance. Choose a recurrent point of positive mean. Birkhoff's time-probability theorem for invariant finite volume applies to \(g\) by uniform simple-function approximation. [Birkhoff, pp. 659–660](https://users.math.uoc.gr/~frantzikinakis/Ergodic2013/Birkhoff.pdf#page=4)

If the trajectory is periodic, take its simple orbit. Otherwise choose a smooth flow box \((u,y)\) about the point with \(K=\partial_u\), and disks of radii \(r_j\downarrow0\) about it on \(u=0\). Recurrence and transversality give first positive returning crossings \(T_j\) after the initial box passage. They tend to infinity by nonperiodicity, compactness of bounded time intervals and the positive time to exit the box. Fix an incoming interval \([-L,0]\) strictly inside the box. On the final passage replace \((u,y_j)\) by \((u,(1-\xi(u))y_j)\), with \(\xi=0\) near \(-L\) and \(\xi=1\) near 0. The replacement stays in the disk and joins smoothly at both ends. Any earlier intersection there would continue by the original flow to that disk before its first return, apart from the prescribed endpoints. The loop is embedded. In the original metric and the same physical time its speed defect is at most \(C r_j/L\) and its circulation differs from the raw segment's by \(O(r_j)\) for fixed \(L\), by smoothness in this one box. Thus it has positive circulation per traversal time for large \(j\). No alteration of the characteristic field or the four-dimensional witness is involved. [Independent closing argument](../reviews/ACTION_COLLAR_VARIATION_20261130.md)

This realizes a loop with positive circulation and arbitrarily small physical speed defect on **every** such ball. It gives no lower bound on the radius of an embedded tube about the long curve, the Hessian in that tube, or the action on the rest of the boundary. Passing to angular coordinates can itself worsen the constants. The negative member below has these same recurrent-loop conclusions and a genuine negative invariant probability. It disproves the inference from the loop conclusions alone to positivity of this boundary.

## One physical model and two nearby embedded spheres

Use the Gerig–Taubes form on complex-oriented \(\mathbb C^2\), \(p=\infty\), with its original completed end and the cap cut in that end. In the positive compact chart of E01 the residue is \(dy_1\wedge dy_2-dy_3\wedge dy_4\), of norm \(\sqrt2\) in \(\Lambda^-_p\). Keep the physical zero circle \(w=0, |z|^2=\epsilon\). E01 distinguishes the exact birth control from an additional exact-tube preparation of the normal jet. Our calculation uses the original matched control. [Gerig, Example 1.7](https://arxiv.org/pdf/1905.10938v3#page=3) · [Taubes, §2, (2.2), (2.5)–(2.7), (2.16)](https://doi.org/10.4310/MRL.2006.V13.N4.A6) · [E01 marking](E01_MARKED_SCALE_20261129.md)

For definiteness choose \(\epsilon=2^{-60}, R_G=2^{50}, T=2^{80},\kappa=T^{-1}\), hence \(\lambda=R_G/\sqrt\epsilon=2^{80}\). Put \(p_0(t)=\exp[-1/(t(1-t))]\) on \(0<t<1\), zero outside. Use the normalized integral of \(p_0\) from 0 to \(x-1\) for the monotone first-shell cutoff \(\beta(x)\), extended by its plateaus. With \(I=\int_0^1p_0\), \(I\ge e^{-16/3}/2\) from the middle half interval, so \(\|\beta'\|_\infty\le 2e^{4/3}<8\). A reusable derivative bound is
\[
 \|\beta^{(n+1)}\|_\infty\le 2e^{16/3}\sum_{j=0}^n {n\choose j} H_j H_{n-j},
 \qquad H_0=1,\quad H_j=j!(9j/e)^j .
\]
Indeed \(p_0=e^{-1/t}e^{-1/(1-t)}\), and on the complex circle of radius \(t/2\) about \(t>0\), \(\Re(1/z)\ge 2/(9t)\). Apply Cauchy's bound and maximize \(t^{-j}e^{-2/(9t)}\). The radial matching \(b(Q)=\beta(Q/2)/\epsilon\) has the additional derivative factors \(2^{-j}/\epsilon\).

Here \(R_G\sqrt\epsilon=2^{20}\), \(T/(R_G\sqrt\epsilon)=2^{60}\). In the first shell \((R_G-2\sqrt\epsilon)^2>4\|\beta'\|_\infty\) verifies positivity by the wedge calculation of E22. For clarity the farther cutoff choices in Taubes's completion can be checked by homogeneous degree. Write the physical core polynomial as \(-\epsilon\sigma+\omega_1+\omega_2\) with linear and quadratic coefficient pieces. Write \(s_0=\sqrt{2\epsilon}\). On \([4s_0,8s_0]\) use the radial primitive \(\iota_E\omega_2/4\) in the cutoff of the quadratic piece. Its two-form operator norm is at most \(2r_{amb}^2\) before cutoff, and \(|d\beta_{4s_0}|\le 16r_{amb}/(4s_0)^2\), so the residual two-form has norm at most \(34(8s_0)^2<1/4\). The remaining self-dual part before multiplication by \(\kappa\) has least singular value at least \(1-\epsilon\). On \([8s_0,16s_0]\) raise the constant coefficient \(\kappa(1-\epsilon)\) to one using the monotone radial primitive cutoff. Its radial derivative adds a nonnegative pure-plane contribution to the half-square, and the linear mixed part has type \((2,0)+(0,2)\). On \([16s_0,32s_0]\) cut off the remaining linear term using \(\iota_E\omega_1/3\). The operator norm of the perturbation of \(\sigma\) is bounded by \(23\kappa R_G(32s_0)<1/4\), using \(|\omega_1|_{op}=R_G|w|\) and the same slope bound. Thus the outward completion can be fixed once with genuine positive shells and this exact end. These elementary checks use the constant term of the defining core polynomial. The action estimate only meets the first matching. [First-shell square](E22_FIRST_SHELL_PATH_20261129.md) · [Primary matching and independent sign check](../reviews/E23_SHELL_PATH_REPLAY_20261129.md)

Let \((z,w)=\sqrt\epsilon(Z,W)\), \(R=\sqrt2\), \(k=R\lambda\), \(a=1+4/(k^2-12)\), and \(\delta=1/(100k)\). On the same fixed form take
\[
 H_\pm:\quad |Z|^2+|W-d|^2=2+h_\pm,\qquad h_+=(a+\delta)d^2,\quad h_-=0.
\]
Their bounded sides have the explicit affine ball parametrizations. At every zero the left side is \(1+d^2<2\) for small \(d\). A cutoff of the affine motion on a thin annulus gives the identity near every zero, pole and cap, as in E30. Every pullback below evaluates the unchanged ambient form on the moved boundary. With \(Q=|Z|^2+|W|^2\), \(E\) the normalized Euler field, and \(\alpha_0=\iota_E\sigma/2\), the normalized tensors on the entire chart are
\[
 \begin{split}
 \omega_G&=(|Z|^2-|W|^2-1)\sigma+
   \Re(i(\lambda W-\bar Z\bar W)dZ\wedge dW)+d(b(Q)\alpha_0),\\
 \lambda_G&=\iota_E\left(\tfrac{|Z|^2-|W|^2-2}{4}\sigma+
   \Re(i(\lambda W/3-\bar Z\bar W/4)dZ\wedge dW)\right)+b(Q)\alpha_0 .
 \end{split}
\]
The physical pullback two-form and one-form have factor \(P=\kappa\epsilon^2\). Write \(X\) for the normalized characteristic. The physical pulled-back field is \(K=\kappa\sqrt\epsilon X\), from the Euclidean surface-volume factor \(\epsilon^{3/2}\). Both spheres use the single physical step \(\tau=\pi R/(\kappa\sqrt\epsilon)\). On a translated sphere \(Q=2+h+2d\Re W-d^2\), so \(db\wedge\alpha_0\) has a tangential term even though \(b\) is flat at \(Q=2\). [Matched field and physical clock](E30_TRANSLATED_CRITICAL_RETURN_20261129.md)

For a full chart cover use \(z'=Z/s, w'=(W-d)/s, s=\sqrt{2+h}\). On \(|z'|\ge1/2\) reconstruct \(z'=e^{i\theta}\sqrt{1-|w'|^2}\) and on \(|w'|\ge1/2\) reconstruct \(w'=e^{i\varphi}\sqrt{1-|z'|^2}\). Both are compact solid-torus coordinate domains in slightly larger charts. Their union is all of \(H\), with angles taken modulo \(2\pi\). On either use the ambient normal \(n=(Z,W-d)/s\) and \(X^\flat=\iota_n(*_4\omega_G)|_{TH}\) in the Euclidean orientation. This formula includes the non-self-dual part of the shell. It agrees on every overlap by tensoriality. The trial tube below lies well inside the first chart. On the second and on its overlap outside the support the gauge is identically zero. The all-pairs enclosure below also covers overlaps inside any chosen chart subdivision.

## Testing the geometric estimate without an exact return map

In the forward chart take the explicit trial curve
\[
 W=dV(\theta),\quad V=c+b_1e^{-i\theta},\quad
 c=-4/(k^2-12),\quad b_1=-k/(k^2-12),\quad
 Z=e^{i\theta}\sqrt{2+h-|dV-d|^2}.
\]
Use \(y=W-dV\), the normalized primitive \(\lambda_G\), and its corresponding \(f,S\) in (1). Use \(\chi_r=1-\beta(|y|/r)\). Smooth flatness at the origin follows from the constant plateau. There is no shooting input to this choice. The matching term and its derivatives are evaluated at the true \(Q\). Here are finite sufficient bounds, including a rule for selecting one common displacement.

1. In the centered rim chart, [E28](E28_CRITICAL_PRIMITIVE_20261129.md) gives \(G_0=\lambda_G(X)\ge R(\lambda^2/4-3/4)|W|^2=:m_0|W|^2\) everywhere. At \(W=0\) the full primitive vanishes. The baseline gauge is zero, and \(D_y^2 G_0(\theta,0)\ge2m_0 I\). Take \(0<r<1/16\) so that the baseline third derivative times \(r\) is at most \(m_0/2\) on the chart. For either branch shrink \(|d|\) until \(D_y^2 S\ge m_0 I\) on \(|y|\le r\). This follows from smooth uniform dependence on this compact set. On \(|y|\ge r\) and the rest of the sphere the unperturbed gap is positive. For example, transport to the centered sphere by the affine parametrization. For small \(d\), being outside the moving tube implies baseline \(|W|\ge r/2\), including near \(Z=0\). Require the global pulled-back \(C^0\) difference from \(G_0\) to be at most \(m_0r^2/8\). This gives \(e\ge m_0r^2/8\) including the transition of the gauge. All these tests involve explicit tensors on compact charts.
2. The first angular equation of E30 is \(V'=3iV-ik e^{-i\theta}\bar V-i\). The constants above satisfy it. Thus \(v=X^W-dV'X^\theta\) vanishes to first order in \(d\) on the trial loop. For \(h=Hd^2\) it is odd in \(d\) by the matching symmetry \((Z,W,d)\mapsto (Z,-W,-d)\), and \(\sup|v|\le C_v |d|^3\). In the same chart \(\omega=X^\theta=1/R+O(d^2)\) on the loop. Direct substitution in \(\lambda_G(\partial_\theta)\) **along the trial curve** gives
\[
 j(\theta)=d^2\{(H-a)/2-b_*\cos\theta\}+O(d^4),
 \qquad b_*={k(k^2-10)\over 3(k^2-12)^2}>{1\over 3k}.
\]
The angular restriction means evaluation on the curve's full tangent, including the transverse component \(d\,V'(\theta)\). The terms of order two only use \(V,V'\), so the same coefficients apply to E30's true orbit. Smoothness and evenness give the fourth-order uniform remainder for the trial. [Harmonic calculation and physical half-step](ACTION_ORBIT_STEPS_20261130.md)
3. On fixed compact boxes take \(C_v=\sup|\partial_d^3 v|/6\), \(C_j=\sup|\partial_d^4 j|/24\) along the two trial families, and finite bounds \(B,J\) as in (1). These are derivatives of explicit functions, including \(b(Q)\), taken after \(h=Hd^2\). Impose \(C_jd^2\le\delta/16\), \(3/(4R)\le\omega\le5/(4R)\). On the positive branch put \(s_+=\delta\) and on the negative branch \(s_-=a\). On both impose
\[
 \frac{[(9s_\pm d^2/16)B+JC_vd^3]^2}{2m_0}
       \le \frac{s_\pm d^2}{16R},\qquad
 m_0r^2/8\ge\delta d^2/(4R).
\]
These hold for all sufficiently small \(d>0\) for this fixed matching. On \(H_+\), \(\ell\ge7\delta d^2/16\). The inner-tube bound is \(S\ge17\delta d^2/(64R)\), giving the convenient global bound \(S\ge\delta d^2/(4R)\). On \(H_-\), \(\ell\ge-9ad^2/16\). The same Taylor inequality gives \(S\ge-49ad^2/(64R)\) in the tube and \(S\ge-ad^2/R\) globally. The latter is only a lower bound.
4. One exact symbolic input convention is to take the first \(r=2^{-l}<1/16\) passing the stated baseline derivative test, then the first \(d=2^{-n}<r/16\) satisfying the listed inequalities, the upper bound \(d\le d_{\rm orb}\) for both branches in the [orbit note](ACTION_ORBIT_STEPS_20261130.md), and the two-step error allowance \(C_{\rm pair}d^2\le1/(2000k)\) below. The compact upper bounds can equivalently be taken over a smaller closed parameter interval before choosing \(d\). Shrink also to \(\mathcal T(d,h)>\tau\) on the continued orbit. Existence follows from the proved leading terms and uniform continuity, with finite \(k\) held fixed. The exponents and compact derivative suprema have not been numerically evaluated. This gives one pair indexed by a well-defined small parameter and a symbolic enclosure. It makes no claim about a practical mesh size or a floating-point radius.

The method uses the positive transverse Hessian and the exterior gap of the centered Gerig control. Only the *sign check on the true orbit* requires the E30 continuation. The independent E32/E33 benchmark identifies the exact least mean with the continued orbit mean on these small translated spheres. In particular it places \(h_+\) above the unique zero-action tuning. The proof of (1) and its application in steps 1–3 use no assertion about which orbit minimizes. [E32 global benchmark](E32_GLOBAL_PRIMITIVE_20261129.md) · [E33 replay](../reviews/E33_GLOBAL_PRIMITIVE_REPLAY_20261129.md)

## Signed graph, genuine adverse passages, and the negative control

Return to physical units. Write \(F=\Phi_\tau\), \(f_p=Pf\), \(U=P\delta d^2\), and \(U_-=Pad^2\). Let \(a_\tau\) denote the **raw** physical action of the primitive \(P\lambda_G\). On \(H_+\), integration of (1) through the normalized time \(\pi R\) shows
\[
 a_\tau(x)+f_p(Fx)-f_p(x)\ \ge\ \pi U/4>U/2.
\]
On \(H_-\) use \(-\pi U_->-4U_-\) as the analogous lower enclosure. In the initial one-cell graph the corresponding raw lower weight is \(U/2-\operatorname{osc}(f_p)\) or \(-4U_--\operatorname{osc}(f_p)\). The positive sphere already has a genuine negative raw step, so a one-cell raw lower weight cannot certify it.

Refine once into the nonempty compact slabs \(C_i=\{iw\le f_p\le(i+1)w\}\), \(w=U/8\), on each entire sphere. To implement an outer index range without finding exact extrema one may retain all nonempty slabs in \(|i|\le 2+\lceil\|f_p\|_\infty/w\rceil\), bounding \(\|f_p\|_\infty\) directly by the cutoff formula. Retain **every ordered pair**, including self-loops. The action for every realizable transition has respectively the lower enclosure
\[
 L^+_{ij}=U/2+(i-j-1)w,\qquad
 L^-_{ij}=-4U_-+(i-j-1)w. \tag{3}
\]
A two-sided interval if needed uses upper endpoint \(P\pi R\sup S+(i-j+1)w\) on the corresponding sphere. No exclusion depends on a chart, a transversality sample or a presumed return. Closed slabs meeting on a level include all choices of membership. For \(u_i=-iw\), \(L^+_{ij}+u_i-u_j=3U/8\) on every edge. Every cycle of this lower graph has precisely this mean weight. The mean over every actual invariant probability on \(H_+\) is therefore at least \(3U/(8\tau)>0\). For the displayed completion and dyadic \(d=2^{-n}\), the graph bound per step exceeds the positive rational \(2^{-290-2n}\) in physical action units. The value \(3/8\) in units of \(U\) is independent of those unresolved numerical exponents. The complete graph need not approximate the time map in space under further refinement. Only the one-sided certificate of the manuscript is used. [Finite-cover proof](../manuscript/last_circle_and_smooth_recognition.tex) · [Edge and margin replay](../reviews/ACTION_STEPS_REPLAY_20261130.md)

There is actual adverse action on the **positive** sphere in the specified primitive. The physical step starts at angle \(\theta\) on the continued orbit and ends at \(\theta+\pi+O(d^2)\). Its action divided by \(P\) is
\[
 d^2\{\pi(H-a)/2+2b_*\sin\theta\}+O(d^4).
\]
Starting at \(-\pi/2\) gives a strictly negative segment, and starting at \(+\pi/2\) gives a strictly positive one. The size \(b_*>1/(3k)\) separates them from the drift and the smaller positive mean \(\delta/2\). Thus at least one *realized* edge has a negative weight in (3).

A sampled return to any single potential slab in \(n'\ge1\) steps earns at least \(n'U/2-U/8>0\) in the raw primitive. One can also take a small closed transverse disk through the adverse start at \(-\pi/2\), all of whose starts have negative \(\tau\)-action and on which \(\operatorname{osc}f_p\le U/8\). A flow box excludes returns for small positive times. On the remaining compact time interval through \(\tau/2\) the simple orbit stays separated from its initial point. By continuous dependence a sufficiently small disk has **no** return in that interval. Any physical return from this disk to itself therefore gains at least \(\pi U/8-U/8>0\) in the raw primitive, independently of its route. The whole-sphere graph handles orbits that never traverse the disk. These are return-to-the-same-gate and all-cycle statements. The next test decides what happens when a return may land at a different potential level in the full set of negative starts.

On the second sphere the closed-orbit probability, with mass proportional to *physical traversal time*, has strictly negative action. The orbit's full physical action is \(P[-\pi a d^2+O(d^4)]\), its period is positive, and the frozen remainder bounds separate the sign from zero. This measure certifies failure of that sphere, regardless of gauge, graph or chosen observation time. A nonpositive cycle in the outer graph, taken alone, gives no such conclusion. [True negative-period reconstruction](ACTION_ORBIT_STEPS_20261130.md) · [Independent sign replay](../reviews/ACTION_STEPS_REPLAY_20261130.md)

### Two successive losses on the positive sphere

The stronger first-return assertion for the **entire** sampled adverse set has a counterexample on this same boundary with its original radial primitive. Put \(D_\tau=\{x:a_\tau(x)<0\}\). For every sufficiently small common \(d>0\) there is a point with \(x,Fx\in D_\tau\). Its first sampled return to \(D_\tau\) takes one step and loses action. This resolves the distinction between the whole adverse set and the transverse disk above.

Here is a finite-time construction. Set \(m=7/2\), \(\gamma=\sqrt{k^2-m^2}\), \(\rho=e^{-\pi\gamma}\), \(\theta_0=1/32\) in radians, \(s_*=1/(2k)\). Write
\[
 e=\sqrt{(k+m)/(2k)}+i\sqrt{(k-m)/(2k)},\quad
 \theta_j=\theta_0+j\pi,\quad u_j=e^{-i\theta_j/2}e .
\]
In E30's rotating frame \(e\) is a unit eigenvector for eigenvalue \(-\gamma\) of the **centered** angular transverse equation. Start from the true continued orbit at \(\theta_0\) and take the transverse path \(c_d(s)\) at that angle with
\(W=W_{d,h_+}(\theta_0)+s d s_* u_0\), \(0\le s\le1\), on the actual sphere. Let \(E_j(d)=\int_{F^j c_d}\lambda_G\) in normalized action units, for \(j=0,1,2\). The physical map \(F\) is the same half-period map throughout. At fixed time, \(d(a_\tau/P)=F^*\lambda_G-\lambda_G\) by Cartan. Hence the change in the \(j\)-th raw step, from the orbit to the displaced start, is exactly \(P(E_{j+1}-E_j)\) for \(j=0,1\).

To first order in \(d\) the propagated path has
\[
 W=d[V(\theta_j)+s s_*\rho^j u_j]+O_{C^1_s}(d^3),\qquad
 \arg Z=\theta_j+O_{C^1_s}(d^2).
\]
Indeed the first variation splits into the forced periodic solution and the stated homogeneous stable solution. The centered angular velocity is \(1/R\) with zero first variation on these families, so the same variation holds in the fixed physical clock. Parity under \((W,d)\mapsto(-W,-d)\) and smooth dependence for two finite steps give the uniform errors. This construction uses finite-time linearization, with no assertion about membership in the stable manifold of the moved orbit.

Along these transverse paths the pure part of \(\lambda_G\) contributes \(O(d^4)\). Substituting the first variations in the mixed term \(\Re(iN(Z\,dW-W\,dZ))\) gives
\[
 E_j=d^2 e_j+O(d^4),\quad
 e_j=C_j s_*\rho^j-\frac{\gamma}{6}s_*^2\rho^{2j},\qquad
 C_j=\Re\!\left[i\left(\tfrac{k}{3}e^{i\theta_j}V(\theta_j)-\tfrac12\overline{V(\theta_j)}\right)u_j\right].
\]
For the quadratic term use \(\Im(e^{i\theta_j}u_j^2)=\gamma/k\). The coefficient is smooth through the true seam. In particular
\[
 C_j=(1/3+2/(k^2-12))\Im u_j+
       [5k/(6(k^2-12))]\Im(e^{i\theta_j}u_j).
\]
For this completion \(k>10^6\), giving \(C_0>11/50\), \(|C_j|<1/2\), \(\rho<1/1000\) and \(1/3<k b_*<17/50\). For the first inequality, the imaginary component of \(e\) exceeds \(0.70\) and rotation by \(-1/64\) changes it by at most \(1/64\). It follows that \(ke_0>11/100-1/24\) and \(k|e_j|<1/3900\) for \(j=1,2\). The two raw step coefficients, divided by \(P d^2/k\), are therefore
\[
 \begin{split}
 b_0&=\pi/200+2kb_*\sin(1/32)+k(e_1-e_0)<-3/100,\\
 b_1&=\pi/200-2kb_*\sin(1/32)+k(e_2-e_1)<-9/2000 .
 \end{split}
\]
Use \(1/32-(1/32)^3/6\le\sin(1/32)\le1/32\) and \(\pi<22/7\). Here the reference orbit's second step starts at its actual first image. The \(O(d^2)\) difference in angle changes its normalized action by \(O(d^4)\).

For an explicit symbolic error allowance, let \(C_{\rm pair}\) bound one twenty-fourth of the absolute fourth \(d\)-derivatives of the two *normalized* actions \(a_\tau(F^jc_d(1))/P\), \(j=0,1\), on the common compact E30 parameter interval along \(h=h_+\). These smooth even functions come from the original field over a fixed finite time and have no constant term. Impose \(C_{\rm pair} d^2\le 1/(2000 k)\) in the common choice of \(d\). Both actions are then strictly negative, the second at most \(-P d^2/(250 k)\). This is a genuine two-step orbit segment. It coexists with the positive invariant-measure bound in (3). It rules out any argument requiring all losses on this ball to be repaid by the next visit to \(D_\tau\) in this primitive. [Second-reader reconstruction](../reviews/ACTION_STEPS_REPLAY_20261130.md)

## Transfer and its first missing input

There are two precise sufficient hypotheses for another smooth type.

* **Intrinsic version.** On that type choose one admissible marked witness and an actual cap-free embedding of a closed four-ball containing every zero. Supply its outward trace, primitive, physical clock, embedded trial tube and enough collar clearance to realize any proposed boundary move. Require the two lower bounds in (1) to be strictly positive for that very geometry, with uniform errors over the tube and its entire complement. All constants may depend on the witness. The proof gives the same signed graph construction and the exterior proposition recognizes the sphere.
* **Comparison version.** Pull the data from the target ball boundary to the positive control boundary by a specified outward parametrization. Use the same physical time units on both. Allow a verified exact primitive correction on the target. Let \(e_\alpha,e_K\) bound on the whole boundary the differences of the resulting physical primitive and field from the model's raw primitive \(\alpha_m\) and field \(K_m\), in one fixed metric. For example the pullback target volume is \(b\nu_m\) with \(b>0\), and \(K'=b^{-1}(\iota_{(\cdot)}\nu_m)^{-1}\Omega'_H\). Retain this factor. With the explicit model gauge \(f_p\), sufficient is
\[
 e_\alpha(\|K_m\|_\infty+e_K)+\|\alpha_m+df_p\|_\infty e_K
 < {\pi U\over4\tau}. \tag{4}
\]
Indeed the left side bounds the absolute evaluation error pointwise, leaving a strictly positive target rate for (2). The comparison requires no extension of the boundary parametrization to a symplectomorphism. It does require the *target* inside and all original markings. Uniform closeness to the critical sphere with no error measured against the shrinking signed margin is insufficient. Both signs converge smoothly to exactly that critical boundary. [Independent collar comparison](../reviews/ACTION_COLLAR_VARIATION_20261130.md)

There is a concrete family available before any model is chosen. On the general-position ball take the outward normal exponential collar of an auxiliary smooth metric, of width \(2w_0>0\) small enough to avoid the zero set and protected cap. Its outward levels \(i_s(H)\), \(0\le s\le w_0/2\), enclose the original ball together with its collar. The collar coordinate change \(t\mapsto t+s\chi(t)\), supported in the full collar and equal to translation at zero, gives a parametrization of each inside after shrinking the range to \(s\|\chi'\|_\infty<1\). Leave the field on the original puncture fixed. This explicitly constructs candidate balls on arbitrary input, with the safe width depending on that input.

Positive outward flux is a candidate source of a repair. For a family of embeddings \(i_s\), at a fixed physical step the derivative of the raw action contains the positive swept flux and also an endpoint term \((i_s^*\alpha)_{F_sx}(\partial_s F_sx)\), along with a known endpoint coboundary. More precisely, write \(\beta_s=i_s^*(\iota_{\partial_s i_s}\Omega)\). In the pulled-back gauge with \(\dot\alpha_s=\beta_s\), the gain of the worst fixed-time raw step between levels 0 and \(b\) is bounded below by
\[
 \int_0^b\!\left[\tau\min_H\beta_s(K_s)
 -\|\alpha_s\|_\infty\|\dot K_s\|_\infty
       \int_0^\tau e^{t\|\nabla K_s\|_\infty}\,dt\right]ds .
\]
One can add the same fixed gauge on all pulled-back levels. The estimate gives a finite decision if the accumulated gain pays the original deficit before the safe width ends. The displacement term has no sign supplied by outward speed. On the actual translated input the continued negative orbit persists on the radial leaves \(0\le h\le ad^2/2\) for small fixed \(d>0\), by the E30 remainder bound. Thus even an outward symplectic collar of positive width and positive volume mean can fail throughout that **radial family**. The ordered Lagrangian tori of E51–55 also obstruct all allowed graphs in their specified narrow toric strip when the axis germs and action chart are present. Neither argument reaches every deformation of the Gerig ball. [Variation proof and width](../reviews/ACTION_COLLAR_VARIATION_20261130.md) · [All-graphs toric scope](../reviews/E52_RADIAL_GAP_REPLAY_20261129.md)

The arbitrary-type construction reaches a known ball and positive almost-characteristic loops. It stops at control of the least favorable part of its boundary. The negative control rules out a proof using only those loop data, total helicity and a short outward collar. No example here rules out the existence of a different qualifying ball on a smooth homotopy type. Establishing existence of an all-positive enclosing ball on every type would itself give SPC4 by exterior rigidity. The distant Hopf end supplies the pole side only.

**Next finite decision.** On one independently specified cap-free ball from a fixed prepared witness, freeze a trial tube, one physical time and at most one outward displacement lying inside a measured collar. Enclose the central circulation and speed defect, the least normal Hessian on the inner tube, and the infimum on its closed complement, including the cutoff band. Test the single inequality (1) with errors, or certify a true nonpositive probability on that particular boundary. A negative sampled minimum only rejects that enclosure. The first missing input is an actual full marked boundary pullback away from the control, or an analytic estimate there that bounds the same quantities. The exact chart and global gap in (4) describe the perturbation class already covered. [Continuation with input gates](../continuation-notes/TRIAL_LOOPS_AND_WHOLE_BOUNDARY_20261130.md)
