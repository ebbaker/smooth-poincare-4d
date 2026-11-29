# LCP-E24 · Independent replay of the two shell transfers

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. The [frozen request][request] specifies a bounded non-author GPT-6.2 Sol/ultra replay. Actual serving model and effort are unavailable. Input checkout 7d7a0b949290 with uncommitted [round 13][round], [E22][e22] and [E23][e23]. Taubes's birth formula and Gerig's marked example supply the shared local model. [Taubes, §2, (2.2)–(2.4)][taubes] · [Gerig, Example 1.7][gerig]

**Verdict.** A three-candidate minimum gives the exact shell condition for the affine path. A strict singular-value margin transfers that condition to a measured perturbation on the same marked shell. The core must have the prescribed correction throughout the exact model region to give the advertised death. A separate cutoff construction produces a positive endpoint from a sufficiently close outer-annulus comparison on an actual smooth ball. It gives a relative exact path of closed forms with undetermined intermediate zero geometry. Positivity at the two endpoints of an affine path is insufficient even on a genuinely matched control with the same seams.

## 1. A certified affine path with the exact birth core

Let $B$ be an orientation-preserving parametrized embedded closed four-ball in the interior, with every zero of the original smooth closed form $\Omega$ in its interior. Assume $\Omega$ is symplectic and positive outside those zeros. The construction is supported off the fixed cap, pole and any fixed exterior marking. Let $C\subset\operatorname{int} B$ be the actual closed birth-core ball in the prescribed coordinates $(z,w)=(x+iy,u+iv)$ with $|z|^2+|w|^2\le2\epsilon$ and $\Omega=\kappa\mu_G$ on all of $C$. Here $\kappa>0$, $\epsilon>0$, $R_G>\sqrt{2\epsilon}$, and $\sigma=d\alpha_{\rm std}$ is the Euclidean standard form in the complex orientation. Let $A=B\setminus\operatorname{int} C$ be the compact shell. Choose a smooth one-form $a$ on the shell equal to $\kappa\alpha_{\rm std}$ in the prescribed germ of the inner seam and zero in a neighborhood of the outer seam. Extend it by $\kappa\alpha_{\rm std}$ over $C$ and by zero outside $B$. Equivalently, a given global correction must satisfy $da=\kappa\sigma$ on $C$ for this exact core computation. Mere coincidence with the primitive in a neighborhood of $\partial C$ would allow a correction vanishing near the initial circle and hence leaving that circle in place. Using open overlap germs, or smooth compatible full jets at each seam, makes this a single smooth compactly supported one-form. A finite order of jet agreement alone gives only the corresponding finite regularity.

Fix $t_f>\epsilon$ and take $\Omega_t=\Omega+t\eta$ where $\eta=da$. On $C$ its Euclidean self-dual coefficients, divided by $\kappa$, are the coefficients of
$$
 \bigl(|z|^2-|w|^2+t-\epsilon,\ \Re M,\ \Im M\bigr),
 \qquad M=R_Gw-\bar z\bar w,
$$
in the fixed basis specified in E22. Since $R_G>|z|$ on $C$, $M=0$ there exactly when $w=0$. Thus for $0\le t<\epsilon$ the unique core zero set is $w=0$, $|z|^2=\epsilon-t$. The spatial rank is three there since the real $w$-block has determinant $R_G^2-|z|^2>0$ and the derivative in the planar radial direction is $2\sqrt{\epsilon-t}$. The image is positive by Euclidean self-duality. The family preserves the original normal twist through these nondegenerate circles. At the event $t=\epsilon$, $z=w=0$, the first jet in spacetime is $(t-\epsilon,R_Gu,R_Gv)$ in that coefficient frame. The spatial rank is two and the spacetime rank is three. The local spacetime zero surface is exactly $w=0$, $t=\epsilon-|z|^2$, with time Hessian $-2I$ on that surface. For $t>\epsilon$ the core is symplectic. The entire calculation uses the exact form and derivative over the core. [Model and normal framing replay][e23]

