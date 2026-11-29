# LCP-E39 · Sharp sup-comass contact distance for the translated boundary

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E39 request][request] specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Working input 7d7a0b949290 plus [E30][return], [E32][gauge], [E38][distance] and the stated [B26 test][round]. The domain is the unit round three-sphere with its outward complex orientation and the specified marked parametrization. Fix the original genuine matching with one finite \(\lambda\ge100\).

**Result.** In the normalized units specified below,
\[
 \boxed{\displaystyle \Delta(d)=\frac12\left(1+\frac4{2\lambda^2-12}\right)d^2+o(d^2).}
\]
The lower coefficient applies to all smooth positive contact differentials in the sup-comass metric. Its proof uses no derivative bounds on the competing two-forms. The upper coefficient follows from a sequence of fixed smooth perturbation directions and one global contact primitive for each sufficiently small translation.

## Fixed round domain and period norm

Write \(H=\{(z,w)\in\mathbb C^2:|z|^2+|w|^2=1\}\) and \(F_d(z,w)=(\sqrt2\,z,\sqrt2\,w+d)\) in the scaled ambient coordinates. The original ambient form after removing \(\kappa\epsilon^2\) is \(\omega\), including the actual first matching. Put \(\omega_d=F_d^*\omega\). Let \(\alpha_d\) be the corresponding pulled-back normalized primitive, and use the fixed outward round volume \(v\) to define \(\iota_{K_d}v=\omega_d\). The affine parametrization induces a positive rescaling of physical characteristic time. The oriented periodic curves, their angular returns and their primitive periods therefore agree with E30. The distance is
\[
 \Delta(d)=\inf_{\ell\wedge d\ell>0}\|d\ell-\omega_d\|_{\infty,\mathrm{comass}},
\]
with all norms, primitives and contact signs on \(H\). The centered orbit is the unit great circle \(\gamma_0=(e^{i\theta},0)\) with increasing \(\theta\). The continued reference orbit \(\gamma_d\) has normalized action
\[
 A(d,0):=\int_{\gamma_d}\alpha_d=-\pi a_\lambda d^2+O(d^4),
 \qquad a_\lambda=1+\frac4{2\lambda^2-12}.
\]
Its normal return has no multiplier one. These inputs are for the actual matched form. [Translated return and action][return] · [Independent action reconstruction][replay]

For an exact smooth two-form \(\xi\) on \(H\), let \(L(\xi)=\int_{\gamma_0}\ell\) for \(d\ell=\xi\). This is independent of the primitive since \(H^1(H;\mathbb R)=0\). The great circle bounds the round hemisphere in \(H\cap\{\operatorname{Im}w=0,\operatorname{Re}w\ge0\}\), oriented with boundary \(\gamma_0\). Its area is \(2\pi\), so \(|L(\xi)|\le2\pi\|\xi\|_{\infty,\mathrm{comass}}\).

For \(\eta>0\), set \(r=|w|\) and take the smooth one-form
\[
 \ell_\eta=(\sqrt{1+\eta^2}-\sqrt{r^2+\eta^2})\,d\arg z
     =\frac{\operatorname{Im}(\bar z\,dz)}
      {\sqrt{1+\eta^2}+\sqrt{r^2+\eta^2}}\ .
\]
The second expression also covers \(z=0\). In the coordinates \(z=\sqrt{1-r^2}e^{i\theta}\), \(w=r e^{i\phi}\), the round metric is \(dr^2/(1-r^2)+(1-r^2)d\theta^2+r^2d\phi^2\). Thus \(dr\wedge d\theta\) has comass one on \(0<r<1\), and
\[
 \xi_\eta=d\ell_\eta=-\frac{r}{\sqrt{r^2+\eta^2}}dr\wedge d\theta,\qquad
 n_\eta=\|\xi_\eta\|_{\infty,\mathrm{comass}}=\frac1{\sqrt{1+\eta^2}},\qquad
 L_\eta=L(\xi_\eta)=2\pi(\sqrt{1+\eta^2}-\eta).
\]
Smoothness extends the bound to the two coordinate circles. The ratio \(L_\eta/n_\eta\to2\pi\) as \(\eta\downarrow0\), proving that the flux functional has norm exactly \(2\pi\) on smooth exact two-forms. Equality with nonzero \(L\) would force pointwise saturation on each of the two opposite hemispheres in the same equatorial two-sphere, both oriented to have boundary \(\gamma_0\). Their oriented tangent planes along \(\gamma_0\) have opposite signs, which contradicts continuity and positive saturation on both.

