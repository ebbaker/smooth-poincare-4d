# LCP-E30 · Translated critical return in the original matching

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request][request] specifies bounded GPT-6.2 Sol/ultra. Actual serving model and effort are unavailable. Working input `7d7a0b949290` plus [E13][shift], [E28][rim], [E29][outward] and [round 17][round]. Gerig's Example 1.7 fixes the original core and end, and Taubes's equations (2.6) and (2.7) fix the first annular matching. All statements use one fixed genuine matching, its original complex orientation and Euclidean outward volume, and one finite \(\lambda\ge100\). [Gerig, Example 1.7][gerig] · [Taubes, §2][taubes]

**Result.** The centered critical orbit has negative real transverse multipliers \(-e^{\pm 2\pi\sqrt{2\lambda^2-49/4}}\). It continues to a simple characteristic on the translated spheres. Its normalized signed action has expansion
\[
 \mathcal A(d,h)=\pi h-\pi\left(1+\frac{4}{2\lambda^2-12}\right)d^2
          +O\bigl(h^2+|h|d^2+d^4\bigr).
\]
The same-radius orbit has negative action for every sufficiently small nonzero \(d\). On this branch the unique zero-action radius tuning is smooth and even, with \(h(d)=(1+4/(2\lambda^2-12))d^2+O(d^4)\). The tuned orbit visits both sides of the actual flat matching seam.

## Characteristic field in the forward angular chart

