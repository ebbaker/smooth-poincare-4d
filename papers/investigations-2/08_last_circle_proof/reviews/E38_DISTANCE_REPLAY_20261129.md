# LCP-E38 · Independent replay of the translated boundary distance

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E38 request][request] (`7d8c7399d9e4`) specifies bounded non-author GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Checkout `7d7a0b949290` with the [E30 computation][return], the [E31 replay][action] (`ecb07c06d724`), and the [E33 global primitive replay][gauge] (`085dc1bc36e8`). The distance estimates below are reconstructed from those orbit and primitive inputs. The signed area argument is independent of the averaged primitive in E37.

**Verdict.** On the fixed unit-round \(S^3\) with the marked affine parametrization and one fixed genuine matching, the sup-comass distance from the same-radius translated boundary form to differentials of positive contact primitives is bounded above and below by positive multiples of \(d^2\) for all sufficiently small nonzero translations \(d\). The lower bound allows arbitrary smooth closed perturbations of the boundary two-form in the sup norm. Its constants require derivatives only of the original matching.

## Fixed domain and units

Use the normalized ambient coordinates \((Z,W)\) of E30, complex orientation, and one fixed finite \(\lambda=R_G/\sqrt\epsilon\ge100\). For \(H=\{(z,w):|z|^2+|w|^2=1\}\), use the map \((z,w)\mapsto(\sqrt{2+h}\,z,d+\sqrt{2+h}\,w)\). Pull back the original normalized ambient form to \(\omega_{d,h}\) on \(H\). In physical coordinates this pullback has the additional positive factor \(\kappa\epsilon^2\). The positively oriented round unit metric and its volume \(v\) on \(H\) are fixed for all comparisons. This parametrization agrees with the boundary values of the ambient transport in E30. The actual shell term remains part of the original form. [Marked control and genuine matching][return]

Let
\[
 \Delta(d)=\inf_{\ell\wedge d\ell>0}\|d\ell-\omega_{d,0}\|_{\infty,\mathrm{comass}},
\]
where \(\ell\) ranges over smooth one-forms on \(H\) and positivity uses the outward orientation. The [E31 action calculation][action] gives the signed normalized action of the orbit \(\gamma_d\) at \(h=0\) as \(-\pi a_\lambda d^2+O(d^4)\), where \(a_\lambda=1+4/(2\lambda^2-12)>0\). Write \(a_{\rm act}=\pi a_\lambda/2\) and shrink the parameter interval to ensure
\[
 \int_{\gamma_d}\alpha_{d,0}\le -a_{\rm act}d^2.
\]
Here \(\alpha_{d,0}\) is the pulled-back normalized primitive of \(\omega_{d,0}\). All primitives have the same orbit action on \(H\). The continued return is smooth with no multiplier \(1\), and at \(d=0\) the transverse multipliers are both negative. These are the only orbit inputs for the lower bound.

## A periodic orbit for any small sup-norm perturbation

For a smooth closed two-form \(\widehat\omega\), write \(\delta=\|\widehat\omega-\omega_{d,0}\|_{\infty,\mathrm{comass}}\). Define \(\iota_{X_d}v=\omega_{d,0}\) and \(\iota_{\widehat X}v=\widehat\omega\). In oriented orthonormal frames on a three-manifold, contraction with the volume identifies vector norm and two-form comass. Thus \(\|\widehat X-X_d\|_\infty=\delta\). Both fields point along the positive characteristic with their respective two-forms wherever they are nonzero. The use of \(v\) in place of the pullback Euclidean surface volume rescales the original field by a positive factor, so the oriented orbit, first angular return, and signed action are the same.

