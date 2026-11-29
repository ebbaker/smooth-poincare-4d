# E03 · One exterior pairing controls all collar densities

29 November 2026. Prepared for Edward B. Baker III with OpenAI Codex assistance. Bounded E packet requested on `gpt-6.2-sol`/ultra, with actual serving variant and effort unavailable. Checkout `fe5ddadc2805`. Inputs are the [frozen request](../research-progress/handoffs/REQUEST_E03_E04_E05_20261129.md) (SHA-256 prefix `d9a4797fb648`), the [master density proof](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md) (`65ba47652506`), and its [independent replay](../../../master-2/reviews/E16_TWISTED_REPLAY_20261127.md) (`c776b6690ba8`). This is a conditional criterion for one fixed actual current in the prepared model.

## The signed projection and the positive excess

Fix a marked, oriented Riemannian preparation on the capped $Y=M\#\mathbb{CP}^2$ and one associated current $C$. Take the orientation of $C$ from the capped self-dual form $\bar\omega$. The inherited determinant-three chamber result supplies signed meridian $+1$, cap avoidance, and finite total energy $C(\bar\omega)=P=\int_Z\alpha>0$, with $d\alpha=\bar\omega$ on the cap-line complement. Write $\ell$ for the period of $t$ on $Z$ and $R_{\rm exact}$ for the retained exact tube radius. On its oriented normal double cover use the flat model coordinates $(t,x,y,z)$, $N^2=x^2+y^2+z^2$, $\bar\omega=dt\wedge df+d\phi\wedge dh$ with $f=(x^2+y^2)/2-z^2$ and $h=z(x^2+y^2)$, and the adapted almost complex structure. The deck action is $(t,x,y,z)\mapsto(t+\ell,x,-y,-z)$. Only the tube is lifted. [Master conventions](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md#the-current-and-its-sign) · [Taubes, Theorem 2.2](https://arxiv.org/pdf/math/9907199#page=10) · [Taubes, exact model (1.1)–(1.4) and §1.c](https://arxiv.org/pdf/math/9901142#page=2)

The map $\pi=(t\bmod\ell,N)$ on the punctured tube takes values in the cylinder $B=Z\times(0,R_{\rm exact})$, oriented by $dt\wedge dN$. It is proper over compact subsets of $B$. The local current $\pi_\# C$ has zero boundary on $B$, since pulling back a compactly supported one-form and applying Stokes on the proper normalization gives zero. A closed top-dimensional current on the connected cylinder is constant times integration, since its distributional coefficient has zero first derivatives. At almost every regular parameter pair $(t,N)$ its coefficient is the signed count of intersections with the normal meridian sphere at that pair. The ambient orientation $dt\wedge dx\wedge dy\wedge dz$ is $dt\wedge dN$ followed by the outward normal-sphere orientation, so this count is $+1$. Equivalently the inner boundary of the exterior truncation at a regular radius is oriented by $+dt$ on the base, since its outward radial direction is $-\partial_N$. Thus $\pi_\# C=[B]$ downstairs. The base period is $\ell$.

