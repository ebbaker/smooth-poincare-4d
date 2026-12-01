# DLP-E25 and E29 · Independent action replay on the moving disk face

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Base `6945e9e9c890`. The requested helper configuration was GPT-6.2 Sol/ultra. Actual serving variant and effort are unavailable. This finite calculation uses the actual outer-face graph and outward Riemannian clock specified by the requests. The SHA-256 prefixes are `49658b503500` and `f7c8a61a16dd` for the requests and `bb18c683a308`, `fd67bfd41423` and `0609ef30dddc` for the swept-ball, framed-disk and Hopf inputs. The algebra, sign tests and physical normalization below were reconstructed independently of the lead derivations. [E25 request](../research-progress/handoffs/DLP_R13_DISK_FACE_REQUEST_20261201.md) · [E29 request](../research-progress/handoffs/DLP_R14_EXPLICIT_FACE_REQUEST_20261201.md)

The driven solid torus carries a physical invariant probability of exact mean \((p_*-a)/\langle D\rangle<0\), where \(D\) is its outward Riemannian graph density and \(a=P/\ell\). Every common positive physical horizon has a negative average at some launch for every primitive of the full boundary two-form. The drive retains three old projected fibers as one-turn orbits, each at a different ambient \(p\), and no old ambient characteristic on this solid torus survives as the same characteristic. The three one-turn actions are \(-P+\ell p_*+\ell\delta^4H(Y_i)\). The sign tests apply to this changed ball on the prescribed prepared one-circle input.

## Coorientation, primitive and physical clock

