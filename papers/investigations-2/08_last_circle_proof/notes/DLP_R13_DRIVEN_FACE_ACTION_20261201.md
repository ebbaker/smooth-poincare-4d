# Signed action on the moving outer face of the disk ball

1 December 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Base 6945e9e9c890. Selected lead retained, actual serving variant and effort unavailable. Lead derivation for DLP-E24 and E28 on the [frozen disk](../research-progress/handoffs/DLP_R13_DISK_FACE_REQUEST_20261201.md) and [fixed drive](../research-progress/handoffs/DLP_R14_EXPLICIT_FACE_REQUEST_20261201.md). [Independent action replay](../reviews/DLP_R13_ACTION_REPLAY_20261201.md) · [Independent clock and orientation](../reviews/DLP_R13_DISK_MARKING_REPLAY_20261201.md)

The ball is \(F_\delta(D^4)\) with the full fixed physical form \(\Omega=d\alpha\), its only zero circle in the interior, and \(a=P/\ell>0\). The old swept \(N=R,\ |q|=R/4\) torus misses it. If the swept disk is the common inside disk of B46, the new ball is also separated from both B46 boundary witnesses. The next comparison uses the unshifted thin ball with the same normal frame and thickness as a second, different baseline. [Compact-side marking, clearance and all three Hopf moments](DLP_R13_EXTENDED_DISK_AND_MOMENTS_20261201.md)

## Oriented characteristics and the old leaves

Put \(dA=dU\wedge dV,\ v=(U,V)\), \(J(U,V)=(-V,U)\). In the outer chart the boundary is \(p=F(t,v)\). Its inside has \(p\le F\), since \(p(r)\) increases with the disk radius and the ambient shift preserves the \(p\)-fiber orientation. The ambient form is \(dt\wedge dp+dA\), and the oriented physical boundary volume, trace and field are
\[
 \nu=-D\,dt\wedge dA,\qquad \eta=dA+dt\wedge d_vF,\qquad
 X=\partial_t+J\nabla_vF,\qquad K=-X/D,\qquad \iota_K\nu=\eta .       \tag{1}
\]
Here \(D>0\) is the true density of the graph. Put \(\rho_{\rm ax}^2=x_1^2+x_2^2\) and \(Q=\rho_{\rm ax}^2+4q^2\). Orthogonality of \(dp,dh_0\) in the flat tube gives
\[
 D=\frac{\sqrt{Q+F_t^2+F_U^2/\rho_{\rm ax}^2+\rho_{\rm ax}^2Q F_V^2}}{Q},
 \quad p=F(t,v).
\]
The metric used here is \(dt^2+dp^2/Q+\rho_{\rm ax}^2dU^2+dV^2/(\rho_{\rm ax}^2Q)\). Thus elapsed positive physical time is \(D|dt|\) in the direction of decreasing \(t\), even when a return closes in one base turn. A smooth primitive on the chart is \((a-p)dt+\lambda\), \(\lambda=(U\,dV-V\,dU)/2\). It has the correct period on the longitude. Its difference from the prepared primitive is exact, so it can be used on a compact subchart by extending that exact correction with a cutoff. Write \(\beta_0\) for its trace. Then
\[
 D\,\beta_0(K)=F-a-\tfrac12 v\cdot\nabla_vF.                          \tag{2}
\]

The unshifted boundary on \(|v|\le\delta/2\) has \(F_0=p_*-\mu|v|^2/\delta^2\). Its projected trajectories have constant \(Y=R_{-\omega t}v/(b\delta)\) with \(\omega=-2\mu/\delta^2\), since \(dv/dt=\omega Jv\). The deck returns after \(t\) changes by \(\ell\), with \(v\mapsto-v\). Every such old circle has action \(\ell(p_*-a)<0\). The drive changes the actual height to \(F=F_0+\delta^4 H(Y)\), where \(b=1/4\), \(u=|Y|^2\) and \(H=\zeta(u)(1-u)(1-3u+Y_1)\). A constant-\(Y\) old ambient orbit survives on the new graph as the same characteristic only if \(H=\nabla H=0\).

* In \(|Y|<1\), zeros of \(1-3u+Y_1\) have nonzero gradient. Its only critical point is \((1/6,0)\) where its value is \(13/12\). At \(|Y|=1\) one has \(\nabla H=2(2-Y_1)Y\ne0\). The old wall survives as a set and its characteristic lines change. The old ambient orbits throughout this closed disk no longer occur as whole characteristics.
* In \(1<|Y|<3/2\), both \(1-u\) and \(1-3u+Y_1\) are strictly negative and the chosen \(\zeta\) is positive. Here the old trajectories miss the new graph. At \(3/2\le|Y|\le2\) the drive and its derivatives vanish. This entire collar of old simple negative closed trajectories persists, with its action and physical clock intact. In addition to these untouched orbits, the interior of the moving face supplies its own independent obstruction.

