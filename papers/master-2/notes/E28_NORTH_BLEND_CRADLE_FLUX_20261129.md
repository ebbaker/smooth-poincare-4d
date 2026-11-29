# M2-E28 · Signed cradle flux with the north blend and exterior mode

29 November 2026, America/New_York. Prepared for Edward B. Baker III with OpenAI Codex assistance. Fixed E packet on `7088ed5` and the working [coupled trial](B08_COUPLED_NATIVE_CAP_20261129.md), [compact calculation](E23_COUPLED_COMPACT_20261129.md), [cap flux](../reviews/E25_CAP_FLUX_20261129.md) and [all-radii replay](../reviews/E27_ALL_RADII_REPLAY_20261129.md). Exact serving variant and reasoning effort unavailable. The calculation concerns the original oriented smooth Riemannian B04 pilot and first pole coefficient $u_1$.

For $s=1/8$, the signed flux of the new exterior trace is $H_s(\tau)=H_{s,0}+\tau H_{s,1}+\tau^2H_{s,2}$. All three coefficients are positive, with

\[
 0<H_{1/8,0}<\frac{13}{64000},\qquad
 0<H_{1/8,1}<\frac{19}{8000},\qquad
 \frac{\pi^2}{10}\left(\frac9{128}\right)^3\le H_{1/8,2}<\frac3{500}.
\]

The same calculation at $s=3/16$ permits arbitrary smooth interior changes through the larger mark while keeping a flux bound. These are bounds on the trial primitive's signed boundary integral.

## Exterior field and markings

Put $\rho=|q|$, $R=(\rho^2+\phi^2)^{1/2}$, $D=\rho^2+2(1-\cos\phi)$ and $\alpha=X\,dY-Y\,dX-\sin^2\phi\,d\theta$. On the entire restored cradle the new exterior primitive is $B+\tau M$. Globally the frozen primitive is $B_N+S(4R-1)\tau M$, where the factor is extended by one outside the north ball and $B_N$ uses [the corrected primitive $A_*$](E24_COUPLED_END_20261129.md) for $R\le1/4$, blends smoothly through $R=1/2$, and equals $B=\chi\alpha/(2\sqrt2D^2)$ for $R\ge1/2$. Here $\chi=1-S(8\rho-1)$, $\kappa=1-S(8\rho-4)$, and $M=\kappa\alpha/(2\sqrt2)$. Both planar cutoffs are constant near the axis. The sphere term is the smooth form $N_1\,dN_2-N_2\,dN_1=\sin^2\phi\,d\theta$, and its formula holds across the periodic longitude joint and at the poles. The support $\rho\le5/8$ of $M$ stays at least $1/8$ from the two hole rims and at least $27/8$ from the outer rim. The rounding is within $1/64$ of the old corners. The north blend misses both attaching bands, whose colatitudes are at least $\pi/3-5/64$. [Attaching geometry and rounding](../../investigations-2/05_certificates/notes/E06_PRESENTATION_HANDLES.md)

Use $U_s$ for the second cap and its actual signed collar through $s$, and $W_s=\Phi_2(S^1\times\overline B^3_{1+s})$ for the solid in the restored product face. Here

\[
 q=c_2(t)+\epsilon (w_1,w_2),\quad
 \phi=2\pi/3+\epsilon w_3,\quad \theta=2\pi t,\quad
 \epsilon=1/16,\quad t\in\mathbb R/\mathbb Z.
\]

Both marks have outward boundary orientation $dt\wedge dA_n$, with $w=(1+s)n$. Indeed the original positive product volume pulls back to $-2\pi\epsilon^3\sin\phi\,dt\wedge dw_1\wedge dw_2\wedge dw_3$, which gives positive outward $s$ on each filling. The product chart is injective with $t$ recovered modulo one from longitude, including repeated planar points and stationary slot joints. The solid has $R>1/2$, so $B_N=B$ there. For any smooth trial $A$ with the specified outer tangential primitive up to an exact gauge, boundary Stokes gives

