# LCP-E22 · One controlled death in the original first matching shell

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen E22 request][request] specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Input checkout `7d7a0b949290` with the uncommitted [B16 decision][register]. The physical coordinates, signed end residue and cap are those of the [marked Gerig control][marking]. The proof uses Gerig's Example 1.7 and Taubes's original polynomial and first-shell matching.

**Result.** On the genuine matched Gerig control, with \(R_G/\sqrt\epsilon\ge100\) and \(0<\epsilon<1\) in the original small-parameter regime, there is a smooth exact relative path of closed forms. Its sole zero circle remains transverse as it contracts and dies at \(t=\epsilon\); every later form is symplectic. The path uses the same cutoff, matching factor and cap. Its correction is supported within radius \(2\sqrt\epsilon\) in physical coordinates. The proof accommodates arbitrarily steep fixed cutoffs for which the starting matching is genuine.

## The path in physical coordinates

Work on complex-oriented \(\mathbb C^2\) with \(z=x+iy\), \(w=u+iv\), \(q=|z|^2+|w|^2\) and \(\delta=\sqrt{2\epsilon}\). Use the Euclidean volume \(dV=dx\wedge dy\wedge du\wedge dv\) and the standard form and primitive
\[
 \sigma=dx\wedge dy+du\wedge dv,
 \qquad \alpha_{\rm std}=\tfrac12(x\,dy-y\,dx+u\,dv-v\,du),
 \qquad d\alpha_{\rm std}=\sigma.
\]
Let \(\mu_G=(-\epsilon+|z|^2-|w|^2)\sigma+\operatorname{Re}(iM\,dz\wedge dw)\), where \(M=R_Gw-\bar z\bar w\). Write \(B(q)=\beta(q/\delta^2)\) for the actual smooth monotone cutoff, zero for \(q\le\delta^2\) and one for \(q\ge2\delta^2\). The initial matched form \(\Omega_G\) is \(\kappa(\mu_G+d(B\alpha_{\rm std}))\) throughout the core and first shell, with the fixed positive \(\kappa=T^{-1}\). Its later shells agree with the chosen standard end. [Gerig, Example 1.7, arXiv v3, p. 3][gerig] · [Taubes, §2, (2.2), (2.5)–(2.7) and (2.16)][taubes]

For \(t\in[0,1]\) use the fixed compactly supported primitive correction
\[
 \Omega_t=\Omega_G+t\kappa\,d((1-B)\alpha_{\rm std}).
\]
Within radius \(2\sqrt\epsilon\) this is \(\kappa(\mu_G+d(b_t\alpha_{\rm std}))\), where \(b_t=t+(1-t)B\). The correction extends by zero with every jet at the first plateau of \(B\). The initial form and all its jets are preserved on and beyond that seam, and the exact path preserves the marked pole chart, signed end residue, cap germ and cohomology class. Its support and smoothness hold uniformly in \(t\).

## The square throughout the first shell

Put
\[
 A_t=|z|^2-|w|^2-\epsilon+b_t,
 \qquad c_t=q\,\partial_q b_t=(1-t)c_0,
 \qquad c_0=qB'(q),\qquad K=|M|^2.
\]
The form divided by \(\kappa\) is \(A_t\sigma+\operatorname{Re}(iM\,dz\wedge dw)+(\partial_qb_t)\,dq\wedge\alpha_{\rm std}\). The last tensor before multiplying by its coefficient is decomposable and has complex type \((1,1)\): for the position vector \(p\) and the standard complex structure \(J\), it is \(p^\flat\wedge(Jp)^\flat\). In a unitary frame with \(p=(\sqrt q,0)\) it equals \(q\,dx\wedge dy\). Its wedge with the mixed \((2,0)+(0,2)\) term vanishes, and its wedge with \(\sigma\) is \(q\,dV\). The mixed term has square \(2K\,dV\) and wedges to zero with \(\sigma\). Thus
\[
 \boxed{\displaystyle \Omega_t^2=2\kappa^2\bigl(A_t^2+c_tA_t+K\bigr)dV.}
\]
This is computed directly from the defining forms. The accessible text extraction of Taubes's (2.8) shows an additional cutoff derivative in the mixed factor. Wedge type in (2.2), (2.6) and (2.7) forces the cutoff derivative contribution to the square to be precisely the displayed \(c_tA_t\) term.

On the active shell \(2\epsilon\le q\le4\epsilon\), \(|z|\le2\sqrt\epsilon\), so
\[
 K\ge (R_G-|z|)^2|w|^2\ge9604\epsilon|w|^2.
\]
In particular \(w\ne0\) implies \(K>0\). For \(w=0\), \(A_t\ge q-\epsilon\ge\epsilon\) and the square is strictly positive. For \(w\ne0\) and \(A_t\ge0\), the square is strictly positive since \(c_t\ge0\).