Use the chart \(\psi(\theta,y)=(\sqrt{1-|y|^2}e^{i\theta},y)\) for \(\theta\in\mathbb R/2\pi\mathbb Z\) and a closed disk \(|y|\le R<1\) in \(\mathbb C\). Choose \(R\) and a closed small \(d\)-interval so \(d\theta(X_d)\ge q>0\) there and \(\gamma_d\) is a graph \(Y_d(\theta)\) with \(\|Y_d\|_\infty\le R/4\). These choices follow from the positive angular speed on the critical orbit and smooth dependence. Define \(C_\theta=\sup\|d\theta\|\), \(C_y=\sup\|dy\|\) in this chart. If \(\delta C_\theta\le q/2\), the perturbed field has angular speed at least \(q/2\). Their ordinary differential equations in angular time have right sides
\[
 F_d=\frac{dy(X_d)}{d\theta(X_d)},\qquad
 \widehat F=\frac{dy(\widehat X)}{d\theta(\widehat X)},\qquad
 \|\widehat F-F_d\|_\infty\le C_F\delta,\qquad
 C_F=\frac{2}{q}\bigl(C_y+C_\theta\sup|F_d|\bigr).
\]
The suprema are on the compact chart and original parameter interval. Define \(L=\sup\|D_yF_d\|\), \(B=C_F\int_0^{2\pi}e^{Ls}\,ds>0\), and \(r_0=R e^{-2\pi L}/4\). The unperturbed solution from any point within distance \(r_0\) of \(x_d=Y_d(0)\) stays in \(|y|\le R/2\) through one turn, by comparison with \(Y_d\). A perturbed solution from the same point differs by at most \(B\delta\) through the turn, under \(B\delta\le R/4\). In fact, before its first possible exit the difference satisfies the integral Grönwall inequality using \(\widehat F-F_d\) in sup norm and \(F_d\) with derivative bound \(L\). The resulting bound keeps the solution in \(|y|\le3R/4\), so there is no exit. Smoothness gives existence, uniqueness and continuous dependence for each field. This argument uses no common Lipschitz constant for the perturbing fields. It proves the uniform return estimate \(\|\widehat P-P_d\|_\infty\le B\delta\) on those disks, with each map defined by \(\theta=2\pi\).

On the same compact parameter interval let \(\sigma>0\) be a lower bound for the least singular value of \(D(P_d-I)(x_d)\). Such a bound follows from nondegeneracy and continuity, including for real nonnormal return matrices. Let \(M_P\) bound \(\|D^2P_d\|\) on the compact family of section disks. Set \(r_*= \min\{r_0,\sigma/M_P\}\), omitting the second restriction when \(M_P=0\). On a boundary circle \(|x-x_d|=\rho\le r_*\), Taylor's formula gives
\[
 |P_d(x)-x|\ge \sigma\rho/2 .
\]
The same Taylor estimate for the straight homotopy to the linear residual implies that \(\deg(P_d-I,D_\rho(x_d),0)=\operatorname{sgn}\det D(P_d-I)(x_d)\ne0\). Choose the positive radius \(\rho=4B\delta/\sigma\le r_*\). The return error \(B\delta\) is strictly below the unperturbed boundary lower bound \(2B\delta\). The straight homotopy from \(P_d-I\) to \(\widehat P-I\) preserves this degree and gives an interior fixed point \(\widehat x\). When \(\delta=0\), take \(x_d\) itself. This proof makes no claim about the number or derivative of perturbed fixed points. The closed orbit \(\widehat\gamma\) from \(\widehat x\) is a simple graph \(\widehat Y\) over one full angular turn and is positively oriented by increasing \(\theta\).

Combining the estimate for solutions with the same initial point and the unperturbed Lipschitz comparison gives
\[
 \|\widehat Y-Y_d\|_\infty\le C_Y\delta,\qquad
 C_Y=B+4B e^{2\pi L}/\sigma,\qquad
 \|\widehat Y'-Y_d'\|_\infty\le (C_F+LC_Y)\delta .
\]
The final derivative is in \(\theta\) and follows by substituting the two graph equations. Rapid transverse oscillation of the new two-form is compatible with these estimates. Fix \(\delta_*>0\) small enough for the speed, return and radius bounds. It depends on the original matching, chart and parameter interval alone.

## Signed action bound