\[
 \int_{U_s}dA\wedge dA
 =\int_{\partial W_s}(B+\tau M)\wedge d(B+\tau M)
 = H_s(\tau)=\int_{W_s}(dB+\tau dM)^2.
\]

An exact gauge adds an integral of an exact three-form on the closed boundary. The two filling metrics can differ because this identity integrates differential forms with the marked orientations. [Orientation check](../reviews/E25_CAP_FLUX_20261129.md)

## Signed density and bounds

Write $f=\chi/D^2$, $g=\kappa$, $P=f+\tau g$, and $c=\cos\phi$. In the positive product coframe $(d\rho,\rho\,d\psi,d\phi,\sin\phi\,d\theta)$, with $\psi$ the planar polar angle, the coefficients of $2\sqrt2\,d(P\alpha/(2\sqrt2))$ along $e^{12},e^{34},e^{14},e^{23}$ are

\[
 2P+\rho P_\rho,\qquad -2cP-\sin\phi P_\phi,\qquad
 -\sin\phi P_\rho,\qquad -\rho P_\phi.
\]

Thus mixed derivative terms cancel in the signed square and

\[
 (dB+\tau dM)^2=
 \left[-cP^2-\frac{P}{2}(\sin\phi P_\phi+\rho cP_\rho)\right]dV_0.
\]

Set $a=-c$, positive on both solids. Since $g=1$ throughout the support of $f$ and its derivatives, the three coefficient densities relative to $dV_0$ are

\[
 \begin{aligned}
 h_0&=a\big(f^2+\tfrac{\rho}{4}\partial_\rho f^2\big)
              -\tfrac{\sin\phi}{4}\partial_\phi f^2,\\
 h_1&=2a\big(f+\tfrac{\rho}{4}\partial_\rho f\big)
              -\tfrac{\sin\phi}{2}\partial_\phi f,\\
 h_2&=a\big(g^2+\tfrac{\rho}{4}\partial_\rho g^2\big).
 \end{aligned}
\]

For the two values of $s$, let $\delta=(1+s)/16\le19/256$. The latitude bound gives $2/5<a<3/5$, $\sin\phi>3/4$, $D\ge3-2\delta\ge365/128$, $0\le f<1/8$, and $0\le-\sin\phi f_\phi\le4/D^3<7/40$. Since $f,f^2,g^2$ are nonincreasing in $\rho$, their radial terms can be dropped for simultaneous signed upper bounds. The resulting values are $13/640, 19/80, 3/5$ for $h_0,h_1,h_2$. The triangular Jacobian gives

\[
 \operatorname{vol}_0(W_s)\le\frac{8\pi^2}{3}\delta^3
 <\begin{cases}1/100,& s=1/8,\\11/1000,&s=3/16.\end{cases}
\]

In particular, with the positivity shown below, both signs of $\tau$ satisfy

\[
 H_s(\tau)<\operatorname{vol}_{\rm bd}(s)\left(\frac{13}{640}+\frac{19}{80}|\tau|+\frac35\tau^2\right),
 \qquad \operatorname{vol}_{\rm bd}(1/8)=\frac1{100},\quad
 \operatorname{vol}_{\rm bd}(3/16)=\frac{11}{1000}.
\]

## Positivity after averaging the marked slots

At a fixed latitude $v=\phi-2\pi/3$ with $|v|<\delta$, a planar section of $W_s$ at $t$ is the disk of radius $d_v=(\delta^2-v^2)^{1/2}$ about $c_2(t)$. Radial integrands allow the disk centers to be averaged over a uniform planar rotation. In every slot, the radius of the center is $L(u)=2\sin(\pi J(u))$ for $u=7t-k\in[0,1]$, where $J$ is the attaching logistic step from E06. This uses $|L_x(v)|=|L_y(v)|=2|\sin(\pi v)|$, so letters and reversal give the same radius distribution. The symmetry $J(1-u)=1-J(u)$ means that on the increasing branch $0<u<1/2$ the randomized center has planar density