It remains to take \(A_t<0\). Because \(A_t=A_0+t(1-B)\), write \(m=-A_0>0\) and \(j=-A_t\in(0,m]\). Then \(A_t^2+c_tA_t\ge j^2-c_0j\). If \(c_0\ge2m\), the function \(j^2-c_0j\) is decreasing on \([0,m]\), hence
\[
 A_t^2+c_tA_t+K\ \ge\ m^2-c_0m+K\ >\ 0
\]
by the genuine initial shell positivity at that point. This covers the large derivative case using the original form. If \(c_0<2m\), one has \(j^2-c_0j\ge-c_0^2/4>-m^2\). In the active shell,
\[
 m=\epsilon+2|w|^2-q-B\le 2|w|^2,
 \qquad m\le\epsilon+|w|^2\le5\epsilon.
\]
Thus \(m^2\le10\epsilon|w|^2<K\), proving strict positivity in this case as well.

For a fixed \(\beta\), a sufficient initial-shell bound can also be read directly from the square. At \(A_0<0\) the potential loss \(c_0m\) is at most \(4\|\beta'\|_\infty|w|^2\), since \(c_0\le2\|\beta'\|_\infty\). Therefore \((R_G-2\sqrt\epsilon)^2>4\|\beta'\|_\infty\), with \(R_G>2\sqrt\epsilon\), suffices for initial positivity throughout the first transition. The proof above uses actual initial positivity and requires no numerical bound on \(\|\beta'\|_\infty\). The requirement \(R_G/\sqrt\epsilon\ge100\) is a sufficient condition for the path within genuine matchings.

## The death and its jets

In \(q\le2\epsilon\), \(B=0\), so the core form is exactly the original Taubes polynomial with its birth parameter replaced by \(\epsilon-t\). In the Euclidean self-dual basis \(\sigma,-dx\wedge dv-dy\wedge du,-dx\wedge du+dy\wedge dv\), its coefficients divided by \(\kappa\) are \((|z|^2-|w|^2+t-\epsilon,\operatorname{Re}M,\operatorname{Im}M)\). In the core \(|z|<R_G\), so \(M=0\) if and only if \(w=0\). It follows that the zero set in a slice is \(\{w=0,|z|=\sqrt{\epsilon-t}\}\) for \(0\le t<\epsilon\), is only the origin at \(t=\epsilon\), and is empty for \(t>\epsilon\). Away from these zeros the square in the core is strictly positive.

Along every circle before the death, the radial spatial derivative of the first coefficient is \(2\sqrt{\epsilon-t}>0\). The real linear map on the \(w\) normal plane is \(w\mapsto R_Gw-\bar z\bar w\) with determinant \(R_G^2-|z|^2>0\). The spatial derivative therefore has rank three with Euclidean self-dual image, a positive subspace for the wedge pairing. The normal twist persists along the smooth family of circles from the initial twisted circle in the marked model. At the event the spatial derivative has rank two, with mixed coefficients \((R_Gu,R_Gv)\) to first order, and \(\partial_tA_t=1\) yields rank three for the spacetime derivative. The exact spacetime zero surface near the event is \(\{w=0,\ t=\epsilon-|z|^2\}\). Time on this surface has a nondegenerate maximum at the origin with Hessian \(-2I\). These are the exact jets of the reversed birth and give one standard local death. The already matched exterior is symplectic throughout the path. [Taubes, §2, (2.2)–(2.5)][taubes] · [Gerig, Example 1.7][gerig]

## Required ambient collar

Let \(q_b=\delta^2\inf\{s:\beta(s)=1\}\), so \(\delta^2<q_b\le2\delta^2\). For this prescribed correction and each \(t>0\), the support is exactly the closed radius-\(\sqrt{q_b}\) ball. For \(0<q<q_b\), restriction of the correction to the complex line orthogonal to \(p,Jp\) is \(t\kappa(1-B)\sigma\) on that line, and at \(q=0\) the correction is \(t\kappa\sigma\). The shell beyond the raw core has required radial width \(\sqrt{q_b}-\delta\le(2-\sqrt2)\sqrt\epsilon\). The later matching shells can be included in the already symplectic exterior.

On a smooth oriented ambient manifold, an orientation-preserving chart containing this closed ball in its interior and identifying the initial closed form there with this exact raw core and first-shell model suffices. The flat correction extends by zero through the chart and the family removes the single local circle, with the original geometry of the complement fixed. If the local circle exhausts the ambient zeros, the endpoint is symplectic globally. For a marked pole and cap away from the support the same relative conclusion applies. Supplying this full initial core and shell for a last circle on an arbitrary smooth homotopy sphere is the remaining existence hypothesis for this route. [Marked pole and residue][marking] · [Scope of the fixed-core tests][symmetric]

[request]: ../research-progress/handoffs/REQUEST_E22_E23_FIRST_SHELL_DEATH_20261129.md
[register]: ../research-progress/REGISTER.md
[marking]: E01_MARKED_SCALE_20261129.md
[symmetric]: E10_GERIG_BALLS_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf
