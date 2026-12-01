# DLP-E23 and E27 · Independent replay of the marked disk moments

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex. Bounded E replay at base 6945e9e9c890. Sol 6.2/ultra requested, actual serving variant and effort unavailable. Inputs are the [B13 geometry](../research-progress/handoffs/DLP_R13_DISK_FACE_REQUEST_20261201.md) (49658b503500), [B14 frame and cutoff supplement](../research-progress/handoffs/DLP_R14_EXPLICIT_FACE_REQUEST_20261201.md) (f7c8a61a16dd), [prepared tube](../notes/SWEPT_TUBE_BALL_20261130.md) (bb18c683a308), [relative disk input](../notes/E04_FRAMED_DISK_20261129.md) (fd67bfd41423), and [outward round convention](../notes/DLP_R09_HOPF_VARIATION_20261201.md) (0609ef30dddc). The relative disk and extending normal chart are geometric inputs. The signed moments, thin-volume bound and full boundary estimate below are reconstructed from the fixed marking and original real closed form.

## Whole marked ball and the two disk fluxes

Write \(z=x+iy,\ w=u+iv\), with ambient orientation \(dx\wedge dy\wedge du\wedge dv\) in the unit parameter ball \(B^4\). Use \(x^1,x^2,x^3,x^4=x,y,u,v\) and set \(B_{ij}(z,n)=(\Phi^*\Omega)_{ij}\) in the corresponding coordinates with \(n\) replacing \(w\). All suprema of the fixed coefficients and their jets below are on a compact product
\[
\mathcal D=\{\,|z|\le1,\ |n|\le n_*\,\}
\]
in the smooth embedding chart, with \(n_*>0\) chosen using the extension beyond the rim. Fix \(0<\delta\le\min(n_*,1)\) subject to the geometric smallness in B13. This domain covers the whole disk, including the chart transition to its straightened collar. The smooth sphere \(|z|^2+|w|^2=1\) gives the entire rounded face joining the tangential disk and its normal circle fibers.

On the negative ray near the rim take \(U=\phi-\pi,\ V=z_{\rm ax}(x_1^2+x_2^2)\) in the local branch of the angle. The exact tube equations give \(\Omega=dt\wedge dp+dU\wedge dV\), with \((U,V)\) reversed by deck translation. At \(x_1=-\sqrt{2p}\), the Jacobian of \((p,U,V)\) in \((x_1,x_2,z_{\rm ax})\) has diagonal entries \(-\sqrt{2p},-1/\sqrt{2p},2p\) and is positive. With \(\kappa=\ell/(2\pi)\), \(t=\kappa\arg z\), one has \(dt\wedge dp=-2\kappa\mu\,dx\wedge dy\) for \(p(r)=p_*+\mu(r^2-1)\). Thus the positive chart \(\Phi(t,r,n)=(t,p(r),A(t)n)\) uses a reflected isometry \(A(t)\). On \(n=0\) at the rim,
\[
B_{12}=-2\kappa\mu,\qquad B_{34}=-1,\qquad B_{13}=B_{14}=B_{23}=B_{24}=0.
\]
The \(t\)-derivative of \(A(t)n\) vanishes on \(n=0\). B14 fixes a constant-speed representative in the extending frame class.

The inner disk \(r\le\rho\) and the whole extended disk have the same oriented flux
\[
\mathcal A=P-\ell p_*>0.
\]
In each case its outer circle is traversed with increasing \(t\bmod\ell\), and the tube primitive on that circle is \((a-p_*)dt\). This uses the original positive period \(P=\ell a\), exactness and outward Stokes. The collar \(\rho\le r\le1\) has zero total flux, with flux \(+\ell p_*\) on \(\rho\le r\le 1/2\) and \(-\ell p_*\) on \(1/2\le r\le1\). Indeed there \(p=s^2/2\) and \(dt\wedge dp\) pulls back with signed radial coefficient \(-\kappa p_r/r\). The radial parameter \(s\) decreases from \(c\) to \(-c\) on the straightened collar. With weight \(1-r^2\), the positive portion is weighted at least \(3/4\) and the negative portion at most \(3/4\). Their sum lies in \([0,\ell p_*]\).

## Three moments and their uniform Taylor errors

