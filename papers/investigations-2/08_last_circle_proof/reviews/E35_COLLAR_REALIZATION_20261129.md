# LCP-E35 · Collar realization of contact approximations

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request][request] specifies bounded non-author GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Working input `7d7a0b949290` plus [round 20][register] and the [E30 derivation][return] and [E31 replay][replay] of the adverse Gerig control. This review uses an actual smooth oriented enclosing ball with compact two-sided positive symplectic collar. The Altschuler–Wu source reading is the authors' MSR-TR-99-63 of 20 August 1999, especially Definitions 1.3–1.4, Proposition 2.2, equations (2.7)–(2.8), and Theorem 2.8 with its proof. The publication record is *J. Differential Geometry* **54** (2000), 75–97, DOI 10.4310/jdg/1214342147. [Author manuscript][aw] · [Journal record][awdoi]

**Verdict.** On the specified collar, a sufficiently close smooth positive contact approximation of a primitive realizes an actual moved contact boundary for the original form by inverse Moser transport. On \(S^3\) closeness of the exterior derivatives in \(C^0\) suffices for the transport, by a bounded primitive construction and a separate exact gauge on the boundary. A simple nondegenerate negative-action orbit obstructs even this derivative-only approximation on the fixed sphere. Altschuler–Wu gives the required approximation for an outward-oriented, nowhere-zero conductive confoliation. The proof mechanism at a primitive covector zero requires separate treatment.

## Compact collar and inverse Moser direction

Let \(B\) be the given smoothly parametrized ball, with all zeros of the given closed form \(\omega\) in its interior and the cap and signed end outside it. Fix an actual product collar \(H\times[-w,w]\), \(H=\partial B\), on which \(\omega^2/2\) is a positive volume form. Use \(t\) increasing outward and write \(i:H\hookrightarrow M\) for the original inclusion. Equip the collar with an auxiliary product metric \(dt^2+g_H\), and use covector norms and two-form comass. Let \(m>0\) be the minimum smallest singular value of the map \(\omega^\flat:v\mapsto\iota_v\omega\) there. Fix \(\mathrm d_H\alpha=i^*\omega=\omega_H\) and a smooth outward-positive contact form \(\lambda\) on \(H\).