For \(|Y|\le1\) the forward \(t\)-equation is exactly
\[
 \frac{dY}{dt}=\frac{\delta^2}{b^2}J\nabla H(Y).                      \tag{3}
\]
The critical points are \((x_i,0)\). Indeed \(\nabla H=(1-u)e_1+(-8+12u-2Y_1)Y\), so a critical point off the horizontal diameter would require \(u=1\), already excluded. On the diameter solve \(12x^3-3x^2-8x+1=0\). The disjoint sign changes in \((-4/5,-3/4),(0,1/8),(7/8,9/10)\) account for all three roots. Their heights have signs \(-,+,-\). Each gives a simple one-turn characteristic on a geometrically displaced curve, with its actual physical period and action
\[
 T_i=\int_0^\ell D(t,b\delta R_{\omega t}Y_i)\,dt,\qquad
 \oint_i\alpha=-P+\ell p_*+\ell\delta^4H(Y_i)<0 .                    \tag{4}
\]
The quadratic contribution cancels in (2). Take \(\delta^4\le p_*/64\) and \(\delta^4\|H\|_\infty\le p_*/4\). For completeness these are the only one-base-turn returns in the driven closed disk if \(38\ell\delta^2/b^2<4\). The Hessian of \(H\) there has norm at most \(38\). For a periodic trajectory of an autonomous \(L\)-Lipschitz vector field the velocity has mean zero. Comparing its maximum-speed value to the others along the shorter parameter arcs gives \(1\le LT/4\) for a nonconstant trajectory of period \(T\). Apply this in the rotating variables to \(T=\ell\). The argument concerns one turn only. [Independent orbit periods, actions and cubic isolation](../reviews/DLP_R13_ACTION_REPLAY_20261201.md#deck-resonance-and-the-displaced-one-turn-characteristics)

## An invariant area measure in the physical clock

More generally, on a circular section disk of radius \(r_v\) suppose \(F(t,v)=F_b(t)\) on its wall. This is precisely the tangency condition for \(X\). Write \(\langle\cdot\rangle\) for the uniform \(dt\,dA\) average over the disk and one downstairs interval of length \(\ell\). Then \(D|dt\,dA|/(\ell\pi r_v^2\langle D\rangle)\) is an invariant probability \(m\) on the entire solid torus. Indeed \(X\) preserves area-time density and \(K=-X/D\). Since the full boundary is a three-sphere, every primitive differs by an exact one-form from the physical primitive. Invariant probabilities integrate \(Kf\) to zero. By (2) and the planar divergence theorem the exact answer for every primitive \(\beta\) is
\[
 \int\beta(K)\,dm=\frac{2\langle F\rangle-a-\langle F_b\rangle_t}
                          {\langle D\rangle}.
                                                                         \tag{5}
\]
In detail, the sectional average of \(v\cdot\nabla F/2\) is \(F_b-\langle F\rangle_{\rm section}\). In particular a graph change \(g\) from \(F_0\) requires \(2\langle g\rangle-\langle g_b\rangle_t\ge a-p_*\) even to reach zero mean on this disk. The bound applies regardless of the slopes of \(g\). Any graph \(0<F\le3p_*/2\) with such a returning circular wall still has numerator less than \(3p_*-a\le-125a/128\).

On the driven disk \(r_v=b\delta\), the wall has \(H=0\) and its area mean is zero because the odd term averages out and \(\int_0^1(1-u)(1-3u)\,du=0\). The quadratic mean is \(p_*-\mu b^2/2\), with wall \(p_*-\mu b^2\). Thus \(\int\beta(K)\,dm=(p_*-a)/\langle D\rangle\). For the flow \(\varphi_s\) of the physical \(K\), every smooth primitive and every **common physical horizon** \(T>0\) obey
\[
 \min_{x\ \mathrm{on\ the\ driven\ torus}}\frac1T
   \int_0^T\beta(K)(\varphi_s x)\,ds
     \le\frac{p_*-a}{\langle D\rangle}
     \le-\frac{a-p_*}{\max D}<0.                                       \tag{6}
\]
This follows by integrating in \(x\) first. A minimizing launch may depend on \(T,\beta\). In the indicated local gauge even the pointwise numerator is \(\le p_*-a+2\delta^4<0\), since \(H-Y\cdot\nabla H/2=1-3u^2+(1+u)Y_1/2\). Equation (6) does not require retaining that gauge.

There is an exact relation to the first signed Hopf measurement. For \(3/2\le s\le2\), the larger solid torus \(|Y|\le s\) covers the full taper. Put \(J_\zeta=\int_1^{9/4}\zeta(u)(1-u)(1-3u)\,du\), so \(0<J_\zeta<225/64\). Here \(\langle H\rangle=J_\zeta/s^2\) and \(H_b=0\). The outward mean is
\[
 \frac{p_*-a+2\delta^4 J_\zeta/s^2}{\langle D\rangle_s},\qquad
 \frac{2\delta^4 J_\zeta}{s^2}
   =-\frac{2\pi}{\ell b^2 s^2}\Delta\bar G_1 .                         \tag{7}
\]
Thus the cutoff makes the first Hopf moment smaller and the larger disk's action numerator larger by an exactly related amount. That increase is \(<25\delta^4/8\) and leaves the mean negative. The original metric still supplies the changed denominator. Equations (5)–(7) concern whole invariant probabilities, with (4) separately giving individual returns. [Full signed shift](DLP_R13_EXTENDED_DISK_AND_MOMENTS_20261201.md) · [Independent area and taper check](../reviews/DLP_R13_ACTION_REPLAY_20261201.md)

These actions obstruct every positive primitive of this boundary two-form. They also exclude any pullback to a positive reference with a certified error preserving its strict sign, including the oblate or transported choices. This argument uses an invariant mean in the original clock. The fixed-polar equation remains \(D_\alpha=\sqrt2(\bar\partial_{J,\alpha}+\bar\partial_{J,\alpha}^*)\), with scalar equation \(dd^c_J h=\Omega\). The Gerig \(2,3,4\) bracket obstruction and the positive patchwise bound on \(\|\beta-d^c_Jh\|_\infty\) for the mixed correction retain their original hypotheses. An adapted compatible \(J'\) yields an outward defining pure-height collar precisely when a positive primitive on that boundary is already available. The sign in (6) rules out that premise on this ball. Other boundaries of this smooth puncture can have different signs. [Fixed structure, mixed gap and adapted collar](DLP_HEIGHTS_AND_BOUNDARY_HODGE_20261201.md) · [A positive matched Gerig ball](DLP_R09_MATCHED_GRAPH_20261201.md)