Use \(F(t,v)\) for the graph height, \(v=(U,V)\), \(dA=dU\wedge dV\), \(r_v=b\delta\), and \(J(U,V)=(-V,U)\). The slopes of the radial collar give the inside \(p\le F\). The shift preserves this side when \(1+\delta^4\chi'(p)H(Y)>0\), which holds for small \(\delta\) with the prescribed smooth cutoffs. The ambient orientation is \(dt\wedge dp\wedge dA\). Pull back to the graph and use the outward-first convention. It gives

\[
 \nu=-D\,dt\wedge dA,\qquad
 \eta=dA+dt\wedge d_v F,\qquad
 X=\partial_t+J\nabla_v F,\qquad K=-X/D .                    \tag{1}
\]

Indeed \(\iota_{J\nabla_v F}dA=-d_vF\), giving \(\iota_X(dt\wedge dA)=\eta\). Thus a forward physical characteristic has decreasing \(t\) and physical elapsed time \(D|dt|\). The form \(dt\wedge dA\) and the graph data descend under \((t,v)\mapsto(t+\ell,-v)\). Integrating its positive coordinate density therefore uses one interval of length \(\ell\). [Exact marked tube and its signed period](../notes/SWEPT_TUBE_BALL_20261130.md#fix-the-marked-input-and-the-compact-side)

For a general Darboux chart, write \(G\) for the original Riemannian metric matrix in \((t,p,U,V)\). With \(E_i=\partial_i+F_i\partial_p\) for \(i=t,U,V\), the exact physical density is \(D=(\det[G(E_i,E_j)])^{1/2}\) evaluated at \(p=F(t,v)\). In the prepared product tube one can take \(U=\phi-\pi\), \(V=h=z_{\rm ax}\rho^2\), where \(\rho^2=x_1^2+x_2^2\) and \(Q=\rho^2+4z_{\rm ax}^2\). In the \((\rho,z_{\rm ax})\) plane, \(dp\) and \(dh\) are orthogonal and have squared norms \(Q\) and \(\rho^2 Q\). The metric in these Darboux coordinates is \(dt^2+dp^2/Q+\rho^2dU^2+dV^2/(\rho^2Q)\). Its graph density is

\[
 D=Q^{-1/2}\left(1+F_t^2/Q+F_U^2/(\rho^2 Q)+\rho^2 F_V^2\right)^{1/2}.       \tag{2}
\]

All quantities in (2) are measured on the moved graph. In particular the derivatives of the azimuthal drive enter the physical density. The compact graph is separated from \(\rho=0\) and \(Q=0\), so \(0<\min D\le D_{\max}=\max D<\infty\). [Taubes, product model, (1.1)–(1.3)](https://arxiv.org/pdf/math/9901142#page=2)

Use the local primitive \((a-p)dt+\lambda\) with \(\lambda=(U\,dV-V\,dU)/2\). Its derivative is \(\Omega\). The closed difference from the prepared primitive has zero period on the longitude at \(v=0\) and fixed \(p\), by the prepared primitive \((a-f)dt-h\,d\phi\). This longitude generates the first homology of the rim chart, so the difference is exact there. In particular the local primitive represents the actual primitive on this solid torus. Write its graph restriction as \(\beta_0\). Formula (1) gives

\[
 D\,\beta_0(K)=F-a-\tfrac12 v\cdot\nabla_v F.                \tag{3}
\]

For two global boundary primitives their difference is exact since the boundary is a three-sphere. A local exact potential comparing \(\beta_0\) to a global primitive can also be multiplied by a cutoff equal to one on the compact graph. Thus \(\beta_0\) can be realized by one global primitive on this torus. [Prepared primitive and period](../notes/SWEPT_TUBE_BALL_20261130.md#fix-the-marked-input-and-the-compact-side)

## The wall term and a common physical horizon

For any smooth deck-compatible graph with the inward side in (1), assume the circular wall \(|v|=r_v\) is invariant. Then \(J\nabla_v F\cdot v=-\partial_\theta F\) vanishes there. Denote the circularly constant wall height by \(F_w(t)\). Write \(\langle\cdot\rangle\) for the average in positive coordinate density \(|dt\,dA|\) over one base interval and the full disk, and \(\langle F_w\rangle_t\) for the base average. The vector field \(X\) has zero divergence in the coordinate density, hence \(K=-X/D\) preserves \(D|dt\,dA|\). It is tangent to the wall. The probability \(dm=D|dt\,dA|/(\ell\pi r_v^2\langle D\rangle)\), supported on the solid torus, is invariant for the full boundary flow. This is also the disk area suspended over its true physical return time.

For every boundary primitive \(\beta\), the invariant average of an exact difference is zero. Integrating (3) by parts in the transverse disk gives

\[
 \int \beta(K)\,dm=\frac{2\langle F\rangle-a-\langle F_w\rangle_t}{\langle D\rangle}.             \tag{4}
\]

In fact \(\int v\cdot\nabla_v F\,dA=r_v\int_{|v|=r_v}F\,ds-2\int F\,dA\), and the boundary term is \(2\pi r_v^2F_w(t)\). Strictly outward-positive evaluation on the entire boundary requires \(2\langle F\rangle-\langle F_w\rangle_t>a\). For \(F_0=p_*-\mu|v|^2/\delta^2\) and \(F=F_0+B\), the numerator in (4) is \(p_*-a+2\langle B\rangle-\langle B_w\rangle_t\). It is bounded from above by \(p_*-a+3\|B\|_\infty\), or by \(p_*-a+2\|B\|_\infty\) if the wall height is unchanged. A small radial perturbation can give positive action along an orbit despite the negative invariant mean in (4). Take \(B=-\epsilon\psi(q)\sin(M(q-q_0))\), \(q=|v|^2/r_v^2\), with \(0<q_0<1\) and a smooth \(0\le\psi\le1\) supported in the open interval and equal to one near \(q_0\). When \(2\epsilon<a-p_*\), (4) is negative, whereas the numerator of (3) at \(q=q_0\) is \(p_*-a+\epsilon q_0M>0\) for large \(M\). The latitude is invariant and its angular speed in \(t\) changes by \(-2\epsilon M/r_v^2\). Choosing \(2\epsilon M\ell/r_v^2\) to be a sufficiently large integer multiple of \(2\pi\) makes its trajectories closed after one base turn, with positive signed action.

For the frozen drive \(B=\delta^4 H(Y)\) on the entire closed disk. The cutoff \(\chi=1\) there at the starting height since \(|F_0-p_*|\le\mu b^2=\mu/16\), and \(\zeta=1\) at \(|Y|\le1\). Smoothness across the cutoff leaves the same derivatives on the wall. Since \(H=0\) on \(|Y|=1\), the wall is invariant with \(B_w=0\). Rotation preserves disk area and the odd term in \(Y_1\) integrates to zero. The even term has normalized disk mean \(\int_0^1(1-q)(1-3q)\,dq=0\). Equation (4) is exactly \((p_*-a)/\langle D\rangle\le -(a-p_*)/D_{\max}<0\), with \(a-p_*\ge127a/128\).

For the physical flow \(\varphi_s\), any \(T>0\), and any smooth boundary primitive \(\beta\), invariance and Fubini give

\[
 \min_{x\ \mathrm{in\ the\ solid\ torus}}\frac1T\int_0^T\beta(K)(\varphi_s x)\,ds
 \ \le\ \int \beta(K)\,dm=\frac{p_*-a}{\langle D\rangle}.                  \tag{5}
\]

The strictly negative bound applies at a common physical horizon, including every Cesàro pullback of the marked Coulomb primitive, and survives every exact gauge. The minimizing launch can depend on the horizon and the primitive. Here the polynomial also has a stronger test in the local primitive. From \(|Y|^2=q\),

\[
 H-\tfrac12Y\cdot\nabla H=1-3q^2+\tfrac12(1+q)Y_1\le 2,
 \qquad D\beta_0(K)\le p_*-a+2\delta^4 .                     \tag{6}
\]

With \(2\delta^4<a-p_*\), every segment in this torus has negative average in \(\beta_0\) and every closed characteristic there has negative signed action in any primitive. For \(\beta=\beta_0+du\) on the torus, the open-segment action changes by the two endpoint values of \(u\). In particular all starts have negative average at horizons larger than \(D_{\max}\operatorname{osc}(u)/(a-p_*-2\delta^4)\). The estimate (5) holds for every horizon without this additional threshold. [Common-horizon convention](DLP_ACTION_SELECTION_REPLAY_20261201.md#fixed-seed-and-finite-time-selection)

## Deck resonance and the displaced one-turn characteristics

The undriven \(t\)-speed-one field has \(dv/dt=\omega Jv\), \(\omega=-2\mu/\delta^2\). Since \(\omega\ell=-(2N_0+1)\pi\), the rotation for one base turn equals the deck's minus sign. Thus \(Y=R_{-\omega t}v/r_v\) is single-valued on the quotient and each undriven projected orbit has constant \(Y\). It closes after one physical forward base turn, with \(\Delta t=-\ell\). In rotating coordinates the full \(t\)-speed-one system is exactly

\[
 \frac{dY}{dt}=\frac{\delta^2}{b^2}J\nabla H(Y).              \tag{7}
\]

At \(q=1\), the gradient is \(2(2-Y_1)Y\) and has no zero. In the interior \(\nabla H=(1-q)e_1+(-8+12q-2Y_1)Y\). An equilibrium must have \(Y_2=0\), since otherwise the second component forces the coefficient of \(Y\) to vanish and the first component stays positive. On the horizontal diameter the equilibrium equation is \(12x^3-3x^2-8x+1=0\). Its values at consecutive isolation endpoints are

| Interval | Left value | Right value |
| --- | ---: | ---: |
| \((-4/5,-3/4)\) | \(-83/125\) | \(1/4\) |
| \((0,1/8)\) | \(1\) | \(-3/128\) |
| \((7/8,9/10)\) | \(-33/128\) | \(59/500\) |

The three disjoint sign changes exhaust the degree, so all roots are simple. The negative root, small positive root and larger positive root give a minimum, maximum and saddle of \(H\), respectively. To see the Hessian signs, its first diagonal entry is the derivative of the cubic and its second at a root is \(-(1-x^2)/x\). The other entries vanish. The roots have \(H<0\), \(0<H\le9/8\) and \(H<0\), respectively, by substituting their isolation intervals into \((1-x^2)(1-3x^2+x)\).

Every old projected fiber that remains a characteristic has constant \(Y=Y_i\) from this list. Its graph moves by the nonzero height \(\delta^4H(Y_i)\). Retention of the same ambient old orbit would require \(H(Y_i)=0\) as well. In fact the entire interior zero set of \(H\) has \(1-3q+Y_1=0\), whose gradient \(e_1-6Y\) vanishes only at \((1/6,0)\), outside that zero set. There is therefore no undriven ambient characteristic retained as the same oriented characteristic in the closed solid torus. The wall remains as a set and its characteristic lines change.

If all one-turn returns are counted, take the sufficient quantitative smallness condition \(38\ell\delta^2/b^2<4\) in the choice of large \(N_0\). The Hessian of \(H\) on the closed unit disk is \((-8+12q-2Y_1)I+24YY^{\mathsf T}-2(e_1Y^{\mathsf T}+Ye_1^{\mathsf T})\), of operator norm at most \(38\). For a nonconstant periodic solution of a Lipschitz vector field of constant \(L\) and period \(T_0\), let \(M_0>0\) be its maximum speed. Comparing the velocity at a maximum-speed point to the mean zero velocity and using the shorter of the two parameter arcs gives \(M_0\le LM_0 T_0/4\). Thus a nonconstant solution of (7) cannot return over \(|\Delta t|=\ell\) under the displayed smallness condition. This bound imposes no claim about returns of more base turns.

For a critical point the positive one-turn physical period and signed action of its displaced orbit are

\[
 \mathcal T_i=\int_0^\ell D(t,r_vR_{\omega t}Y_i)\,dt>0,\qquad
 \mathscr A_i=\ell\big(p_*-a+\delta^4H(Y_i)\big).             \tag{8}
\]

In (8), the negative \(t\)-orientation in (1) gives (3), \(v\cdot\nabla_v\) removes the undriven quadratic term after subtraction, and the derivative of the drive vanishes at equilibrium. The period is minimal since \(t\) is strictly monotone and a return requires a full base turn. The negative critical values give \(\mathscr A_i<-127P/128\). The middle value yields the bound \(\mathscr A_i\le -P+\ell p_*+(9/8)\ell\delta^4\). For instance \(\delta^4\le\mu/16=p_*/64\) leaves this action at most \(-P+(521/512)P/128<0\). Each orbit's invariant probability has mean \(\mathscr A_i/\mathcal T_i\), using its own physical period. Formula (5) instead holds at every common physical horizon.

## Scope

The old swept-tube torus at \(N=R,\ |z_{\rm ax}|=R/4\) is distinct from the resonant torus studied here. In the swept construction the portion of the fixed disk at \(N\le2R\) lies in its prescribed radial collar with \(z_{\rm ax}=0\). The change inside \(N<R/2\) leaves a compact disk disjoint from that old torus, and a sufficiently thin normal chart and sufficiently small ambient shift preserve the separation. This excludes the known swept-tube witness on the changed boundary. The calculation makes no complete enumeration of old supports elsewhere on that boundary. The original B46 annular probability and disk orbit remain results on their own boundary and clocks. No trace on the unknown exterior was used in (4)–(8). These tests obstruct outward-positive primitives for the prescribed moved ball, and for evident graph comparisons satisfying the stated wall and sign inequalities. They leave other enclosing balls and the unmeasured native input open. [Original swept-tube witness](../notes/SWEPT_TUBE_BALL_20261130.md#the-complementary-estimate-and-a-realized-graph-cycle) · [Original B46 witnesses](DLP_ACTION_SELECTION_REPLAY_20261201.md#a-finite-horizon-on-the-marked-positive-gerig-member)

## Full taper, larger invariant disks and the first Hopf moment

Additional bounded check on the same frozen B13/B14 face. Write \(q=|Y|^2\) and assume \(\zeta(q)>0\) on \(1<q<9/4\). The relative collar chart has \(v=\delta A(t)w\) with \(A(t)\) orthogonal and reflected. On the face \(|v|/\delta\le1/2\), the round boundary has \(|z|=\sqrt{1-|w|^2}\ge\sqrt3/2\). The prescribed radial collar gives \(F_0=p_*-\mu|v|^2/\delta^2\), which stays on the \(\chi=1\) plateau at the starting height. Thus the full height change on this face is \(B=\delta^4H(Y)\). All azimuthal-drive support on the marked boundary is in this face by the frozen cutoff. [Moving disk and cutoff](../research-progress/handoffs/DLP_R13_DISK_FACE_REQUEST_20261201.md) · [Frame and marking](../research-progress/handoffs/DLP_R14_EXPLICIT_FACE_REQUEST_20261201.md)

In the taper \(1<|Y|<3/2\), both \(1-q\) and \(1-3q+Y_1\) are negative. In fact \(1-3q+Y_1\le1-3q+\sqrt q<-1\) for \(q>1\). Thus \(B>0\) throughout the taper. Every old projected resonant leaf in the taper had constant \(Y\), and the old ambient leaf misses the moved graph on its entire projected fiber. At \(|Y|=3/2\) smoothness of the cutoff gives \(B=0\) and zero derivatives, so old ambient leaves there are still characteristics. In the open collar \(3b/2<|v|/\delta<1/2\) the entire cooriented graph germ and physical field agree with their undriven values. Each old ambient leaf there survives with signed one-turn action \(\ell(p_*-a)\), by (3). These statements concern ambient survival. A taper equilibrium of the drive, if present, keeps its projected fiber with displaced height.

For \(3/2\le s\le2\) let \(Q_s\) be the graph solid torus over \(|Y|\le s\), with an invariant circular wall at height \(F_{w,s}=p_*-\mu b^2s^2\). Denote coordinate averages over this torus by \(\langle\cdot\rangle_s\). Set

\[
 J_\zeta=\int_1^{9/4}\zeta(q)(1-q)(1-3q)\,dq,
 \qquad 0<J_\zeta\le225/64.
\]

The upper bound uses \(0\le\zeta\le1\) and the antiderivative \(q(q-1)^2\); positivity follows from the strict taper assumption. The odd term integrates to zero around each circle and the polynomial radial integral on \([0,1]\) vanishes. Consequently \(\int_{|Y|\le s}H\,d^2Y=\pi J_\zeta\) and the full invariant probability mean, in the actual clock, is

\[
 \mathcal M_s(F)=\frac{p_*-a+2\delta^4 J_\zeta/s^2}{\langle D_F\rangle_s}.    \tag{9}
\]

The term from the taper is positive in the numerator. The physical density in the denominator is the one induced on the moved graph, so (9) does not compare the two rates by their numerator changes alone. The correction is at most \((25/8)\delta^4\), leaving a strictly negative numerator under \(\delta^4\le p_*/64\) and \(p_*\le a/128\). Invariance and Fubini give the same common-horizon obstruction as (5) on each of these larger solid tori.

The unnormalized invariant numerator is \(I_s(F)=\int_{Q_s}\beta(K)D_F|dt\,dA|\). The comparison with \(F_0\) uses the same coordinate disk. The wall contribution to the change vanishes, and (3) integrated by parts gives

\[
 \Delta I_s=2\int_{Q_s}B\,|dt\,dA|=2\pi\ell b^2\delta^6J_\zeta.             \tag{10}
\]

For a direct Hopf comparison, the round marking has \(z=\sqrt{1-|w|^2}\,e^{i\theta}\), \(\theta=2\pi t/\ell\). The orientation in \((t,w_1,w_2)\) is positive and the first Hopf covector is \(\vartheta_1=(1-|w|^2)d\theta+w_1dw_2-w_2dw_1\). In the support of the shift, \(d\vartheta_1\) modulo \(dt\) is \(2dw_1\wedge dw_2\). The change of the boundary two-form is \(d(-B\,dt)\) in this marking. Stokes on the closed three-sphere and the positive coordinate Jacobian \(d^2v=\delta^2d^2w\) give

\[
 \Delta\bar G_1
  =\frac{1}{2\pi^2}\int_{S^3}(-B\,dt)\wedge d\vartheta_1
  =-\frac{2}{2\pi^2\delta^2}\int_{Q_s}B\,|dt\,dA|
  =-\frac{\Delta I_s}{2\pi^2\delta^2}
  =-\frac{\ell b^2\delta^4}{\pi}J_\zeta<0.                   \tag{11}
\]

The determinant of \(A(t)\) is negative. In the conversion in (11) both measures are positive coordinate densities after evaluating the wedge product in the outward round orientation. Equivalently, the change of the coordinate-average numerator in (9) is \(\Delta I_s/(\ell\pi b^2\delta^2s^2)=2\delta^4J_\zeta/s^2\). [Unit-round Hopf convention](../notes/DLP_R09_HOPF_VARIATION_20261201.md#an-angular-estimate-with-a-measured-scale)

For any smooth deck-compatible graph in this rim chart with the same coorientation, an invariant circular wall, and \(0<F\le3p_*/2\), the numerator of (4) obeys \(2\langle F\rangle-a-\langle F_w\rangle_t<3p_*-a\le-125a/128\). This strictly obstructs every outward-positive primitive on a whole boundary containing such an invariant torus, with its own positive Riemannian graph density. The integral estimate imposes no derivative smallness or pointwise action bound.