Join \(\gamma_d\) to \(\widehat\gamma\) by the straight graph homotopy \(\psi(\theta,(1-t)Y_d(\theta)+t\widehat Y(\theta))\), oriented by \(dt\wedge d\theta\). Let \(C_\psi\) bound the differential of \(\psi\) with respect to product Euclidean norms on the chart and let \(M\) bound the two angular graph slopes, for example \(M=\sup|F_d|+C_F\delta_*\). The parametrized area of this annulus is at most \(C_S C_Y\delta\), where \(C_S=2\pi C_\psi^2(1+M)\). The bound follows by taking the product of the norms of the \(t\) and \(\theta\) derivatives. The same construction joins the zero graph to \(\widehat\gamma\) with area at most \(C_S R\). The zero graph bounds a round hemisphere in \(H\cap\{\operatorname{Im}w=0\}\) of area \(2\pi\), oriented so its boundary goes in increasing \(\theta\). The hemisphere and the graph annulus form a piecewise smooth oriented spanning chain of \(\widehat\gamma\). Intersections or degeneracies of the parametrized pieces do not affect Stokes's theorem or the area bounds.

If \(\widehat\alpha\) is any primitive of \(\widehat\omega\), apply Stokes to \(\widehat\alpha-\alpha_{d,0}\) on that spanning chain and to \(\alpha_{d,0}\) on the graph-to-graph annulus. Such a primitive exists because \(H^2(S^3;\mathbb R)=0\). The result is
\[
 \left|\int_{\widehat\gamma}\widehat\alpha-\int_{\gamma_d}\alpha_{d,0}\right|
 \le \bigl(2\pi+C_S R+C_S C_Y\sup_{d}\|\omega_{d,0}\|_{\infty,\mathrm{comass}}\bigr)\delta
 = C_A\delta .
\]
The spanning chain treats the primitive of the new form through its differential and so controls the action of every primitive with the same constant. Choose \(c=a_{\rm act}/(2C_A)>0\) and shrink the allowable \(d\) so \(c d^2\le\delta_*\). Every smooth closed form within \(\delta\le c d^2\) of \(\omega_{d,0}\) has a positive characteristic of action \(\le -a_{\rm act}d^2/2<0\). If this form were \(d\ell\) with \(\ell\wedge d\ell>0\), then \(\ell(\widehat X)v=\ell\wedge d\ell\) would imply \(\int_{\widehat\gamma}\ell>0\), since the orbit is oriented by \(\widehat X\) and that field has positive angular speed. Thus \(\Delta(d)\ge c d^2\).

## Upper bound on the same parametrized domain

The [checked actual tuning][action] has \(h(d)=a_\lambda d^2+O(d^4)>0\) for small nonzero \(d\). The action increases strictly with \(h\) there because \(\partial_h A(0,0)=\pi>0\) and the action is smooth. For \(h>h(d)\) arbitrarily close to it, the corrected primitive from [E33][gauge] is strictly positive on the characteristic since its pointwise minimum is the positive mean action of the continued orbit. Hence \(\omega_{d,h}\) is the differential of a positive contact primitive on the same parametrized \(H\). The exact bound in E33 holds in any smooth positive characteristic time convention satisfying \(\iota_Kd\alpha=0\), and its positivity is unaffected by a positive time change.

On a fixed compact parameter rectangle let \(M_h=\sup\|\partial_h\omega_{d,h}\|_{\infty,\mathrm{comass}}\), finite for the given genuine smooth matching and the specified affine parametrization. Comparing with those positive contact trials and letting \(h\downarrow h(d)\) gives
\[
 \Delta(d)\le M_h h(d)\le 2a_\lambda M_h d^2
\]
for sufficiently small \(|d|\). The estimates apply to all such fixed genuine matchings separately. The constants are suprema and singular-value bounds for the given matching and the proof supplies no uniformity as \(\lambda\) or the cutoff varies. In physical units with the same transported unit metric and the same normalized parameters, the distance is multiplied by \(\kappa\epsilon^2\) because the positive contact differentials are invariant under multiplication by a positive constant. The conclusion concerns the specified fixed-radius translated boundary. Changing the radius produces the contact trials in the upper bound.

[request]: ../research-progress/handoffs/REQUEST_E37_E38_DISTANCE_20261129.md
[return]: ../notes/E30_TRANSLATED_CRITICAL_RETURN_20261129.md
[action]: E31_TRANSLATED_RETURN_REPLAY_20261129.md
[gauge]: E33_GLOBAL_PRIMITIVE_REPLAY_20261129.md