Let \(F^0_\delta(z,w)=\Phi(z,\delta w)\), \(F_\delta=S_\delta\circ F^0_\delta\), and \(\tau_\delta=F_\delta^*\Omega\), where \(S_\delta\) is the actual ambient shift. For \(i<j\) set \(d_{ij}=\mathbf 1_{i\ge3}+\mathbf 1_{j\ge3}\). Before the shift the coefficients on the whole ball are
\[
(\tau^0_\delta)_{ij}=\delta^{d_{ij}}B_{ij}(z,\delta w).
\]
Use the unit positive Hopf coframe \(\vartheta_i=\iota_X\sigma_i|_{S^3}\), where \(X=(z,w)\) is the Euler field and the self-dual forms are
\[
\sigma_1=dx\wedge dy+du\wedge dv,\qquad
\sigma_2=dx\wedge du-dy\wedge dv,\qquad
\sigma_3=dx\wedge dv+dy\wedge du .
\]
The sign and factor of each mean follow from \(d\vartheta_i=2\sigma_i|_{S^3}\) and Stokes applied to the closed form \(\tau_\delta\):
\[
\bar G_i=\frac1{\pi^2}\int_{B^4}\tau_\delta\wedge\sigma_i .
\]
The wedge densities are \(\tau_{12}+\tau_{34}\), \(\tau_{13}-\tau_{24}\), and \(\tau_{14}+\tau_{23}\), respectively.

For scalar functions of \(z\) put
\[
\mathcal M(f)=\frac1\pi\int_{|z|\le1}(1-|z|^2)f(z)\,dx\,dy,\qquad
\mathcal T(f)=\frac1{8\pi}\int_{|z|\le1}(1-|z|^2)^2 f(z)\,dx\,dy .
\]
The normal disk at \(z\) has radius \(\sqrt{1-|z|^2}\), so its odd moments vanish and its two Cartesian second moments are each \(\pi(1-|z|^2)^2/4\). Write \(M_{ij,k}=\sup_{\mathcal D}\|D_n^k B_{ij}\|_{\rm op}\). A signed center with a second-order tangent term and first-order mixed terms is
\[
\begin{split}
\bar G_1^0={}&\mathcal M(B_{12}|_0)
+\delta^2\big[\mathcal M(B_{34}|_0)+\mathcal T(\Delta_n B_{12}|_0)\big]+e_1,\\
\bar G_2^0={}&\delta\,\mathcal M((B_{13}-B_{24})|_0)+e_2,\\
\bar G_3^0={}&\delta\,\mathcal M((B_{14}+B_{23})|_0)+e_3 .
\end{split}                                                    \tag{1}
\]
Here \(|_0\) means \(n=0\), and the uniform errors satisfy
\[
\begin{split}
|e_1|&\le\delta^4(M_{12,4}/288+M_{34,2}/12),\\
|e_2|&\le\delta^3(M_{13,2}+M_{24,2})/12,\qquad
|e_3|\le\delta^3(M_{14,2}+M_{23,2})/12.
\end{split}
\]
These constants use \(\int_{B^4}|w|^2=\pi^2/6\), \(\int_{B^4}|w|^4=\pi^2/12\), and Taylor remainders \(M_{ij,k}\delta^k|w|^k/k!\). The signed mixed centers depend on the actual chart and generally require its mixed coefficients away from the exact rim.

The leading first component \(T=\mathcal M(B_{12}|_0)\) is strictly positive. The B13 compression makes the difference between the unweighted and weighted inner integrals at most \(P/64\). Using the weighted collar contribution above and \(\ell p_*\le P/128\) gives
\[
\frac{125P}{128\pi}\ \le\ T\ \le\ \frac{65P}{64\pi}.
\tag{2}
\]

## Full cutoffs and the exact shift contribution