## Upper bound by a fixed smooth direction

Fix \(\eta>0\). The smooth family with primitive \(\alpha_d+t\ell_\eta\) and field defined by \(\iota_{K_{d,t}}v=\omega_d+t\xi_\eta\) satisfies the [global primitive theorem][gauge]. At \((0,0)\), the radial primitive gives a strict transverse quadratic minimum of its evaluation along the single nondegenerate orbit and is strictly positive elsewhere. This is the [critical-rim bound][rim], carried by the oriented affine scaling and the positive time normalization. The family is smooth on all of \(H\) because the actual matching is smooth, and its boundary two-form stays nonvanishing for small \((d,t)\).

Let \(A(d,t)\) be the normalized action of its continued simple orbit \(\gamma_{d,t}\). This is smooth in the parameters. Differentiating the integral with respect to \(t\) gives the explicit derivative of the primitive, an exact term, and a term pairing the variation vector with the orbit tangent via \(d(\alpha_d+t\ell_\eta)\). The exact term has zero integral and the pairing vanishes because the tangent is characteristic. At the base this gives \(\partial_tA(0,0)=L_\eta>0\).

For fixed \(\sigma>0\) take \(t_d=(\pi a_\lambda/L_\eta+\sigma)d^2\). Smoothness and the unperturbed action give \(A(d,t_d)=\sigma L_\eta d^2+o(d^2)>0\) for all sufficiently small nonzero \(d\). E32 gives one exact gauge correction of \(\alpha_d+t_d\ell_\eta\) with its evaluation bounded below by the continued orbit's time-mean action on all of \(H\). This mean has the positive sign of \(A(d,t_d)\). Hence the corrected primitive is positive contact and its differential differs from \(\omega_d\) by exactly \(t_d\xi_\eta\). It follows that
\[
 \limsup_{d\to0}\frac{\Delta(d)}{d^2}
 \le (\pi a_\lambda/L_\eta+\sigma)n_\eta.
\]
First take \(d\to0\) with \(\eta,\sigma\) fixed, then take \(\sigma\downarrow0\) and \(\eta\downarrow0\). This gives the upper bound \(a_\lambda/2\). Each application of E32 uses a fixed smooth direction, with its own perturbation radius. [Global primitive theorem][gauge]

## Lower bound with sup-comass control

Fix small \(d\ne0\). For any smooth competitor \(\ell\), put \(\xi=d\ell-\omega_d\) and \(\delta=\|\xi\|_{\infty,\mathrm{comass}}\). Let \(\widehat K\) be defined by \(\iota_{\widehat K}v=d\ell\). In the round three-metric, contraction with the volume identifies vector norm with two-form comass, so \(\|\widehat K-K_d\|_\infty=\delta\).

Use the fixed transverse chart \(\Psi(\theta,y)=(\sqrt{1-|y|^2}\,e^{i\theta},y)\), and write \(y_d(\theta)\) for the continued reference graph, with \(\|y_d\|_{C^1}\le C_d|d|\) from E30 and the affine parametrization. On a fixed small chart about \(\gamma_0\) and a closed small \(d\)-interval, \(K_d\) has angular speed uniformly bounded below. For small \(\delta\), the speed of \(\widehat K\) remains positive there. Dividing the normal equations by their angular speeds gives right sides \(G_d,\widehat G\) in \(\theta\), with \(\|\widehat G-G_d\|_\infty\le C_F\delta\) and \(\|D_yG_d\|_\infty\le M\). The constants use only the fixed chart and reference form.