Take a fixed smooth cutoff \(\chi(t)\) equal to one near \(0\), supported in \((-w,w)\). Set \(\eta=\lambda-\alpha\) and \(\sigma=\chi(t)\pi^*\eta\), extended by zero. An explicit sufficient budget is
\[
 D=\|\chi\|_\infty\|\mathrm d_H\eta\|_\infty+
    \|\chi'\|_\infty\|\eta\|_\infty<m.
\]
Indeed, \(\mathrm d\sigma=\chi\,\pi^*\mathrm d_H\eta+\chi' dt\wedge\pi^*\eta\), and the smallest singular value of \((\omega+s\,\mathrm d\sigma)^\flat\) is at least \(m-sD\) for \(0\le s\le1\). These forms are positive symplectic on the collar by continuity of their nonzero squares. Define \(Y_s\) there by \(\iota_{Y_s}(\omega+s\,\mathrm d\sigma)=-\sigma\), and extend it by zero. Its norm is bounded by \(\|\chi\|_\infty\|\eta\|_\infty/(m-D)\), and it integrates for \(0\le s\le1\) by compact support. Its flow \(F_s\) satisfies
\[
 F_s^*(\omega+s\,\mathrm d\sigma)=\omega
\]
by differentiating, using Cartan's formula and closedness. The required map is \(\Psi=F_1^{-1}\), so \(\Psi^*\omega=\omega+\mathrm d\sigma\). It is the embedding \(\Psi\circ i\) whose pulled-back form is \(\mathrm d_H\lambda\).

The actual new ball is \(\Psi(B)\), with its original parametrization composed with \(\Psi\). The diffeomorphism has a compactly supported isotopy in the same collar. In particular it fixes the zero set pointwise, which remains in the interior of the new ball, and fixes the cap germ and the signed end. For contact type one can extend \(\lambda\) to a local primitive of \(\omega+\mathrm d\sigma\), since any collar primitive restricts to \(\lambda\) up to a closed one-form on \(H=S^3\), hence an exact one. A collar primitive for \(\omega\) follows, for example, by writing \(\omega=dt\wedge \beta_t+\omega_t\) and taking
\[
 \Theta=\pi^*\alpha+\int_0^t\beta_u\,du,\qquad
 \partial_t\omega_t=\mathrm d_H\beta_t .
\]
If \(\eta=\lambda-\alpha\), then \((\Theta+\sigma)|_{TH}=\lambda\) already. The Liouville field of this primitive points outward because its contraction into the ambient positive volume \((\omega+\mathrm d\sigma)^2/2\), restricted to \(H\), equals \(\lambda\wedge\mathrm d_H\lambda\). Transport by \(\Psi\) gives an outward Liouville field for the original form near \(\Psi(H)\).

## A bounded primitive on the actual three-sphere

Fix the boundary metric \(g_H\) by transporting the round metric through the given parametrization. Other fixed metrics give equivalent bounds. Every smooth closed two-form \(\delta\) on \(H\) has a smooth primitive \(\eta\) with
\[
 \|\eta\|_\infty\le C_H\|\delta\|_\infty
\]
for one \(C_H\) depending only on this fixed metric and a cutoff. Here is an explicit construction. On the round unit sphere use \(U_N=\{x_4>-1/2\}\) and \(U_S=\{x_4<1/2\}\). Stereographic coordinates centered at the corresponding poles identify both with a Euclidean ball of radius \(\sqrt3\). The round length factor in these charts lies in \([1/2,2]\). On each chart the radial homotopy one-form is \(\eta_j(y)(v)=\int_0^1 a\,\delta_{a y}(y,v)\,da\), using the coordinate pullback of \(\delta\). Its differential is \(\delta\), and \(\|\eta_j\|_\infty\le4\sqrt3\,\|\delta\|_\infty\) in the round norm.

The overlap is a band \(S^2\times(-1/2,1/2)\) on which \(\eta_N-\eta_S=\mathrm d_H f\). Normalize \(f\) at one equatorial point. Moving on the equator and along one meridian gives paths of length at most \(7\pi/6\) in the band, so \(\|f\|_\infty\le(28\pi\sqrt3/3)\|\delta\|_\infty\). Choose a smooth function \(\xi(x_4)\) on the band equal to one near its south edge and zero near its north edge. Glue with \(\eta_N-\mathrm d_H(\xi f)\) on the band and the respective original primitives beyond its ends. The global estimate holds with
\[
 C_H=4\sqrt3+\frac{28\pi\sqrt3}{3}\|\mathrm d_H\xi\|_\infty ,
\]
by the formula \((1-\xi)\eta_N+\xi\eta_S-f\,\mathrm d_H\xi\) there. This construction avoids any estimate on the original gauge of \(\lambda\).

In particular, if \(\delta=\mathrm d_H\lambda-\omega_H\) is small in \(C^0\), choose this \(\eta\) for the Moser transport. Its budget is \(D\le(\|\chi\|_\infty+C_H\|\chi'\|_\infty)\|\delta\|_\infty\). The modified restriction is still \(\mathrm d_H\lambda\). On the collar the primitive \(\Theta+\sigma\) restricts to \(\alpha+\eta\). Write \(\lambda-(\alpha+\eta)=\mathrm d_H g\) for a smooth function \(g\). Adding \(\mathrm d(\pi^*g)\) on a neighborhood of \(H\) gives the required primitive. The sign in the Liouville argument uses this representative. Derivative closeness controls the path and the \(C^0\) displacement through the displayed estimates for the smooth transport.

## Negative action excludes derivative approximation

Fix a positive volume form \(\nu\) on the original outward-oriented \(H\), define \(K\) by \(\iota_K\nu=\omega_H\), and assume \(K\) has a simple nondegenerate periodic orbit of negative \(\alpha\)-action. For smooth \(\delta=\mathrm d_H\lambda-\omega_H\) sufficiently small in \(C^0\), set \(\iota_{K_\delta}\nu=\omega_H+\delta\). Then \(K_\delta-K\) is uniformly small. In a fixed tube about the original orbit choose a circular angle \(\theta\) with \(K\theta>0\), and a transverse section \(\theta=0\). Such a tube exists from the smooth normal bundle of an oriented knot in an oriented three-manifold. The angular velocity stays positive for \(K_\delta\) on a smaller tube. The angular ODE is uniformly close to the original smooth angular ODE, regardless of derivatives of \(K_\delta\). On a small closed section disk about the fixed point, the original trajectories remain in the tube through one circuit. A Grönwall bound from the Lipschitz constant of the *original* angular ODE, with an exit-time argument on a slightly wider tube, gives uniform closeness for the new trajectories over the same angular interval. It gives \(C^0\) closeness of the return maps. The angular ODE and original Lipschitz bound then give \(C^1\) closeness of the trajectories as angular curves when the initial points converge.

Take the closed disk to isolate the original fixed point. Nondegeneracy makes the degree of the identity minus the original return equal to \(\pm1\), with no zeros on the disk boundary. It is unchanged by sufficiently small \(C^0\) perturbation of that return, so the new map has a fixed point. Its initial point approaches the original one as \(\|\delta\|_\infty\to0\), since each limit point in the fixed disk is an original fixed point. This proves persistence of at least one positive one-turn orbit under derivative-only closeness. It uses no \(C^1\) closeness of the boundary two-forms or of the return maps.

Along such an orbit \(C_\delta\), \(\int_{C_\delta}\alpha\) tends to the original strictly negative action, and the lengths of the \(C_\delta\) stay bounded by the angular estimates. The bounded primitive and \(H^1(H;\mathbb R)=0\) give
\[
 \int_{C_\delta}\lambda=\int_{C_\delta}(\alpha+\eta),\qquad
 \left|\int_{C_\delta}\eta\right|
 \le C_H\|\delta\|_\infty\,\operatorname{length}(C_\delta).
\]
The right side of the first equality is therefore negative for sufficiently small \(\|\delta\|_\infty\). If \(\lambda\) were positive contact for the original outward orientation, then \(\lambda\wedge\mathrm d_H\lambda=\lambda(K_\delta)\nu>0\), and its action on \(C_\delta\) would be positive. This contradiction gives a positive \(C^0\) distance from \(\omega_H\) to the exterior derivatives of all smooth positive contact forms on this fixed \(H\). In the Gerig control fix one sufficiently small \(d\ne0\), \(h=0\), and the complete original matching. E30/E31 supply the simple nondegenerate negative-action orbit. The distance depends on this fixed sphere and its negative action.

## Altschuler–Wu and covector zeros

The source fixes a smooth compact oriented Riemannian odd-dimensional manifold and works with actual one-forms. For an outward orientation on \(H\), the condition in dimension three is \(\alpha\wedge\mathrm d_H\alpha\ge0\). In Definitions 1.3–1.4 their accessibility tests smooth paths to a strictly positive contact point, tangent to \(\operatorname{Null}(a)^\perp\) everywhere. The positive semidefinite \(a\) is formed as the metric square of \(\tau=*\alpha\) in dimension three. For \(\alpha\ne0\), \(\operatorname{Null}(a)^\perp=\ker\alpha\). If \(\alpha\) is nowhere zero and has this accessibility at every point, the source's Theorem 2.8 and Proposition 2.2 give outward-positive contact forms arbitrarily \(C^\infty\) close as one-forms. The proof obtains a positive first-order cross term and takes an arbitrarily small positive multiple of a smooth perturbation. This controls the Moser budget directly, including the exterior derivative. [Definitions 1.3–1.4 and Theorem 2.8][aw]

At a covector zero \(\tau=a=0\). In the stated evolution (2.7) the tensor \(\alpha\) is frozen. Thus at such a point \(\partial_t\beta=0\) and \(\beta=0\) for all times, and the cross term of (2.8) also stays zero. The proof of Theorem 2.8 uses smooth controlled paths with tangent of the form \(a v\), before adding its drift correction. A smooth bounded control \(v\) cannot leave a zero of \(a\) by uniqueness of that ordinary differential equation. The literal pointwise tangent condition in Definition 1.3, on the other hand, can permit a path with initial velocity zero that subsequently departs. The distinction is immaterial for nowhere-zero one-forms in dimension three because the rank of \(a\) is constant there and \(v\) can be chosen smoothly.

This distinction occurs at the critical Gerig rim. The nonnegative [E28 radial primitive][rim] vanishes as a covector on the planar orbit \(W=0\). Fix its angle \(\theta\). A path with \(W=t^2e^{i\phi}\), \(Z=(2-t^4)^{1/2}e^{i\theta}\), and \(\theta+2\phi\in\pi\mathbb Z\), is tangent to \(\ker\alpha\) for small \(t>0\) and immediately reaches the contact region. Indeed the pure primitive along the radial ray vanishes, and in the mixed primitive \(\operatorname{Re}(iN(Z\,\mathrm d W-W\,\mathrm d Z))\) the factor multiplying \(i\) along the ray is real under that phase condition. Its initial tangent is zero, so it meets the literal pointwise condition even at \(t=0\). The evolution still fixes the initial zero. Thus pointwise access through a covector zero does not justify the conductivity proof for this primitive. The centered example already has a separate outward construction [in E29][outward].

There is also a gauge-independent reason for zeros whenever a nondegenerate zero-action orbit lies on a sphere with a nonnegative primitive evaluation. Let \(g=\alpha(K)\ge0\), with zero action on that orbit. Then \(g=\mathrm d_H g=0\) along the orbit, since its time integral is zero and each point is a minimum. Cartan's formula gives \(\mathcal L_K\alpha=\mathrm d_H g\) because \(\iota_K\mathrm d_H\alpha=0\). The covector along the orbit is invariant under flow transport, annihilates \(K\), and after one period is a fixed covector of the transverse return derivative. Nondegeneracy excludes eigenvalue one, so the covector vanishes along the orbit. A nowhere-zero nonnegative representative with the same derivative cannot be obtained by a gauge on that sphere. The collar realization remains conditional on a contact approximation, and a nondegenerate negative orbit on a nearby untuned boundary rules out derivative approximation there.

[request]: ../research-progress/handoffs/REQUEST_E35_E36_COLLAR_REALIZATION_20261129.md
[register]: ../research-progress/REGISTER.md#third-session--b21-before-the-translated-critical-return
[return]: ../notes/E30_TRANSLATED_CRITICAL_RETURN_20261129.md
[replay]: E31_TRANSLATED_RETURN_REPLAY_20261129.md
[rim]: ../notes/E28_CRITICAL_PRIMITIVE_20261129.md
[outward]: E29_OUTWARD_REPAIR_REPLAY_20261129.md
[aw]: https://www.microsoft.com/en-us/research/wp-content/uploads/2016/02/tr-99-63.pdf
[awdoi]: https://doi.org/10.4310/jdg/1214342147