Use \(C(t)=R_{-\omega t}A(t)\) and \(Y=C(t)w/b\) in the parameter chart of the exact outer collar. With \(r=|z|\), the full difference on the ball is
\[
\tau_\delta-\tau^0_\delta=dt\wedge dq_\delta,\qquad
q_\delta=\delta^4 \chi(p(r))H(Y).
\tag{3}
\]
Both \(q_\delta dt\) and the displayed form extend smoothly by zero to the rest of the ball. The \(p\)-cutoff gives \(r\ge\sqrt{2/3}>3/4\) throughout this support on the marked ball. The \(Y\)-cutoff gives \(|w|\le3b/2\). The chart may be taken over the full cutoff band in \(p\) on the negative branch and a fixed normal neighborhood of \(v=0\), so for small \(\delta\) the transverse support is in that neighborhood. Formula (3) includes the radial cutoff derivative in the bulk and applies to the actual image deformation, since \(S_\delta^*\Omega-\Omega=dt\wedge d(\delta^4\chi(p)H(Y))\) in Darboux coordinates. The rapidly rotating \(t\)-derivative of \(q_\delta\) wedges with \(dt\) to zero. Thus \(j^*\tau_\delta\) from the exact coefficients before (1) and (3) gives the full trace, with \(j:S^3\hookrightarrow B^4\) the inclusion. If \(m_\delta dV_0\) is the pullback of the original induced Riemannian boundary volume, the physical field in this marking is \(\sum_iG_iE_i/m_\delta\), with \(m_\delta>0\).

For E27 use the primitive \(-q_\delta dt\) of (3). Outward Stokes and \(d\vartheta_i=2\iota_{E_i}dV_0\) give the signed equality
\[
\Delta\bar G_i=-\frac1{\pi^2}\int_{S^3}q_\delta\,dt(E_i)\,dV_0 .
\tag{4}
\]
On the sphere put \(z=re^{i\theta}\), \(w=se^{i\varphi}\), \(s=\sqrt{1-r^2}\). The oriented volume is \(r\,dr\wedge d\theta\wedge d\varphi\). Throughout the support \(s\le3b/2=3/8\), the boundary satisfies \(|p(r)-p_*|=\mu s^2\le9\mu/64<\mu/4\), so \(\chi=1\). The Hopf fields are \(E_1=(iz,iw)\), \(E_2=(-\bar w,\bar z)\), \(E_3=(-i\bar w,i\bar z)\), hence
\[
dt(E_1)=\kappa,\quad dt(E_2)=\kappa (s/r)\sin(\theta+\varphi),\quad
dt(E_3)=-\kappa(s/r)\cos(\theta+\varphi).
\]
For B14 set \(K=k+N_0+1\), so \(Y_1=(s/b)\cos(\alpha_0+K\theta-\varphi)\) and \(K\ne-1\). The radial part of \(H\) has zero transverse projection. Integrating the \(Y_1\) part over \(\varphi\) in either transverse integrand leaves only frequency \(K+1\) in \(\theta\), which integrates to zero. The same cancellation holds for every constant-speed frame with \(K\ne-1\). Hence the complete shifted centers in (1) have
\[
\boxed{\quad
\Delta\bar G_1=-\frac{\ell b^2\delta^4}{\pi}
\int_{0}^{9/4}\zeta(\xi)(1-\xi)(1-3\xi)\,d\xi<0,\qquad
\Delta\bar G_2=\Delta\bar G_3=0 .
\quad}                                                          \tag{5}
\]
The radial change of variable is \(r\,dr=-(b^2/2)d\xi\) for \(\xi=s^2/b^2\). The integral through \(1\) vanishes exactly since \(1-4\xi+3\xi^2\) has zero integral on \([0,1]\). On \((1,9/4)\) the product is strictly positive and the prescribed nonnegative cutoff is positive on an interval just above \(1\).