Here is the return estimate used from E38. Center the section at \(x_d=y_d(0)\) and choose a fixed small section disk on which the reference flow stays strictly inside the chart for \(0\le\theta\le2\pi\), uniformly in \(d\). With the same section starting point, Grönwall using \(G_d\) gives trajectory error at most \(C_P\delta\), where \(C_P=C_F\int_0^{2\pi}e^{M s}ds\). For small \(\delta\) this estimate also keeps the perturbed solution inside the chart for the entire circuit. Consequently the perturbed return \(\widehat P\) differs uniformly from \(P_d\) by at most \(C_P\delta\). With \(T_d=D P_d(x_d)-I\), choose \(m>0\) a uniform lower bound for the least singular value of \(T_d\). Smoothness of the original return gives a fixed radius on which
\[
 |P_d(x_d+x)-(x_d+x)-T_d x|\le \tfrac12 m |x|.
\]
For \(0<\delta\) small enough, the continuous map \(x\mapsto x-T_d^{-1}(\widehat P(x_d+x)-(x_d+x))\) maps the section disk \(|x|\le 4C_P\delta/m\) into itself. Indeed its norm is at most \(|x|/2+C_P\delta/m\). Brouwer's theorem gives a perturbed fixed point there. Its positively oriented closed angular graph \(\widehat y\) satisfies
\[
 \|\widehat y-y_d\|_\infty\le C_Y\delta,\qquad
 \|\widehat y'-y_d'\|_\infty\le (C_F+M C_Y)\delta,
 \qquad
 C_Y=C_P+4e^{2\pi M}C_P/m .
\]
The first estimate follows by Grönwall and the section displacement bound. The second follows directly by subtracting the angular ODEs. The return error and graph bounds use no derivatives of \(\widehat G\). [Predecessor sup-norm return proof][distance]

Let \(e=\widehat y-y_d\). Interpolate from the reference to the perturbed graph through \(y_s=y_d+s e\) with the orientation \(ds\wedge d\theta\). For the pullback \(\Omega_d=\Psi^*\omega_d\),
\[
 \Omega_d(\theta,y_d)\big((0,e),(1,y_d')\big)=0
\]
because \((1,y_d')\) is characteristic. On the strip, the first vector still has size \(O(\delta)\), the \(y\) argument changes by \(O(\delta)\), and the second vector changes by \(O(\delta)\). A first derivative bound on \(\Omega_d\), together with a bound on \(\Omega_d\) itself, therefore bounds the strip integral of the reference form by \(C\delta^2\). This yields
\[
 \left|\int_{\widehat\gamma}\alpha_d-\int_{\gamma_d}\alpha_d\right|\le C\delta^2.
\]
Separately, the graph strip from \(\gamma_0\) to \(\widehat\gamma\) has round area at most \(C(|d|+\delta)\). Its normal displacement is bounded by \(C_d|d|+C_Y\delta\), the angular graph tangents are uniformly bounded, and \(D\Psi\) is bounded on the fixed chart. Append it to the round hemisphere bounding \(\gamma_0\) and apply Stokes to \(\ell-\alpha_d\). This gives
\[
 \left|\int_{\widehat\gamma}(\ell-\alpha_d)\right|\le \big(2\pi+C(|d|+\delta)\big)\delta .
\]
The two \(C\)'s may be enlarged to cover the original parameter interval. These are parametrized integrals on piecewise smooth chains. For a positive contact competitor, \(\ell(\widehat K)v=\ell\wedge d\ell>0\) gives positive action on this oriented orbit. Combining the bounds yields
\[
 0<\int_{\widehat\gamma}\ell
 \le -\pi a_\lambda d^2+O(d^4)+2\pi\delta+C(|d|\delta+\delta^2).
\]
For \(\delta=0\), the original orbit itself gives the contradiction at small nonzero \(d\).

The upper construction with any one fixed \(\eta,\sigma\) supplies \(\Delta(d)\le C_U d^2\) with \(C_U\) fixed. For each small \(d\), take competitors arbitrarily close to the infimum with \(\delta\le (1+C_U)d^2\). The last inequality implies \(2\pi\delta\ge\pi a_\lambda d^2-O(|d|^3)\) with a constant independent of those competitors. Passing to the infimum gives \(\Delta(d)\ge (a_\lambda/2)d^2-O(|d|^3)\) and the claimed sharp asymptotic. The strip estimates and all sufficiently-small restrictions are for the fixed input. Positivity concerns contact differentials on this parametrized boundary, and the metric used for the cost is the fixed unit round metric.

[request]: ../research-progress/handoffs/REQUEST_E39_E42_SHARP_PERIOD_COST_20261129.md
[round]: ../research-progress/REGISTER.md
[return]: E30_TRANSLATED_CRITICAL_RETURN_20261129.md
[replay]: ../reviews/E31_TRANSLATED_RETURN_REPLAY_20261129.md
[rim]: E28_CRITICAL_PRIMITIVE_20261129.md
[gauge]: E32_GLOBAL_PRIMITIVE_20261129.md
[distance]: ../reviews/E38_DISTANCE_REPLAY_20261129.md