Use \(R=\sqrt2\), \(s=\sqrt{2+h}\), \(W=u+iv\) and \(Z=r e^{i\theta}\) where
\[
 r^2=s^2-|W-d|^2,\qquad Q=r^2+|W|^2=2+h+2du-d^2,
 \qquad a=r^2-|W|^2-1.
\]
The ambient form pulled back by \((Z,W)\mapsto(\sqrt\epsilon Z,\sqrt\epsilon W)\) is \(\kappa\epsilon^2\omega\) on this region, with \(\kappa=T^{-1}>0\) and
\[
 \omega=a\sigma+\operatorname{Re}(i M\,dZ\wedge dW)+d(b\alpha_{\rm std}),
 \quad M=\lambda W-\bar Z\bar W,\quad b=b(Q)=\epsilon^{-1}\beta(Q/2),
 \quad \alpha_{\rm std}=\tfrac12\iota_E\sigma,\quad \sigma=dA_Z+dA_W.
\]
Here \(E\) is the ambient Euler field. The smooth \(b\) vanishes for \(Q\le2\), with every derivative zero at \(Q=2\). The coordinate boundary volume is \(\nu=s\,d\theta\wedge du\wedge dv\). Indeed, with \(p=|Z|^2+|W-d|^2\), ambient volume is \(dp\wedge d\theta\wedge du\wedge dv/2\), and the outward Euclidean unit normal evaluates \(dp\) to \(2s\). The normalized field \(X\) satisfies \(\iota_X\nu=\omega|_{TH}\). For the self-dual tensor \((a+b)\sigma+\operatorname{Re}(iM\,dZ\wedge dW)\), use its normal contraction. The remaining pullback term is
\[
 d_H b\wedge\alpha_{\rm std}|_{TH}
 =d\,b'(Q)\bigl(r^2du\wedge d\theta+u\,du\wedge dv\bigr).
\]
In the normalized time of \(X\), the resulting exact equations are
\[
 \begin{aligned}
 f=\dot\theta&=\frac1s\left(a+b+du-|W|^2
       +\frac{\lambda}{r}\operatorname{Re}\bigl(e^{i\theta}(W^2-dW)\bigr)+du\,b'\right),\\
 g=\dot W&=\frac1s\left(-i\lambda r e^{-i\theta}\bar W+i r^2W
       +i(a+b)(W-d)-i d r^2 b'\right).
 \end{aligned}
\]
In particular, the \(b'\) contributions have opposite signs in the real angular and imaginary transverse components. They are retained in the equation \(W'=F(\theta,W,d,h)=g/f\) throughout the perturbation region. The pullback physical field is \(\kappa\sqrt\epsilon X\), since the physical surface volume contributes \(\epsilon^{3/2}\). On a forward orbit graph, its physical period is
\[
 \mathcal T(d,h)=\frac1{\kappa\sqrt\epsilon}\int_0^{2\pi}\frac{d\theta}{f(\theta,W_{d,h},d,h)},
 \qquad \mathcal T(0,0)=\frac{2\pi R}{\kappa\sqrt\epsilon}.
\]
The physical action and time-mean action are \(\kappa\epsilon^2\mathcal A\) and \(\kappa\epsilon^2\mathcal A/\mathcal T\), respectively.

The spheres are actual boundaries. Near the centered sphere, the map \(x\mapsto(s/R)x+d e_W\) gives the affine translation and dilation, where \(e_W\) is the real \(W\) direction. Extend it by writing \(x\mapsto x+\chi(Q)((s/R-1)x+d e_W)\), with a fixed smooth radial \(0\le\chi\le1\) equal to one near \(Q=2\), supported in a chart annulus disjoint from the zeros, cap and pole. For sufficiently small parameters the derivative of the displacement has sup norm below \(1/2\), giving an ambient diffeomorphism by the Lipschitz bound and properness. Its bounded side is the ball \(|Z|^2+|W-d|^2\le2+h\). The form \(\omega\) is evaluated on the actual translated spheres in the original coordinates. [Original markings][marking]

## Linear return and first-order displacement

At \(d=h=W=0\) one has \(r=s=R\), \(f=1/R\), and \(g=0\). Set \(k=R\lambda\), \(m=7/2\), and \(\gamma=\sqrt{k^2-m^2}\). The first variation of the angular equation is
\[
 W'=3iW-ik e^{-i\theta}\bar W-id.
\]
The substitution \(W=e^{-i\theta/2}Y\) sends the homogeneous part to \(Y'=imY-ik\bar Y\), the real matrix
\[
 C=\begin{pmatrix}0&-(k+m)\\m-k&0\end{pmatrix},\qquad C^2=\gamma^2 I.
\]
On the section \(\theta=0\), the forward derivative of the return map is \(-e^{2\pi C}\). The minus sign is the rotation accrued by the transverse frame over one angular circuit. The multipliers are \(-e^{\pm2\pi\gamma}\). The corresponding growth and decay rates per unit physical time at the centered orbit are \(\pm\gamma\kappa\sqrt\epsilon/R\).

The periodic first variation \(V=\partial_dW_{d,h}|_0\) is
\[
 V(\theta)=c+q e^{-i\theta},\qquad
 c=-\frac4{k^2-12},\qquad q=-\frac{k}{k^2-12}.
\]
The equations for the constant and first harmonic are \(3c-kq=1\) and \(4q-kc=0\). Uniqueness follows from the absence of multiplier one. The \(h\) derivative of \(W\) at zero vanishes. The exact matching is invariant under \((Z,W)\mapsto(Z,-W)\), which exchanges \(d\) and \(-d\), and \(W=0\) is an exact orbit on each centered level. Local uniqueness thus gives \(W_{-d,h}=-W_{d,h}\) and
\[
 W_{d,h}(\theta)=dV(\theta)+O(|dh|+|d|^3).
\]
The estimate holds in \(C^1\) in angle by the smooth graph equation. The forward graph closes on its first \(2\pi\) circuit and is simple. Each return preserves the transverse density \(s f\,du\wedge dv\) on its domain, since the flow preserves the closed boundary two-form and its contraction with \(X\) vanishes. Its derivative has determinant one at the continued fixed point. The negative real hyperbolic pair persists on a sufficiently small domain as quantified below.

## Action and the zero-action radius

Use the normalized primitive
\[
 \alpha=\iota_E\left(A\sigma+\operatorname{Re}(iN\,dZ\wedge dW)\right)+b\alpha_{\rm std},
 \quad A=(r^2-|W|^2-2)/4,\quad N=\lambda W/3-\bar Z\bar W/4 .
\]
The ambient expression uses \(|Z|\) in place of \(r\). This is E28's radial primitive with the actual shell term. Integrating along the angular graph defines \(\mathcal A\). Every primitive gives the same orbit action on the sphere by \(H^1(S^3;\mathbb R)=0\). At \(d=0\) the exact expression is
\[
 \mathcal A(0,h)=\pi(2+h)\bigl(h/2+b(2+h)\bigr),
 \qquad \partial_h\mathcal A(0,0)=\pi .
\]
At \(h=0\), one has \(r^2=2+d^2(-1+2\operatorname{Re}V-|V|^2)+O(d^4)\). For the coefficient of \(d^2\) in the action integrand, the pure term is \(-1/2+\operatorname{Re}V-|V|^2\). The mixed term is
\[
 \operatorname{Re}\left[iR e^{i\theta}
        \left(\lambda V/3-(R/4)e^{-i\theta}\bar V\right)(V'-iV)\right].
\]
Its angular mean is \(k c q-(c^2+2q^2)/2\). The full mean is
\(-1/2+c-3c^2/2-2q^2+kcq=-1/2+c/2\), using the equations for \(c,q\). The flat shell term has zero Taylor coefficient at this order. The action is even in \(d\), since the matching symmetry preserves the oriented graph and the primitive. Writing \(a_\lambda=1-c\), the normalized Hessian is \(\partial_{dd}\mathcal A(0,0)=-2\pi a_\lambda\). The physical action derivatives with respect to \(d,h\) are obtained by multiplying the normalized derivatives by \(\kappa\epsilon^2\). In terms of physical radius \(\sqrt\epsilon s\), the positive derivative at the critical radius is \(2\pi R\kappa\epsilon^{3/2}\). Since \(\mathcal T\) is smooth, positive and even in \(d\), the time-mean action has the expansion
\[
 \frac{\kappa\epsilon^2\mathcal A(d,h)}{\mathcal T(d,h)}
 =\frac{\kappa^2\epsilon^{5/2}}{2R}\left[h-a_\lambda d^2+O\bigl(h^2+|h|d^2+d^4\bigr)\right].
\]
For small \(d\ne0\), the same-radius graph lies strictly inside \(Q=2\), since \(Q-2=d^2(2\operatorname{Re}V-1)+O(d^4)\) and \(\|V\|_\infty<1/2\). Its negative time-mean action obstructs strict outward action positivity on this sphere. For the tuned graph, the corresponding expansion is \(Q-2=d^2(c+2q\cos\theta)+O(d^4)\). This leading profile has two simple zeros and takes both signs, because \(2|q|>|c|\). The \(C^1\) expansion gives two actual crossings for sufficiently small nonzero \(d\). The smooth matching and its tangential derivative therefore enter the exact tuned equation even though all their jets at the centered orbit vanish.

## Bounds from the fixed matching

The following suprema and radii give one sufficient regime. Use the norm \(|W|+|p|_1\) with \(p=(d,h)\), and put \(K_t=\{(\theta,W,p):\theta\in\mathbb R/2\pi\mathbb Z,\ |W|+|p|_1\le t\}\). On \(K_{1/32}\) the exact formulas have \(r>1\) and \(15/8<Q<17/8\), inside the stated core and first shell. Set
\[
 M_f=1+\sup_{K_{1/32}}\|D_{W,p}f\|,\qquad
 t=\min\{1/32,1/(4RM_f)\},\qquad
 M_j=1+\sup_{K_t}\|D^j_{W,p}F\|\quad(1\le j\le4).
\]
Then \(f\ge3/(4R)\) on \(K_t\). A periodic continuous forcing in \(\partial_\theta-(3i,\cdot-ik e^{-i\theta}\overline{\cdot})\) becomes antiperiodic in the rotated frame. The stable projection integrates its forcing from \(-\infty\) to \(\theta\) against \(e^{-\gamma(\theta-t')}\), and the unstable projection integrates from \(\theta\) to \(\infty\) against \(-e^{-\gamma(t'-\theta)}\). These integrals give the periodic inverse \(\mathcal G\) after rotating back. The two projections \((I\pm C/\gamma)/2\) each have norm \(k/\gamma\), by their rank-one matrix norms. Therefore
\[
 \|\mathcal G\|_{C^0\to C^0}\le G:=\frac{2k}{\gamma^2}<\frac1{70}\qquad(\lambda\ge100).
\]
Let \(L_\theta W=3iW-ik e^{-i\theta}\bar W\). With
\[
 \rho=\min\{t/2,1/(8GM_2)\},\qquad \delta=\min\{\rho,\rho/(4GM_1)\},
 \qquad \ell=2GM_2\rho\le1/4,
\]
the map \(W\mapsto\mathcal G(F-L_\theta W)\) on the periodic sup-norm ball \(\|W\|_\infty\le\rho\) has Lipschitz constant at most \(\ell\) for \(|p|_1\le\delta\). Its value at zero has norm at most \(GM_1|p|_1\le\rho/4\). The unique fixed point lies in \(\|W\|_\infty\le\rho/2\), and \(\|W\|_\infty\le B_1|p|_1\) with \(B_1=GM_1/(1-\ell)\). In particular the local return is defined on initial conditions within \(\rho e^{-2\pi M_1}/4\) of the graph at \(\theta=0\), by the angular ODE and Grönwall. Variation of the linearized ODE gives
\[
 \|DP_p-DP_0\|\le 2\pi e^{2\pi M_1}M_2(1+B_1)|p|_1
\]
at the fixed points. To preserve trace below \(-2\), it suffices to require
\[
 |p|_1\le r_{\rm hyp}:=\frac{\cosh(2\pi\gamma)-1}
 {4\pi e^{2\pi M_1}(1+M_2(1+B_1))}.
\]
The determinant-one property and the trace then give two distinct negative reciprocal multipliers.

The implicit derivative inverse has norm at most \(1/(1-\ell)\). For explicit derivative bounds set \(L=G/(1-\ell)\), \(U=1+B_1\) and
\[
 \begin{aligned}
 B_2&=LM_2U^2,\\
 B_3&=L(M_3U^3+3M_2B_2U),\\
 B_4&=L(M_4U^4+6M_3B_2U^2+M_2(4B_3U+3B_2^2)).
 \end{aligned}
\]
These bound the sup norms of parameter derivatives of the graph. They follow by differentiating the fixed-point equation and collecting the terms with at least two derivatives on \(F\). For the sum of the sup norms of the graph and its angular derivative, use the corresponding constants
\[
 E_2=(1+M_1)B_2+M_2U^2,
 \qquad
 E_3=(1+M_1)B_3+M_3U^3+3M_2B_2U,
\]
by differentiating \(W'=F\) in parameters. The \(C^1\) norm of the graph remainder is at most \(E_2|dh|+E_3|d|^3/6\).

For the action use the smooth function on \(K_t\)
\[
 j(\theta,W,p)=\alpha_{Z,W}\left(iZ+e^{i\theta}D_W r[F],\,F\right),
 \qquad J_i=\sup_{K_t}\|D^i_{W,p}j\|\quad(1\le i\le4).
\]
The argument of \(\alpha\) is the angular tangent to the graph. Supremum bounds on the second through fourth derivatives of \(\mathcal A\) for \(|p|_1\le\delta/2\) are
\[
 \begin{aligned}
 D_2&=2\pi(J_2 U^2+J_1 B_2),\\
 D_3&=2\pi(J_3 U^3+3J_2 B_2 U+J_1 B_3),\\
 D_4&=2\pi\bigl(J_4 U^4+6J_3 B_2 U^2+J_2(4B_3 U+3B_2^2)+J_1 B_4\bigr).
 \end{aligned}
\]
Taylor expansion in \(d\) at fixed \(h\), using evenness, and the expansion in \(h\) at \(d=0\), bound the absolute action remainder by \(C_2 h^2+C_3|h|d^2+C_4 d^4\), where \(C_2=D_2/2\), \(C_3=D_3/2\) and \(C_4=D_4/24\).

Choose \(r_*\le\min\{\delta/2,r_{\rm hyp},\pi/(2(1+D_2))\}\). To include the ambient transport on this radius, also require \(r_*\le1/[4(1+M_\chi)]\), where \(M_\chi=\sup\|\nabla(\chi(Q))\|\) on the fixed chart annulus with \(\chi\) supported in \(Q<9/4\). Indeed \(|s/R-1|\le |h|/2\) and \(|x|\le3/2\) in its support, which bound the derivative of the displacement by \((1+M_\chi)|p|_1\). Then \(\partial_h\mathcal A\ge\pi/2\) on \(|p|_1\le r_*\). Put \(H=4C_2a_\lambda^2+2C_3a_\lambda+C_4\) and take
\[
 0<|d|\le\min\left\{r_*/2,\sqrt{r_*/(4a_\lambda)},\sqrt{\pi a_\lambda/(2(1+H))}\right\}.
\]
The interval \(0\le h\le2a_\lambda d^2\) is in the allowed diamond. Its endpoint actions have opposite strict signs, by the Taylor bound. Thus it contains one root, unique throughout the allowed \(h\) interval of the diamond by monotonicity. The implicit function theorem gives smoothness and the symmetry gives evenness. At the root the Taylor bound yields \(|h(d)-a_\lambda d^2|\le H|d|^4/\pi\).

For the same-radius graph the sup norm error in \((Q-2)/d^2\) is at most \(E_3d^2/3\), so \(E_3d^2/3<(1-2\|V\|_\infty)/2\) keeps it inside the core. On the tuned graph the \(C^1\) error in \((Q-2)/d^2\) is at most \((H/\pi+4a_\lambda E_2+E_3/3)d^2\). Requiring this to be below \((|q|-|c|)/2\) ensures exactly two crossings. On \(|\cos\theta|\ge1/2\) the leading profile is bounded away from zero by \(|q|-|c|\), and on each intervening interval its derivative has size at least \(\sqrt3|q|\) with a fixed sign.

The base coefficients, inverse bound \(G\), action derivatives and relative radius coefficient are evaluated expressions. The compact suprema \(M_f,M_j,J_i,M_\chi\) remain measurements of the chosen cutoff, \(\epsilon\), finite \(\lambda\), and ambient transport. They are finite on the indicated boxes and give a positive radius for each such input. The resulting radius and remainder constants depend on that input. The mathematical result is the return and action of one marked orbit on actual smooth spheres for that matching.

[request]: ../research-progress/handoffs/REQUEST_E30_E31_TRANSLATED_CRITICAL_RETURN_20261129.md
[round]: ../research-progress/REGISTER.md#third-session--b21-before-the-translated-critical-return
[shift]: E13_SHIFTED_RETURN_20261129.md
[rim]: E28_CRITICAL_PRIMITIVE_20261129.md
[outward]: ../reviews/E29_OUTWARD_REPAIR_REPLAY_20261129.md
[marking]: E01_MARKED_SCALE_20261129.md
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3