The flat comass of the model form is $\lambda=\sqrt{x^2+y^2+4z^2}=\sqrt{N^2+3z^2}$. Its evaluation on the positively oriented unit tangent bivector $\tau_C$ is $\lambda$, by compatibility of the model almost complex structure. Off the axis $dt,dN$ are orthonormal covectors. Consequently
\[
  (\bar\omega-N\,dt\wedge dN)(\tau_C)
  =\lambda-N(dt\wedge dN)(\tau_C)\ge \lambda-N\ge0.
\]
The absolute value of the left side is bounded by $2\lambda$. It defines a finite positive measure on the punctured tube when multiplied by the current's area measure. Its pushforward is a finite positive measure $\nu$ on $B$, with
\[
  \pi_\#\mu=N\,dt\,dN+\nu
\]
as measures, where $\mu$ denotes the tube energy measure. The identity first holds on compact subannuli. Removing the inner cutoff is justified by the finite positive energy, the bound $N\le\lambda$, and integrability of $N\,dt\,dN$ at $N=0$. The estimate uses only the interior current and its meridian degree, so it includes exceptional basepoints. In particular, for $0<R<R'<R_{\rm exact}$, the sharp tube of radius $R'$ gives $P\ge\ell(R')^2/2>\ell R^2/2$.

## One cutoff and the scalar criterion

Take $0<R<R_{\rm exact}$ and a smooth $0\le w_R\le 1$ of $N$ which equals one through $R/2$ and vanishes from $R$ onward. Extend $w_R$ by zero outside the tube. The cutoff defines a smooth function on $Y$, including the axis, because it is constant there. Write
\[
  A_R=C((1-w_R)\bar\omega),\qquad
  I_R=\ell\int_0^R w_R(N)N\,dN,\qquad
  E_R=P-A_R-I_R=\int_B w_R\,d\nu\ge0.
\]
In particular $0<A_R\le P-I_R$. The strict lower bound follows by retaining any positive-width annulus $R<N<R'<R_{\rm exact}$, on which $1-w_R=1$ and the projected energy is at least $N\,dt\,dN$. The useful exterior estimate is a **lower** bound on $A_R$.

Fix the master's smooth nonincreasing cutoff $\chi$ equal to one on $[0,1]$, zero on $[2,\infty)$, and $b_\chi=3\int_0^\infty\chi(a)a^2\,da$. If $2s\le R/2$ and $2s<\ell/2$, the center cutoff at $v\in Z$ factors through $B$ as
\[
  \varphi_{v,s}(t,N)=
    \chi\!\left(\frac{\sqrt{d_Z(t,v)^2+N^2}}{s}\right).
\]
The strict restriction in $t$ makes this the same cutoff as in a projected injective model ball. Its support lies where $w_R=1$, and $0\le\varphi_{v,s}\le w_R$. The base integral in the $(t-v,N)$ half-plane is
\[
   \int_B \varphi_{v,s}N\,dt\,dN
   =2s^3\int_0^\infty \chi(a)a^2\,da
   =\tfrac23 b_\chi s^3.
\]
For every $v$ on this same current at this same scale,
\[
  0\le b_\chi s^3\bigl(D_s^C(v)-\tfrac23\bigr)
     =\int_B\varphi_{v,s}\,d\nu\le E_R.
\]
Thus $E_R<b_\chi s^3/50$ implies a full embedded one-sheet collar by the master's monotonicity and tangent gap. This uses the master's exact-tube range of scales and its regularity conclusion after the density gap excludes axial and cone terms. [Master criterion and scale range](../../../master-2/notes/TWISTED_CIRCLE_DENSITY_20261127.md#a-quantitative-collar-criterion-for-one-fixed-marked-current) · [Taubes, Theorem 1.8 and Proposition 2.1](https://arxiv.org/pdf/math/9901142#page=8)

## The estimate on a collared current

Suppose the full current has a smooth embedded equatorial half-sheet of weight one along every point of $Z$. The analytic graph supplied by the master and Taubes has $z(t,\rho)=O(\rho^2)$ in an equatorial radial parameter $\rho$. The relation $N/\rho=\sqrt{1+(z/\rho)^2}$ extends smoothly and equals one at the boundary. Thus on a sufficiently small common tube the collar is a graph $(t,N)\mapsto(t,N u(t,N))$ in local flat trivializations, with $u\in S^2$, $u_z=O(N)$ and bounded first derivatives. Compactness of $Z$ makes these bounds uniform. Norms and the area density agree under the orthogonal deck action. [Taubes, Theorem 1.8 and Proposition 7.1](https://arxiv.org/pdf/math/9901142#page=8)

The graph has positive orientation over $dt\wedge dN$, by the degree-one projection. Since $u\cdot u_t=u\cdot u_N=0$, the induced flat metric on its parameters is
\[
  G=\begin{pmatrix}
  1+N^2|u_t|^2 & N^2 u_t\cdot u_N\\
  N^2 u_t\cdot u_N & 1+N^2|u_N|^2
  \end{pmatrix}.
\]
The projected energy density is $\lambda\sqrt{\det G}$. Here $\sqrt{\det G}=1+O(N^2)$ and $\lambda=N\sqrt{1+3u_z^2}=N(1+O(N^2))$. Therefore the excess has density $O(N^3)$ in $dt\,dN$, giving $E_R=O(R^4)$ for all sufficiently small $R$. In particular, with any fixed $s/R=\kappa\in(0,1/4]$, $E_R/(b_\chi s^3)=O(R)$. A noncollared current instead satisfies $E_R\ge b_\chi\kappa^3R^3/50$ at every sufficiently small $R$, by monotonicity at a center whose limiting density reaches the gap. For the fixed input current, a full collar is equivalent to the strict scalar inequality at one admissible pair of scales, and to $E_R=o(R^3)$ for any such cutoff family.

## Certified finite exterior data

The exterior test $\psi_R=(1-w_R)\bar\omega$ is smooth and supported away from $Z$ on the closed $Y$. Along the subsequence defining the chosen $C$, the curvature evaluations are
\[
  A_R=\lim_{n\to\infty}\frac{i}{4\pi}
        \int_Y(F_{A_n}-F_{A^0})\wedge\psi_R,
\]
where $A^0$ is the canonical connection on $K^{-1}$ off $Z$. A finite value $Q_R$ with a certified absolute error $\varepsilon_R$ gives $A_R\ge Q_R-\varepsilon_R$. With exact $P,I_R,b_\chi,s$, the sufficient certificate is
\[
  P-Q_R+\varepsilon_R-I_R < b_\chi s^3/50.
\]
An interval calculation can use upper bounds for $P,\varepsilon_R$ and lower bounds for $Q_R,I_R,b_\chi s^3$, with $R,s$ validated to be admissible. One exterior measurement covers every center and its test is identically zero near the axis. The finite curvature evaluation is signed. Where $w'_R\ne0$, $d\psi_R=-w'_R\,dN\wedge\bar\omega\ne0$ since the form is symplectic there. The numerical pairing requires control of the actual solutions and the approximation error. The chamber gives existence, and weak convergence gives the limit for the fixed test. The lower estimate with a certified margin on some selected current for each smooth type remains open. [Taubes, §7(a), (7.1)–(7.3) and §7(d–f)](https://arxiv.org/pdf/math/9907199#page=36)