Fix any smooth positive volume form $V$ on $A$ and at each $x\in A$ define
$$
 \frac{\Omega_t^2}{2V}=Q_x(t)=c_0+c_1t+c_2t^2,\qquad
 c_0=\frac{\Omega^2}{2V},\quad
 c_1=\frac{\Omega\wedge\eta}{V},\quad
 c_2=\frac{\eta^2}{2V}.
$$
The exact minimum on $[0,t_f]$ is the smaller endpoint value, with the additional candidate $c_0-c_1^2/(4c_2)$ only when $c_2>0$ and $0<-c_1/(2c_2)<t_f$. For concave, affine or constant polynomials the endpoint minimum suffices. For a convex polynomial whose vertex lies on an endpoint the endpoint value already accounts for it. Positivity of this minimum at every shell point is necessary and sufficient for the shell to remain positive symplectic. On a compact shell strict positivity gives a uniform positive minimum on $A\times[0,t_f]$. The inner seam is covered by the core calculation, and the outer seam by the original symplectic form. Thus the shell test, together with the actual core and distant symplectic exterior, gives the single prescribed death with every later form positive symplectic. Closedness and the fixed exterior follow from the one compactly supported primitive. The calculation uses one fixed identification and works on the full shell independently of whether a product identification of that shell has been chosen.

For the robust version, use one fixed Riemannian metric $g$ on the identified shell and the norm of the map $\beta^\flat:v\mapsto\iota_v\beta$ from $T_xA$ to $T_x^*A$. Suppose a model pair $(\Omega^0,\eta^0)$ on that same shell is certified positive over $[0,t_f]$. Let
$$
 m=\inf_{(x,t)\in A\times[0,t_f]}
       s_{\min}\bigl((\Omega^0+t\eta^0)^\flat_x\bigr)>0 .
$$
If the measured errors satisfy $\sup_A\|(\Omega-\Omega^0)^\flat\|_{\rm op}\le\delta_0$, $\sup_A\|(\eta-\eta^0)^\flat\|_{\rm op}\le\delta_1$ and $\delta_0+t_f\delta_1<m$, the actual forms have smallest singular value at least $m-\delta_0-t_f\delta_1>0$. Indeed, for any unit vector the perturbation changes the image norm by at most its operator norm. The comparison straight line from the model form to the actual form at each $(x,t)$ has this same bound, so the square retains its positive sign. All constants use one common frame or the same pullback and metric. The correction error is on $da$, or a bound that controls it, since a bound on the primitive values alone gives no such derivative control. This shell argument leaves exact matching of the core and the seam assumptions as separate hypotheses.

## 2. Endpoint success and an interior failure on the same affine line

At a point with positively oriented coframe $e^1,\ldots,e^4$, set $\Omega_0=e^{12}+e^{34}$ and $\Omega_f=-2e^{12}-\tfrac12e^{34}$. Both are symplectic with the same orientation and the same positive volume. For normalized time $s=t/t_f$, the square of $(1-s)\Omega_0+s\Omega_f$ divided by $2e^{1234}$ is
$$
 (1-3s)(1-\tfrac32s).
$$
It vanishes at $1/3$ and $2/3$ and has value $-1/8$ at $1/2$. The endpoints are compatible even as constant closed forms. The slope can be realized by an exact two-form in these local coordinates.

In fact the two endpoint signs and the fixed seams can coexist with the failure on the actual E22 model. Start with a successful model path $\Omega+t\,da$ and choose an interior point of its shell. Write the actual initial form at that point as $e^{12}+e^{34}$ in a positive coframe. There is an orientation-preserving linear map sending the old final form by pullback to $-2e^{12}-\tfrac12e^{34}$ at that point, since both final tensors are symplectic with the same orientation. Realize that map as the derivative of a diffeomorphism $D$ fixing the point and supported in a small interior shell chart. For example take a smooth path of positive linear maps from the identity and cut off its generating linear vector field in a chart. The resulting flow fixes the point and has the prescribed derivative there. If $D_\tau$ is the resulting isotopy with Eulerian velocity $Y_\tau$, then
$$
 D^*(\Omega+t_f\,da)-(\Omega+t_f\,da)
  =d\int_0^1D_\tau^*\bigl(\iota_{Y_\tau}(\Omega+t_f\,da)\bigr)\,d\tau .
