# LCP action steps and full-boundary graph replay

30 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request][request] assigns bounded independent E work with Sol 6.2/ultra. Actual serving model and effort are unavailable. Checkout `4ff25d1426b5`, with the working request and lead refinement. This replay uses [E28][rim] for the centered margin, [E30][translated] for the quantified orbit continuation, and [E32][primitive] and [E33][primitive-replay] for the first gauge. The trial-loop proof reuses the centered margin and the first variation of the field. The half-step coefficients were recomputed and agree with the [producer's derivation][producer].

The positive sphere has a raw adverse step below \(-64U\) and a certified full-graph cycle mean of \(3U/8\) at the same physical time step. A separate start on that sphere gives two consecutive adverse steps. The fixed-radius sphere has a true negative periodic orbit. These statements apply to the fixed marked Gerig control.

## The actual boundary field and physical clock

Use the complex orientation and Euclidean boundary volume with the outward normal first. In physical coordinates \((z,w)=\sqrt\epsilon(Z,W)\), the frozen input has \(\epsilon=2^{-60}\), \(R_G=2^{50}\), \(\lambda=R_G/\sqrt\epsilon=2^{80}\), and \(\kappa=T^{-1}=2^{-80}\). Its first-shell profile \(\beta\) is the normalized integral of \(\exp[-1/((t-1)(2-t))]\) on \(1<t<2\), extended flat by its endpoint values. Put \(R=\sqrt2\), \(k=R\lambda\), \(D=k^2-12\), \(c=-4/D\), \(q=-k/D\), \(a=1-c\), and \(\delta=1/(100k)\). Use \(h=Hd^2\) with \(H\in\{0,a+\delta\}\) and the same sufficiently small \(d>0\). In scaled coordinates the sphere is \(|Z|^2+|W-d|^2=s^2=2+h\). The affine identification and the ambient extension in E30 preserve the marked completion as the ball moves. The primary input is Gerig's single-circle completion using the core and inner matching in Taubes §2. [Gerig, Example 1.7][gerig] · [Taubes, (2.2), (2.5)–(2.7)][taubes] · [Actual translation][translated]

Write \(Q=|Z|^2+|W|^2\), \(b(Q)=\epsilon^{-1}\beta(Q/2)\), \(M=\lambda W-\bar Z\bar W\), and \(A_0=|Z|^2-|W|^2-1\). The normalized ambient form and radial primitive are
\[
\begin{aligned}
 \Omega&=(A_0+b)\sigma+\operatorname{Re}(iM\,dZ\wedge dW)+db\wedge\alpha_{\rm std},\\
 \alpha&=\iota_E\{A\sigma+\operatorname{Re}(iN\,dZ\wedge dW)\}+b\alpha_{\rm std},
 \quad A=(A_0-1)/4,\quad N=\lambda W/3-\bar Z\bar W/4.
\end{aligned}
\]
Here \(\sigma=dA_Z+dA_W\), \(E\) is the Euler field and \(\alpha_{\rm std}=\iota_E\sigma/2\). The form is symplectic near the two spheres as can also be checked in the normalized expression. For \(\Theta=A_0+b\), the square divided by twice Euclidean volume is \(\Theta^2+|M|^2+\Theta Qb'\). The form \(dQ\wedge\alpha_{\rm std}\) has type \((1,1)\), so the mixed contribution to the cutoff derivative term vanishes. The profile satisfies \(\sup|\beta'|\le4e^{4/15}<8\) by bounding its denominator integral from below on \([11/8,13/8]\). In \(2\le Q\le4\), the only support of \(b'\), one has \(\Theta\ge-2|W|^2\) and \(b'\le4/\epsilon\). Thus the adverse contribution is at worst \(-32|W|^2/\epsilon\), while \(|M|^2\ge(\lambda-2)^2|W|^2\) there. On \(W=0\) and \(Q>1\), \(\Theta>0\). Taking the whole boundaries in \(1<Q<3\) proves the required local symplecticity.

The normalized field satisfies \(\iota_X\nu=\Omega|_{T H_{d,h}}\) on the whole sphere \(H_{d,h}\). Globally this is an algebraic smooth formula in the tangent bundle with its induced volume \(\nu\). A Cartesian atlas is obtained by solving for each of the four centered real coordinates on the two signs where its magnitude is greater than \(s/3\). At least one coordinate has magnitude at least \(s/2\). The intrinsic formula agrees on all chart overlaps. The field is nowhere zero and its flow is complete on each compact sphere. The local calculations below use \(Z=r e^{i\theta}\) where \(r>0\), and the field on the Cartesian charts supplies trajectories wherever that angle is undefined.

For \(W=u+iv\) the local volume is \(s\,d\theta\wedge du\wedge dv\). This follows from ambient volume \(d(|Z|^2+|W-d|^2)\wedge d\theta\wedge du\wedge dv/2\) and its contraction with the unit normal. The self-dual part of the displayed formula for \(\Omega\), consisting of the first two terms, gives the dual to its contraction with \((Z,W-d)/s\). The last term on the sphere is \(d b'(r^2du\wedge d\theta+u\,du\wedge dv)\), where the first \(d\) is the translation parameter. Hence
\[
\begin{aligned}
 s\dot\theta &= A_0+b+du-|W|^2+(\lambda/r)\operatorname{Re}\bigl(e^{i\theta}(W^2-dW)\bigr)+du b',\\
 s\dot W &= -i\lambda r e^{-i\theta}\bar W+i r^2W+i(A_0+b)(W-d)-i d r^2 b'.
\end{aligned}
\]
Dots here use normalized time. These opposite derivative signs follow from the angular coefficient of \(du\wedge dv\) and the imaginary coefficient of \(d\theta\wedge du\) in the volume contraction. The physical pullbacks are \(\alpha_{\rm phys}=\kappa\epsilon^2\alpha\) and \(K=\kappa\sqrt\epsilon X\) because the physical boundary volume contributes \(\epsilon^{3/2}\). In particular, the step \(\tau=\pi R/(\kappa\sqrt\epsilon)\) takes exactly \(\pi R\) normalized time on either actual boundary. [Matched field and scaling][translated]

## True orbit actions at that time step

At the centered orbit \(\dot\theta=1/R\). Dividing the transverse equation by the angular one gives the linear variation \(W'=3iW-ik e^{-i\theta}\bar W-id\). Rotating the transverse frame by \(W=e^{-i\theta/2}Y\) gives the constant real matrix with first row \((0,-k-7/2)\) and second row \((7/2-k,0)\). Its eigenvalues are \(\pm\sqrt{k^2-49/4}\). The half-turn of the frame makes the two return multipliers negative and different from \(1\). Consequently the local fixed point continues to the true simple orbit. The periodic first variation \(V=c+q e^{-i\theta}\) solves \(3c-kq=1\), \(4q-kc=0\). Along each parameter curve \(h=Hd^2\) the orbit is \(W=dV+O_{C^1}(d^3)\), by smoothness and the symmetry \((Z,W,d)\mapsto(Z,-W,-d)\). The genuine \(b,b'\) are retained in the exact equations. They are flat at \(Q=2\), so they contribute zero Taylor coefficients at the orders used below. For \(h=0\) the true graph stays on the core side, since \((Q-2)/d^2=2\operatorname{Re} V-1+O(d^2)\) and \(\|V\|_\infty<1/2\). [E30 continuation domain and bounds][translated]

For the angular tangent of the true orbit, the radial primitive has density
\[
 j=(A+b/2)(r^2+\operatorname{Im}(\bar W W'))
     +\operatorname{Re}\bigl[iN(ZW'-WZ')\bigr].
\]
Writing \(x=\operatorname{Re} V\), the first summand divided by \(d^2\) has constant term \(H/2-1/2+c-c^2-q^2\) and cosine coefficient \(q-2cq\), from \(H/2-1/2+x-|V|^2\). The mixed summand has leading expression \(\operatorname{Re}[((k/3)e^{i\theta}V-\bar V/2)(c+2q e^{-i\theta})]\), with constant \(kcq-(c^2+2q^2)/2\) and cosine coefficient \(k(c^2+2q^2)/3-3cq/2\). Combining them gives
\[
 j=d^2\left[\frac{H-a}{2}-B\cos\theta\right]+O(d^4),
 \qquad B=\frac{k(k^2-10)}{3D^2}>\frac1{3k}.
\]
The inequality is equivalent to \(14k^2>144\). The same angular density expansion holds on the trial loop \(W=dV\), with its own smooth even remainder. On the true orbit the angular speed additionally gives
\[
 R\dot\theta=1+d^2\left[-\frac12-\frac5D-\frac{36}{D^2}
       +\frac{3H}{4}-\frac{k(k^2+8)}{2D^2}\cos\theta\right]+O(d^4).
\]
Indeed the quadratic speed before substituting \(c,q\) is \(3H/4-1+3x-3|V|^2+(k/2)\operatorname{Re}[e^{i\theta}(V^2-V)]\). Write this simplified polynomial as \(C_0+3H/4+C_1\cos\theta\). Integrating the speed equation in time \(\xi=\kappa\sqrt\epsilon\,t/R\) first gives advance \(\xi+O(d^2)\) for \(0\le\xi\le\pi\). Inserting this into the quadratic term gives \(\Delta-\pi=d^2[\pi(C_0+3H/4)-2C_1\sin\theta]+O(d^4)\), since the quadratic coefficient is Lipschitz in angle. This checks the producer's clock coefficients and the sign of the drift term. [Producer's clock calculation][producer]

For a symbolic enclosure on both curves, choose \(0<d_0<1\) in the E30 smooth orbit domain and the E32 gauge domain. Take \(C_j\) as an upper bound on one twenty-fourth of the fourth \(d\)-derivative of \(j\) on the compact phase and parameter sets, and \(C_t\) as an upper bound on one half the second \(d\)-derivative of \(1/\dot\theta\) there, in absolute value. Parity yields \(|j-d^2 j_2|\le C_j d^4\), where \(j_2=(H-a)/2-B\cos\theta\), and \(|1/\dot\theta-R|\le C_t d^2\). Take \(C_t d^2\le R/4\). The angular advance \(\Delta\) satisfies \(\int_{\theta}^{\theta+\Delta}1/\dot\theta\,d\varphi=\pi R\), so \(\Delta\le4\pi/3\) and \(|\Delta-\pi|\le (4\pi C_t/(3R))d^2\). Thus the physical raw action \(I_\tau\) is enclosed by
\[
 \left|I_\tau(\theta)-\kappa\epsilon^2d^2\left[\frac\pi2(H-a)+2B\sin\theta\right]\right|
 \le \kappa\epsilon^2 C_{\rm step}d^4,\qquad
 C_{\rm step}=\frac{4\pi}3\left(C_j+\frac{C_t}{R}\max_H\|j_2\|_\infty\right).
\]
Impose \(C_{\rm step}d^2\le\delta\), and set \(U=\kappa\epsilon^2\delta d^2\), \(V_-=\kappa\epsilon^2 a d^2\). On \(H=a+\delta\), starting at \(-\pi/2\) gives \(I_\tau<-64U\) and starting at \(+\pi/2\) gives \(I_\tau>67U\). The inequality \(2B/\delta>200/3\) supplies both signs after the error allowance. At fixed radius the bound \(B<1/k\) also makes every phase of the raw half-step negative. The full physical orbit action there is \(-\pi V_-+O(\kappa\epsilon^2 d^4)\). In particular, with \(C_A=C_2(a+\delta)^2+C_3(a+\delta)+C_4\) from E30, the common restriction \(C_A d^2\le\pi\delta/4\) gives action at most \(-3\pi V_-/4\) there and at least \(3\pi U/4\) on the positive sphere. The fixed-radius orbit's invariant time measure has strictly negative mean. An exact gauge preserves this full-period action. The physical orbit periods are in \([3\tau/2,5\tau/2]\). [E30 action remainder][translated]

## Two proofs of the whole-sphere correction inequalities

For the E32 physical correction, write \(f\) for the endpoint function. Its evaluation gives \((\alpha_{\rm phys}+df)(K)\ge c_{d,h}\) everywhere, where \(c_{d,h}\) is the actual orbit action divided by its actual period. The preceding bounds imply \(\tau c_{d,h}\ge3\pi U/10>U/2\) on the positive sphere and \(\tau c_{d,0}\ge-5\pi V_-/6>-4V_-\) at fixed radius. The latter uses the two-sided E30 action bound. The construction and the independent replay control the cutoff annulus and the whole exterior of the tube. [E32][primitive] · [E33][primitive-replay]

For the lead's trial-loop proof use \(y=W-dV(\theta)\) and a fixed small radius \(r_0\). In this chart the normalized primitive along the trial center is \(j^{\rm tr}d\theta+b_i^{\rm tr}dy_i\). Let \(\ell\) be the angular mean of \(j^{\rm tr}\) and put
\[
 f_{\rm tr}=\chi(|y|/r_0)\left[\int_0^\theta(\ell-j^{\rm tr})\,d\varphi-b_i^{\rm tr}(\theta)y_i\right],
\]
Choose a smooth \(\chi\) equal to one on \([0,1]\) and zero on \([7/4,\infty)\), with the whole radius-\(2r_0\) tube inside the chart. Extend the function by zero. The integral is periodic, and on the center \(\widehat\alpha=\alpha+df_{\rm tr}=\ell d\theta\). This gauge is identically zero at \(d=0\) by the explicit centered covector. Write \(S=\widehat\alpha(X)\) and \((\omega,v)=(X^\theta,X^y)|_{y=0}\). Cartan's formula \(dS=\mathcal L_X\widehat\alpha\) gives, in components,
\[
 S|_0=\ell\omega,
 \qquad \partial_{y_j}S|_0=\ell\partial_{y_j}X^\theta|_0+v_i\partial_{y_i}\widehat\alpha_j|_0.
\]
The \(\theta\)-derivative of each \(\widehat\alpha_j(\theta,0)\) vanishes identically. The actual trial defect \(v=\dot W-dV'\dot\theta\) is odd in \(d\) and its linear coefficient vanishes. Thus \(v=O(d^3)\), \(\omega=1/R+O(d^2)\), and \(\ell=(H-a)d^2/2+O(d^4)\). If \(B_0,J_0\) bound \(\|D_y X^\theta\|,\|D_y\widehat\alpha_y\|\) along the centers and \(C_v d^3\) bounds \(|v|\), the gradient norm is at most \(|\ell|B_0+J_0C_v d^3\).

The normalized E28 bound is \(S_0\ge A_G|W|^2\) with \(A_G=R(\lambda^2/4-3/4)>0\). Choose the fixed tube so that \(D_y^2 S_0\ge2m I\) on \(|y|\le r_0\) for some \(m>0\), using the baseline third-derivative supremum and Hessian at the center. Compact \(d\)-derivative suprema on this core tube give \(D_y^2S\ge mI\) for sufficiently small \(d\). Under the fixed-sphere affine identification, the exterior of the moving core tube is contained in \(|W_{\rm initial}|\ge r_0/2\) as soon as \(s/R\le3/2\) and \(d\|1-V\|_\infty\le r_0/4\). The full-sphere supremum of the parameter derivative of the pulled-back \(S\), including the cutoff derivative, gives \(S\ge A_G r_0^2/8\) there upon shrinking \(d_0\). In particular this covers the cutoff transition and the missing-angle region. [Centered margin][rim]

On the core the lower bound is \(S\ge\ell\omega-(|\ell|B_0+J_0C_v d^3)^2/(2m)\), by Taylor at \(y=0\) and completing the square. Choose \(d\) with \(|\ell-(H-a)d^2/2|\le |H-a|d^2/16\), \(3/(4R)\le\omega\le5/(4R)\), and the square loss at most \(|H-a|d^2/(16R)\). These follow from the compact Taylor bounds and, for the loss, the inequality
\[
 d^2\bigl[(9/16)|H-a|B_0+J_0C_v d_0\bigr]^2/(2m)\le |H-a|/(16R).
\]
Require also \(\delta d^2/(4R)\le A_G r_0^2/8\). All restrictions are compatible for one common \(d>0\), taken small enough to satisfy the producer's bounds as well. The positive core gives \(S\ge17\delta d^2/(64R)>\delta d^2/(4R)\), and the negative core gives \(S\ge-49a d^2/(64R)>-a d^2/R\). The exterior bound extends the weaker inequalities \(S_+\ge\delta d^2/(4R)\) and \(S_-\ge-a d^2/R\) globally. With \(f=\kappa\epsilon^2 f_{\rm tr}\) the physical endpoint function, the corrected fixed-step actions satisfy the stronger inequalities \(I_{\tau,+}+f\circ\Phi_\tau-f\ge\pi U/4>U/2\) and \(I_{\tau,-}+f\circ\Phi_\tau-f\ge-\pi V_->-4V_-\). These conclusions use the actual characteristic on each actual sphere.

## All slab edges and returns to a single gate

For the one-cell cover by the whole sphere, the corrected estimates give raw self-edge weights \(U/2-\operatorname{osc} f\) and \(-4V_- -\operatorname{osc} f\) on the two boundaries, using each boundary's own gauge. The actual adverse half-step forces the positive-sphere one-cell weight to be negative. Subdividing by the endpoint function retains the signed endpoint difference in each transition.

For either chosen physical correction, define \(C_i=\{x:iU/8\le f(x)\le(i+1)U/8\}\) and take the nonempty sets. The index set consists of the integers whose closed intervals meet the compact image of \(f\), an interval on the connected sphere. This gives finitely many closed cells, including the whole preimage of each grid value in both incident cells. Cell overlaps occur only for equal or adjacent indices. The graph includes every ordered pair of these cells, self-edges included. When \(x\in C_i\), \(\Phi_\tau x\in C_j\), the signed difference obeys \(f(x)-f(\Phi_\tau x)\ge(i-j-1)U/8\). Hence the raw lower weight on each ordered pair is
\[
 L^+_{ij}=\frac{(3+i-j)U}{8},\qquad
 L^-_{ij}=-4V_-+\frac{(i-j-1)U}{8}.
\]
This includes actual transitions at overlaps, trajectories missing the local section and unused edges of the complete graph. Summing the positive-sphere weights on any cycle cancels \(i-j\), giving exactly \(3U/8\) per step. The invariant action rate is therefore at least \(3U/(8\tau)\), by the finite-cover bound, or directly by summing along a trajectory and integrating. The actual adverse step on the positive sphere belongs to cells whose admissible lower weight is negative, for every choice of endpoint cell on a seam. The fixed-radius sphere's genuine negative invariant time measure decides its sign independently of the coarse negative graph weights. The slab construction is a finite certificate at this scale and uses no convergence hypothesis for repeated refinements. [Finite-cover proposition][cover] · [Karp, cycle mean definition][karp]

If both endpoints of an \(n\)-step segment lie in any set where \(\operatorname{osc} f\le U/8\), then its positive-sphere raw action is at least \(nU/2-U/8\). For actual returns, choose a small transverse disk through the adverse start at phase \(-\pi/2\), with \(\operatorname{osc} f\le U/8\). Shrink it so its starts still have negative raw \(\tau\)-step action. A flow box excludes returns to the disk at sufficiently short positive times. On the remaining compact time interval up to \(\tau/2\), the reference orbit is separated from its starting point by simplicity and its period lower bound. Uniform continuity and a further shrink exclude returns of every disk start throughout that interval. Each actual return to this disk therefore has raw action at least \(\pi U/8-U/8>U/8\), by the trial-loop pointwise margin integrated for at least \(\tau/2\). This tests one gate on the marked positive boundary.

## Two consecutive adverse steps on the positive sphere

Let \(D_{\rm bad}=\{I_\tau<0\}\), \(F=\Phi_\tau\), and \(A_\tau=I_\tau/(\kappa\epsilon^2)\) on the positive sphere. Cartan's formula and \(\iota_Xd\alpha=0\) give \(dA_\tau=F^*\alpha-\alpha\), with \(F\) still taken at the same physical time. For \(\theta_0=1/32\), write \(\theta_j=\theta_0+j\pi\), \(m_*=7/2\), \(\gamma=\sqrt{k^2-m_*^2}\), and
\[
 e=\sqrt{(k+m_*)/(2k)}+i\sqrt{(k-m_*)/(2k)},\qquad
 u_0=e^{-i\theta_0/2}e,\qquad z_*=1/(2k).
\]
The vector \(e\) is a unit eigenvector with eigenvalue \(-\gamma\) in the rotated frame. Start with the path \(c_d(\rho)=(\theta_0,W_{d,h}(\theta_0)+d\rho u_0)\) for \(0\le\rho\le z_*\). Along \(F^jc_d\) for \(j=0,1,2\), smooth finite-time dependence and parity give
\[
 \theta=\theta_j+O(d^2),\qquad W=d\{V(\theta_j)+\rho K_j\}+O(d^3),\qquad
 K_j=e^{-j\pi\gamma}e^{-ij\pi/2}u_0 .
\]
The estimates also hold after one differentiation in \(\rho\). At baseline the angular speed has no first transverse variation, and the transverse equation in normalized time is its angular linearization divided by \(R\). Thus the linearized transverse evolution here is at the stated fixed time. The tube contains all these finite path images for sufficiently small \(d\), by uniform continuity around the compact centered orbit segment of length \(2\tau\).

Write \(J_j=\int_{F^j c_d}\alpha\). In the angular chart the pure and shell terms contribute \(O(d^4)\), since \(A=O(d^2)\), \(b\) is flat, and \(\partial_\rho\theta=O(d^2)\). The mixed term retains \(\operatorname{Re}(iN Z\partial_\rho W)\) through order two. Inserting \(K_j\) and \(e^2=m_*/k+i\gamma/k\) gives
\[
 J_j=d^2 E_j+O(d^4),\qquad
 E_j=C_j z_* e^{-j\pi\gamma}-\frac{\gamma}{6} z_*^2e^{-2j\pi\gamma},\qquad
 C_j=\operatorname{Re}\left[i\left(\frac{k}{3}e^{i\theta_j}V(\theta_j)-\frac{\overline{V(\theta_j)}}2\right)e^{-ij\pi/2}u_0\right].
\]
In particular, the quadratic integrand in \(\rho\) has linear coefficient \(\operatorname{Re}(ik e^{i\theta_j}K_j^2/3)=-\gamma e^{-2j\pi\gamma}/3\), and its \(\overline K_jK_j\) term has zero real part. The identity for \(dA_\tau\) yields exactly
\[
 A_\tau(F^j c_d(z_*))-A_\tau(F^j c_d(0))=J_{j+1}-J_j,\qquad j=0,1.
\]

For an explicit separation of signs, use \(|C_j|\le(k/3+1/2)(|c|+|q|)\le1/2\) and \(e^{-\pi\gamma}<10^{-4}\) since \(k\ge100\sqrt2\). These give \(|E_1|+|E_2|<1/(1000k)\). With \(\phi=1/64\), the first coefficient can be written
\[
 C_0=\operatorname{Im}\left[\left(\frac{k^2-6}{3D}e^{-i\phi}+\frac{5k}{6D}e^{i\phi}\right)e\right]>\frac{5}{24} .
\]
The inequality uses \(\operatorname{Im}e\ge2/3\), \(\operatorname{Re}e\le1\), and \((2/3)(1-\phi^2/2)-\phi>5/8\). Hence \(E_0>1/(16k)\) using \(\gamma<k\). The leading coefficient divided by \(d^2\) of the first orbit step is less than \(1/(24k)\) by \(B<3/(8k)\) and \(\sin(1/32)<1/32\). For the second orbit step it is less than \(-1/(250k)\) by \(B>1/(3k)\), \(\sin(1/32)>31/1000\) and \(\pi/200<1/60\). The angular start of the second orbit step is \(\theta_1+O(d^2)\), which changes the action only by \(O(d^4)\). Therefore the two coefficients at the displaced start are respectively less than \(-1/(60k)\) and \(-3/(1000k)\). Each combined remainder after dividing out \(\kappa\epsilon^2\) is bounded by \(C_{m two}d^4\) for a fixed finite constant. For example add the phase-uniform step remainder, the product of the drift bound with \(2B\), and the two endpoint fourth-derivative bounds divided by \(24\). The endpoint integrals are even in \(d\) by the same ambient symmetry. Requiring \(C_{m two}d^2\le1/(1000k)\) preserves both strict signs with the other common size restrictions. The start \(c_d(z_*)\) lies in \(D_{\rm bad}\) and \(F c_d(z_*)\in F(D_{\rm bad})\cap D_{\rm bad}\). This two-step return concerns the full adverse set of the specified radial gauge. [Frozen two-step test][request]

[request]: ../research-progress/handoffs/REQUEST_ACTION_STEPS_20261130.md
[rim]: ../notes/E28_CRITICAL_PRIMITIVE_20261129.md
[translated]: ../notes/E30_TRANSLATED_CRITICAL_RETURN_20261129.md
[primitive]: ../notes/E32_GLOBAL_PRIMITIVE_20261129.md
[primitive-replay]: E33_GLOBAL_PRIMITIVE_REPLAY_20261129.md
[producer]: ../notes/ACTION_ORBIT_STEPS_20261130.md
[cover]: ../manuscript/last_circle_and_smooth_recognition.tex
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf
[karp]: https://www2.eecs.berkeley.edu/Pubs/TechRpts/1977/Archive/ERL-m-77-47.pdf