\[
 m(r)=\frac{1}{\pi r L'(u)},\qquad r=L(u).
\]

Only center radii $r\le5/8+\delta\le179/256$ can meet the supported integrands. On this range $J(u)<1/8$, since $179/256<2\sin(\pi/8)$, and $u<3/8$, since $J(3/8)=1/(1+e^{16/15})>1/8$. Write $j_0=-1/u+1/(1-u)$, so $J=(1+e^{-j_0})^{-1}$. Differentiation gives

\[
 J''=J(1-J)\big[j_0''+(1-2J)(j_0')^2\big]>0
\]

because $j_0''>-2u^{-3}$ and $(1-2J)(j_0')^2>(3/4)u^{-4}>2u^{-3}$. Now $LL'=2\pi\sin(2\pi J)J'$ has positive derivative in $u$, since both $\sin(2\pi J)$ and $J'$ are positive and increasing on the interval. Therefore $m(r)$ decreases on the required radius range. Truncate it to zero outside $5/8+\delta$, leaving a nonnegative radial decreasing integrable density.

The averaged occupancy $w_v(\rho)$ equals the convolution of this truncated density and the radius-$d_v$ disk indicator for $\rho\le5/8$. It is radial and nonincreasing. To see this, express the density by its circular superlevel sets and note that the overlap area of two disks is nonincreasing in their center separation. For a nonnegative smooth supported radial factor $F$, distributional integration by parts gives

\[
 \int_0^{5/8}\left(F+\frac{\rho}{4}F'\right)w_v\rho\,d\rho
 =\frac12\int_0^{5/8}Fw_v\rho\,d\rho
   -\frac14\int_0^{5/8}\rho^2F\,dw_v
 \ge\frac12\int_0^{5/8}Fw_v\rho\,d\rho .
\]

The boundary terms vanish since $w_v\le1$ and $\rho^2F$ vanishes at both endpoints for $F=f^2,f,g^2$. Those factors are positive on regions of positive volume near slot joints, and the latitude derivative terms in $h_0,h_1$ are nonnegative. This proves strict positivity of $H_{s,0},H_{s,1},H_{s,2}$. For the quantitative lower bound on $H_{s,2}$, the integral is at least half of

\[
 \int_{W_s} a g^2\,dV_0.
\]

In the quarter of each slot with $u\in[0,1/8]\cup[7/8,1]$, the center radius is $\le2\pi J(1/8)<\pi/8$. Here $J(1/8)=1/(1+e^{48/7})<1/16$. Thus throughout those cross-sections $\rho<\pi/8+19/256<1/2$ and $g=1$. Taking $a>2/5$, $\sin\phi>3/4$ and this time fraction $1/4$ in the product volume gives $H_{s,2}\ge\pi^2\delta^3/10$.

## Replacements through the larger mark

At $s=3/16$, use Stokes on $U_{3/16}$ for any trial that keeps the larger outer trace up to exact gauge. All packed sample balls of E27 lie in $U_{1/8}\subset U_{3/16}$. A positive bracket for $m$ disjoint balls would therefore require $H_{3/16}(\tau)>(m-1)E^2$, with $E=\|P_h^-dA\|_{L^2(X,h)}$. This bound needs only the trace at the larger mark. If using the inner cap identity, let $N=U_{3/16}\setminus U_{1/8}$. Then

\[
 \int_{U_{1/8}}dA^2=H_{3/16}(\tau)-\int_N dA^2
 \le H_{3/16}(\tau)+\|P_h^-dA\|_{L^2(N,h)}^2.
\]

For an unchanged exterior field on that annulus, $\operatorname{vol}_0(N)<1/500$ by the difference of the two three-ball volumes times $2\pi$. The product norm estimates from E25 apply throughout and give $|dB|_{g_0}<4$ using $D>11/4$. Also $|dM|_{g_0}<30$ on its support, since $|\alpha|<6/5$, $|d\alpha|<3$ and $|d\kappa|<64$. The unchanged annular residual is therefore at most $(4+30|\tau|)^2/500$. For a changed annulus its residual is part of the actual global $E^2$. The signed comparison directly on $U_{3/16}$ retains the full factor $m-1$.