$$
The integral is a compactly supported one-form in the interior shell. Add it divided by $t_f$ to $a$. The new affine path has the same initial form, the same core correction and seams, and positive endpoint $D^*(\Omega+t_f\,da)$. Its square has the stated negative value at the selected shell point at half-time. This construction compares two choices of affine correction. The successful E22 path still satisfies its original all-times bound.

## 3. An outer-annulus endpoint on a ball with an arbitrary original interior

Let $B$ again be an actual parametrized oriented smooth four-ball with all original zeros inside and away from the fixed cap and markings. Choose a smooth positive closed model filling $\Theta$ on $B$ in this same parametrization and an actual outer product annulus $A_o$ with $\Omega$ positive on it. Since $H^2(A_o;\mathbb R)=0$, the closed mismatch $D_o=\Omega-\Theta$ has a smooth primitive $a_o$ there. Fix one such choice on a neighborhood of the working transition. For a smooth cutoff $\chi$ with $0\le\chi\le1$ that is zero on the inner overlap and one on the outer overlap, the replacement is
$$
 \Omega_{\rm fill}=\Theta+d(\chi a_o)
      =\Theta+\chi D_o+d\chi\wedge a_o .
$$
The first expression extends by $\Theta$ inward, and it equals $\Omega$ on an open outer overlap because $da_o=D_o$ there. Consequently the replacement glues smoothly to the original exterior and is closed. Its positivity only needs checking where $0<\chi<1$, including any intermediate plateau. A pointwise sufficient bound, all norms in one fixed metric, is
$$
 \chi\|D_o^\flat\|_{\rm op}+|d\chi|\,|a_o|
       <s_{\min}(\Theta^\flat).
$$
Alternatively assume the benchmark $\Theta+\chi D_o$ is positive and apply $|d\chi|\,|a_o|<s_{\min}((\Theta+\chi D_o)^\flat)$ on the transition. These follow from the same singular-value comparison and the pointwise estimate $\|(d\chi\wedge a_o)^\flat\|_{\rm op}\le |d\chi|\,|a_o|$. The estimate involves the primitive in the chosen gauge. A different primitive differs by a closed one-form, exact on this product annulus, and can change $d\chi\wedge a_o$. The vanishing cohomology gives existence of a primitive. A controlled bound on its size and the cutoff derivative requires actual geometric and gauge information.

The two-form $\Omega_{\rm fill}-\Omega$ is closed with compact support in the interior of the actual smooth ball. Since $H^2_c(\operatorname{int} B;\mathbb R)=0$, it has a compactly supported primitive there. This gives a relative exact affine path of closed forms on the puncture. Its intermediate square and zero-set jets on the original unknown interior are undetermined. A shell check on both endpoints in a common positive comparison neighborhood can certify the interpolated shell by the singular-value estimate, while a controlled death still needs an interior argument. The endpoint construction requires neither the exact original birth model on the ball nor a deformation of the original exterior. Its remaining existence hypotheses are a suitable actual enclosing ball and a sufficiently controlled positive filling comparison on the true outer annulus. A topological ball or an unmarked identification of a boundary sphere alone supplies neither the smooth parametrization nor the relative tensor bounds.

[request]: ../research-progress/handoffs/REQUEST_E24_SHELL_TRANSFER_20261129.md
[round]: ../research-progress/REGISTER.md
[e22]: ../notes/E22_FIRST_SHELL_PATH_20261129.md
[e23]: E23_SHELL_PATH_REPLAY_20261129.md
[taubes]: https://intlpress.com/api/bgcloud-front/resource/pdf/volume/1806605523900329985-1806605523900329985-9fa5106dca972fdc95f65c34eac2bf03.pdf#page=3
[gerig]: https://arxiv.org/pdf/1905.10938v3#page=3