The bulk integrals give the same three changes directly. In the first integral \(dt\wedge dq_\delta\wedge du\wedge dv=-\partial_r q_\delta\,dr\wedge dt\wedge du\wedge dv\). For every \(|w|\le3b/2\) the radial endpoints for the cutoff have values zero and one, the latter at \(r=\sqrt{1-|w|^2}\). Integrating \(\chi'(p)p_r\) gives one, leaving \(-\ell\delta^4b^2\pi^{-2}\int_{\mathbb R^2}H(Y)\,dY\), the first value in (5). For the mixed integrals, the two components from \(d_wH\) integrate on the normal disk of radius \(s=\sqrt{1-r^2}\) to
\[
\int_{|w|\le s} \nabla_w H(C(t)w/b)\,du\,dv
=\frac{\pi s^2}{b}\zeta(s^2/b^2)(1-s^2/b^2)C(t)^{\mathsf T}(1,0).
\]
This uses the outward circle integral and the vanishing average of the unit normal against the radial part. With \(dt=\kappa(-\sin\theta\,dx+\cos\theta\,dy)/r\), the signed wedge densities for the second and third integral have respective angular factors \(-\sin(\alpha_0+(K+1)\theta)\) and \(\cos(\alpha_0+(K+1)\theta)\). The \(r\)-cutoff is independent of \(\theta\) and both averages vanish. Truncating \(H\) at \(|Y|=1\) or leaving out the full radial bulk transition would lose the first shift. For a smooth rotating frame without the B14 frequency choice, (4) still supplies the signed exact changes, with \(|\Delta\bar G_i|\le2\delta^4\|\chi\|_\infty\|H\|_\infty\kappa/(3/4)\) for all three components.

## Uniform angular estimates on the complete trace

Here the norms are Euclidean in parameter space and round on \(S^3\). Let
\[
M_j=\left(\sum_{i<l}\Big(\sup_{\mathcal D}\|D^jB_{il}\|_{\rm op}\Big)^2\right)^{1/2}\quad(j=0,1),
\qquad
C_0^2=M_{12,1}^2+\sum_{i<l,\ (i,l)\ne(1,2)}M_{il,0}^2 .
\]
The norm of \(\tau_\delta^0\) is bounded by \(M_0\) and that of \(D\tau_\delta^0\) by \(M_1\) because both the coordinate scaling and its derivative have norm at most one for \(\delta\le1\). The full unshifted two-form differs from \(B_{12}(z,0)\,dx\wedge dy\) by at most \(\delta C_0\) pointwise.

For explicit shift bounds, use \(r_0=3/4\), \(T_0=\kappa/r_0,\ T_1=\kappa/r_0^2\), \(X_j=\sup_{\mathbb R}|\chi^{(j)}|\), \(H_j=\sup_{\mathbb R^2}\|D^jH\|\), and \(A_1=\sup_{0\le t\le\ell}\|A'(t)\|\). These constants use whole cutoffs. On the shift collar, \(|dt|\le T_0\), \(\|Ddt\|\le T_1\), and \(\|Ddr\|\le 1/r_0\). Define \(D_* = T_0(|\omega|+A_1)\) and \(Y_* = b^{-1}+(3/2)D_*\). In the support of the \(H\)-jets these bound \(\|DC\|\) and \(\|DY\|\), respectively. Formula (3) is \(\delta^4 dt\wedge S\) with
\[
S=\chi'(p)p'(r)H(Y)\,dr + \frac{\chi(p)}b \big(C(t)^{\mathsf T}\nabla H(Y)\big)\cdot dw .
\]
The following bound \(S\), its first derivative, and the shift throughout the full ball:
\[
\begin{split}
S_0={}&2\mu X_1H_0+X_0H_1/b,\\
S_1={}&\left(4\mu^2X_2+2\mu X_1+2\mu X_1/r_0\right)H_0
+2\mu X_1H_1Y_*+\frac{2\mu X_1H_1}{b}
+\frac{X_0}{b}\big(D_*H_1+H_2Y_*\big),\\
\|\tau_\delta-\tau_\delta^0\|_\infty&\le\delta^4 T_0S_0,\qquad
\|D(\tau_\delta-\tau_\delta^0)\|_\infty\le\delta^4(T_1S_0+T_0S_1).
\end{split}                                                      \tag{6}
\]
The shift derivatives are zero outside their support. The last bound is \(O(\delta^2)\) with a fixed constant, since \(D_*\le T_0(2\mu+A_1)\delta^{-2}\) and \(Y_*\le(b^{-1}+3T_0(2\mu+A_1)/2)\delta^{-2}\) for \(\delta\le1\).

For cyclic \(i,j,k\), the shifted coefficient is \(G_i=\tau_\delta^0(E_j,E_k)+\delta^4[dt(E_j)S(E_k)-dt(E_k)S(E_j)]\), using the smooth zero extension of the last term. Differentiating the linear Hopf fields \(E_j(X)=J_j X\) gives an explicit uniform bound
\[
L:=\sup_{S^3}\|dG\|_{\rm op}
\le\sqrt3\left[M_1+2M_0+
\delta^4\big(T_1S_0+T_0S_1+2T_0S_0\big)\right].
\tag{7}
\]
This upper bound is finite as \(\delta\to0\) along the prescribed resonant sequence.

For a lower bound the flux \(\mathcal A\) gives \(z_0\) with \(|z_0|\le\rho\) and \(B_{12}(z_0,0)\ge\mathcal A/(\pi\rho^2)\). At the sphere point over \(z_0\) with any normal angle, the norm of the tangential restriction of \(dx\wedge dy\) is \(\sqrt{1-|z_0|^2}\). The shift is absent there. Thus the actual coefficient norm is at least
\[
J_0-\delta C_0,\qquad J_0=\sqrt{1-\rho^2}\,\mathcal A/(\pi\rho^2) .
\]
At the rim point \((e^{i\arg z_0},0)\) the tangential unshifted form is \(-\delta^2du\wedge dv\), with coefficient vector \((-\delta^2,0,0)\). At \(w=0\) the first shift component vanishes since \(dt(E_2)=dt(E_3)=0\). The magnitude of the remaining two shift components is \(\kappa\delta^4/b\) since \(\nabla H(0)=(1,0)\). The rim norm is therefore \(J_{\rm rim}=\sqrt{\delta^4+(\kappa\delta^4/b)^2}\). These two points are joined by a great-circle arc of length \(\arccos|z_0|\le\pi/2\), choosing any \(\arg z_0\) if \(z_0=0\). It follows that
\[
L\ \ge\ \frac2\pi\left(J_0-\delta C_0-J_{\rm rim}\right).
\tag{8}
\]
In particular \(J_0>15P/\pi\), by \(\rho<1/4\) and \(\mathcal A\ge127P/128\). The mean has positive first component for small \(\delta\), with \(|\bar G|=T+O(\delta^2)\) by (1) and (5), while the coefficient norms at the two measured points have different orders in \(\delta\). A fit \(\|G-\lambda e\|_\infty\le\lambda/4\), for \(\lambda>0\) and unit \(e\), requires the ratio of any two norms to be at most \(5/3\). The ratio here exceeds that for all sufficiently small admissible \(\delta\). This rules out the \(1/4\) comparison for every Hopf scale and direction in this marking.

## Thin helicity and the zero barrier

Write \((\Phi^*\Omega)^2=Q(z,n)\,dx\wedge dy\wedge dn_1\wedge dn_2\), so \(Q\) is a fixed smooth nonnegative function on \(\mathcal D\). In the Darboux chart the shift multiplies the square density by \(1+\delta^4\chi'(p)H(Y)\), because \(dp\) is wedged with \(dt,dU,dV\). The factor is one outside the shift region. On the same marked ball,
\[
h:=\frac1{2\pi^2}\int_{B^4}\tau_\delta^2
=\frac{\delta^2}{2\pi^2}\int_{B^4}Q(z,\delta w)(1+\delta^4\chi'(p)H(Y))\,dx\,dy\,du\,dv .
\]
In particular \(h\le\frac{\delta^2}{4}\big(\sup_{\mathcal D}|Q|\big)(1+\delta^4X_1H_0)\). The leading term is \(\delta^2 \mathcal M(Q|_0)/2\), where \(\mathcal M(Q|_0)>0\) since \(Q|_0>0\) off the zero circle. The absolute error is bounded by \(\delta^4\sup_{\mathcal D}\|D_n^2Q\|/24+\delta^6(\sup_{\mathcal D}|Q|)X_1H_0/4\) using normal disk symmetry. Thus \(h\) is of order \(\delta^2\) and positive. Equations (7)–(8) and this volume bound also give \(9(\pi L/2)^2>h\) for small \(\delta\).

All zeros are retained in the interior. Each has \(|z|=1/2,w=0\), where the ambient shift is absent. In the Euclidean marking write the self-dual and anti-self-dual coefficient vectors of \(\tau_\delta\) as \(f,g\), in bases of form norm \(\sqrt2\). On the sphere \(G=f+O(X)g\) with \(O(X)\) orthogonal, by contracting with the outward normal. If the \(1/4\) fit held, \(e\cdot f\ge 3\lambda/4-|g|\) on the sphere. Applying the minimum principle to \(e\cdot f+\|(\Delta_{\rm sc}(e\cdot f))_+\|_\infty(1-|X|^2)/8\) at an interior zero gives the necessary condition
\[
\frac{3\lambda}4\le \sup_{S^3}|g|
+\frac3{32}\|(\Delta_{\rm sc}(e\cdot f))_+\|_{\infty,B^4}.
\]
Here the anti-self-dual part is already large enough that the small-right-hand-side obstruction is unavailable at the measured mean scale. At the sphere point over \(z_0\), projection of \(B_{12}(z_0,0)\,dx\wedge dy\) onto the Euclidean anti-self-dual basis gives \(\sup_{S^3}|g|\ge\mathcal A/(2\pi\rho^2)-\delta C_0/\sqrt2\). The inherited harmonic obstruction applies when the entire pullback is Euclidean self-dual, including a whole-ball conformal marking of a physically self-dual form. This thin normal chart induces a different parameter metric.

The estimates are for the actual B13/B14 family with its inherited round marking and fixed arbitrary one-circle preparation. The calculations use jets of \(\Omega\) on the marked disk neighborhood. An obstruction in every marking of this geometric boundary requires a distinct invariant-action calculation.

## E33 · Exact distance to the Hopf directions in this marking

1 December 2026, America/New_York. This finite supplement replays the two-circle comparison fixed in the [R16 register](../research-progress/02_DIRAC_LIOUVILLE_PRIMITIVES.md#r16--b16-the-exact-hopf-distance-in-the-same-marking-1-december-2026) on the same B13/B14 inputs and with the same metadata above.

The positive inner flux and continuity give a point \(z_0=r e^{i\theta_0}\) with \(0<r<\rho\) and \(a_0=B_{12}(z_0,0)>0\). Fix it independently of \(\delta\) and put \(s=\sqrt{1-r^2}\). On the entire inner circle \(w=s e^{i\varphi}\) the shift is zero. Using \(dx\wedge dy(Z_1,Z_2)=\operatorname{Im}(\overline{Z_1}Z_2)\) on the complex \(z\)-components of the three Hopf fields gives
\[
G(z_0,s e^{i\varphi})=
a_0\big(s^2,-rs\sin(\theta_0+\varphi),rs\cos(\theta_0+\varphi)\big)+R_\delta(\varphi),
\qquad \sup_\varphi |R_\delta(\varphi)|\le\delta C_0 .
\]
The error follows from the full two-form bound preceding (6) and the isometry from tangential two-forms to their \(G\)-vectors. For a unit direction \(e=(e_1,e_\perp)\) with \(e_1\le0\), the leading phase minimum is \(a_0(s^2 e_1-rs|e_\perp|)\), at most \(-a_0\min(s^2,rs)\) since \(|e_1|+|e_\perp|\ge1\). Require \(\delta C_0\le\tfrac12 a_0\min(s^2,rs)\), possible for the same admissible sequence. Some phase then gives \(e\cdot G\le-\tfrac12a_0\min(s^2,rs)\), uniformly on this hemisphere of directions.

On the actual rim \(z=e^{i\theta},w=0\), \(dt(E_1)=\kappa\) and \(dt(E_2)=dt(E_3)=0\). The \(w\)-components of \(E_2,E_3\) are \(e^{-i\theta}\) and \(i e^{-i\theta}\), respectively. With \(C(t)w=e^{i(\alpha_0+K\theta)}\bar w\), \(\nabla H(0)=(1,0)\), and \(\chi=1\), (3) gives the exact vector
\[
G(e^{i\theta},0)=
\left(-\delta^2,-\frac{\kappa\delta^4}{b}\sin(\alpha_0+(K+1)\theta),
                    \frac{\kappa\delta^4}{b}\cos(\alpha_0+(K+1)\theta)\right).
\]
The winding \(K+1=k+N_0+2\) is a nonzero integer. The rim average is \((-\delta^2,0,0)\), and the phase covers the full transverse circle. For \(e_1\ge0\) the exact phase minimum is \(-\delta^2e_1-(\kappa\delta^4/b)|e_\perp|\le-\min(\delta^2,\kappa\delta^4/b)\). In particular the conclusion is strict on the equator \(e_1=0\) as well.

Together these circles give a common margin \(c_\delta=\min(\tfrac12a_0\min(s^2,rs),\delta^2,\kappa\delta^4/b)>0\) for all unit directions, with a possibly different test point for each direction. For each finite \(\lambda>0\) there is a point with \(e\cdot G\le-c_\delta\), so
\[
\sup_{S^3}|G/\lambda-e|^2
\ \ge\ 1+\frac{2c_\delta}{\lambda}\ >1.
\]
On each individual ball \(G\) is bounded and \(\sup|G/\lambda-e|\le1+\|G\|_\infty/\lambda\). Thus the infimum in \(\lambda>0\) is exactly one for each unit \(e\), and remains one when also minimizing over directions. It is approached as \(\lambda\to\infty\). This estimate is for the specified outward round marking and uses its actual moved rim.
